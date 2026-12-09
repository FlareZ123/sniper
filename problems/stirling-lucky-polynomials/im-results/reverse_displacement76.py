#!/usr/bin/env python3
"""Independent reverse carry transfer for JIS 2024 Problems 50--51.
All arithmetic is exact. Literal tests are diagnostics, not proof premises.
"""
from collections import Counter, defaultdict
from itertools import product
from math import factorial, prod
import argparse, random, time


def carry(c):
    n=len(c); r=0; out=[]
    for x in (*c, *(0,)*n):
        r=max(0,r+x-1); out.append(r)
    assert r==0
    return out


def reverse_edges(c):
    n=len(c); r=carry(c); h=max((j for j,x in enumerate(c) if x==1),default=-1)
    end=2*n
    gaps=[None]*n
    for j in range(2*n-1,-1,-1):
        if r[j]==0:end=j
        if j<n:gaps[j]=end-j
    for j,x in enumerate(c):
        if (x==1 and j==h) or (x==2 and j>h):
            yield j,gaps[j]


def literal(w, n):
    mask=0; d=[]
    for x in w:
        y=x
        while (mask>>y)&1:y+=1
        assert y<2*n
        mask|=1<<y;d.append(y-x)
    return tuple(d),mask


def stir(n):
    if n==0:
        yield ();return
    for w in stir(n-1):
        for i in range(len(w)+1):yield w[:i]+(n-1,n-1)+w[i:]


def graph(n):
    p=[3**j for j in range(n)]
    edges=[]
    for code in range(3**n):
        c=tuple(code//a%3 for a in p)
        edges.append(tuple((d,code-p[j]) for j,d in reverse_edges(c)))
    return edges


def histogram(n, verbose=False):
    """Weights count distinct reverse displacement words with the same
    entire integer multiplicity profile, rather than only their support."""
    edges=graph(n); profiles={((3**n-1,1),):1}; peak=1
    for rank in range(2*n):
        nxt=defaultdict(int)
        for v,w in profiles.items():
            options={}
            for code,cnt in v:
                for d,b in edges[code]:
                    row=options.get(d)
                    if row is None:row=options[d]={}
                    row[b]=row.get(b,0)+cnt
            for row in options.values():
                nxt[tuple(sorted(row.items()))]+=w
        profiles=nxt
        peak=max(peak,len(profiles))
        if verbose:print('rank',rank+1,'profiles',len(profiles),flush=True)
    h=Counter()
    for v,w in profiles.items():
        assert len(v)==1 and v[0][0]==0
        h[v[0][1]]+=w
    assert sum(k*v for k,v in h.items())==prod(range(1,2*n,2))
    return h,peak


def fiber(n,d):
    edges=graph(n); v={3**n-1:1}
    for x in d[::-1]:
        nxt=defaultdict(int)
        for c,k in v.items():
            for z,e in edges[c]:
                if x==z:nxt[e]+=k
        v=nxt
    return v.get(0,0)


def check_edges(max_n=7):
    tests=0
    for n in range(1,max_n+1):
        for c in product(range(3),repeat=n):
            for j,d in reverse_edges(c):
                w=tuple(k for k,x in enumerate(c) for _ in range(x-(k==j)))
                ds,mask=literal(w+(j,),n)
                assert ds[-1]==d,(c,j,d,ds[-1]);tests+=1
    return tests


def cutoff_charge(w):
    n=len(w)//2;c=[2]*n;cut=0;internal=0;charged=0
    for j in reversed(w):
        r=carry(c)
        z=max((k+1 for k in range(n) if r[k]==0),default=0)
        assert z>=cut
        if z>cut:
            block=c[cut:z]
            assert 2*block.count(2)<=len(block)
            charged+=block.count(2);cut=z
        if c[j]==2 and j<cut:internal+=1
        assert j in dict(reverse_edges(c))
        c[j]-=1
    assert internal<=charged<=n//2
    return internal


def construct(m):
    # zero-based labels; two long one-lucky blocks with disjoint parked runs.
    a=tuple(j for j in range(m) for _ in range(2))
    b=tuple(j for j in range(2*m,3*m) for _ in range(2))
    t=tuple(j for j in range(m,2*m) for _ in range(2))
    u=a+b+t;v=b+a+t
    d,_=literal(u,3*m);e,_=literal(v,3*m)
    assert d==e and d[0]==0 and all(x>0 for x in d[1:2*m])
    assert all(x!=y for x,y in zip(u[:2*m],v[:2*m]))
    return d


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-n',type=int,default=10);ap.add_argument('--verbose',action='store_true');args=ap.parse_args()
    print('reverse edge tests',check_edges(),flush=True)
    rng=random.Random(761750)
    for n in range(1,51):
        for _ in range(100):
            w=[]
            for j in range(n):
                i=rng.randrange(len(w)+1);w[i:i]=[j,j]
            cutoff_charge(w)
    print('5000 cutoff trajectories PASS',flush=True)
    for m in range(1,51):construct(m)
    print('50 support-obstruction constructions PASS',flush=True)
    for n in range(1,args.max_n+1):
        t=time.monotonic();h,peak=histogram(n,args.verbose)
        if n<=5:
            literal_hist=Counter(Counter(literal(w,n)[0] for w in stir(n)).values())
            assert h==literal_hist
        assert max(h)>=factorial((n+1)//2)
        print(n,sum(h.values()),max(h),h[max(h)],len(h),peak,round(time.monotonic()-t,3),flush=True)
        if n<=8:print('histogram',sorted(h.items()),flush=True)

if __name__=='__main__':main()
