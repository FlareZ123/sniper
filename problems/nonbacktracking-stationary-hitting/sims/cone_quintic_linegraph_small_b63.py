#!/usr/bin/env python3
"""Exact f=5 line-graph exclusions at cross degrees two and three."""
from cone_small_complement73 import (
    S,F,p,scalars,feasible,numden,bezout_const,val,polyval,
)
from cone_quintic_linegraph63 import trial_factors
from math import gcd,isqrt,prod
from pathlib import Path
from hashlib import sha256
import argparse,json,time


def divisor_values(items,index=0,value=1):
    if index==len(items):
        yield value
        return
    ell,cap=items[index]
    for exponent in range(cap+1):
        yield from divisor_values(items,index+1,value*ell**exponent)


def run_case(X,b):
    start=time.time();u=X-6;q=b+1
    if u==q:return {'X':X,'b':b,'kind':'equal_full_degrees','remaining':[]}
    if gcd(b//gcd(b,X),u//gcd(u,q))!=1:
        return {'X':X,'b':b,'kind':'incompatible_integrality','remaining':[]}
    pairs=[numden(value) for value in scalars(X,5,b)]
    (gn,J),(_,cd),(_,od),(cin,cid),_,(_,ud),(_,dd),(_,qd),(wn,_),_=pairs
    fs=[gn,cd,od,cin,cid,ud,dd,qd,wn]
    constants=[bezout_const(J,poly) for poly in fs]
    facts=[trial_factors(C) for C in constants]
    primes=set().union(*(set(row) for row in facts))
    if X==10:primes.add(3)
    caps={}
    for ell in sorted(primes):
        g,c,o,ci,di,ud,dd,qd,w=[row.get(ell,0) for row in facts]
        R=max(c,o);K=max(ud,dd,qd)
        # At the sole K_(2,5) exceptional prime, x=0 has the exact
        # known-sum denominator 3(x-1), of valuation one. Other residues
        # and the nonintegral-x branch have zero loss.
        B=int(X==10 and ell==3)
        cap=max(g,c,o,ci,di,ud,dd,qd,w,g+R,g+2*c+ci+B,
                g+(w+max(R,2*c+K+B))//2)
        if cap:caps[ell]=cap
    aa,bb,cc=map(int,J.all_coeffs())
    assert aa>0 and bb>0
    integral=[];pp=[]
    for divisor in divisor_values(list(caps.items())):
        discriminant=bb*bb-4*aa*(cc-divisor)
        if discriminant<0:continue
        root=isqrt(discriminant)
        if root*root!=discriminant or (root-bb)%(2*aa):continue
        k=(root-bb)//(2*aa)
        if k<2:continue
        assert polyval(J,k)==divisor
        integral.append(k)
        if feasible(X,5,b,k):pp.append(k)
    gates=[];remaining=[]
    for k in sorted(pp):
        V=tuple(F(polyval(n,k),polyval(d,k)) for n,d in pairs)
        Go,c,co,ci,G,U,D,Q,W,_=V
        Lam=G+(u+1)*ci+(k-1)*c;x=Lam/ci;v0=q*k//u
        gate=None
        for ell in sorted(caps):
            z=val(Go,ell);gamma=val(c,ell);alpha=val(ci,ell);lam=val(Lam,ell)
            r0=min(val(b*c+v0*co,ell),val(co,ell))
            mu=min(val(U,ell),val(D,ell),val(Q,ell))
            B=int(X==10 and ell==3 and val(x,ell)>0)
            C=min(alpha,lam)+B
            lower=-2*z+min(r0,2*gamma+mu-B)
            if z<r0 and 2*gamma-z>C and lower>val(W,ell):
                gate={'kind':'semiregular_pole','prime':ell,'z':z,'r0':r0,
                    'gamma':gamma,'alpha':alpha,'lambda':lam,'mu':mu,
                    'B':B,'C':C,'lower':lower,'Wval':val(W,ell),
                    'x':str(x)}
                break
        if gate:gates.append({'p':k,**gate})
        else:remaining.append(k)
    result={'X':X,'b':b,'J_coefficients':[aa,bb,cc],'constants':constants,
        'factorizations':facts,'caps':caps,'divisor_count':prod(e+1 for e in caps.values()),
        'integral_p':sorted(integral),'feasible_p':sorted(pp),
        'gates':gates,'remaining':remaining}
    print(json.dumps({key:result[key] for key in
        ('X','b','divisor_count','feasible_p','remaining')})+
        ' seconds '+str(round(time.time()-start,3)),flush=True)
    return result


def run(output):
    rows=[]
    for b in (2,3):
        for X in range(7,(49*b-1)//4+1):
            if X%10 and X%12:continue
            rows.append(run_case(X,b))
            Path(output).write_text(json.dumps({'cases':rows},indent=2,sort_keys=True)+'\n')
    return rows


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--output',default='cone-quintic-linegraph-small-b63-output.json')
    args=parser.parse_args()
    rows=run(args.output)
    assert all(row['remaining']==[] for row in rows)
    assert len(rows)==10
    assert sum(len(row.get('feasible_p',[])) for row in rows)==30
    assert sum(row.get('divisor_count',0) for row in rows)==2471112
    Path(args.output).write_text(json.dumps({'all_pass':True,
        'source_sha256':sha256(Path(__file__).read_bytes()).hexdigest(),
        'cases':rows,'remaining':[]},indent=2,sort_keys=True)+'\n')
    print('PASS: every quintic line-graph setting at cross degrees two and three excluded')
