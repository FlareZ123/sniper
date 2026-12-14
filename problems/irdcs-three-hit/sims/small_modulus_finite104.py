#!/usr/bin/env python3
"""Exact finite small-modulus necessity certificates, orders 145..333.

A hypothetical counterexample here is a partition of [1,n] by full residue
classes of size 4..9, with distinct d>n/9. Every row below is literal.
Orders <=144 are intentionally outside this checker.

Default replay is standard-library only. Optional --discover-duals imports
SciPy solely to propose eight signed integer weight vectors. Every proposal
is checked by exact integer arithmetic before it is written.

Six hard orders are explicitly left for the separate exhaustive DFS:
152,161,170,179,188,197. This program never treats an LP outcome or a JSON
claim as their proof of integer nonexistence.
"""
from __future__ import annotations
from pathlib import Path
from math import comb, gcd
from functools import reduce
import argparse, json

ORDERS=tuple(range(145,334))
HARD=(152,161,170,179,188,197)
EASY=(151,160,169,206,215,224,233,242)
EXTRA18=(178,187,251,260,269,278,287)
LEGENDRE14=(1000,-13711,29172,-27711,14677,-5497,1198,-353)
LEGENDRE18=(97593,-1305396,2778534,-2623940,1391215,-515158,
            111392,-32767,-4447,-5258)

def power_coefficients(coefficients):
    degree=2*(len(coefficients)-1)
    result=[0]*(degree+1)
    for j,c in enumerate(coefficients):
        m=2*j
        for h in range(m+1):
            result[h]+=c*(-1)**(m-h)*comb(m,h)*comb(m+h,h)
    return result

P14=power_coefficients(LEGENDRE14)
P18=power_coefficients(LEGENDRE18)

