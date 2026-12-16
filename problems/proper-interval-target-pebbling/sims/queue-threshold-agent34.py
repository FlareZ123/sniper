"""Exact directed queue sweep and parametric source threshold.
Run as: python3 queue-threshold-agent34.py (networkx for dual diagnostics only).
L[v] is the leftmost neighbor, L[0]=0, 0<=L[v]<v for v>0,
nondecreasing. s=C-D. Source variable p is added at last vertex.
"""
from collections import deque
from dataclasses import dataclass
from fractions import Fraction as F
from random import Random
from math import ceil


def sign(x):
    return (x > 0) - (x < 0)


def sweep(L, s, p=0, *, real=False, cmp=sign, record=False):
    """Returns signed sink balance or None (internal infeasibility), moves.
    If real=True, p and s are exact fractions or symbolic affine expressions.
    Batches are (source,destination,count) in legal execution order.
    """
    n = len(s)
    Q = deque()  # (expiry, source, count), nonincreasing expiry
    moves = [[] for _ in s] if record else None
    zero = p * 0
    def assign(v, w, amount):
        if record and cmp(amount) > 0:
            moves[v].append((v, w, amount))
    for w in range(n-1, -1, -1):
        t = s[w] + (p if w == n-1 else zero)
        while Q and Q[0][0] == w:
            _, v, a = Q.popleft()
            t += a
            assign(v, w, a)
        if w == 0:
            assert not Q
            return t, ([] if moves is None else [x for M in reversed(moves) for x in M])
        need = -t if cmp(t) < 0 else (zero if real else t % 2)
        while Q and cmp(need) > 0:
            e, v, a = Q[0]
            if cmp(a-need) <= 0:
                Q.popleft()
                t += a
                need -= a
                assign(v,w,a)
            else:
                Q[0] = (e,v,a-need)
                t += need
                assign(v,w,need)
                need = zero
        if cmp(t) < 0:
            return None, []
        a = t/2 if real else t//2
        if cmp(a) > 0:
            assert not Q or Q[-1][0] >= L[w]
            Q.append((L[w],w,a))
    raise AssertionError('unreachable')


def feasible(L,s,p,real=False):
    v,_=sweep(L,s,p,real=real)
    return v is not None and v>=0


@dataclass(frozen=True)
class Aff:
    a: F
    b: F
    @staticmethod
    def cast(x):
        return x if isinstance(x,Aff) else Aff(F(0),F(x))
    def __add__(self, x):
        x=Aff.cast(x);return Aff(self.a+x.a,self.b+x.b)
    __radd__=__add__
    def __neg__(self):return Aff(-self.a,-self.b)
    def __sub__(self,x):return self+-Aff.cast(x)
    def __rsub__(self,x):return Aff.cast(x)+-self
    def __mul__(self,x):return Aff(self.a*x,self.b*x)
    __rmul__=__mul__
    def __truediv__(self,x):return Aff(self.a/x,self.b/x)
    def at(self,x):return self.a*x+self.b


def fractional_threshold(L,s):
    n=len(s)
    def oracle(p):return feasible(L,s,F(p),real=True)
    if oracle(0):return F(0)
    lo=F(0);hi=F(sum(max(0,-x) for x in s)*(1<<(n-1)))
    assert oracle(hi)
    calls=0
    def compare(x):
        nonlocal lo,hi,calls
        x=Aff.cast(x)
        if not x.a:return sign(x.b)
        t=-x.b/x.a
        if lo<t<hi:
            calls+=1
            if oracle(t):hi=t
            else:lo=t
        return sign(x.at((lo+hi)/2))
    g,_=sweep(L,s,Aff(F(1),F(0)),real=True,cmp=compare)
    assert g is None or compare(g)<0
    assert calls<=12*n
    return hi


def integer_threshold(L,s,cap=None):
    n=len(s)
    lo=ceil(fractional_threshold(L,s))
    hi=lo+2*n*(1<<(n-1))
    if cap is not None:hi=min(hi,cap)
    if hi<lo or not feasible(L,s,hi):return None
    while lo<hi:
        m=(lo+hi)//2
        if feasible(L,s,m):hi=m
        else:lo=m+1
    return lo


