"""Exact Delta set when there are no finite-column nontrivial atoms."""
from heapq import heappush,heappop
from leamer_omega import Columns,numerical_semigroup
from leamer_invariants import atom_types

def length_period(P,m,c):
    # Minimum excess in each residue, tie broken by shortest path.
    E=[(float('inf'),float('inf'))]*m;E[0]=(0,0)
    Q=[(0,0,0)]
    increments=[p-m for p in range(m,c+m) if P(p) and p>m]
    while Q:
        e,t,r=heappop(Q)
        if E[r]!=(e,t):continue
        for w in increments:
            nr=(r+w)%m;v=(e+w,t+1)
            if v<E[nr]:E[nr]=v;heappush(Q,(*v,nr))
    assert all(e<float('inf') for e,t in E)
    return E

def trivial_delta(P,m,c,V,details=False):
    """P(x)=positive-start membership; V=[(vertical start, threshold)]."""
    E=length_period(P,m,c)
    X0=max(e+m*t for e,t in E)
    maxp=max(p for p,b in V);bmin=min(b for p,b in V)
    X=max(X0+maxp+m,c+maxp,m*(bmin+1)+max(e for e,t in E))+m
    A=[p for p in range(m,c+m) if P(p)]
    R=[-1]*(X+1);R[0]=0
    for x in range(m,X+1):
        R[x]=max((R[x-p]+1 for p in A if p<=x and R[x-p]>=0),default=-1)
    wit={1:None}; intervals=[]
    for x in range(m,X+1):
        if R[x]<3:continue
        eligible=[(p,b) for p,b in V if x>p and R[x-p]>=1]
        if not eligible:continue
        n0=min(b for p,b in eligible)+1
        n=R[x]
        if n<n0:continue
        v=max(min(R[x-p]+1,n-b+1) for p,b in eligible)
        lo,hi=n0-2,n-v
        assert hi>=lo
        intervals.append((lo,hi,x))
        for d in range(lo,hi+1):
            if d in wit and wit[d] is not None:continue
            l,r=n0,n
            while l<r:
                mid=(l+r)//2
                g=mid-max(min(R[x-p]+1,mid-b+1) for p,b in eligible)
                if g<d:l=mid+1
                else:r=mid
            v=max(min(R[x-p]+1,l-b+1) for p,b in eligible)
            assert l-v==d and v>=2
            wit[d]=(x,l,v)
    return (set(wit),wit,X,E,intervals) if details else set(wit)

def for_columns(C,details=False):
    A=atom_types(C)
    assert not any(t.ray=='' and t.n>1 for t in A)
    return trivial_delta(lambda x:C.h(x)>0,C.m,C.F+1,
                         [(t.x,t.n) for t in A if t.ray=='n'],details)

if __name__=='__main__':
    C=Columns.from_gens([19,26,28,30,36],17)
    D,w,X,E,_=for_columns(C,True)
    assert D=={1,2,3} and w[2]==(114,6,4)
    print('Leamer warning example:',D,w,X,E)
    c,mem=numerical_semigroup([8,9,15])
    P=lambda x:x>0 and (x>=c or mem[x])
    D,w,X,E,ints=trivial_delta(P,8,c,[(15,2),(34,5)],True)
    assert (c,D,X)==(38,{1,2,4},104)
    assert [(a,b,x) for a,b,x in ints if b>=2]==[(1,2,45),(4,4,52),(1,2,53),(1,2,61)]
    print('abstract non-Leamer hole:',D,w,X,E)
