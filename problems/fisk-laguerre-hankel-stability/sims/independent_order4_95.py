"""Independent exact arithmetic replay of the finite portions of A92 order 4.
Uses A95's independent polynomial engine and Schwarzian numerator, not A92's
polynomial implementation, flooring mesh, or determinant normalization.
"""
from fractions import Fraction as Q
from math import comb, factorial
from order4_signcert import add, scale, mul, derivative as D, xmul as X, reflect, power, central_polynomials, rpoly, div_positive

def kernel(x):
    z=x**4
    return z*(3-z)/(1+z)**3

def grid():
    best=None; n=0
    for i in range(10,100):
        for k in range(35,53):
            b=Q(i,100);B=Q(i+1,100);d=Q(k,100);D=Q(k+1,100)
            j=0;s=Q(0)
            while B*(1+Q(5,4)*j*D)<=Q(13,10):
                s+=min(kernel(b*(1+j*d)),kernel(B*(1+Q(5,4)*j*D)))
                j+=1
            gap=s-Q(670,i*k)-Q(7,125)
            assert gap>0,(i,k,gap)
            if best is None or gap<best[0]:best=(gap,i,k)
            n+=1
    assert best[0]>0
    print(n,'exact rational boxes; minimum margin',float(best[0]),best[1:],flush=True)

def integral_bounds():
    h=Q(1,2000)
    lo=sum(h*min(kernel(i*h),kernel((i+1)*h)) for i in range(600,2100))
    assert lo>Q(179,1000)
    h=Q(1,400)
    hi=sum(h*(Q(7,125) if 664<=i<666 else max(Q(0),-kernel(i*h),-kernel((i+1)*h))) for i in range(520,3200))+Q(1,1536)
    assert hi<Q(67,1000)
    print('independent Riemann bounds:',float(lo),float(hi),flush=True)

def density(N):
    r=rpoly(N,False)
    p=[sum((-1)**(j+k)*r[j]*r[2*k-j] for j in range(max(0,2*k-N),min(N,2*k)+1)) for k in range(N+1)]
    assert all(v>0 for v in p)
    a,b,c=D(p),D(D(p)),D(D(D(p)))
    p2=mul(p,p);a2=mul(a,a)
    W=add(mul(p2,a),scale(X(mul(p2,b)),5),scale(X(mul(p,a2)),-5),scale(X(X(mul(p2,c))),2),scale(X(X(mul(mul(p,a),b))),-6),scale(X(X(mul(a2,a))),4))
    assert W[0]>0 and all(v<=0 for v in W[1:]) and any(v<0 for v in W[1:]),N

def finite_ratio(N):
    r,F=central_polynomials(N,False)
    rp=D(r);rpp=D(rp);rppp=D(rpp);r2=mul(r,r)
    W=add(mul(r,rp),X(add(mul(r,rpp),scale(mul(rp,rp),-1))))
    K=add(scale(mul(r2,rpp),-2),scale(mul(r,mul(rp,rp)),2),X(add(scale(mul(r2,rppp),-1),scale(mul(mul(r,rp),rpp),3),scale(power(rp,3),-2))))
    assert all(v%2==0 for v in K)
    K=[v//2 for v in K]
    E=mul(mul(W,F),power(reflect(K),2))
    assert all((-1)**j*v>0 for j,v in enumerate(E[::2])),N

if __name__=='__main__':
    grid();integral_bounds()
    for N in range(1,100):density(N)
    print('99 density degrees PASS',flush=True)
    for N in range(1,51):finite_ratio(N)
    print('50 winding numerator degrees PASS',flush=True)
