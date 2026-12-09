#!/usr/bin/env python3
"""Literal graph witnesses for mixed-rank product-face extensions.

Core: positively weighted path; independent unit collars along its edges.
Profiles: thin (T), fully thick (F), and for rank >=3 bottom/top singly
thick (B/U). Build all local tags by their primary/secondary port groups.
Only T/F profiles are required for the exact minimum theorem. The extra
single-end cases are checked as diagnostics against that minimum.
"""
from collections import deque
from itertools import product
import random


def block(w, profile):
    p=[(i,j) for i in range(w) for j in (0,1)]
    edges=[]
    for i,j in p:
        if i+1<w: edges.append(((i,j),(i+1,j)))
        if j==0: edges.append(((i,0),(i,1)))
    if w==1:
        assert profile=='F'
        return p,edges,[]
    if profile in ('F','B'):
        p.append('b'); edges += [((0,0),'b'),('b',(1,1))]
    if w>=3 and profile in ('F','U'):
        p.append('u'); edges += [((w-2,0),'u'),('u',(w-1,1))]
    chains=[]
    if profile in ('T','U'):
        chains.append(((0,0),(0,1),(1,1)))
    if profile in ('T','B'):
        chains.append(((w-2,0),(w-1,0),(w-1,1)))
    return p,edges,chains


def construct(weights, collars, profiles):
    m=len(weights)
    base_roots=list(range(m+1))
    # Vertex labels: heavy/light tree-coordinate bits and collar coordinates.
    root_labels={v:tuple(int(j<v) for j in range(m))+(0,)*sum(collars)
                 for v in base_roots}
    edges=[]; base_count=m+1; occurrence=[]; primary=[[] for _ in base_roots]; secondary=[[] for _ in base_roots]
    next_light=0
    for e,(w,t,profile) in enumerate(zip(weights,collars,profiles)):
        p,ed,chains=block(w,profile)
        loc={(0,0):e,(w-1,1):e+1}
        for a in p:
            if a not in loc: loc[a]=base_count; base_count+=1
        edges += [(loc[a],loc[b]) for a,b in ed]
        for _ in range(t):
            cp={a:base_count+i for i,a in enumerate(p)};base_count+=len(p)
            edges += [(cp[a],cp[b]) for a,b in ed]
            edges += [(cp[a],loc[a]) for a in p]
            for v,a in ((e,(0,0)),(e+1,(w-1,1))):
                lab=list(root_labels[v]);lab[m+next_light]=1;root_labels[cp[a]]=tuple(lab)
            next_light+=1
        for k,ch in enumerate(chains):
            i=len(occurrence);occurrence.append(tuple(loc[a] for a in ch))
            # A weight-two square uses L as primary and R as secondary.
            groups=secondary if w==2 and k==1 else primary
            if (0,0) in ch: groups[e].append(i)
            if (w-1,1) in ch: groups[e+1].append(i)
    par=list(range(len(occurrence)))
    def find(i):
        while par[i]!=i: par[i]=par[par[i]];i=par[i]
        return i
    for group in primary+secondary:
        for i in group[1:]: par[find(i)]=find(group[0])
    tags={}
    for i,ch in enumerate(occurrence): tags.setdefault(find(i),[]).append(ch)
    n=base_count
    for group in tags.values():
        vertices=set(a for ch in group for a in ch)
        cp={a:n+i for i,a in enumerate(sorted(vertices))};n+=len(vertices)
        edges += [(cp[a],a) for a in vertices]
        edges += [(cp[a],cp[b]) for ch in group for a,b in zip(ch,ch[1:])]
    g=[set() for _ in range(n)]
    for a,b in edges:g[a].add(b);g[b].add(a)
    return g,root_labels


def formula(weights,collars,profiles):
    h=[len(block(w,p)[0]) for w,p in zip(weights,profiles)]
    base=1+sum(x-1 for x in h)+sum(t*x for t,x in zip(collars,h))
    active=[p=='T' and w>=2 for w,p in zip(weights,profiles)]
    two=[a and w==2 for a,w in zip(active,weights)]
    def c(a): return sum(x and (i==0 or not a[i-1]) for i,x in enumerate(a))
    return base+5*sum(active)+c(active)-sum(two)+c(two)


def literal_check(g,roots,weights):
    n=len(g); ds=[]
    for a in range(n):
        d=[-1]*n;d[a]=0;q=deque([a])
        while q:
            b=q.popleft()
            for c in g[b]:
                if d[c]<0:d[c]=d[b]+1;q.append(c)
        assert min(d)>=0;ds.append(d)
    I=[[0]*n for _ in range(n)]
    for a in range(n):
        for b in range(a,n):
            mask=sum(1<<c for c in range(n) if ds[a][c]+ds[c][b]==ds[a][b]);I[a][b]=I[b][a]=mask
    good={r for r in range(n) if all((I[a][b]&I[r][a]&I[r][b]).bit_count()==1
                                    for a in range(n) for b in range(a+1,n))}
    assert good==set(roots),(good^set(roots),n)
    ws=tuple(weights)+(1,)*(len(next(iter(roots.values())))-len(weights))
    for a,b in product(roots,repeat=2):
        assert ds[a][b]==sum(w*(x!=y) for w,x,y in zip(ws,roots[a],roots[b]))


def verify_family(weights,collars):
    opt=[('F',) if w==1 else ('F','T') for w in weights]
    minimum=min(formula(weights,collars,p) for p in product(*opt))
    checked=0;single=0
    for p in product(*[('F',) if w==1 else ('F','T') if w==2 else ('F','T','B','U') for w in weights]):
        g,r=construct(weights,collars,p)
        literal_check(g,r,weights)
        if all(x in ('F','T') for x in p): assert len(g)==formula(weights,collars,p)
        else: assert len(g)>=minimum;single+=1
        checked+=1
    return checked,single,minimum


if __name__=='__main__':
    cases=[((2,3),(a,b)) for a,b in product(range(3),repeat=2)]
    cases += [((3,4),(a,b)) for a,b in product(range(3),repeat=2)]
    cases += [((3,3,3),(4,1,4)),((2,3,2),(4,1,4)),((3,1,4),(2,0,2)),((2,3,4),(1,2,1))]
    total=single=0
    for w,t in cases:
        n,s,opt=verify_family(w,t);total+=n;single+=s
        if len(w)==3: print('weights',w,'collars',t,'exact minimum',opt,'profiles checked',n)
    print(f'PASS: {total} literal mixed-rank hosts, including {single} singly thick diagnostics; all medicos and distances verified')
