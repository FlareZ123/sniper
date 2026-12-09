#!/usr/bin/env python3
"""Exact rounding implementation for odd-denominator Manhattan packings."""
from random import Random
from itertools import product

def round_pack(K,W,X,q,pts):
    assert q%2 and K>=1
    assert all(0<=x<=q*X and 0<=y<=q*W for x,y in pts)
    assert all(abs(x-u)+abs(y-v)>=2*K*q for i,(x,y) in enumerate(pts) for u,v in pts[i+1:])
    if W==0 or X==0:
        return [(2*K*i,0) if W==0 else (0,2*K*i) for i in range(len(pts))],0,0
    Z=[(x+y,x-y) for x,y in pts]
    H={i for i,z in enumerate(Z) if any(t%(2*q)==q for t in z)}
    I={i for i,z in enumerate(Z) if any(t%(2*q)==0 for t in z)}
    assert not H&I
    def comps(S):
        unseen=set(S);out=[]
        while unseen:
            i=unseen.pop();Q=[i]
            for i in Q:
                x,y=pts[i];near=[j for j in unseen if abs(x-pts[j][0])+abs(y-pts[j][1])==2*K*q]
                for j in near:unseen.remove(j);Q.append(j)
            touch=set()
            for i in Q:
                x,y=pts[i]
                if x==0:touch.add('L')
                if x==q*X:touch.add('R')
                if y==0:touch.add('B')
                if y==q*W:touch.add('T')
            out.append((Q,touch))
        return out
    C=[comps(H),comps(I)];bad=[any(len(t)==4 for Q,t in c) for c in C];assert sum(bad)<=1
    parity=int(bad[0]);sgn={}
    directions={'L':(-1,-1),'R':(1,1),'B':(-1,1),'T':(1,-1)}
    for comp,touch in C[parity]:
        side=next(s for s in directions if s not in touch)
        for i in comp:sgn[i]=directions[side]
    def rnd(t,s):
        k,rem=divmod(t-parity*q,2*q)
        if rem>q or rem==q and s>0:k+=1
        return 2*k+parity
    ans=[]
    for i,(a,b) in enumerate(Z):
        sa,sb=sgn.get(i,(1,1));aa,bb=rnd(a,sa),rnd(b,sb)
        ans.append(((aa+bb)//2,(aa-bb)//2))
    assert len(set(ans))==len(pts)
    assert all(0<=x<=X and 0<=y<=W and (x+y)%2==parity for x,y in ans)
    assert all(abs(x-u)+abs(y-v)>=2*K for i,(x,y) in enumerate(ans) for u,v in ans[i+1:])
    return ans,len(H),len(I)

def check():
    rng=Random(151504);h=i=both=points=0
    for _ in range(1500):
        K=rng.randrange(1,5);W=rng.randrange(1,13);X=rng.randrange(1,13);q=rng.choice([1,3,5,7])
        C=list(product(range(q*X+1),range(q*W+1)));rng.shuffle(C);P=[]
        for x,y in C:
            if all(abs(x-u)+abs(y-v)>=2*K*q for u,v in P):P.append((x,y))
        Q,H,I=round_pack(K,W,X,q,P);h+=H;i+=I;both+=bool(H and I);points+=len(P)
    print('packings',1500,'points',points,'H',h,'I',i,'both networks',both)
if __name__=='__main__':check()
