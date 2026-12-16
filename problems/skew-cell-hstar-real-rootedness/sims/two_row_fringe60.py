from math import comb
import sympy as S

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def H(s,b,c):
    return [C(s,k)*C(b,k)-C(s+c-1,k-1)*C(b-c+1,k+1) for k in range(b+1)]

def word(s,b,c):
    # A bottom cell in column j must follow top cell j-c if j>c.
    D={(0,0,-1,0):1}
    for i in range(s+b):
        E={}
        for (u,v,last,k),cnt in D.items():
            if u<s:
                key=(u+1,v,0,k+(last==1)); E[key]=E.get(key,0)+cnt
            if v<b and v+1<=u+c:
                key=(u,v+1,1,k); E[key]=E.get(key,0)+cnt
        D=E
    return [sum(n for (u,v,l,j),n in D.items() if j==k) for k in range(b+1)]

def check():
    total=0
    for s in range(1,21):
      for b in range(1,s+1):
       for c in range(b):
        assert H(s,b,c)==word(s,b,c),(s,b,c)
        total+=1
    b,q,k=S.symbols('b q k', positive=True); s=b+q
    p=b*(k+1)*(s+1-k)*(s+2-k)-(s+1)*k*(b-k)*(b-1-k)
    target=-(q+1)*k**3-(b+q+1)*k**2+b*(b*q+b+q*q+2*q)*k+b*(b+q+1)*(b+q+2)
    assert S.expand(p-target)==0
    vals=[(b,b*(b+1)*(q+1)*(q+2)),
          (s+1,-(q+1)*(q+2)*(b+q+1)**2),
          (-b,-b*(q+2)*(b*q-b-q-1)),
          (b+S.Rational(1,3),(27*b*b*q*q+63*b*b*q+18*b*b+36*b*q*q+72*b*q+24*b-4*q-4)/27)]
    for x,v in vals: assert S.expand(p.subs(k,x)-v)==0
    L=b+S.Rational(1,3); A0=(L+1+b/(q+1))/2
    expr=(1+1/b)*A0**2+A0-b*(s+1)*(s+2)/((q+1)*L)
    for v,w in [(0,2*(9*b**3+21*b**2+17*b+2)/(9*b*(3*b+1))),
                (1,(27*b**4-51*b**2+496*b+64)/(144*b*(3*b+1)))]:
        assert S.cancel(expr.subs(q,v)-w)==0
    x=S.symbols('x'); tested=0
    for s in range(1,13):
      for b in range(1,s+1):
       for c in range(min(3,b)):
        f=S.Poly(sum(co*x**k for k,co in enumerate(H(s,b,c))),x)
        assert f.count_roots(-S.oo,0)==f.degree() and S.gcd(f,f.diff()).degree()==0
        tested+=1
    print(total,'word-DP identities;',tested,'exact simple-negative root cases')
if __name__=='__main__': check()
