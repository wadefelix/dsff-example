from django.urls import path, re_path
from .views import index
from .views import upload_file

urlpatterns = [
    #path('', index, name='index'),
    path('', upload_file, name='upload_file'),
]
