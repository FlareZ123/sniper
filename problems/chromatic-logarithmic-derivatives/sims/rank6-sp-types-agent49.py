"""Exact rank-six 2-tree dual classification and independent terminal checks."""
from fractions import Fraction as F
from itertools import permutations, product
from collections import Counter
from random import Random

PERMS = list(permutations(range(5)))
TRANS = [[sum(1 << p[j] for j in range(5) if x >> j & 1)
          for x in range(32)] for p in PERMS]

def key(masks):
    return min(tuple(sorted(t[x] for x in masks)) for t in TRANS)

def P(a,b): return ('p',a,b)
def S(a,b): return ('s',a,b)

def replace(expr, edge, new):
    if isinstance(expr,int): return new if expr == edge else expr
    return (expr[0],replace(expr[1],edge,new),replace(expr[2],edge,new))

def states():
    rows=[((1,1,1),P(0,P(1,2)))]
    for i in range(1,5):
        out=[]
        for masks,expr in rows:
            j=len(masks)
            for k in range(j):
                b=list(masks); b[k] |= 1<<i; b += [1<<i,1<<i]
                out.append((tuple(b),replace(expr,k,S(k,P(j,j+1)))))
        rows=out
    return rows

def graph(expr):
    ed={}; N=2
    def rec(e,u,v):
        nonlocal N
        if isinstance(e,int): ed[e]=(u,v); return
        if e[0]=='p': rec(e[1],u,v); rec(e[2],u,v)
        else:
            w=N; N+=1; rec(e[1],u,w); rec(e[2],w,v)
    rec(expr,0,1)
    return N,[ed[i] for i in range(len(ed))]

def cutkey(ed,N):
    cuts=[]
    for s in range(1,1<<(N-1)):
        c=[i for i,(u,v) in enumerate(ed) if (s>>u&1)!=(s>>v&1)]
        if len(c)==3: cuts.append(c)
    assert len(cuts)==5
    return key([sum(1<<j for j,c in enumerate(cuts) if i in c) for i in range(len(ed))])

# Positive polynomial semiring, no subtraction.
def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i]+=x
    for i,x in enumerate(b): c[i]+=x
    return tuple(c)
def mul(a,b):
    if not a or not b: return ()
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return tuple(c)
def shift(a,k=1): return (0,)*k+a if a else ()
def transfer(expr,L):
    if isinstance(expr,int):
        l=L[expr]; return (1,)*(l-1),shift((1,),l-1),(1,)
    c,d,u=transfer(expr[1],L); C,D,U=transfer(expr[2],L)
    b=add(c,d); B=add(C,D)
    t=add(mul(u,C),mul(b,D))
    if expr[0]=='s': return t,shift(mul(d,D)),mul(u,U)
    return mul(c,C),add(mul(d,B),mul(c,D)),t

def evalp(p,z):
    s=F(0)
    for a in reversed(p): s=s*z+a
    return s

def literal(ed,N,L,q):
    pair=[]
    for l in L:
        a,b=1,0
        for _ in range(l): a,b=(q-1)*b,a+(q-2)*b
        pair.append((a,b))
    ans=0
    for colors in product(range(q),repeat=N):
        t=1
        for i,(u,v) in enumerate(ed): t*=pair[i][colors[u]!=colors[v]]
        ans+=t
    return ans

def whitney(ed,N,L,z):
    # Weighted path-subset identity, independent of the SP transfer.
    acc=F(0); m=len(ed)
    for s in range(1<<m):
        p=list(range(N))
        def root(x):
            while p[x]!=x: x=p[x]
            return x
        rank=0; length=0; f=F(1)
        for i,(u,v) in enumerate(ed):
            if s>>i&1:
                length+=L[i]; u,v=root(u),root(v)
                if u!=v: p[u]=v;rank+=1
            else: f*=1-z**L[i]
        v=s.bit_count()-rank
        acc+=(-1)**v*(1-z)**v*z**(length-v)*f
    return acc/(1-z)**(m-N+1)

def known_keys():
    es=[(i,(i+1)%6) for i in range(6)]+[(i,(i+1)%6) for i in range(5)]
    ans={'necklace':cutkey(es,6)}
    for ks in [(2,1,1),(2,2,0),(3,1,0)]:
        es=[];v=2
        for k in ks:
            u=0
            for _ in range(k): es += [(u,v)]*2;u=v;v+=1
            es.append((u,1))
        ans[str(ks)]=cutkey(es,6)
    return ans

def main():
    counts=Counter(); reps={}
    for masks,expr in states():
        k=key(masks);counts[k]+=1;reps[k]=expr
        N,ed=graph(expr);assert N==6 and len(ed)==11 and cutkey(ed,N)==k
    assert sum(counts.values())==945 and len(counts)==8
    known=known_keys(); assert len(set(known.values()))==4
    rng=Random(4906); checks=0; wchecks=0
    for k in sorted(counts):
        expr=reps[k]; N,ed=graph(expr)
        for _ in range(8):
            L=[rng.randrange(1,6) for _ in ed]
            c,d,u=transfer(expr,L); b=add(c,d); n=sum(L)-5
            assert u[0]==1 and len(u)<=n-1
            for z in [F(1,3),F(4,5),F(3,2)]:
                assert evalp(u,z)==evalp(b,z)-z*evalp(c,z)
            for q in (2,3,4):
                z=F(1,1-q); h=evalp(u,z)
                assert (-1)**n*(1-z)*z**(-n)*h==literal(ed,N,L,q)
                checks+=1
            z=F(5,7);assert evalp(u,z)==whitney(ed,N,L,z);wchecks+=1
        label=next((x for x,v in known.items() if v==k),'RESIDUAL')
        print(k,counts[k],label)
    print('PASS',sum(counts.values()),len(counts),'primal cut checks;',checks,'literal color checks;',wchecks,'weighted Whitney checks')
if __name__=='__main__': main()
