#!/usr/bin/env python3
from sieve18 import A,F
from functools import lru_cache
from collections import Counter

def layers(c,h):
    q,r=divmod(c,h)
    return 1+(h-r)*(F(q)-1)+r*(F(q+1)-1)

def cap(m,M,h):
    if h==1:return 0
    return min(A(m,M//h),max(i for i in range(m+1) if F(i)<h))

def hlist(u,a,b,base=3):
    return sorted(2**i*3**j for i in range(u+1) for j in range(2*a+b+1) if 2**i*3**j%base==0 and 2**i*3**j<2**u*3**(2*a+b))

def pairs(n,k):
    if n==0:return 0
    if k==0:return 10**9
    q,r=divmod(n,k)
    return (k-r)*q*(q-1)//2+r*q*(q+1)//2

def transpose(n1,n2,n3):return 1+sum(F(x)-1 for x in (n1+n2+n3,n2+n3,n3))

def max_bin_sum(hist,k):
    n1,n2,n3=hist;ans=0
    for n,w in [(n3,3),(n2,2),(n1,1)]:
        c=min(k,n);ans+=c*w;k-=c
    return ans

@lru_cache(None)
def lb(m,u,a,b,a0,budget,hist):
    M=2**u*3**(2*a+b);best=M//3
    for h in hlist(u,a,b,3):
        if h==3:
            Q=transpose(*hist)
        else:
            c=max(0,m-cap(m,M,h)-budget)
            C=max(1,max_bin_sum(hist,h//3))
            Q=layers(c,C)
        if Q>=M//h:continue
        best=min(best,(h//3)*Q)
    return best

@lru_cache(None)
def lineprofiles(m,u,a,b,a0,long=True):
    M=2**u*3**(2*a+b);goal=min(F(m),M);base=F(a0);Q=M//3
    rem=m-a0;out=[]
    D0=8*a+2*b-(6 if long else 2)
    for n3 in range(min(rem//3,D0)+1):
        for n2 in range((rem-3*n3)//2+1):
            n1=rem-3*n3-2*n2
            if n1+n2+n3>Q-1:continue
            # triple extraction
            if n3 and Q*base+(3-base)*lb(m,u,a,b,a0,2,(n1+1,n2,n3-1))>=goal:continue
            # one double: 2-point or full, depending on origin
            if n2:
                y=lb(m,u,a,b,a0,2,(n1,n2-1,n3))
                if Q*base+y>=goal:continue
                if not a0 and n2>=2:
                    y2=lb(m,u,a,b,a0,4,(n1,n2-2,n3))
                    if Q*base+y+y2>=goal:continue
            out.append((n1,n2,n3))
    return out

def caps(m,u,a,b,a0,long=True):
    p=lineprofiles(m,u,a,b,a0,long)
    return (max((n2+3*n3 for n1,n2,n3 in p),default=-1),max((n2+2*n3 for n1,n2,n3 in p),default=-1))

def profile(m,u,a,b,n3):
    N=2**u;R=3**(a+b);M=N*3**(2*a+b);K=N*3**a;L=(R-1)//2;Ll=(3**a-1)//2;Ls=L-Ll
    c0,w0=caps(m,u,a,b,0,True);c1,w1=caps(m,u,a,b,1,True)
    d0,v0=caps(m,u,a,b,0,False) if b else (0,0);d1,v1=caps(m,u,a,b,1,False) if b else (0,0)
    for ak in range(min(cap(m,M,R),L)+1):
      for al in range(max(0,ak-Ls,n3-(N-1)*(3**a-1)),min(ak,Ll,n3,cap(m,M,3**a))+1):
        ash=ak-al
        if (al and c1<0) or (al<Ll and c0<0) or (ash and d1<0) or (ash<Ls and d0<0):continue
        # 3P: zero-projection binary bins contain exactly n3 terms.
        lp=al*(al-1)//2+pairs(n3-al,N-1)+pairs(m-n3,N*(R-1))
        if lp>(Ll-al)*c0+al*c1:continue
        # P[3]: zero-long-residue bins contain all terms of odd order three.
        for t in range(max(ak,n3),min(m,cap(m,M,N*R))+1):
            pp=ak*(ak-1)//2+pairs(t-ak,N-1)+pairs(m-t,N*(3**a-1))
            if pp<=(Ll-al)*c0+al*c1+(Ls-ash)*d0+ash*d1:return False
    return True
if __name__=='__main__':
    rows=[tuple(map(int,l.split())) for l in open('profiles.txt')]
    left=[x for x in rows if not profile(*x)]
    print('VALUATION',len(rows),'LEFT',len(left),'ROWS',len(set(x[:4] for x in left)))
    with open('histfail.txt','w') as f:
        for x in left:f.write(' '.join(map(str,x))+'\n')
    # u=1 count game survivors, minus exact order-54 census.
    rankone=[]
    for l in open('jointfail.txt'):
        tag,*z=l.split();assert tag=='FAIL';x=tuple(map(int,z))
        if x[2:4]!=(1,1) and not profile(*x[:5]):rankone.append(x)
    combined=set(x[:5] for x in rankone)|set(x for x in left if x[1]>1)
    print('RANK-ONE COUNT PROFILES',len(rankone))
    print('COMBINED VALUATION PROFILES',len(combined),'ROWS',len(set(x[:4] for x in combined)))
    for k in sorted(set(x[1:4] for x in combined)):
        print(k,sorted(set(x[0] for x in combined if x[1:4]==k)))
    with open('combinedfail.txt','w') as f:
        for x in sorted(combined):f.write(' '.join(map(str,x))+'\n')
