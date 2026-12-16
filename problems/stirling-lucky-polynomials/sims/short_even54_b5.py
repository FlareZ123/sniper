#!/usr/bin/env python3
"""Scalar mixed short-even certificate using repeated-long-type coupling.
Prototype, B fixed; exact integer arithmetic. See accompanying proof.
"""
from functools import lru_cache as cache
from math import comb, factorial as fac, prod
from collections import Counter
from itertools import product
import sys,time
B=int(sys.argv[1]) if len(sys.argv)>1 else 5
HMAX=int(sys.argv[2]) if len(sys.argv)>2 else 47*B
assert B>=5

def C(n,k):return comb(n,k) if 0<=k<=n else 0
@cache(None)
def beta(S,b):
    if b==0:return 1
    if S==0:return 0
    return sum(comb(b,j)*2**(j//2)*beta(S-1,b-j) for j in range(b+1))
@cache(None)
def caps(k,z):
    if z>k or z<1:return 0
    m=k-z; A=fac(z)*fac(m)*2**m
    if m>z:A=min(A,max(2*z*fac(k-1),fac(z)*fac(m+1)))
    return min(A,fac(k))
@cache(None)
def rmax():
    r=2*B
    while prod(range(r+1,r+B+1))*beta(2*r,B)>fac(B)*fac(r):r+=1
    return r
@cache(None)
def F(C0):
    # Return numerator/denominator for max beta(2R+C)/2^R.
    bestn=0;bestd=1
    for R in range(max(1,(4*B-C0+1)//2+2)):
        n=beta(max(0,2*R+C0),B);d=1<<R
        if n*bestd>bestn*d:bestn,bestd=n,d
    return bestn,bestd
@cache(None)
def max_mask(h,d,r,z,j,k):
    """Maximum over 0<=V<=h-d after relaxing k to upper budget.
    j = J-Q, repeated long surplus. If k exceeds O, relax V upward
    to max(0,k-t), which is <=h-d when t>=3 and d>=1.
    """
    m=k-z
    if j<0 or j>m:return 0
    t=h+d-r; vmax=h-d; vlo=max(0,k-t)
    assert vlo<=vmax
    # max C(t+V-z-j,m-j)*k!*2^j/V!, exact monotone ratio
    def peak(s):
        lo,hi=vlo,vmax
        while lo<hi:
            v=(lo+hi)//2
            # ratio f(v+1)/f(v) <=1 iff numerator <= denominator
            if t+v-k+1+s<=(t+v-k+1)*(v+1):hi=v
            else:lo=v+1
        v=lo
        return C(t+v-k+s,s)*fac(k)//fac(v)
    return min(peak(m),peak(m-j)*(1<<j))
@cache(None)
def balfac(s,q):
    if q==0:return 1 if s==0 else 0
    a,b=divmod(s,q);return fac(a)**(q-b)*fac(a+1)**b
@cache(None)
def rank_unit(t,z,x,y,sel):
    """Sum rank choices times unit permutations, before long multiplicity W."""
    root_units=t-B-x
    if root_units<0:return 0
    ans=0
    for s in range(min(B-y,z-root_units)+1):
        nu=z-root_units-s
        if nu<0:continue
        den=fac(nu)*balfac(s,sel)
        if den:ans+=C(B-y,s)*(fac(z)//den)
    return ans
@cache(None)
def scalar_rank(t,z,A0,adj,sel):
    ans=0
    for x in range(max(0,A0-B),min(A0-adj,t-B-1)+1):
        y=max(0,A0-x-sel)
        if y>B-sel:continue
        ans=max(ans,rank_unit(t,z,x,y,sel))
    return ans
@cache(None)
def groups(n,even,b):
    ans=[]
    def rec(s,nr,br,used,count,loss,den):
        if s==0:
            ans.append((b-br,used,count,loss,den));return
        for q in range(min(nr,br//s)+1):
            rec(s-1,nr-q,br-s*q,used+q,count*C(nr,q),loss+q*((s+even)//2),den*fac(s)**q)
    rec(b,n,b,0,1,0,1)
    return ans
@cache(None)
def types(K,J,term,t):
    n0=K-J-(term==0);n1=J-(term==1)
    if min(n0,n1)<0:return ()
    ans=Counter()
    for s0,k0,nc0,l0,d0 in groups(n0,0,B):
        for s1,k1,nc1,l1,d1 in groups(n1,1,B-s0):
            sT=B-s0-s1
            if sT<0 or (term==-1 and sT):continue
            sel=k0+k1+bool(sT)
            if K+B-sel>t:continue
            lT=(sT+term)//2 if term>=0 else 0
            den=d0*d1*fac(sT);w=fac(B)*2**(l0+l1+lT)//den
            assert fac(B)*2**(l0+l1+lT)%den==0
            # At least one real adjacency removed for selected even-final runs.
            # Augmented first cluster can cause an exception only if no real root
            # remains; the mandatory first root excludes that case.
            adj=k1+(term==1 and sT>0)
            ans[(int(sT>0),w,adj,sel)]+=nc0*nc1
    return tuple((de,w,adj,sel,n) for (de,w,adj,sel),n in ans.items())

@cache(None)
def coarse_joint(h,d,r,A0,K):
    t=h+d-r;k0=h+1-d;k1=h+2-d;zlo=max(1,t-B-A0)
    Q0=C(K+B-2,B);Q1=C(K+B-2,B-1);Q=Q0+Q1;target=fac(h)
    for z in range(zlo,k1+1):
        nu=max(0,z-t+A0-B)
        div=max(fac(nu),balfac(max(0,z-t+B+max(0,A0-B)),B+1))
        base=[caps(k,z)//div for k in (k0,k1)]
        mask=[max_mask(h,d,r,z,0,k) for k in (k0,k1)]
        if max(min(Q*base[0],mask[0]),min(Q0*base[0],mask[0])+min(Q1*base[1],mask[1]))<=target:continue
        rr=[min(2**B*fac(z),fac(z)*C(k-1,z-1))//div for k in (k0,k1)]
        for j in range(k1-z+1):
            W=fac(j+1)
            b=[min(base[de],rr[de]*W) if j<=k0+de-z else 0 for de in (0,1)]
            m=[max_mask(h,d,r,z,j,k) for k in (k0,k1)]
            if max(min(Q*b[0],m[0]),min(Q0*b[0],m[0])+min(Q1*b[1],m[1]))>target:return False
    return True

def check_scalar(h,d,a,u,L,R,A,K):
    r=a+u;t=h+d-r;g=int(a==1 and L==1);D=1 if g else fac(a+1)//(L+1)
    scale=fac(B)*D*2**R;ef=prod(range(u+1,u+B+1))*fac(h+d-B-u);target=scale*fac(h)
    A0=A-g;le=2*R-A;zlo=max(1,t-B-A0);k0=h+1-d;k1=h+2-d
    best=0;worst=None
    for J in range(min(K,le)+1):
      for term in (-1,0,1):
        ts=types(K,J,term,t)
        if not ts:continue
        even=ef*sum(w*n for de,w,adj,sel,n in ts)
        if even<=target:continue
        for z in range(zlo,k1+1):
          cc=[];v=[0,0]
          for de,w,adj,sel,n in ts:
            k=k0+de
            if z>k or z<max(1,t-B-A0+adj):continue
            nu=max(0,z-t+A0-sel)
            unitdiv=max(fac(nu),balfac(max(0,z-t+B+max(0,A0-B)),sel+1))
            odd=caps(k,z)//unitdiv
            even_s=ef*w
            base=min(even_s,scale*odd)
            v[de]+=n*base
            cc.append((de,n,base,adj,sel,unitdiv))
          # New joint mask alone, with j=0 maximizing the unrestricted mask.
          for de in (0,1):
            v[de]=min(v[de],scale*max_mask(h,d,r,z,0,k0+de))
          if sum(v)<=target:continue
          # Compute per-set rank bound once and factor out W=(j+1)!.
          dd=[]
          for de,n,base,adj,sel,unitdiv in cc:
            k=k0+de
            rr=scalar_rank(t,z,A0,adj,sel)
            zz=fac(z)*C(k-1,z-1)//unitdiv
            dd.append((de,n,base,scale*min(rr,zz)))
          for j in range(k1-z+1):
            W=fac(j+1);v=[0,0]
            for de,n,base,rr in dd:
                if j<=k0+de-z:v[de]+=n*min(base,rr*W)
            for de in (0,1):
                v[de]=min(v[de],scale*max_mask(h,d,r,z,j,k0+de))
            x=sum(v)
            if x>best:best=x;worst=(J,term,z,j)
            if x>target:return False,(best,target),worst
    return True,(best,target),worst

def scan():
    rlim=rmax();print('B',B,'HMAX',HMAX,'RLIM',rlim,flush=True)
    pre=cnt=0;bad=[];t0=time.time()
    # A35 covers h>=47B; A14 p<=23; d<=B after terminal singleton stripping.
    for d in range(1,B+1):
      for h in range(12,HMAX):
        for a in range(rlim):
          for u in range(rlim-a):
            r=a+u;t=h+d-r
            if t<B+1:continue
            # Even skeleton and unrestricted joint mask.
            if fac(h+d)<=fac(h)*fac(r):continue
            if max_mask(h,d,r,0,0,h+1-d)+max_mask(h,d,r,0,0,h+2-d)<=fac(h):continue
            ef=prod(range(u+1,u+B+1))*fac(h+d-B-u)
            for L in range(a+1):
                g=int(a==1 and L==1);D=1 if g else fac(a+1)//(L+1)
                C0=2*r-2*d+2-L-g
                fn,fd=F(C0)
                if ef*fn<=D*fac(B)*fd*fac(h):pre+=1;continue
                for R in range((t+g)//2+1):
                    # Full orbit rank R0 >= R-g.
                    if fac(h+d)<=fac(h)*fac(r)*2**max(0,R-g):continue
                    S=max(0,2*R+C0)
                    den=D*fac(B)*2**R*fac(h)
                    if ef*beta(S,B)<=den:continue
                    for A in range(max(R,g),min(2*R,t+g-1)+1):
                      for K in range(2,min(t,(2*h-t)//2+1,A+C0,t+g-A)+1):
                        k0=h+1-d;k1=h+2-d
                        if C(K+B-2,B)*fac(k0)+C(K+B-2,B-1)*fac(k1)<=fac(h):continue
                        if C(min(B,t-B)+K-1,min(B,t-B))*fac(k1)<=fac(h):continue
                        if ef*beta(K+min(K,2*R-A),B)<=den:continue
                        if coarse_joint(h,d,r,A-g,K):continue
                        cnt+=1;ok,val,w=check_scalar(h,d,a,u,L,R,A,K)
                        if not ok:bad.append((h,d,a,u,L,R,A,K,w));
        if h%10==0 or h==12:print('SCAN',d,h,pre,cnt,len(bad),'sec',round(time.time()-t0,1),flush=True)
      print('D_DONE',d,pre,cnt,len(bad),flush=True)
    print('TOTAL',pre,cnt,len(bad),'sec',round(time.time()-t0,1),flush=True)
    open('/tmp/bad54_'+str(B)+'.txt','w').write('\n'.join(map(repr,bad)))
    print('FIRST BAD',bad[:20],flush=True)
    return bad
if __name__=='__main__':scan()
