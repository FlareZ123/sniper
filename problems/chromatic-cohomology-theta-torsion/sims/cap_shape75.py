#!/usr/bin/env python3
"""Independent literal triangle graded integer relation matrices.

No path/cycle transfer, interval recursion or support descent in this
checker. Each column is a literal capped monomial multiple of h_m.
"""
from itertools import product
from collections import defaultdict, Counter
from fractions import Fraction
from functools import lru_cache
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form

EDGES=((0,1),(1,2),(0,2))

@lru_cache(None)
def presentation(m,caps):
    box=list(product(*(range(a) for a in caps)))
    by_degree=defaultdict(list)
    for t in box: by_degree[sum(t)].append(t)
    ind={d:{t:i for i,t in enumerate(ts)} for d,ts in by_degree.items()}
    cols=defaultdict(list)
    for i,j in EDGES:
        for p in box:
            d=sum(p)+m-1
            if d not in ind:continue
            col={}
            for k in range(m):
                t=list(p);t[i]+=k;t[j]+=m-1-k;t=tuple(t)
                if t in ind[d]:col[ind[d][t]]=1
            if col:cols[d].append(col)
    return {d:(len(ts),cols[d]) for d,ts in by_degree.items()}

def rank(cols):
    piv={}
    for col in cols:
        c={i:Fraction(v) for i,v in col.items()}
        while c:
            i=min(c);v=c[i]
            if i not in piv:
                piv[i]={j:x/v for j,x in c.items()}
                break
            for j,x in piv[i].items():
                y=c.get(j,0)-v*x
                if y:c[j]=y
                elif j in c:del c[j]
    return len(piv)

@lru_cache(None)
def hilbert(m,caps):
    if 0 in caps:return {}
    return {d:n-rank(cs) for d,(n,cs) in presentation(m,caps).items()}

def kink(m,a,b,k):
    h0,h1,h2=(hilbert(m,(q,a,b)) for q in (k-1,k,k+1))
    ds=set(h0)|set(h1)|{d-1 for d in h2}|{d-1 for d in h1}
    c={d:h1.get(d,0)-h0.get(d,0)-h2.get(d+1,0)+h1.get(d+1,0) for d in ds}
    assert all(v>=0 for v in c.values()),(m,a,b,k,c)
    return {d:v for d,v in c.items() if v}

def torsion(m,caps):
    res=[]
    for d,(n,cs) in presentation(m,caps).items():
        if not cs:continue
        mat=Matrix(n,len(cs),lambda i,j:cs[j].get(i,0))
        sm=smith_normal_form(mat,domain=ZZ)
        for i in range(min(sm.shape)):
            q=abs(int(sm[i,i]))
            if q>1:res.append((d,q))
    return res

def main():
    tests=0;deep=0
    for m in range(2,9):
        for a,b in product(range(1,m+1),repeat=2):
            D=max(min(a,m-a),min(b,m-b))
            for k in range(1,m):
                d=min(k,m-k)
                if d<=D:continue
                tests+=1
                c=kink(m,a,b,k)
                if c:
                    deep+=1
                    assert k==m-d and d==D+1 and min(a,m-a)==min(b,m-b)==D,(m,a,b,k,c)
    print('heterogeneous literal rational new-depth tests',tests,'nonzero',deep,flush=True)
    ktests=0;stests=0
    for m in range(2,13):
        for i in range(1,m//2+1):
            a=m-i+1;k=m-i
            c=kink(m,a,a,k)
            assert c=={m+k-3:1},(m,i,c)
            ktests+=1
        for j in range(1,(m-2)//2+1):
            a=m-j;f=m-2*j
            t=torsion(m,(a,a,a))
            assert t==[(2*m-3-j,f)],(m,j,t)
            stests+=1
    print('uniform deepest kink multiplicity/birth tests',ktests,'central exact integer Smith tests',stests,flush=True)
if __name__=='__main__':main()
