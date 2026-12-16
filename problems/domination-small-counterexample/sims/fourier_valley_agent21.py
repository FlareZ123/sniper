"""Exact dyadic Fourier certificate for a 43,600-vertex domination valley.
All arithmetic affecting the certificate is integer, including root enclosure.
No reliance on floating-point FFT or asymptotic approximation.
"""
from math import comb,isqrt
from functools import reduce
from time import monotonic

BITS=256
S=1<<BITS
L=4096
K=64
m,b,A,ell=32,14,1392,2
B=m*b;E=2*b*A;n=(ell+1)*A+B+E
ranks=(22566,22580,22674)
H0=A+B+128
# Complex dyadic balls: (real numerator, imaginary numerator, l1 radius numerator).
# The actual complex number differs in l1 norm by at most radius/S.
ZERO=(0,0,0);ONE=(S,0,0)
def ceildiv(a,b):return -((-a)//b)
def add(a,b):return a[0]+b[0],a[1]+b[1],a[2]+b[2]
def mul(a,b):
    x,y,r=a;u,v,s=b
    return ((x*u-y*v)//S,(x*v+y*u)//S,
            ceildiv((abs(x)+abs(y))*s+(abs(u)+abs(v))*r+r*s,S)+2)
def scale(a,p,q=1):
    assert q>0
    return a[0]*p//q,a[1]*p//q,ceildiv(a[2]*abs(p),q)+2

def power(a,k):
    assert k>=0
    out=ONE
    while k:
        if k&1:out=mul(out,a)
        k//=2
        if k:a=mul(a,a)
    return out

def matmul(a,b):
    bt=list(zip(*b));out=[]
    for row in a:
        orow=[]
        for col in bt:
            x=y=r=0
            # Round each complex product only once after summing exact numerators.
            for (p,q,e),(u,v,f) in zip(row,col):
                x+=p*u-q*v;y+=p*v+q*u
                r+=(abs(p)+abs(q))*f+(abs(u)+abs(v))*e+e*f
            orow.append((x//S,y//S,ceildiv(r,S)+2))
        out.append(orow)
    return out

def matpow(a,k):
    t=len(a);out=[[ONE if i==j else ZERO for j in range(t)] for i in range(t)]
    while k:
        if k&1:out=matmul(out,a)
        k//=2
        if k:a=matmul(a,a)
    return out

def root():
    # cos(pi/2)=0. 10 halvings give cos(2*pi/4096).
    # All floors are downward, and total cos error <=2/S because
    # the half-angle sqrt((1+x)/2) is 1/2-Lipschitz for x>=0.
    c=0
    for _ in range(10):c=isqrt((S*(S+c))//2)
    # sin>=4/L by concavity on [0,pi/2]. Computing sin from the
    # approximate cosine incurs <= L/S + 1/S error.
    s=isqrt(S*S-c*c)
    return c,s,L+4

def phi(z):
    # Evaluate P(z)/2^(E+ell*A+B) via direct positive-polynomial
    # transfer, not division by complex values near zeros.
    h=scale(add(ONE,z),1,2)
    zpow=[ONE];hpow=[ONE]
    for i in range(ell+2*b):
        zpow.append(mul(zpow[-1],z));hpow.append(mul(hpow[-1],h))
    base=mul(z,hpow[ell+2*b]);mat0=[];mat1=[]
    for k in range(b+1):
        row0=[];row1=[]
        for j in range(b+1):
            v=ell+k+j
            g=add(base,scale(mul(zpow[v],hpow[2*b-k-j]),1,1<<v))
            bj=scale(zpow[b-j],comb(b,j),1<<b)
            q=mul(power(g,43),bj);row0.append(q);row1.append(mul(q,g))
        mat0.append(row0);mat1.append(row1)
    # A_i=43,44,43,44,..., so total 16 pairs.
    P=matpow(matmul(mat0,mat1),16)
    return reduce(add,(P[i][i] for i in range(b+1)),ZERO)

def check():
    assert (n,A,B,E)==(43600,1392,448,38976)
    assert A==m*(43+44)//2 and m%2==0
    # At zero the normalized total is <3, established by its ball.
    t=phi(ONE);assert t[0]+t[2]<3*S
    print('normalized total interval ppb',t[0]*10**9//S,(t[0]+t[2])*10**9//S,flush=True)
    # Large forced-incidence patterns have total normalized weight
    # <=2^(A-H0)<=2^-128. Remaining patterns have >=E-H0 free bits.
    assert H0-A>=128
    F=E-H0
    # For |k|>=65, exp(-9 F k^2/(2L^2)) <= 2^-40 (e>2, pi>3).
    assert 9*F*(K+1)**2>=40*2*L*L
    # Normalized omitted-frequency sum / L <= 3*2^-40+2^-128.
    # Bound alias tails at distance L from the target ranks.
    mu0=A+B+(E+ell*A)//2
    for j in ranks:
        dist=L-max(abs(j-(mu0-B)),abs(j-(mu0+H0//2)))
        assert dist>0 and 2*dist*dist>=128*n
    # Hoeffding: conditional far tails <=2*e^-128 <=2^-127.
    # Alias total <=3*2^-127+2^-128. Both errors together <2^-37.
    err=1<<(BITS-37)
    sums=[t for _ in ranks];w=root();z=ONE;start=monotonic()
    for k in range(1,K+1):
        z=mul(z,w);p=phi(z)
        # z^-j is conjugate(z^j) for exact unit z.
        for i,j in enumerate(ranks):
            v=power(z,j);v=(v[0],-v[1],v[2]);u=mul(p,v)
            sums[i]=add(sums[i],scale(u,2))
        if k%16==0:print('frequencies',k,'elapsed',round(monotonic()-start,1),flush=True)
    intervals=[]
    for x in sums:
        lo=(x[0]-x[2])//L-err;hi=ceildiv(x[0]+x[2],L)+err
        intervals.append((lo,hi))
    for j,(lo,hi) in zip(ranks,intervals):
        print('coefficient',j,'normalized bounds (1e-12)',lo*10**12//S,ceildiv(hi*10**12,S),flush=True)
    assert intervals[0][0]>intervals[1][1] and intervals[2][0]>intervals[1][1]
    # For the bipartite incidence graph, omitted B core has >=86
    # independent-or-forced incident vertices. Lost normalized mass
    # <=3*B*2^-86. This is below the certified outer margins.
    assert 3*B*(S>>86)<min(intervals[0][0],intervals[2][0])-intervals[1][1]
    print('PASS: split and bipartite strict valleys, order',n)
if __name__=='__main__':check()
