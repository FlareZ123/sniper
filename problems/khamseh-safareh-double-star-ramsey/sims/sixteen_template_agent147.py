#!/usr/bin/env python3
"""Exhaustive exact determinant certificates for the k=16, h=2 cover.
Floating point is used ONLY to propose a positive definite integer metric.
Every rank/determinant bound that accepts a profile is checked with integers.
"""
import functools
import itertools
import numpy as np

def profiles(Q,E,p):
    def rec(gs,brem,erem,lrem):
        O=Q-2*(Q//2-brem)
        if erem==0 and (O==0 or O>=3):
            yield gs,O
        if erem:
            yield from rec(gs+((0,1,1),),brem,erem-1,lrem)
            if lrem:
                yield from rec(gs+((0,1,-1),),brem,erem-1,lrem-1)
        for b in range(1,brem+1):
            for d in range(erem+1):
                yield from rec(gs+((b,d,1),),brem-b,erem-d,lrem)
                if d and lrem>=d:
                    yield from rec(gs+((b,d,-1),),brem-b,erem-d,lrem-d)
    return rec((),Q//2,E,p-1)

@functools.lru_cache(maxsize=16384)
def positive_rows(sizes):
    return np.array(list(itertools.product(*(range(s+1) for s in sizes))),dtype=np.int64).reshape(-1,len(sizes)) if sizes else np.zeros((1,0),dtype=np.int64)

def det3(a):
    x,y,z=a
    return (x[0]*(y[1]*z[2]-y[2]*z[1])
            -x[1]*(y[0]*z[2]-y[2]*z[0])
            +x[2]*(y[0]*z[1]-y[1]*z[0]))

def slice_points(obj,T,bad=None):
    n=len(obj)
    steps=np.array([[int(j>=i) for j in range(n)] for i in range(n+1)],dtype=np.int64)
    D=[int(v) for v in steps@obj]
    target=1000*T-1
    V=[]; den=[]
    A=None if bad is None else [int(v) for v in steps@bad[0]]
    for i,j in itertools.combinations(range(n+1),2):
        a,b=D[i],D[j]
        if a==b: continue
        if a>b: i,j=j,i;a,b=b,a
        if not 1000*a<target<1000*b: continue
        w1=1000*b-target;w2=target-1000*a
        d=1000*(b-a)
        if bad is not None and w1*A[i]+w2*A[j]!=bad[1]*d:continue
        V.append(w1*steps[i]+w2*steps[j]);den.append(d)
    if bad is not None:
        for inds in itertools.combinations(range(n+1),3):
            mat=[[1,1,1],[D[i] for i in inds],[A[i] for i in inds]]
            d=det3(mat)
            if not d:continue
            ns=[]
            for j in range(3):
                M=[r[:] for r in mat]
                for i,x in enumerate((1000,target,1000*bad[1])): M[i][j]=x
                ns.append(det3(M))
            if d<0:d=-d;ns=[-x for x in ns]
            if min(ns)<0:continue
            V.append(sum((ns[j]*steps[i] for j,i in enumerate(inds)),np.zeros(n,dtype=np.int64)))
            den.append(1000*d)
    return np.array(V,dtype=np.int64).reshape(-1,n),np.array(den,dtype=np.int64)

def rows_for(gs,O,p,bad=None):
    n=len(gs)
    sizes=tuple((b+d if s==1 else b) if b else int(s==1) for b,d,s in gs)
    obj=np.array([d*s for b,d,s in gs],dtype=np.int64)
    T=p-2*sum(d for b,d,s in gs if s==-1)
    V,den=slice_points(obj,T,bad)
    if len(V)==0:return np.empty((0,n),dtype=np.int64)
    def feasible(R,b):
        Z=R@V.T-b*den
        return (Z.min(axis=1)<=0)&(Z.max(axis=1)>=0)
    R=positive_rows(sizes)
    su=R.sum(axis=1)
    keep=(su>=3)&feasible(R,2)
    if O:keep|=(su>=2)&feasible(R,1)
    parts=[R[keep]]
    for j,(b,d,s) in enumerate(gs):
        if not b and s==1:continue
        R=positive_rows(sizes[:j])
        R=R[R.sum(axis=1)>=2]
        if len(R):
            X=np.c_[R,-np.ones(len(R),dtype=np.int64),np.zeros((len(R),n-j-1),dtype=np.int64)]
            parts.append(X[feasible(X,0)])
    return np.unique(np.vstack(parts),axis=0)

def adjugate_spd(C):
    """Fraction-free Gauss-Jordan. SPD checked by positive principal minors."""
    n=len(C)
    a=[[int(C[i,j]) for j in range(n)]+[int(i==j) for j in range(n)] for i in range(n)]
    prev=1
    for k in range(n):
        pivot=a[k][k]
        if pivot<=0:return None
        for i in range(n):
            if i==k:continue
            mult=a[i][k]
            for j in range(2*n):
                if j==k:continue
                q=pivot*a[i][j]-mult*a[k][j]
                v,rem=divmod(q,prev)
                assert rem==0
                a[i][j]=v
            a[i][k]=0
        prev=pivot
    assert all(a[i][j]==(prev if i==j else 0) for i in range(n) for j in range(n))
    return prev,np.array([row[n:] for row in a],dtype=object)

def exact_metric(R,C,limit):
    ans=adjugate_spd(C)
    if ans is None:return False
    det,adj=ans
    n=R.shape[1];Z=R.astype(object)
    # Check the integer adjugate identity as well as positive pivots.
    assert np.array_equal(C.astype(object)@adj,np.eye(n,dtype=object)*det)
    M=max(int(x) for x in ((Z@adj)*Z).sum(axis=1))
    return M**n < limit**2*det**(n-1)

def certify(R,limit):
    m,n=R.shape
    if n==0:return "trivial"
    if m<n:return "rank"
    gram=R.T@R
    if adjugate_spd(gram) is None:
        # Gram is positive semidefinite exactly; zero principal pivot
        # means the columns are linearly dependent.
        return "rank"
    if exact_metric(R,gram,limit):return "gram"
    X=R.astype(float);P=np.full(m,1.0/m)
    for count in (200,800,4000):
        for _ in range(count):
            S=(X.T*P)@X
            inv=np.linalg.inv(S)
            u=np.einsum("ij,jk,ik->i",X,inv,X)
            j=int(np.argmax(u));M=u[j]
            if M<=n+1e-5:break
            step=(M-n)/(n*(M-1))
            P*=1-step;P[j]+=step
        S=(X.T*P)@X
        for scale in (10**6,10**9):
            C=np.rint(S*scale).astype(np.int64)
            if exact_metric(R,C,limit):return "metric"
    raise AssertionError(("No certified metric",R.tolist(),limit))

def special(gs,O,p):
    if p!=2 or O:return None
    iso=[i for i,(b,d,s) in enumerate(gs) if b==0]
    unbal=[i for i,(b,d,s) in enumerate(gs) if b and d]
    if len(iso)==4 and not unbal:return ("A",iso)
    if len(iso)==3 and len(unbal)==1 and gs[unbal[0]][:2]==(1,1) and sum(b>0 and d==0 for b,d,s in gs)==4:
        return ("C",iso,unbal[0])
    return None

def main():
    from collections import Counter
    expected={1:752,2:20778,3:9796}
    for p in (1,2,3):
        counts=Counter()
        for gs,O in profiles(12-p,2+p,p):
            counts["profiles"]+=1
            sp=special(gs,O,p)
            try:
                if sp and sp[0]=="A":
                    counts["special_A"]+=1
                    continue
                if sp and sp[0]=="C":
                    counts["special_C"]+=1
                    _,iso,j=sp
                    # A bad triple implies the natural small side is <1/2.
                    if gs[j][2]==-1:continue
                    for i in iso:
                        a=np.zeros(len(gs),dtype=np.int64)
                        a[j]=2;a[i]=gs[i][2]
                        rhs=2 if a[i]==1 else 0
                        R=rows_for(gs,O,p,(a,rhs))
                        R=R-(R[:,i]*a[i])[:,None]*a[None,:]
                        R=np.unique(np.delete(R,i,axis=1),axis=0)
                        counts["conditioned_"+certify(R,313)]+=1
                    continue
                counts[certify(rows_for(gs,O,p),157 if O else 313)]+=1
            except Exception:
                print("FAILED PROFILE",p,gs,O,sp,flush=True)
                raise
        assert counts["profiles"]==expected[p],counts
        print("PASS p=",p,dict(counts),flush=True)
    print("PASS all ordered profiles; every determinant certificate exact",flush=True)

if __name__=="__main__":main()
