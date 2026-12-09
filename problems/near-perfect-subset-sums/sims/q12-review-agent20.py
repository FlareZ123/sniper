"""Agent20 independent exact arithmetic Q12 component review. Python standard library."""
from fractions import Fraction as F
from math import comb, gcd
from collections import Counter

def prime_factors(n):
    p=2
    while p*p<=n:
        if n%p==0:
            yield p
            while n%p==0: n//=p
        p+=1
    if n>1: yield n

def torsion_bound(N,q):
    z=1
    for p in prime_factors(q):
        while N%p==0: N//=p; z*=p
    return z

def plotkin_test(m,r,N):
    for w in range(r+1,m//2+1):
        D=m*(r+1-w)+w*w
        if D<=0: continue
        K=(comb(m,w)+N-1)//N
        if K*D>m*(r+1) or (m<3*(r+1) and K>2): return False
        b,u=divmod(K*w,m)
        if m*b*(b-1)+2*b*u>K*(K-1)*(w-r-1): return False
    return True

def overlap_test(m,r,N,q,t):
    if t==r: return gcd(N,q)==1
    common=list(prime_factors(gcd(N,q)))
    assert common
    e=2 if any(p!=3 for p in common) else 3
    D,s=r//2+1,m//2
    C=F(e*s*(m-s),m*(m-1))
    alpha=[F((D-d)*comb(m-2*d,r-d)*comb(m,s),N*comb(m-2*d,s-d)) for d in range(1,D)]
    beta=max([F(0)]+alpha[1:])
    return D-beta-C*max(F(0),alpha[0]-beta)<=(r-t)*(1+F(2*t,r+1))

def moment_test(m,r,N,q,t):
    if t!=r: return True
    for j in range(1,r):
        for p in prime_factors(m-j):
            if p>r and pow(-q,j,p)!=1:
                if N%(p*p)!=0 or p>comb(r+j-1,j-1): return False
    return True

def kraw(m,r,x):
    a,b=1,x
    for k in range(1,r): a,b=b,x*b-k*(m-k+1)*a
    return b

def noncentral():
    c=Counter(); last=[]
    for r in range(4,68):
        for m in range(2*r+2,71*r):
            c[0]+=1
            N=comb(m,r); q,t=divmod(m,r+1); T=torsion_bound(N,q)
            if (t+1)*N>(r+1)*T*comb(m,t): continue
            c[1]+=1
            if not plotkin_test(m,r,N): continue
            c[2]+=1
            if not overlap_test(m,r,N,q,t): continue
            c[3]+=1; c['sat' if t==r else 'nonsat']+=1
            if not moment_test(m,r,N,q,t): continue
            c[4]+=1; last.append((m,r,q,t,T))
            if N%2==0 and all(kraw(m,r,x)!=0 for x in range(-m,m+1,2)): continue
            c[5]+=1
    assert [c[i] for i in range(6)]==[156640,8459,3744,966,1,0],c
    assert c['sat']==965 and c['nonsat']==1
    assert last==[(245,7,30,5,3240)],last
    print('noncentral exact counts',dict(c),'last',last,flush=True)

def log_unit(x,k=40):
    assert 1<=x<=2
    t=(x-1)/(x+1)
    a=sum((2*t**(2*i+1)/(2*i+1) for i in range(k)),F(0))
    return a,a+2*t**(2*k+1)/((2*k+1)*(1-t*t))

def log_bounds(x):
    x=F(x); shift=0
    while x>2: x/=2; shift+=1
    while x<1: x*=2; shift-=1
    a,b=log_unit(x); l,h=log_unit(F(2))
    return (a+shift*l,b+shift*h) if shift>=0 else (a+shift*h,b+shift*l)

def positive(r,R):
    a,b=1,R
    for n in range(2,r+1):
        a,b=b,(R+n-1)*b-2*R*(n-1)*a
        if b<=0: return False
    return True

def cutoff():
    b=F(17,5); lam=F(583,100)
    Dlo=F(5,12)+log_bounds(F(12,17))[0]
    Dhi=F(5,12)+log_bounds(F(12,17))[1]
    assert Dlo>0
    Fhi=log_bounds(b)[1]+1+lam*Dhi
    Elo=71*log_bounds(71)[0]-70*log_bounds(70)[1]
    assert Elo-2*Fhi>F(1,100)
    assert (lam-3)**2>8
    term=F(1); e0=term
    for i in range(1,11): term/=i; e0+=term
    ehi=e0+term/F(11)*F(12,11)
    assert ehi<F(271829,100000)
    ehi=F(271829,100000)
    assert b*ehi<F(37,4)
    assert ehi**5*F(12,17)**12<F(1071,1000)**12
    assert F(4,70)+F(69,136)<F(3,5)
    assert F(4,5)*F(8,3)**4>23
    methods=Counter()
    for r in range(2,501):
        lo,hi=0,6*r
        assert positive(r,hi)
        while hi-lo>1:
            x=(lo+hi)//2
            if positive(r,x): hi=x
            else: lo=x
        R=hi; assert positive(r,R)
        u=r-1; M=71*r; N=comb(M,u)
        if M>=R*R+3: methods['R2']+=1
        elif 2*N>5*comb(R+u-1,u)**2: methods['ordinary']+=1
        elif 2*N*4**(2*u)*1000**(2*R)>5*37**(2*u)*1071**(2*R): methods['phase']+=1
        else: raise AssertionError((r,R))
    assert methods=={'R2':6,'ordinary':33,'phase':460}
    print('cutoff exact finite',dict(methods),'tail u>=500; log margin',float(Elo-2*Fhi),flush=True)

if __name__=='__main__':
    cutoff(); noncentral()
