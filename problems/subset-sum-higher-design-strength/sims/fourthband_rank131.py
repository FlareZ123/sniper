"""Fourth-band projected rank congruence, finite and exact affine certificates.
No upper bound on the prime in the affine part.
"""
from itertools import product
from math import gcd
from thirdband_rank131 import (add,mul,sub,const,at,floorf,ceilf,restrict,ge,Split,prime,ceil)
from thirdband_primitive131 import (cong,crt,align_p,restrict_zero)

DS=(3,5,7,9,11,13,15,17,19)
CUTOFF=23

def tri(p,k,T,D,J,X,l,I):
    z=const(0)
    for a in range(-5*max(1,-X)-1,5*max(1,X)+2):
        s=add(T,mul(a,p))
        if X==0:
            if not ge(s,const(0),I):continue
            lo,hi=const(1),sub(k,s)
        elif X==1:
            if not ge(k,s,I):continue
            lo,hi=const(1),s
        elif X>=2:
            u=ceilf(sub(s,k),X-1);lo=u if ge(u,const(1),I) else const(1)
            hi=floorf(s,X)
        else:
            u=ceilf(mul(-1,s),-X);lo=u if ge(u,const(1),I) else const(1)
            hi=floorf(sub(k,s),1-X)
        if not ge(hi,lo,I):continue
        d=gcd(l-X,D);assert s[0]%D==0
        if (J-s[1])%d:continue
        mod=D//d
        b=0 if mod==1 else ((J-s[1])//d*pow((l-X)//d,-1,mod))%mod
        z=add(z,sub(floorf(sub(hi,const(b)),mod),floorf(sub(lo,const(1+b)),mod)))
        for a1 in range(1,6):
            i=mul(a1,p);assert i[0]%mod==0
            if i[1]%mod==b and ge(i,lo,I) and ge(hi,i,I):z=sub(z,const(1))
    return z

def raw(p,k,D,J,T,x,l=2):return tri(const(p),const(k),const(T),D,J,x,l,(0,0))[1]

def endpoints(D,P0,r0,T0,J,n0):
    e0=e1=S=0;inv2=pow(2,-1,D)
    for u in range(n0):
        s=(T0+u*P0)%D;L=(4*P0+r0-s)%D
        j0=(J-s)*inv2%D;j1=(J-s)%D
        e0+=D*(1<=j0<=L)-L
        e1+=D*(1<=j1<=s)-s
    for v in range(1,n0):
        for u in range(n0-v):
            S+=((2*v+u)*P0+T0-J)%D==0
    return e0,e1,S

def valid(p,r,T,n0):
    k=add(mul(4,p),r);I=(0,None)
    for f in (sub(r,const(1)),sub(p,r),T,sub(sub(p,const(1)),T),sub(k,add(T,mul(n0-1,p))),sub(sub(add(T,mul(n0,p)),const(1)),k)):
        I=restrict(I,f)
    return I

def possible_D(D,p):return all(D%q for q in range(p,D+1) if prime(q))

def small():
    profiles=0;seen=[0,0];survivors=[]
    for p in range(5,CUTOFF,2):
        if not prime(p):continue
        for D in DS:
            if not possible_D(D,p):continue
            for r in range(1,p+1):
                k=4*p+r
                if D%3==0 and k%3!=2:continue
                for T,J in product(range(p),range(D)):
                    if D%3==0 and J%3!=1:continue
                    profiles+=1
                    n0=(k-T)//p+1
                    e0,e1,S=endpoints(D,p%D,r%D,T%D,J,n0)
                    Z=n0*T+n0*(n0-1)//2*p
                    u0=(n0*k-Z+e0)//D-S;u1=(Z+e1)//D-S
                    if u0%p or u1%p:continue
                    assert u0==raw(p,k,D,J,T,0) and u1==raw(p,k,D,J,T,1)
                    seen[0]+=1
                    if raw(p,k,D,J,T,2)%p or raw(p,k,D,J,T,-1)%p:continue
                    seen[1]+=1
                    if all(raw(p,k,D,J,T,x,l)%p==0 for x in range(p) for l in range(2,D)):
                        survivors.append((p,D,r,T,J))
    print('finite profiles:',profiles,'survivors:',seen,'final:',survivors,flush=True)
    assert not survivors

def unbounded(ds=DS):
    nall=admiss=0;seen=[0]*8;surv=[]
    tests=[(2,2),(-1,2),(3,2),(-2,2),(4,2),(-3,2),(2,3),(-1,3)]
    for D in ds:
        for n0 in (4,5,6):
            for P0 in range(D):
                if gcd(P0,D)!=1:continue
                for r0,T0,J in product(range(D),repeat=3):
                    if D%3==0 and ((4*P0+r0)%3!=2 or J%3!=1):continue
                    e0,e1,S=endpoints(D,P0,r0,T0,J,n0)
                    rb=-e0-e1+2*D*S;tb=-e1+D*S
                    maxa=4 if D==3 else 2
                    for a,b in product(range(1,maxa+1),repeat=2):
                        rc=D*(a+b)-4*n0;tc=D*b-n0*(n0-1)//2
                        u=crt((P0,D),cong(rc,n0*r0-rb,n0*D))
                        u=crt(u,cong(tc,n0*T0-tb,n0*D));u=crt(u,(1,2))
                        if u is None:continue
                        p0,M=align_p(u,CUTOFF)
                        for b0 in range(12):
                            pp=p0+b0*M;step=12*M;p=(step,pp)
                            assert (rc*pp+rb)%n0==0 and (tc*pp+tb)%n0==0
                            assert rc*step%n0==0 and tc*step%n0==0
                            r=(rc*step//n0,(rc*pp+rb)//n0);T=(tc*step//n0,(tc*pp+tb)//n0)
                            assert pp%D==P0 and r[1]%D==r0 and T[1]%D==T0
                            assert all(s%(12*D)==0 for s in (p[0],r[0],T[0]))
                            nall+=1;I=valid(p,r,T,n0)
                            if I is None:continue
                            admiss+=1;kk=add(mul(4,p),r);lo=I[0]
                            assert raw(at(p,lo),at(kk,lo),D,J,at(T,lo),0)==a*at(p,lo)
                            assert raw(at(p,lo),at(kk,lo),D,J,at(T,lo),1)==b*at(p,lo)
                            Is=[I]
                            for u0,(x,l) in enumerate(tests):
                                if l>=D:continue
                                Is=[o for I1 in Is for n1 in range(5) for o in restrict_zero(lambda i:sub(tri(p,kk,T,D,J,x,l,i),mul(n1,p)),I1)]
                                seen[u0]+=len(Is)
                                if not Is:break
                            if Is:surv.append((D,J,p,r,T,Is))
        print('D done:',D,'families:',nall,'admissible:',admiss,'survivors:',len(surv),flush=True)
    print('affine families:',nall,'admissible:',admiss,'tests:',seen,'final:',len(surv),flush=True)
    if surv:print(surv[:100],flush=True)
    assert not surv

def audits():
    import random
    rng=random.Random(131);N=0
    for _ in range(1000):
        p=rng.choice([5,7,11,13,17,19]);D=rng.choice(DS);k=4*p+rng.randrange(1,p+1)
        T=rng.randrange(p);J=rng.randrange(D);x=rng.randrange(-3,5);l=rng.randrange(2,D)
        z=sum(1 for i in range(1,k+1) if i%p for j in range(k-i+1) if (i*x+j-T)%p==0 and (i*l+j-J)%D==0)
        assert raw(p,k,D,J,T,x,l)==z;N+=1
    print('literal audits:',N,flush=True)
if __name__=='__main__':
    import sys
    if len(sys.argv)>1:unbounded(tuple(map(int,sys.argv[1:])))
    else:audits();small();unbounded()
