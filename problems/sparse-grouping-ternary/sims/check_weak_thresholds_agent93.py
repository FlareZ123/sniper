"""Exact diagnostics for A93 uniform weak-avoidance threshold bounds."""
from fractions import Fraction as F
from itertools import accumulate
from random import Random

def sums(a):
    return [0]+list(accumulate(a))

def l1(a):
    s=sum(a); n=len(a)
    return F(sum(abs(n*x-s) for x in a),n*s)

def cdf(a):
    s=sum(a); n=len(a); p=sums(a)
    return F(max(abs(n*p[i]-i*s) for i in range(n+1)),n*s)

def cells(a,m):
    assert len(a)%m==0
    k=len(a)//m
    return [a[i*k:(i+1)*k] for i in range(m)]

def glue(a,m):
    n=len(a); k=n//m; L=m*k; r=n-L
    if not r: return
    x,y=a[:L],a[-L:]
    beta=max(cdf(x),cdf(y)); S=sum(a)
    a0=F(r,L)
    assert abs(sum(x)-sum(y))*(1-a0)<=2*beta*S
    assert abs(F(sum(x))-F(L,n)*S)<=beta*S/(1-a0)
    assert cdf(a)<=beta*(1+1/(1-a0))
    if 2*r<=L:
        assert l1(a)<=12*max(l1(x),l1(y))

def exact_cells(a,m):
    cs=cells(a,m); b=[sum(c) for c in cs]; S=sum(b)
    assert cdf(a)<=l1(b)/2+F(max(b),S)*max(map(cdf,cs))

def local_chunks(a,m):
    n=len(a)
    assert m<=n<=3*m
    step=m//2
    starts=list(range(0,n-m+1,step))
    if starts[-1]!=n-m: starts.append(n-m)
    q=len(starts)
    assert q<=7
    assert all(v-u<=step for u,v in zip(starts,starts[1:]))
    beta=max(l1(a[h:h+m]) for h in starts)
    assert l1(a)<=2*q*(1+4*q)*beta

def child_surrogate(a,m):
    n=len(a); ell,r=divmod(n,m)
    lens=[ell+1]*r+[ell]*(m-r)
    ends=sums(lens); P=sums(a)
    for u in range(m):
        for v in range(u+1,m+1):
            lo,hi=ends[u],ends[v]; M=hi-lo; S=P[hi]-P[lo]
            k,t=divmod(M,m)
            assert m<=k<=ell+1
            L=m*k; tail=P[hi]-P[lo+L]
            w=[P[lo+(i+1)*k]-P[lo+i*k] for i in range(m)]
            child=[P[ends[j+1]]-P[ends[j]] for j in range(u,v)]
            err=sum(abs(F(x)-F(lens[j],M)*S) for j,x in zip(range(u,v),child))
            cross=F()
            for i,wi in enumerate(w):
                l=lo+i*k; r0=l+k
                inside=[x for x in ends[u+1:v] if l<x<r0]
                assert len(inside)<=1
                if inside:
                    cross+=2*abs(F(P[inside[0]]-P[l])-F(inside[0]-l,k)*wi)
            coarse=sum(abs(F(x)-F(sum(w),m)) for x in w)
            tail_err=abs(F(tail)-F(t,M)*S)
            assert err<=cross+coarse+2*tail_err
            if t: assert lo+L>=ends[v-1]

def mean(x,w,l,r):
    return F(sum(x[i]*w[i] for i in range(l,r)),sum(w[l:r]))

