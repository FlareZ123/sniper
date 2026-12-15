"""Exact coefficient checks for the off-center-zero collision theorem.

Run: python3 off_center_zero_moments139.py (requires SymPy).
No graph corpus, floating point, or parameter search.
"""
from itertools import combinations, product
from math import comb
from sympy import QQ, Poly, symbols, expand
from sympy.polys.rings import ring

R, a, k, d = ring("a,k,d", QQ)
T = (a, R.zero, (d+1)*a+k-1, d, (d+1)*k)
Tp = (k, R.zero, a+(d+1)*k-1, d, (d+1)*a)

K = 3
out = R.zero
count = 0
for colors in combinations((-3, -1, 1, 3), K):
    leaf = {}
    for color in colors:
        vals = [(K-1)*x for x in colors if x != color]
        m = QQ(sum(vals), K-1)
        v = sum((x-m)**2 for x in vals)/(K-1)
        s = sum((x-m)**3 for x in vals)/(K-1)
        f = sum((x-m)**4 for x in vals)/(K-1)-3*v*v
        leaf[color] = (m,v,s,f)
    for cs in product(colors, repeat=5):
        if any(x == y for x,y in zip(cs,cs[1:])):
            continue
        count += 1
        for sign, L in ((1,T),(-1,Tp)):
            m = (K-1)*sum(cs)+sum(L[i]*leaf[c][0] for i,c in enumerate(cs))
            v = sum(L[i]*leaf[c][1] for i,c in enumerate(cs))
            s = sum(L[i]*leaf[c][2] for i,c in enumerate(cs))
            f = sum(L[i]*leaf[c][3] for i,c in enumerate(cs))
            out += sign*(m**4+6*m*m*v+4*m*s+3*v*v+f)
assert count == comb(4,K)*K*(K-1)**4
out /= count*(K-1)**4
A,p = a+k,a*k
B = (d+2)*(106*p*A+20*A**2)-(68*d+301)*p-714*A-20*d+674
assert out == -d*(a-k)*(d+1)*B/12

A,p,d,u,v = symbols("A p d u v")
B = (d+2)*(106*p*A+20*A**2)-(68*d+301)*p-714*A-20*d+674
assert expand(B.diff(p).subs(A,u+3) - (106*(d+2)*u+250*d+335)) == 0
lower = expand(B.subs(p,A-1).subs({A:u+3,d:v+1}))
assert lower == 126*u*u*v+378*u*u+582*u*v+867*u+660*v+222
assert all(c>0 for c in Poly(lower,u,v).coeffs())
g,k,x,y,z = symbols("g k x y z")
X,Xp = g*x+k*y,g*y+k*x
c,cp = x*z+k/g-X,y*z+k/g-Xp
assert expand(g*(c*(X-1)-cp*(Xp-1))-(x-y)*(-g*g+g*z+k*k)*(g*x+g*y-1)) == 0
print("PASS: 192 proper palette/spine states; exact moment, positivity and swapped-parameter identities")
