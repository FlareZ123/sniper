"""Exact scalar and binary-code sieve for exponent-six aperiodic subset sums.
All arithmetic in the checking path uses Python integers and Fractions.
"""
from fractions import Fraction as Q
from functools import lru_cache

SQRT3=Q(1351,780)  # 1351^2 - 3*780^2 = 1
T={1:SQRT3,2:Q(3)}

def F(m):return (m+1)**2//4+1

def ceil(x):return -((-x.numerator)//x.denominator) if isinstance(x,Q) else int(x)

def capF(M,m):return max((x for x in range(m+1) if F(x)<M),default=-1)

def maxsq(n,cap):
    if n==0:return 0
    assert cap>0
    q,r=divmod(n,cap)
    return q*cap*cap+r*r

@lru_cache(None)
def power(t,n):return T[t]**n

@lru_cache(None)
def weight_bound(R,D,C,k,t):
    """Upper bound sum_{u in binary code} T[t]^wt(u)."""
    if R==0:return Q(1)
    tt=T[t];N=2**R-1
    assert 1<=D<=C<=k and R<=k
    base=(1+tt)**(R-1)*(1+power(t,k-R+1))
    allmax=1+N*power(t,C)
    if C>D:
        chord=1+N*power(t,D)+(power(t,C)-power(t,D))*Q(min(N*C,2**(R-1)*k)-N*D,C-D)
    else:chord=allmax
    return min(base,allmax,chord)

@lru_cache(None)
def quotient_bound(k,R):
    """All k ternary projections nonzero; binary projections span F2^R."""
    if R==0:return min(3,k+1)
    assert k>=R
    if R==1:return min(6,k+1)
    z=k-R+1
    T1=Q(2,2**k)*(1+SQRT3)**(R-1)*(1+SQRT3**z)
    if T1<1:return 3*2**R
    return max(2**R,ceil(Q(3*2**R*4**z,4**z+2*(1+3**z))))

@lru_cache(None)
def rank_caps(m,r,d,a,B):
    """All possible ranks of active binary annihilator and weight range."""
    M=2**r*3**d;k=m-a;D=m-B
    s=0
    if a:
        if d==1:return ()
        while s<=r and (F(a)>=2**s*3**(d-1) or a>(2**(s+1)-1)*(3**(d-1)-1)//2 or (d==2 and s<=4 and a>2*s+1)):s+=1
        if s>r:return ()
    out=[]
    for R in range(max(0,r-a),r-s+1):
        if R>k or F(a)*quotient_bound(k,R)>=F(m):continue
        if R==0:
            out.append((0,0,k));continue
        cs=[c for c in range(max(1,D),k+1) if min(6,2*k-c+1)*F(a)<F(m) and F(a)<M//6]
        if not cs:continue
        lo,hi=min(cs),max(cs)
        if sum((lo+2**i-1)//2**i for i in range(R))>k:continue
        if R>=2:hi=min(hi,2*(k-lo))
        if hi<lo:continue
        out.append((R,lo,hi))
    return tuple(out)


def cutoff_checks():
    assert SQRT3**2>3 and SQRT3/2<Q(7,8)
    assert all(F(m)*7**(7*m//12+1)<=8**(7*m//12+1) for m in range(100,112))
    # 7^7*((m+13)^2+4) <= 8^7*(m+1)^2 for m>=100.
    a=8**7-7**7;b=2*101*8**7-2*113*7**7;c=101**2*8**7-(113**2+4)*7**7
    assert min(a,b,c)>0
    # small quotient cuts, all larger a follow by monotone ratios.
    assert F(2)<=2*F(1)
    for k in range(1,5):
        a=(5*k+6)//7
        if k==1:a=2
        assert (a+k+1)**2<=(k+1)*(a+1)**2
    for k in (1,):
        assert F(2)<=2*F(1)


def coarse_cases():
    """Regenerate the complete finite set after pointwise Fourier bounds."""
    for m in range(1,100):
        fm=F(m);L=(fm-1).bit_length()-1
        for r in range(1,min(m,L)+1):
            for d in range(1,min(m,L)+1):
                M=2**r*3**d
                if F(m-1)>=M or m>(2**(r+1)-1)*(3**d-1)//2:continue
                A=min((2**(r+1)-1)*(3**(d-1)-1)//2,max((a for a in range(m) if min(3,m-a+1)*F(a)<fm and F(a)<M//3),default=-1))
                if d==2 and r<=4:A=min(A,2*r+1)
                B=min((2**r-1)*(3**d-1)//2,max((b for b in range(m) if 2*F(b)<fm and F(b)<M//2),default=-1))
                if A<d-1 or B<r-1 or A*(3**d-1)<m*(3**(d-1)-1) or B*(2**r-1)<m*(2**(r-1)-1):continue
                # For order-six characters, k=m-a, binary weight c=k-b.
                # For fixed a, c, max modulus is monotone in c; evaluate all admissible a and b.
                t3=Q(1,2**(m-A));t6=Q(0)
                for a in range(min(A,B)+1):
                    if F(a)>=M//6:continue
                    k=m-a
                    for b in range(min(B-a,k-1)+1):
                        c=k-b
                        if min(6,c+2*b+1)*F(a)>=fm:continue
                        t6=max(t6,power(1,c)/2**k)
                N3=3**d-1;N6=(2**r-1)*N3
                if N3*t3+N6*t6<1:continue
                # rational upper bound on the squared modulus is safe (can be sharpened to exact sqrt squared)
                if (fm-1)*(1+N3*t3*t3+N6*t6*t6)<M:continue
                yield m,r,d,A,B


def mean_upper(opts,mean):
    """Max expectation over nonnegative masses with given total and mean."""
    best=None
    for a,z in opts:
        for b,w in opts:
            if a<=mean<=b:
                x=z if a==b else (z*(b-mean)+w*(mean-a))/(b-a)
                best=x if best is None else max(best,x)
    return best


def code_pass(m,r,d,A,B):
    M=2**r*3**d;N3=3**d-1
    for t in (1,2):
        opts=[]
        for a in range(A+1):
            k=m-a;caps=rank_caps(m,r,d,a,B)
            if caps:
                val=max(weight_bound(R,D,C,k,t) for R,D,C in caps)/2**(t*k)
                opts.append((a,val))
        val=mean_upper(opts,Q(m*(3**(d-1)-1),N3))
        if val is None:return False
        val*=N3
        if t==1 and val<1:return False
        if t==2 and (F(m)-1)*(1+val)<M:return False
    return True


def residuals():
    cutoff_checks()
    return [row for row in coarse_cases() if code_pass(*row)]

if __name__=='__main__':
    a=list(coarse_cases());b=[v for v in a if code_pass(*v)]
    print('coarse',len(a),'code residual',len(b));print(*b,sep='\n')