def relative_bmo(x,w):
    n=len(x); alpha=F()
    for l in range(n):
        for r in range(l+1,n+1):
            mu=mean(x,w,l,r)
            alpha=max(alpha,sum(w[i]*abs(x[i]-mu) for i in range(l,r))/(sum(w[l:r])*mu))
    if not 0<alpha<=F(1,100): return 0
    count=[0]*n
    def stopped(l,r):
        root=mean(x,w,l,r)
        out=[]
        def visit(a,b):
            mu=mean(x,w,a,b)
            if abs(mu-root)>2*alpha*root:
                assert 1-9*alpha<=mu/root<=1+9*alpha
                out.append((a,b)); return
            if b-a>1:
                mid=(a+b)//2
                visit(a,mid); visit(mid,b)
        if r-l>1:
            mid=(l+r)//2
            visit(l,mid); visit(mid,r)
        assert 2*sum(sum(w[a:b]) for a,b in out)<=sum(w[l:r])
        for a,b in out:
            for i in range(a,b): count[i]+=1
            stopped(a,b)
    stopped(0,n)
    mu=mean(x,w,0,n)
    for i,t in enumerate(count):
        assert abs(F(x[i])/mu-1)<=9*alpha*(t+1)*(1+9*alpha)**t
    for t in range(max(count)+1):
        assert 2**t*sum(w[i] for i in range(n) if count[i]>=t)<=sum(w)
    var=sum(w[i]*(F(x[i])/mu-1)**2 for i in range(n))/sum(w)
    assert var<=2025*alpha**2
    return sum(count)

def radix_array(B,D,A,C):
    a=[1]
    for _ in range(D):
        a=[x*(C*C if d%2 else A*A) for x in a for d in range(B)]
    return a

def kth_floor(n,k):
    lo,hi=0,1
    while hi**k<=n: hi*=2
    while hi-lo>1:
        mid=(lo+hi)//2
        if mid**k<=n: lo=mid
        else: hi=mid
    return lo

def main():
    rng=Random(931215)
    rounding=0; surrogate=0; stops=0; rchecks=0
    for m in range(2,13):
        for n in range(m,3*m+1):
            local_chunks([rng.randint(1,1000) for _ in range(n)],m); rounding+=1
        for k in range(1,2*m+1):
            a=[rng.randint(1,1000) for _ in range(m*k)]
            exact_cells(a,m); rounding+=1
            for r in range(1,m):
                glue(a+[rng.randint(1,1000) for _ in range(r)],m); rounding+=1
    for m in range(3,10):
        for _ in range(12):
            n=m**3+rng.randrange(0,3*m)
            a=[rng.randint(1,1000) for _ in range(n)]
            child_surrogate(a,m); surrogate+=1
            glue(a,m)
    for n in (12,23,32,63,64):
        for _ in range(4):
            w=[rng.randint(1,2) for _ in range(n)]
            x=[10000+10*((i+1).bit_length()-1)+rng.randint(0,2) for i in range(n)]
            stops+=relative_bmo(x,w)
    assert stops>0
    for m in range(2,11):
        B=m+2+(m%2==0)
        eta=F(1,5); A=1500; C=A+1
        q=F(C*C,A*A); s=q-1
        assert s<=eta/100
        assert q**3*(1+12*s)/(1-12*s*q**3)<1+eta
        for D in (1,2,3):
            a=radix_array(B,D,A,C); P=sums(a); n=len(a)
            assert cdf(a)<=3*s
            for _ in range(350):
                z=rng.randint(1,m); k=rng.randint(1,n//z); h=rng.randint(0,n-z*k)
                b=[P[h+(j+1)*k]-P[h+j*k] for j in range(z)]
                assert F(max(b),min(b))<1+eta
                rchecks+=1
    for exp in (64,72,100,200,500):
        e=F(1,2**exp); m=2**exp; B=6*m+3
        t=kth_floor(2**(exp-2),6); v=B//(t+1); p=F(v,B)
        assert 2*t**6<1/e and 1<=v<=B-2
        assert F(1,2*(t+1))<=p<=F(1,t+1)
        rho=(1-p+p*t)**2/(1-p+p*t*t)
        assert rho<=F(16,t) and rho**12<=e
    assert F(17,8)*(F(2,10**6)+F(1,3)+F(2,1000))<1
    assert 1013*(4+4*10**6)**2<2*10**16
    assert F(1,10000000000)*(4+4*10**6)<=F(1,100)
    assert F(109,100)**2/2<F(3,5)
    print(f"PASS rounding/glue={rounding}, surrogate={surrogate}, stopped memberships={stops}, radix groups={rchecks}, rare-digit cases=5")
if __name__=="__main__":
    main()
