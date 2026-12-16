#!/usr/bin/env python3
"""Independent exact integer presentation tests for the all-m star lemma."""
from itertools import combinations, product
from functools import lru_cache
from collections import Counter
from random import Random
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form

@lru_cache(None)
def exps(n,d,cap):
    if n==0: return ((),) if d==0 else ()
    if d<0: return ()
    return tuple((a,)+r for a in range(min(d,cap)+1) for r in exps(n-1,d-a,cap))

def smith(n, rows):
    """Integral unit elimination, then literal Smith on residual lattice."""
    piv={}; todo=[dict(r) for r in rows]; deferred=[]
    while True:
        changed=False
        for row in todo:
            for k,pr in piv.items():
                c=row.pop(k,0)
                if c:
                    for j,v in pr.items():
                        nv=row.get(j,0)-c*v
                        if nv: row[j]=nv
                        else: row.pop(j,None)
            if not row: continue
            k=next((k for k,v in row.items() if abs(v)==1),None)
            if k is None: deferred.append(row); continue
            c=row.pop(k); piv[k]={j:c*v for j,v in row.items()}; changed=True
        if not changed: break
        todo,deferred=deferred,[]
    cols=sorted(set().union(*(set(r) for r in deferred))) if deferred else []
    if not cols: return n-len(piv),()
    mat=Matrix([[r.get(c,0) for c in cols] for r in deferred])
    diag=smith_normal_form(mat,domain=ZZ)
    ds=[abs(int(diag[i,i])) for i in range(min(diag.shape)) if diag[i,i]]
    return n-len(piv)-len(ds),tuple(sorted(d for d in ds if d>1))

def add(row,k,v):
    if k is None: return
    val=row.get(k,0)+v
    if val: row[k]=val
    else: row.pop(k,None)

def inc(a, inds, cap):
    z=list(a)
    for i in inds:
        z[i]+=1
        if z[i]>cap: return None
    return tuple(z)

def literal(n,facets,m,d):
    cap=m-1; N=n+len(facets); xs=exps(N,d,cap); idx={x:i for i,x in enumerate(xs)}
    rows=[]
    for i,F in enumerate(facets):
        for a in F:
            for u in exps(N,d-cap,cap):
                row={}
                for j in range(m):
                    z=inc(u,[a]*j+[n+i]*(cap-j),cap)
                    add(row,idx.get(z),1)
                rows.append(row)
    return smith(len(xs),rows)

def module(n,facets,cap,d):
    s=len(facets); basis=[]
    for mask in range(1<<s):
        k=d-mask.bit_count()
        if k>=0: basis.extend((mask,u) for u in exps(n,k,cap))
    idx={x:i for i,x in enumerate(basis)}; rows=[]
    for i,(a,b,c) in enumerate(facets):
        for mask in range(1<<s):
            if (mask>>i)&1: continue
            k=d-mask.bit_count()-2
            if k<0: continue
            y=mask|(1<<i)
            for u in exps(n,k,cap):
                r={}; t={}
                for j,sgn in [(b,1),(a,-1)]: add(r,idx.get((y,inc(u,[j],cap))),sgn)
                for j,sgn in [(c,1),(a,-1)]: add(t,idx.get((y,inc(u,[j],cap))),sgn)
                for j,k2,sgn in [(c,c,1),(c,b,-1),(a,c,-1),(a,b,1)]:
                    add(t,idx.get((mask,inc(u,[j,k2],cap))),sgn)
                rows.extend([r,t])
    return smith(len(basis),rows)

def predicted(n,facets,m,d):
    free=0; tors=[]; s=len(facets)
    for mask in range(1<<s):
        F=tuple(facets[i] for i in range(s) if (mask>>i)&1)
        inactive=s-len(F)
        if m==3 and inactive: continue
        for e in product(range(m-3),repeat=inactive):
            k=d-(m-3)*len(F)-sum(e)
            if k<0: continue
            f,t=module(n,F,m-1,k);free+=f;tors.extend(t)
    # The direct sum's invariant factors combine coprime cyclic factors.
    if not tors: return free,()
    from sympy import factorint
    primary={}
    for x in tors:
        for p,a in factorint(x).items(): primary.setdefault(int(p),[]).append(int(p)**int(a))
    k=max(map(len,primary.values())); out=[1]*k
    for factors in primary.values():
        for i,v in enumerate(sorted(factors),k-len(factors)): out[i]*=v
    return free,tuple(out)

def main():
    rng=Random(630127)
    cases=[]
    for n in (3,4,5):
        triples=list(combinations(range(n),3))
        for s in range(1,min(3,len(triples))+1):
            for _ in range(3):
                F=tuple(tuple(rng.sample(t,3)) for t in rng.sample(triples,s))
                for m in (3,4,5):
                    maxd=min(6,(m-1)+s*(m-3)+2)
                    for d in range(maxd+1):cases.append((n,F,m,d))
    for n,F,m,d in cases:
        x=literal(n,F,m,d); y=predicted(n,F,m,d)
        assert x==y,(n,F,m,d,x,y)
    # Standard six-vertex RP2 triangulation; verify incidence edges and
    # every edge belongs to two facets.
    F=((0,1,2),(0,1,3),(0,2,4),(0,3,5),(0,4,5),
       (1,2,5),(1,3,4),(1,4,5),(2,3,4),(2,3,5))
    assert Counter(e for t in F for e in combinations(t,2))==Counter({e:2 for e in combinations(range(6),2)})
    x=literal(6,F,3,3);y=module(6,F,2,3);z=module(6,F,3,3)
    assert x==y and x[1]==z[1]==(2,) and z[0]==x[0]+6,(x,y,z)
    rp=x
    # Check binary section for every terminal assignment, including repeated
    # values; compare pure cubes on all random small modules too.
    for a,b,c in product(range(2),repeat=3):
        v=a-c if a==b else 0
        assert (b-a)*v==0 and (c-a)*(v+c-b)==0
    tests=0
    for n in range(3,8):
        triples=list(combinations(range(n),3))
        for _ in range(12):
            F=tuple(rng.sample(triples,rng.randrange(1,min(7,len(triples))+1)))
            x=module(n,F,2,3);z=module(n,F,3,3)
            assert x[1]==z[1] and z[0]==x[0]+n,(n,F,x,z)
            tests+=1
    print('PASS literal star tensor comparisons',len(cases),'pure cube splits',tests,'RP2',rp)

if __name__=='__main__':main()
