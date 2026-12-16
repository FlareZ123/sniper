#!/usr/bin/env python3
"""Export the Python model, low certificate and high certificate for the C++ checker.
Usage: python export_one_high_balanced14.py 4 [high.json]
With no high.json, export only the model for compiled discovery.
"""
from one_high_balanced14 import Model,load,search,save,verify
from itertools import product
import sys,os
D=int(sys.argv[1]) if len(sys.argv)>1 else 4
M=Model(D);K=len(M.types);W=(max(map(len,M.S))+63)//64
lp=f'one_high_lo_{D}.json'
if not os.path.exists(lp):
    L=search(M);save(L,lp)
else:L=load(lp)
verify(M,L)
def add(*ts):return M.add(*ts) if all(M.high(t)==M.high(ts[0]) for t in ts) else None
def bits(x):return [(x>>(64*i))&((1<<64)-1) for i in range(W)]
with open(f'one_high_model_{D}.txt','w') as f:
    def out(*x):print(*x,file=f)
    out(K,W,M.off);out(*map(len,M.S));out(*bits(M.Lhi[1]))
    for r in M.Dhi[2]:out(*bits(r))
    for h,k in product(M.types,repeat=2):
        n=add(h,k);out(-1 if n is None else n)
    for h,k in product(M.types,repeat=2):
        if add(h,k) is None:
            for i in M.S[h]:out(0)
        else:
            for l in M.sums(h,k):out(len(l),*(v for p in l for v in p))
    for h,k in product(M.types,repeat=2):
        n=add(h,k)
        for t,p in M.S[h]:
            v=M.Sid[k][t].get(M.residual(t,p,k),-1) if n is not None and M.Q[t][1]==M.deg(n) else -1
            out(v)
    for d,h,k in product(M.types,repeat=3):
        n=add(d,h,k)
        for t,p in M.S[h]:
            l=[]
            if n is not None and M.Q[t][1]==M.deg(n):
                for v in M.groups[k][t]:
                    _,q=M.S[k][v];x=M.Sid[d][t].get(M.residual(t,M.pluss(t,p,q,add(h,k)),d))
                    if x is not None:l.append((v,x))
            out(len(l),*(v for p in l for v in p))
    r=[(h,s,v) for (h,s),Z in L[0].items() for v in Z];out(len(r))
    for h,s,v in r:out(h,s,*bits(v))
    a=[M.Dlo]+[(h,k,v) for H in L[2:4] for (h,k),Z in H.items() for v in Z];out(len(a))
    for h,k,v in a:
        out(h,k)
        for row in v:out(*bits(row))
if len(sys.argv)>2:
    H=load(sys.argv[2])
    with open(f'one_high_cert_{D}.txt','w') as f:
        def out(*x):print(*x,file=f)
        for G in H:
            out(sum(map(len,G.values())))
            for (h,k),Z in G.items():
                for z in Z:
                    out(h,k)
                    if isinstance(z,int):out(*bits(z))
                    else:
                        for row in z:out(*bits(row))
