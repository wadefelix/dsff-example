from django.shortcuts import render
from django.http import HttpResponse

from .models import ModelWithFileField
from .forms import ModelFormWithFileField

# Create your views here.


def index(request):
    """Renders the home page."""
    return HttpResponse('OK')


def upload_file(request):
    if request.method == "POST":
        form = ModelFormWithFileField(request.POST, request.FILES)
        if form.is_valid():
            # file is saved
            form.save()
    else:
        ...
    form = ModelFormWithFileField()
    uploadedfiles = ModelWithFileField.objects.all()
    return render(request, "upload.html", {
        "form": form,
        'uploadedfiles': uploadedfiles
    })
