#!/usr/bin/env python3
"""Exact standard-library replay of the finite all-location absorber certificate.
No LP, floating arithmetic, or SAT assumptions are used. See accompanying proof."""
from fractions import Fraction as Q
from itertools import combinations
from pathlib import Path
import json
import sys

def dot(a,b):
    assert len(a)==len(b)
    return sum(x*y for x,y in zip(a,b))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def mul(k,a):return tuple(k*x for x in a)
def unit(n,i):return tuple(int(j==i) for j in range(n))

def merge(intervals):
    out=[]
    for a,b in sorted(intervals):
        assert a<=b
        if out and out[-1][1]>=a:out[-1]=(out[-1][0],max(out[-1][1],b))
        else:out.append((a,b))
    return out

def covered(interval,intervals):
    a,b=interval
    return any(c<=a<=b<=d for c,d in merge(intervals))

def verify(cert):
    base=(Q(0),Q(1,25)); coverage={-1:[base]}; margins=[]; sensitivities=[]
    levels=[0,0,1,1,2,2,3,3,3,4]
    assert len(cert)==len(levels)
    for idx,(z,level) in enumerate(zip(cert,levels)):
        ks=z['right']; is_transport=z['transport']; n=2*len(ks)+is_transport
        assert all(3<=k<=5 for k in ks)
        forms=[];right=[]
        for i,k in enumerate(ks):
            row=[]
            for j in range(k):
                row.append(len(forms));forms.append(add(unit(n,2*i),mul(j,unit(n,2*i+1))))
            right.append(row)
        nr=len(forms);hole=z['hole']; assert 0<=hole<nr
        if is_transport:forms.append(unit(n,n-1))
        assert len(forms)<=14
        left=z['left']; assert all(3<=len(r)<=5 for r in left)
        assert sorted(i for row in left for i in row)==[i for i in range(len(forms)) if i!=hole]
        x=forms[hole]; translation=tuple(1 if i%2==0 else 0 for i in range(n))
        assert all(dot(f,translation)==1 for f in forms)
        basis=[tuple(v) for v in z['basis']]
        assert basis and all(len(v)==n and all(type(a)==int for a in v) and dot(x,v)==0 for v in basis)
        lo,hi=map(Q,z['interval']); assert Q(0)<lo<hi<Q(1)
        coeffs=[list(map(Q,c)) for c in z['coefficients']]
        witness=[]
        assert len(coeffs)==2
        for a,c in zip((lo,hi),coeffs):
            assert len(c)==len(basis)
            v=mul(a,translation)
            for k,b in zip(c,basis):v=add(v,mul(k,b))
            assert dot(x,v)==a
            witness.append(v)
        inequalities=[];moduli=[]
        for row in right+left:
            a=forms[row[0]];d=sub(forms[row[1]],a);k=len(row);moduli.append(d)
            for j,i in enumerate(row):
                eq=sub(forms[i],add(a,mul(j,d)))
                assert dot(eq,translation)==0
                assert all(dot(eq,v)==0 for v in basis+witness)
            inequalities.extend([(a,Q(0)),(sub(d,a),Q(0)),(mul(-1,add(a,mul(k-1,d))),Q(1)),(add(a,mul(k,d)),Q(-1))])
        assert len(moduli)<=8
        if is_transport:
            assert 0<level<=4 and z['parent'] is not None
            par=tuple(map(Q,z['parent'])); assert covered(par,[i for lev in coverage if lev<level for i in coverage[lev]])
            y=forms[-1];inequalities.extend([(y,-par[0]),(mul(-1,y),par[1])])
        else:assert level==0 and z['parent'] is None
        for f,c in inequalities:
            margin=min(dot(f,w)+c for w in witness)
            sens=sum(abs(dot(f,v)) for v in basis)
            assert margin>=Q(1,500),(idx,margin)
            assert sens<=27,(idx,sens)
            margins.append(margin);sensitivities.append(sens)
        for collection in (forms,moduli):
            for f,g in combinations(collection,2):
                assert any(dot(sub(f,g),v)!=0 for v in basis),(idx,f,g)
        for d in moduli:assert any(dot(d,v)!=0 for v in basis),(idx,d)
        coverage.setdefault(level,[]).append((lo,hi))
        print(f'{idx+1:2}: depth {level}, [{lo},{hi}], parent={z["parent"]}, directions={len(basis)}')
    assert covered((Q(0),Q(51,100)),[i for x in coverage.values() for i in x])
    print(f'PASS: {len(cert)} exact affine patterns; margin >= {min(margins)}, sensitivity <= {max(sensitivities)}; full half-interval coverage')
    return coverage

if __name__=='__main__':
    path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('all_location_certificate_agent40.json')
    verify(json.loads(path.read_text()))
