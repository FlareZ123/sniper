"""Exact certificate: numerical log-convexity of rising binomial sums, m=4..7.
Requires Python 3 and SymPy; no floating-point arithmetic. See companion proof.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial
import sympy as S
n,s,u=S.symbols('n s u')

@lru_cache(None)
def polys(m):
    V0=s*(2*n+s)-u; B=2*n; U=2*n+s
    V=2*sum(comb(m,j)*V0**(m-j)*B**j*u**(j//2) for j in range(0,m+1,2))
    D=2*sum(comb(m,j)*V0**(m-j)*B**j*u**((j+1)//2) for j in range(1,m+1,2))
    H=S.Poly(D-V,u); G=S.Poly(D*(u+2)-3*u*V,u)
    W=U*(U+2)+u; K=2*(U+1)
    P=S.Poly(2*n**m*sum(comb(m,j)*W**(m-j)*K**j*u**(j//2) for j in range(0,m+1,2))-2*(n+1)**m*(U**2-u)**m,u)
    A=-H.nth(0); Q=S.Poly(A*P.as_expr()+P.nth(0)*H.as_expr(),u)
    assert Q.nth(0)==0 and G.nth(0)==0
    assert S.expand(G.nth(1)-2*(s*(2*n+s))**(m-1)*(4*m*n-3*s*(2*n+s)))==0
    return P,H,G,Q

# Sparse exact bivariate arithmetic. Exponents are ordered (first,second).
def clean(p):return {t:c for t,c in p.items() if c}
def add(p,q,c=1,shift=(0,0)):
    for (i,j),v in q.items():
        t=(i+shift[0],j+shift[1]);p[t]=p.get(t,0)+c*v
    return p
def mul(p,q):
    z={}
    for (a,b),c in p.items():
        for (i,j),v in q.items():
            t=(a+i,b+j);z[t]=z.get(t,0)+c*v
    return clean(z)
def power(p,k):
    z={(0,0):1}
    while k:
        if k%2:z=mul(z,p)
        k//=2
        if k:p=mul(p,p)
    return z
def scale(p,c):return clean({t:c*v for t,v in p.items()})
def terms(p):return dict(S.Poly(p,n,s).terms())
def strip(p):
    p=clean(p);a=min(i for i,j in p);b=min(j for i,j in p)
    return {(i-a,j-b):v for (i,j),v in p.items()}
def positive(p):
    assert p.get((0,0),0)>0 and all(v>=0 for v in p.values())

def shift(p,A,R):
    p0={}
    for (i,j),c in p.items():
        for k in range(i+1):
            t=(k,j);p0[t]=p0.get(t,0)+c*comb(i,k)*A**(i-k)
    p1={}
    for (i,j),c in p0.items():
        for k in range(j+1):
            t=(i,k);p1[t]=p1.get(t,0)+c*comb(j,k)*R**(j-k)
    return clean(p1)

# n=s+1+y, then s=N+x, output (x,y).
def lowshift(p,N):
    out={}
    for (a,b),c in p.items():
        for j in range(a+1):
            cj=c*comb(a,j)
            for k in range(a-j+1):
                t=(k+b,j);out[t]=out.get(t,0)+cj*comb(a-j,k)
    return shift(clean(out),N,0)

# n=a+r, s=2a+r; output (a,r).
def upper(p):
    out={}
    for (i,j),c in terms(p).items():
        for k in range(i+1):
            c1=c*comb(i,k)
            for l in range(j+1):
                t=(k+l,i+j-k-l);out[t]=out.get(t,0)+c1*comb(j,l)*2**l
    return clean(out)

# Bernstein coefficients of polynomial with ordinary coeff[j] in u on [0,L].
def bern(coeff,L):
    deg=len(coeff)-1
    return [sum(S.Rational(comb(i,j),comb(deg,j))*coeff[j]*L**j for j in range(i+1)) for i in range(deg+1)]

# M_j(r)=sum_{z=-r,-r+2,...,r} z**(2j), exact polynomial by recurrence.
def moment(j):
    a={2*j:F(2)};p={}
    for i in range(2*j,-1,-1):
        c=a.get(i,0)/F(2*(i+1));p[(0,i+1)]=c
        for k in range(i+1):a[k]=a.get(k,0)+c*comb(i+1,k)*(-2)**(i+1-k)
    assert all(v==0 for v in a.values()) and sum(p.values())==2
    return clean(p)

def flux_cert(m):
    P,H,G,Q=polys(m)
    # Full support n>=s+1, s>=20: 9/10 of the second flux cancellation.
    coef=[-10*G.nth(1)*Q.nth(j)+9*Q.nth(1)*G.nth(j) for j in range(1,m+2)]
    for b in bern(coef,s*s):positive(lowshift(strip(terms(b)),20))
    # Midpoint s=n: first flux, all Bernstein coefficients and endpoint.
    x=S.symbols('x')
    def pos1(p):
        t=S.Poly(p,n);e=min(a[0] for a,c in t.terms())
        q=S.Poly.from_dict({(a[0]-e,):c for a,c in t.terms()},n)
        q=S.Poly(q.as_expr().subs(n,x+1),x)
        assert q.eval(0)>0 and all(c>=0 for c in q.coeffs())
    for b in bern([Q.nth(j).subs(s,n) for j in range(1,m+1)],n*n):pos1(b)
    C=n**(2*m)*(n+1)**m;A=-H.nth(0).subs(s,n)
    pos1(Q.as_expr().subs({s:n,u:n*n})-A*4**m*C)
    # Upper support: full second flux cancellation.
    assert S.expand((-G.nth(1)*Q.nth(1)+Q.nth(1)*G.nth(1)))==0
    T=[upper(-G.nth(1)*Q.nth(j)+Q.nth(1)*G.nth(j)) for j in range(2,m+2)]
    for i in range(m):
        b={}
        for j in range(i+1):add(b,T[j],F(comb(i,j),comb(m-1,j)),(0,2*j))
        positive(shift(b,1,1))
    A=scale(upper(H.nth(0)),-1);B=scale(upper(G.nth(1)),-1)
    P0=upper(P.nth(0));Q1=upper(Q.nth(1))
    ar_n={(1,0):1,(0,1):1};ar_a={(1,0):1};ar_r={(0,1):1}
    na={(1,0):2,(0,1):1};nap=add(dict(na),{(0,0):1});nam=add(dict(na),{(0,0):-1})
    two_n1={(1,0):2,(0,1):2,(0,0):1};r1={(0,1):1,(0,0):1};r2={(0,1):1,(0,0):2}
    den=power(nam,m)
    ein=power(scale(mul(mul(power(ar_n,2),ar_a),two_n1),4),m)
    eout=mul(power(mul(mul(ar_n,na),nap),m),den)
    E=scale(mul(mul(A,B),add(ein,eout,-1)),4**m)
    F0=add(mul(B,P0),mul(Q1,mul(ar_r,r2)))
    F0=mul(mul(mul(scale(power(scale(mul(ar_n,ar_a),2),m),4**m),r1),F0),den)
    add(E,F0)
    for j,t in enumerate(T,2):add(E,mul(mul(t,moment(j)),den),F(1,2))
    E=shift(strip(E),1,1);positive(E)
    print(m,'flux/Bernstein certificates PASS; upper boundary terms',len(E),flush=True)

# Univariate integer polynomials, ascending coefficient lists.
def umul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,c in enumerate(p):
        if c:
            for j,d in enumerate(q):z[i+j]+=c*d
    while len(z)>1 and z[-1]==0:z.pop()
    return z
def uadd(p,q,c=1):
    if len(p)<len(q):p.extend([0]*(len(q)-len(p)))
    for i,v in enumerate(q):p[i]+=c*v
    while len(p)>1 and p[-1]==0:p.pop()
    return p
@lru_cache(None)
def prod(m,k,b):
    p=[1]
    for j in range(b,b+k):
        for _ in range(m):p=umul(p,[j,1])
    return p
@lru_cache(None)
def scaled(m,s):
    p=[0]
    for k in range(s+1):
        c=comb(s,k)**m;l=s-k
        uadd(p,umul(prod(m,k,0),prod(m,l,2)),c)
        uadd(p,umul(prod(m,k,1),prod(m,l,1)),-c)
    assert len(p)-1<=m*s-2
    return p
def ushift(p,N):
    q=[0]*len(p)
    for i,c in enumerate(p):
        if c:
            for j in range(i+1):q[j]+=c*comb(i,j)*N**(i-j)
    return q
def upos(p):assert p[0]>0 and all(c>=0 for c in p)
def fixed_cert(m):
    bad={4:[2],5:[2],6:[2,4],7:[2,4,6]}[m]
    for s in range(1,20):
        if s not in bad:upos(ushift(scaled(m,s),s+1))
    L=factorial(7)
    a={s:[c*(L//factorial(s))**m for c in ushift(scaled(m,s),8)] for s in range(1,8)}
    b={s:[min(c,0) for c in a[s]] if s in bad else [0] for s in (2,4,6)}
    prev=[1];cur=[2*c for c in a[1]];upos(cur)
    for s in [3,5,7]:
        nxt=uadd(umul([2*c for c in a[s]],cur),umul(umul(b[s-1],b[s-1]),prev),-1)
        upos(nxt);prev,cur=cur,nxt
    for n in range(1,8):
        R=lambda n:[comb(n+k,k)**m for k in range(n+1)]
        d=uadd(umul(R(n-1),R(n+1)),umul(R(n),R(n)),-1)
        assert len(d)==2*n+1 and d[0]==0
        J=min(n,4);prev=1;cur=2*d[1];assert cur>0
        for s in range(3,2*J,2):
            nxt=2*d[s]*cur-min(d[s-1],0)**2*prev
            assert nxt>0;prev,cur=cur,nxt
        assert all(c>=0 for c in d[2*J:])
    print(m,'fixed degrees and all low-index tridiagonal minors PASS',flush=True)

if __name__=='__main__':
    import sys
    exponents=[int(v) for v in sys.argv[1:]] or list(range(4,8))
    assert all(4<=m<=7 for m in exponents)
    for m in exponents:
        flux_cert(m);fixed_cert(m)
    print('All selected exact certificates PASS')
