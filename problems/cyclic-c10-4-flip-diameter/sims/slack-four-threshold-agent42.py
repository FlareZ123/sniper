"""Exact integer checks for the slack-four threshold cochain (Agent 42)."""
import itertools as it
from math import comb

def face_from_defects(n,ds):
    ds=set(ds);start=next(iter(ds)); v=(start+1)%n; x=0; face=0
    for _ in range(n):
        if x:face|=1<<v
        if v in ds:assert x==0
        else:x=1-x
        v=(v+1)%n
    assert x==0
    return face

def universe(n,s=4):
    L=(n-s)//2;D={};P=[set(),set()];C=set()
    for ds in it.combinations(range(n),s):
        if not all((b-a)%2 for a,b in zip(ds,ds[1:]+(ds[0]+n,))):continue
        f=face_from_defects(n,ds); assert f.bit_count()==L
        S=sum(ds); h,l=divmod(S,n);p=(ds[0]+h)%2
        D[ds]=f
        if l<s:C.add(f)
        else:P[p].add(f)
    k=comb(L+s-1,s)
    assert len(D)==n*k//L and len(P[0])==len(P[1])==k
    return D,P,C

def weights(n):
    S=4; Hs=range(n+3,4*n+3,n)
    z={x:(0 if sum(x) in Hs else (-1 if ((sum(x)-S)//n)%2==0 else 1)) for x in it.combinations(range(1,n),4)}
    corr=set()
    for A in it.combinations(range(1,n),3):
        SA=sum(A)
        for H in Hs:
            x=H-SA
            if x not in A:continue
            j=A.index(x)+1
            if (x-j)%2==0:continue
            good=[]
            for d in [-1,1]:
                y=x+d
                if not 1<=y<n or y in A:continue
                Y=tuple(sorted(A+(y,)))
                if all((v-i)%2==(0 if d==-1 else 1) for i,v in enumerate(Y,1)):
                    good.append(Y)
            assert len(good)==1,(n,A,H,good)
            corr.add(good[0])
    for x in corr: assert z[x]!=0;z[x]=0
    for A in it.combinations(range(1,n),3):
        R=sum((-1)**i*z[tuple(sorted(A+(v,)))] for i,v in enumerate(x for x in range(1,n) if x not in A))
        assert abs(R)<=1,(n,A,R)
    return z,corr

def predicted(n,O):
    gaps=list(zip(O,O[1:]+(n,)));even=[(p,q) for p,q in gaps if (q-p)%2==0]
    if len(even)!=1:return None
    p,q=even[0]; S=sum(O)
    hs=[h for h in range(4) if p+4<=S-h*n<=q+3]
    assert len(hs)<=1
    return hs[0]%2 if hs else None

def alternates(a,b,n):
    if a&b:return False
    colors=[(a>>i)&1 for i in range(n) if (a|b)>>i&1]
    return all(x!=y for x,y in zip(colors,colors[1:]+colors[:1]))

def check(n,full=False):
    L=(n-4)//2; m=L+2; k=comb(L+3,4);D,P,C=universe(n); z,corr=weights(n); t0=sum(bool(f&1) for f in C)
    if full:
        assert all(not alternates(a,b,n) for S in P for a,b in it.combinations(S,2))
    cnt=[0,0]; loss=0;weight=[0,0]
    for x,v in z.items():
        O=(0,)+x;pred=predicted(n,O)
        if full:
            mask=((1<<n)-1)^sum(1<<j for j in O)
            inP=[all(f in S for f in D.values() if f&mask==f) for S in P]
            assert inP==[pred==0,pred==1],(n,O,pred,inP)
        if pred is None:continue
        cnt[pred]+=1;weight[pred]+=v
        expected=2*pred-1
        assert v==0 or v==expected,(n,O,pred,v)
        if v==0:loss+=1
    Q=sum(sum(xs)%m in ((-4)%m,(-5)%m) for xs in it.combinations(range(L),4))
    if L>=3:
        assert 12*Q==L**3-8*L**2+27*L-36-6*(m%4==0)-8*(m%3==0)
        assert 4*k//n-Q==L**2-2*L+3+(m%12==0)
    assert sum(cnt)==k+t0 and loss==len(corr) and t0-loss==Q
    assert weight[1]-weight[0]==k+Q
    print(n,L,'k',k,'t0',t0,'corrections',len(corr),'Q',Q,'lower',k+Q,'upper',k+4*k//n,flush=True)

if __name__=='__main__':
    import sys
    for n in map(int,sys.argv[1:] or [8,10,12,14,16,18,20,24,30,40,60]):check(n,n<=16)
