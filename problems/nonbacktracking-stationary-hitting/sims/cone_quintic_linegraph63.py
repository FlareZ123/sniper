#!/usr/bin/env python3
"""Exact all-order exhaustion of the remaining lower-degree f=5 line graphs.

Uses the semiregular global residue theorem, hence no local factor census.
SymPy is used only for exact rational polynomials and verified Bezout
identities. Every integer factorization is proved by ordinary trial division.
"""
from cone_small_complement73 import (
    S, F, p, scalars, evals, feasible, numden, bezout_const, val, polyval,
)
from math import gcd, isqrt, prod
from pathlib import Path
from hashlib import sha256
import argparse
import json


def trial_factors(value):
    value=int(value)
    assert value>=1
    original=value
    out={}
    prime=2
    while prime*prime<=value:
        while value%prime==0:
            out[prime]=out.get(prime,0)+1
            value//=prime
        prime=3 if prime==2 else prime+2
    if value>1:out[value]=out.get(value,0)+1
    assert prod(prime**power for prime,power in out.items())==original
    assert all(prime>=2 and all(prime%t for t in range(2,isqrt(prime)+1))
               for prime in out)
    return out


def setting(X,b):
    u=X-6;q=b+1
    assert X%10==0 or X%12==0
    assert u<q
    if gcd(b//gcd(b,X),u//gcd(u,q))!=1:
        return {'X':X,'b':b,'kind':'incompatible_integrality','remaining':[]}
    values=scalars(X,5,b)
    pairs=[numden(value) for value in values]
    (gn,J),(_,cd),(_,od),(cin,cid),_,(_,ud),(_,dd),(_,qd),(wn,_),_=pairs
    fs=[gn,cd,od,cin,cid,ud,dd,qd,wn]
    constants=[bezout_const(J,poly) for poly in fs]
    factorizations=[trial_factors(C) for C in constants]
    primes=set().union(*(set(row) for row in factorizations))
    caps={}
    for ell in sorted(primes):
        g,c,o,ci,di,ud,dd,qd,w=[row.get(ell,0) for row in factorizations]
        R=max(c,o);K=max(ud,dd,qd)
        cap=max(g,c,o,ci,di,ud,dd,qd,w,
                g+R,g+2*c+ci,g+(w+max(R,2*c+K))//2)
        if cap:caps[ell]=cap
    # K_(2,5) can carry a residue only at ell=3,x=0.  Its spoke
    # denominator is 6p+17, so that exceptional prime is never a pole.
    if X==10:
        assert b==5 and J==S.Poly(6*p+17,p,domain=S.ZZ)
        assert all(polyval(J,k,3)==2 for k in range(3))
    divisors=[1]
    for ell,cap in caps.items():
        divisors=[d*ell**exponent for d in divisors for exponent in range(cap+1)]
    assert len(divisors)==prod(cap+1 for cap in caps.values())
    coefficients=list(map(int,J.all_coeffs()))
    integral=[];feasible_p=[]
    for divisor in divisors:
        if len(coefficients)==2:
            A,B=coefficients
            assert A>0
            if (divisor-B)%A:continue
            k=(divisor-B)//A
        else:
            A,B,C=coefficients
            assert A>0 and B>0
            discriminant=B*B-4*A*(C-divisor)
            if discriminant<0:continue
            root=isqrt(discriminant)
            if root*root!=discriminant or (root-B)%(2*A):continue
            k=(root-B)//(2*A)
        if k<2:continue
        assert polyval(J,k)==divisor
        integral.append(k)
        if feasible(X,5,b,k):feasible_p.append(k)
    gates=[];remaining=[]
    for k in sorted(feasible_p):
        V=evals(X,5,b,k)
        Go,c,co,ci,G,U,D,Q,W,_=V
        Lam=G+(u+1)*ci+(k-1)*c
        x=Lam/ci;v0=q*k//u
        for ell in sorted(caps):
            z=val(Go,ell);gamma=val(c,ell);alpha=val(ci,ell)
            lam=val(Lam,ell)
            r0=min(val(b*c+v0*co,ell),val(co,ell))
            m0=min(val(U,ell),val(D,ell),val(Q,ell))
            if X==10 and ell==3:
                assert z>=0
                continue
            # If x is nonintegral the scalar diagonal dominates.  Otherwise
            # the semiregular global theorem has zero spectral loss.
            C=min(alpha,lam)
            lower=-2*z+min(r0,2*gamma+m0)
            if z<r0 and 2*gamma-z>C and lower>val(W,ell):
                gates.append({'p':k,'prime':ell,'z':z,'r0':r0,
                    'gamma':gamma,'alpha':alpha,'lambda':lam,'m0':m0,
                    'C':C,'lower':lower,'Wval':val(W,ell),
                    'x_integral':val(x,ell)>=0,
                    'scalars':{name:str(value) for name,value in zip(
                        ('Go','c','co','ci','G','U','D','Q','W'),V[:9])},
                    'x':str(x)})
                break
        else:
            remaining.append(k)
    return {'X':X,'b':b,'u':u,'J_coefficients':coefficients,
        'constants':constants,'constant_factorizations':factorizations,
        'caps':caps,'divisor_count':len(divisors),
        'integral_p':sorted(integral),'feasible_p':sorted(feasible_p),
        'gates':gates,'remaining':remaining}


def run():
    fibers=[(-1,b) for b in (10,12,14,16,18)] \
           +[(0,b) for b in range(3,24,2)]+[(1,2),(1,6)]
    assert len(fibers)==18
    selected=sorted((b+5+m,b) for m,b in fibers
                    if (b+5+m)%10==0 or (b+5+m)%12==0)
    assert selected==[(10,5),(12,6),(12,7),(20,15),(20,16),(24,19)]
    rows=[setting(X,b) for X,b in selected]
    for row in rows:
        print(json.dumps({key:row[key] for key in ('X','b','feasible_p','remaining')
                           if key in row}),flush=True)
    assert all(row['remaining']==[] for row in rows)
    return {'all_pass':True,'source_sha256':sha256(Path(__file__).read_bytes()).hexdigest(),
            'scope':'remaining18 lower-full-degree quintic fibers, restricted to line graphs',
            'cases':rows,'remaining':[]}


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--output',default='cone-quintic-linegraph63-output.json')
    args=parser.parse_args()
    result=run()
    Path(args.output).write_text(json.dumps(result,indent=2,sort_keys=True)+'\n')
    print('PASS: all five arithmetic fibers and the incompatible sixth fiber excluded')
