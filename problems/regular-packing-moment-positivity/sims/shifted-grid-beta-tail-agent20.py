"""Exact diagnostics for shifted-grid-beta-tail-agent20.md. Python 3, stdlib."""
from fractions import Fraction as F
from math import factorial, prod, comb
from functools import lru_cache

def mul(p,q):
    out=[F(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): out[i+j]+=a*b
    return out

def angular_obstruction():
    p=mul(mul([1,-1],[1,F(-1,2)]),[1,F(-1,2)])
    q=[F(1)]; vals=[]
    for n in range(15):
        vals.append(sum(F(x,i+6) for i,x in enumerate(q))*
                    prod(n+i+j for i in range(1,4) for j in range(2)))
        q=mul(q,p)
    z=sum((-1)**i*comb(14,i)*a for i,a in enumerate(vals))
    assert z==F(-243178379937755550707,9447013460329816391680)
    print("angular 14th difference:",z)

def gamma_checks():
    checks=0
    for m in range(3,101):
        d=m*(m-1); a=[F(m-1)+F(j,m) for j in range(1,m+1)]
        b=list(range(2,m+1))+[d+1]
        alpha=F(m*m-1,2); delta=F(1,4*(d+1))
        assert sum(b)-sum(a)==alpha
        assert sum(x*x for x in b)<=2*(d+1)**2
        assert alpha>=(d+1)/2
        s=max(0,m*m-3*m)
        assert F(d+1-m,s+d+1)>=F((m-1)*(m-2),2*(s+2))
        if m>15: continue
        for k in range(d,d+9):
            for s in range(11):
                den=[*range(2,m+1),k+1]
                raw=F(prod(m*s+d+j for j in range(1,m+1)),
                      prod(s+b for b in den)*m**m)
                assert raw==prod(s+x for x in a)/prod(s+x for x in den)
                qstar=prod(F(s+a[i-2],s+i) for i in range(2,m))
                assert raw/qstar==F(s+a[-2],s+k+1)
                q=prod(F(s+m,s+i) for i in range(2,m))
                assert raw/q==prod(s+x for x in a)/((s+m)**(m-1)*(s+k+1))
                checks+=3
    print("exact gamma ratio identities:",checks,"; all constants m=3..100")

def shifted(m,n):
    @lru_cache(None)
    def f(a):
        if not any(a): return 1
        z=0
        for i,b in enumerate(a):
            if not b:continue
            if i+1<m and a[i+1]>0 and b-1<min(n,a[i+1]+1):continue
            z+=f(a[:i]+(b-1,)+a[i+1:])
        return z
    return f((n,)*m)

# Agent28's exact independently verified nested-sum formula, not an assumed recurrence.
def T(n):
    return 25216*n**8+9888*n**7-14496*n**6+11208*n**5+23832*n**4+7383*n**3-1522*n**2-939*n-90
def U(n):
    return F(8*T(n)*factorial(5*n),(2*n-1)*(4*n-1)*prod(3*n+j for j in range(1,4))*prod(4*n+j for j in range(1,5))*factorial(3*n)*factorial(n)**2)
def V(n):
    q=137855872*n**11+860969696*n**10+2047036856*n**9+2032587274*n**8-24192441*n**7-1894061166*n**6-1671661480*n**5-524330624*n**4+36004789*n**3+62751860*n**2+13865604*n+927360
    return F((3*n+1)*(3*n+2)*(4*n+3)*q*factorial(3*n),((n+1)*(n+2))**2*(2*n-1)*(2*n+1)*(2*n+3)*T(n)*T(n+1)*factorial(n)**3)
def five(N):
    a=F(1);d=F(0);out=[1]
    for n in range(1,N):
        a-=F(27,4)*(-1)**n*U(n)*d
        d+=(-1)**n*V(n)
        assert a.denominator==1
        out.append(a.numerator)
    return out

def diffcheck(vals):
    count=0
    while vals:
        assert min(vals)>0
        count+=len(vals); vals=[a-b for a,b in zip(vals,vals[1:])]
    return count

def diagnostics():
    for m,N in [(2,40),(3,35),(4,25),(5,151),(6,12),(7,10)]:
        arr=five(N)[1:] if m==5 else [shifted(m,n) for n in range(2,N+1)]
        if m==5:
            assert arr[:5]==[shifted(5,n) for n in range(2,7)]
        rect=[F(a*prod(factorial(n+i) for i in range(m)),
                factorial(m*n)*prod(factorial(i) for i in range(m)))
              for n,a in enumerate(arr,2)]
        multi=[F(a*factorial(n)**m,factorial(m*n)) for n,a in enumerate(arr,2)]
        print("width",m,"rectangle and multinomial differences:",diffcheck(rect),diffcheck(multi))
if __name__=="__main__":
    angular_obstruction(); gamma_checks(); diagnostics()
