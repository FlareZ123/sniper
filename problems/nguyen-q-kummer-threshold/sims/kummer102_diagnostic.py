"""Independent high-precision check of A102's second Kummer displacement term.
Numerical corroboration only. Requires mpmath; no input files."""
import mpmath as mp
mp.mp.dps = 320

def product(q,u):
    p=mp.mpf(1)
    for j in range(6000):
        v=u*q**j
        p*=1-v
        if abs(v)<mp.mpf("1e-305"):
            return p
    raise RuntimeError("product")

def f(a,b,z):
    s=t=mp.mpf(1)
    for n in range(1,6000):
        t*=z/(a**n+b)
        s+=t
        if n>30 and abs(t)<mp.mpf("1e-295"):
            return s
    raise RuntimeError("series")

def W(q,b,x):
    s=t=1+b
    for n in range(1,6000):
        t*=-(b+q**n)*x
        s+=t
        if abs(t)<mp.mpf("1e-305"):
            return product(q,-b*x)*s
    raise RuntimeError("W")

cases=[(mp.mpf(4),mp.mpf(1)),(mp.mpf(2),mp.mpf("0.4")),
       (mp.mpf(2),mp.mpf("-1.5")),(mp.mpc(2,"0.3"),mp.mpc("0.3","0.4")),
       (mp.mpc("-2","0.3"),mp.mpc("0.2","-0.7"))]
for a,b in cases:
    q=1/a
    C=product(q,-b*q)/product(q,q)**3
    for k in (6,8,12,16):
        x=q**k
        eta=(-1)**k*C*q**(k*(k+1)//2)
        w=W(q,b,x)
        v=k*w+x*mp.diff(lambda xx:W(q,b,xx),x)
        # t=(q^k z+1)/eta; solve original entire function,
        # not the Lagrange-inversion or theta equation.
        target=w+eta*w*v
        t=mp.findroot(lambda t:f(a,b,(-1+eta*t)/x),
                      (w,w+mp.mpf(".001")),tol=mp.mpf("1e-250"),verify=False)
        e1=abs(t-w)
        e2=abs(t-target)
        bound=e2/(k*k*abs(eta)**2)
        print(mp.nstr(a),mp.nstr(b),k,mp.nstr(e1,6),mp.nstr(e2,6),
              "scaled second remainder",mp.nstr(bound,8))
        assert e2<e1
        assert bound<100
