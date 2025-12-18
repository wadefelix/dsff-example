from django import forms
from .models import ModelWithFileField


class ModelFormWithFileField(forms.ModelForm):
    uploadedfile = forms.FileField()

    class Meta:
        model = ModelWithFileField
        fields = ('uploadedfile', )
