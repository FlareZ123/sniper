#!/usr/bin/env python3
"""Exact-output diagnostics for four-positive deficient-cut repair.

MILP is only a finite availability-witness finder. Check integer quotas,
reserved flips, deficient cut, Hall reallocation, line sums and masses.
No infeasibility or sampled claim is used in the analytic proof.
"""
import argparse
import random
from fractions import Fraction
import numpy as np
from scipy.optimize import Bounds, LinearConstraint, milp
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import maximum_bipartite_matching
from objective_template_agent143 import rep, flow_assign


def check_cut(a, outside):
    h,n=a.shape
    g=n-h
    p,q,z=((a==v).sum(axis=1) for v in (1,-1,0))
    x=(a[:,:4]==1).sum(axis=1)
    y=(a[:,:4]==-1).sum(axis=1)
    W=(a[:,4:]==1).sum(axis=1)+2*(a[:,4:]==-1).sum(axis=1)
    t=(p+2*(z>0))//3
    c=y+np.minimum(2*x,3*t-x)
    assert np.all(c>=0)
    R=np.array(outside,dtype=int)
    mask=np.ones(h,dtype=bool)
    mask[R]=False
    m=0
    if len(R):
        elig=(a[R,4:]==0)&(z[R,None]>=2)&((a[:,4:]==0).sum(axis=0)>=2)
        match=maximum_bipartite_matching(coo_matrix(elig).tocsr(),perm_type='column')
        m=int((match>=0).sum())
    D0=g-8-int(c.sum())
    D=g-8-int(c[mask].sum())-int((W[R]-2).sum())-3*m
    assert D%3==0 and D0%3==0
    assert D>=3,(D,D0,len(R),m)
    return D,D0,m


def plant(n,h,dense,special,outside,rng,prob):
    g=n-h
    assert n%3==0 and dense+special+outside<h
    a=np.zeros((h,n),dtype=np.int64)
    # All four B positions are zero in these dense rows.
    types=[(0,4),(1,5),(0,7),(3,4),(2,6)]
    for i in range(dense):
        q,z=types[i%len(types)]
        a[i,4:]=1
        sites=rng.sample(range(4,n),q+z-4)
        a[i,sites[:q]]=-1
        a[i,sites[q:]]=0
    qs=[1,4,7,10,n-5]
    for j in range(special):
        i=dense+j
        a[i,:4]=1
        a[i,rng.randrange(4)]=0
        a[i,rng.sample(range(4,n),qs[j%len(qs)])]=-1
    R=list(range(dense+special,dense+special+outside))
    a[R,:4]=-1
    for i in range(dense+special+outside,h-1):
        a[i,4:-1]=rng.choices([-1,0,1],weights=prob,k=n-5)
        a[i,-1]=rep(2-a[i,:-1].sum())
    for j in range(n):
        target=2-g if j<4 else 2+g
        a[-1,j]=rep(target-a[:-1,j].sum())
    assert np.all(a.sum(axis=1)%3==2)
    assert np.all((a[:,:4].sum(axis=0)+g)%3==2)
    assert np.all((a[:,4:].sum(axis=0)-g)%3==2)
    return a,R


def isolated_singleton():
    n,h=180,84
    a=np.ones((h,n),dtype=np.int64)
    a[:,:4]=0
    a[0,:4]=-1
    a[0,4:]=0
    assert np.all(a.sum(axis=1)%3==2)
    return a,[0]


