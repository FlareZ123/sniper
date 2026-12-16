"""Exact displacement and lucky-mask language transfers for Stirling permutations."""
from collections import Counter, defaultdict
import argparse
import math


def automaton(n):
    p = [3**j for j in range(n)]
    end = 3**n - 1
    layers = [[] for _ in range(2*n+1)]
    edges = [None]*(end+1)
    for c in range(end+1):
        a = [(c//v)%3 for v in p]
        layers[sum(a)].append(c)
        top = max((j for j, v in enumerate(a) if v==1), default=-1)
        carry = 0
        occ = []
        for v in a+[0]*n:
            carry += v
            occ.append(carry>0)
            carry = max(0,carry-1)
        assert carry==0
        if c==end:
            edges[c]=[]
            continue
        free = 2*n
        gap = [0]*n
        for j in range(2*n-1,-1,-1):
            if not occ[j]: free=j
            if j<n: gap[j]=free-j
        edges[c]=[(j+1,gap[j],c+p[j]) for j,v in enumerate(a)
                  if (v==1 and j==top) or (v==0 and j>top)]
        assert all(j-1+d<2*n for j,d,_ in edges[c])
    return edges,layers,end


def fiber(n, ds, graph=None):
    """Count paths labelled by the given displacement vector, exact ints."""
    if len(ds)!=2*n or any(d<0 or d>=2*n for d in ds): return 0
    edges,_,end=automaton(n) if graph is None else graph
    weights={0:1}
    for d in ds:
        out=defaultdict(int)
        for c,v in weights.items():
            for _,e,t in edges[c]:
                if d==e:out[t]+=v
        weights=out
    return weights.get(end,0)


def support(n, lucky=False, graph=None):
    """Count distinct output strings by deterministic subset transfer."""
    edges,_,end=automaton(n) if graph is None else graph
    weights={frozenset([0]):1}
    peak=1
    for _ in range(2*n):
        out=defaultdict(int)
        for states,v in weights.items():
            by_label=defaultdict(set)
            for c in states:
                for _,d,t in edges[c]:
                    by_label[int(d==0) if lucky else d].add(t)
            for targets in by_label.values():
                out[frozenset(targets)]+=v
        weights=out
        peak=max(peak,len(weights))
    assert set(weights)=={frozenset([end])}
    return weights[frozenset([end])],peak


def literal(n):
    """Independent maximal-pair insertion and literal first-free parking."""
    hist=Counter()
    def visit(w,m):
        if m<=n:
            for g in range(len(w)+1):visit(w[:g]+(m,m)+w[g:],m+1)
        else:
            used=set(); ds=[]
            for a in w:
                x=a
                while x in used:x+=1
                used.add(x);ds.append(x-a)
            hist[tuple(ds)]+=1
    visit((),1)
    return hist


def displacement(w):
    used=set(); ds=[]
    for a in w:
        x=a
        while x in used:x+=1
        used.add(x);ds.append(x-a)
    return tuple(ds)


def nesting(w):
    seen=set(); result=[]
    for a in w:
        result.append(a not in seen);seen.add(a)
    return tuple(result)


def shape_witness():
    u=(5,5,2,2,1,3,4,4,3,1)
    v=(2,2,1,3,5,5,4,4,3,1)
    for w in (u,v):
        for a in range(1,6):
            i=w.index(a);j=w.index(a,i+1)
            assert all(b>a for b in w[i+1:j])
    assert displacement(u)==displacement(v)==(0,1,0,1,0,1,3,4,6,9)
    assert nesting(u)!=nesting(v)


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-n',type=int,default=8)
    ap.add_argument('--literal-max',type=int,default=6)
    args=ap.parse_args()
    shape_witness()
    print('n distinct-displacements peak-subsets distinct-lucky-masks peak-mask-subsets max-literal-fiber',flush=True)
    for n in range(1,args.max_n+1):
        g=automaton(n)
        a,p=support(n,graph=g); b,q=support(n,lucky=True,graph=g)
        mx='-'
        if n<=args.literal_max:
            H=literal(n)
            assert len(H)==a
            assert len({tuple(d==0 for d in ds) for ds in H})==b
            assert sum(H.values())==math.prod(range(1,2*n,2))
            assert all(fiber(n,ds,g)==v for ds,v in H.items())
            mx=max(H.values())
        print(n,a,p,b,q,mx,flush=True)

if __name__=='__main__':main()
