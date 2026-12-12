#!/usr/bin/env python3
"""Central Laguerre reduction: exact Python integers and optional SymPy QQ[x].
Run: python fisk_central_director.py 2 80
"""
from math import comb, factorial, prod
from fractions import Fraction
import sys

def trim(p):
    while len(p)>1 and p[-1]==0:p.pop()
    return p

def add(a,b,sgn=1):
    p=[0]*max(len(a),len(b))
    for i,x in enumerate(a):p[i]+=x
    for i,x in enumerate(b):p[i]+=sgn*x
    return trim(p)

def mul(a,b):
    # Every coefficient is strictly smaller than base/2 in absolute value.
    if a==[0] or b==[0]:return [0]
    shift=max(abs(x).bit_length() for x in a)+max(abs(x).bit_length() for x in b)+min(len(a),len(b)).bit_length()+2
    base=1<<shift; mask=base-1; half=base>>1
    def enc(p):
        z=0
        for x in reversed(p):z=(z<<shift)+x
        return z
    z=enc(a)*enc(b); out=[]
    for _ in range(len(a)+len(b)-1):
        c=z&mask
        if c>=half:c-=base
        out.append(c);z=(z-c)>>shift
    assert z==0
    return trim(out)

def powp(p,k):
    z=[1]
    for _ in range(k):z=mul(z,p)
    return z

def diff(a):return trim([i*a[i] for i in range(1,len(a))] or [0])

def divconst(a,b):
    out=[]
    for x in a:
        q,r=divmod(x,b); assert not r; out.append(q)
    return trim(out)

def divexact(a,b):
    a=a[:]; q=[0]*(len(a)-len(b)+1)
    assert b[-1]==1
    for j in range(len(q)-1,-1,-1):
        q[j]=a[j+len(b)-1]
        if q[j]:
            for i,v in enumerate(b):a[i+j]-=q[j]*v
    assert not any(a)
    return trim(q)

def lag(n,alpha):return [factorial(n)//factorial(i)*comb(n+alpha,n-i) for i in range(n+1)]

def factors(N):
    T=N**2*(N-1)*(N+5)**2*(N+6)*(2*N+5)
    A=53606*N**4+536060*N**3-2462525*N**2-19013375*N-46782750
    B=10319*N**6+154785*N**5+2355229*N**4+17102915*N**3+21343500*N**2-90945500*N-312312000
    return [(-T,238140000),(T*(373*N*N+1865*N+5250),5501034000000),
            (T*A,643620978000000000),(-T*B,108128324304000000000)]

def order5(N):
    assert N>=2
    r=lag(N,4); B=N*(N+4); A=[B*x for x in lag(N-1,4)]; rp=diff(r)
    As={1:A}
    for j in range(1,5):
        A=add(mul(A,rp),divconst(mul(r,diff(A)),j),-1);As[j+1]=A
    H=divexact(add(mul(As[3],As[5]),mul(As[4],As[4]),-1),powp(r,3))
    assert len(H)==5*(N-2)+1 and all(x>0 for x in H)
    assert H[-1]==(N-1)*(N+3)*B*B
    D=mul(H,powp([(-1)**i*x for i,x in enumerate(r)],5))
    C=[(-1)**j*D[2*j+1] for j in range(len(D)//2)]
    signs=[1 if x>0 else -1 for x in C if x]
    v=sum(a!=b for a,b in zip(signs,signs[1:]))
    assert C[0]<0 and C[-1]<0
    assert [Fraction(c,r[0]**10) for c in C[:4]]==[Fraction(a,b) for a,b in factors(N)]
    return v, tuple(j for j in range(1,len(C)) if C[j]*C[j-1]<0)

def symbolic_and_direct():
    import sympy as sp
    N=sp.symbols('N')
    L=12
    r=[sp.expand(sp.prod(N-i for i in range(k))/(sp.factorial(k)*sp.rf(5,k))) for k in range(L+1)]
    S1=[N]
    for k in range(1,L+1):
        S1.append(sp.expand((N-k)*r[k]-sum(r[i]*S1[k-i] for i in range(1,k+1))))
    S={j:[sp.expand((-1)**(j-1)*comb(i+j-1,j-1)*S1[i+j-1]) for i in range(8)] for j in [3,4,5]}
    def series_mul(a,b):
        return [sp.expand(sum(a[i]*b[k-i] for i in range(k+1) if i<len(a) and k-i<len(b))) for k in range(8)]
    P=series_mul(r,[(-1)**i*v for i,v in enumerate(r)])
    P5=[1]
    for i in range(5):P5=series_mul(P5,P)
    J=[sp.expand(a-b) for a,b in zip(series_mul(S[3],S[5]),series_mul(S[4],S[4]))]
    D=series_mul(P5,J)
    for i,(a,b) in enumerate(factors(N)):assert sp.expand(b*(-1)**i*D[2*i+1]-a)==0
    print('PASS 4 symbolic polynomial identities',flush=True)
    x=sp.symbols('x')
    def p(n,a):return sp.Poly(sum(factorial(n)//factorial(i)*comb(n+a,n-i)*x**i for i in range(n+1)),x,domain=sp.QQ)
    def central(m,n):
        k=m//2
        if m==1:return p(n,0)
        if n==0:return sp.Poly(1,x,domain=sp.QQ)
        N=n+k-(m%2==0)
        r=p(N,m-1); A={1:N*(N+m-1)*p(N-1,m-1)}
        for j in range(1,2*k+2):A[j+1]=A[j]*r.diff()-r*A[j].diff().mul_ground(sp.Rational(1,j))
        d=3 if m%2 else 2
        E=sp.Matrix(k,k,lambda i,j:(A[d+i+j]+r**2 if d==2 and i==j==0 else A[d+i+j]).as_expr())
        numerator=sp.Poly(E.det(method='domain-ge'),x,domain=sp.QQ)
        return numerator.exquo(r**(k*(d+k-1)-m)).monic()
    def direct(m,n):
        ps=[p(n+j,m-1) for j in range(m)]
        W=sp.Matrix(m,m,lambda i,j:ps[j].diff((x,i)).as_expr())
        return sp.Poly(W.det(method='domain-ge'),x,domain=sp.QQ).mul_ground(sp.Rational(1,prod(factorial(i) for i in range(m))))
    for m in range(1,9):
        for n in range(5):assert central(m,n)==direct(m,n),(m,n)
    for n in range(5,9):assert central(5,n)==direct(5,n)
    print('PASS 44 exact polynomial equalities',flush=True)

if __name__=='__main__':
    lo=int(sys.argv[1]) if len(sys.argv)>1 else 2
    hi=int(sys.argv[2]) if len(sys.argv)>2 else 80
    symbolic_and_direct()
    counts={}
    for N in range(lo,hi+1):
        v,changes=order5(N);counts[v]=counts.get(v,0)+1
        assert v==4 or (N==3 and v==6),(N,v,changes)
        if N<=10 or N%10==0 or v>5:print(N,v,changes,flush=True)
    print('PASS range',lo,hi,'variation histogram',counts,flush=True)
