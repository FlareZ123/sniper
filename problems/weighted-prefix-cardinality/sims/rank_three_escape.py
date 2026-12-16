#!/usr/bin/env python3
"""Complete exact rank-three, all-bias escape certificate.

Enumerates directed junction kernels of two partial permutations.  Each graph
has exactly two outdegree-two and two indegree-two vertices.  Degree-one chains
are replaced by their maximal admissible survival weights, preserving one killed
vertex if otherwise saturated.  Exact integer determinant polynomials are tested
on p in [1/2,1] by rational Bernstein subdivision; q=1-p.

Standard library only.  No numerical root finder or sampling enters the proof.
"""
from __future__ import annotations
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import permutations, product
from math import comb, gcd
from pathlib import Path
import argparse, hashlib, json, time

ZERO=(0,)
ONE=(1,)
P=(0,1)
Q=(1,-1)
PQ=(0,1,-1)

def trim(a):
    a=list(a)
    while len(a)>1 and a[-1]==0:a.pop()
    return tuple(a)
def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a):c[i]+=x
    for i,x in enumerate(b):c[i]+=x
    return trim(c)
def neg(a):return tuple(-x for x in a)
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return trim(c)
def value(a,x):
    v=0
    for c in reversed(a):v=v*x+c
    return v
def parity(perm):return -1 if sum(perm[i]>perm[j] for i in range(len(perm)) for j in range(i+1,len(perm)))%2 else 1
@lru_cache(None)
def determinant(matrix):
    n=len(matrix)
    if not n:return ONE
    ans=ZERO
    for perm in permutations(range(n)):
        term=(parity(perm),)
        for i,j in enumerate(perm):term=mul(term,matrix[i][j])
        ans=add(ans,term)
    return ans
def cofactor(matrix,root):
    return determinant(tuple(tuple(v for j,v in enumerate(row) if j!=root)
                             for i,row in enumerate(matrix) if i!=root))

def strong(n,edges):
    adjacency=[set() for _ in range(n)]
    for u,v,_,_ in edges:adjacency[u].add(v)
    for source in range(n):
        seen={source}
        while True:
            enlarged=seen|set().union(*(adjacency[u] for u in seen))
            if enlarged==seen:break
            seen=enlarged
        if len(seen)!=n:return False
    return True

def kernel(edges,n,preserve=None):
    T=[[ZERO for _ in range(n)] for _ in range(n)]
    for i,(u,v,start,end) in enumerate(edges):
        w=(P,Q)[start]
        if start!=end or i==preserve:w=mul(w,(P,Q)[end])
        T[u][v]=add(T[u][v],w)
    return tuple(tuple(sub(ONE if i==j else ZERO,T[i][j]) for j in range(n)) for i in range(n))

def transform(a):
    """Integer coefficients 2^degree * a((1+t)/2)."""
    d=len(a)-1;b=[0]*(d+1)
    for k,c in enumerate(a):
        for j in range(k+1):b[j]+=c*comb(k,j)*2**(d-k)
    return trim(b)
def divide_one_minus_t(a):
    assert value(a,1)==0 and len(a)>1
    b=[a[0]]
    for k in range(1,len(a)-1):b.append(a[k]+b[-1])
    assert a[-1]==-b[-1]
    return trim(b)
