"""Exact finite check for the corank-two inverse-Z theorem."""
from math import comb
from functools import lru_cache

def C(n,k):return comb(n,k) if 0<=k<=n else 0

@lru_cache(None)
def D(n,p,i):
    l=n-p
    return sum(C(p,t)*(p-t-1)*max(0,C(l,i-t)-C(l,i+1-t)) for t in range(p-1))

def Y(ps):
    n=sum(ps);r=n-2;B=sum(ps[i]*ps[j] for i in range(len(ps)) for j in range(i))
    y=[B*C(r,i)-(n-i-1)*C(n,i)+sum(D(n,p,i) for p in ps) for i in range(r//2+1)]
    return y+y[-2::-1] if r%2==0 else y+y[::-1]

def partitions(n,mi=1):
    if n==0:
        yield ();return
    for p in range(mi,n+1):
        for q in partitions(n-p,p):yield (p,)+q

def lattice(ps):
    n=sum(ps);full=(1<<n)-1;groups=[];k=0
    for p in ps:
        groups.append(((1<<p)-1)<<k);k+=p
    def rr(S):return S.bit_count()+min(2,sum(bool((full^S)&g) for g in groups))-2
    flats=[S for S in range(full+1) if all(rr(S|1<<j)>rr(S) for j in range(n) if not(S>>j&1))]
    flats.sort(key=lambda S:(rr(S),S));return flats,[rr(s) for s in flats]

if __name__=='__main__':
    from paving_verify import poly_from_lattice
    count=0
    for n in range(3,10):
        for ps in partitions(n):
            if len(ps)<2 or max(ps)>n-2:continue
            assert Y(ps)==poly_from_lattice(*lattice(ps)),ps
            count+=1
    print('independent lattice checks through n=9:',count)
    count=0;ineq=0
    for n in range(3,24):
        for ps in partitions(n):
            if len(ps)<2 or max(ps)>n-2:continue
            y=Y(ps);assert min(y)>0,ps
            for i in range(1,len(y)-1):
                assert y[i]**2>y[i-1]*y[i+1],(ps,i,y)
                ineq+=1
            count+=1
    print('finite partitions n<=23:',count,'strict inequalities:',ineq)
    from fractions import Fraction as F
    c=0
    for l in range(2,501):
        v=[max(F(0),F(2*k+1-l,k+1)) for k in range(l+1)]
        for k in range(l):
            assert 0<=2*(l-k)*(v[k+1]-v[k])<=4
            if k+2<=l:
                assert (l-k)*(l-k-1)*(v[k+2]-2*v[k+1]+v[k])<=l+1
            c+=1
    print('local v checks:',c)
