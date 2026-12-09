#!/usr/bin/env python3
"""Order-23 fixed-exterior clique profile, exact journal and row generation.

The original Agent37 local-hull generator is parameterized by n. Convert
its dense integer rows and finite integer cap rules to the common exact
certificate journal, leaving their mathematics unchanged.
"""
import importlib.util
from pathlib import Path
import sys
import cert_branch as CB
from active_solver_agent17 import Active
B=CB.B
P=Path(__file__).with_name('golden-ratio-order22-local-hull-agent37.py')
spec=importlib.util.spec_from_file_location('aggregate',P)
A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)

def build(r,q,n):
    assert n==23 and 5<=q<=min(r,n-r)
    sk,rows,rhs=A.make(n,r,q);S=B.Sys()
    for k in sk:S.var(('a',*k))
    for row,b in zip(rows,rhs):
        S.add({i:int(c) for i,c in enumerate(row) if c},int(b))
    m=n-r;z=A.turan(n,r)
    for u,u0,v,v0,cap in A.rules_for(n,r,q,sk):
        if u0:
            j=next(j for j in range(2,r) if A.C(r,j)==u0 and tuple(A.C(k,j-s) for s,k in sk)==u)
            lo,hi=u0,z[j]
        else:
            s=next(s for (s,k),a in zip(sk,u) if a)
            lo,hi=0,A.turan(m,q)[s]
        x={i:int(c) for i,c in enumerate(u) if c}
        y={i:int(c) for i,c in enumerate(v) if c}
        if u0:x[-1]=int(u0)
        if v0:y[-1]=int(v0)
        S.rule(x,y,cap,lo,hi)
    print('BUILD ORDER23',r,q,'vars',len(S.indices),'rows',len(S.rows),'rules',len(S.rules),flush=True)
    # cert_branch.root_system expects the builder's first return item to be Sys.
    return (S,)

if __name__=='__main__':
    CB.T=sys.modules[__name__]
    CB.linprog=Active()
    r,q,sec=map(int,sys.argv[1:4])
    sys.exit(0 if CB.run(r,q,23,sec,sys.argv[4],len(sys.argv)>5 and sys.argv[5]=='--verify') else 2)
