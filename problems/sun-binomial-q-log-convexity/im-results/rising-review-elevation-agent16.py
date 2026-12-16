"""Independent exact algebra for Sun's repaired m=2,3 conjecture.
No author/reviewer code, root counter, numerical sign tests, or finite-index extrapolation.
"""
from collections import defaultdict
from math import comb
import sympy as S
n,s,a,r,z,u,x,y=S.symbols('n s a r z u x y')

def coeffs(m):
    A=s*(2*n+s)-u; B=2*n
    D=2*sum(S.binomial(m,j)*A**(m-j)*B**j*u**((j+1)//2) for j in range(1,m+1,2))/4**m
    V=2*sum(S.binomial(m,j)*A**(m-j)*B**j*u**(j//2) for j in range(0,m+1,2))/4**m
    H=S.Poly(D-V,u); G=S.Poly(D*(u+2)-3*u*V,u)
    U=2*n+s; AA=U*(U+2)+u; BB=2*(U+1)
    P=S.Poly(2*n**m*sum(S.binomial(m,j)*AA**(m-j)*BB**j*u**(j//2) for j in range(0,m+1,2))/4**m-2*(n+1)**m*(U**2-u)**m/4**m,u)
    c=S.cancel(P.nth(0)/H.nth(0)); Q=[S.cancel(P.nth(j)-c*H.nth(j)) for j in range(m+1)]
    e=S.cancel(Q[1]/G.nth(1)); T=[S.cancel((Q[j] if j<=m else 0)-e*G.nth(j)) for j in range(m+2)]
    assert Q[0]==T[0]==T[1]==0
    return P,H,G,c,Q,e,T

def subst(f):
    return f.subs({n:a+r,s:2*a+r},simultaneous=True).subs({a:x+1,r:y+1},simultaneous=True)

def polys(f):
    p,q=S.fraction(S.cancel(f)); P=S.Poly(p,x,y); Q=S.Poly(q,x,y)
    if Q.coeff_monomial(1)<0: P=-P; Q=-Q
    return P,Q

def pos(f):
    p,q=polys(f)
    for v in (p,q):
        assert v.coeff_monomial(1)>0 and all(c>0 for _,c in v.terms())

def elevated(p,K):
    out=defaultdict(int)
    for (i,j),v in p.terms():
        for h in range(K+1):
            out[i+h,j+2*(K-h)]+=v*comb(K,h)
    assert all(v>=0 for v in out.values())
    assert p.coeff_monomial(1)>0
    assert out[K,0]>0 and out[0,2*K]>0
    return len([v for v in out.values() if v])

M={2:r*(r+1)*(r+2)*(3*r*r+6*r-4)/15,
   3:r*(r+1)*(r+2)*(3*r**4+12*r**3-24*r+16)/21,
   4:r*(r+1)*(r+2)*(5*r**6+30*r**5+20*r**4-120*r**3-16*r*r+288*r-192)/45}
for j,f in M.items():
    assert f.subs(r,0)==0 and f.subs(r,1)==2
    assert S.expand(f-f.subs(r,r-2)-2*r**(2*j))==0
for m,K in ((2,73),(3,4)):
    P,H,G,c,Q,e,T=coeffs(m)
    low=lambda f:f.subs({n:x+y+2,s:x+1},simultaneous=True)
    mid=lambda f:f.subs(s,n).subs(n,x+1)
    if m==2:
        for f in Q[1:]:pos(low(f));pos(mid(f))
    else:
        for f in (Q[1],-Q[3],Q[1]+(Q[2]+Q[3]*s*s)*(3*s-2)):pos(low(f))
        for f in (Q[1],-Q[3],Q[1]+Q[2]*n*n+Q[3]*n**4):pos(mid(f))
    pos(mid(sum(Q[j]*n**(2*j) for j in range(1,m+1))-n**(2*m)*(n+1)**m))
    pos(subst(-G.nth(1)))
    if m==2:
        for f in T[2:]:pos(subst(f))
    else:
        for f in (T[2],T[2]+T[3]*r*r/2,T[2]+T[3]*r*r+T[4]*r**4):pos(subst(f))
    J1=(4*n*n*a*(2*n+1)/(n+a-1))**m; J0=(n*(n+a)*(n+a+1))**m
    F=J1-J0-(c+e*r*(r+2))*(2*n*a)**m*(r+1)+sum(T[j]*M[j] for j in range(2,m+2))/2
    p,q=polys(subst(F))
    assert q.coeff_monomial(1)>0 and all(v>0 for _,v in q.terms())
    count=elevated(p,K)
    print(f'm={m}: {len(p.terms())}/{len(q.terms())} boundary terms; elevation {K}, {count} positive terms')
for m in (2,3):
    for N in range(1,13):
        row=lambda t:[comb(t+k,k)**m for k in range(t+1)]
        prev,cur,nex=map(row,(N-1,N,N+1))
        for S0 in range(1,2*N+1):
            outer=sum(v*nex[S0-k] for k,v in enumerate(prev) if 0<=S0-k<len(nex))
            middle=sum(v*cur[S0-k] for k,v in enumerate(cur) if 0<=S0-k<len(cur))
            assert outer>middle
print('all exact sign obligations and 312 direct coefficients passed')
