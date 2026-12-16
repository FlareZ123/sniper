#!/usr/bin/env python3
"""Independent OPTW element/spectrum/minimum eventual period checker."""
from math import gcd,lcm
import random


def ceildiv(a,b): return -((-a)//b)

def Q(a,h,d,k,r,t): return d*t+h*ceildiv(r+a*t,k)

def distance(a,h,d,k,s,m):
    p=max(0,-m,ceildiv(m-a*s,k-1),ceildiv(a*s-k*m,k-1))
    z=d*s+h*m
    return p+max(0,z,m,m-z)

def period_condition(a,h,d,k):
    if k==1 or h==1 or (k==h==2 and a%2==0): return 1
    b,s=divmod(d,h)
    v=ceildiv(2*a-1,k)-a+1
    plus=ceildiv(a+k*b,k-1)+s
    minus=ceildiv(a+k*(b+1),k-1)+max(0,h-1-b-s)
    return lcm(a,h*a+k*d) if s and v<=-b-1 and plus>max(h+1,minus) else a

def eventual(a,h,d,k,r,q):
    """Defined for all q by continuing the T>=1 formula periodically."""
    if k==1: return a*h+d
    if h==1: return d+ceildiv(a,k)
    P=k//gcd(a,k); R=P*d+h*a*P//k
    T=max(j+P*((q-Q(a,h,d,k,r,j))//R) for j in range(P))
    t=q-Q(a,h,d,k,r,T)
    m1=-ceildiv(d,h); m2=-(d//h)
    mstar=min((m2,m1),key=lambda m:distance(a,h,d,k,1,m))
    f=ceildiv(r+a,k)-r
    m=max(mstar,f,-((d+t)//h))
    return max(h+1,distance(a,h,d,k,1,m))

def formula(a,h,d,k,n):
    r=(n*pow(d,-1,a))%a; q=(n-r*d)//a
    if q<Q(a,h,d,k,r,0): return None
    if q>=Q(a,h,d,k,r,1): return eventual(a,h,d,k,r,q)
    if k==1: return 0
    L=ceildiv(r,k); U=min(r,q//h)
    if L<U:return h+1
    return 2 if k>=3 and L>=2 and L+2<=r<=k*L-2 else 0

def factorizations(g,n):
    if len(g)==1:
        if n%g[0]==0: yield (n//g[0],)
        return
    for z in range(n//g[-1]+1):
        for p in factorizations(g[:-1],n-z*g[-1]): yield p+(z,)

def bottleneck(points,dist):
    if not points:return None
    n=len(points); D=[10**18]*n; used=[False]*n; D[0]=0; answer=0
    for i in range(n):
        j=min((j for j in range(n) if not used[j]),key=D.__getitem__)
        used[j]=True; answer=max(answer,D[j])
        for k in range(n):
            if not used[k]: D[k]=min(D[k],dist(points[j],points[k]))
    return answer

def raw_c(a,h,d,k,n):
    g=[a]+[a*h+i*d for i in range(1,k+1)]
    fs=list(factorizations(g,n))
    return bottleneck(fs,lambda x,y:max(sum(max(a-b,0) for a,b in zip(x,y)),sum(max(b-a,0) for a,b in zip(x,y))))

def compressed(a,h,d,k,n):
    if k==1:return raw_c(a,h,d,k,n)
    r=n*pow(d,-1,a)%a; q=(n-r*d)//a
    states=[]; t=0
    while Q(a,h,d,k,r,t)<=q:
        w=r+a*t
        states.extend((t,y) for y in range(ceildiv(w,k),min(w,(q-d*t)//h)+1));t+=1
    if not states:return None
    if len(states)==1:
        _,y=states[0]
        return 2 if k>=3 and y>=2 and y+2<=r<=k*y-2 else 0
    def dist(x,y):
        if x>y:x,y=y,x
        if x[0]==y[0]:return (h+1)*(y[1]-x[1]) # sufficient within layer
        return distance(a,h,d,k,y[0]-x[0],y[1]-x[1])
    return bottleneck(states,dist)

def primitive_period(xs):
    # KMP border => exact shortest cyclic period.
    n=len(xs);pi=[0]*n
    for i in range(1,n):
        j=pi[i-1]
        while j and xs[i]!=xs[j]:j=pi[j-1]
        if xs[i]==xs[j]:j+=1
        pi[i]=j
    p=n-pi[-1]
    return p if n%p==0 else n

def closed_spectrum(a,h,d,k):
    if k==1:return {0,a*h+d}
    if h==1:return {0,2,d+ceildiv(a,k)}
    m1=-ceildiv(d,h);m2=-(d//h)
    mstar=min((m2,m1),key=lambda m:distance(a,h,d,k,1,m))
    u=ceildiv(a,k); v=ceildiv(2*a-1,k)-a+1
    result={0,h+1}|{max(h+1,distance(a,h,d,k,1,m)) for m in range(max(v,mstar),u+1)}
    if k>=3 and a>=k+2:result.add(2)
    return result

def main():
    import sys
    mode=sys.argv[1] if len(sys.argv)>1 else 'raw'
    checks=raws=specs=periods=nontrivial=0
    rng=random.Random(401214)
    if mode=='raw':
     for a in range(2,10):
      for h in range(1,5):
       for d in range(1,7):
        if gcd(a,d)!=1:continue
        for k in range(1,min(4,a)):
         for n in range(0, min(90,3*(a*h+k*d))+1):
          want=raw_c(a,h,d,k,n); got=formula(a,h,d,k,n)
          assert want==got,(a,h,d,k,n,want,got)
          raws+=1
    if mode=='compressed':
     for _ in range(5000):
      a=rng.randrange(2,21);h=rng.randrange(1,15);d=rng.randrange(1,24);k=rng.randrange(1,a)
      if gcd(a,d)!=1 or k==1:continue
      r=rng.randrange(a); q=rng.randrange(Q(a,h,d,k,r,0),Q(a,h,d,k,r,4)+1);n=a*q+d*r
      want=compressed(a,h,d,k,n);got=formula(a,h,d,k,n)
      assert want==got,(a,h,d,k,n,want,got)
      checks+=1
    if mode=='period':
     for a in range(2,16):
      for h in range(1,8):
       for d in range(1,8):
        if gcd(a,d)!=1:continue
        for k in range(1,a):
         expected=period_condition(a,h,d,k)
         if expected==lcm(a,a*h+k*d):nontrivial+=1
         p0=lcm(a,a*h+k*d)
         # Evaluate a full exact eventual period block.
         R=p0//a
         if p0>4000:continue
         block=[]
         for n in range(p0):
            r=(n*pow(d,-1,a))%a;q=(n-d*r)//a
            block.append(eventual(a,h,d,k,r,q))
         got=primitive_period(block)
         assert got==expected,(a,h,d,k,got,expected)
         periods+=1
         gotset=set(block)
         for r in range(a):
            for q in range(Q(a,h,d,k,r,0),Q(a,h,d,k,r,2)):
                gotset.add(formula(a,h,d,k,a*q+d*r))
         wantset=closed_spectrum(a,h,d,k)
         assert gotset==wantset,(a,h,d,k,gotset,wantset)
         specs+=1
    print(f'PASS raw factors {raws}; compressed MST {checks}; exact cyclic minimum period {periods}; spectra {specs}; full-period cases {nontrivial}')

if __name__=='__main__':main()
