#!/usr/bin/env python3
"""The three genuinely new double-shift sequences for five-center cores."""
import itertools,sys
from splitter70 import original,shift
from five_shift70 import system
from cert_gb import certify
TYPES=[('central',0)]+list(itertools.product(('Q','R','T'),(0,1)))
def cases(p,ax,bx):
    s=shift(p,original(p),ax);assert s is not None
    res=[]
    for q in s:
        t=shift(p,q,bx);assert t is not None;res+=t
    return sorted(set(map(tuple,res)))
def check(p,q,k,o):
    N=T=0
    for m in range(16):
        f=system(p,list(q),k,o,m)
        inputs=[{e:int(c)%p for e,c in h.items()} for h in f if h]
        n,t,_=certify(p,4,inputs,[{(0,0,0,0):1}])
        N+=n;T+=t
    return N,T
if __name__=='__main__':
    selected=None if len(sys.argv)==1 else tuple(sys.argv[1:3])
    N=T=C=0
    for ax,bx in [('AC','AC'),('AC','BD'),('BD','AC')]:
        if selected is not None and (ax,bx)!=selected:continue
        for k,o in TYPES:
            if ax==bx:p,j=(19,0) if k=='central' else (7,1)
            elif ax=='AC':p,j=(83,2) if k=='T' and o==0 else (11,0)
            else:p,j=(23,0)
            q=cases(p,ax,bx)[j];assert q!=tuple(original(p))
            n,t=check(p,q,k,o);N+=n;T+=t;C+=16
            print(ax,bx,k,o,p,j,'PASS',n,t,flush=True)
    assert C==(336 if selected is None else 112)
    print('TOTAL',C,N,T,flush=True)
