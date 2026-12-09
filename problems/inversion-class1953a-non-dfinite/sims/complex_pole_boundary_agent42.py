"""Numerical cross-check of the two-sheet complex-pole theorem; not proof."""
import mpmath as mp
mp.mp.dps = 100

def roots(q):
    t = q/(1+q)**2
    T = mp.polyroots([t, 0, -1, 1], maxsteps=150, error=False)
    return sorted([q*(x*x-1-q)/(q*x*x-1-q) for x in T], key=abs)

def resonance(k, m):
    w = mp.exp(2j*mp.pi*m/k)
    log0 = mp.log(roots(w)[0])
    q = w
    for _ in range(1000):
        a,b,c = roots(q)
        ell = mp.log(a)
        ell += 2j*mp.pi*mp.nint((mp.im(log0)-mp.im(ell))/(2*mp.pi))
        q1 = w*mp.exp(ell/k)
        if abs(q1-q) < mp.mpf('1e-95'):
            q = q1
            break
        q = q1
    else:
        raise RuntimeError("no convergence")
    a,b,c = roots(q)
    return q,a,b,c

def qp(z,q,n):
    return mp.fprod(1-z*q**j for j in range(n))

def finite_N(r,s,u,q,k):
    n=k-1
    return mp.fsum((1-r*r*q**(2*j))/(1-r*r)*qp(r*r,q,j)*qp(r*s,q,j)
                   *qp(r*u,q,j)*qp(r,q,j)**3*q**j/
                   (qp(q,q,j)*qp(r*q/s,q,j)*qp(r*q/u,q,j)*qp(r*q,q,j)**3)
                   for j in range(n+1))

def product(r,q,k):
    n=k-1
    return qp(r*r*q,q,n)*qp(q,q,n)**3/(qp(r*q,q,n)**3*qp(q/r,q,n))

def main():
    cases=[(17,2),(17,5),(17,7),(31,5),(31,11),(31,14),(61,7),
           (61,20),(61,28),(61,33),(61,47)]
    max_res=max_err=mp.mpf(0)
    for k,m in cases:
        q,a,b,c=resonance(k,m)
        assert 0<abs(q)<1 and abs(a)<abs(b)<abs(c)
        res=abs(a-q**k)
        assert res<mp.mpf('1e-90')
        errs=[abs(finite_N(r,a,u,q,k)/product(r,q,k)-1)
              for r,u in [(b,c),(c,b)]]
        assert max(errs)<mp.mpf('1e-80')
        max_res=max(max_res,res)
        max_err=max(max_err,*errs)
        print(k,m,mp.nstr(abs(q),8),mp.nstr(res,3),[mp.nstr(x,3) for x in errs])
    print("PASS",len(cases),"resonances",2*len(cases),"ratios",
          "max residual",mp.nstr(max_res,5),"max ratio error",mp.nstr(max_err,5))
if __name__=="__main__":
    main()
