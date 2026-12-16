"""Exact beta-polynomial positivity certificate; run without Python -O."""
from sympy.polys.rings import ring
from sympy import QQ
import sympy as S

R,h,x,z=ring('h,x,z',QQ)
u=z

def even(p):
    assert all(c%2==0 for a,b,c in p)
    return R.from_dict({(a,b,c//2):v for (a,b,c),v in p.items()})

def coeff(p,j):
    return R.from_dict({(a,b,0):v for (a,b,c),v in p.items() if c==j})

def positive(label,p):
    assert all(v>=0 for v in p.values()) and p.get((0,0,0),0)>0, label
    print(label,len(p))

for mode in ('low','high'):
    s=x+8
    n=s+h+(mode=='high')
    N=n+1
    k,l=(s+z)/2,(s-z)/2
    if mode=='low':
        def minus(i): return (N-i)**2*(n-i)**2
        def mid(i): return n*(N-i)**2*(n+i)
        def plus(i): return n*N*(n+i)*(n+i+1)
        d=k**3*(N-l)**2*(n+l)
        b=l**3*(N-k)**2*(n+k)
    else:
        def minus(i): return n*N*(n-i)**3*(N-i)**3
        def mid(i): return n**2*N*(N-i)**3*(2*n-i)*(2*n-1-i)
        def plus(i): return n**2*N**2*(2*n+2-i)*(2*n+1-i)*(2*n-i)*(2*n-1-i)
        d=k**2*(2*n-1-k)*(N-l)**3
        b=l**2*(2*n-1-l)*(N-k)**3
    P=even(minus(k)*plus(l)+minus(l)*plus(k)-2*mid(k)*mid(l))
    D,V=even(z*(d-b)),even(d+b)
    H=D-V
    G=D*(u+2)-3*u*V
    assert coeff(G,0)==0
    L=R.from_dict({(a,b,c-1):v for (a,b,c),v in G.items()})
    assert max(e[2] for e in L)==3
    H0,P0=coeff(H,0),coeff(P,0)
    positive(mode+' -H0',-H0)
    Q=-H0*P+P0*H
    assert coeff(Q,0)==0
    assert max(e[2] for e in Q)==(3 if mode=='low' else 5)
    A,B,C,E,F=[coeff(Q,i) for i in range(1,6)]
    L0,L1,L2,L3=[coeff(L,i) for i in range(4)]
    T=E*L1-B*L3
    positive(mode+' L1',L1)
    positive(mode+' AL1-BL0',A*L1-B*L0)
    positive(mode+' -T',-T)
    positive(mode+' CL1-BL2+Ts2',C*L1-B*L2+T*s*s)
    if mode=='low':
        assert F==0
    else:
        positive(mode+' F',F)

n,h=S.symbols('n h')
def choose(v,k):
    return S.prod(v-j for j in range(k))/S.factorial(k)
def a(v,k):
    return choose(v,k)**2*choose(v+k,k)
def f(v,k):
    return choose(v,k)**2*S.prod((v-j)/(2*v-j) for j in range(k))

for s in range(1,8):
    p=S.Poly(sum(a(n-1,k)*a(n+1,s-k)-a(n,k)*a(n,s-k) for k in range(s+1)),n)
    pp=S.Poly(p.as_expr().subs(n,s+h),h)
    assert all(c>=0 for c in pp.all_coeffs()) and pp.nth(0)>0
    print('low small',s,pp.degree(),pp.nth(0))

for s in range(8):
    p=S.cancel(n*(2*n+1)/((n+1)*(2*n-1))*sum(f(n-1,k)*f(n+1,s-k) for k in range(s+1))-sum(f(n,k)*f(n,s-k) for k in range(s+1)))
    num,den=S.fraction(S.cancel(p.subs(n,s+1+h)))
    aa,bb=S.Poly(num,h),S.Poly(den,h)
    assert all(c>=0 for c in aa.all_coeffs()) and all(c>=0 for c in bb.all_coeffs())
    assert aa.nth(0)>0 and bb.nth(0)>0
    print('high small',s,len(aa.terms()),len(bb.terms()))
print('All beta certificates passed.')
