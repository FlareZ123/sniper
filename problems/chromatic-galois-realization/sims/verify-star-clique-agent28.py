"""Independent exact SymPy check of the pinned Agent 36 star-clique witnesses."""
from math import prod
import sympy as s
x=s.symbols('x')
cases=[('C8', x**8+x**7-7*x**6-6*x**5+15*x**4+10*x**3-10*x**2-4*x+1, 840,-2520,[-1260,-840,-420,420,840,1260,1680],[28455,125440,49245,501025,376320,74235,609280],[27196,123761,47146,498086,372961,70456,605081],3508687,1747207),('Q8',x**8-24*x**6+144*x**4-288*x**2+144,5460,-43680,[-10920,-8190,0,8190,10920,16380,27300],[973440,2943850,31799040,16401450,11356800,253067360,615070560],[940681,2908361,31755361,16349581,11302201,253007301,614999581],1862875567,931306747)]
for name,p,M,A,r,n,e,N,b in cases:
    assert all(v>0 for v in n) and all(v>=0 for v in e)
    assert e==[1+A-ri+ni for ri,ni in zip(r,n)]
    assert N==sum(n)+sum(e) and b==N-sum(n)-A
    pscaled=s.Poly(s.expand(M**8*p.subs(x,x/M)),x)
    Q=s.Poly(prod(x-ri for ri in r),x)
    assert A == -pscaled.nth(7)-sum(r)
    assert [pscaled.eval(ri)/Q.diff().eval(ri) for ri in r]==n
    y=x; T=sum(n)+A
    pal=[y+T-ri for ri in r]
    expr=y*prod(pal)+sum(ni*(pal[i]+1)*prod(pal[j] for j in range(7) if j!=i) for i,ni in enumerate(n))
    assert s.expand(expr-M**8*p.subs(x,(y+T)/M))==0
    assert s.Poly(p,x).is_irreducible
    print(name,N+8,b,'independent exact identity and irreducibility PASS')
f=[s.Integer(2),x]
for j in range(2,9):f.append(s.expand(x*f[-1]-f[-2]))
assert s.expand(1+sum(f[1:])-cases[0][1])==0
a=s.sqrt(2);b=s.sqrt(3)
assert s.expand(prod(x*x-(2+ea*a)*(3+eb*b) for ea in [-1,1] for eb in [-1,1])-cases[1][1])==0
print('cyclotomic and quaternion polynomial identities PASS')
