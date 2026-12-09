#!/usr/bin/env python3
"""Rigorous rational brackets on the continuum strong-fence function F(c).
Requires numpy, scipy to *discover* certificates. Every returned endpoint is
verified by integer incidence checks or integer unbounded-knapsack DP.
"""
from fractions import Fraction as Q
from math import ceil, floor
import numpy as np
from scipy.optimize import linprog

def discover(c, J, upper):
    C = ceil(Q(c)*J/2)
    all_s = np.arange(1,J+1) if upper else np.arange(J)
    idx = np.flatnonzero(all_s)
    s = all_s[idx]; weights = 2*idx+1; mu = weights/J**2
    n = len(s); A=[]; keys=set()
    def add(a):
        k=tuple(int(x) for x in a)
        if k not in keys: keys.add(k); A.append(k); return True
        return False
    for i in range(n):
        a=np.zeros(n,dtype=int); a[i]=(C+s[i]-1)//s[i]; add(a)
        for j in range(i,n):
            if s[i]+s[j]>=C:
                a=np.zeros(n,dtype=int);a[i]+=1;a[j]+=1;add(a);break
    for _ in range(10000):
        ar=np.array(A)
        r=linprog(mu,A_ub=-ar,b_ub=-np.ones(len(A)),bounds=(0,1),method='highs')
        assert r.success,r.message
        y=r.x
        dp=np.zeros(C+1);pred=np.zeros(C+1,dtype=int)
        for t in range(1,C+1):
            v=y+dp[np.maximum(0,t-s)]
            j=int(np.argmin(v));dp[t]=v[j];pred[t]=j
        if dp[C]>=1-1e-8:
            p=linprog(-np.ones(len(A)),A_ub=ar.T,b_ub=mu,bounds=(0,None),method='highs')
            assert p.success,p.message
            return C,s.tolist(),weights.tolist(),A,y,p.x
        added=False
        for j in range(n):
            t=max(0,C-s[j]);a=np.zeros(n,dtype=int);a[j]=1
            if y[j]+dp[t]>=1-1e-8:continue
            while t>0:
                i=pred[t];a[i]+=1;t=max(0,t-s[i])
            added |= add(a)
        assert added,'separation stalled'
    raise RuntimeError('iteration limit')

def certificate(c,J,upper,D=10**9):
    C,s,w,A,y,p=discover(c,J,upper)
    if upper:
        yi=[max(0,ceil(D*float(z))) for z in y]
        dp=[0]*(C+1)
        for t in range(1,C+1):dp[t]=min(v+dp[max(0,t-x)] for x,v in zip(s,yi))
        M=dp[C];assert M>0
        return Q(sum(v*u for v,u in zip(yi,w)),M*J**2)
    pi=[max(0,floor(D*float(z))) for z in p]
    use=[sum(a[i]*v for a,v in zip(A,pi)) for i in range(len(s))]
    assert all(sum(a_i*x for a_i,x in zip(a,s))>=C for a in A)
    factor=min([Q(1)]+[Q(D*w_i,J**2*u) for w_i,u in zip(w,use) if u])
    assert factor>=0
    assert all(Q(u,D)*factor<=Q(w_i,J**2) for u,w_i in zip(use,w))
    return factor*Q(sum(pi),D)

if __name__=='__main__':
    import sys
    J=int(sys.argv[1]) if len(sys.argv)>1 else 80
    cs=sys.argv[2:] or ['3','61/20','31/10','25/8','63/20','16/5','7/2','4']
    for c in cs:
        lo=certificate(Q(c),J,False);hi=certificate(Q(c),J,True)
        assert lo<=hi
        print(f'c={c} J={J}: {lo} <= F <= {hi} ({float(lo):.9f}, {float(hi):.9f})',flush=True)
