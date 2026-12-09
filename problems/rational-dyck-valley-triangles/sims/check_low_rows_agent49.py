"""Exact all-parameter cubic discriminant certificate; requires SymPy.
See im-results/real-rooted-regimes-agent49.md. No numerical roots are used.
"""
import sympy as s
n,a,b,N,A,D,t,x,y=s.symbols('n a b N A D t x y')
v=s.symbols('v')

def binom_poly(x,k):
    return s.prod(x-i for i in range(k))/s.factorial(k)

def bulk(m,U,V):
    return [s.expand(binom_poly(m,k)/m * sum(s.binomial(k,p)*binom_poly(U-1,p-1)*binom_poly(V-1,k-p-1) for p in range(1,k))) for k in range(2,m+1)]

def poly5(aa):
    p=bulk(5,n*b-5,n*aa-5)
    if aa==a:
        cor=[0,0,2*(n-1),(n-1)*(n*(a+b)/2-8)]
    elif aa==3:
        cor=[0,1,2*(n-2)+(b-4),(n-1)*(n*(b+3)/2-8)-(b-5)+binom_poly(b-4,2)/3]
    elif aa==2:
        cor=[0,2,2*(n-3)+(n-1)*(b+2)-8+(b-3),(b+2)*(n-3)*n/2-8*(n-3)+(b-3)/2*((n-1)*(b+2)-8)]
    else:
        raise ValueError(aa)
    return [s.expand(x+y) for x,y in zip(p,cor)]

def disc3(p):
    a0,a1,a2,a3=p
    return a1*a1*a2*a2-4*a0*a2**3-4*a1**3*a3-27*a0*a0*a3*a3+18*a0*a1*a2*a3

def run():
    for aa,num,const in [(a,196,276048),(3,49,1680),(2,49,22224)]:
        p=poly5(aa)
        disc=disc3(p)
        assert s.expand(disc-s.discriminant(sum(q*v**i for i,q in enumerate(p)),v))==0
        sub={n:N+2,a:A+4,b:A+D+5} if aa==a else {n:N+(2 if aa==3 else 3),b:aa+1+D}
        ep=s.Poly(disc.subs(sub),N,A,D)
        assert len(ep.terms())==num
        assert ep.coeff_monomial(1)==const
        assert all(co>0 for _,co in ep.terms())
        print('PASS case',aa,'positive coefficients',num,'constant',const)
    c=t+1
    p=[1,3*c-1,(c-1)*(4*c-1)/2,(c-1)*(8*c*c-13*c+3)/24]
    assert s.expand(192*disc3(p)-t*(t+2)*(192*t**4+912*t**3+1527*t**2+1054*t+256))==0
    assert s.discriminant(180*v**4+489*v**3+409*v**2+100*v+5,v)==-78575611455
    print('PASS top-four identity and exact staircase discriminant')
if __name__=='__main__':
    run()
