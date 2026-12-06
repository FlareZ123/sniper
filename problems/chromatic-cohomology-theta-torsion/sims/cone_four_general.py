#!/usr/bin/env python3
"""Independent exact Smith diagnostics for the A4 cone signed-token reduction.
Run: python cone_four_general.py [--atlas 5] [--cycles 7] [--seeded 10]
Requires networkx, sympy. Literal A4 matrix is in the original y-basis,
not the a,b translation used in the theorem. No floating point arithmetic.
"""
from collections import defaultdict, Counter
from itertools import product, combinations
import argparse, random, time
import networkx as nx
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form


def add(d, k, v):
    if v:
        d[k] = d.get(k, 0) + v
        if not d[k]: del d[k]


def snf(n, cols):
    """Sparse integral unit pivots, then exact SymPy Smith normal form."""
    cs = {i: dict(c) for i,c in enumerate(cols) if c}
    rows = {i:set() for i in range(n)}
    for i,c in cs.items():
        for r in c: rows[r].add(i)
    piv = 0
    while True:
        best=None; score=None
        for i,c in cs.items():
            for r,v in c.items():
                if abs(v)==1:
                    q=(len(c)-1)*(len(rows[r])-1)
                    if score is None or q<score: best=(i,r);score=q
                    if q==0:break
            if score==0:break
        if best is None:break
        i,r=best;c=cs[i];u=c[r]
        for j in list(rows[r] - {i}):
            b = cs[j]; factor=b[r]*u
            for s,v in c.items():
                old=b.get(s,0)
                new=old-factor*v
                if new:
                    b[s]=new
                    if not old: rows[s].add(j)
                else:
                    if old: del b[s]; rows[s].discard(j)
            if not b: del cs[j]
        for s in c: rows[s].discard(i)
        del cs[i]; piv+=1
    active=sorted(r for r,S in rows.items() if S)
    if cs:
        mat=Matrix([[cs[j].get(r,0) for j in cs] for r in active])
        diag=smith_normal_form(mat,domain=ZZ)
        ds=[abs(int(diag[i,i])) for i in range(min(diag.shape)) if diag[i,i]]
    else: ds=[]
    rank=piv+len(ds)
    return n-rank,[d for d in ds if d>1],rank


def graded_states(n, hub=False):
    out=defaultdict(list)
    for ex in product(range(3),repeat=n):
        if hub:
            for h in range(4): out[sum(ex)+h].append((h,ex))
        else: out[sum(ex)].append(ex)
    return out


def original_a4(G):
    n=len(G); basis=graded_states(n,True)
    loc={d:{s:i for i,s in enumerate(L)} for d,L in basis.items()}
    cols=defaultdict(list)
    def red(a):
        if a<3:return [(0,a,1)]
        if a==3:return [(1,2,-1),(2,1,-1),(3,0,-1)]
        return []
    for u,v in G.edges():
        other=[i for i in range(n) if i not in (u,v)]
        for z in product(range(3),repeat=n-2):
            ex=[0]*n
            for i,k in zip(other,z):ex[i]=k
            for a in range(3):
                for h in range(4):
                    d=sum(z)+a+h+3
                    if d not in loc:continue
                    c={}
                    for k in range(4):
                        for hu,eu,cu in red(a+k):
                            for hv,ev,cv in red(3-k):
                                if h+hu+hv>=4:continue
                                ex[u]=eu;ex[v]=ev
                                add(c,loc[d][(h+hu+hv,tuple(ex))],cu*cv)
                    if c:cols[d].append(c)
    return {d:snf(len(L),cols[d]) for d,L in basis.items()}


