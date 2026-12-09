"""Exact certificate for two different asymptotic seventh-term coefficients.
Python 3 standard library only. Run without -O. No SMT/numerical oracle.
"""
from fractions import Fraction as F
from math import floor,ceil

B=(30,30,15,20,16)
K1=((30,0,0,0,0),(0,30,0,0,0),(15,15,15,0,0),
    (25,5,5,20,0),(24,18,6,8,16))
K0=((30,0,0,0,0),(0,30,0,0,0),(15,15,15,0,0),
    (5,5,5,20,0),(1,23,7,6,16))
TLO=F(19,50); THI=F(3,8)
X=tuple(F(a,200) for a in (2106,2341,410,3046,1342))

def shifts(K,q,P,N,lower=(0,)*5,upper=B):
    """All potentially feasible shifts, from highest to lowest carry."""
    def rec(j,v,s):
        if j<0:
            if (sum(max(q*lower[i]-v[i],0) for i in range(5))<=P and
                sum(max(v[i]-q*upper[i],0) for i in range(5))<=N):
                yield s,v
            return
        lo=ceil(F(q*lower[j]-P-v[j],K[j][j]))
        hi=floor(F(q*upper[j]+N-v[j],K[j][j]))
        for z in range(lo,hi+1):
            yield from rec(j-1,tuple(v[i]+z*K[j][i] for i in range(5)),(z,)+s)
    yield from rec(4,(0,)*5,())

def upper_check():
    assert all(0<a<b for a,b in zip(X,B))
    for q in (1,2):
        P=30*(1-q*THI)+F(1,200); N=30+F(1,200)
        assert not list(shifts(K0,q,P,N,X,X)),q

def lower_check():
    # Scale by an exact integer; endpoints and budgets remain integers.
    D=20*2**16
    N=int((30-F(1,20))*D)
    W=[]
    for q in (1,2):
        P=30*(1-q*TLO)-F(1,20)
        for s,v in shifts(K1,q,P,30-F(1,20)):
            if s[-1]<-q:continue
            assert sum(map(abs,s))<=11 and max(map(abs,s))<=4
            W.append((q,tuple(a*D for a in v),int(P*D)))
    assert len(W)==580
    stack=[((0,)*5,tuple(b*D for b in B),W)]; count=leaves=0
    while stack:
        lo,hi,candidates=stack.pop();count+=1
        keep=[]; covered=False
        for q,v,P in candidates:
            elo=tuple(q*a-b for a,b in zip(lo,v))
            ehi=tuple(q*a-b for a,b in zip(hi,v))
            # Positive sum monotone increasing; negative sum decreasing.
            if sum(max(a,0) for a in ehi)<=P and sum(max(-a,0) for a in elo)<=N:
                covered=True;break
            if sum(max(a,0) for a in elo)<=P and sum(max(-a,0) for a in ehi)<=N:
                keep.append((q,v,P))
        if covered:leaves+=1;continue
        assert keep,('uncovered',lo,hi)
        j=max(range(5),key=lambda j:hi[j]-lo[j]);m=(lo[j]+hi[j])//2
        assert lo[j]<m<hi[j],('subdivision exhausted',lo,hi)
        stack.append((lo,hi[:j]+(m,)+hi[j+1:],keep))
        stack.append((lo[:j]+(m,)+lo[j+1:],hi,keep))
    assert count==168939 and leaves==84470,(count,leaves)
    return count,leaves

if __name__=='__main__':
    upper_check();print('upper: PASS, no q=1 or q=2 witness with enlarged budgets',flush=True)
    print('lower: PASS',lower_check(),'boxes and leaves',flush=True)
