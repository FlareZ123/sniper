#!/usr/bin/env python3
"""Exact refinement of the nine k=15 cover profiles; see companion proof.
Run from the same directory as cover_profiles_agent41.py. Optional --full
replays the original k=15 cover census and checks its nine survivors first.
All computations are integers; no solver or external packages are used.
"""
from cover_profiles_agent41 import data,bits,main

ROWS=[([16,96,896,31744,1,2,2,4,4,4,8,8,8,8,8],16383),([16,96,896,31744,1,2,2,4,4,4,8,8,8,8,8],32767),([16,96,1920,30720,1,2,2,4,4,4,4,8,8,8,8],31743),([16,96,1920,30720,1,2,2,4,4,4,4,8,8,8,8],16383),([16,96,1920,30720,1,2,2,4,4,4,4,8,8,8,8],32767),([16,224,1792,30720,1,2,2,2,4,4,4,8,8,8,8],32639),([16,224,1792,30720,1,2,2,2,4,4,4,8,8,8,8],31743),([16,224,1792,30720,1,2,2,2,4,4,4,8,8,8,8],16383),([16,224,1792,30720,1,2,2,2,4,4,4,8,8,8,8],32767)]


def budgetcap(U,z,B,t,T,Rs,beta):
    """Maximum U incidence capacity under total overlap-excess budget B.
    An empty slot (or a label set avoiding U) can safely contribute zero.
    """
    options=[{0:0} for _ in range(beta+1)]
    for R,r,b in Rs:
        rr=(R&U).bit_count()
        if not rr:continue
        cost=(r-1)*(r-2)//2
        if cost>B:continue
        for j in range(r,min(b,T+z+r,beta)+1):
            options[j][cost]=max(options[j].get(cost,0),rr)
    base=(t-1)*sum(d[0] for d in options)
    if not B:return base
    dp=[0]*(B+1)
    for d in options:
        v0=d[0];items=[(c,v-v0) for c,v in d.items() if c and v>v0]
        if not items:continue
        # Any improvement uses >=1 budget, hence <=B slots in this class.
        for _ in range(min(t-1,B)):
            dp=[max([dp[x]]+[dp[x-c]+v for c,v in items if c<=x]) for x in range(B+1)]
    return base+dp[B]


def high_side(U,z,B,t,T,Rs,beta,D,H):
    W=H^U
    best=[10**6]*(beta+1);worst=[-1]*(beta+1)
    for R,r,b in Rs:
        a=(R&W).bit_count()
        end=min(b,beta) if R&U==0 else min(b,beta,T+z+r)
        for j in range(r,end+1):
            best[j]=min(best[j],a);worst[j]=max(worst[j],a)
    empty=(t-1)*sum(best[j]==10**6 for j in range(1,beta+1))
    if empty>B:return False
    budget=B-empty
    minimum=sum((t-1)*best[j] for j in range(1,beta+1) if best[j]!=10**6)
    for a in sorted((best[j] for j in range(1,beta+1) if best[j]!=10**6),reverse=True):
        take=min(budget,t-1);minimum-=take*a;budget-=take
        if budget==0:break
    if minimum>D(W)+B:return False
    if D(W)>(t-1)*sum(max(0,worst[j]) for j in range(1,beta+1)):return False
    return True


def refined(A,H):
    k=len(A);V=(1<<k)-1;t=H.bit_count();T=k-t
    alpha,c,ds,B2,B3,E,D,m,cap,compatible=data(A);al=alpha(V);beta=min(al,cap(H));d=D(H);mm=m(H);s=(t-1)*beta-d+mm
    Rs=[(R,r,min(al,r+alpha(V^U))) for R,r,U in compatible(H) if R]
    ids=list(bits(H));w={a:(H&(B3[a]^B2[a])).bit_count() for a in ids};e={a:(H&E[a]).bit_count() for a in ids};Z=max(w[a]+e[a] for a in ids)
    masks=[];U=H
    while True:
        masks.append(U)
        if not U:break
        U=(U-1)&H
    masks.sort(key=int.bit_count,reverse=True)
    qsurv=[]
    for q in range(max(0,mm-sum(alpha(E[a]&H) for a in ids)//2),min(s,mm)+1):
        B=s-q;lower=0
        for z in range(Z):
            eligible=sum(1<<i for i in ids if w[i]<=z)
            forced=sum(1<<i for i in ids if w[i]+min(e[i],q)<=z)
            if not eligible:continue
            L0=min(beta,T+z+2);budget=B;capacity=(t-1)*L0
            for j in range(L0+1,beta+1):
                r=j-(T+z);cost=(r-1)*(r-2)//2
                count=min(t-1,budget//cost);capacity+=count
                budget-=count*cost
                if count<t-1:break
            best=None
            for U in masks:
                if U&~eligible or forced&~U:continue
                if D(U)-m(U)+max(0,q-mm+m(U))>capacity:continue
                W=H^U
                if sum(max(0,z+1-w[a]) for a in bits(W))>q+min(q,m(W)):continue
                if q-m(W)>sum(min(e[a],z-w[a]) for a in bits(U)):continue
                if D(U)>budgetcap(U,z,B,t,T,Rs,beta):continue
                if not high_side(U,z,B,t,T,Rs,beta,D,H):continue
                best=U.bit_count();break
            if best is None:lower=2*q+1;break
            lower+=eligible.bit_count()-best
            if lower>2*q:break
        if lower<=2*q:qsurv.append(q)
    # Saturation at maximum outside degree in four-star forest with exactly one K2.
    # Check the structural premises rather than treating row names as assumptions.
    assert k==15 and beta==al==11
    small=[a for a in range(k) if A[a].bit_count()==1 and A[next(bits(A[a]))].bit_count()==1]
    assert len(small)==2 and all(H>>a&1 for a in small)
    centers=[a for a in range(k) if A[a].bit_count()>=2]
    assert len(centers)==3
    assert all(all(A[b]==1<<a for b in bits(A[a])) for a in centers)
    assert sum(A[a].bit_count() for a in centers)==10
    leaves=sum(A[a] for a in centers)
    ell=(leaves&H).bit_count()
    assert ell==t-5
    for q in qsurv:
        B=s-q
        # N <= beta*(t-1), N11 >= t-1-B, e <= B.
        # At least (ell+1)*N11 distinct singleton high-labelled vertices.
        upper=2*beta*(t-1)-(ell+1)*max(0,t-1-B)+B
        assert upper<d,(A,H,q,B,upper,d)
    return s,qsurv

if __name__=='__main__':
    import sys
    if '--full' in sys.argv:
        _,actual=main(15)
        assert sorted((tuple(A),H) for A,H in actual)==sorted((tuple(A),H) for A,H in ROWS)
    expected=[[24,25],[],[24,25],[24,25],[31,32],[25],[25],[24,25,26],[32,33]]
    for i,(A,H) in enumerate(ROWS):
        s,qs=refined(A,H)
        assert qs==expected[i],(i,qs,expected[i])
        print(i+1, 'high',H.bit_count(),'s',s,'q candidates',qs,'all excluded',flush=True)
    print('PASS: all nine k=15 profiles excluded')
