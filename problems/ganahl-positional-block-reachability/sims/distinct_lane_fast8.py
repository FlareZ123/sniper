#!/usr/bin/env python3
"""Faster exact min-cost partition and quota tests for distinct lanes, s>1.

Uses A11's exact group certificate theorem; local groups may be empty.
"""
from bisect import bisect_left,bisect_right


def pref(w):
    p=[0]
    for a in w:p.append(p[-1]+a)
    return p


def goals(v):return v if v else [0]


def slow_min(K,w,v):
    """A11's quadratic-per-row DP, independent diagnostic comparator."""
    P=pref(w); l=len(w)
    d=[0]+[None]*l
    for t in goals(v):
        d=[min(d[h]+(t-P[i]+P[h])%K for h in range(i+1) if d[h] is not None) for i in range(l+1)]
    return d[-1]


def residue_min(K,w,v,witness=False):
    """Exact O((l+1)(q+1)) arithmetic min total incoming budget."""
    P=pref(w);l=len(w);T=0
    Z=[0]+[None]*l;R=[(-p)%K for p in P];parents=[]
    for t in goals(v):
        T+=t;R1=[(T-p)%K for p in P];Z1=[];best=None;own=None;row=[]
        for i in range(l+1):
            if Z[i] is not None:
                c=(Z[i],R[i])
                if best is None or c<best:best=c;own=i
            assert best is not None
            Z1.append(best[0]+(best[1]>R1[i]))
            if witness:row.append(own)
        if witness:parents.append(row)
        Z,R=Z1,R1
    cost=Z[-1]*K+R[-1]
    if not witness:return cost
    cuts=[l];i=l
    for row in reversed(parents):
        i=row[i];cuts.append(i)
    cuts.reverse();assert cuts[0]==0
    return cost,cuts


def outgoing(K,w,v,F,witness=False):
    """Exact O(l+q(F+1)log(l+2)) outgoing-quota feasibility."""
    if F<0:return None if witness else False
    P=pref(w);l=len(w);M=[0]+[-1]*F;parents=[]
    for t in goals(v):
        Q=[];best=None;own=None;row=[]
        for f in range(F+1):
            if M[f]>=0:
                c=P[M[f]]-K*f
                if best is None or c>best:best=c;own=f
            assert best is not None
            Q.append(bisect_right(P,t+K*f+best)-1)
            if witness:row.append((own,M[own]))
        if witness:parents.append(row)
        M=Q
    if M[F]!=l:return None if witness else False
    if not witness:return True
    cuts=[l];fs=[];k=l;f=F
    for row in reversed(parents):
        a,ma=row[f];j=min(k,ma);fs.append(f-a);cuts.append(j);k,f=j,a
    assert k==f==0
    return cuts[::-1],fs[::-1]


def outgoing_amortized(K,w,v,F):
    """Same recurrence, O((l+q+1)(F+1)) work via monotone pointers."""
    if F<0:return False
    P=pref(w);l=len(w);M=[0]+[-1]*F
    for t in goals(v):
        Q=[];best=None
        for f in range(F+1):
            if M[f]>=0:
                c=P[M[f]]-K*f
                if best is None or c>best:best=c
            k=M[f];cap=t+K*f+best
            while k<l and P[k+1]<=cap:k+=1
            Q.append(k)
        M=Q
    return M[F]==l


