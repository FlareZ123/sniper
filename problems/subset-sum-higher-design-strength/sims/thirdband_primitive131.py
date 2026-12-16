"""Unbounded affine certificates for third-band primitive active direction.
Imports the exact affine integer interval operations from thirdband_rank131.py.
"""
from math import gcd,isqrt
from itertools import product
from thirdband_rank131 import (add,mul,sub,const,at,floorf,ceilf,restrict,ge,Split,raw,prime)

def tri(p,k,T,D,J,X,l,I):
    z=const(0)
    for a in range(-4*max(1,-X)-1,4*max(1,X)+2):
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
        for a1 in range(1,5):
            i=mul(a1,p);assert i[0]%mod==0
            if i[1]%mod==b and ge(i,lo,I) and ge(hi,i,I):z=sub(z,const(1))
    return z

def mid(p,k,T,D,J,I):
    # Active and complementary slope 1/2, represented by i+2j.
    z=const(0)
    for a in range(-2,10):
        s=add(mul(2,T),mul(a,p));assert s[0]%D==0 and s[0]%2==0
        if (s[1]-2*J)%D:continue
        q=sub(mul(2,k),s);hi=s if ge(q,s,I) else q
        if not ge(hi,const(1),I):continue
        z=add(z,floorf(add(hi,const(s[1]%2)),2))
        for a1 in range(1,5):
            i=mul(a1,p);assert i[0]%2==0
            if i[1]%2==s[1]%2 and ge(hi,i,I):z=sub(z,const(1))
    return z

def restrict_zero(F,I):
    try:
        a,b=F(I)
    except Split as e:
        assert I[0]<e.n and (I[1] is None or e.n<=I[1])
        yield from restrict_zero(F,(I[0],e.n-1));yield from restrict_zero(F,(e.n,I[1]));return
    if a==0:
        if b==0:yield I
    elif (-b)%a==0:
        n=-b//a
        if n>=I[0] and (I[1] is None or n<=I[1]):yield n,n

def cong(a,b,m):
    """a*x=b mod m -> unique residue modulo m/gcd(a,m), or None."""
    g=gcd(a,m)
    if b%g:return None
    a,b,m=a//g,b//g,m//g
    return (0,1) if m==1 else (b*pow(a,-1,m)%m,m)

def crt(u,v):
    if u is None or v is None:return None
    a,m=u;b,n=v
    k=cong(m,b-a,n)
    if k is None:return None
    return (a+m*k[0])%(m*k[1]),m*k[1]

def align_p(u,lower):
    a,m=u
    return a+m*ceil((lower-a),m),m

