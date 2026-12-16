"""Exact rational inequalities for the 43/20 growth theorem, Agent31."""
from fractions import Fraction as F
b = F(43,20)
B = b + F(1,10000)
eps = F(1,400)
V = lambda t: sum((B**(-i) for i in range(t)), F(0))
f = lambda d,j: sum((b**(h-j) for h in range(1,d)), F(0))
checks = []
def check(label, pos, neg):
    gap = pos-neg
    assert gap > eps, (label, gap)
    checks.append((label,gap))
L = 2/b + b**(-4)/(1-b**(-2))
M = 1/b + b**(-2)/(1-b**(-2))
for t in range(1,7):
    r=t-1
    check(f'low small avoiding t={t}',V(t),L+min(r,2)/b**2+max(0,r-2)/b**3)
    check(f'low small containing t={t}',V(t),M+min(r,1)/b+min(max(r-1,0),1)/b**2+max(0,r-2)/b**3)
for j in range(1,7):
    check(f'low saturated j={j}',V(j),2*f(j,j)+sum((f(d,j) for d in range(j-3,1,-2)),F(0)))
check('low large',V(7),(2+b**(-3)/(1-b**(-2)))/(b-1))
check('high one',V(1),1/b)
for r in range(2,7):
    check(f'high small R={r}',V(r),2/b+(r-2)/b**2)
check('high large A',V(7),1/(b-1)+1/b)
for l in range(1,6):
    check(f'high large B l={l}',V(7),2/b+(l-1)/b**2+b**(-l)/(b-1))
check('high large C',V(7),(2+b**(-3)+b**(-5)+b**(-6)/(1-b**(-2)))/(b-1))
for j in (1,2):
    assert 1+F((2*j+3)*(j+3)**2,4) < 64*10000*eps*b**(j-1)
assert F(9,7)*F(6,5)**2 < b
for label,gap in checks:
    print(f'{label:30s} gap={float(gap):.9f}')
label, gap = min(checks,key=lambda t:t[1])
print(f'PASS {len(checks)} exact rational margins; minimum {label}: {float(gap):.9f} > {eps}')
