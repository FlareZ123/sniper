"""Exact active-profile exclusion at p=3001, h=25 and h=26.

Numerical LP is used solely to propose integer separating certificates and
branch coordinates. Every rejection is justified by exact integer arithmetic.
Run after the C++ profile parity check excludes h<=24.
Requires numpy and scipy (tested on the versions printed at startup).
"""
import itertools
import math
from collections import Counter
import numpy as np
import scipy
from scipy.optimize import linprog

def powers(a,p):
    x=1
    out=[]
    while not out or x!=1:
        out.append(x)
        x=x*a%p
    return out

def make_profiles():
    p=3001
    roots=[x for x in range(1,p) if (x*x-x-1)%p==0]
    assert roots==[123,2879]
    a,b=roots
    A,B,G=powers(a,p),powers(b,p),powers(14,p)
    H=powers(a*pow(b,-1,p)%p,p)
    K=powers(pow(a,25,p),p)
    assert (len(A),len(B),len(G),len(H),len(K))==(100,100,3000,25,4)
    logs={x:i for i,x in enumerate(G)}
    reps=[];seen=set()
    for x in range(1,p):
        if x not in seen:
            reps.append(x)
            seen.update(x*h%p for h in H)
    assert len(reps)==120
    prof=set();good=0
    for r in reps:
        xs=[(A[t]+r*B[t])%p for t in range(25)]
        if 0 in xs:continue
        xx=[logs[x]%750 for x in xs]
        if len(set(xx))!=25:continue
        good+=1
        for s in range(30):
            c=[0]*30
            for x in xx:c[(x+s)%30]+=1
            prof.add(tuple(c))
    assert good==98 and len(prof)==1470
    P=np.array(sorted(prof),dtype=np.int64)
    S=np.array([sum(1<<j for j,x in enumerate(c) if x) for c in P],dtype=np.uint32)
    parity=np.array([sum(1<<j for j,x in enumerate(c) if x%2) for c in P],dtype=np.uint32)
    assert len(set(map(int,S)))==1470
    return P,S,parity

ALL=(1<<30)-1
def rot(x,k):
    return ((x<<k)|(x>>(30-k)))&ALL
def canon(x):
    return x==min(rot(x,k) for k in range(30))
def span2(vs,target):
    B=[0]*30
    for v in vs:
        v=int(v)
        while v:
            j=v.bit_length()-1
            if B[j]:v^=B[j]
            else:B[j]=v;break
    while target:
        j=target.bit_length()-1
        if B[j]:target^=B[j]
        else:return False
    return True
def spanq(A,y,q):
    # Row elimination of the augmented matrix, pivot only in A columns.
    A=np.column_stack([A,y]).astype(np.int64)%q
    h,m=A.shape
    r=0
    for j in range(m-1):
        ind=np.flatnonzero(A[r:,j])
        if not len(ind):continue
        k=r+int(ind[0])
        A[[r,k]]=A[[k,r]]
        A[r]=A[r]*pow(int(A[r,j]),-1,q)%q
        idx=np.flatnonzero(A[:,j]);idx=idx[idx!=r]
        A[idx]=(A[idx]-A[idx,j,None]*A[r])%q
        r+=1
        if r==h:return True
    return not np.any(A[r:,-1])
def candidates(h,P,S,parity):
    counts=[0]*5
    for c in itertools.combinations(range(30),30-h):
        C=sum(1<<i for i in c)
        if not canon(C):continue
        ids=np.flatnonzero(S&np.uint32(C)==0)
        if not len(ids):continue
        counts[0]+=1
        if not span2(parity[ids],ALL^C):continue
        counts[1]+=1
        rows=[i for i in range(30) if not (C>>i&1)]
        A=P[ids][:,rows].T
        for j,q in enumerate((3,7,11),2):
            if not spanq(A,np.full(h,25),q):break
            counts[j]+=1
        else:yield c,A
    expected={25:[4750,7,1,1,1],26:[917,661,608,596,594]}
    assert counts==expected[h],(h,counts)
    print("h",h,"support/modular counts",counts)

def certificate(A,b,lo,hi):
    """Propose z, then verify z.B < sum_i U_i min(0,z.A_i) exactly."""
    m=A.shape[1];h=A.shape[0]
    B=b-A@lo;U=hi-lo
    lp=linprog(np.r_[B,U],A_ub=np.c_[-A.T,-np.eye(m)],b_ub=np.zeros(m),
               bounds=[(-1,1)]*h+[(0,None)]*m,method="highs")
    if not lp.success:return None
    for scale in (10**4,10**6,10**8,10**10,10**12):
        z=[int(round(x*scale)) for x in lp.x[:h]]
        lhs=sum(z[j]*int(B[j]) for j in range(h))
        rhs=sum(int(U[i])*min(0,sum(z[j]*int(A[j,i]) for j in range(h))) for i in range(m))
        if lhs<rhs:return z
    return None

def exclude_box(A,b):
    # Every feasible integer x is in the initial box by nonnegativity.
    h,m=A.shape
    lo=np.zeros(m,dtype=np.int64)
    hi=np.array([min(int(b[j])//int(A[j,i]) for j in range(h) if A[j,i])
                 for i in range(m)],dtype=np.int64)
    stack=[(lo,hi)];stats=Counter()
    while stack:
        lo,hi=stack.pop();stats["nodes"]+=1
        if np.any(lo>hi) or np.any(A@lo>b) or np.any(A@hi<b):
            stats["box"]+=1
            continue
        lp=linprog(np.zeros(m),A_eq=A,b_eq=b,bounds=list(zip(lo,hi)),method="highs")
        if not lp.success:
            assert certificate(A,b,lo,hi) is not None, "no exact separating certificate"
            stats["farkas"]+=1
            continue
        xx=np.rint(lp.x).astype(np.int64)
        assert not (np.array_equal(A@xx,b) and np.all(lo<=xx) and np.all(xx<=hi)), ("integer profile solution",xx)
        i=int(np.argmax(np.abs(lp.x-np.rint(lp.x))))
        k=math.floor(lp.x[i])
        if not (lo[i]<=k<hi[i]):
            inds=np.flatnonzero(lo<hi)
            assert len(inds)
            i=int(inds[0]);k=int((lo[i]+hi[i])//2)
        assert lo[i]<=k<hi[i]
        h1=hi.copy();h1[i]=k
        l2=lo.copy();l2[i]=k+1
        stack.append((l2,hi.copy()));stack.append((lo.copy(),h1))
        stats["branches"]+=1
    assert stats["nodes"]==1+2*stats["branches"]
    assert stats["nodes"]==stats["branches"]+stats["box"]+stats["farkas"]
    return stats

def main():
    print("numpy",np.__version__,"scipy",scipy.__version__)
    P,S,parity=make_profiles()
    for h in (25,26):
        total=Counter();n=0
        for c,A in candidates(h,P,S,parity):
            n+=1
            stats=exclude_box(A,np.full(h,25,dtype=np.int64))
            total.update(stats)
            if stats["branches"]:print("branched",c,dict(stats))
        assert n=={25:1,26:594}[h]
        print("PASS h",h,"cases",n,"exact tree totals",dict(total))
if __name__=="__main__":main()