def ceil(a,b):return -((-a)//b)

def exact_difference(p,r,T,D,J,c,d,X,Y,l,I):
    k=add(mul(3,p),r);s=sub(sub(p,const(2)),r);V=sub(sub(p,const(1)),T)
    def F(x):
        R=tri(p,k,T,D,J,x,l,I)
        P=tri(p,r,T,1,0,x,0,I)
        Q=tri(p,s,V,1,0,x,0,I)
        M=tri(p,r,T,3,1,x,l%3,I)
        return sub(sub(sub(R,mul(c,P)),mul(d,Q)),M)
    return sub(F(X),F(Y))

def small_mixed():
    total=admiss=0;seen=[0]*12;surv=[]
    tests=[(2,0,1),(2,2,0),(2,-1,0),(-1,-1,0),(-1,0,1),(0,2,1),(1,2,0),(0,-1,1),(1,-1,0),(2,3,0),(2,-2,0),(3,2,0)]
    for h,D in ((9,9),(15,3),(15,15)):
        c=(h*h-9*h+24)//6;d=(h-5)//2
        K=D*(3*(c+d)+1)-3;A=9+3*D*d
        for high in (0,1):
            for P0,r0,T0,J in product(range(D),repeat=4):
                if gcd(P0,D)!=1 or r0%3!=2 or J%3!=1:continue
                eS=D-J-(3*P0+r0-J)%D
                VT=sum((T0+a*P0-J)%D==0 for a in range(3 if high else 4))
                delta3=int(not high and T0%3==1)
                for z in range(2 if high else 3):
                    B=3*eS-3*D*VT-D*(6*d+1-3*delta3+3*z)
                    u=crt((P0,D),cong(A,K*r0-B,K*D))
                    if u is None:continue
                    for delta in range(-3,4):
                        v=crt(u,cong(A+high*K,2*K*T0-B+K*delta,2*K*D))
                        v=crt(v,(1,2))
                        if v is None:continue
                        lower=5 if h==9 else 7
                        p0,M=align_p(v,lower)
                        # Period refinement by 12 makes all raw floor slopes integral,
                        # including division by 2,3,4 and complementary divisors.
                        for b in range(12):
                            pp=p0+b*M;step=12*M
                            p=(step,pp)
                            assert (A*pp+B)%K==0 and A*step%K==0
                            r=(A*step//K,(A*pp+B)//K)
                            assert (r[1]+high*pp-delta)%2==0 and (r[0]+high*step)%2==0
                            T=((r[0]+high*step)//2,(r[1]+high*pp-delta)//2)
                            assert pp%D==P0 and r[1]%D==r0 and T[1]%D==T0
                            assert all(a%(12*D)==0 for a in (p[0],r[0],T[0]))
                            total+=1
                            I=(0,None)
                            for f in (sub(r,const(1)),sub(sub(p,const(2)),r),T,sub(sub(p,const(1)),T),sub(T,add(r,const(1))) if high else sub(r,T)):
                                I=restrict(I,f)
                            if I is None:continue
                            admiss+=1;Is=[I]
                            for it,(l,X,Y) in enumerate(tests):
                                if l%D in (0,1):
                                    hole=l%D
                                    # l=3 mod D=3 is incomplete, but X=2,Y=0 would hit hole.
                                    if X==hole or Y==hole:continue
                                Is=[o for I1 in Is for o in restrict_zero(lambda i:exact_difference(p,r,T,D,J,c,d,X,Y,l,i),I1)]
                                seen[it]+=len(Is)
                                if not Is:break
                            if Is:surv.append((h,D,J,p,r,T,Is))
    print('small mixed affine:',total,'admissible:',admiss,'survivors by test:',seen,'final:',len(surv),flush=True)
    if surv:print(surv[:100],flush=True)
    assert not surv

def good_D(D,p):
    if D%3==0:return False
    n=D
    for q in range(5,p,2):
        if prime(q):
            while n%q==0:n//=q
    return n==1

def resonance():
    finite=0;surv=[]
    tests=[(2,2,0),(2,1,0),(-1,-1,0),(-1,1,0),(2,-1,0),(-1,2,0),(2,3,0),(-1,-2,0),(0,2,1),(1,2,0)]
    for p in (7,11,13):
        k=4*p-1;T=(p-1)//2
        for D in range(5,k+1,2):
            if not good_D(D,p):continue
            for J in range(D):
                finite+=1
                if any(raw(p,k,D,J,T,X,l)!=raw(p,k,D,J,T,Y,l) for l,X,Y in tests):continue
                if any(len({raw(p,k,D,J,T,X,l) for X in range(p) if not (l in (0,1) and X==l)})!=1 for l in range(D)):continue
                surv.append((p,D,J))
    print('resonance finite:',finite,'final:',len(surv),surv[:20],flush=True);assert not surv
    total=0;seen=[0]*len(tests);surv=[]
    for D in (5,7,11):
        step=24*D
        for p0 in range(17,17+step):
            if p0%2==0 or gcd(p0,D)!=1:continue
            p=(step,p0);k=(4*step,4*p0-1);T=(step//2,(p0-1)//2)
            for J in range(D):
                total+=1;Is=[(0,None)]
                for it,(l,X,Y) in enumerate(tests):
                    Is=[o for I1 in Is for o in restrict_zero(lambda i:sub(tri(p,k,T,D,J,X,l,i),tri(p,k,T,D,J,Y,l,i)),I1)]
                    seen[it]+=len(Is)
                    if not Is:break
                if Is:surv.append((D,J,p,Is))
    print('resonance affine:',total,'survivors by test:',seen,'final:',len(surv),flush=True)
    if surv:print(surv[:100],flush=True)
    assert not surv

def literal_audits():
    import random
    rng=random.Random(131);N=0
    for _ in range(1500):
        p=rng.choice([5,7,11,13,17,19]);D=rng.choice([1,3,5,7,9,15]);J=rng.randrange(D)
        k=rng.randrange(1,4*p+1);T=rng.randrange(p);X=rng.randrange(-3,5);l=rng.randrange(D)
        direct=sum(1 for i in range(1,k+1) if i%p for j in range(k-i+1) if (i*X+j-T)%p==0 and (i*l+j-J)%D==0)
        assert tri(const(p),const(k),const(T),D,J,X,l,(0,0))[1]==direct
        directmid=sum(1 for i in range(1,k+1) if i%p for j in range(k-i+1) if (i+2*j-2*T)%p==0 and (i+2*j-2*J)%D==0)
        assert mid(const(p),const(k),const(T),D,J,(0,0))[1]==directmid
        N+=2
    print('literal affine triangle audits:',N,flush=True)

if __name__=='__main__':
    literal_audits();small_mixed();resonance()
