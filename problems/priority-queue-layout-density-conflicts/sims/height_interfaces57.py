#!/usr/bin/env python3
"""Exact weighted List-k counting by height-interface lifetimes; stdlib only."""
from collections import defaultdict
from itertools import product
import random


def edges(e, h):
    n = len(e)
    assert len(h) == n and len(set(h)) == n and all(i <= e[i] < n for i in range(n))
    return [(u, v) for u in range(n) for v in range(u+1, e[u]+1) if h[u] < h[v]]


def prepare(e, h, ends):
    n = len(e)
    E = edges(e, h)
    assert (not n and not ends) or (ends and ends[-1] == n and all(a < b for a,b in zip([0]+ends,ends)))
    order = sorted(range(n), key=h.__getitem__)
    rank = [0]*n
    for t,v in enumerate(order): rank[v] = t
    block = [0]*n
    for b,(a,z) in enumerate(zip([0]+ends, ends)):
        for v in range(a,z): block[v]=b
    # 2*b is external max endpoint; 2*b+1 internal min anchor.
    types = 2*len(ends)
    life = [[False]*types for _ in range(n+1)]
    source = [[False]*2 for _ in range(n)]
    checks = [[] for _ in range(n)]
    Eset = set(E)
    for a,z in zip([0]+ends,ends):
        internal = [(u,v) for u in range(a,z) for v in range(u+1,z) if (u,v) in Eset]
        if internal and any((u,v) not in Eset for u in range(a,z) for v in range(u+1,z) if h[u]<h[v]):
            raise ValueError('block neither independent nor permutation-complete')
    for u,v in E:
        i = int(block[u]==block[v]); j=2*block[u]+i
        source[u][i]=True
        for t in range(rank[u]+1,rank[v]+1): life[t][j]=True
        checks[v].append(j)
    checks = [sorted(set(C)) for C in checks]
    return E, order, block, life, source, checks


def count(e,h,ends,weights):
    n=len(e)
    if n==0: return 1,0,1
    k=len(weights[0]); assert k>=1 and len(weights)==n and all(len(w)==k and min(w)>=0 for w in weights)
    E,order,block,life,source,checks=prepare(e,h,ends)
    # Sentinels: -1 max endpoint, n min anchor. For simplicity store all slots,
    # canonicalizing inactive ones, so only k*width coordinates can vary.
    empty=tuple(s for j in range(2*len(ends)) for s in [n if j%2 else -1]*k)
    dp={empty:1}; peak=1
    for t,v in enumerate(order):
        nxt=defaultdict(int)
        for state,ways in dp.items():
            for c,w in enumerate(weights[v]):
                if not w: continue
                if any((state[j*k+c]<v if j%2 else state[j*k+c]>=v) for j in checks[v]): continue
                out=list(state)
                for i in range(2):
                    if source[v][i]:
                        j=2*block[v]+i; q=j*k+c
                        out[q]=min(out[q],v) if i else max(out[q],e[v])
                for j,on in enumerate(life[t+1]):
                    if not on: out[j*k:(j+1)*k]=empty[j*k:(j+1)*k]
                nxt[tuple(out)]+=ways*w
        dp=nxt; peak=max(peak,len(dp))
    return sum(dp.values()), max(map(sum,life)), peak


def static_partition(e,h):
    """Minimize number of nonempty (internal/outgoing) types, not peak lifetime."""
    n=len(e); E=set(edges(e,h)); dp=[0]+[2*n+1]*n; prev=[-1]*(n+1)
    for z in range(1,n+1):
        for a in range(z):
            internal=any(a<=u<v<z for u,v in E)
            if internal and any((u,v) not in E for u in range(a,z) for v in range(u+1,z) if h[u]<h[v]): continue
            out=any(a<=u<z<=v for u,v in E)
            s=dp[a]+int(internal)+int(out)
            if s<dp[z]: dp[z]=s; prev[z]=a
    ans=[]; z=n
    while z: ans.append(z); z=prev[z]
    return ans[::-1],dp[n]


