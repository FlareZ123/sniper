"""Independent monomial-basis check of circular LLT omega cycle correction.
Arithmetic variable is q=t-1; no symmetric-function package is used.
All ordinary and strict/weak corner decorations through n=4.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
from math import comb


def polyadd(a,b,sgn=1):
    out = list(a)+[0]*max(0,len(b)-len(a))
    for i,v in enumerate(b): out[i]+=sgn*v
    while out and not out[-1]: out.pop()
    return tuple(out)


def polymul(a,b):
    if not a or not b: return ()
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    while out and not out[-1]: out.pop()
    return tuple(out)


@lru_cache(None)
def binomial(k): return tuple(comb(k,j) for j in range(k+1))


def addterm(d,c,p,s=1): d[c]=polyadd(d.get(c,()),p,s)


@lru_cache(None)
def ordered_colorings(n):
    out=[]
    for k in range(1,n+1):
        for f in product(range(k),repeat=n):
            c=tuple(f.count(i) for i in range(k))
            if min(c)>0: out.append((f,c))
    return out


@lru_cache(None)
def coarsen(c):
    if len(c)==1: return (c,)
    return tuple((c[0],)+x for x in coarsen(c[1:]))+coarsen((c[0]+c[1],)+c[2:])


def acyclic(n,arcs):
    indeg=[0]*n
    adj=[[] for _ in range(n)]
    for u,v in arcs: indeg[v]+=1; adj[u].append(v)
    zero=[i for i in range(n) if indeg[i]==0]
    seen=0
    while zero:
        u=zero.pop(); seen+=1
        for v in adj[u]:
            indeg[v]-=1
            if not indeg[v]: zero.append(v)
    return seen==n


@lru_cache(None)
def tie_poly(n,E,S,W):
    """Sum q^|A|(-1)^|B| over acyclic S+A+B, using only tied arcs."""
    out=[0]*(len(E)+1)
    for a in range(1<<len(E)):
        ea=tuple(e for i,e in enumerate(E) if a>>i&1)
        for b in range(1<<len(W)):
            wb=tuple(e for i,e in enumerate(W) if b>>i&1)
            if acyclic(n,S+ea+wb): out[a.bit_count()]+=(-1)**b.bit_count()
    while out and not out[-1]: out.pop()
    return tuple(out)


def check(n,E,S,W):
    G={}; R={}
    for f,c in ordered_colorings(n):
        a=sum(f[u]<f[v] for u,v in E)
        p=binomial(a)
        if all(f[u]<f[v] for u,v in S) and all(f[u]>=f[v] for u,v in W):
            addterm(G,c,p)
        if any(f[u]>f[v] for u,v in S) or any(f[u]<f[v] for u,v in W):
            continue
        tie=lambda es: tuple((u,v) for u,v in es if f[u]==f[v])
        p=polymul(p,tie_poly(n,tie(E),tie(S),tie(W)))
        addterm(R,c,p)
    # omega M_alpha = (-1)^(n-l(alpha)) sum_{beta coarsens alpha} M_beta.
    O={}
    for c,p in G.items():
        for b in coarsen(c): addterm(O,b,p,(-1)**(n-len(c)))
    assert {k:v for k,v in O.items() if v}=={k:v for k,v in R.items() if v},(n,E,S,W,G,O,R)


def diagrams(n):
    for a in product(range(n),repeat=n):
        if any(a[i]-1>a[(i+1)%n] for i in range(n)):continue
        E=tuple((i,(i+j)%n) for i in range(n) for j in range(1,a[i]+1))
        C=tuple((i,(i+a[i]+1)%n) for i in range(n) if a[i]<n-1 and a[i+1 if i+1<n else 0]>=a[i])
        for marks in product(range(3),repeat=len(C)):
            yield E,tuple(e for e,m in zip(C,marks) if m==1),tuple(e for e,m in zip(C,marks) if m==2)


if __name__=='__main__':
    expected=[1,16,154,1378]
    total=0
    for n in range(1,5):
        c=0
        for E,S,W in diagrams(n):
            check(n,E,S,W); c+=1
        print(n,c,'PASS',flush=True)
        assert c==expected[n-1], (n,c)
        total+=c
    print('PASS:',total,'decorated diagrams')
