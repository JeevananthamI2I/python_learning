import random
from django.shortcuts import render

def flip_coin(request):
    result = None
    if request.method == 'POST':
        result = random.choice(['Heads', 'Tails'])
    return render(request, 'tosscoin/result.html', {'result': result})
