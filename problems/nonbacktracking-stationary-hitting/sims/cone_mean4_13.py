"""Exact arithmetic and finite order gate for the (2,3,7) mean-four cone."""
from fractions import Fraction as F
from math import lcm
from functools import lru_cache
from collections import Counter
import sympy as sp

def mul(x,y,m):
    a,b=x;c,d=y
    return ((a*c-b*d)%m,(a*d+b*c)%m)
def power(x,k,m):
    z=(1,0)
    while k:
        if k&1:z=mul(z,x,m)
        x=mul(x,x,m);k>>=1
    return z

def period(p,r):
    assert p>=11 and r>=1
    m=p**r;v=pow(5,-1,m);x=(-3*v%m,4*v%m)
    n=(p-1 if p%4==1 else p+1)*p**(r-1)
    assert power(x,n,m)==(1,0)
    for q in sp.factorint(n):
        while n%q==0 and power(x,n//q,m)==(1,0):n//=q
    return n

def periods(N):
    out=[]
    for p,r in sp.factorint(7*N-8).items():
        if p==5:
            if r>=2:return None
        elif p==2:
            if r>=5:out.append(2**(r-5))
        elif p==3:
            if r>=2:out.append(4*3**(r-1))
        else:
            assert p>=11
            out.append(period(p,r))
    assert out or 7*N-8<=240
    return out

def min_cycle_length(N):
    gap=F(36*N*N-47*N-48,15*N*(3*N-4)*(3*N+8))
    assert gap>0
    b=F(4*N,3*N-4)+F(28,5)
    det0,det1=F(1),b;ell=2
    while F(2**(ell-2),1)/det1>gap:
        det0,det1=det1,b*det1-4*det0;ell+=1
    return max(ell,6 if N>=40 else 5 if N>=10 else 4)

def min_cost(ords,g):
    ords=tuple(sorted(set(ords)|{1}))
    ords=tuple(m for m in ords if not any(n!=m and n%m==0 for n in ords))
    k=len(ords)
    costs=[]
    for mask in range(1,1<<k):
        d=lcm(*(ords[i] for i in range(k) if mask>>i&1))
        costs.append((mask,d*((g+d-1)//d)))
    @lru_cache(None)
    def dp(state):
        if not any(state):return 0
        return min(c+dp(tuple(max(0,a-(mask>>i&1)) for i,a in enumerate(state))) for mask,c in costs if any(a and mask>>i&1 for i,a in enumerate(state)))
    return dp((2,)*k)

def check(N):
    # 3N = 13L + 4B, L>=1. H=(4L+B)/3>=5.
    # B decreases and H=(L+N)/4 increases with L; optimize B by smallest feasible L.
    L=(-N)%4 or 4
    while N+L<20:L+=4
    B=(3*N-13*L)//4
    if B<0:return 'size'
    pp=periods(N)
    if pp is None:return '5-power'
    if min_cost(pp,min_cycle_length(N))>B:return 'cycle budget'
    return 'survives'

if __name__=='__main__':
    assert [(d,(d+8)//7) for d in sp.divisors(240) if (d+8)%7==0 and (d+8)//7>=8]==[(48,8)]
    N=sp.symbols('N'); a=225*N**5-2385*N**4-588*N**3+32208*N**2-64192*N+35840;b=225*N**5-9270*N**4+17568*N**3+50592*N**2-144128*N+87040
    for p,j in [(a,10),(b,40)]:assert all(v>=0 for v in sp.Poly(p.subs(N,N+j),N).all_coeffs())
    assert sp.expand(((-3+4*sp.I)/5)**4-1)==(-1152+336*sp.I)/625
    vals=[(n,check(n)) for n in range(8,10001)]
    print(Counter(c for _,c in vals));print('first survivors',[n for n,c in vals if c=='survives'][:50])
