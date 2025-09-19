from . import views
from django.urls import path

urlpatterns = [
    path('', views.flip_coin, name='toss_coin'),
    # path('result/', views.toss_coin, name='toss_coin_result'),
    ]