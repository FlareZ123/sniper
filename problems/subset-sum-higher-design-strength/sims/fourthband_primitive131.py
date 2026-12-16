"""Exact fourth-band primitive certificates; only integer arithmetic.
Affine intervals cover all nonnegative integers on each progression.
"""
from itertools import product
from math import gcd,isqrt

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def ceil(a,b):return -((-a)//b)
def add(x,y):return x[0]+y[0],x[1]+y[1]
def mul(c,x):return c*x[0],c*x[1]
def sub(x,y):return add(x,mul(-1,y))
def const(b):return 0,b
def at(x,n):return x[0]*n+x[1]
def floorf(x,d):
    assert d>0 and x[0]%d==0,(x,d)
    return x[0]//d,x[1]//d
def ceilf(x,d):return mul(-1,floorf(mul(-1,x),d))
def restrict(I,x):
    if I is None:return None
    lo,hi=I;a,b=x
    if a>0:lo=max(lo,ceil(-b,a))
    elif a<0:hi=min(hi,b//(-a)) if hi is not None else b//(-a)
    elif b<0:return None
    return None if hi is not None and hi<lo else (lo,hi)
class Split(Exception):
    def __init__(self,n):self.n=n
def ge(x,y,I):
    good=restrict(I,sub(x,y))
    if good is None:return False
    if good==I:return True
    if good[0]>I[0]:raise Split(good[0])
    assert good[1] is not None
    raise Split(good[1]+1)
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

def raw(p,k,D,J,T,X,l):
    return tri(const(p),const(k),const(T),D,J,X,l,(0,0))[1]
def restrict_zero(F,I):
    try:a,b=F(I)
    except Split as e:
        assert I[0]<e.n and (I[1] is None or e.n<=I[1])
        yield from restrict_zero(F,(I[0],e.n-1));yield from restrict_zero(F,(e.n,I[1]));return
    if a==0:
        if b==0:yield I
    elif (-b)%a==0:
        n=-b//a
        if n>=I[0] and (I[1] is None or n<=I[1]):yield n,n

def cong(a,b,m):
    g=gcd(a,m)
    if b%g:return None
    a,b,m=a//g,b//g,m//g
    return (0,1) if m==1 else (b*pow(a,-1,m)%m,m)
def crt(u,v):
    if u is None or v is None:return None
    a,m=u;b,n=v;k=cong(m,b-a,n)
    if k is None:return None
    return (a+m*k[0])%(m*k[1]),m*k[1]
def align_p(u,lower):
    a,m=u;return a+m*ceil(lower-a,m),m

def coeff(h):
    return ((h-7)*(h*h-7*h+22)+16)//24,(h*h-9*h+24)//6

def exact_difference(p,r,T,D,J,c,d,X,Y,l,I):
    k=add(mul(4,p),r);s=sub(sub(p,const(2)),r);V=sub(sub(p,const(1)),T)
    def F(x):
        R=tri(p,k,T,D,J,x,l,I)
        P=tri(p,r,T,1,0,x,0,I)
        Q=tri(p,s,V,1,0,x,0,I)
        M=tri(p,add(p,r),T,3,1,x,l%3,I)
        return sub(add(add(R,mul(c,P)),mul(d,Q)),M)
    return sub(F(X),F(Y))

def small_mixed():
    total=admiss=0;seen=[0]*12;surv=[]
    tests=[(2,0,1),(2,2,0),(2,-1,0),(-1,-1,0),(-1,0,1),(0,2,1),(1,2,0),(0,-1,1),(1,-1,0),(2,3,0),(2,-2,0),(3,2,0)]
    for h,D in ((9,9),(15,3),(15,15)):
        c,d=coeff(h)
        K=3+3*D*(c+d)-D;A=3*D*d+D-12
        for high in (0,1):
            for P0,r0,T0,J in product(range(D),repeat=4):
                if gcd(P0,D)!=1 or (P0+r0)%3!=2 or J%3!=1:continue
                eS=D-J-(4*P0+r0-J)%D
                VT=sum((T0+a*P0-J)%D==0 for a in range(5-high))
                VT3=sum((T0+a*P0-1)%3==0 for a in range(2-high))
                for z in range(-1,3):
                    B=-6*D*d+D-3*D*VT3+3*D*z-3*eS+3*D*VT
                    u=crt((P0,D),cong(A,K*r0-B,K*D))
                    if u is None:continue
                    for delta in range(-4,5):
                        v=crt(u,cong(A+high*K,2*K*T0-B+K*delta,2*K*D));v=crt(v,(1,2))
                        if v is None:continue
                        lower=5 if h==9 else 7
                        p0,M=align_p(v,lower)
                        for b in range(12):
                            pp=p0+b*M;step=12*M;p=(step,pp)
                            assert (A*pp+B)%K==0 and A*step%K==0
                            r=(A*step//K,(A*pp+B)//K)
                            assert (r[1]+high*pp-delta)%2==0 and (r[0]+high*step)%2==0
                            T=((r[0]+high*step)//2,(r[1]+high*pp-delta)//2)
                            assert pp%D==P0 and r[1]%D==r0 and T[1]%D==T0
                            assert all(a%(12*D)==0 for a in (p[0],r[0],T[0]))
                            total+=1;I=(0,None)
                            for f in (sub(r,const(1)),sub(sub(p,const(2)),r),T,sub(sub(p,const(1)),T),sub(T,add(r,const(1))) if high else sub(r,T),sub(mul(h,p),add(mul(2,add(mul(4,p),r)),const(3)))):
                                I=restrict(I,f)
                            if I is None:continue
                            admiss+=1;Is=[I]
                            for it,(l,X,Y) in enumerate(tests):
                                if l%D in (0,1) and (X==l%D or Y==l%D):continue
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
    for p in (7,11,13,17):
        k=5*p-1;T=(p-1)//2
        for D in range(5,k+1,2):
            if D==5 or not good_D(D,p):continue
            for J in range(D):
                finite+=1
                if any(raw(p,k,D,J,T,X,l)!=raw(p,k,D,J,T,Y,l) for l,X,Y in tests):continue
                if any(len({raw(p,k,D,J,T,X,l) for X in range(p) if not (l in (0,1) and X==l)})!=1 for l in range(D)):continue
                surv.append((p,D,J))
    print('resonance finite:',finite,'final:',len(surv),surv[:20],flush=True);assert not surv
    total=0;seen=[0]*len(tests);surv=[]
    for D in (7,11,13):
        step=24*D
        for p0 in range(19,19+step):
            if p0%2==0 or gcd(p0,D)!=1:continue
            p=(step,p0);k=(5*step,5*p0-1);T=(step//2,(p0-1)//2)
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
    for _ in range(2500):
        p=rng.choice([5,7,11,13,17,19]);D=rng.choice([1,3,5,7,9,13,15]);J=rng.randrange(D)
        k=rng.randrange(1,5*p+1);T=rng.randrange(p);X=rng.randrange(-3,5);l=rng.randrange(D)
        direct=sum(1 for i in range(1,k+1) if i%p for j in range(k-i+1) if (i*X+j-T)%p==0 and (i*l+j-J)%D==0)
        assert raw(p,k,D,J,T,X,l)==direct;N+=1
    print('literal affine triangle audits:',N,flush=True)

if __name__=='__main__':
    literal_audits();small_mixed();resonance()
