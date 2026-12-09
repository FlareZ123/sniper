#!/usr/bin/env python3
"""Exact rational diagnostics for multi-block angular lifting.

No numerical LP solver or tolerance. A general finite table is split along
an exact rational kernel direction; both branches conserve every marginal.
We check all leaves for small tables and sample exact branches for larger
whole-lift tests. The proof, not sampling, establishes the general result.
"""
from fractions import Fraction as F
from itertools import product
from math import prod
import random

rng = random.Random(5704066)

def random_prob(n):
    a = [rng.randrange(1,8) for _ in range(n)]
    return [F(x,sum(a)) for x in a]

def cols_and_product(margs):
    keys=list(product(*(range(len(v)) for v in margs)))
    table={k:prod((margs[i][t] for i,t in enumerate(k)),start=F(1)) for k in keys}
    return {k:x for k,x in table.items() if x}

def marginals(table, sizes):
    res=[[F(0)]*n for n in sizes]
    for key,w in table.items():
        assert w>0
        for i,k in enumerate(key): res[i][k]+=w
    return res

def null_direction(keys,sizes):
    """One exact nonzero dependence among augmented indicator columns."""
    # Normalization plus all but last coordinate in each marginal.
    a=[[F(1)]*len(keys)]
    for i,n in enumerate(sizes):
        for j in range(n-1): a.append([F(k[i]==j) for k in keys])
    pivot_cols=[]; rr=0
    for col in range(len(keys)):
        p=next((k for k in range(rr,len(a)) if a[k][col]),None)
        if p is None: continue
        a[rr],a[p]=a[p],a[rr]
        div=a[rr][col]; a[rr]=[x/div for x in a[rr]]
        for r in range(len(a)):
            if r==rr or not a[r][col]: continue
            mul=a[r][col]; a[r]=[x-mul*y for x,y in zip(a[r],a[rr])]
        pivot_cols.append(col); rr+=1
        if rr==len(a): break
    free=next((j for j in range(len(keys)) if j not in pivot_cols),None)
    if free is None:return None
    d=[F(0)]*len(keys); d[free]=F(1)
    for r,j in enumerate(pivot_cols):d[j]=-a[r][free]
    assert sum(d)==0
    assert any(x<0 for x in d) and any(x>0 for x in d)
    for i,n in enumerate(sizes):
        for j in range(n):assert sum(d[k] for k,key in enumerate(keys) if key[i]==j)==0
    return d

def split(table,sizes):
    keys=list(table); d=null_direction(keys,sizes)
    if d is None:return None
    a=min(table[k]/(-v) for k,v in zip(keys,d) if v<0)
    b=min(table[k]/v for k,v in zip(keys,d) if v>0)
    plus={k:table[k]+a*v for k,v in zip(keys,d)}
    minus={k:table[k]-b*v for k,v in zip(keys,d)}
    assert min(plus.values())==min(minus.values())==0
    p=b/(a+b)
    assert all(p*plus[k]+(1-p)*minus[k]==table[k] for k in keys)
    plus={k:v for k,v in plus.items() if v};minus={k:v for k,v in minus.items() if v}
    assert len(plus)<len(table) and len(minus)<len(table)
    return p,plus,minus

def leaves(table,sizes):
    s=split(table,sizes)
    if s is None:
        yield F(1),table;return
    p,a,b=s
    for w,t in leaves(a,sizes):yield p*w,t
    for w,t in leaves(b,sizes):yield (1-p)*w,t

def sample_sparse(margs):
    sizes=list(map(len,margs));table=cols_and_product(margs)
    while True:
        s=split(table,sizes)
        if s is None:break
        p,a,b=s;table=a if rng.randrange(p.denominator)<p.numerator else b
    assert marginals(table,sizes)==margs
    assert len(table)<=1+sum(n-1 for n in sizes)
    return table

def exact_mixture_tests():
    cases=leaf_count=0
    for sizes in [(2,2),(2,3),(3,3),(2,2,2),(2,2,3)]:
        for _ in range(10):
            margs=[random_prob(n) for n in sizes]; orig=cols_and_product(margs); mean={k:F(0) for k in orig}; total=F(0)
            for w,t in leaves(orig,sizes):
                assert marginals(t,sizes)==margs
                assert len(t)<=1+sum(n-1 for n in sizes)
                total+=w;leaf_count+=1
                for k,v in t.items():mean[k]+=w*v
            assert total==1 and mean==orig;cases+=1
    return cases,leaf_count

