"""Exact degree-state census and low-degree exclusions for fixed paired slopes.
See the proof for the recurrence. Surviving cubic-Z cases are necessary patterns.
Requires SymPy for the symbolic identities.
"""
from math import comb, isqrt
import sympy as S

def census(m,e):
    pending=[(e,e-m,0,2,1,2,1,0)]
    seen=set(); ends=set()
    while pending:
        U,V,p,q,a,b,c,d=state=pending.pop()
        if state in seen: continue
        seen.add(state)
        assert U>V and q>p and c<=b-1 and d<=b-2
        assert U>=-p and V>=-q
        aa=a*m+3*U; bb=b*m+2*U+V
        cc=c*m+U+2*V; dd=d*m+3*V
        assert bb>cc and bb>dd
        M=max(aa,bb)
        if M<=-2:
            if M==-2: ends.add((e,U,V,p,q,b,c,d))
            continue
        if aa!=bb: continue
        ell=b-a
        assert ell>=1 and U-V==ell*m
        Wmax=max(V-m,-2-a*m-2*U)
        q2=q+2*ell
        b2=b+ell
        for W in range(-q2,Wmax+1):
            # -100 safely models an identically zero coefficient here.
            for a2 in [-100]+list(range(b2)):
                if W<V:
                    pending.append((V,W,q,q2,a2,b2,b,a))
                else:
                    ds=[a2*m+3*V,b2*m+2*V+W,b*m+V+2*W,a*m+3*W]
                    D=max(ds)
                    if D<-2 or D>-2 and ds.count(D)<2:continue
                    ends.add((e,V,W,q,q2,b2,b,a))
    return ends

ends=set().union(*(census(4,e) for e in range(4,14)))
assert ends=={
 (8,-8,-10,8,10,6,5,4),
 (10,-10,-10,10,12,7,6,5),
 (11,-9,-12,10,12,7,6,5),
 (12,-12,-10,12,14,8,7,6),
 (13,-11,-12,12,14,8,7,6),
}
print('PASS: exhaustive m=4 degree-state census',sorted(ends))

x,a,b,c=S.symbols('x a b c')
P=1+a*x+b*x*x+c*x**3
series=S.series(P**-14,x,0,4).removeO().expand()
assert S.expand(series.coeff(x,1)+14*a)==0
assert S.expand(series.coeff(x,2)-(105*a*a-14*b))==0
assert S.expand(series.coeff(x,3)-(-14*c+210*a*b-560*a**3))==0
assert S.cancel((-14*a/(105*a*a-14*b)).subs(b,S.Rational(5,2)*a*a)+1/(5*a))==0
v,k=S.symbols('v k'); w=4-v; a=v/w; b=1/w; c=1/w; d=-S.Rational(1,2)
def co(j,m):
    n=[1,j*a,j*b+comb(j,2)*a*a,j*c+2*comb(j,2)*a*b+comb(j,3)*a**3]
    return S.expand(sum(n[i]*x**i for i in range(4))*(1+d*x)**m)
F=S.expand(co(14,2)+k*x*co(12,3)-1)
ks=S.solve(F.coeff(x,1),k)[0]
assert S.cancel(ks-(15*v-4)/(v-4))==0
assert S.cancel(F.coeff(x,2).subs(k,ks)+(389*v*v-288*v-144)/(4*(v-4)**2))==0
D=288**2+4*389*144
assert isqrt(D)**2<D<(isqrt(D)+1)**2
print('PASS: e=10 and e=11 exact local/infinity coefficient exclusions')
a,b,c,v=S.symbols('a b c v',nonzero=True)
l2=1-(a/c)**3; l3=1-(a/b)**3
H=a*l3/(b*(l2-l3)); J=-a*l2/(c*(l2-l3))
h=H*(1-l2*v); j=J*(1-l3*v)
assert S.cancel(a+b*h+c*j)==0
P=S.cancel((v*(1+h**3+j**3)-1)/(3*h*j))
assert S.degree(P,v)==2
assert S.cancel(S.discriminant(P,v)-(4*a**3-b**3)*(4*a**3-c**3)/(9*a**4*b*c))==0
print('PASS: m=2,e=0 square-discriminant identity')