def incoming(K,w,v,I,witness=False):
    """Exact O(l log(l+2)+q(I+1)log(l+2)) incoming-quota feasibility.

    Sorted residue/index pairs give deterministic worst-case queries.
    """
    if I<0:return None if witness else False
    P=pref(w);l=len(w);V=goals(v);T=0
    if (P[-1]+I-sum(V))%K:return None if witness else False
    keys=sorted((p%K,j) for j,p in enumerate(P));E=[0]+[None]*I;parents=[]
    for t in V:
        T+=t;Q=[];best=None;own=None;row=[]
        for c in range(I+1):
            if E[c] is not None and (best is None or E[c]<best):best=E[c];own=c
            r=(T-c)%K
            if best is None:k=None
            else:
                z=bisect_left(keys,(r,best))
                k=keys[z][1] if z<len(keys) and keys[z][0]==r else None
            Q.append(k)
            if witness:row.append((own,best))
        if witness:parents.append(row)
        E=Q
    if E[I] is None:return None if witness else False
    if not witness:return True
    cuts=[l];incs=[];k=l;c=I
    for row in reversed(parents):
        a,j=row[c];assert j is not None and j<=k;incs.append(c-a);cuts.append(j);k,c=j,a
    assert k==c==0
    return cuts[::-1],incs[::-1]


def verify(K,w,v,cuts,I=None,F=None,fs=None,incs=None):
    P=pref(w);V=goals(v);assert cuts[0]==0 and cuts[-1]==len(w) and len(cuts)==len(V)+1
    if fs is None and incs is None:incs=[(t-P[k]+P[j])%K for j,k,t in zip(cuts,cuts[1:],V)]
    if fs is not None:
        incs=[t+K*f-P[k]+P[j] for j,k,t,f in zip(cuts,cuts[1:],V,fs)]
    else:
        fs=[]
        for j,k,t,z in zip(cuts,cuts[1:],V,incs):
            f,r=divmod(P[k]-P[j]+z-t,K);assert r==0;fs.append(f)
    assert all(0<=j<=k<=len(w) for j,k in zip(cuts,cuts[1:])) and all(z>=0 for z in incs) and all(f>=0 for f in fs)
    if I is not None:assert sum(incs)==I
    if F is not None:assert sum(fs)==F


