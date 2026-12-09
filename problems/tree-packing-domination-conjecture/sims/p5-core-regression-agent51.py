#!/usr/bin/env python3
"""Finite certificates and regressions for p=5 core stability. Python stdlib only."""
from functools import lru_cache
from itertools import product
from random import Random

@lru_cache(None)
def shapes(n):
    if n==1:return ((),)
    opts=sorted((s,t) for s in range(1,n) for t in shapes(s));out=[]
    def rec(rem,i,kids):
        if rem==0:out.append(tuple(kids));return
        for j in range(i,len(opts)):
            sz,t=opts[j]
            if sz>rem:break
            rec(rem-sz,j,kids+[t])
    rec(n-1,0,[])
    return tuple(out)

@lru_cache(None)
def path(n):
    return () if n==1 else (path(n-1),)

def random_tree(n,rng):
    ch=[[] for _ in range(n)]
    for i in range(1,n):ch[rng.randrange(i)].append(i)
    def f(i):return tuple(f(j) for j in ch[i])
    return f(0)

def phi(m):
    Q=len(m)-2;d=Q+1;R,P=m[:2]
    return max(R-1,R+P-2,*[R+P+sum(m[d-h+2:])-h-1 for h in range(2,d+1)])

def admiss(m):
    Q=len(m)-2;d=Q+1;s={i for i,v in enumerate(m) if v}
    if d==5:return bool(s & {0,3,5}) and bool(s & {1,2,4})
    return all(not s<=x for x in [{3,Q+1},{1,2},{0,Q+1},{4}])

def trans(m):
    Q=len(m)-2;d=Q+1;R,P,H1,H2=m[:4]
    t0=max(0,max(sum(m[d-h+2:])-h+2 for h in range(2,d-2)))
    t=t0
    if not t and ((R+P+H1+H2==0) or (d>=6 and P+H1==Q-1 and m[Q]==1)):t=1
    r=list(m);l=t
    for j in range(Q+1,4,-1):
        z=min(l,r[j]);l-=z;r[j]-=z
    assert l==0 and m[-1]<=t<=sum(m[5:]),(m,t)
    a=(P,t,R,H1,H2,*r[4:Q+1]);b=(0,0,R,H1+P,H2+t,*r[4:Q+1])
    assert sum(a)==sum(b)==Q and len(a)==len(b)==len(m)
    assert admiss(a) and admiss(b),(m,a,b)
    M=phi(m)-R+1
    s=M-phi(a);c=-phi(b)
    assert M==max(0,P-1,P+t-2,1-R-H1-H2)
    assert s>=0 and c in (0,1)
    assert phi(a)==max(P-1,P+t-2,1-R-H1-H2,-R-H1)
    assert phi(b)==max(-1,-R-P-H1,1-R-P-H1-H2-t)
    assert s==int(P==0 and t<=1 and R+H1>0 and R+H1+H2>=2)
    return a,b,s,t

def reachable(d):
    Q=d-1
    roots=[(0,0,*[sum(abs(i-j)+1==r for j in range(Q)) for r in range(1,Q+1)]) for i in range(Q)]
    seen=set(roots);queue=list(seen);bs=set()
    for m in queue:
        a,b,s,t=trans(m);bs.add(b)
        for v in (a,b):
            if v not in seen:seen.add(v);queue.append(v)
    return seen,bs

def finite_certificate():
    V=set(product(range(5),repeat=5))-{(1,)*5}
    def succ(m):
        for t in range(5):
            if t<4-sum(m) or (t>1 and t!=4-sum(m)):continue
            if m[-1]==0 and m[-2]+m[-3]>0 and m[-2]+m[-3]+m[-4]>=2 and t<2:continue
            n=(*m[1:],t)
            if n in V:yield n
    sizes=[];S=V
    for _ in range(10):
        sizes.append(len(S));S={n for m in S for n in succ(m)}
    assert sizes==[3124,1034,251,92,55,37,19,7,1,0]
    print('abstract graph successor sizes:',sizes,flush=True)
    rows=sorted(reachable(5)[0]);ids={m:i for i,m in enumerate(rows)}
    actual=[];maxrun=0
    for m in rows:
        a,b,s,t=trans(m);actual.append((ids[a],ids[b],s,-phi(b)))
        v=m;run=0
        while True:
            v,b0,z,t=trans(v)
            if z:break
            run+=1;assert run<=5
        maxrun=max(maxrun,run)
    expected=[(8,0,0,0),(6,0,0,0),(0,0,0,0),(7,1,1,1),(1,1,1,1),(2,2,1,1),(14,1,0,1),(11,1,0,1),(17,2,0,1),(3,3,1,1),(4,4,1,1),(12,3,0,1),(13,4,0,1),(9,4,0,1),(16,4,0,1),(5,5,1,1),(10,5,0,1),(15,5,0,1)]
    assert actual==expected and maxrun==4
    assert {b for b in reachable(5)[1] if phi(b)==0}=={(0,0,0,0,2,2)}
    print('d=5 finite phase graph: 18 states, longest zero run 4',flush=True)

