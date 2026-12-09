"""Exact arithmetic checks for the p=6 to q=4 comparison."""
from fractions import Fraction as Q
from collections import defaultdict

def mul(a,b):
    c=defaultdict(int)
    for i,x in a.items():
        for j,y in b.items():
            c[i+j]+=x*y
    return {i:x for i,x in c.items() if x}
def sub(a,b):
    c=defaultdict(int,a)
    for i,x in b.items(): c[i]-=x
    return {i:x for i,x in c.items() if x}
def diff(a):
    return {i-1:i*x for i,x in a.items() if i}
n={12:2,2:12,0:10}
d={12:3,3:12,0:9}
# x^4 P(x+1/x)
p={8:3,7:-5,6:-3,4:8,2:-3,1:-5,0:3}
rhs={1:72}
for z in ({1:1,0:1},{2:1,0:1},{2:1,1:-1,0:1},p):
    rhs=mul(rhs,z)
assert sub(mul(diff(n),d),mul(n,diff(d)))==rhs
def P(y): return 3*y**4-5*y**3-15*y**2+15*y+20
def N(x): return 2*x**12+10+12*x*x
def D(x): return 3*x**12+9+12*x**3
l,u=Q(1862524300109,10**12),Q(1862524300111,10**12)
assert 1<l<u and P(l+1/l)<0<P(u+1/u)
mlo,mhi=N(l)/D(u),N(u)/D(l)
Mlo,Mhi=N(1/u)/D(1/l),N(1/l)/D(1/u)
assert 0<mlo<mhi<Q(2,3) and Q(10,9)<Mlo<Mhi
# Agent 7's independently checked C4 isolator.
q4_upper=Q(146710994897,10**11)
assert Q("1.467109948968553008895188753266556291495220863")<q4_upper
assert q4_upper*Mhi/mlo<Q(2732528,10**6)
print("PASS: exact derivative identity, root bracket, scalar extrema and C6<2.732528")