def height_run_width(e,h):
    """Maximal number of separated nonempty cross-neighborhood intervals."""
    n=len(e); order=sorted(range(n),key=h.__getitem__); ans=0
    for t in range(n+1):
        Q=sorted(order[t:]); I=[]
        for u in order[:t]:
            N=[i for i,v in enumerate(Q) if u<v<=e[u]]
            if N: I.append((N[0],N[-1]))
        last=-2; z=0
        for a,b in sorted(I,key=lambda ab:ab[1]):
            if a>=last+2: z+=1; last=b
        ans=max(ans,z)
    return ans


def brute(e,h,w):
    E=edges(e,h); k=len(w[0]) if w else 1; ans=0
    for c in product(range(k),repeat=len(e)):
        if any(c[u]==c[v] for u,v in E): continue
        p=1
        for i,j in enumerate(c): p*=w[i][j]
        ans+=p
    return ans


def brute_run(e,h):
    n=len(e); order=sorted(range(n),key=h.__getitem__); E=set(edges(e,h)); best=0
    for t in range(n+1):
        P=order[:t]; Q=sorted(order[t:])
        for mask in range(1<<t):
            S={u for i,u in enumerate(P) if mask>>i&1}
            if any(u in S and v in S for u,v in E): continue
            B=[any(u<v<=e[u] for u in S) for v in Q]
            best=max(best,sum(b and (i==0 or not B[i-1]) for i,b in enumerate(B)))
    return best


def family(m,q):
    """Modified A28 family: W1 contains a star, other W blocks independent."""
    assert m>=4 and q>=2
    H=[-a for a in range(q)]; U=[]; groups=[]
    for i in range(m,0,-1):
        g=[10*q*i+q-1-a for a in range(q)]
        if i==m: g += [x+2*q for x in g]
        groups.append((i,len(H)+len(U),len(g))); U+=g
    p=len(H)+len(U); W=[]
    for j in range(1,m):
        g=[10*q*(j+1)+4*q+q-1-a for a in range(q)]
        if j==1: g=[g[0]]+[x+2*q for x in g[1:]]
        W+=g
    h=H+U+[10*q*(m+1)]+W; e=list(range(len(h)))
    for v in range(q): e[v]=p-1
    for i,a,z in groups:
        for v in range(a,a+z): e[v]=p+q*min(i,m-1)
    e[p+1]=p+q
    ends=[q,p,p+1,p+q+1,len(h)]
    return e,h,ends


def test():
    rng=random.Random(5714042); counts=runs=0
    for n in range(1,10):
        for _ in range(120):
            h=rng.sample(range(n),n); e=[rng.randrange(i,n) for i in range(n)]
            w=[[rng.randrange(4) for _ in range(3)] for i in range(n)]
            ends,cost=static_partition(e,h)
            a,b,_=count(e,h,ends,w)
            assert a==brute(e,h,w),(e,h,ends,w,a)
            assert b<=cost
            counts+=1
            assert height_run_width(e,h)==brute_run(e,h),(e,h)
            runs+=1
            # Independent verification for a randomly chosen valid segmentation.
            end=[i for i in range(1,n) if rng.randrange(2)]+[n]
            try: a,b,_=count(e,h,end,w)
            except ValueError: continue
            assert a==brute(e,h,w); counts+=1
    for m in range(4,10):
        e,h,ends=family(m,2); w=[[1,1,1] for _ in e]
        # Force the known proper coloring; then compare against direct edge test.
        p=ends[1]; colors=[0]*len(e)
        for v in range(ends[0],p): colors[v]=1
        for v in range(ends[0]+2,ends[0]+4): colors[v]=2
        for v in range(p+2,p+3): colors[v]=2
        assert all(colors[u]!=colors[v] for u,v in edges(e,h))
        w=[[int(c==colors[v]) for c in range(3)] for v in range(len(e))]
        a,b,peak=count(e,h,ends,w); assert a==1 and b<=3
        assert height_run_width(e,h)>=1
    # Larger actual unconstrained weighted counts with compact lifetime width.
    for m,q in [(4,2),(5,2),(6,2),(4,3)]:
        e,h,ends=family(m,q)
        ans,b,peak=count(e,h,ends,[[1]*3 for _ in e]); assert ans>0 and b<=3
        print('family',m,q,len(e),'width',b,'peak',peak,'count',ans)
    print('PASS',counts,'weighted brute comparisons;',runs,'exhaustive run-width comparisons')


if __name__=='__main__': test()
