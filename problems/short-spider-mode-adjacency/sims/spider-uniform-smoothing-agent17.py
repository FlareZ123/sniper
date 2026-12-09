"""Exact diagnostics for the uniform length-two-leg smoothing theorem."""
from fractions import Fraction as F
from random import Random
from math import comb

def add(a,b):
    z=[0]*max(len(a),len(b))
    for i,x in enumerate(a): z[i]+=x
    for i,x in enumerate(b): z[i]+=x
    return trim(z)

def trim(a):
    while len(a)>1 and a[-1]==0: a.pop()
    return a

def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return trim(z)

def sh(a,k): return [0]*k+a if any(a) else [0]

def prod(ps):
    a=[1]
    for p in ps: a=mul(a,p)
    return a

H=[[1],[1,1],[1,2]]
for l in range(3,121): H.append(add(H[l-1],add(sh(H[l-2],1),sh(H[l-3],2))))
K=[[1],[1]]+[add(H[l-1],sh(H[l-2],1)) for l in range(2,121)]
J=[[0],[0]]+[sh(H[l-2],1) for l in range(2,121)]

def partitions(n,lo=1):
    if n==0: yield ()
    for i in range(lo,n+1):
        if i!=2:
            for t in partitions(n-i,i): yield (i,)+t

def core(ls):
    u=prod(H[l] for l in ls); k=prod(K[l] for l in ls); j=prod(J[l] for l in ls)
    p=add(u,sh(k,1)); S=sum(l**3 for l in ls)
    return u,k,j,p,S

def coef(a,i): return a[i] if 0<=i<len(a) else 0

def q(a,m,s):
    assert 0<=s<=m
    z=F(0); rr=F(1)
    for j,v in enumerate(a[:s+1]):
        z+=v*rr
        rr*=F(s-j,m-s+1+j)
    return z

def qcheck(a,A,m,s):
    d=len(a)-1
    assert 1<=s<=2*m//3
    q0,q1,q2=(q(a,m,t) for t in (s-1,s,s+1))
    assert q1>0
    bound=F((A+d)**2+d,(m-s)**2)+F(2*(A+2),s*(m-s))
    assert (q0+q2-2*q1)/q1<=bound, (a,A,m,s)
    if m>=24*(A+d+2)**2:
        rat=F((s+1)*(m-s+1),s*(m-s))*q1*q1/(q0*q2)
        assert rat>=1+F(1,4*m),(m,s,rat)

def main():
    rng=Random(1701284)
    local=0
    for l in range(1,121):
        assert len(H[l])-1==(2*l+1)//3
        assert len(K[l])-1==2*l//3
        for a in [H[l][::-1],K[l][::-1]]:
            for j in range(1,len(a)):
                assert j*a[j]<=14*l**3*a[j-1]; local+=1
        if l%3==1:
            s=(l+2)//3
            assert H[l][-1]==1 and K[l][-1]<=2*s*s
            assert s*K[l][-1]<=3*H[l][-2]
    cores=[t for n in range(23) for t in partitions(n)]
    cores += [tuple(rng.choice([1]+list(range(3,51))) for _ in range(rng.randrange(1,14))) for _ in range(300)]
    reverse_checks=0; small_h=0; joins=0; sampled=0; perturb=0
    for ix,ls in enumerate(cores):
        u,k,j,p,S=core(ls); r=1+sum(ls); d=len(p)-1
        assert d<=r
        T=len(u)-len(k); assert T==sum(l%3==1 for l in ls)
        pr=p[::-1]; ur=u[::-1]; kr=k[::-1]
        for z in range(1,d+1):
            assert z*p[z]<=r*p[z-1]
            if z>=2:
                assert z*pr[z]<=56*S*pr[z-1] or S==0, (ls,z)
                reverse_checks+=1
                ell=T-1; h=z-ell
                if T>=3 and 0<=h<T/2 and (T>=5 or h==0) and h<len(kr):
                    assert z*kr[h]<=36*S*coef(ur,z-1), (ls,z,h)
                    small_h+=1
                    joins+=h==0
        if ix%17==0:
            # Test the theorem at huge m without constructing the giant polynomial.
            m=320000*(S+1)**2; A=112*(S+1)
            for c,b in [(F(2),p),(F(1,2),pr)]:
                a=[F(v)/c**z for z,v in enumerate(b)]
                for s in {1,2,3,d+1,m//10,m//3,m//2,2*m//3}:
                    qcheck(a,A,m,s); sampled+=1
        if ix%11==0 and r<100:
            m=rng.randrange(1,13); base=[comb(m,z)*2**z for z in range(m+1)]
            c=mul(base,p); penalty=sh(j,m+1)
            for z in range(len(c)):
                assert 2**m*coef(penalty,z)<=c[z]; perturb+=1
    generic=0
    for _ in range(350):
        d=rng.randrange(1,11); A=rng.randrange(1,30)
        # Unbounded first jump, followed by bounded factorial ratios.
        a=[F(rng.randrange(1,100)), F(rng.randrange(1,100))*F(10)**rng.randrange(-9,10)]
        for z in range(2,d+1): a.append(a[-1]*F(A*rng.randrange(1,11),10*z))
        for m in (rng.randrange(6,250),24*(A+d+2)**2):
            for s in {1,2,2*m//3,m//3,rng.randrange(1,2*m//3+1)}:
                qcheck(a,A,m,s); generic+=1
    print('local ratios',local,'cores',len(cores),'reverse ratios',reverse_checks,
          'small-slack overlap',small_h,'new support joins',joins,
          'large-m samples',sampled,'penalty coefficients',perturb,
          'generic finite differences',generic,': PASS')

if __name__=='__main__': main()