def polynomial_weights(n,power):
    """Integer midpoint weights P((2i+1)/(2n))*(2n)^degree."""
    b=2*n
    result=[]
    for i in range((n+1)//2):
        a=2*i+1
        value=power[-1];bp=b
        for coefficient in power[-2::-1]:
            value=value*a+coefficient*bp
            bp*=b
        result.append(value)
    return result

def literal_rows(n):
    """All full 4..9-hit rows under the additional hypothesis d>n/9."""
    result=[]
    for d in range(max(2,n//9+1),(n-1)//3+1):
        rows=[]
        for a in range(d):
            row=tuple(range(a,n,d))
            if 4<=len(row)<=9:
                rows.append(row)
        if rows:
            result.append((d,rows))
    return result

def exact_gap(n,halfweights,groups=None):
    assert len(halfweights)==(n+1)//2
    assert all(type(value) is int for value in halfweights)
    weights=[halfweights[min(i,n-1-i)] for i in range(n)]
    if groups is None:
        groups=literal_rows(n)
    point_sum=sum(weights)
    cap_sum=0
    for d,rows in groups:
        assert d>1 and 9*d>n
        best=0
        for row in rows:
            # All rows are generated literally, without a truncated prefix.
            assert row==tuple(range(row[0],n,d))
            assert 0<=row[0]<d and 4<=len(row)<=9
            best=max(best,sum(weights[i] for i in row))
        cap_sum+=best
    return point_sum-cap_sum,point_sum,cap_sum

def polynomial_coverage():
    passed14=[];passed18=[];residual=[]
    for n in ORDERS:
        groups=literal_rows(n)
        if exact_gap(n,polynomial_weights(n,P14),groups)[0]>0:
            passed14.append(n)
        elif exact_gap(n,polynomial_weights(n,P18),groups)[0]>0:
            passed18.append(n)
        else:
            residual.append(n)
    assert len(passed14)==168
    assert tuple(passed18)==EXTRA18
    assert set(residual)==set(EASY)|set(HARD)
    return passed14,passed18,residual

def discover_duals(output,limit=90):
    # Discovery only; exact_gap is the proof checker.
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix

    duals={};details={}
    for n in EASY:
        groups=literal_rows(n)
        half=(n+1)//2
        ri=[];ci=[];values=[]
        row_count=0
        for di,(d,rows) in enumerate(groups):
            for row in rows:
                for point in row:
                    ri.append(row_count)
                    ci.append(min(point,n-1-point))
                    values.append(1)
                ri.append(row_count)
                ci.append(half+di)
                values.append(-1)
                row_count+=1
        matrix=coo_matrix((values,(ri,ci)),
                          shape=(row_count,half+len(groups))).tocsr()
        cost=np.ones(half+len(groups))
        cost[:half]=-2
        if n%2:
            cost[half-1]=-1
        answer=linprog(cost,A_ub=matrix,b_ub=np.zeros(row_count),
                       bounds=[(-1,1)]*half+[(0,None)]*len(groups),
                       method='highs',
                       options={'time_limit':limit,
                                'primal_feasibility_tolerance':1e-9,
                                'dual_feasibility_tolerance':1e-9})
        if answer.x is None:
            raise RuntimeError(f'n={n}: no LP proposal: {answer.message}')
        certified=None
        for scale in (10,100,1000,10000,100000,1000000,10000000,100000000):
            proposal=[int(round(float(x)*scale)) for x in answer.x[:half]]
            common=reduce(gcd,(abs(x) for x in proposal),0)
            if common>1:
                proposal=[x//common for x in proposal]
            gap,point_sum,cap_sum=exact_gap(n,proposal,groups)
            if gap>0:
                certified=proposal
                details[str(n)]={'gap':gap,'point_sum':point_sum,
                                 'modulus_cap_sum':cap_sum,
                                 'discovery_scale':scale}
                break
        if certified is None:
            raise RuntimeError(f'n={n}: no exact positive integer gap from LP proposal')
        duals[str(n)]=certified
        print(f'exact integer dual n={n}: gap={details[str(n)]["gap"]}',flush=True)
    data={'schema':'irdcs-small-modulus-finite-duals-v1',
          'range':[145,333],'weight_format':'symmetric-half-integer',
          'row_scope':'full 4..9-hit rows with d>n/9',
          'weights':duals,'diagnostic_gaps':details}
    output.write_text(json.dumps(data,indent=2)+'\n')
    print(f'Wrote {len(duals)} exact integer certificates to {output}',flush=True)

def replay(duals=None):
    first,second,residual=polynomial_coverage()
    report={'range':[145,333],'polynomial14_count':len(first),
            'additional_polynomial18':second,
            'polynomial_residual':residual,
            'external_exhaustive_obligations':list(HARD)}
    if duals is None:
        print(json.dumps(report,indent=2))
        return report
    data=json.loads(duals.read_text())
    assert data.get('schema')=='irdcs-small-modulus-finite-duals-v1'
    vectors=data['weights']
    assert set(vectors)=={str(n) for n in EASY}
    certificates={}
    for n in EASY:
        gap,point_sum,cap_sum=exact_gap(n,vectors[str(n)])
        assert gap>0,(n,gap)
        certificates[str(n)]={'gap':gap,'point_sum':point_sum,
                               'modulus_cap_sum':cap_sum}
    covered=set(first)|set(second)|set(EASY)
    assert not covered.intersection(HARD)
    assert covered|set(HARD)==set(ORDERS)
    assert len(covered)==183
    report['integer_dual_certificates']=certificates
    report['exact_excluded_count']=len(covered)
    print(json.dumps(report,indent=2))
    print('PASS: 183 exact finite exclusions in 145..333; '
          'the six named orders require their separate exhaustive certificates.',
          flush=True)
    return report

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--duals',type=Path)
    parser.add_argument('--discover-duals',type=Path)
    parser.add_argument('--time-limit',type=float,default=90)
    args=parser.parse_args()
    if args.discover_duals:
        discover_duals(args.discover_duals,args.time_limit)
        replay(args.discover_duals)
    else:
        replay(args.duals)
