"""Exact rational gaps in Agent31's base-two growth proof."""
from fractions import Fraction as F
E = lambda k:F(1,2**k) if k>=0 else F(2**(-k))
V = lambda t: 2-E(t-1)
f = lambda d,j: sum((E(j-h) for h in range(1,d)),F(0))
eps=F(1,512)
checks=[]
def check(name,pos,neg):
    gap=pos-neg;assert gap>eps,(name,gap);checks.append((name,gap))
first_avoid=F(13,12);first_contain=F(5,6)
extras_avoid=[E(k) for k in (2,2,3,3,4,4,5)]
extras_contain=[E(k) for k in (1,2,3,3,4,4,5)]
assert extras_avoid==sorted([E(-d+r) for d in (0,0,-3,-5,-7,-9,-11,-13) for r in range(2,12)],reverse=True)[:7]
assert extras_contain==sorted([E(1),*[E(r) for r in range(2,12)],*[E(-d+r) for d in (-1,-3,-5,-7,-9,-11,-13) for r in range(2,12)]],reverse=True)[:7]
check('low one R=1',1,E(1))
check('low one separated',1,max(F(43,48),first_contain))
check('low one cofactor',1+E(3),max(first_avoid,first_contain))
for t in range(2,9):
    check(f'low small t={t}',V(t),max(first_avoid+sum(extras_avoid[:t-1]),first_contain+sum(extras_contain[:t-1])))
check('low separated t>=4',V(4),F(43,24))
for j in range(1,5):
    check(f'low saturated j={j}',V(j),2*f(j,j)+sum((f(d,j) for d in range(j-3,1,-2)),F(0)))
for j in range(5,9):
    check(f'low saturated cofactor j={j}',V(j-1)+E(3)+E(4),2*f(j,j)+sum((f(d,j) for d in range(j-3,1,-2)),F(0)))
check('low long cofactor',V(7)+E(3)+E(4),F(13,6))
check('low near full proper capacity',V(5),max(F(7,4),F(7,6)))
check('high one',V(1),E(1))
for r in range(2,6):check(f'high small R={r}',V(r),1+(r-2)*E(2))
check('high R=6 cofactor',V(5)+E(2),2)
A=F(3,2)
B=max(1+(l-1)*E(2)+E(l) for l in range(1,5))
C=2+E(3)+E(5)+E(6)+E(6)/(1-E(2))
Cs=1+E(1)+E(2)+E(5)+E(6)+E(6)/(1-E(2))
check('high separated large',V(6),max(A,B,Cs))
check('high cofactor large',V(6)+E(2),max(A,B,C))
for t in range(9,20):assert V(t-2)+E(3)+E(4)>V(t)
for j in range(5,9):assert V(j-1)+E(3)+E(4)>V(j)
for r in range(6,20):assert V(r-1)+E(2)>V(r)
# Beyond the finite checks above the differences in the V terms only decrease.
for j in (1,2):assert 2+F((2*j+3)*(j+3)**2,4) < 64*10000*eps*2**(j-1)
assert F(9,7)*F(6,5)**2<2
for name,gap in checks:print(f'{name:35s} {gap!s:>10s} {float(gap):.9f}')
name,gap=min(checks,key=lambda t:t[1]);print(f'PASS {len(checks)} exact margins, minimum {name} {gap} > {eps}')