def exact_dual(L,s):
    import networkx as nx
    n=len(s);e=n-1;H=nx.DiGraph();S='s';T='t';H.add_nodes_from((S,T))
    weights={(v,j):(-s[v])*(1<<max(0,j+e-1)) for v in range(n) for j in range(-e,e+1)}
    M=1+sum(abs(x) for x in weights.values());positive=0
    for z,b in weights.items():
        H.add_node(z)
        if b>0:H.add_edge(S,z,capacity=b);positive+=b
        elif b<0:H.add_edge(z,T,capacity=-b)
    for v in range(n):
        for j in range(-e,e+1):
            if j>-e:H.add_edge((v,j),(v,j-1),capacity=M)
            if v==n-1 and j>0:H.add_edge((v,j),T,capacity=M)
    for v in range(1,n):
        for w in range(L[v],v):
            for j in range(-e,e+1):H.add_edge((w,j),(v,max(-e,j-1)),capacity=M)
    val,_=nx.minimum_cut(H,S,T,flow_func=nx.algorithms.flow.edmonds_karp)
    return F(positive-val,1<<e)


def eager(L,s,p):
    c=list(s);c[-1]+=p
    for v in range(len(s)-1,0,-1):
        if c[v]<0:return None
        r=c[v]//2
        for w in range(v-1,L[v]-1,-1):
            d=-c[w] if c[w]<0 else c[w]%2
            x=min(r,d);c[w]+=x;r-=x
        c[L[v]]+=r
    return c[0]


def check_witness(L,C,D,p,moves):
    c=list(C);c[-1]+=p
    for v,w,m in moves:
        assert L[v]<=w<v and m>=0 and 2*m<=c[v]
        c[v]-=2*m;c[w]+=m
    assert all(c[i]>=D[i] for i in range(1,len(c)))
    return c[0]-D[0]


def literal_directed(L,C,D):
    n=len(C);seen={tuple(C)};todo=[tuple(C)]
    while todo:
        a=todo.pop()
        if all(x>=y for x,y in zip(a,D)):return True
        for v in range(1,n):
            if a[v]>=2:
                for w in range(L[v],v):
                    b=list(a);b[v]-=2;b[w]+=1;b=tuple(b)
                    if b not in seen:seen.add(b);todo.append(b)
    return False


def random_L(r,n):
    L=[0]*n
    for v in range(1,n):L[v]=r.randrange(L[v-1],v)
    return L


def main():
    r=Random(347421)
    for z in range(50000):
        n=r.randrange(1,18);L=random_L(r,n)
        C=[r.randrange(50) for _ in L];D=[r.randrange(30) for _ in L];p=r.randrange(1000)
        s=[x-y for x,y in zip(C,D)]
        g,M=sweep(L,s,p,record=True)
        assert g==eager(L,s,p),(L,s,p,g,eager(L,s,p))
        if g is not None:
            assert check_witness(L,C,D,p,M)==g and len(M)<=2*n
    for z in range(5000):
        n=r.randrange(1,7);L=random_L(r,n)
        C=[0]*n;D=[0]*n
        for _ in range(r.randrange(9)):C[r.randrange(n)]+=1
        for _ in range(r.randrange(9)):D[r.randrange(n)]+=1
        s=[x-y for x,y in zip(C,D)]
        assert feasible(L,s,0)==literal_directed(L,C,D),(L,C,D)
    for z in range(500):
        n=r.randrange(1,13);L=random_L(r,n)
        K=10**100 if z>=350 else 50
        s=[r.randrange(-K,K+1) for _ in L]
        f=fractional_threshold(L,s);assert f==exact_dual(L,s),(L,s,f,exact_dual(L,s))
        k=integer_threshold(L,s);assert feasible(L,s,k) and (k==0 or not feasible(L,s,k-1))
        for cap in (max(0,k-1),k,k+1):
            assert integer_threshold(L,s,cap)==(k if cap>=k else None)
    print('PASS 50000 eager comparisons and witnesses, 5000 literal reachability tests, 500 exact dual/threshold tests (150 100-digit), 1500 cap tests')

if __name__=='__main__':main()
