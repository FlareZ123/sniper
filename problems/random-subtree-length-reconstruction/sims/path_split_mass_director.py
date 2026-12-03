"""Exact integer-q diagnostic for isolated two-anchor path split inversion.
Tests new identities conditional on the independently known planted factors;
no claim of exhaustive reconstruction or an independent Eisenstein factorizer.
"""
from collections import Counter, defaultdict
from random import Random
from itertools import combinations

ONE = Counter({(0, 0): 1})

def add(*ps):
    out = Counter()
    for p in ps:
        out.update(p)
    return +out

def mul(p, q):
    out = Counter()
    for (i, a), v in p.items():
        for (j, b), w in q.items():
            out[i+j, a+b] += v*w
    return +out

def shift(p, a):
    return Counter({(i, b+a): v for (i,b), v in p.items()})

def nz(p):
    return Counter({k:v for k,v in p.items() if k != (0,0)})

def marks(m):
    from math import comb
    return Counter({(k,0):comb(m,k) for k in range(m+1)})

def rooted(g,c,u,par=-1):
    p=marks(c[u])
    for v,l in g[u]:
        if v != par:
            p=mul(p,add(ONE,shift(nz(rooted(g,c,v,u)),l)))
    return p

def connect(g,u,v,l):
    g[u].append((v,l));g[v].append((u,l))

def spectrum(g,c):
    n=sum(c.values()); out=Counter()
    def go(u,p):
        a=c[u]
        for v,l in g[u]:
            if v!=p:
                b=go(v,u);out[min(b,n-b)]+=l;a+=b
        return a
    go(0,-1);return out

def core(branches, positions, a,b):
    # Branches are independently specified lists of (mark count, entrance length).
    # Path sites with equal coordinates are merged. Endpoints carry two marks.
    D=max(positions, default=0); d=a+D+b
    coords=sorted(set([0,d]+[a+s for s in positions]))
    g=defaultdict(list);c={i:0 for i in range(len(coords))};idx={s:i for i,s in enumerate(coords)}
    c[idx[0]]+=2;c[idx[d]]+=2
    for s,t in zip(coords,coords[1:]):connect(g,idx[s],idx[t],t-s)
    factors=[]; off=Counter();N=sum(sum(m for m,_ in br) for br in branches)+4
    for br,s in zip(branches,positions):
        u=idx[a+s];first=None;remain=sum(m for m,_ in br)
        for m,l in br:
            v=len(c);c[v]=m;connect(g,u,v,l);off[min(remain,N-remain)]+=l;remain-=m
            if first is None:first=(v,u,l)
            u=v
        v,u,l=first;factors.append(add(ONE,shift(nz(rooted(g,c,v,u)),l)))
    return g,c,idx[0],idx[d],factors,off

def signature(g,c,u,par=-1):
    return (c[u],tuple(sorted((l,signature(g,c,v,u)) for v,l in g[u] if v!=par)))

def path_kernel(factors,positions):
    prod=ONE;K=Counter()
    for j in sorted(range(len(factors)),key=lambda j:positions[j]):
        K=add(K,shift(mul(prod,nz(factors[j])),positions[j]));prod=mul(prod,factors[j])
    return prod,K

def trial(r, sizes):
    # Every marked nonanchor vertex has 3 labels.
    B=len(sizes)
    branches=[[(3,r.randint(1,4)) for _ in range(size)] for size in sizes]
    pos=[r.randint(0,8) for _ in range(B)];pos=[s-min(pos) for s in pos];D=max(pos)
    a,b=r.randint(0,4),r.randint(0,4)
    if a+D+b==0:b=1
    d=a+D+b
    g,c,u,v,fs,off=core(branches,pos,a,b)
    S=add(rooted(g,c,u),rooted(g,c,v));L=spectrum(g,c)-off
    masses=[sum(m for m,_ in br) for br in branches];N=sum(masses)
    subsets=defaultdict(set);full=(1<<B)-1
    for mask in range(1<<B):
        mass=sum(masses[i] for i in range(B) if mask>>i&1)
        subsets[mass].add(min(mask,full^mask))
    dist=[[0]*B for _ in range(B)]
    for k,l in L.items():
        assert 2<=k<=2+N//2
        assert len(subsets[k-2])==1
        mask=next(iter(subsets[k-2]))
        for i,j in combinations(range(B),2):
            if ((mask>>i)^(mask>>j))&1:dist[i][j]+=l;dist[j][i]+=l
    assert all(dist[i][j]==abs(pos[i]-pos[j]) for i in range(B) for j in range(B))
    left=max(range(B),key=lambda i:max(dist[i]));p=dist[left];DD=max(p)
    assert DD==D
    R,KL=path_kernel(fs,p);RR,KR=path_kernel(fs,[D-x for x in p]);assert R==RR
    E=marks(2);base=mul(E,add(ONE,ONE,shift(mul(R,nz(E)),d),shift(mul(R,nz(E)),d)))
    candidates=[]
    for A in range(d-D+1):
        Bgap=d-D-A
        predicted=add(base,mul(E,add(shift(KL,A),shift(KR,Bgap))))
        if predicted==S:
            gg,cc,uu,vv,_,_=core(branches,p,A,Bgap)
            assert min(signature(g,c,i) for i in c)==min(signature(gg,cc,i) for i in cc)
            candidates.append(A)
    assert candidates
    assert len(candidates)<=2
    return D>0, len(candidates)==2, a>0 and b>0

if __name__=='__main__':
    r=Random(20261203); stats=Counter()
    for sizes in ((1,),(1,2),(1,2,4),(1,1),(1,2,3)):
        for _ in range(40):
            x,y,z=trial(r,sizes);stats['cases']+=1;stats['nontrivial_branch_span']+=x;stats['two_equivalent_gap_assignments']+=y;stats['both_positive_gaps']+=z
    print(dict(stats),'PASS')
