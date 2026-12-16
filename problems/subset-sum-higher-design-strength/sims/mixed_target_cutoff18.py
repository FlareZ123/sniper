"""All-target effective M=m/p cutoff and order screen for fixed p,k>2p."""
from math import comb, factorial
from fractions import Fraction as Q
from functools import lru_cache
from collections import Counter
from mixed_cutoff18 import H, least, add, falls, ceilq, poly as zpoly
from mixed_finite18 import orders

def raw_bound(k,d):return H(k+d-1,d)+(k+d-1)//d

def poly(p,k,eps,primitive):
    if not primitive:return zpoly(p,k,eps)
    a=k//p;b=k//(2*p);j=k//2
    T=falls(a,2);R=falls(a,1);out=[0]
    for i in range(1,a+1):
        add(out,T[i],(-1)**i*((k-p*i+p-1)//p))
    delta=-int(1<=j%p<(p+1)//2)
    for i in range(1,b+1):add(out,R[i],eps*(-1)**i*delta)
    while out[-1]==0:out.pop()
    return out

@lru_cache(None)
def error(p,k,primitive):
    a=k//p;j=k//2;fac=factorial(a)
    d0=(p+2)*(p if primitive else 1)
    z=[0,fac*raw_bound(k,d0)]
    for l in range(p,a+1,2):
        if least(l)<p:continue
        d=p*l
        for i in range(1,k//d+1):
            v=k-d*i
            val=Q(2*fac*2**i*H(v,1),factorial(i)*l**i)
            if i*d<=j:val+=Q(2*fac*(j-d*i),factorial(i)*l**i)
            if len(z)<=i+1:z.extend([0]*(i+2-len(z)))
            z[i+1]+=ceilq(val)
    return z

def cutoff(p,k,eps,primitive):
    x=poly(p,k,eps,primitive);D=len(x)-1;A=abs(x[-1]);lower=list(map(abs,x[:-1]));z=error(p,k,primitive)
    while z and not z[-1]:z=z[:-1]
    assert len(z)<=D,(p,k,eps,primitive,D,len(z)-1)
    add(lower,z)
    def passes(m):
        v=A
        for c in reversed(lower):v=v*m-c
        return v>0
    hi=1
    while not passes(hi):hi*=2
    lo=hi//2
    while hi-lo>1:
        m=(hi+lo)//2
        if passes(m):hi=m
        else:lo=m
    return hi

def analytic(p,a):
    M=max(a+1,p+2);b=a//2;c=a//p
    u=(a+1)//2;v=min(a-c,M//2);n=((p-2)*M+p-1)//p;w=min(b-c,n//2)
    return u>=2 and v>=5 and w>=4 and comb(M,u)>16*p*M*M and comb(M,v)>48*p*p*M**5 and comb(n,w)*(p-2)**4>6*p**6*n**4

def evalpoly(poly,m):
    v=0
    for c in reversed(poly):v=v*m+c
    return v

def admissible_order(p,k,eps,prim,m,fac,pol):
    M=m//p;a=k//p;b=a//2;c=a//p;n=M//p
    A=comb(2*M-1,a);B=comb(M-1,b);C=comb(2*n-1,c)
    if A>16*p*M*M*B and A>48*p*p*M**5*C and (prim or B>6*p*p*M**4*C):return False
    r=fac[1][0]
    d0=r*(p if prim else 1)
    err=raw_bound(k,d0)
    j=k//2
    for l in range(p,a+1,2):
        if M%l or least(l)<p:continue
        d=p*l;N=m//d
        for i in range(1,k//d+1):
            v=k-d*i
            err+=2*comb(2*N,i)*H(v,1)
            if i*d<=j:err+=2*comb(N,i)*(j-d*i)
    return abs(evalpoly(pol,M))<=factorial(a)*M*err

def run():
    total=Counter();maxM=0;maxm=0;out=[]
    for p in (3,5,7,11,13,17,19,23,29,31,37,41,43,47):
        pc=Counter()
        for a in range(2,200):
            if analytic(p,a):continue
            for k in range(p*a+(p*a)%2,p*(a+1),2):
                if k==2*p:continue
                for eps in [-1,1]:
                    for prim in (False,True):
                        M0=cutoff(p,k,eps,prim);maxM=max(maxM,M0);pc['profiles']+=1
                        pol=poly(p,k,eps,prim)
                        for m,fac in orders(p,k,M0):
                            pc['order_profiles']+=1
                            if not admissible_order(p,k,eps,prim,m,fac,pol):continue
                            pc['surviving_orders']+=1;maxm=max(maxm,m);out.append((p,k,eps,prim,m,fac))
        total.update(pc);print(p,dict(pc),'cumulative',dict(total),'maxM',maxM,'maxm',maxm,flush=True)
    print('total',dict(total),'maxM',maxM,'maxm',maxm,flush=True)
    assert total==Counter(profiles=27020,order_profiles=1819484,surviving_orders=738)
    return out
if __name__=='__main__':run()
