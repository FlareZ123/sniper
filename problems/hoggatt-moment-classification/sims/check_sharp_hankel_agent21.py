from math import comb
import sympy as sp
import mpmath as mp

def row(d,n):
    term=1; total=1
    for k in range(n):
        num=term*comb(n-k+d-1,d)
        den=comb(k+d,d)
        term,rem=divmod(num,den)
        assert rem==0
        total+=term
    return total

def row_symbolic(d,n):
    return sp.expand(sum(sp.prod((d+i+j-1)/sp.Integer(i+j-1)
                    for i in range(1,k+1) for j in range(1,n-k+1)) for k in range(n+1)))

def check_small():
    d=sp.symbols('d'); m=[row_symbolic(d,n) for n in range(8)]
    p=d**9+18*d**8+83*d**7-214*d**6-2605*d**5-5602*d**4-1235*d**3-3490*d**2-10068*d-1080
    expected=[2,d*d-1,d*d*(d-1)**2*(d+1)**2*(3*d+2)/72,-d**4*(d-1)**3*(d+1)**3*(d+2)*p/74649600]
    for k,v in enumerate(expected,1):
        assert sp.expand(sp.Matrix(k,k,lambda i,j:m[i+j+1]).det(method='domain-ge')-v)==0
    assert all(c>0 for c in sp.Poly(p.subs(d,d+5),d).all_coeffs())
    for dim,expected in [(3,[2,8,88,2832,202112,-115894592]),(4,[2,15,700,163385,-2220868988])]:
        a=[row(dim,n) for n in range(2*len(expected))]
        got=[sp.Matrix(k,k,lambda i,j:a[i+j+1]).det() for k in range(1,len(expected)+1)]
        assert got==expected
    print('exact shifted determinant checks passed')

def limit_kernel(alpha,b,v):
    r=mp.mpf(alpha)/(alpha+2); t=-mp.log(r); c=mp.cosh(t/2)
    R=mp.jtheta(3,0,r)/mp.jtheta(2,0,r)
    return c**(-mp.mpf(b*b*v*v)/2)*(R if v%2 else 1)

def check_local():
    mp.mp.dps=70
    for alpha in (1,3,5):
        for b in (3,5):
            prev=None
            for d in (30,60,120):
                n=alpha*d
                if n%2==0:n+=1
                err=mp.mpf(0)
                for v in range(1,4):
                    a0=mp.mpf(row(d,n)); a1=mp.mpf(row(d,n+b*v)); a2=mp.mpf(row(d,n+2*b*v))
                    got=a1/mp.sqrt(a0*a2)
                    err=max(err,abs(got-limit_kernel(alpha,b,v)))
                if prev is not None:assert err<prev
                prev=err
            print('local kernel alpha,b,error at d=120:',alpha,b,mp.nstr(prev,8))
    for b in (3,5,7,9,11):
        root=mp.findroot(lambda x:2*b*b*mp.log(mp.cosh(x/2))-x,(mp.mpf(3)/(b*b),mp.mpf(5)/(b*b)))
        print('threshold',b,mp.nstr(root,16),mp.nstr(1/(b*mp.expm1(root)),16))

if __name__=='__main__':
    check_small();check_local()