def primitive(a):
    g=0
    for c in a:g=gcd(g,abs(c))
    assert g>0
    return tuple(c//g for c in a),g
def bernstein(a,left,right):
    d=len(a)-1;span=right-left
    power=[sum(F(a[k])*comb(k,j)*left**(k-j)*span**j for k in range(j,d+1)) for j in range(d+1)]
    return tuple(sum(power[j]*F(comb(i,j),comb(d,j)) for j in range(i+1)) for i in range(d+1))
def string_fraction(a):return str(a.numerator) if a.denominator==1 else f'{a.numerator}/{a.denominator}'

@lru_cache(None)
def certify(a):
    if a==ZERO:return {'zero':True}
    b=transform(a);left_zero=right_zero=0
    while len(b)>1 and b[0]==0:b=trim(b[1:]);left_zero+=1
    while len(b)>1 and value(b,1)==0:b=divide_one_minus_t(b);right_zero+=1
    b,content=primitive(b)
    assert b[0]>0 and value(b,1)>0, ('NEGATIVE ENDPOINT',a,b)
    stack=[(F(0),F(1),0)];leaves=[]
    while stack:
        left,right,depth=stack.pop();coeff=bernstein(b,left,right)
        if min(coeff)>=0:
            leaves.append({'left':string_fraction(left),'right':string_fraction(right),
                           'bernstein':[string_fraction(c) for c in coeff]})
            continue
        mid=(left+right)/2
        assert value(b,mid)>=0, ('COUNTEREXAMPLE MIDPOINT',a,b,mid,value(b,mid))
        assert depth<20, ('UNRESOLVED BERNSTEIN CELL',a,b,left,right)
        stack.append((mid,right,depth+1));stack.append((left,mid,depth+1))
    return {'zero':False,'original_coefficients':list(a),'transform_power_of_two':len(a)-1,
            'left_zero_multiplicity':left_zero,'right_zero_multiplicity':right_zero,
            'positive_integer_content':content,'reduced_coefficients':list(b),'leaves':leaves}

def enumerate_kernels():
    # t vertices have both degrees two; 2-t split-only and 2-t merge-only.
    for t in (2,1,0):
        s=4-t
        both=list(range(t));splits=list(range(t,2));merges=list(range(2,s))
        assert len(splits)==len(merges)==2-t
        for choices in product((0,1),repeat=2*(2-t)):
            single_in=dict(zip(splits,choices[:2-t]));single_out=dict(zip(merges,choices[2-t:]))
            ins=[];outs=[]
            for v in range(s):
                ins.extend((v,c) for c in ((single_in[v],) if v in single_in else (0,1)))
                outs.extend((v,c) for c in ((single_out[v],) if v in single_out else (0,1)))
            assert len(ins)==len(outs)==s+2
            for pairing in permutations(range(len(ins))):
                edges=tuple((u,ins[j][0],lab,ins[j][1]) for (u,lab),j in zip(outs,pairing))
                yield t,choices,pairing,edges,tuple(both+splits),s

def main(output):
    begin=time.monotonic();counts=Counter();by_overlap={};polys={};witnesses={};equalities=[]
    for t,choices,pairing,edges,roots,s in enumerate_kernels():
        counts['raw_pairings']+=1
        by_overlap.setdefault(t,Counter())['raw_pairings']+=1
        if not strong(s,edges):continue
        counts['strong_pairings']+=1;by_overlap[t]['strong_pairings']+=1
        # Saturated contraction has no killing: keep exactly one unary vertex.
        preserve_options=range(len(edges)) if t==2 and all(a==b for _,_,a,b in edges) else (None,)
        for preserve in preserve_options:
            counts['killed_kernels']+=1;by_overlap[t]['killed_kernels']+=1
            M=kernel(edges,s,preserve)
            det=determinant(M)
            assert value(det,F(2,3))>0
            for root in roots:
                counts['root_cases']+=1;by_overlap[t]['root_cases']+=1
                cof=cofactor(M,root)
                target=sub(mul((1,1),det),mul(PQ,cof))
                record={'overlap':t,'single_port_labels':list(choices),'pairing':list(pairing),
                        'edges':[list(e) for e in edges],'preserved_chain':preserve,'root':root}
                if target not in polys:
                    polys[target]=certify(target);witnesses[target]=record
                if target==ZERO:
                    counts['equality_root_cases']+=1
                    equalities.append(record)
    expected={2:24,1:480,0:11520}
    assert {t:c['raw_pairings'] for t,c in by_overlap.items()}==expected
    assert counts['raw_pairings']==12024
    catalog=[]
    for a,c in sorted(polys.items()):
        entry=dict(c);entry['polynomial_coefficients']=list(a);entry['witness']=witnesses[a]
        catalog.append(entry)
    nonzero=[c for c in catalog if not c['zero']]
    counts['distinct_polynomials']=len(catalog)
    counts['nonzero_polynomials']=len(nonzero)
    counts['bernstein_leaves']=sum(len(c['leaves']) for c in nonzero)
    counts['bernstein_coefficients']=sum(len(leaf['bernstein']) for c in nonzero for leaf in c['leaves'])
    counts['negative_bernstein_coefficients']=0
    counts['max_polynomial_degree']=max(len(c['polynomial_coefficients'])-1 for c in nonzero)
    result={'status':'PASS','scope':'All finite strongly connected rank-three two-label partial-permutation graphs; p in [1/2,1), q=1-p',
            'bound':'g >= p*q/(1+p)','counts':dict(counts),
            'by_overlap':{str(t):dict(c) for t,c in by_overlap.items()},
            'equality_examples':equalities,'polynomial_certificates':catalog}
    data=json.dumps(result,separators=(',',':'),sort_keys=True)+'\n'
    Path(output).write_text(data)
    print(json.dumps({k:v for k,v in result.items() if k not in ('equality_examples','polynomial_certificates')},indent=2,sort_keys=True))
    print('sha256',hashlib.sha256(data.encode()).hexdigest(),'bytes',len(data))
    print('elapsed_seconds',round(time.monotonic()-begin,3))

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--output',default='rank_three_escape_certificate.json')
    main(parser.parse_args().output)
