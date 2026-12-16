"""Exact rank obstruction in the third band; no unbounded prime search.
See third-band-rank-agent131.md. Python 3 standard library only.
"""
from itertools import product
from math import gcd,isqrt

DS=(3,5,7,9,11)
CUTOFF=37

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def ceil(a,b):return -((-a)//b)
def raw(p,k,D,J,T,x,l=2):
    z=0
    for a in range(-4*max(1,-x)-1,4*max(1,x)+2):
        s=T+a*p
        if x==0:
            if s<0:continue
            lo,hi=1,k-s
        elif x==1:
            if s>k:continue
            lo,hi=1,s
        elif x>=2:lo,hi=max(1,ceil(s-k,x-1)),s//x
        else:lo,hi=max(1,ceil(-s,-x)),(k-s)//(1-x)
        if lo>hi:continue
        d=gcd(l-x,D)
        if (J-s)%d:continue
        m=D//d
        b=0 if m==1 else ((J-s)//d*pow((l-x)//d,-1,m))%m
        z+=(hi-b)//m-(lo-1-b)//m
        for i in range(p,k+1,p):
            if lo<=i<=hi and i%m==b:z-=1
    return z

def literal(p,k,D,J,T,x,l):
    return sum(1 for i in range(1,k+1) if i%p for j in range(k-i+1)
               if (i*x+j-T)%p==0 and (i*l+j-J)%D==0)

# Affine functions A*n+B as pairs. Intervals have integral endpoints,
# None is +infinity. Every comparison is exact; no floating point.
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
    """Intersect I with x(n)>=0."""
    if I is None:return None
    lo,hi=I;a,b=x
    if a>0:lo=max(lo,ceil(-b,a))
    elif a<0:hi=min(hi,b//(-a)) if hi is not None else b//(-a)
    elif b<0:return None
    if hi is not None and hi<lo:return None
    return lo,hi

def valid_domain(p,r,T,n0):
    k=add(mul(3,p),r);I=(0,None)
    for x in (sub(r,const(1)),sub(p,r),T,sub(sub(p,const(1)),T),
              sub(k,add(T,mul(n0-1,p))),sub(sub(add(T,mul(n0,p)),const(1)),k)):
        I=restrict(I,x)
    return I

class Split(Exception):
    def __init__(self,n):self.n=n

def ge(x,y,I):
    """Decide x>=y on I, or split at an exact integer sign transition."""
    lo,hi=I;z=sub(x,y)
    good=restrict(I,z)
    if good is None:return False
    if good==I:return True
    if good[0]>lo:raise Split(good[0])
    assert good[1] is not None
    raise Split(good[1]+1)

def raw_affine(p,r,D,J,T,x,l,I):
    k=add(mul(3,p),r);z=const(0)
    for a in range(-4*max(1,-x)-1,4*max(1,x)+2):
        s=add(T,mul(a,p))
        if x==0:
            if not ge(s,const(0),I):continue
            lo,hi=const(1),sub(k,s)
        elif x==1:
            if not ge(k,s,I):continue
            lo,hi=const(1),s
        elif x>=2:
            u=ceilf(sub(s,k),x-1);lo=u if ge(u,const(1),I) else const(1)
            hi=floorf(s,x)
        else:
            u=ceilf(mul(-1,s),-x);lo=u if ge(u,const(1),I) else const(1)
            hi=floorf(sub(k,s),1-x)
        if not ge(hi,lo,I):continue
        d=gcd(l-x,D);assert s[0]%D==0
        if (J-s[1])%d:continue
        m=D//d
        b=0 if m==1 else ((J-s[1])//d*pow((l-x)//d,-1,m))%m
        z=add(z,sub(floorf(sub(hi,const(b)),m),floorf(sub(lo,const(1+b)),m)))
        for a1 in range(1,5):
            i=mul(a1,p);assert i[0]%m==0
            if i[1]%m==b and ge(i,lo,I) and ge(hi,i,I):z=sub(z,const(1))
    return z

def pieces(p,r,D,J,T,x,l,I):
    try:yield I,raw_affine(p,r,D,J,T,x,l,I)
    except Split as e:
        assert I[0]<e.n and (I[1] is None or e.n<=I[1])
        yield from pieces(p,r,D,J,T,x,l,(I[0],e.n-1))
        yield from pieces(p,r,D,J,T,x,l,(e.n,I[1]))

def retain_multiple(p,r,D,J,T,x,l,I):
    for I1,f in pieces(p,r,D,J,T,x,l,I):
        # For any complete l in C_D, one fixed unit-i residue gives
        # at most four j-compatible lifts for D>=5, and <=4 for D=3.
        for c in range(4):
            z=sub(f,mul(c,p));a,b=z
            if a==0:
                if b==0:yield I1
            elif (-b)%a==0:
                n=-b//a
                if n>=I1[0] and (I1[1] is None or n<=I1[1]):yield n,n

def endpoint_offsets(D,P0,r0,T0,J,n0):
    e0=e1=S=0;inv2=pow(2,-1,D)
    for u in range(n0):
        s=(T0+u*P0)%D;L=(3*P0+r0-s)%D
        j0=(J-s)*inv2%D;j1=(J-s)%D
        e0+=D*(1<=j0<=L)-L
        e1+=D*(1<=j1<=s)-s
    for v in range(1,n0):
        for u in range(n0-v):
            S+=((2*v+u)*P0+T0-J)%D==0
    return e0,e1,S

def unbounded():
    # p=p0+period*n; period makes every endpoint-derived r,T slope
    # divisible by 12D, supporting integer floor of affine expressions
    # at x=-3,-2,-1,2,3,4. All residues in D and p parity fixed.
    candidates=0;parameter_ranges=0;seen=[0]*8;remaining=[]
    tests=[(2,2),(-1,2),(3,2),(-2,2),(4,2),(-3,2),(2,3),(-1,3)]
    for D in DS:
        for n0 in (3,4,5):
            period=12*n0*D
            for P0 in range(D):
                if gcd(P0,D)!=1:continue
                for r0,T0,J in product(range(D),repeat=3):
                    if D%3==0 and (r0%3!=2 or J%3!=1):continue
                    e0,e1,S=endpoint_offsets(D,P0,r0,T0,J,n0)
                    maxa=3 if D==3 else 1
                    for a,b in product(range(1,maxa+1),repeat=2):
                        rc=D*(a+b)-3*n0; rb=-e0-e1+2*D*S
                        tc=D*b-n0*(n0-1)//2;tb=-e1+D*S
                        for p0 in range(CUTOFF+(P0-CUTOFF)%D,CUTOFF+period,D):
                            if p0%2==0:continue
                            rr=rc*p0+rb;tt=tc*p0+tb
                            if (rr-n0*r0)%(n0*D) or (tt-n0*T0)%(n0*D):continue
                            candidates+=1
                            p=(period,p0);r=(rc*period//n0,rr//n0);T=(tc*period//n0,tt//n0)
                            I=valid_domain(p,r,T,n0)
                            if I is None:continue
                            parameter_ranges+=1
                            n=I[0];pp=at(p,n);kk=3*pp+at(r,n);t=at(T,n)
                            assert raw(pp,kk,D,J,t,0)==a*pp
                            assert raw(pp,kk,D,J,t,1)==b*pp
                            Is=[I]
                            for u,(x,l) in enumerate(tests):
                                if l>=D:continue
                                Is=[o for I1 in Is for o in retain_multiple(p,r,D,J,T,x,l,I1)]
                                seen[u]+=len(Is)
                                if not Is:break
                            if Is:remaining.append((D,J,p,r,T,Is))
    print('affine residue families:',candidates,'admissible ranges:',parameter_ranges,'remaining after tests:',seen,'final:',len(remaining),flush=True)
    if remaining:print(remaining[:30],flush=True)
    assert not remaining

def small():
    profiles=endpoint_survivors=diagonal_survivors=0;last=[]
    for p in range(5,CUTOFF,2):
        if not prime(p):continue
        for D in DS:
            if any(D%q==0 for q in range(p,D+1) if prime(q)):continue
            for r in range(1,p+1):
                k=3*p+r
                if D%3==0 and r%3!=2:continue
                for T,J in product(range(p),range(D)):
                    if D%3==0 and J%3!=1:continue
                    profiles+=1
                    if raw(p,k,D,J,T,0)%p or raw(p,k,D,J,T,1)%p:continue
                    endpoint_survivors+=1
                    if raw(p,k,D,J,T,2)%p or raw(p,k,D,J,T,-1)%p:continue
                    diagonal_survivors+=1
                    if any(raw(p,k,D,J,T,x,l)%p for l in range(2,D) for x in range(p)):continue
                    last.append((p,D,r,T,J))
    print('small profiles:',profiles,endpoint_survivors,diagonal_survivors,'final:',len(last),flush=True)
    if last:print(last,flush=True)
    assert not last

def audits():
    import random
    rng=random.Random(131);N=0
    for _ in range(1000):
        p=rng.choice([5,7,11,13,17,19]);D=rng.choice(DS);k=3*p+rng.randrange(1,p+1)
        T=rng.randrange(p);J=rng.randrange(D);x=rng.randrange(-3,5);l=rng.randrange(2,D)
        assert raw(p,k,D,J,T,x,l)==literal(p,k,D,J,T,x,l)
        N+=1
    print('literal audits:',N,flush=True)

if __name__=='__main__':
    audits();small();unbounded()