def quotas(K,d,L):
    """Unique nonnegative integral cyclic quotas without forming K**s.

    L is the total source digit count; valid cyclic quotas sum to <=L.
    O(s+log_K(L+1)) arithmetic on bounded mass-size integers.
    """
    C,r=divmod(sum(d),K-1)
    if r or not 0<=C<=L:return None
    n=len(d);assert n>0
    lo,hi=0,C;i=n-1
    while lo<hi:
        i=(i+1)%n
        lo=max(0,(lo+d[i]+K-1)//K)
        hi=min(C,(hi+d[i])//K)
        if lo>hi:return None
    F=[None]*n;F[i]=lo;a=lo
    for z in range(1,n+1):
        j=(i+z)%n;a,r=divmod(a+d[j],K)
        if r or not 0<=a<=C:return None
        if z==n:
            if a!=lo:return None
        else:F[j]=a
    assert sum(F)==C
    return F


def quotas_slow(K,d,L):
    s=len(d);den=K**s-1
    a,r=divmod(sum(K**i*z for i,z in enumerate(d)),den)
    if r or a<0:return None
    F=[]
    for z in d:
        a,r=divmod(a+z,K)
        if r or a<0:return None
        F.append(a)
    return F if sum(F)<=L else None


def full_test(K,W,Z):
    """All distinct-lane reachability, choosing among exact algorithms."""
    assert len(W)==len(Z)>1 and any(W) and any(Z)
    L=sum(map(len,W));d=[sum(w)-sum(v) for w,v in zip(W,Z)]
    F=quotas(K,d,L)
    if F is None:return False
    for r,(w,v) in enumerate(zip(W,Z)):
        I=F[r-1];f=F[r];l=len(w);q=max(1,len(v));b=(l+2).bit_length()
        methods=[((l+1)*q,0),((l+q+1)*(f+1),1),(l+q*(f+1)*b,2),((l+q*(I+1))*b,3)]
        mode=min(methods)[1]
        if mode==0:ok=residue_min(K,w,v)<=I
        elif mode==1:ok=outgoing_amortized(K,w,v,f)
        elif mode==2:ok=outgoing(K,w,v,f)
        else:ok=incoming(K,w,v,I)
        if not ok:return False
    return True


def test():
    import itertools,random
    rng=random.Random(93854733);pairs=quota_tests=witnesses=0
    cases=[]
    for K,lim in [(2,8),(3,4),(4,3),(5,3),(6,2)]:
        for l in range(lim+1):
            for w in itertools.product(range(1,K),repeat=l):
                for q in range(lim+1):
                    for v in itertools.product(range(1,K),repeat=q):cases.append((K,w,v))
    for K in [2,3,7,23,1000,10**40+7]:
        for _ in range(100):
            w=[rng.randrange(1,K) for _ in range(rng.randrange(50))]
            v=[rng.randrange(1,K) for _ in range(rng.randrange(50))]
            cases.append((K,w,v))
    for K,w,v in cases:
        C=slow_min(K,w,v);pairs+=1
        cost,cuts=residue_min(K,w,v,True);assert cost==C
        verify(K,w,v,cuts,I=C);witnesses+=1
        f=(sum(w)+C-sum(v))//K;assert f>=0
        for F in set([max(0,f-1),f,f+1]):
            I=sum(v)-sum(w)+K*F;expected=I>=C
            assert outgoing(K,w,v,F)==expected
            assert outgoing_amortized(K,w,v,F)==expected
            a=outgoing(K,w,v,F,True);assert (a is not None)==expected
            if a is not None:verify(K,w,v,a[0],I=I,F=F,fs=a[1]);witnesses+=1
            # Incoming quota DP is deliberately tested only with a bounded
            # numerical I; it is pseudo-polynomial for arbitrary stand-alone
            # lane inputs, but actual cyclic quotas sum to <=source length.
            if I<=100:
                assert incoming(K,w,v,I)==expected
                a=incoming(K,w,v,I,True);assert (a is not None)==expected
                if a is not None:verify(K,w,v,a[0],I=I,F=F,incs=a[1]);witnesses+=1
            quota_tests+=1
    cyc=full=0
    for K in [2,3,7,23,1000,10**40+7]:
        for _ in range(500):
            n=rng.randrange(2,80);L=rng.randrange(1,1000)
            if _%2==0:
                F=[0]*n
                for z in range(rng.randrange(L)):F[rng.randrange(n)]+=1
                d=[K*F[i]-F[i-1] for i in range(n)]
                if _%4==0:d[rng.randrange(n)]+=rng.randrange(-5,6)
            else:d=[rng.randrange(-K*L,K*L) for i in range(n)]
            assert quotas(K,d,L)==quotas_slow(K,d,L)
            cyc+=1
        for _ in range(200):
            n=rng.randrange(2,6)
            W=[[rng.randrange(1,K) for _ in range(rng.randrange(1,15))] for i in range(n)]
            if _%2==0:
                Z=[w.copy() for w in W]
                for z in range(rng.randrange(sum(map(len,W)))):
                    r=rng.randrange(n)
                    if len(Z[r])<2:continue
                    k=rng.randrange(len(Z[r])-1);s=Z[r][k]+Z[r][k+1]
                    Z[r][k:k+2]=[s] if s<K else [s-K] if s>K else []
                    if s>=K:
                        j=(r+1)%n;Z[j].insert(rng.randrange(len(Z[j])+1),1)
            else:Z=[[rng.randrange(1,K) for _ in range(rng.randrange(1,15))] for i in range(n)]
            F=quotas_slow(K,[sum(w)-sum(v) for w,v in zip(W,Z)],sum(map(len,W)))
            expected=F is not None and all(slow_min(K,w,v)<=F[r-1] for r,(w,v) in enumerate(zip(W,Z)))
            assert full_test(K,W,Z)==expected
            full+=1
    print(f'PASS pairs={pairs} quota_tests={quota_tests} checked_partitions={witnesses} cyclic_quotas={cyc} full_lane_pairs={full}')
if __name__=='__main__':test()
