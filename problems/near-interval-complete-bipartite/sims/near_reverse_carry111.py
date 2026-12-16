#!/usr/bin/env python3
"""Exact aggregate certificate for the arbitrary-excess reverse split-carry theorem."""
from collections import Counter, defaultdict

def construct(r,a,h):
    assert 2<=h<=a<r
    b=r-a
    W0=2*a-(h-1)*b
    assert W0<r and (W0>=0 or b>=a or h<=b+a//b)
    g,u=divmod(r,a); d=g+h; q=r-d
    assert q>=1
    m=r+a;L=m+1;n=q*m+r;t=n+h+1
    groups={};holes=defaultdict(Counter);A=defaultdict(Counter)
    def add(j,b,s,p):
        assert j not in groups and b>=1 and 0<=s<=s+L<=t, (j,b,s,t)
        assert s<=p<=p+b<=s+L,(j,b,s,p)
        groups[j]=(b,s,p)
        if not (isinstance(j,tuple) and j[0] in ('early','late') and r-a<a):
            for c in range(p,p+b):A[j][c]=a
    def hole(j,c,z):
        b,s,p=groups[j]
        assert s<=c<s+L and z>=0,(j,c,z,b,s,p)
        holes[j][c]+=z
        assert holes[j][c]<=b and sum(holes[j].values())<=b,(j,c,z,holes[j],b)
    def carry(j): return groups[j][0]-sum(holes[j].values())
    def E(k):return ('E',k)
    def EL(k):return ('early',k)
    def ER(k):return ('late',k)
    add('I',a,0,0);add('P',r,h,a)
    P=m;F=None
    x0=(h+1)*a-(h-1)*r
    if x0>=0:
        lag=0;F=0;add(E(0),r,P,P);hole('I',P,a)
        z=r
        for c in range(P,P+h+1):
            v=min(z,r-a);hole('P',c,v);z-=v;hole(E(0),c,r-a-v)
        assert z==0 and carry(E(0))==x0
    else:
        lag=h-1 if b>=a else h-1-a//b
        assert lag>=1
        add(EL(0),a,P,P);add(ER(0),b,P+lag,P+a)
        hole('I',P,a)
        z=r
        for c in range(P+lag,P+h+1):
            v=min(z,b);hole('P',c,v);z-=v;hole(ER(0),c,b-v)
        assert z==0 and carry(EL(0))==a
        assert carry(ER(0))==a-(h-1-lag)*b
        if b<a:assert lag<=b-1
    for k in range(1,q):
        P=(k+1)*m;O=('O',k);add(O,a,k*L+h,k*m+r)
        if lag>=1:
            x=carry(ER(k-1));assert carry(EL(k-1))==a
            if x+2*a>=lag*(r-a):
                # merge to an unsplit window; after spending old early holes,
                # all overlap positions have exactly r-a remaining demand.
                add(E(k),r,P,P);hole(EL(k-1),P,a)
                z=x;w=a
                for c in range(P,P+lag+1):
                    v=min(z,r-a);hole(ER(k-1),c,v);z-=v
                    v2=min(w,r-a-v);hole(O,c,v2);w-=v2
                    hole(E(k),c,r-a-v-v2)
                assert z==w==0
                assert carry(E(k))==x+2*a-lag*(r-a)
                lag=0;F=0
            else:
                delta=(x+a)//b
                oldlag=lag;lag-=delta
                assert lag>=1
                add(EL(k),a,P,P);add(ER(k),r-a,P+lag,P+a)
                hole(EL(k-1),P,a)
                z=x;w=a
                for c in range(P+lag,P+oldlag+1):
                    v=min(z,b);hole(ER(k-1),c,v);z-=v
                    v2=min(w,b-v);hole(O,c,v2);w-=v2
                    hole(ER(k),c,b-v-v2)
                assert z==w==0 and carry(ER(k))==x+a-b*delta
        else:
            x=carry(E(k-1));newF=F+int(x+a>=r);y=x+a-r*(newF-F)
            add(E(k),r,P-newF,P);J=list(range(P-newF,P+1-F));F=newF
            old=E(k-1);new=E(k);nq=r-y
            assert a+x+nq==r*len(J)
            new_h={c:0 for c in J}
            if P in J:
                new_h[P]=min(nq,r-a)
                if len(J)==1: assert new_h[P]==nq
                else:new_h[J[0]]=nq-new_h[P]
            else:new_h[J[0]]=nq
            oq=a;pq=x
            for c in J:
                hole(new,c,new_h[c]);rem=r-new_h[c]
                z=min(oq,rem);hole(O,c,z);oq-=z;rem-=z
                hole(old,c,rem);pq-=rem
            assert oq==pq==0
            partners=[c for c in range(P,P+min(r,k+h+1)) if c not in J]
            defects=[c for c in J if c<P and holes[O][c]]
            assert len(partners)>=len(defects)
            for c,cp in zip(defects,partners):
                delta=holes[O][c];assert not holes[new][cp] and not holes[O][cp]
                A[O][c]-=delta;A[new][c]+=delta;A[new][cp]-=delta;A[O][cp]+=delta
    assert lag==0 and F==a-h,(r,a,h,q,lag,F)
    assert carry(E(q-1))==u
    hole(E(q-1),t-1,u)
    if b<a:
        for k in range(q):
            if EL(k) not in groups:continue
            P=(k+1)*m;rem=a*b
            for c in range(P,P+r):
                v=min(rem,b-holes[ER(k)][c]) if c>=groups[ER(k)][1] else 0
                if v:A[ER(k)][c]=v
                A[EL(k)][c]=a-v;rem-=v
            assert rem==0,(r,a,h,k,groups[ER(k)],rem)
    degree=[0]*t;ac=[0]*t
    for j,(b,s,p) in groups.items():
        assert sum(holes[j].values())==b,(j,holes[j],b)
        assert sum(A[j].values())==a*b
        assert all(s<=c<s+L and 0<=v<=b-holes[j][c] for c,v in A[j].items()),(r,a,h,j,holes[j],[(c,v) for c,v in A[j].items() if v>b-holes[j][c]])
        for c in range(s,s+L):
            z=b-holes[j][c];x=A[j][c];assert 0<=x<=z
            degree[c]+=z;ac[c]+=x
    assert sum(b for b,s,p in groups.values())==n
    assert ac==[a]*n+[0]*(h+1)
    assert degree==[a]*h+[m]*(q*L)+[r]*d+[r-u],(r,a,h)
    assert all(0<=degree[c]-ac[c]<=r and (c>=h or degree[c]==ac[c]) for c in range(t))
    return groups,holes,A

if __name__=='__main__':
    N=0
    for r in range(4,34):
        for a in range(2,r):
            for h in range(2,a+1):
                if r-r//a-h>=1 and 2*a-(h-1)*(r-a)<r and (2*a-(h-1)*(r-a)>=0 or 2*a<=r or h<=r-a+a//(r-a)):
                    try:construct(r,a,h)
                    except Exception:
                        print('FAIL',r,a,h,flush=True);raise
                    N+=1
    print('passed',N)
