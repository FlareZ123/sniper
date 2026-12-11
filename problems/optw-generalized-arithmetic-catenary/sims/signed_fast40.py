#!/usr/bin/env python3
"""Exact signed-step generalized arithmetic catenary formula, Agent 40."""
from math import gcd,lcm
from check_period40 import ceildiv,distance,raw_c,bottleneck


def valid(a,h,b,k):
    g,rho=divmod(a,k)
    return (2<=k<a and h>0 and b>0 and gcd(a,b)==1 and b<h*g
            and not(rho==0 and b==h*g-1))


def qlayer(a,h,b,k,r,l): return h*ceildiv(r+a*l,k)-b*l


def T_max(a,h,b,k,r,q):
    P=k//gcd(a,k);R=h*a*P//k-b*P
    return max(j+P*((q-qlayer(a,h,b,k,r,j))//R) for j in range(P))


def argmin_clamp(fun,p,q,left,right):
    """Min over integer interval for convex unrounded function, minimum p/q."""
    assert left<=right and q>0
    return min(fun(min(right,max(left,x))) for x in (p//q,ceildiv(p,q)))


def signed_cost(a,h,b,k,r,q,details=False):
    assert valid(a,h,b,k)
    g,rho=divmod(a,k);delta=h*g-b
    if q<qlayer(a,h,b,k,r,0):return None
    T=T_max(a,h,b,k,r,q)
    assert T>=0 and qlayer(a,h,b,k,r,T)<=q<qlayer(a,h,b,k,r,T+1)
    L=lambda l:ceildiv(r+a*l,k)
    U=lambda l:min(r+a*l,(q+b*l)//h)
    if T==0:
        y=L(0)
        if y<U(0):return h+1
        return 2 if k>=3 and y>=2 and y+2<=r<=k*y-2 else 0
    # High-threshold computation, exact for N>=h+1.
    D=lambda m:distance(a,h,-b,k,1,m)
    p,den=(a,k) if h==1 or a*(h-1)<=b*k else (b,h-1)
    def E(l):return argmin_clamp(D,p,den,L(l+1)-U(l),U(l+1)-L(l))
    C_hi=max(h+1,E(0),E(T-1))
    C0=D(g)
    if C0>h:return C_hi
    # Low-threshold computation in x=y-g*l coordinates.
    AA=a-g; BB=h*a-b
    xmin=L(0)
    cross=(q-h*r)//BB
    xmax=max(U(l)-g*l for l in {min(T,max(0,cross)),min(T,max(0,cross+1))})
    if xmin==xmax:return C0
    A=lambda x:max(0,ceildiv(x-r,AA))
    def B(x):
        f=(q-h*x)//delta
        return min(f,(k*x-r)//rho) if rho else f
    K=min(B(xmin)-A(xmin+1),B(xmax-1)-A(xmax))
    if K<1:return C_hi
    # G(s,1) = ceil((rho*s+k)/(k-1)) + max(0,delta*s-h,g*s-1,(g-delta)*s+h-1).
    # Its unrounded minimum on [1,K] occurs at an endpoint or a pairwise breakpoint.
    G=lambda s:distance(a,h,-b,k,s,g*s-1)
    lines=[(0,0),(delta,-h),(g,-1),(g-delta,h-1)]
    candidates={1,K}
    for i,(m1,c1) in enumerate(lines):
        for m2,c2 in lines[i+1:]:
            if m1!=m2:
                x=(c2-c1)//(m1-m2)
                candidates|={max(1,min(K,x)),max(1,min(K,x+1))}
    C_lo=max(C0,min(G(s) for s in candidates))
    if details:return C_lo,C_hi,C0,xmin,xmax,K
    return C_lo if C_lo<=h else C_hi


def q_period_bound(a,h,b,k):
    # Explicit onset: both endpoint bottlenecks have entered periodic form.
    g,rho=divmod(a,k);delta=h*g-b;AA=a-g;BB=h*a-b
    P=k//gcd(a,k);R=h*a*P//k-b*P
    Kbar=1+(2*h-1)//delta
    L=max(2,k-1,Kbar+1)
    return BB*L+h*(a-1),lcm(R,BB)


def signed_spectrum(a,h,b,k):
    q0,P=q_period_bound(a,h,b,k)
    return {signed_cost(a,h,b,k,r,q) for r in range(a)
            for q in range(qlayer(a,h,b,k,r,0),q0+P)}


def signed_formula(a,h,b,k,n):
    r=(-n*pow(b,-1,a))%a;q=(n+r*b)//a
    states=[]; t=0
    while qlayer(a,h,b,k,r,t)<=q:
        w=r+a*t
        states.extend((t,y) for y in range(ceildiv(w,k),min(w,(q+b*t)//h)+1));t+=1
    if not states:return None
    if len(states)==1:
        _,y=states[0]
        return 2 if k>=3 and y>=2 and y+2<=r<=k*y-2 else 0
    def dist(x,y):
        if x>y:x,y=y,x
        if x[0]==y[0]:return (h+1)*(y[1]-x[1])
        return distance(a,h,-b,k,y[0]-x[0],y[1]-x[1])
    return bottleneck(states,dist)


def main():
 import sys,random
 rng=random.Random(401240)
 mode=sys.argv[1] if len(sys.argv)>1 else 'raw'
 nr=nc=nl=0
 if mode=='raw':
  for a in range(3,10):
   for h in range(1,7):
    for k in range(2,min(a,5)):
     for b in range(1,h*(a//k)):
      if not valid(a,h,b,k):continue
      for n in range(0, min(90,3*(a*h-b))+1):
       r=(-n*pow(b,-1,a))%a;q=(n+r*b)//a
       v=signed_cost(a,h,b,k,r,q);w=raw_c(a,h,-b,k,n)
       assert v==w,(a,h,b,k,n,r,q,v,w)
       nr+=1
 if mode=='compressed':
  for _ in range(20000):
    a=rng.randrange(3,36);h=rng.randrange(1,100);k=rng.randrange(2,a)
    g=a//k
    if h*g<=1:continue
    b=rng.randrange(1,h*g)
    if not valid(a,h,b,k):continue
    r=rng.randrange(a);q=rng.randrange(qlayer(a,h,b,k,r,0),qlayer(a,h,b,k,r,5)+1)
    n=a*q-b*r
    v=signed_cost(a,h,b,k,r,q);w=signed_formula(a,h,b,k,n)
    assert v==w,(a,h,b,k,n,r,q,v,w,signed_cost(a,h,b,k,r,q,True))
    nc+=1
    nl+=v is not None and 2<=v<=h and T_max(a,h,b,k,r,q)>=1
 if mode=='period':
  for _ in range(30000):
    a=rng.randrange(3,100);h=rng.randrange(1,1000);k=rng.randrange(2,a);g=a//k
    if h*g<=1:continue
    b=rng.randrange(1,h*g)
    if not valid(a,h,b,k):continue
    r=rng.randrange(a);q0,P=q_period_bound(a,h,b,k);q=q0+rng.choice([0,1,rng.randrange(0,P+1),rng.randrange(0,100*P+1)])
    v=signed_cost(a,h,b,k,r,q);w=signed_cost(a,h,b,k,r,q+P)
    assert v==w,(a,h,b,k,r,q,q0,P,v,w)
    nc+=1
 print('PASS raw',nr,'compressed/period',nc,'low threshold cases',nl,flush=True)
if __name__=='__main__':main()
