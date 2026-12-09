#!/usr/bin/env python3
"""Certify all totals and all heights for fixed outer split pairs.

Uses the earlier exact polynomial numerator from ordinary_first_agent42.
Every sign interval is certified by Descartes or finite exact evaluation.
No sampling of an unbounded total range.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from math import comb
import argparse
import json
from ordinary_first_agent42 import (
    H, numerator, shift, mul_linear, add_scaled, trim, eval_poly,
    sign, variation, tail_one_sign, common_den,
)


def C(n,k):
    return comb(n,k) if 0<=k<=n else 0


@lru_cache(None)
def central(t):
    return C(2*t,t)


@lru_cache(None)
def tail_bound(c,h):
    """Uniform E_h(c,b)/(central(c)central(b)) upper bound for b>=c."""
    lo=Q(sum(C(2*c-h,k) for k in range(c,2*c-h+1)),2**max(2*c-h,0))
    hi=Q(sum(C(2*c+h,k) for k in range(c+1)),2**(2*c+h))
    return (lo+Q(2*c,2*c-1)*hi)*Q(4**c,central(c))


def cutoff(a,c):
    """All h>=cutoff have strictly positive difference, for every s>=2c."""
    gap=Q(central(a)*central(2*c-a),central(c)**2)-1
    assert gap>0
    lo,hi=1,2
    while tail_bound(c,hi)>=gap:
        lo,hi=hi,2*hi
    while hi-lo>1:
        m=(lo+hi)//2
        if tail_bound(c,m)>=gap:
            lo=m
        else:
            hi=m
    return hi


def append_event(events,s,sg):
    """Append a new interval start if and only if its sign changes."""
    if events and events[-1][0]==s:
        events.pop()
    if not events or events[-1][1]!=sg:
        events.append((s,sg))


def mobius_interval(p,lo,hi):
    """Coeffs of (1+x)^d P((lo+hi*x)/(1+x)), d=deg P."""
    out=[p[-1]]
    for k in range(len(p)-2,-1,-1):
        out=mul_linear(out,hi,lo)
        n=len(p)-1-k
        out=add_scaled(out,[comb(n,j) for j in range(n+1)],p[k])
    return trim(out)


def finite_events(p,lo,hi,events,stats):
    """Append exact signs at all integers lo..hi, compressing equal signs.

    If the transformed polynomial has no sign variations, there is no
    interior real zero; endpoint signs remain literal evaluations. Otherwise
    divide the finite interval. The recursion terminates even for even roots.
    """
    if hi<lo:
        return
    if hi-lo<=6:
        for x in range(lo,hi+1):
            append_event(events,x,sign(eval_poly(p,x)))
            stats['literal_polynomial_points']+=1
        return
    q=mobius_interval(p,lo,hi)
    stats['mobius_tests']+=1
    if variation(q)==0:
        append_event(events,lo,sign(eval_poly(p,lo)))
        append_event(events,lo+1,sign(q[-1]))
        append_event(events,hi,sign(eval_poly(p,hi)))
        return
    mid=(lo+hi)//2
    finite_events(p,lo,mid,events,stats)
    finite_events(p,mid+1,hi,events,stats)


def polynomial_events(p,stats):
    """Exact compressed sign sequence P(x), integer x>=0; P nonzero."""
    assert p!=[0]
    ev=[]
    start=0
    q=p
    while q[0]==0:
        append_event(ev,start,0)
        start+=1
        q=shift(p,start)
        stats['initial_integer_roots']+=1
    v=variation(q)
    stats['descartes_'+str(min(v,2))]+=1
    sg=sign(q[0]);tail=sign(q[-1])
    if v==0:
        append_event(ev,start,sg)
        return ev
    if v==1:
        assert sg==-tail
        # Exactly one positive real root, by Descartes and the endpoint
        # sign change. Isolate it between adjacent integers or at an integer.
        lo=start;hi=lo+1
        while sign(eval_poly(p,hi))==sg:
            lo,hi=hi,start+2*(hi-start)
        while hi-lo>1:
            m=(lo+hi)//2
            if sign(eval_poly(p,m))==sg:
                lo=m
            else:
                hi=m
        append_event(ev,start,sg)
        endsg=sign(eval_poly(p,hi))
        assert endsg in (0,tail)
        append_event(ev,hi,endsg)
        if endsg==0:
            append_event(ev,hi+1,tail)
        return ev
    end,_=tail_one_sign(p,start)
    finite_events(p,start,end-1,ev,stats)
    append_event(ev,end,tail)
    return ev


def shifted_difference(a,c,h,S,shifted_c):
    """Polynomial of H_h(a,s-a)-H_h(c,s-c), sign at s=S+x.

    The earlier numerator_difference represents the opposite difference;
    use its exact common denominator and negate. Here shift first to save
    expanding the high-degree product in the unshifted basis.
    """
    p=shift(numerator(a,h),S)
    for j in range(a+h//2,c+h//2):
        p=mul_linear(p,2,2*S-2*j-1)
    return trim(add_scaled(list(shifted_c),p,-2**(c-a)))


def one_height(a,c,h,stats,shifted_c,den_c):
    start=max(2*c,c+h-1)
    ev=[]
    for s in range(2*c,start):
        append_event(ev,s,sign(H(a,s-a,h)-H(c,s-c,h)))
        stats['literal_binomial_points']+=1
    p=shifted_difference(a,c,h,start,shifted_c)
    # Nonidentity follows from the earlier distinct half-integer pole.
    assert p!=[0],(a,c,h)
    # Audit a literal exact value independently of the polynomial construction.
    assert p[0]*central(start)==den_c*(H(a,start-a,h)-H(c,start-c,h)),(a,c,h,start)
    stats['boundary_audits']+=1
    for x,sg in polynomial_events(p,stats):
        append_event(ev,start+x,sg)
    return ev


def certify_c(c,save_intervals=False):
    stats=Counter();out={'c':c,'stats':stats,'collisions':[],
        'height_reversals':[], 'total_reversals':[], 'max_stable_total':2*c,
        'max_cutoff':0,'max_crossing':0,'pairs':c-1}
    if save_intervals: out['partitions']={}
    cuts={a:cutoff(a,c) for a in range(1,c)}
    assert min(cuts.values())>=3  # H_2 is strictly ordered.
    out['max_cutoff']=max(cuts.values())
    by_pair={a:{} for a in cuts}
    for h in range(2,out['max_cutoff']):
        S=max(2*c,c+h-1)
        shifted_c=shift(numerator(c,h),S)
        den_c=2**(c+h//2+1)
        for (m,k),ex in common_den(c,h).items():den_c*=(m*S+k)**ex
        for a,K in cuts.items():
            if h>=K:continue
            ev=one_height(a,c,h,stats,shifted_c,den_c)
            by_pair[a][h]=ev
            stats['height_polynomials']+=1
            out['max_stable_total']=max(out['max_stable_total'],ev[-1][0])
            if any(x[1]<y[1] for x,y in zip(ev,ev[1:])):
                out['total_reversals'].append([a,h,ev])
            for i,(s,sg) in enumerate(ev):
                if sg==0:
                    assert i+1<len(ev),(a,c,h,ev)
                    out['collisions'].append([a,h,s,ev[i+1][0]-1])
    for a,K in cuts.items():
        events=defaultdict(list)
        for h,ev in by_pair[a].items():
            for s,sg in ev:events[s].append((h,sg))
        signs={K:1}
        crossing_intervals=[]
        ends=sorted(events)
        for j,s in enumerate(ends):
            signs.update(events[s])
            seq=[signs[h] for h in range(2,K+1)]
            stats['total_intervals']+=1
            if seq[0]!=-1 or seq.count(0)>1 or any(x>y for x,y in zip(seq,seq[1:])):
                out['height_reversals'].append([a,s,ends[j+1]-1 if j+1<len(ends) else None,seq])
            first=next(h for h in range(2,K+1) if signs[h]>=0)
            out['max_crossing']=max(out['max_crossing'],first)
            v=(first,signs[first])
            if not crossing_intervals or crossing_intervals[-1][1:]!=v:
                crossing_intervals.append((s,*v))
        if save_intervals:out['partitions'][a]=crossing_intervals
    return out


def selftest():
    # Products with repeated roots, roots at 0, roots on both sides of 0,
    # and nonintegral roots; exercise generic Descartes subdivision as well.
    tests=[[(1,-2),(1,-2),(1,-8),(1,-17)],
           [(1,0),(1,-1),(1,-1),(2,-9),(2,-31)],
           [(1,7),(1,-2),(1,-20),(1,-30),(1,-30)],
           [(3,-2),(2,-17),(1,-32),(1,-100),(1,-100)]]
    for factors in tests:
        p=[1]
        for m,k in factors:p=mul_linear(p,m,k)
        ev=polynomial_events(p,Counter())
        idx=0
        for x in range(201):
            while idx+1<len(ev) and ev[idx+1][0]<=x:idx+=1
            assert ev[idx][1]==sign(eval_poly(p,x)),(factors,x,ev)
    print('PASS: generic integer sign-partition selftest',flush=True)


def main():
    selftest()
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--min',type=int,default=2)
    ap.add_argument('--max',type=int,default=20)
    ap.add_argument('--intervals',action='store_true')
    ap.add_argument('--output')
    args=ap.parse_args()
    results=[]
    for c in range(args.min,args.max+1):
        o=certify_c(c,args.intervals)
        results.append(o)
        print(json.dumps({k:v for k,v in o.items() if k!='partitions'}),flush=True)
    if args.output:
        with open(args.output,'w') as f:json.dump(results,f,separators=(',',':'))
    print('TOTAL',json.dumps({'pairs':sum(o['pairs'] for o in results),
        'stats':sum((Counter(o['stats']) for o in results),Counter()),
        'collisions':sum(len(o['collisions']) for o in results),
        'height_reversals':sum(len(o['height_reversals']) for o in results),
        'total_reversals':sum(len(o['total_reversals']) for o in results),
        'max_stable_total':max(o['max_stable_total'] for o in results),
        'max_cutoff':max(o['max_cutoff'] for o in results),
        'max_crossing':max(o['max_crossing'] for o in results)},sort_keys=True),flush=True)


if __name__=='__main__':main()
