#!/usr/bin/env python3
"""Verify all rational certificates for the exact result a_3(4)=112/27.

Python standard library only. This verifier does not import the numerical search
or its symbolic algebra package. It reconstructs literal 4x4 polynomial matrices,
multiplies them, and checks every coefficient against nonnegative rational terms.
The endpoint reductions and diagonal averaging are justified in the proof text.
"""
from fractions import Fraction
from itertools import permutations, product
from pathlib import Path
import hashlib
import json
import sys

DIM=7
ZERO_EXP=(0,)*DIM
EDGES=[(u,v) for u in range(4) for v in range(u+1,4)]
PATTERNS=[(0,0,0,0),(0,0,0,1),(0,0,1,1),(0,0,1,2)]

def clean(p):
    return {e:c for e,c in p.items() if c}


def add(a,b):
    out=dict(a)
    for e,c in b.items():out[e]=out.get(e,Fraction(0))+c
    return clean(out)


def scale(a,c):
    return clean({e:v*c for e,v in a.items()})


def mul(a,b):
    out={}
    for ea,ca in a.items():
        for eb,cb in b.items():
            e=tuple(x+y for x,y in zip(ea,eb))
            out[e]=out.get(e,Fraction(0))+ca*cb
    return clean(out)


def var(i):
    e=list(ZERO_EXP);e[i]=1
    return {tuple(e):Fraction(1)}


def power(a,k):
    out={ZERO_EXP:Fraction(1)}
    for _ in range(k):out=mul(out,a)
    return out

S=var(0)
LITERALS=[S]
for i in range(1,7):LITERALS += [var(i),add(S,scale(var(i),-1))]


def multiply_matrices(a,b):
    out=[[{} for _ in range(4)] for _ in range(4)]
    for i in range(4):
        for j in range(4):
            for k in range(4):out[i][j]=add(out[i][j],mul(a[i][k],b[k][j]))
    return out


def trace_of_product(mats):
    product_matrix=multiply_matrices(multiply_matrices(mats[0],mats[1]),mats[2])
    out={}
    for i in range(4):out=add(out,product_matrix[i][i])
    return out


def matrices_for_case(pattern,supports):
    mats=[[[{} for _ in range(4)] for _ in range(4)] for _ in range(3)]
    for u,c in enumerate(pattern):mats[c][u][u]=S
    for e,(u,v) in enumerate(EDGES):
        x=var(e+1);other=add(S,scale(x,-1))
        if pattern[u]==pattern[v]:
            common=pattern[u]
            if supports[e]==0:entries={common:S}
            else:
                c,d=[i for i in range(3) if i!=common]
                entries={c:x,d:other}
        else:
            missing=next(i for i in range(3) if i not in (pattern[u],pattern[v]))
            chosen=pattern[u] if supports[e]==0 else pattern[v]
            entries={missing:x,chosen:other}
        for c,p in entries.items():mats[c][u][v]=mats[c][v][u]=p
    # The formal matrices literally sum to the all-s matrix and are symmetric.
    for u in range(4):
        for v in range(4):
            total={}
            for c in range(3):
                assert mats[c][u][v]==mats[c][v][u]
                total=add(total,mats[c][u][v])
            assert total==S
    return mats


def term_polynomial(description):
    tag=description[0]
    if tag=='square':
        indices,coefficient=description[1:]
        assert len(indices)==2 and len(coefficient)==DIM
        assert all(type(i) is int and 0<=i<len(LITERALS) for i in indices)
        assert all(type(c) is int for c in coefficient)
        linear={}
        for i,c in enumerate(coefficient):linear=add(linear,scale(var(i),c))
        return mul(mul(LITERALS[indices[0]],LITERALS[indices[1]]),power(linear,2))
    assert tag=='monomial'
    indices=description[1]
    assert len(indices)==4
    assert all(type(i) is int and 0<=i<len(LITERALS) for i in indices)
    out={ZERO_EXP:Fraction(1)}
    for i in indices:out=mul(out,LITERALS[i])
    return out


def exact_witness():
    mats=[[[Fraction(0) for _ in range(4)] for _ in range(4)] for _ in range(3)]
    for i in range(4):
        for c in range(3):mats[c][i][i]=Fraction(1,3)
        for j in range(4):
            if i!=j:mats[(i^j)-1][i][j]=Fraction(1)
    assert all(all(a[i][j]==a[j][i] and a[i][j]>=0 for i in range(4) for j in range(4)) for a in mats)
    assert all(sum(a[i][j] for a in mats)==1 for i in range(4) for j in range(4))
    value=sum(mats[0][i][j]*mats[1][j][k]*mats[2][k][i]
              for i,j,k in product(range(4),repeat=3))
    assert value==Fraction(112,27)
    return value,mats


def main():
    certificate_path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('trace_product_n4_117_certificate.json')
    raw=certificate_path.read_bytes();data=json.loads(raw)
    assert data['format']=='trace-product-n4-rational-sos-v1'
    assert data['variable_order']==['s','x01','x02','x03','x12','x13','x23']
    expected={(p,b) for p in PATTERNS for b in product((0,1),repeat=6)}
    seen=set();term_count=0;maximum_terms=0
    for case in data['cases']:
        pattern=tuple(case['pattern']);bits=tuple(case['supports']);key=(pattern,bits)
        assert key in expected and key not in seen;seen.add(key)
        mats=matrices_for_case(pattern,bits)
        target=mul(S,add(scale(power(S,3),4),scale(trace_of_product(mats),-1)))
        total={}
        for weight_string,description in case['terms']:
            weight=Fraction(weight_string)
            assert weight>=0
            total=add(total,scale(term_polynomial(description),weight))
        assert target==total,('coefficient identity failed',pattern,bits)
        assert all(sum(e)==4 for e in total)
        term_count+=len(case['terms']);maximum_terms=max(maximum_terms,len(case['terms']))
    assert seen==expected and len(data['cases'])==256
    # Verify that the four representatives cover all 3^4 pure diagonal patterns.
    diagonal_orbit=set()
    for p in PATTERNS:
        for vp in permutations(range(4)):
            for cp in permutations(range(3)):diagonal_orbit.add(tuple(cp[p[vp[u]]] for u in range(4)))
    assert diagonal_orbit==set(product(range(3),repeat=4))
    value,mats=exact_witness()
    print(json.dumps({'status':'PASS','arithmetic':'Python standard-library exact Fraction coefficients',
                      'certificate_sha256':hashlib.sha256(raw).hexdigest(),
                      'verified_support_cases':len(seen),'covered_pure_diagonal_patterns':len(diagonal_orbit),
                      'nonnegative_rational_terms':term_count,'maximum_terms_per_case':maximum_terms,
                      'attaining_trace':str(value),
                      'attaining_matrices':[[[str(x) for x in row] for row in a] for a in mats],
                      'scope':'Exact certificate identities, exhaustive finite case indexing, and literal attaining matrices. Endpoint and diagonal-averaging proofs are in the manuscript. No full Lean claim.'},indent=2))


if __name__=='__main__':main()
