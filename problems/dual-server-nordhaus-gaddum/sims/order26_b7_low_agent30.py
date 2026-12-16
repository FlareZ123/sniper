#!/usr/bin/env python3
"""Order26 b7 t3 low-codegree exact profile exploration."""
from fractions import Fraction
from collections import Counter
import json
import anchor_graph_order32_agent18 as P
import order31_intersecting_traces_agent23 as L
import residual_witness_agent23 as E

P.M=L.M=23
P.b=L.b=7
P.g=L.g=4
P.t=L.t=3
P.A=L.A=10
P.LG=L.LG=(2,1)


def valid_graphs(a):
    xs=[sum(a[j] for j in P.X[i]) for i in range(3)]
    for D in P.ADJ:
        if any(xs[i]+D[i].bit_count()<2 for i in range(3)):continue
        if any(a[P.Y[i]]+int((D[i]&(7^(1<<i)))==(7^(1<<i)))<1 for i in range(3)):continue
        good=True
        for p,q in P.PAIRS:
            w=sum(c for c,k in zip(a,P.MASKS) if (k&p)==p or (k&q)==q)
            z=sum(1 for i in range(3) if not((p|q)>>i&1)
                  and ((D[i]&p)==p or (D[i]&q)==q))
            if w+z+(p|q).bit_count()<7:good=False;break
        if good:yield D


def check(d,u):
    counts=Counter();bad=[];worst=Fraction(0)
    for labels in E.profiles(3,4,u,0):
        a=tuple(labels.count(m) for m in P.MASKS)
        for D in valid_graphs(a):
            counts['valid']+=1
            traces=L.lextraces(a,d,D)
            if not traces:counts['empty']+=1;continue
            z=L.solve(a,D,d,2,True)
            if z is None:bad.append([a,D]);continue
            assert z<1
            counts['score']+=1;worst=max(worst,z)
    ans={'d':d,'l':2,'u':u,'counts':dict(counts),'worst':str(worst),'bad':bad}
    print(json.dumps(ans),flush=True)
    L.lextraces.cache_clear();L.allsplit.cache_clear();P.prob.cache_clear();E.clear()
    return ans


if __name__=='__main__':
    import sys
    cases=[(4,u) for u in range(4,9)] if len(sys.argv)==1 else [(int(sys.argv[1]),int(u)) for u in sys.argv[2:]]
    for d,u in cases:check(d,u)
