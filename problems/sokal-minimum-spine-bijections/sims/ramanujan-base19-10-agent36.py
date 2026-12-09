"""Exact rational margins for Agent36's exponent-growth base 19/10 theorem."""
from fractions import Fraction as F

b = F(19, 10)
B = b + F(1, 10**6)
u = lambda h: b**(-h)
l = lambda h: B**(-h)
v = lambda t: sum((l(h) for h in range(t)), F(0))
f = lambda d, j: sum((u(j-h) for h in range(1, d)), F(0))
finfty = lambda d: u(-d)/(b-1)
eps = F(1, 1000)
checks = []

def slots(offsets, start, extra=()):
    # All omitted virtual deficits exceed the first nine relevant deficits.
    result = sorted([r-d for d in offsets for r in range(start, 20)] + list(extra))
    assert result[8] < 19
    return result

def top(k, s):
    return sum((u(h) for h in s[:k]), F(0))

def check(name, pos, neg):
    gap = pos-neg
    assert gap > eps, (name, gap)
    checks.append((name, gap))

av0 = [0, 0] + list(range(-3, -25, -2))
co0 = [-1] + list(range(-3, -25, -2))
av1 = [0, -1] + list(range(-4, -25, -2))
co1 = list(range(-2, -25, -2))
allav = slots(av0, 1)
allco = slots(co0, 1, [1, 1]+list(range(2, 20)))
exav = slots(av0, 2)
exco = slots(co0, 2, [1]+list(range(2, 20)))
exav1 = slots(av1, 2)
exco1 = slots(co1, 2, [1]+list(range(2, 20)))
fa = 2*u(1)+u(4)/(1-u(2))
fc = u(1)+u(2)/(1-u(2))
fa1 = u(1)+u(2)+u(5)/(1-u(2))
fc1 = u(1)+u(3)/(1-u(2))

for t in range(1, 9):
    check(f'low close {t} r0', v(t), max(top(t, allav), top(t, allco)))
    check(f'low close {t} r1', v(t)+l(3), max(top(t+1, allav), top(t+1, allco)))
    check(f'low close {t} r2+', v(t)+l(3)+l(4),
          max(fa+top(t-1, exav), fc+top(t-1, exco)))
    check(f'low separated {t}', v(t),
          max(fa1+top(t-1, exav1), fc1+top(t-1, exco1)))

def close_f(j):
    return 2*f(j,j)+sum((f(d,j) for d in range(j-3,1,-2)),F(0))

def near_f(j):
    return f(j,j)+f(j-1,j)+f(j-2,j)+sum((f(d,j) for d in range(j-5,1,-2)),F(0))

for j in range(1, 5):
    check(f'low saturated {j}', v(j), close_f(j))
check('low separated long', v(4), finfty(0)+finfty(-1)+finfty(-4)/(1-u(2)))
near = finfty(0)+finfty(-1)+finfty(-2)+finfty(-5)/(1-u(2))
full = 2*finfty(0)+finfty(-3)/(1-u(2))
check('low near long', v(9), near)
check('low far long', v(6)+l(2)*v(3), full)
for j in range(5, 9):
    check(f'low near saturated {j}', v(j), near_f(j))
    check(f'low far saturated {j}', v(j-1)+l(2)*v(2), close_f(j))

check('high R1', v(1), u(1))
for R in range(2, 6):
    check(f'high R{R}', v(R), 2*u(1)+(R-2)*u(2))
A0 = finfty(0)+u(1)
A1 = max(finfty(-h)+2*u(1)+(h-1)*u(2) for h in range(1,5))
correction = (2-b)*u(6)
G_h = 2*finfty(0)+finfty(-3)+finfty(-5)+u(6)+finfty(-6)/(1-u(2))+3*correction
S_h = finfty(0)+finfty(-1)+finfty(-4)+finfty(-5)/(1-u(2))+3*correction
check('high separated long', v(6), max(A0,A1,S_h))
check('high close R6', v(5)+l(2), 2*u(1)+4*u(2))
cap = sorted([max(2,r-d) for d in [1,1]+list(range(-2,-25,-2)) for r in range(1,20)])
assert cap[:8] == [2]*6+[3]*2
for R in (7,8):
    check(f'high close R{R}', v(R-2)+l(2)+l(3), 2*u(1)+4*u(2)+(R-6)*u(3))
check('high close R>=9', v(7)+l(2)+l(3), max(A0,A1,G_h))

assert l(2)*v(3) > u(6)+u(7)+u(8)
assert l(2)*v(2) > u(4)
assert l(2) > u(5)
assert l(2)+l(3) > u(5)+u(6)
assert 1 > u(1)+u(2)
assert l(2) > l(3)+l(4)
for j in (1,2):
    assert 2+F((2*j+3)*(j+3)**2,4) < 64*10**6*eps*b**(j-1)
assert F(9,7)*F(6,5)**2 < b
assert len(checks)==57
name,gap=min(checks,key=lambda t:t[1])
print(f'PASS {len(checks)} exact margins, minimum {name} {float(gap):.10f} > {eps}')