def is_exception(t,d):
    Q=d-1
    if t==path(Q):return True
    if d==5:return False
    return t==path(Q-1) or (len(t)>=2 and all(v==path(Q-1) for v in t))

@lru_cache(None)
def data(t,d):
    Q=d-1;children=[data(v,d) for v in t];n=1+sum(v[0] for v in children)
    kap=0 if is_exception(t,d) else 1+sum(v[2] for v in children)
    if not children:return n,(1,None)+(0,)*Q,kap
    if all(not v for v in t):return n,(1,1)+(0,)*Q,kap
    sums=[sum(v[1][r] for v in children) for r in range(2,Q+2)]
    R=1+sums[0];P=sums[1]+min(v[1][0]-v[1][3] for v in children)
    z=sums[2]+min(v[1][1]-v[1][4] for v in children if v[1][1] is not None)
    c=(R,P,sums[1],sums[2],sums[3])+tuple(min(sums[r],z) for r in range(4,Q))+(z,)
    assert len(c)==Q+2
    return n,c,kap

def check_states(d):
    Q=d-1;states,bs=reachable(d);b0={b for b in bs if phi(b)==0}
    for m in states:
        v=m
        for j in range(Q+20):
            a,b,s,t=trans(v)
            if s:break
            v=a
        else:raise AssertionError(('long zero a run',d,m))
    if d>=6:
        for b in b0:
            assert all(sum(b[d-h+2:])<=h-1 for h in range(2,d-3))
            assert b[0]==b[1]==0
            assert (b[2]+b[3]==0 and 1<=b[4]<=Q-1) or (b[2]+b[3]==1 and b[4]==0)
        for typ,m in [('q',(0,1,0,0,0,Q-1)+(0,)*(Q-4)),('H4',(0,0,0,0,0,Q)+(0,)*(Q-4))]:
            for j in range(Q-1):
                a,b,s,t=trans(m)
                assert phi(b)==(-1 if typ=='q' or j else 0)
                assert m[0]+m[1]-phi(m)+j<=Q-1
                assert s==int(j==Q-2)
                m=a
    return states,b0

def check_tree(t,d,states,b0):
    Q=d-1;L=Q+20;K=4*L+3*Q+2
    n,c,kap=data(t,d);x=[n-Q*v if v is not None else None for v in c]
    assert x[4]+x[5]>=0
    assert (x[4]+x[5]==0)==(t==path(Q)),(d,t,x)
    if d>=6:
        assert x[5]>=-1 and (x[5]==-1)==(t==path(Q-1)),(d,t,x)
        if x[4]==0 and any(v==0 for v in x[5:]):assert t==path(Q)
    if x[1] is not None:
        assert (x[1]+(Q-1)*x[5]==-Q)==(t==path(Q-1)),(d,t,x)
    for m in states:
        if m[1] and c[1] is None:continue
        s=n+phi(m)-sum(a*v for a,v in zip(m,c) if a)
        assert s>=0 and kap<=K*(s+1),(d,n,m,c,kap,s)
        if m in b0 and s==0:assert is_exception(t,d),(d,n,m,t,x)

if __name__=='__main__':
    finite_certificate();rng=Random(510505)
    for d in range(5,13):
        Q=d-1;states,b0=check_states(d)
        trees=[*(t for n in range(1,11) for t in shapes(n)),*(random_tree(rng.randrange(1,502),rng) for _ in range(200)),path(Q),path(Q-1)]
        trees += [tuple(path(Q-1) for _ in range(k)) for k in (2,3,4,5,10,50,100)]
        for t in trees:check_tree(t,d,states,b0)
        print('d',d,'reachable',len(states),'zero-side states',len(b0),'trees',len(trees),'PASS',flush=True)
        data.cache_clear()
