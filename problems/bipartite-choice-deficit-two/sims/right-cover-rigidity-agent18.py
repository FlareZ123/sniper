#!/usr/bin/env python3
"""Exact saturation and rigidity diagnostic for the three extremal left types."""
from collections import Counter,defaultdict
from fractions import Fraction as F
from itertools import combinations
from pathlib import Path
import runpy

M=runpy.run_path(str(Path(__file__).with_name('eventual-threshold-agent18.py')))
instance,minimal,weight=M['instance'],M['minimal_transversals'],M['dual_weight']

def check(s,pattern):
    B,A,D,ea,ed=instance(s,pattern)
    trans=minimal(B+[A,D]); weights={t:weight(t,s,pattern,ea,ed) for t in trans}
    covers=defaultdict(list)
    for t in trans:
        for R in combinations(t,s):covers[R].append(t)
    loads={R:sum((weights[t] for t in ts),F()) for R,ts in covers.items()}
    assert max(loads.values())==1
    tight={R for R,v in loads.items() if v==1}
    forced={t for t in trans if len(t)==s}
    assert forced<=tight
    buckets=Counter(); special=set(); forced_H=set(); nonj_H=set(); J=set()
    def missing(R):return set(range(s))-{c//s for c in R if c<s*s}
    def others_D(R):return sum(i*s+1 in R for i in range(1,s))
    for R in tight-forced:
        if ea not in R and ed not in R:
            count=Counter(c//s for c in R)
            double=[i for i,n in count.items() if n==2]
            assert len(double)==1 and set(R)&A=={double[0]*s} and set(R)&D=={double[0]*s+1}
            assert len(missing(R))==1
            if pattern!='canonical':assert missing(R)=={0}
            buckets['I']+=1
        elif pattern=='outside-A':
            assert ea in R and ed not in R and len(missing(R))==1
            if missing(R)=={0}:
                assert others_D(R)>=1
                buckets['H_omit_j']+=1; special.add(R)
            elif 1 not in R:
                assert others_D(R)>=1
                buckets['H_other']+=1;nonj_H.add(R)
            else:
                assert others_D(R)==0
                buckets['J']+=1;J.add(R)
        elif pattern=='outside-both-same':
            if ea in R and ed in R:
                assert len(missing(R))==2 and 0 in missing(R)
                assert not(set(R)&((A|D)-{ea,ed}))
                buckets['AD']+=1
            else:
                assert missing(R)=={0}
                buckets['E']+=1
        else:raise AssertionError(R)
    if pattern=='outside-A':
        for t,w in weights.items():
            if w==0 and others_D(t)>=2:
                rr=[r for r in combinations(t,s) if r in tight]
                assert len(rr)==1 and rr[0] in special
                forced_H.add(rr[0])
        positives={t for R in forced_H for t in covers[R] if weights[t]>0}
        assert all(any(t in positives for t in covers[R]) for R in nonj_H)
        remaining=tight-nonj_H
        for t,w in weights.items():
            if ea in t and 1 not in t and w>0:
                rr=[r for r in combinations(t,s) if r in remaining]
                assert len(rr)==1 and rr[0] in special
        assert all(any(R in special for R in combinations(t,s)) for t,w in weights.items() if w==0)
    print('PASS',s,pattern,'forced',len(forced),'tight',dict(buckets),'forced H initial',len(forced_H),flush=True)

if __name__=='__main__':
    for s in (4,5,6):
        for pattern in ('canonical','outside-A','outside-both-same'):
            check(s,pattern)
