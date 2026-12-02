"""Exact signed transfer and attachment signatures for pebbling on cactus graphs."""
from itertools import product
from functools import lru_cache
import random

def g(x): return x if x>=0 else 2*x
def h(x): return 2*x if x>=0 else x
def gceil(y): return y if y>=0 else (y+1)//2
def hfloor(y): return y//2 if y>=0 else y
def f(s,x): return hfloor(s+g(x))

def cycle_signature(offsets):
    s=list(offsets);m=len(s)+1
    assert m>=3
    thresholds=[0]
    for i in range(len(s)):
        t=0
        for u in reversed(s[:i+1]):t=gceil(h(t)-u)
        thresholds.append(t)
    ts=sorted(set(thresholds))
    cand={ts[0]-1}
    for l,u in zip(ts,ts[1:]+[None]):
        x=l;A=1;B=0;Q=1;C=0
        for z in s:
            y=f(z,x)
            if x<0:A*=2;C*=2
            C+=z
            if y>=0:
                if A%2==0:A//=2;C//=2
                else:
                    assert A==1
                    B+=C*Q;Q*=2;C=0
            x=y
        if x<0:A*=2;C*=2
        H=2 if l>=0 else 1
        cand.add(l)
        z0=(l+B+Q-1)//Q
        if u is None:
            assert A-H*Q<0
            cand.add(z0*Q-B)
        else:
            z1=(u-1+B)//Q
            if z0<=z1:cand.add((z1 if A-H*Q>0 else z0)*Q-B)
    def run(x):
        a=[x]
        for z in s:a.append(f(z,a[-1]))
        return g(a[-1])-h(a[0]),a
    return max(map(run,cand))

def brute_signature(s):
    m=len(s)+1
    P=sum(max(0,x) for x in s)
    B=P+(1<<m)*sum(max(0,-x) for x in s)+1
    def run(x):
        a=[x]
        for z in s:a.append(f(z,a[-1]))
        return g(a[-1])-h(x)
    return max(run(x) for x in range(-B,B+1))

def graph_signature(C,D,blocks,root=0):
    n=len(C); adj=[[] for _ in range(n)]
    for bi,b in enumerate(blocks):
        for v in b:adj[v].append(bi)
    moves={}
    def add(a,b,x):
        if x<0:a,b,x=b,a,-x
        if x:moves[a,b]=moves.get((a,b),0)+x
    def vert(v,parent):
        z=C[v]-D[v]
        for bi in adj[v]:
            if bi==parent:continue
            b=blocks[bi];i=b.index(v);b=b[i:]+b[:i]
            s=[vert(u,bi) for u in b[1:]]
            if len(b)==2:
                x=gceil(-s[0]);add(v,b[1],x);z-=h(x)
            else:
                val,x=cycle_signature(s);z+=val
                for i,y in enumerate(x):add(b[i],b[(i+1)%len(b)],y)
        return z
    z=vert(root,-1)
    return z>=0,moves,z

def certify(C,D,moves):
    n=len(C);a=list(C)
    for (u,v),x in moves.items():a[u]-=2*x;a[v]+=x
    assert all(x>=y for x,y in zip(a,D))
    moves=dict(moves)
    while True:
        colour=[0]*n;par=[None]*n;found=[]
        def dfs(v):
            colour[v]=1
            for u,w in list(moves):
                if u!=v:continue
                if colour[w]==0:
                    par[w]=v
                    if dfs(w):return True
                elif colour[w]==1:
                    found.append((v,w));a=v
                    while a!=w:found.append((par[a],a));a=par[a]
                    return True
            colour[v]=2
            return False
        if not any(colour[v]==0 and dfs(v) for v in range(n)):break
        k=min(moves[e] for e in found)
        for e in found:
            moves[e]-=k
            if not moves[e]:del moves[e]
    a=list(C);processed=set()
    while len(processed)<n:
        v=next(v for v in range(n) if v not in processed and all(w!=v or u in processed for u,w in moves))
        for (u,w),k in moves.items():
            if u==v:
                assert a[u]>=2*k;a[u]-=2*k;a[w]+=k
        processed.add(v)
    assert all(x>=y for x,y in zip(a,D))

def compositions(n,total):
    if n==1:yield (total,);return
    for x in range(total+1):
        for a in compositions(n-1,total-x):yield (x,)+a

def test_literal(blocks,Pmax=5):
    n=max(max(b) for b in blocks)+1
    es=set()
    for b in blocks:
        for u,v in zip(b,b[1:]+b[:1]):es.add((u,v));es.add((v,u))
    @lru_cache(None)
    def reach(c):
        d={c}
        for u,v in es:
            if c[u]>=2:
                a=list(c);a[u]-=2;a[v]+=1;d.update(reach(tuple(a)))
        return frozenset(d)
    cs=[a for P in range(Pmax+1) for a in compositions(n,P)]
    tests=0
    for c in cs:
        rc=reach(c)
        for d in cs:
            if sum(d)>sum(c):continue
            yes=any(all(x>=y for x,y in zip(a,d)) for a in rc)
            got,moves,_=graph_signature(c,d,blocks)
            assert got==yes,(blocks,c,d,got,yes)
            if got:certify(c,d,moves)
            tests+=1
    return tests

if __name__=='__main__':
    rng=random.Random(437)
    cases=0
    for n in range(3,8):
        for _ in range(100):
            s=[rng.randrange(-5,6) for i in range(n-1)]
            val,a=cycle_signature(s)
            assert val==brute_signature(s),(s,val,brute_signature(s))
            cases+=1
    print('signature scan',cases,flush=True)
    tests=0
    for b in [[[0,1,2]],[[0,1,2,3]],[[0,1,2,3,4]],[[0,1,2],[0,3]],[[0,1,2],[2,3,4]],[[0,1],[1,2,3],[3,4,5]]]:
        t=test_literal(b,5 if max(max(x) for x in b)<5 else 4);tests+=t
        print(b,t,flush=True)
    print('literal tests',tests,flush=True)
    for _ in range(1000):
        n=rng.randrange(3,40);s=[rng.randrange(-10**100,10**100) for _ in range(n-1)]
        v,x=cycle_signature(s)
        for t in (x[0]-1,x[0]+1):
            a=t
            for z in s:a=f(z,a)
            assert g(a)-h(t)<=v
    print('1000 large binary instances PASS',flush=True)
