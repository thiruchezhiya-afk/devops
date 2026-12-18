from django.http import JsonResponse
from django.views.generic import TemplateView


class IndexPageView(TemplateView):
    template_name = "main/index.html"


class ChangeLanguageView(TemplateView):
    template_name = "main/change_language.html"


def health(request):
    """A tiny page that says the app is running. Used by GitHub Actions and Cloud Run."""
    return JsonResponse({"status": "ok"})
