"""Exact local coefficient obstruction for binary 3-clubs, Critic 2026-12-06.
Python 3 + SymPy. All algebra is over GF(2), then GF(32); no floating point.
"""
import sympy as S
from sympy.polys.rings import ring
from sympy.polys.domains import GF
from itertools import permutations
from functools import reduce
from operator import xor
b,x,c=S.symbols('b x c')
def P(z,*vs): return S.Poly(z,*(vs or (b,x)),modulus=2).as_expr()
def rat(z):
    n,d=S.fraction(S.together(z)); n=P(n); d=P(d)
    q=S.gcd(S.Poly(n,b,x,modulus=2),S.Poly(d,b,x,modulus=2)).as_expr()
    return P(S.div(n,q,b,x,domain=GF(2))[0])/P(S.div(d,q,b,x,domain=GF(2))[0])
# Before shift: 1/(1+T+bT^3+cT^7). Shift f by X: submask transform.
h=[S.Integer(1)]
for k in range(1,32): h.append(P(h[k-1]+(b*h[k-3] if k>=3 else 0)+(c*h[k-7] if k>=7 else 0),b,c))
H=[P(sum(h[j] for j in range(k+1) if j&k==j),b,c) for k in range(32)]
assert [H[k] for k in (3,5,7,9,11,13,15,17,19,21,25)] == [b,b,b+c,b**3+b+c,b**3+b,b**2*c+b,b**5+b**2*c+b+c,b**5+b**3+b**2*c+b*c**2+b+c,b**5+b**4*c+b**3+b**2*c+b*c**2+b,b**7+b**5+b**4*c+b+c**3,b**6*c+b**3+b+c**3+c]
y=b/x; C=rat(b**3*x+y+b)
v=rat((H[11]+x*H[13]).subs(c,C)/(b*y*y+x*b**4*y)); w=rat((H[13].subs(c,C)+b**4*y*v)/x)
M=S.Matrix([[0,1,x,v],[b,0,1,x*x],[y,b*b,0,1],[w,y*y,b**4,0]])
F=S.fraction(rat(v*w+H[9].subs(c,C)))[0]
G=S.fraction(rat(M.det(method='berkowitz')+H[15].subs(c,C)))[0]
R,xx,bb=ring('x,b',GF(2)); res=R.from_expr(F).resultant(R.from_expr(G))
assert res.as_expr()==S.expand(b**90+b**82+b**78+b**74+b**66+b**46)
assert P(res.as_expr()+b**46*(b+1)**24*(b**5+b**2+1)**4)==0
assert P(F.subs(b,1)+(x+1)**6)==0
assert S.Poly(b**5+b**2+1,b,modulus=2).is_irreducible
N=32
def mul(a,b):
    c=0
    while b:
        if b&1:c^=a
        b>>=1; a<<=1
        if a&N:a^=N+5
    return c
def pw(a,e):
    r=1
    while e:
        if e&1:r=mul(r,a)
        a=mul(a,a); e>>=1
    return r
def div(a,b):
    assert b
    return mul(a,pw(b,N-2))
def coeffs(poly):
    out=[0]*(S.degree(poly,x)+1)
    for (i,j),q in S.Poly(poly,x,b,modulus=2).terms():
        if q:out[i]^=pw(2,j)
    return trim(out)
def trim(a):
    while a and not a[-1]:a.pop()
    return a
def rem(a,z):
    a=a[:]; assert z
    while len(a)>=len(z):
        k=len(a)-len(z); u=div(a[-1],z[-1])
        for i,v in enumerate(z):a[i+k]^=mul(u,v)
        trim(a)
    return a
def gcd(a,z):
    while z:a,z=z,rem(a,z)
    return [div(v,a[-1]) for v in a]
assert gcd(coeffs(F),coeffs(G))==[9,4,1] # x^2+b^2 x+b^3+1
assert (3^7)==4 and mul(3,7)==9
def shifted(B,C):
    h=[1]
    for k in range(1,32):h.append(h[k-1]^(mul(B,h[k-3]) if k>=3 else 0)^(mul(C,h[k-7]) if k>=7 else 0))
    return [reduce(xor,(h[j] for j in range(k+1) if j&k==j),0) for k in range(32)]
def det(M):
    out=0
    for p in permutations(range(len(M))):
        q=1
        for i,j in enumerate(p):q=mul(q,M[i][j])
        out^=q
    return out
for X in [3,7]:
    B=2; Y=div(B,X); C=mul(pw(B,3),X)^Y^B; assert C
    K=shifted(B,C)
    V=div(K[11]^mul(X,K[13]),mul(B,pw(Y,2))^mul(X,mul(pw(B,4),Y)))
    W=div(K[13]^mul(mul(pw(B,4),Y),V),X)
    a,z,r=pw(V,2),mul(B,pw(W,2)),K[19]
    a2,z2,r2=pw(X,5),pw(Y,5),K[21]
    delta=mul(a,z2)^mul(a2,z); assert delta
    E=div(mul(r,z2)^mul(r2,z),delta); D=div(mul(a,r2)^mul(a2,r),delta)
    ds=[0,1,X,V,D]; es=[0,B,Y,W,E]
    def minor(ids):return det([[pw(ds[j-i],1<<i) if j>=i else pw(es[i-j],1<<j) for j in ids] for i in ids])
    assert all(minor([i for i in range(5) if k>>i&1])==K[k] for k in range(1,31))
    assert minor(range(5))==0 and K[31]==1
    print('GF32 row:',X,Y,C,V,W,D,E,'det5=0, h31=1')
print('PASS: exact recurrence, resultant, gcd over GF32 and both final contradictions')
