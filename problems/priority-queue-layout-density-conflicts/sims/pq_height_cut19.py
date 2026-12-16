"""Exact seeded regression, not a premise of the proofs."""
import itertools as it
import random
from collections import defaultdict

def graph(h,r):
    n=len(h)
    g=[set() for _ in h]
    for i in range(n):
        for j in range(i+1,min(n,r[i]+1)):
            if h[i]<h[j]:
                g[i].add(j);g[j].add(i)
    return g

def cover(intervals):
    rem=sorted(intervals)
    ans=[]
    while rem:
        left=rem[0][0]
        cur=max((z for z in rem if z[0]==left),key=lambda z:z[1])
        while True:
            ans.append(cur)
            right=cur[1]
            rem=[z for z in rem if z[1]>right]
            options=[z for z in rem if z[0]<=right]
            if not options:break
            cur=max(options,key=lambda z:z[1])
    return ans

def propagate(g,L,fix):
    L=[set(x) for x in L]
    for v,c in fix.items():L[v]&={c}
    active=set(range(len(g)))
    while True:
        if any(not L[v] for v in active):return None
        v=next((v for v in active if len(L[v])==1),None)
        if v is None:return active
        active.remove(v)
        for w in g[v]&active:L[w]-=L[v]

def crossing_branches(g,h,blocks):
    A,B,C,D=map(set,blocks)
    E=[(a,c) for a in A for c in g[a]&C]
    F=[(b,d) for b in B for d in g[b]&D]
    S=sorted({b for b,d in F},key=h.__getitem__)
    if not E or not F:return E,F,[{}],0
    H=cover([(h[a],h[c]) for a,c in E])
    cuts=sorted({v for z in H for v in z})
    groups=defaultdict(list)
    for s in S:groups[sum(t<h[s] for t in cuts)].append(s)
    cells=list(groups.values())
    branches=[]
    ends={v for e in E for v in e}
    for cell in cells:
        s=cell[0]
        if not any(l<h[s]<r for l,r in H):
            N=g[s]&ends
            assert all((g[t]&ends)==N for t in cell)
            assert all(a in N or c in N for a,c in E)
            branches.extend({v:k for v in N} for k in range(3))
    m=len(cells)
    for p in range(3):
        branches.append({v:p for v in S})
        for q in range(3):
            if p==q:continue
            for j in range(1,m):
                branches.append({v:p if i<j else q for i,X in enumerate(cells) for v in X})
    rep=[X[0] for X in cells]
    triples={(0,i,m-1) for i in range(1,m-1)}|{(0,i,i+1) for i in range(1,m-1)}
    for abc in triples:
        for p,q,r in it.product(range(3),repeat=3):
            if len({p,q,r})==3 or p==r!=q:
                branches.append(dict(zip((rep[i] for i in abc),(p,q,r))))
    return E,F,branches,len(H)

def brute(g,L,W):
    return sum(prod(W[v][c] for v,c in enumerate(f)) for f in it.product(*L)
               if all(f[u]!=f[v] for u in range(len(g)) for v in g[u] if u<v))

def prod(xs):
    a=1
    for x in xs:a*=x
    return a

def reverse_count(g,L,W):
    n=len(g);rank={};tracks={};width=0
    for c in range(3):
        elig={v for v in range(n) if c in L[v]}
        local={}
        for v in sorted(elig):
            local[v]=max([0]+[local[u]+1 for u in local if u not in g[v]
                and any(w<u and w not in g[u] for w in g[v]&elig)])
        for v,j in local.items():tracks[v,c]=width+j
        width+=max(local.values(),default=-1)+1
    dp={(-1,)*width:1}
    for v in reversed(range(n)):
        out=defaultdict(int)
        for state,z in dp.items():
            for c in L[v]:
                if any(w in g[v] and c in L[w] and tracks[w,c]==i for i,w in enumerate(state) if w>=0):continue
                st=list(state);st[tracks[v,c]]=v
                out[tuple(st)]+=z*W[v][c]
        dp=out
    return sum(dp.values()),width

def main():
    rng=random.Random(1904042);tests=valid=cnt=0
    for trial in range(1600):
        n=rng.randrange(4,11);h=list(range(n));rng.shuffle(h)
        r=[rng.randrange(i,n) for i in range(n)];g=graph(h,r)
        a,b,c=sorted(rng.sample(range(1,n),3));blocks=[range(a),range(a,b),range(b,c),range(c,n)]
        E,F,branches,p=crossing_branches(g,h,blocks)
        if E and F:
            for fix in branches:
                alive=propagate(g,[range(3)]*n,fix)
                if alive is not None:
                    assert not all(any(u in alive and v in alive for u,v in X) for X in [E,F])
            for f in it.product(range(3),repeat=n):
                if any(f[u]==f[v] for u in range(n) for v in g[u] if u<v):continue
                assert any(all(f[v]==k for v,k in z.items()) for z in branches)
                valid+=1
            tests+=1
        L=[tuple(c for c in range(3) if rng.random()<.75) for _ in range(n)]
        W=[[rng.randrange(4) for _ in range(3)] for _ in range(n)]
        assert reverse_count(g,L,W)[0]==brute(g,L,W)
        cnt+=1
    # Forced forward-defect chain with three independent height bands.
    for m in range(1,21):
        n=2*m+2;c=m;z=n-1
        h=list(reversed(range(m)))+[2*m]+list(reversed(range(m,2*m)))+[2*m+1]
        r=[m+(m-i) for i in range(m)]+[z]+list(range(m+1,n))
        g=graph(h,r)
        assert all(g[i]=={c}|set(range(c+1,r[i]+1)) for i in range(m))
        # Every defect arc increases height band, so at most 3 per color.
        assert reverse_count(g,[tuple(range(3))]*n,[[1]*3 for _ in range(n)])[1]<=9
    print('PASS crossing instances',tests,'proper colorings',valid,'weighted counts',cnt,'separation families',20)
if __name__=='__main__':main()
