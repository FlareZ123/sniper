"""Exact radical/interval certificates for the dense-cactus ESO theorem.
Cactus enumeration (optional) adapted from Agent 8's existing census.
No floating point comparison is used for any certificate.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from math import isqrt
from functools import lru_cache

class Rad:
    def __init__(self, value=0, radicand=1):
        if isinstance(value, Rad):
            self.c = value.c.copy()
        elif isinstance(value, dict):
            self.c = {a: Q(b) for a,b in value.items() if b}
        else:
            self.c = {} if not value else {radicand: Q(value)}
    def __add__(self, other):
        other=Rad(other); out=self.c.copy()
        for r,v in other.c.items():out[r]=out.get(r,0)+v
        return Rad(out)
    __radd__=__add__
    def __neg__(self):return Rad({r:-v for r,v in self.c.items()})
    def __sub__(self,o):return self+-Rad(o)
    def __rsub__(self,o):return Rad(o)+-self
    def __mul__(self,o):return Rad({r:v*o for r,v in self.c.items()})
    __rmul__=__mul__
    def __eq__(self,o):return self.c==Rad(o).c
    def __repr__(self):return repr(self.c)
    def interval(self,scale=10**12):
        l=u=Q(0)
        for r,a in self.c.items():
            z=isqrt(r*scale*scale)
            lo=Q(z,scale); hi=lo if z*z==r*scale*scale else Q(z+1,scale)
            if a<0:lo,hi=hi,lo
            l+=a*lo;u+=a*hi
        return l,u
    def sign(self):
        if not self.c:return 0
        for scale in [10**8,10**12,10**18,10**30,10**60]:
            l,u=self.interval(scale)
            if l>0:return 1
            if u<0:return -1
        raise ArithmeticError(f'unresolved interval: {self}')
    def __lt__(self,o):return (self-o).sign()<0
    def __gt__(self,o):return (self-o).sign()>0

@lru_cache(None)
def sqrt(m):
    square=1
    for a in range(2,isqrt(m)+1):
        if m%(a*a)==0:square=a
    return Rad(square,m//(square*square))
@lru_cache(None)
def f(i,j):return (i+j)*sqrt(i*i+j*j)
def g(i):return i*(f(i,2)-Q(1,2)*f(2,2))
def delta(i,j):return f(i,j)-f(i,2)-f(j,2)+f(2,2)
C=delta(3,3); A=delta(3,4)-C; B=delta(4,4)-2*delta(3,4)+C; eps=A-C
alpha=2*g(2)-g(4); beta=g(4)-g(2); gamma=g(3)-g(2); K=beta-2*gamma

def verify_constants():
    assert C>0 and A>B and B>eps and eps>0
    assert K>11 and K<22 and gamma<26 and alpha<0
    assert Q(1,2)*f(2,2)<6
    assert f(2,2)-f(1,2)>Q(9,2)
    assert 2*C+6*A+2*B+delta(4,4)<11
    assert 2*C+7*A+2*B<Q(81,10)
    assert C+4*A+B<Q(9,2)
    assert 2*C+3*A<Q(37,10)
    expected={(1,0):21,(2,0):6,(3,0):2,(4,0):20,(4,1):18,
              (5,0):61,(5,1):61,(5,2):44,(6,0):134,(6,1):136,
              (6,2):121,(6,3):107}
    for d in range(1,7):
        for c in range(d//2+1):
            b=d-2*c;r=b if c!=1 else max(0,b-1)
            q=g(d)-alpha-beta*c-gamma*b
            loss=Q(81,10)*(c==0)+Q(9,2)*max(0,c-2)+Q(37,10)*r+4*(d==1)+b*max(0,d-4)
            gap=q-loss
            if (c,b) in {(1,0),(1,1),(2,0)}:assert gap==0
            else:
                assert gap>expected[d,c], (d,c,b,gap,expected[d,c])
                print(f'd={d}, c={c}, b={b}: gap > {expected[d,c]}')
    print('Exact interval certificates passed.')

def parameters(n,k):
    s=n-1-2*k;x=3*k-n
    assert k>=2 and s>=0 and x>=1
    t=max(0,min(x-2,s-x+1)) if x>=2 else 0
    u=max(0,x-s-1+t) if x>=2 else 0
    return s,x,t,u

def bound(n,k):
    s,x,t,u=parameters(n,k)
    base=(k+2)*g(2)+2*s*g(3)+x*g(4)+C*s
    if k==2:return base
    p=C*(k-2)+A*(2*x-2)
    return base+p+(A if x==1 else -eps*t+B*u)

def ideal(gx,n,k,check_stats=True):
    import networkx as nx
    s,x,t,u=parameters(n,k)
    cycles=[b for b in nx.biconnected_components(gx) if len(b)>=3]
    if len(cycles)!=k or any(len(b)!=3 for b in cycles):return False
    cy=defaultdict(list)
    for i,cyc in enumerate(cycles):
        for v in cyc:cy[v].append(i)
    bridge_count=Counter(v for e in nx.bridges(gx) for v in e)
    for v in gx:
        if (len(cy[v]),bridge_count[v]) not in {(1,0),(1,1),(2,0)}:return False
    if not check_stats:return True
    if k==2:return True
    stats=[]
    for cyc in cycles:
        a=sum(len(cy[v])==2 for v in cyc)
        b=sum(bridge_count[v]==1 for v in cyc)
        stats.append((a,b))
    return (sum(a+b==3 for a,b in stats)==t and
            sum(a for a,b in stats if a+b==3)==0 and
            sum(a==1 and b==0 for a,b in stats)==min(t+2,x) and
            sum(a*(a-1)//2 for a,b in stats)==u)

def score(gx):return sum(f(gx.degree[v],gx.degree[w]) for v,w in gx.edges())

def census(N):
    from census import cactus_census
    total=ties=cases=0
    for n,graphs in cactus_census(N):
        local=0
        observed=set()
        for gx in graphs:
            k=gx.number_of_edges()-n+1
            if k<2 or n>=3*k:continue
            total+=1;local+=1
            v=score(gx); b=bound(n,k)
            assert not v<b, ('below bound',n,k,v,b,gx.edges())
            same=v==b
            assert same==ideal(gx,n,k), ('equality mismatch',n,k,v,b,gx.edges())
            if same:ties+=1;observed.add(k)
        expect=set(range(n//3+1,(n-1)//2+1))-{0,1}
        assert observed==expect,(n,observed,expect)
        cases+=len(observed)
        print(f'n={n}: {len(graphs)} cacti, {local} dense, cumulative {ties} minimizers, {cases} classes',flush=True)
    print(f'PASS: {total} dense cacti, {cases} classes, {ties} equality graphs')

if __name__=='__main__':
    import sys
    verify_constants()
    if len(sys.argv)>1:census(int(sys.argv[1]))
