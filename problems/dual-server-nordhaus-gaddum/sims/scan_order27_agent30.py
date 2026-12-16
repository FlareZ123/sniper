#!/usr/bin/env python3
"""Exact order-27 invocation of the pinned canonical arithmetic tests.

This is a diagnostic/reduction certificate, not a graph enumerator.
It preserves every canonical sufficient test, but records all surviving
ordinary-domination and residual degree/codegree rows instead of stopping
at the first unsupported row.
"""
import json
import time
import residual_witness_agent23 as E
import intersection_spectrum_agent23 as U
import stratified_frontier_agent1 as B
from colored_domination_frontier import (
    global_pair_lower, dense_anchor, greedy_anchor)

def residual_rows(n,b,A,s,t):
    M=n-t;g=b-t;q=max(1,g-2)
    if g<3:
        return {"scope":"no-residual-test", "g":g}
    ss=max(s,t-2);d0=E.improved_degree(n,b,A,ss,t)
    if d0==n:
        return {"rows":[],"d0":d0,"s":ss}
    c=max(0,d0-t+1);rows=[];details=[]
    for l in range(q,M-1):
        if B.ginterleave(M,g,g,l,A-t) is not None or B.paircase(M,t,0,l,A):
            details.append([l,"all-higher-common-closed"]);break
        if g>=4 and (B.disjoint(M,t,l,A) or q>=3 and B.pair_repair2(M,t,0,q,l,A)):
            details.append([l,"disjoint-or-pair"]);continue
        dd=max(l+1,d0-(t-1))
        if U.interleave(M,g,(dd,l),A-t,g) is not None or g>=4 and U.monochrome(M,g,g,l,(dd,l),A-t):
            details.append([l,"interleave-or-mono"]);continue
        for d in range(dd,M):
            if B.dense(M,t,0,d,A) or B.low(M,t,0,d,l,A) or B.hybrid(M,t,d,l,A):continue
            if 2<=t<=4 and (dense_anchor(M,t,g,c,ss,d,A) or greedy_anchor(M,t,g,c,ss,d,l,A)):continue
            if E.spectrum(M,g,g,A-t,(d,l)) or t>=2 and (E.ext_spectrum(M,b,t,A,(d,l),(d0,ss)) or E.small_union(M,b,t,A,(d,l),(d0,ss))):continue
            rows.append([d,l])
        E.clear()
    return {"M":M,"g":g,"d0":d0,"s":ss,"rows":rows,"stops":details}

def scan(n,b,A):
    start=time.monotonic()
    if B.sequential(n,b,0)<=A or B.interleave(n,b,0,A) is not None:
        return {"n":n,"b":b,"A":A,"closed":"plain"}
    s=global_pair_lower(n,b,A)
    if s==n:return {"n":n,"b":b,"A":A,"closed":"pair"}
    if U.interleave(n,b,(s+1 if s else 0,s),A,0) is not None:
        return {"n":n,"b":b,"A":A,"closed":"global-interleave"}
    branches=[]
    for t in range(1,b+1):
        rec={"t":t}
        if B.gb3(n,0,t,b,A) or B.gb3(n-t,t,b-t,b-t,A):rec["closed"]="ordinary-domination"
        elif U.interleave(n,b,(max(s+1 if s else 0,t-1),max(s,t-2)),A,t) is not None:rec["closed"]="global-interleave"
        elif E.global_spec(n,b,A,s,t):rec["closed"]="global-spectrum"
        else:
            rec.update(residual_rows(n,b,A,s,t))
            if rec.get("rows")==[]:rec["closed"]="residual-spectrum"
        branches.append(rec)
        print(json.dumps({"n":n,"b":b,"A":A,"s":s,"branch":rec}),flush=True)
        E.clear()
    return {"n":n,"b":b,"A":A,"global_pair_lower":s,"branches":branches,"seconds":time.monotonic()-start}

if __name__=="__main__":
    import sys
    cases=[(27,8,9),(27,7,11),(27,9,8)] if len(sys.argv)==1 else [tuple(map(int,sys.argv[1:4]))]
    ans=[]
    for args in cases:
        z=scan(*args);ans.append(z);print("SUMMARY",json.dumps(z),flush=True)
    print("FINAL",json.dumps(ans),flush=True)
