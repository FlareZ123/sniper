#!/usr/bin/env python3
"""Exact rational certificates for positive binary moment lifts.

No numerical optimizer is used: the first-harmonic choices are literal.
Finite checks are positive Toeplitz LDL pivots; infinite tails are
positive Bernstein coefficients of cleared polynomials in k-k0 and x.
"""
from fractions import Fraction as F
from math import comb

# r: (first certified k, first tail k, finite first-harmonic choices,
#     delta in b(k)=a_1(k)-delta; r=4 uses fixed b=3/5 for the tail)
CASES={
 4:(7,13,'3/4 27/32 3/4 3/4 3/4 3/4',None),
 5:(12,20,'7/8 13/16 13/16 3/4 13/16 3/4 3/4 11/16','1/9'),
 6:(17,30,'7/8 7/8 7/8 7/8 13/16 13/16 13/16 13/16 13/16 13/16 13/16 13/16 13/16','3/40'),
 7:(22,35,'29/32 29/32 29/32 7/8 7/8 7/8 7/8 7/8 7/8 7/8 7/8 7/8 7/8','1/30'),
 8:(26,40,'235/256 235/256 117/128 29/32 29/32 29/32 29/32 29/32 29/32 29/32 29/32 7/8 7/8 7/8','1/70'),
 9:(31,45,'475/512 237/256 237/256 59/64 59/64 59/64 59/64 59/64 59/64 59/64 59/64 29/32 29/32 29/32','1/125'),
10:(36,50,'1913/2048 955/1024 477/512 477/512 119/128 119/128 119/128 119/128 119/128 237/256 237/256 59/64 59/64 59/64','1/220'),
}

def a(r,k,j):
    return F(comb(2*r,r-j),comb(2*r,r))*F(comb(2*k,k),comb(2*k,k-j))

def finite(r,k,b):
    coeff=[a(r,k,j) for j in range(r+1)]
    coeff[1]=b
    M=[[coeff[abs(i-j)] if abs(i-j)<=r else F(0) for j in range(k+1)] for i in range(k+1)]
    pivots=[]
    # Symmetric Gaussian elimination without row swaps. Bandwidth is preserved.
    for i in range(k+1):
        p=M[i][i]; assert p>0, (r,k,b,i,p)
        pivots.append(p)
        for j in range(i+1,min(k,i+r)+1):
            for l in range(j,min(k,i+r)+1):
                M[l][j]-=M[j][i]*M[l][i]/p
                M[j][l]=M[l][j]
    return pivots

def mul(p,q):
    z=[F(0)]*(len(p)+len(q)-1)
    for i,a0 in enumerate(p):
        for j,b0 in enumerate(q):z[i+j]+=a0*b0
    return z

def product(linears):
    p=[F(1)]
    for c in linears:p=mul(p,[F(c),F(1)])
    return p

def cheby(r):
    T=[[F(1)],[F(0),F(1)]]
    for j in range(2,r+1):
        c=mul([F(0),F(2)],T[-1])
        for i,v in enumerate(T[-2]):c[i]-=v
        T.append(c)
    return T

def bernstein(p,lo,hi,r):
    # Power coefficients of p(lo+(hi-lo)t), padded to degree r.
    z=[sum(p[j]*comb(j,i)*lo**(j-i)*(hi-lo)**i for j in range(i,r+1)) for i in range(r+1)]
    return [sum(z[j]*F(comb(i,j),comb(r,j)) for j in range(i+1)) for i in range(r+1)]

def tail(r,k0,delta):
    # D(k)=k*(k-1)*...*(k-r+1)>0 for k>=k0.
    # P(h,x)=D(k)*(1+2*b(k)*x+2*sum_{j=2}^r a_j(k)*T_j(x)), h=k-k0.
    D=product(k0-i for i in range(r)); T=cheby(r)
    P=[[F(0)]*(r+1) for i in range(r+1)]
    def add(H,X,c=F(1)):
        for i,h in enumerate(H):
            for j,x in enumerate(X):P[i][j]+=c*h*x
    add(D,[1])
    if delta is None:
        assert r==4;add(D,T[1],F(6,5))
    else:
        D1=product([k0+1]+[k0-i for i in range(1,r)])
        add(D1,T[1],F(2*r,r+1));add(D,T[1],-2*F(delta))
    for j in range(2,r+1):
        Dj=product([k0+1+i for i in range(j)]+[k0-i for i in range(j,r)])
        add(Dj,T[j],2*F(comb(2*r,r-j),comb(2*r,r)))
    # Independently compare direct evaluation at exact rational probes.
    for h in [0,1,7]:
        k=k0+h; b=F(3,5) if delta is None else a(r,k,1)-F(delta)
        for x in [F(-1),F(-2,3),F(1,7),F(1)]:
            direct=1+2*b*x+2*sum(a(r,k,j)*sum(t*x**l for l,t in enumerate(T[j])) for j in range(2,r+1))
            assert sum(v*h**i*x**j for i,row in enumerate(P) for j,v in enumerate(row))==direct*sum(d*h**i for i,d in enumerate(D))
    counts=[]
    for p in P:
        for n in [1,2,4,8,16,32,64,128,256]:
            z=[b for j in range(n) for b in bernstein(p,F(-1)+F(2*j,n),F(-1)+F(2*(j+1),n),r)]
            if min(z)>0:counts.append(len(z));break
        else:raise AssertionError((r,k0,p))
    return sum(counts), max(counts)//(r+1)

def linear_bounds():
    # a=u/(u+v) and k>=C r; check the three scalar inequalities
    # that imply the uniform Jacobi root and slope bounds.
    for C,a0,r0 in [(8,F(2,5),5),(7,F(9,20),10),(6,F(49,100),54)]:
        assert F((C-1)**2,C)>4*(1-a0)/a0
        assert 2-F(1,2)/a0>0
        assert 4*(a0*a0+a0*(1-a0)/C)/r0**2<(1-2*a0)**2
    # For q=x^(2r)+y^(2r), q*sum_{j=0}^{r-1} x^(2j)y^(2r-2-2j)
    # has coefficient 1 at each even monomial. Check literal convolution.
    for r in range(2,51):
        q=[F(1)]+[F(0)]*(r-1)+[F(1)]
        assert mul(q,[F(1)]*r)==[F(1)]*(2*r)

if __name__=='__main__':
    np=nb=0
    for r,(start,k0,bs,delta) in CASES.items():
        bs=list(map(F,bs.split()));assert len(bs)==k0-start
        p=[v for k,b in zip(range(start,k0),bs) for v in finite(r,k,b)]
        n,maxsub=tail(r,k0,delta); np+=len(p);nb+=n
        print(f'PASS r={r}: all k>={start}; {len(p)} positive LDL pivots, {n} positive Bernstein coefficients, max subdivision={maxsub}')
    linear_bounds()
    print(f'PASS total {np} exact LDL pivots, {nb} positive Bernstein coefficients, three uniform scalar regimes, 49 two-axis convolution checks')