def vec_mean(probs,points):
    return tuple(sum(w*p[j] for w,p in zip(probs,points)) for j in range(len(points[0])))

def zero_config(n):
    probs=random_prob(n);d=n-1
    points=[tuple(F(rng.randrange(-3,4)) for _ in range(d)) for _ in range(n-1)]
    last=tuple(-sum(probs[i]*points[i][j] for i in range(n-1))/probs[-1] for j in range(d))
    points.append(last);assert all(x==0 for x in vec_mean(probs,points))
    return probs,points

def full_lift_tests():
    ncases=0;worst=F(0);count_patterns=0
    for b in (1,2,3):
        for _ in range(100):
            k=rng.randrange(2,7);w=random_prob(k)
            allR=[];allD=[];allQ=[];allE=[];allM=[];allS=[]
            for i in range(b):
                signed=[F(rng.randrange(-4,5)) for _ in range(k)]
                s=sum(a*t for a,t in zip(w,signed))
                if s<0:s=-s;signed=[-t for t in signed]
                if s==0:signed[0]+=1;s=sum(a*t for a,t in zip(w,signed))
                assert s>0;R=list(map(abs,signed));W=sum(a*t for a,t in zip(w,R));remain=s;D=[]
                for a,t in zip(w,R):
                    if t==0:D.append(a);continue
                    take=min(remain,a*t);remain-=take;D.append(take/t)
                assert remain==0 and sum(0<x<a for x,a in zip(D,w))<=1
                n=rng.randrange(2,5);probs,points=zero_config(n);m=n-1;e=tuple(F(rng.randrange(-5,6)) for _ in range(m));allM.append(m);allE.append(e)
                residual=[j for j in range(k) if w[j]>D[j] and R[j]>0];Q={}
                if residual:
                    p=[R[j]*(w[j]-D[j])/(W-s) for j in residual];assert sum(p)==1
                    table=sample_sparse([p,probs]);assert len(table)<=len(p)+len(probs)-1
                    for l,j in enumerate(residual):
                        Q[j]={t:v/p[l] for (r,t),v in table.items() if r==l}
                        assert sum(Q[j].values())==1
                    assert sum(len(v)-1 for v in Q.values())<=m
                else: assert W==s
                allR.append(R);allD.append(D);allQ.append((points,Q));allS.append(s)
            # Build the actual terminal table (rows carry scalar atom identity).
            total_support=0;mom=[[F(0)]*m for m in allM]
            for j in range(k):
                patcount=0;row_mass=F(0)
                choices=[]
                for i in range(b):
                    d=allD[i][j]/w[j];opts=[]
                    if d>0:opts.append((0,d))
                    if d<1:opts.append((1,1-d))
                    choices.append(opts)
                for pattern in product(*choices):
                    residual=[i for i,(tag,p) in enumerate(pattern) if tag];pw=prod((p for tag,p in pattern),start=F(1));assert pw>0
                    patcount+=1
                    if residual:
                        labels=[list(allQ[i][1][j]) for i in residual]
                        margs=[[allQ[i][1][j][t] for t in lab] for i,lab in zip(residual,labels)]
                        sparse=sample_sparse(margs)
                        assert len(sparse)<=1+sum(len(q)-1 for q in margs)
                    else:labels=[];sparse={():F(1)}
                    total_support+=len(sparse)
                    for key,v in sparse.items():
                        a=w[j]*pw*v;row_mass+=a
                        for i in range(b):
                            z=allE[i] if i not in residual else allQ[i][0][labels[residual.index(i)][key[residual.index(i)]]]
                            for l,t in enumerate(z):mom[i][l]+=a*allR[i][j]*t
                assert row_mass==w[j];count_patterns+=patcount
            for i in range(b):assert mom[i]==[allS[i]*t for t in allE[i]]
            cap=k-1+2**b+2**(b-1)*sum(allM)
            assert total_support<=cap,(k,b,total_support,cap)
            worst=max(worst,F(total_support,cap));ncases+=1
    return ncases,count_patterns,worst

if __name__=='__main__':
    a,b=exact_mixture_tests();c,d,e=full_lift_tests()
    print(f'PASS exact product mixtures={a}, enumerated leaves={b}; whole sparse lifts={c}, patterns={d}, max support/bound={e}')
