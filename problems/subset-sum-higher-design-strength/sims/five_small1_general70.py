"""Quotient-one digit lifting with elementary foreign component and F=5,25."""
from functools import lru_cache
from five_small1_elem70 import solve,ispow
from five_lift_exact70 import isp5
from math import gcd
from review_mixed_three70 import mu
from orderfive70 import divisors

@lru_cache(None)
def raw(f,d,s,c,ell,z,h,ce,eps):
    arr=[0]*d;T=2*ell+1+10*z;B=5*s+c;v=f*d;LB=max(0,B-5*v);inv=pow(2,-1,d) if d>1 else 0
    for u0 in (1,2,3,4,6,7,8,9):
        for A in range((T-v*ce*u0)%(10*f),2*B+1,10*f):
            if eps:
                UB=min(5*v,B,A,2*B-A)
                if UB<=LB:continue
                count=(UB*h-1-v*u0)//(10*v)-(LB*h-1-v*u0)//(10*v)
            else:
                if A<=0:continue
                UB=min(10*v,2*B,2*B-A)
                if UB<=2*LB:continue
                count=(UB*h-1-2*v*u0)//(20*v)-(2*LB*h-1-2*v*u0)//(20*v)
            if count:arr[((A*h-1)*inv)%d]+=count
    return tuple(arr)

def powerres(M):
    r=5%M;seen=set()
    while r not in seen:
        seen.add(r);yield r;r=5*r%M

@lru_cache(None)
def vector(F,p,c,ell,z,h,ce,eps):
    P=raw(1,1,0,c,ell,z,h,ce,eps)[0]
    pure=sum(f*raw(f,1,1,c,ell,z,h,ce,eps)[0] for f in divisors(F) if f>1)
    mix=[0]*p
    for f in divisors(F):
        v=raw(f,p,1,c,ell,z,h,ce,eps)
        for j,w in enumerate(v):mix[j]+=f*w
    return P,pure,tuple(mix)

def allcoef(F,p,c,ell,z,h,pat):
    P0,pure0,mix0=vector(F,p,c,ell,z,h,5,1);N0=sum(mix0);a0=N0 if pat==-2 else 0 if pat==-1 else mix0[pat]
    out=[]
    for ce in (1,3,7,9):
        P,pure,mix=vector(F,p,c,ell,z,h,ce,1);N=sum(mix);a=N if pat==-2 else 0 if pat==-1 else mix[pat]
        dp=P-P0
        out.append((a-a0-F*dp,dp+pure-pure0-(N-N0)))
    return out

def cmp(F,p,c,ell,z,h,pat):
    B=5+c;T=2*ell+1+10*z;ans=0
    for A in range(T%(2*F),2*B,2*F):
        if A<=0:continue
        j=(A*h-1)//2
        high=B*h-1-j
        count=sum(mu(d)*(high//d) for d in divisors(5*p))
        w=p*(pat==-2 or (pat>=0 and j%p==pat))-1
        ans+=count*w*(4 if (A-T)%(10*F)==0 else -1)
    return ans

def outer(F,p,ell,z,h,pat):
    P0,pure0,mix0=vector(F,p,5,ell,z,h,0,0);P1,pure1,mix1=vector(F,p,5,ell,z,h,2,0)
    N0=sum(mix0);N1=sum(mix1);a0=N0 if pat==-2 else 0 if pat==-1 else mix0[pat];a1=N1 if pat==-2 else 0 if pat==-1 else mix1[pat]
    return 4*(p-1)*(-(F*p-2)*(P0-P1)+pure0-pure1+p*(a0-a1)-N0+N1)-cmp(F,p,5,ell,z,h,pat)

def main():
    bad=[];checks=0
    for F,ps in ((5,(7,11,13,17,19,23,29,31,37,41,43,47,53,59)),(25,(7,11,13,17,19))):
        for p in ps:
            M=10*F*p;cnt=0;bb=[]
            for c in range(1,5):
                for ell in range(5):
                    for z in range(F):
                        for r in powerres(M):
                            for pat in range(-2,p):
                                v0=allcoef(F,p,c,ell,z,r,pat);v1=allcoef(F,p,c,ell,z,r+M,pat)
                                a=[(x,u-x) for (x,y),(u,v) in zip(v0,v1)];b=[(y,v-y) for (x,y),(u,v) in zip(v0,v1)]
                                rr=solve(p,r,M,a,b);cnt+=1
                                if rr:bb.append((F,p,c,ell,z,r,pat,rr))
            print(F,p,cnt,'bad',len(bb),bb[:5],flush=True);checks+=cnt;bad+=bb
            vector.cache_clear();raw.cache_clear()
    print('FINAL',checks,len(bad),bad[:100],flush=True)
    assert not bad
    oo=[];ct=0
    for p in (7,11,13):
        F=5;M=10*F*p
        for ell in (0,1,3,4):
            for z in range(F):
                for pat in range(-2,p):
                    for r in powerres(M):
                        a=outer(F,p,ell,z,r,pat);v=outer(F,p,ell,z,r+M,pat)-a;ct+=1
                        if v==0:
                            if a==0:oo.append(('ident',p,ell,z,pat,r))
                        elif a%v==0 and isp5(r-10*F*p*(a//v)):oo.append(('root',p,ell,z,pat,r-10*F*p*(a//v)))
    print('OUTER',ct,len(oo),oo[:50],flush=True)
    assert not oo
if __name__=='__main__':main()
