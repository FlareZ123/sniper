#!/usr/bin/env python3
"""Exact diagnostics for universal PS4 residual rigidity and cyclotomic pole proof."""
from itertools import combinations
from fractions import Fraction as F

def check_transfers():
    ncases=0; positive=0
    for m in range(2,81):
        # Scale rho^d by 3^(m-1).
        den=3**(m-1);p=[(-1)**d*3**(m-1-d) for d in range(m)]
        a=[p[j]+p[m-1-j] for j in range(m)]
        # 2*(delta^T M delta-6*1^T M delta), exact scaled integer.
        for e in (0,m-1):
            for j in range(1,m-1):
                diff=4*(den-p[abs(e-j)])-3*(a[e]-a[j])
                assert (diff==0)==(abs(j-(m-1-e))==1)
                ncases+=1
        for i,j in combinations(range(1,m-1),2):
            Q=4*den+2*(p[m-1]+p[j-i]-p[i]-p[j]-p[m-1-i]-p[m-1-j])
            diff=2*Q-3*(a[0]+a[-1]-a[i]-a[j])
            assert diff>0
            positive+=1
    return ncases,positive

# Work over Z[q]/(monic polynomial), tuples in increasing degree.
def ring(f):
    n=len(f)-1;one=(1,)+(0,)*(n-1)
    def add(a,b):return tuple(x+y for x,y in zip(a,b))
    def sub(a,b):return tuple(x-y for x,y in zip(a,b))
    def mul(a,b):
        c=[0]*(2*n-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):c[i+j]+=x*y
        for i in range(len(c)-1,n-1,-1):
            for j in range(n):c[i-n+j]-=c[i]*f[j]
        return tuple(c[:n])
    def sm(v):
        s=(0,)*n
        for x in v:s=add(s,x)
        return s
    q=(0,1)+(0,)*(n-2)
    W=[one]
    for _ in range(3):W.append(mul(W[-1],q))
    A=[sub(sm(W),w) for w in W]
    def prefix_values(color,count):
        v=[mul(w,a) for w,a in zip(W,A)]
        for _ in range(count):
            S=sm(v)
            yield sub(S,v[color])
            v=[mul(w,sub(S,x)) for w,x in zip(W,v)]
    return prefix_values

def check_poles():
    values=list(ring((1,1,1))(0,256))
    assert values[:8]==[(0,0),(3,0),(3,0),(0,0),(6,0),(15,0),(9,0),(12,0)]
    assert all(v[1]==0 for v in values)
    h=[v[0] for v in values]
    assert [i+1 for i,x in enumerate(h) if not x]==[1,4]
    assert all(h[i+3]==h[i+2]-h[i+1]+3*h[i] for i in range(len(h)-3))
    assert all(h[i+4]==2*h[i+1]+3*h[i] for i in range(len(h)-4))
    assert all(x>0 for x in h[4:])
    other=list(ring((1,0,1,1))(1,4))
    assert other[0]==(-4,2,-4) and other[3]==(-32,23,-45)
    return len(h),2

if __name__=='__main__':
    print('PASS one-endpoint transfer pairs and strict two-endpoint cases:',*check_transfers())
    print('PASS cubic-root prefix recurrence terms and exceptional residues:',*check_poles())