def solve(a,outside,time_limit):
    h,n=a.shape
    g,k=n-h,n//3
    assert n%3==0 and n>=180 and h>=3 and h<=2*g+3
    assert not np.any(np.all(a[:,:4]==1,axis=1)&np.all(a[:,4:]==-1,axis=1))
    assert np.all(a.sum(axis=1)%3==2)
    assert np.all((a[:,:4].sum(axis=0)+g)%3==2)
    assert np.all((a[:,4:].sum(axis=0)-g)%3==2)
    pc,qc,zc=((a==v).sum(axis=0) for v in (1,-1,0))
    p,q,z=((a==v).sum(axis=1) for v in (1,-1,0))
    M=max(60,int(pc[4:].max()))
    assert n>=2*M+7 and np.all(pc[:4]+qc[:4]<=g+4)
    assert np.all(pc[4:]<=g-4)
    D,D0,match=check_cut(a,outside)
    # Reserve one B positive in each special row.
    x=(a[:,:4]==1).sum(axis=1)
    y=(a[:,:4]==-1).sum(axis=1)
    special=(p==3)&(x==3)&(y==0)
    H=(pc+2*zc+2)//3
    H[:4]=np.minimum(pc[:4],(pc[:4]-qc[:4]+g+4)//3)
    assert np.all(3*H[4:]==pc[4:]+2*zc[4:]+2)
    eligible=(a[:,:4]==1)&special[:,None]
    reserved=np.zeros_like(a)
    caps=(eligible.sum(axis=0)+2)//3
    assert np.all(caps<=H[:4])
    reserved[:,:4]=flow_assign(eligible,special.astype(np.int64),caps)
    assert np.array_equal(reserved.sum(axis=1),special.astype(int))
    d0=(p-q+4)//3
    L=(q+2*z-2)//3
    assert np.all(3*d0==p-q+4) and np.all(3*L==q+2*z-2)
    d=d0-special.astype(int)
    dense=np.flatnonzero(q+z<=8)
    t=len(dense)
    is_dense=np.zeros(h,dtype=bool)
    is_dense[dense]=True
    assert not np.any(is_dense&special)
    assert np.all(d[dense]>=k-4) and np.all(d[dense]<=k+1)
    # MILP for the exact-weight column availability, fixed reserved bits,
    # and disjoint ordinary counts / aggregate dense count.
    allowed=(a==1)
    allowed[:,4:]|=(a[:,4:]==0)
    ii,jj=np.nonzero(allowed)
    N=len(ii)
    ids=np.full((h,n),-1,dtype=np.int64)
    ids[ii,jj]=np.arange(N)
    rows=[jj]
    cols=[np.arange(N)]
    weights=[np.where(a[ii,jj]==1,1,2)]
    lo,hi=list(H),list(H)
    designated=np.zeros_like(a,dtype=bool)
    for i in range(h):
        if d[i]<=0:
            continue
        if special[i]:
            assert q[i]==1 and d[i]==1
            designated[i,4:]=(a[i,4:]==0)
        else:
            designated[i]=(a[i]==1)
            if not is_dense[i]:
                js=np.flatnonzero(a[i,4:]==0)[:int(L[i])]+4
                designated[i,js]=True
        if not (t>=6 and is_dense[i]):
            v=ids[i,designated[i]]
            assert np.all(v>=0)
            rows.append(np.full(len(v),len(lo),dtype=np.int64))
            cols.append(v)
            weights.append(np.ones(len(v),dtype=np.int64))
            lo.append(int(d[i]))
            hi.append(np.inf)
    if t>=6:
        v=ids[dense][designated[dense]]
        assert np.all(v>=0)
        rows.append(np.full(len(v),len(lo),dtype=np.int64))
        cols.append(v)
        weights.append(np.ones(len(v),dtype=np.int64))
        lo.append(int(d[dense].sum()))
        hi.append(np.inf)
        cap=(t+2)//3+2
        start=len(lo)
        ix=np.flatnonzero(is_dense[ii]&(a[ii,jj]==1)&(jj>=4))
        rows.append(start+jj[ix]-4)
        cols.append(ix)
        weights.append(np.ones(len(ix),dtype=np.int64))
        lo += [0]*(n-4)
        hi += [cap]*(n-4)
    A=coo_matrix((np.concatenate(weights),(np.concatenate(rows),np.concatenate(cols))),
                 shape=(len(lo),N)).tocsc()
    out=milp(np.zeros(N),integrality=np.ones(N),
             bounds=Bounds(reserved[ii,jj],np.ones(N)),
             constraints=LinearConstraint(A,lo,hi),options={'time_limit':time_limit})
    assert out.x is not None,out.message
    bits=np.rint(out.x).astype(np.int64)
    assert np.max(np.abs(bits-out.x))<1e-5
    assert np.all((bits==0)|(bits==1))
    assert np.all(bits>=reserved[ii,jj])
    counts=A@bits
    assert np.all(counts>=lo) and np.all(counts<=hi)
    chosen=np.zeros_like(a)
    chosen[ii,jj]=bits
    down=reserved.copy()
    if t>=6:
        dc=(chosen[dense]*(a[dense]==1)).sum(axis=0)
        down[dense]=flow_assign(a[dense]==1,d[dense],dc)
    for i in range(h):
        if d[i]<=0 or (t>=6 and is_dense[i]):
            continue
        js=np.flatnonzero((chosen[i]==1)&designated[i])[:d[i]]
        assert len(js)==d[i]
        down[i,js]=1
    assert np.all(down>=reserved)
    assert np.all(down<=allowed)
    assert np.array_equal(down.sum(axis=1),special.astype(int)+np.maximum(d,0))
    assert np.all((down*np.where(a==1,1,2)).sum(axis=0)<=H)
    negative=(a==-1)
    negative[:,:4]=False
    ncaps=(g-4-pc+qc)//3
    ncaps[:4]=0
    assert np.all(3*ncaps[4:]>=qc[4:])
    up=flow_assign(negative,np.maximum(-d,0),ncaps)
    lift=a-3*down+3*up
    assert np.all(lift.sum(axis=1)==-4)
    assert np.all(np.maximum(lift,0).sum(axis=1)<=2*k-2)
    P=np.maximum(lift,0).sum(axis=0)
    Q=np.maximum(-lift,0).sum(axis=0)
    assert np.all(2*P[:4]+Q[:4]<=2*h-2)
    assert np.all(P[4:]+2*Q[4:]<=2*h+2)
    R=lift.sum(axis=0)
    assert R[:4].sum()<=2*g-16
    aB=(g+R[:4]+4)//3
    fC=(g-4-R[4:])//3
    assert np.all(3*aB==g+R[:4]+4) and np.all((0<=aB)&(aB<=g))
    assert np.all(3*fC==g-4-R[4:]) and np.all((0<=fC)&(fC<=g))
    assert aB.sum()<=2*g and fC.sum()-aB.sum()==g*(k-4)
    block=np.full((g,n),-1,dtype=np.int64)
    block[:,:4]=1
    for start,cs,value in ((0,aB,-2),(4,fC,2)):
        at=0
        for j,cj in enumerate(cs,start):
            block[(np.arange(int(cj))+at)%g,j]=value
            at+=int(cj)
    full=np.vstack((block,lift))
    original=np.vstack((np.tile([1]*4+[-1]*(n-4),(g,1)),a))
    assert np.all((full-original)%3==0)
    for ax in (0,1):
        assert np.all(full.sum(axis=ax)==-4)
        assert np.all(np.maximum(full,0).sum(axis=ax)<=2*k-2)
    return t,int(special.sum()),D,D0,match


def arithmetic():
    count=0
    for t in range(6,14):
        a=(t+2)//3+2
        assert 60*(t-a)>=8*t+9*a
        for s in range(a+1,t):
            assert 8*s//(s-a+1)<=32
    for po in range(121):
        for sp in range(121):
            left=(2*(po+sp)+2)//3-(sp+2)//3
            assert 2*min(po,left)>=po
            count+=1
    for n in (180,183,240,300):
        k=n//3
        M=(n-7)//2
        mu=Fraction(M+2,3*M)
        mus=Fraction(1,3)+Fraction(7,3*(n-8))
        for q in range(n+1):
            for z in range(n-q+1):
                if (q+2*z)%3!=2:
                    continue
                p=n-q-z
                d=(p-q+4)//3
                e=min(max(0,z-4),(q+2*z-2)//3)
                if q+z<=8:
                    assert k-4<=d<=k+1
                    assert p*mu>=d and p*mus>=d+1
                elif d>0:
                    assert 2*p+M*(q+e)>=8*M-14
                t=p//3 if z==0 else (p+2)//3
                for x in range(min(4,p)+1):
                    for y in range(min(4-x,q)+1):
                        if 4-x-y>z or (z==0 and p==4 and x==4):
                            continue
                        c=y+min(2*x,3*t-x)
                        W=p-x+2*(q-y)
                        special=p==x==3 and y==0
                        assert c>=0 and x-y-3*special<=2*c
                        assert (W-c-2)%3==0
                        if W-2<c:
                            assert W<=7
                        assert x-y+4-2*W<=6
                        count+=1
        for t in range(1,6):
            delta=max(Fraction(0),mus-mu)
            assert n*t*delta/(M-t)<(1-Fraction(14,M))/3
            for p in range(1,M+1):
                mp=Fraction(p+2,3*p)
                if mp>=mus:
                    continue
                for r in range(1,min(p,t)+1):
                    assert r<=p//3 and Fraction(p,3)+2<=p-r
                    assert (p*mp-r*mus)/(p-r)>=mu-t*delta/(M-t)
                    count+=1
    return count


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--time-limit',type=int,default=90)
    args=parser.parse_args()
    rng=random.Random(1431217)
    print('PASS exact arithmetic',arithmetic(),flush=True)
    cases=[(180,86,0,8,0,(1,1,1)),
           (180,86,1,20,0,(1,1,1)),
           (180,86,5,12,0,(1,8,1)),
           (180,86,6,15,0,(1,1,8)),
           (180,86,7,10,25,(1,1,1)),
           (180,86,13,6,25,(1,1,1)),
           (180,86,60,12,0,(1,1,1)),
           (180,110,8,20,15,(1,3,1)),
           (240,116,7,40,0,(1,1,1))]
    matrices=[plant(*c[:5],rng,c[5]) for c in cases]
    matrices.append(isolated_singleton())
    for i,(a,R) in enumerate(matrices):
        actual=solve(a,R,args.time_limit)
        if i==4:
            assert actual[3]<=0 and actual[4]==25
        if i==len(matrices)-1:
            assert actual[4]==0
        print('PASS fixture',i,'h,n',a.shape,'t,special,D,D0,matching',actual,flush=True)
    print('PASS all exact-output four-positive cut repairs',flush=True)


if __name__=='__main__':
    main()
