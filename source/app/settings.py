import os
import secrets

IS_PRODUCTION = os.environ.get("IS_PRODUCTION")

if IS_PRODUCTION:
    from .conf.production.settings import *
else:
    from .conf.development.settings import *

# Cloud Run sets K_SERVICE by itself, so this part is used only on the live app
if os.environ.get("K_SERVICE"):
    # Never show error details to visitors
    DEBUG = False

    # The key in the development settings is public on GitHub, so make a new one.
    # It changes when the container restarts, and then users log in again
    SECRET_KEY = os.environ.get("DJANGO_SECRET_KEY") or secrets.token_urlsafe(50)

    # Cloud Run handles https and tells Django with this header.
    # Without it, the log in and sign up forms fail with a 403 CSRF error
    SECURE_PROXY_SSL_HEADER = ("HTTP_X_FORWARDED_PROTO", "https")
    SESSION_COOKIE_SECURE = True
    CSRF_COOKIE_SECURE = True

    # No mail server yet: print the emails and the errors in the Cloud Run logs
    EMAIL_BACKEND = "django.core.mail.backends.console.EmailBackend"
    LOGGING = {
        "version": 1,
        "disable_existing_loggers": False,
        "handlers": {"console": {"class": "logging.StreamHandler"}},
        "root": {"handlers": ["console"], "level": "WARNING"},
    }
