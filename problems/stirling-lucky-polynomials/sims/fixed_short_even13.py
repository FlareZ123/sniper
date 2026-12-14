#!/usr/bin/env python3
"""Exact finite reduction/certificate for mixed short-even fixed B (A13).
Default B=4. Larger B may have residuals; do not infer a theorem from those.
"""
from math import comb,factorial as fac,prod
from functools import lru_cache
from collections import Counter
from fractions import Fraction
from itertools import product
import sys
B=int(sys.argv[1]) if len(sys.argv)>1 else 4
assert B>=3

@lru_cache(None)
def beta(S,b):
    if b==0:return 1
    if S==0:return 0
    return sum(comb(b,j)*2**(j//2)*beta(S-1,b-j) for j in range(b+1))

@lru_cache(None)
def F(C):
    return max(Fraction(beta(max(0,2*R+C),B),fac(B)*2**R)
               for R in range(max(1,(4*B-C+1)//2+2)))

@lru_cache(None)
def caps(k,z):
    if z>k or z<1:return 0
    m=k-z;A=fac(z)*fac(m)*2**m
    if m>z:A=min(A,max(2*z*fac(k-1),fac(z)*fac(m+1)))
    return min(A,fac(k))

def rmax():
    r=1
    while 2*r<4*B or prod(range(r+1,r+B+1))*beta(2*r,B)>fac(B)*fac(r):r+=1
    return r

def precompute():
    rlim=rmax();Hs=[]
    for d in range(1,B+1):
        H=12;arg=();numchecks=0
        for a in range(rlim):
            for u in range(rlim-a):
                for L in range(a+1):
                    g=int(a==L==1);D=1 if g else fac(a+1)//(L+1)
                    C=2*(a+u)-2*d+2-L-g
                    ell=B+u-d;h0=max(12,a+u+B+1-d)
                    R=-1
                    while True:
                        R+=1;S=max(0,2*R+C);K=S
                        if K<=1:continue
                        num=prod(range(u+1,u+B+1))*beta(S,B)
                        den=D*fac(B)*2**R
                        if num<=den*prod(range(h0-ell+1,h0+1)):
                            if S>=4*B:break
                            continue
                        h=max(h0,H)
                        while num>den*prod(range(h-ell+1,h+1)):
                            if d>=3:
                                q0=comb(K+B-2,B);q1=comb(K+B-2,B-1)
                                if q0+q1*(h+2-d)<=prod(range(h-d+2,h+1)):break
                            h+=1
                        if h>H:H=h;arg=(a,u,L,R,K)
                        numchecks+=1
        Hs.append(H);print('CUTOFF',B,d,H,arg,numchecks,flush=True)
    if B==4:assert (rlim,Hs)==(13,[12,17,122,93])
    return rlim,Hs

@lru_cache(None)
def group(n,even,b):
    ans=[]
    def rec(s,nr,br,used,count,loss,den):
        if s==0:
            ans.append((b-br,used,count,loss,den));return
        for q in range(min(nr,br//s)+1):
            rec(s-1,nr-q,br-s*q,used+q,count*comb(nr,q),
                loss+q*((s+even)//2),den*fac(s)**q)
    rec(b,n,b,0,1,0,1)
    return ans

@lru_cache(None)
def types(K,J,term,t):
    n0=K-J-(term==0);n1=J-(term==1)
    if min(n0,n1)<0:return ()
    ans=Counter()
    for s0,k0,nc0,l0,d0 in group(n0,0,B):
        for s1,k1,nc1,l1,d1 in group(n1,1,B-s0):
            sT=B-s0-s1
            if sT<0 or (term==-1 and sT):continue
            sel=k0+k1+bool(sT)
            if K+B-sel>t:continue
            lT=(sT+term)//2 if term>=0 else 0
            D=d0*d1*fac(sT);w=fac(B)*2**(l0+l1+lT)//D
            assert fac(B)*2**(l0+l1+lT)%D==0
            adj=k1+(term==1 and sT>0)
            ans[(int(sT>0),w,adj)]+=nc0*nc1
    return tuple((delta,w,adj,nc) for (delta,w,adj),nc in ans.items())

def check_scalar(h,d,a,u,L,R,A,K):
    t=h+d-a-u;g=int(a==1 and L==1);D=1 if g else fac(a+1)//(L+1)
    scale=fac(B)*D*2**R;ef=prod(range(u+1,u+B+1))*fac(h+d-B-u);target=scale*fac(h)
    le=2*R-A;zlo=max(1,t-B-A+g);k0=h+1-d;k1=h+2-d
    best=0;worst=None
    for J in range(min(K,le)+1):
        for term in (-1,0,1):
            ts=types(K,J,term,t)
            if not ts:continue
            even=ef*sum(w*n for de,w,adj,n in ts)
            if even<=target:continue
            for z in range(zlo,k1+1):
                div=fac(max(0,z-t+A-g-B))
                c0=scale*(caps(k0,z)//div);c1=scale*(caps(k1,z)//div);v=[0,0]
                for de,w,adj,n in ts:
                    if z<max(1,t-B-A+g+adj):continue
                    v[de]+=n*min(ef*w,c1 if de else c0)
                if z==k0:v[0]=min(v[0],scale*(fac(k0)//div))
                if z==k1:v[1]=min(v[1],scale*(fac(k1)//div))
                x=sum(v)
                if x>best:best=x;worst=(J,term,z)
    return best<=target,Fraction(best,target),worst

def residuals():
    rlim,Hs=precompute();pre=cnt=0;bad=[]
    for d in range(1,B+1):
        for h in range(12,Hs[d-1]+1):
            for a in range(rlim):
                for u in range(rlim-a):
                    t=h+d-a-u
                    if t<B+1:continue
                    ef=prod(range(u+1,u+B+1))*fac(h+d-B-u)
                    for L in range(a+1):
                        g=int(a==1 and L==1);D=1 if g else fac(a+1)//(L+1)
                        C=2*(a+u)-2*d+2-L-g
                        if ef*F(C)<=D*fac(h):pre+=1;continue
                        for R in range((t+g)//2+1):
                            S=max(0,2*R+C)
                            if ef*beta(S,B)<=D*fac(B)*2**R*fac(h):continue
                            for A in range(max(R,g),min(2*R,t+g-1)+1):
                                for K in range(2,min(t,(2*h-t)//2+1,A+C,t+g-A)+1):
                                    k0=h+1-d;k1=h+2-d
                                    if comb(K+B-2,B)*fac(k0)+comb(K+B-2,B-1)*fac(k1)<=fac(h):continue
                                    if comb(min(B,t-B)+K-1,min(B,t-B))*fac(k1)<=fac(h):continue
                                    if ef*beta(K+min(K,2*R-A),B)<=D*fac(B)*2**R*fac(h):continue
                                    cnt+=1;ok,val,w=check_scalar(h,d,a,u,L,R,A,K)
                                    if not ok:bad.append((h,d,a,u,L,R,A,K,val,w))
            if h%5==0 or h==12:print('SCALAR',d,h,pre,cnt,len(bad),flush=True)
    print('SCALAR TOTAL',pre,cnt,len(bad),flush=True)
    if B==4:assert (pre,cnt,len(bad))==(84651,70809,1050)
    return bad

@lru_cache(None)
def prefix(n,aug):
    if n==0:return ((0,0,0),)
    if n==1:return ((aug,aug,(1+aug)%2),)
    return tuple(sorted({(a+b,r+(b and o),(1-o) if b else 1)
                         for a,r,o in prefix(n-1,aug) for b in (0,1)}))

@lru_cache(None)
def profiles(maxm,first,aug):
    out=set()
    for m in range(1,maxm+1):
        q=max(1,m-B)
        for a,r,o in prefix(q,aug):
            for bits in product((0,1),repeat=m-q):
                prev=[(a,r,o)]
                for b in bits:
                    a0,r0,o0=prev[-1]
                    prev.append((a0+b,r0+(b and o0),(1-o0) if b else 1))
                A,R,_=prev[-1];data=[]
                for s in range(1,B+1):
                    k=m-s
                    if k<first:data.extend((-1,0,0));continue
                    if k==0:a1=r1=0
                    else:a1,r1,_=prev[k-q];a1-=aug
                    pp=sum(bits[-(s-1):]) if s>=2 else 0
                    data.extend((R-r1,a1,s-pp))
                out.add((m,A,R,A-aug,*data))
    return tuple(sorted(out))

def literal_profile_check():
    for m in range(1,11):
        for first,g in ((0,0),(1,0),(1,1)):
            out=set()
            for bits in product((0,1),repeat=m-1):
                def ar(k):
                    if k==0:return 0,0
                    b=(1,)*g+bits[:k-1]
                    run=1;rank=0
                    for x in b:
                        if x:run+=1
                        else:rank+=run//2;run=1
                    return sum(b),rank+run//2
                A,R=ar(m);data=[]
                for s in range(1,B+1):
                    k=m-s
                    if k<first:data.extend((-1,0,0));continue
                    aa,rr=ar(k)
                    data.extend((R-rr,aa-(g if k else 0),
                                 s-sum(bits[-(s-1):]) if s>=2 else s))
                out.add((m,A,R,A-g,*data))
            assert {p for p in profiles(m,first,g) if p[0]==m}==out
    print('PASS literal profile equivalence m<=10',flush=True)

def check_profile(cell):
    h,d,a,u,L,R,A,K=cell[:8];t=h+d-a-u;g=int(a==1 and L==1)
    D=1 if g else fac(a+1)//(L+1)
    scale=fac(B)*D*2**R;ef=prod(range(u+1,u+B+1))*fac(h+d-B-u);target=scale*fac(h)
    k0=h+1-d;k1=h+2-d
    fs=profiles(t-K+1,1,g);gs=profiles(t-K+1,0,0)
    maxbound=0;count=0;fails=[]
    def evaluate(ps):
        nonlocal maxbound,count
        count+=1
        coeff=[1]+[0]*B
        for p in ps:
            new=coeff.copy()
            for s in range(1,B+1):
                l=p[4+3*(s-1)]
                if l<0:break
                for q in range(s,B+1):new[q]+=comb(q,s)*2**l*coeff[q-s]
            coeff=new
        if ef*coeff[B]<=target:maxbound=max(maxbound,ef*coeff[B]);return
        base=t-B-(A-g);cs=[]
        def pos(i,left,inds,loss,den,adj,y):
            if left==0:
                cs.append((inds,fac(B)*2**loss//den,max(1,base+adj),A-g-adj+y));return
            for j in range(i,K):
                p=ps[j]
                for s in range(1,left+1):
                    l,x,r1max=p[4+3*(s-1):7+3*(s-1)]
                    if l<0:break
                    pos(j+1,left-s,inds+(j,),loss+l,den*fac(s),adj+p[3]-x,y+s-r1max)
        pos(0,B,(),0,1,0,0)
        assert coeff[B]==sum(w for _,w,_,_ in cs)
        groups=Counter((w,zlo,nu) for _,w,zlo,nu in cs)
        sel=[Counter() for _ in ps]
        for inds,w,zlo,nu in cs:
            for i in inds:sel[i][(w,zlo,nu)]+=1
        unique=[i for i in range(1,K) if i==1 or ps[i]!=ps[i-1]]
        for z in range(max(1,base),k1+1):
            v0={};v1={};common=0
            for (w,zlo,nu),nc in groups.items():
                if z<zlo:continue
                div=fac(max(0,z-t+nu));key=(w,zlo,nu)
                v0[key]=min(ef*w,scale*(caps(k0,z)//div))
                v1[key]=min(ef*w,scale*(caps(k1,z)//div));common+=nc*v0[key]
            jointdiv=fac(max(0,z-t+A-g-B))
            for term in unique:
                t0=sum(nc*v0.get(key,0) for key,nc in sel[term].items())
                t1=sum(nc*v1.get(key,0) for key,nc in sel[term].items())
                b0=common-t0;b1=t1
                if z==k0:b0=min(b0,scale*(fac(k0)//jointdiv))
                if z==k1:b1=min(b1,scale*(fac(k1)//jointdiv))
                bound=b0+b1;maxbound=max(maxbound,bound)
                if bound>target:fails.append((ps,z,term,Fraction(bound,target)))
            bound=min(common,scale*(fac(k0)//jointdiv)) if z==k0 else common
            maxbound=max(maxbound,bound)
            if bound>target:fails.append((ps,z,-1,Fraction(bound,target)))
    def go(ps,lo,m,aa,rr,k):
        if k==0:
            if m==aa==rr==0:evaluate(ps)
            return
        if m<k or aa<0 or rr<0 or aa>m-k or not rr<=aa<=2*rr:return
        for ix in range(lo,len(gs)):
            p=gs[ix];s,b,c=p[:3]
            if s>m-k+1:break
            if b<=aa and c<=rr:go(ps+(p,),ix,m-s,aa-b,rr-c,k-1)
    for p in fs:
        m,aa,rr=p[:3];go((p,),0,t-m,A-aa,R-rr,K-1)
    return count,Fraction(maxbound,target),fails

def main():
    literal_profile_check()
    bad=residuals()
    lo=int(sys.argv[2]) if len(sys.argv)>2 else 0
    hi=int(sys.argv[3]) if len(sys.argv)>3 else len(bad)
    assert 0<=lo<=hi<=len(bad)
    total=0;fails=[];mx=0
    for i,c in enumerate(bad[lo:hi],lo):
        n,b,f=check_profile(c);total+=n;mx=max(mx,b)
        if f:
            fails.append((c[:8],f))
            print('FAIL',i,c[:8],n,b,len(f),flush=True)
            print(f[:2],flush=True)
        if i%10==0:print('PROFILE',i,total,len(fails),flush=True)
    print('PROFILE TOTAL',lo,hi,total,len(fails),mx,flush=True)
    assert not fails

if __name__=='__main__':main()
