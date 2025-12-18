from django.db import models

from djangoswitchablefilefield.filefield import SwitchableFileField


# Create your models here.
class ModelWithFileField(models.Model):
    # file will be uploaded to MEDIA_ROOT/uploads
    #uploadedfile = models.FileField(upload_to="uploads/")
    uploadedfile = SwitchableFileField(upload_to="uploads/",
                                       default_storage_name="s3",
                                       storage_fieldname='stor')
    stor = models.CharField(default='', null=False, blank=False, max_length=15)
