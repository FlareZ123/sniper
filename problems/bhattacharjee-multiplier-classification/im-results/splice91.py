"""Exact arithmetic diagnostic for the splicing theorems (no external deps)."""
from math import gcd
from random import Random

def vp(x,p):
    assert x>0
    k=0
    while x%p==0:x//=p;k+=1
    return k

def units_interval(start,n,p,M):
    mod=p**M;cycles,rem=divmod(n,mod);z=(-1)**cycles
    for k in range(start%mod,start%mod+rem):
        if k%p:z=z*k%mod
    return z%mod

def ap(s,d,n,p,M):
    if n==0:return 0,1
    mod=p**M;t=(-s*pow(d,-1,p))%p
    k=0 if t>=n else (n-1-t)//p+1
    z=pow(d,n-k,mod)*units_interval(s*pow(d,-1,mod),n,p,M)%mod
    if not k:return 0,z
    v,u=ap((s+d*t)//p,d,k,p,M)
    return k+v,z*u%mod

def ratio(N,c,p,M,D=4,H=True):
    vn,un=ap(c,D,N,p,M);vd,ud=ap(D,D,N-int(H),p,M)
    return vn-vd,un*pow(ud,-1,p**M)%p**M

def Hnorm(N,c,p,L,M):
    v,u=ratio(N,c,p,M);assert v>=L
    return p**(v-L)*u%(p**M)

def log_norm(r,L,W,p,M):
    A=p**L*r;mod=p**M
    w=next(w for w in range(1,mod) if (w*w-(-2 if p%8==3 else 2))%mod==0)
    moments=[2,w,0,w if p%8==3 else -w,-2,-w,0,-w if p%8==3 else w]
    z=[0,0]
    for j in range(1,2*M+1):
        if moments[j%8]==0:continue
        t=vp(j,p);shift=W*(j-1)-2*t
        if shift>=M:continue
        hv=Hnorm(A*j,j,p,L,M-shift)
        coef=((-1)**(j+1)*p**shift*pow(4*(j//p**t)**2,-1,mod)*hv)%mod
        z[0]=(z[0]+coef*moments[j%8])%mod
        z[1]=(z[1]+coef*moments[j%8]*(-1)**j)%mod
    return z

def append(r,n,K,W=1):
    while K%2 or 3**(K-1)<=20*r+5:K+=1
    return r+n*3**K,K

def main():
    for n,v,u in [(2,0,1),(4,1,4),(10,0,4)]:
        for E in (0,2,4,20,50):
            assert ratio(3**E*n,1,3,2,H=False)==(v,u)
    assert ratio(6,3,3,2,H=False)==(0,1)
    assert ratio(26,1,3,2)==(3,4)
    assert ratio(78,3,3,2)==(4,4)
    assert ratio(130,5,3,2)==(3,7)
    assert ratio(130,1,3,2)==(3,2)
    for K in (8,10,20,50,100):
        r=26+2*3**K
        for L in (0,2,4,30):
            assert sorted(log_norm(r,L,1,3,5))==[54,162]
    r=26
    for K in range(8,81,6):
        r+=2*3**K
        assert sorted(log_norm(r,0,1,3,5))==[54,162]
    # Check explicitly constructed W>=2 seeds at the needed unit precision,
    # without computing modulus 3^(3W+2) or huge polynomial coefficients.
    for W in range(2,18):
        r=2;K=2
        for _ in range(3*W):r,K=append(r,4,K+2)
        r,K=append(r,10,K+2)
        for L in (0,2,8):
            assert ratio(3**L*r,1,3,2)==(L+3*W,5)
            assert r*pow(2,-1,9)%9==1
    rng=Random(91);tested=0
    for p,D in [(3,4),(3,8),(5,4),(7,4),(7,6),(11,4)]:
        for _ in range(100):
            N=rng.randrange(1,200);c=rng.randrange(1,2*D+1);M=rng.randrange(1,4)
            E=M
            while p**(E-M+1)<=D*N+c:E+=1
            S=p**E*rng.randrange(1,10)
            v,u=ratio(N,c,p,M,D)
            w,z=ratio(S,c,p,M,D,H=False)
            assert ratio(N+S,c,p,M,D)==(v+w,u*z%(p**M))
            tested+=1
    print("PASS",tested,"general exact splices, all finite seeds and unbounded-family diagnostics")
if __name__=="__main__":main()
