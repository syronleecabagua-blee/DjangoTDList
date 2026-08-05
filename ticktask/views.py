from django.contrib.auth import authenticate, login, logout
from django.contrib.auth.decorators import login_required
from django.contrib.auth.forms import AuthenticationForm, UserCreationForm
from django.shortcuts import render, redirect, get_object_or_404
from django.views.decorators.csrf import csrf_protect, ensure_csrf_cookie
from .models import Task


def _apply_form_control(form):
    for field in form.fields.values():
        css_classes = field.widget.attrs.get('class', '')
        field.widget.attrs['class'] = (css_classes + ' form-control').strip()


@csrf_protect
@ensure_csrf_cookie
def register(request):
    if request.user.is_authenticated:
        return redirect('home')

    if request.method == 'POST':
        form = UserCreationForm(request.POST)
        _apply_form_control(form)
        if form.is_valid():
            user = form.save()
            login(request, user)
            return redirect('home')
    else:
        form = UserCreationForm()
        _apply_form_control(form)

    return render(request, 'ticktask/register.html', {
        'form': form,
    })


@csrf_protect
@ensure_csrf_cookie
def login_view(request):
    if request.user.is_authenticated:
        return redirect('home')

    if request.method == 'POST':
        form = AuthenticationForm(request, data=request.POST)
        _apply_form_control(form)
        if form.is_valid():
            user = form.get_user()
            login(request, user)
            return redirect('home')
    else:
        form = AuthenticationForm()
        _apply_form_control(form)

    return render(request, 'ticktask/login.html', {
        'form': form,
    })


def logout_view(request):
    logout(request)
    return redirect('login')


@csrf_protect
@ensure_csrf_cookie
@login_required(login_url='login')
def home(request):
    search = request.GET.get("search", "")

    if search:
        tasks = Task.objects.filter(title__icontains=search, owner=request.user)
    else:
        tasks = Task.objects.filter(owner=request.user).order_by("-created_at")

    if request.method == "POST":
        title = request.POST["title"]
        description = request.POST["description"]

        Task.objects.create(
            title=title,
            description=description,
            owner=request.user
        )

        return redirect("home")

    return render(request, "ticktask/home.html", {
        "tasks": tasks,
        "search": search
    })


@csrf_protect
@ensure_csrf_cookie
@login_required(login_url='login')
def edit_task(request, id):
    task = get_object_or_404(Task, id=id, owner=request.user)

    if request.method == "POST":
        task.title = request.POST["title"]
        task.description = request.POST["description"]
        task.save()

        return redirect("home")

    return render(request, "ticktask/edit.html", {
        "task": task
    })


@login_required(login_url='login')
def delete_task(request, id):
    task = get_object_or_404(Task, id=id, owner=request.user)
    task.delete()

    return redirect("home")


@login_required(login_url='login')
def complete_task(request, id):
    task = get_object_or_404(Task, id=id, owner=request.user)

    task.completed = True
    task.save()

    return redirect("home")