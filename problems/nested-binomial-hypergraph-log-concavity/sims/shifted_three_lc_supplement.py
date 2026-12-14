"""Exact finite residual for d=3 shifted LC, both parities."""
from math import comb

for t in range(1, 24):
    E, W = 2*t, 3*t+1
    a = [comb(comb(n+t,t)+(2 if t%2 else 0),3) for n in range(E+1)]
    h = [sum((-1)**j*comb(W,j)*a[k-j] for j in range(k+1))
         for k in range(E+1)]
    support = [k for k,x in enumerate(h) if x>0]
    expected = [0] if t==1 else list(range(0 if t%2 else 1,E))
    assert min(h)>=0 and support==expected, (t,h)
    for k in range(1,E):
        product = h[k-1]*h[k+1]
        ordinary = h[k]**2-product
        delta = h[k]**2*k*(E-k)-product*(k+1)*(E-k+1)
        assert ordinary>0 if product>0 else ordinary>=0, (t,k)
        if t>=3 and t%2 and k==1:
            assert delta<0, (t,k)
        else:
            assert delta>0 if product>0 else delta>=0, (t,k)
print("finite strict normalized classification and ordinary LC passed t=1..23")
