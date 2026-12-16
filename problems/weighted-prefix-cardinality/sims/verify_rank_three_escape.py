#!/usr/bin/env python3
"""Independent exact reader for the rank-three polynomial certificate.

No imports from rank_three_escape.py.  Matrix identities are reconstructed from
each literal port witness and checked at ten rational biases by ordinary rational
Gaussian elimination, rather than a symbolic Leibniz determinant expansion.
Since the target has degree <=9, ten evaluations prove its polynomial identity.
The recorded Bernstein basis is expanded back to power coefficients independently.
This verifies the catalog; exhaustive port coverage belongs to the generator and
the finite combinatorial argument in the manuscript.
"""
from fractions import Fraction as R
from math import comb
from pathlib import Path
import json, sys

def clean(p):
    p=list(p)
    while len(p)>1 and p[-1]==0:p.pop()
    return p
def plus(a,b):
    v=[R(0)]*max(len(a),len(b))
    for i,x in enumerate(a):v[i]+=x
    for i,x in enumerate(b):v[i]+=x
    return clean(v)
def times(a,b):
    v=[R(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):v[i+j]+=x*y
    return clean(v)
def power(p,n):
    r=[R(1)]
    for _ in range(n):r=times(r,p)
    return r
def evaluate(a,p):
    ans=R(0)
    for c in reversed(a):ans=ans*p+c
    return ans
def det_gaussian(m):
    a=[list(map(R,row)) for row in m];n=len(a);result=R(1)
    for k in range(n):
        pivot=next((i for i in range(k,n) if a[i][k]),None)
        if pivot is None:return R(0)
        if pivot!=k:a[k],a[pivot]=a[pivot],a[k];result=-result
        v=a[k][k];result*=v
        for j in range(k,n):a[k][j]/=v
        for i in range(k+1,n):
            v=a[i][k]
            for j in range(k,n):a[i][j]-=v*a[k][j]
    return result

def check_witness(w):
    edges=[tuple(e) for e in w['edges']]
    n=1+max(max(e[:2]) for e in edges)
    assert 2<=n<=4 and len(edges)==n+2
    outs=[(u,a) for u,_,a,_ in edges];ins=[(v,b) for _,v,_,b in edges]
    assert len(set(outs))==len(outs) and len(set(ins))==len(ins)
    assert all(0<=u<n and 0<=v<n and a in (0,1) and b in (0,1) for u,v,a,b in edges)
    od=[sum(u==v for u,_ in outs) for v in range(n)]
    ind=[sum(u==v for u,_ in ins) for v in range(n)]
    assert all(1<=x<=2 for x in od+ind)
    assert sum(x==2 for x in od)==sum(x==2 for x in ind)==2
    assert all(od[v]==2 or ind[v]==2 for v in range(n))
    assert sum(od[v]==ind[v]==2 for v in range(n))==w['overlap']
    assert od[w['root']]==2
    for root in range(n):
        seen={root}
        for _ in range(n):seen|={v for u,v,_,_ in edges if u in seen}
        assert len(seen)==n
    sat=all(x==2 for x in od+ind) and all(a==b for _,_,a,b in edges)
    keep=w['preserved_chain']
    if sat:assert isinstance(keep,int) and 0<=keep<len(edges)
    else:assert keep is None
    return edges,n

def matrix_at(w,edges,n,p):
    q=1-p;weights=(p,q);T=[[R(0)]*n for _ in range(n)]
    for i,(u,v,a,b) in enumerate(edges):
        entry=weights[a]
        if a!=b or i==w['preserved_chain']:entry*=weights[b]
        T[u][v]+=entry
    assert all(sum(row)<=1 for row in T)
    assert any(sum(row)<1 for row in T)
    assert all(sum(T[i][j] for i in range(n))<=1 for j in range(n))
    return [[R(i==j)-T[i][j] for j in range(n)] for i in range(n)]

def main(path):
    data=json.loads(Path(path).read_text());catalog=data['polynomial_certificates']
    seen=set();positive=0;matrix_evaluations=0;zero_polys=0
    biases=[R(i,i+1) for i in range(1,11)]
    for entry in catalog:
        coef=entry['polynomial_coefficients'];key=tuple(coef)
        assert key not in seen;seen.add(key)
        assert coef==clean(coef) and all(isinstance(c,int) for c in coef) and len(coef)<=10
        witness=entry['witness'];edges,n=check_witness(witness)
        # Ten independent exact evaluations determine the degree <=9 identity.
        for p in biases:
            matrix=matrix_at(witness,edges,n,p);root=witness['root']
            d=det_gaussian(matrix)
            sub=[[matrix[i][j] for j in range(n) if j!=root] for i in range(n) if i!=root]
            c=det_gaussian(sub)
            assert d>0 and c>0
            assert (1+p)*d-p*(1-p)*c==evaluate(coef,p)
            matrix_evaluations+=1
        if entry['zero']:
            assert coef==[0];zero_polys+=1;continue
        assert entry['original_coefficients']==coef
        # Horner composition, independent of the generator's binomial transform.
        transformed=[R(0)]
        for c in reversed(coef):transformed=plus(times(transformed,[R(1,2),R(1,2)]),[R(c)])
        transformed=[x*2**(len(coef)-1) for x in transformed]
        assert entry['transform_power_of_two']==len(coef)-1
        reduced=list(map(R,entry['reduced_coefficients']))
        factor=times(power([R(0),R(1)],entry['left_zero_multiplicity']),
                     power([R(1),R(-1)],entry['right_zero_multiplicity']))
        content=entry['positive_integer_content'];assert isinstance(content,int) and content>0
        reconstructed=[x*content for x in times(factor,reduced)]
        assert clean(transformed)==clean(reconstructed)
        assert len(entry['leaves'])==1
        leaf=entry['leaves'][0];assert R(leaf['left'])==0 and R(leaf['right'])==1
        beta=list(map(R,leaf['bernstein']));degree=len(reduced)-1
        assert len(beta)==degree+1 and all(x>0 for x in beta)
        from_bernstein=[R(0)]
        for i,bi in enumerate(beta):
            basis=times(power([R(0),R(1)],i),power([R(1),R(-1)],degree-i))
            from_bernstein=plus(from_bernstein,[bi*comb(degree,i)*x for x in basis])
        assert clean(from_bernstein)==clean(reduced)
        positive+=len(beta)
    assert len(catalog)==655 and zero_polys==1 and positive==4644 and matrix_evaluations==6550
    print(json.dumps({'status':'PASS','distinct_polynomials':len(catalog),'zero_polynomials':zero_polys,
          'independent_exact_matrix_evaluations':matrix_evaluations,'positive_bernstein_coefficients':positive,
          'identity_method':'Degree <=9 and ten distinct exact rational evaluations',
          'scope':'Catalog algebra, literal witness validity, exact determinant identities, and full-interval positivity. Exhaustive junction coverage is checked by the generator and proved in the manuscript.'},indent=2,sort_keys=True))

if __name__=='__main__':
    assert len(sys.argv)==2
    main(sys.argv[1])
