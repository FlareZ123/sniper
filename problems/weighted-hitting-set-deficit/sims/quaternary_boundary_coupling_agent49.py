from fractions import Fraction as F
from itertools import product
from pathlib import Path
import runpy

# Replay exact depth-four hull inequalities used here.
runpy.run_path(str(Path(__file__).with_name("quaternary_cavity_hull_agent49.py")))
x=F(1,4)
for t in range(1,5):
    tv=F(0)
    for bits in product((0,1),repeat=t):
        k=sum(bits)
        cat=(1-t*x if k==0 else x if k==1 else 0)
        iid=x**k*(1-x)**(t-k)
        tv+=max(0,cat-iid)
    assert tv==t*x*(1-(1-x)**(t-1))
    assert tv<=t*(t-1)*x*x
P4=4*3**3; P5=4*3**4
P45=3*P4; P55=3*P5//2
err=2*P45*x**9+2*P55*x**10
assert err==F(891,262144)

def exp_lo(t,N):
    term=F(1); s=term
    for k in range(1,N+1):
        term*=t/k; s+=term
    return s
def exp_hi(t,N):
    term=F(1); s=term
    for k in range(1,N+1):
        term*=t/k; s+=term
    next_=term*t/(N+1)
    return s+next_/(1-t/(N+2))
H=F(22933,100000); L=F(693148,1000000); Llo=F(693147,1000000)
assert exp_lo(L,16)>2 and exp_hi(Llo,16)<2
assert (1-1/exp_hi(F(1),16))*exp_hi(2*H,16)<1
assert exp_lo(F(71,10),30)>1200
lam=F(1,1200)
C=L*(F(3143,10000)+err)+2*lam/3+F(71,10)/(9*4**4)*F(3,4)**4/(1-F(3,4))
K=Llo*F(18,1000)
assert C==F(82821632124821,368640000000000)
assert C<F(2247,10000) and C<H and 51*C<50*H
M=[F(0),F(3,16),F(543,2000),F(296177,10**6),F(3143,10000)]
for d in range(5):
    assert M[d]<=F(3143,10000)-F(18,1000)*(4-d)
def moore(d):
    return 1+d*sum((d-1)**i for i in range(4))
orders=0
for a,b,cap in [(13,21,F(5,2)),(23,45,F(3)),(47,49,F(31,10))]:
    assert moore(cap)>b
    for n in range(a,b+1,2):
        assert (n-1)*H-n*(C-K*(4-cap))>0
        orders+=1
    print("range",a,b,"cap",cap,"Moore",moore(cap))
assert orders==19
print("PASS",err,C,K,orders)
