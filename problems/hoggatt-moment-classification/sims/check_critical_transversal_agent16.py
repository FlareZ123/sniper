"""Numerical illustration of critical-window coefficients; not a certificate."""
import mpmath as mp
mp.mp.dps=60

def falling(n,k):
    return mp.fprod(range(n-k+1,n+1))

def T(Q,z,k=0):
    return sum(falling(n,k)*Q**(-mp.mpf(n*(n-1))/2)*z**(n-k)
               for n in range(k,60))
Q,x=mp.findroot(lambda Q,z:(T(Q,z),T(Q,z,1)),
                (mp.mpf("3.2336"),mp.mpf("-2.3")))
U=x*x*T(Q,x,2)/2
W=1+x*T(Q,x,3)/(3*T(Q,x,2))
print("Q*, xi, W:",*(mp.nstr(t,40) for t in (Q,x,W)))
for r in range(1,6):
    c=r*(Q**(mp.mpf(1)/(r*r))-1); R=r+c; A=r*r/R
    sig=mp.mpf(r*r-1)/6; b0=-c*W
    def E(j):
        return A*(b0*j*(j-1)/2+c*j*(j-1)*(j+1)/6)
    def F(j):
        return sum((j-h)*((r*h)**2+sig-
                   (mp.mpf(r)/R)**2*((b0-r*h)**2+sig))/2
                   for h in range(1,j))
    def S(f,k=0):
        return sum(f(j)*falling(j,k)*Q**(-mp.mpf(j*(j-1))/2)*x**(j-k)
                   for j in range(k,60))
    b1=(S(lambda j:E(j)**2/2-F(j))-S(E,1)**2/(2*T(Q,x,2)))/(A*U)
    print(r,*(mp.nstr(t,25) for t in (c,b0,b1)))
