#!/usr/bin/env python3
"""KW tangent-cone Betti formula and independent literal Koszul check.
Returns trigraded Betti counts (homological, standard degree, semigroup weight).
Only stdlib. Exhaustive finite fibre linear algebra over prime fields.
"""
from collections import Counter, defaultdict
from itertools import combinations
from math import gcd
from random import Random
import argparse

def poly_mul(A,B):
    C=Counter()
    for (i,j,w),a in A.items():
        for (k,l,v),b in B.items(): C[i+k,j+l,w+v]+=a*b
    return +C

def coords(p,q,xy):
    assert 3<=p<q and gcd(p,q)==1 and xy
    m=len(xy)
    x=[0]+[a for a,b in xy]+[q]
    b=[0]+[p-b for a,b in xy]+[p]
    assert all(0<a<=q//2 and 0<c<=p//2 for a,c in xy)
    assert all(x[i]<x[i+1] and b[i]<b[i+1] for i in range(m+1))
    h=[0]+[p*q-a*p-c*q for a,c in xy]+[0]
    d=[0]+[x[i]+1-b[i] for i in range(1,m+1)]+[q-p]
    assert min(h[1:-1])>p and all(d[i]<q-p for i in range(1,m+1))
    return x,b,h,d

def formula(p,q,xy):
    x,b,h,d=coords(p,q,xy); m=len(xy)
    if m==1 and p%2 and q%2 and xy[0]==((q-1)//2,(p-1)//2):
        a=(p+1)//2; w=h[1]
        return Counter([(0,0,0),(1,2,2*w),(1,a,a*q),(1,a,(a-1)*q+w),(2,a+1,a*q+w),(2,a+1,a*q+p)])
    blocks=[]
    for level in sorted(set(d[1:-1])):
        inds=[i for i in range(1,m+1) if d[i]==level]
        block=[]
        for i in inds:
            if block and any(d[k]>level for k in range(block[-1]+1,i)):
                blocks.append(block); block=[]
            block.append(i)
        blocks.append(block)
    BM=Counter()
    for ids in blocks:
        f,l=ids[0],ids[-1]; lev=d[f]
        left=next((i for i in range(f-1,-1,-1) if d[i]>lev),None)
        right=next(i for i in range(l+1,m+2) if d[i]>lev)
        L=None if left is None else x[f]-x[left]
        R=b[right]-b[l]
        for i in ids: BM[0,1,h[i]]+=1
        for i,j in zip(ids,ids[1:]):
            s=b[j]-b[i]; assert s==x[j]-x[i] and s*q+h[i]==s*p+h[j]
            BM[1,s+1,s*q+h[i]]+=1
        BM[1,R+1,R*q+h[l]]+=1
        if L is not None:
            BM[1,L+1,L*p+h[f]]+=1
            S=b[l]-b[f]
            BM[2,1+L+R+S,h[f]+L*p+(R+S)*q]+=1
    R=next(b[i] for i in range(1,m+2) if d[i]>=0)
    BA=Counter({(0,0,0):1,(1,R,R*q):1})
    E=(p%2==0 and b[1]==R==p//2 and all(d[i]<d[1] for i in range(2,m+1)))
    Q=Counter({(0,0,0):1})
    for i in range(1,m+1): Q=poly_mul(Q,{(0,0,0):1,(1,1,h[i]):1})
    P=poly_mul(Q,BA+BM)
    for k in range(1,m+1):
        for I in combinations(range(1,m+1),k):
            w=sum(h[i] for i in I)
            P[k,k,w]-=1; P[k-1,k,w]-=1
            if E and 1 in I:
                P[k+1,R+k,R*q+w]-=1; P[k,R+k,R*q+w]-=1
    assert all(v>=0 for v in P.values()),(p,q,xy,P)
    return +P

def literal_ord(gens,limit):
    order=[-10**9]*(limit+1);order[0]=0
    for s in range(1,limit+1):
        order[s]=max((order[s-g]+1 for g in gens if s>=g),default=-10**9)
    return order

def rank(mat,prime):
    piv={}
    for row in mat:
        row={j:v%prime for j,v in row.items() if v%prime}
        while row:
            j=min(row);a=row[j]
            if j not in piv:
                inv=pow(a,-1,prime);piv[j]={k:v*inv%prime for k,v in row.items()};break
            for k,v in piv[j].items():
                t=(row.get(k,0)-a*v)%prime
                if t:row[k]=t
                else:row.pop(k,None)
    return len(piv)

def direct(p,q,xy,prime=2):
    # No A76 order or canonical rectangle formula used in this verifier.
    # At degree j, all coefficients have standard degree <=j, so weight <=j*max(gens).
    # A76 reg bound p-1 and polynomial ring variable count give j<=p-1+n.
    gens=[p,q]+[p*q-a*p-c*q for a,c in xy]; n=len(gens)
    maxj=p-1+n
    order=literal_ord(gens,maxj*max(gens)); bydeg=defaultdict(list)
    for w,l in enumerate(order):
        if 0<=l<=maxj:bydeg[l].append(w)
    fibres=defaultdict(lambda:defaultdict(list))
    for i in range(n+1):
        for I in combinations(range(n),i):
            wI=sum(gens[a] for a in I)
            for k in range(maxj-i+1):
                for w in bydeg[k]:
                    fibres[k+i,w+wI][i].append((I,w))
    H=Counter()
    for (j,w),chain in fibres.items():
        ranks=[0]*(n+2)
        for i in range(1,n+1):
            low=chain.get(i-1,[]);high=chain.get(i,[])
            if not low or not high:continue
            rowpos={t:a for a,t in enumerate(low)};rows=[{} for _ in low]
            for col,(I,s) in enumerate(high):
                for k,v in enumerate(I):
                    s2=s+gens[v]
                    if order[s2]!=order[s]+1:continue
                    t=(I[:k]+I[k+1:],s2)
                    assert t in rowpos
                    rows[rowpos[t]][col]=(-1)**k
            ranks[i]=rank(rows,prime)
        for i,C in chain.items():
            h=len(C)-ranks[i]-ranks[i+1]; assert h>=0
            if h:H[i,j,w]=h
    return H

def cases(limit=13):
    for p in range(3,limit+1):
        for q in range(p+1,min(2*p+3,limit+5)):
            if gcd(p,q)!=1:continue
            for m in range(1,min(p//2,4)+1):
                for X in combinations(range(1,q//2+1),m):
                    for Y in combinations(range(1,p//2+1),m):
                        xy=tuple(zip(X,reversed(Y)))
                        if m==1 and (p%2==0 or q%2==0) and xy[0]==(q//2,p//2):continue
                        yield p,q,xy

def totals(B):
    C=Counter()
    for (i,j,w),v in B.items():C[i]+=v
    return [C[i] for i in range(max(C)+1)]

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--limit',type=int,default=10);ap.add_argument('--sample',type=int,default=350);ap.add_argument('--seed',type=int,default=35);ap.add_argument('--prime',type=int,default=2);args=ap.parse_args()
    rng=Random(args.seed); allcases=list(cases(args.limit));rng.shuffle(allcases)
    named=[(6,7,((1,3),)),(6,11,((2,3),(3,2))), (6,11,((2,3),)),(5,7,((3,2),)),(8,17,((1,4),(2,3),(4,2))), (8,17,((3,4),(4,3))), (8,17,((4,4),(5,2)))]
    count=ties=noncm=active=odd=0
    for p,q,xy in named+allcases[:args.sample]:
        x,b,h,d=coords(p,q,xy);m=len(xy)
        P=formula(p,q,xy);H=direct(p,q,xy,args.prime)
        if P!=H:
            print('MISMATCH',p,q,xy,d, 'formula-only',P-H,'direct-only',H-P,flush=True);raise SystemExit(1)
        count+=1;ties+=len(set(d[:-1]))<len(d)-1;noncm+=any(d[i]<max(d[:i]) for i in range(1,m+1));active+=(p%2==0 and b[1]==p//2 and d[1]>=0 and all(d[i]<d[1] for i in range(2,m+1)))
        odd+=(m==1 and p%2 and q%2 and xy[0]==((q-1)//2,(p-1)//2))
        if count<=len(named) or count%100==0:print('PASS',count,p,q,xy,totals(P),flush=True)
    print('PASS ALL',count,'ties',ties,'nonCM',noncm,'exceptional-map',active,'odd-top',odd,'prime',args.prime,flush=True)
if __name__=='__main__':main()