def original_t(G):
    n=len(G); basis=graded_states(n)
    loc={d:{s:i for i,s in enumerate(L)} for d,L in basis.items()}
    cols=defaultdict(list)
    for u,v in G.edges():
        other=[i for i in range(n) if i not in (u,v)]
        for z in product(range(3),repeat=n-2):
            ex=[0]*n
            for i,k in zip(other,z):ex[i]=k
            for a in range(3):
                d=sum(z)+a+2
                if d not in loc:continue
                c={}
                for k in range(3):
                    if a+k>=3:continue
                    ex[u]=a+k;ex[v]=2-k
                    add(c,loc[d][tuple(ex)],1)
                if c:cols[d].append(c)
    for tri in combinations(range(n),3):
        if not all(G.has_edge(u,v) for u,v in combinations(tri,2)):continue
        for z in product(range(3),repeat=n):
            if any(z[i]==0 for i in tri):continue
            d=sum(z);cols[d].append({loc[d][z]:1})
    return {d:snf(len(L),cols[d]) for d,L in basis.items()}


def signed_profiles(G):
    """a free signed normal forms, b order-2 forms, c bad free forms."""
    n=len(G);a=Counter();b=Counter();c=Counter()
    for S in range(1<<n):
        vs=[i for i in range(n) if S>>i&1]
        sub=G.subgraph(vs)
        comps=[sub.subgraph(C) for C in nx.connected_components(sub)]
        bip=[nx.is_bipartite(C) for C in comps]
        for mask in range(1<<len(comps)):
            d=len(vs)+mask.bit_count()
            if any(not x and mask>>i&1 for i,x in enumerate(bip)): b[d]+=1
            else:
                a[d]+=1
                if not all(bip):c[d]+=1
    return a,b,c


def elementary(ds):
    out=Counter()
    for d in ds:
        p=2
        while p*p<=d:
            q=1
            while d%p==0:q*=p;d//=p
            if q>1:out[q]+=1
            p+=1
        if d>1:out[d]+=1
    return out


def check(G):
    G=nx.convert_node_labels_to_integers(G)
    R=original_a4(G);T=original_t(G);a,b,c=signed_profiles(G)
    gaps=[];gt=0
    for d,(free,ds,_) in R.items():
        ft,ts,_=T.get(d-3,(0,[],0))
        s=a[d-3]-ft
        e2=sum(b[d-i] for i in range(4))
        e4=c[d-2]+s
        f=a[d]+a[d-1]+a[d-2]-c[d-2]+ft
        ed=elementary(ds)
        assert free==f,(G.edges,d,'free',free,f)
        assert ed[2]==e2,(G.edges,d,'2 factors',ed,e2)
        assert sum(v for k,v in ed.items() if k>=4 and k&(k-1)==0)==e4,(G.edges,d,'higher 2 factors',ed,e4)
        odd=lambda x:Counter({k:v for k,v in x.items() if k%2})
        assert odd(ed)==odd(elementary(ts)),(G.edges,d,'odd',ed,ts)
        pred=[2]*e2+[4]*(e4-len(ts))+[4*x for x in ts]
        assert elementary(pred)==ed,(G.edges,d,'exact',pred,ds)
        gt+=1
    return len(R),gt,gaps


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--atlas',type=int,default=5);ap.add_argument('--cycles',type=int,default=7);ap.add_argument('--seeded',type=int,default=0);args=ap.parse_args()
    t0=time.monotonic();cases=[]
    for G in nx.graph_atlas_g():
        if len(G)<=args.atlas:cases.append(('atlas',G))
    for n in range(3,args.cycles+1):cases.append(('cycle',nx.cycle_graph(n)))
    rng=random.Random(78)
    for i in range(args.seeded):
        n=6+i%2;cases.append(('seeded',nx.gnp_random_graph(n,.15+.7*rng.random(),seed=rng.randrange(2**32))))
    tot=Counter();gapcases=0
    for i,(tag,G) in enumerate(cases):
        grades,exact,gaps=check(G);tot[tag]+=1;tot['grades']+=grades;tot['exact']+=exact
        if gaps:
            gapcases+=1;print('nontrivial K candidate',tag,len(G),nx.to_graph6_bytes(G,header=False).decode().strip(),gaps,flush=True)
        if tag=='cycle' or i%25==0:print('checked',i+1,tag,len(G),'grades',grades,'full',exact,'seconds',round(time.monotonic()-t0,2),flush=True)
    print('PASS',dict(tot),'nontrivial K cases',gapcases,'elapsed',round(time.monotonic()-t0,2),flush=True)
if __name__=='__main__':main()
