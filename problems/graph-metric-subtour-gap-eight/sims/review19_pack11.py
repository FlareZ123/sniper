from fractions import Fraction
from math import lcm
from collections import Counter, OrderedDict
import sys
import numpy as np
from scipy.optimize import linprog
n=11
E=[(i,j) for j in range(1,n) for i in range(j)]
C=np.array([[int(bool(s>>i&1)!=bool(s>>j&1)) for i,j in E] for s in range(2,1<<n,2)],dtype=np.int8)
def lower(mask):
    ix=[k for k in range(len(E)) if mask>>k&1]; A=C[:,ix]
    r=linprog(-2*np.ones(len(C)),A_ub=A.T,b_ub=np.ones(len(ix)),bounds=(0,None),method='highs')
    assert r.success
    nz=[(i,Fraction(float(v)).limit_denominator(10000)) for i,v in enumerate(r.x) if abs(v)>1e-8]
    s=lcm(*(v.denominator for i,v in nz));w=[(i,int(v*s)) for i,v in nz]
    assert all(v>=0 for i,v in w)
    loads=[sum(v for i,v in w if C[i,j]) for j in range(len(E))]
    allowed=sum(1<<j for j,x in enumerate(loads) if x<=s)
    assert mask&~allowed==0
    return Fraction(2*sum(v for i,v in w),s),s,w,allowed

if __name__=='__main__':
    h=Counter(); best=Fraction(0); lines=[tuple(map(int,l.split())) for l in open('residual11b.txt')]
    lo,hi=map(int,sys.argv[1:]); pools={};solves=0;reuse=0
    for i,(m,T,base) in enumerate(lines[lo:hi],lo):
        cert=None;pool=pools.setdefault(T,OrderedDict())
        for k,(L,s,w,allowed) in reversed(pool.items()):
            if m&~allowed==0:
                cert=(L,s,w,allowed);pool.move_to_end(k);reuse+=1;break
        if cert is None:
            cert=lower(m);solves+=1
            L,s,w,allowed=cert
            if 7*L>6*T:
                pool[allowed]=cert
                if len(pool)>256:pool.popitem(last=False)
        L,s,w,allowed=cert; L=max(Fraction(base),L);r=T/L;h[r]+=1
        if r>best: best=r; print('best',i,m,T,L,r,flush=True,file=sys.stderr)
        print(m,T,L,s,','.join(f'{j}:{v}' for j,v in w),flush=True)
    print('solves',solves,'reuse',reuse,'hist',sorted(h.items()),file=sys.stderr)
