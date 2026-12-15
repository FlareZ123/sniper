"""Exact standard-library replay of the low-pair feedback certificate."""
from fractions import Fraction as F
from itertools import product
from math import comb

p=F(41,200)
t=1-p
A=range(3,7)
T=list(product(A,A))
L=dict(zip(A,map(lambda n:F(n,10**9),[816919883,825780239,878501705,993968742])))
P=dict(zip(T,map(lambda n:F(n,10**9),[59037516,65095687,59317846,57894586,66505182,68490255,73692416,69842402,83060658,75753573,79122622,88893220,101172256,96074083,88301918,96161234])))
H=dict(zip(range(7,14),map(lambda n:F(n,10**9),[39056456,100,-33188021,-54949685,-73044592,-84653779,-94190102])))
def repair(x,y,prefer):
    if x==0: return True,y==0
    if y==0: return False,True
    if x==2: return False,y!=2
    if y==2: return True,False
    return prefer,not prefer
def valid(x,y,i,j):
    return (i or x+j>=2) and (j or y+i>=2)
def pref(a,b):
    return F(1,2) if a==b else F(a>b)
def z(a): return t**(a-1)
def o(a): return (a-1)*p*t**(a-2)
def u(a): return 1-z(a)-o(a)
def c(a,b): return 1-u(a)*u(b)+z(a)*z(b)
def s(a,b): return t**(a-2)+(a-2)*p*t**(a-3)*(u(b)+pref(a,b)*o(b))
def r(d,x,y): return t**(d-1)*(1-x*y)+(d-2)*p*t**(d-2)*(1-x)*(1-y)
def f(d): return t**(d+1)+d*p*t**d

def countlaw(n):
    return [t**n,n*p*t**(n-1),1-t**n-n*p*t**(n-1)] if n else [F(1),F(0),F(0)]

def enumerate_low(a,b,absent=False):
    """Literal seed-space enumeration; one specified high neighbor of x absent if requested."""
    nx=a-1-int(absent)
    ny=b-1
    ex=ey=F(0)
    for flags in product((0,1),repeat=nx+ny):
        prob=p**sum(flags)*t**(nx+ny-sum(flags))
        x,y=min(2,sum(flags[:nx])),min(2,sum(flags[nx:]))
        for prefer,w in ((True,pref(a,b)),(False,1-pref(a,b))):
            i,j=repair(x,y,prefer)
            ex+=prob*w*i
            ey+=prob*w*j
    return ex,ey

def main():
    for x,y,prefer in product(range(3),range(3),(False,True)):
        i,j=repair(x,y,prefer)
        cost=0 if x==y==2 else 2 if x==y==0 else 1
        assert valid(x,y,i,j) and i+j==cost
        assert all(ii+jj>=cost for ii,jj in product((False,True),repeat=2) if valid(x,y,ii,jj))
    for a,b in T:
        ex,ey=enumerate_low(a,b)
        assert ex+ey==c(a,b)
        assert enumerate_low(a,b,True)[0]==s(a,b)
        assert L[a]+L[b]-(a-1)*P[a,b]-(b-1)*P[b,a]>=c(a,b)
    for d,ta,tb in product(range(7,14),T,T):
        x,y=s(*ta),s(*tb)
        value=r(d,x,y)
        assert H[d]+P[ta]+P[tb]>=value
        assert (r(d,x,x)+r(d,y,y))/2-value==t**(d-2)*((d-2)*p-t)*(x-y)**2/2
        law=countlaw(d-2)
        assert value==t*(law[0]*(1-x*y)+law[1]*(1-x)*(1-y))
    bound=24*p+sum(map(f,range(14,31)))+sum(L.values())+sum(H.values())
    assert bound==F(1928233227204994241117658322763781440274062150262252064947824566597792589,214748364800000000000000000000000000000000000000000000000000000000000000)
    assert bound<9
    assert F(1,2)*sum(F(624,1000)**(a-1) for a in A)>F(103,1000)
    print("PASS 18 repair profiles, 16 literal low laws, 16 low dual, 1792 high dual; bound =",bound, "=",float(bound))
if __name__=="__main__": main()
