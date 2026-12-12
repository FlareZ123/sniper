"""Exact finite diagnostics for the ratio and jet reduction. Python 3 + SymPy.
Not a uniform proof of higher-Wronskian stability.
"""
from math import comb, factorial
from fractions import Fraction

def conv(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b): z[i+j]+=u*v
    return z

def sub(a,b):
    z=[(a[i] if i<len(a) else 0)-(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]
    while z and z[-1]==0: z.pop()
    return z

def add(a,b): return sub(a,[-x for x in b])
def sc(a,k): return [k*x for x in a]
def sd(a): return [i*x for i,x in enumerate(a)]
def diff(a): return [i*x for i,x in enumerate(a) if i]
def mod(a):
    z=conv(a,[(-1)**i*x for i,x in enumerate(a)])
    assert all(x==0 for x in z[1::2])
    return [(-1)**i*x for i,x in enumerate(z[::2])]
def pos_lag(n,c): return [factorial(n)//factorial(k)*comb(n+c-1,n-k) for k in range(n+1)]
def neg_lag(m,c): return [factorial(m)//factorial(k)*comb(c-k,m-k) for k in range(m+1)]
def boundary(q,r):
    P,T=mod(q),mod(r)
    W=sub(conv(diff(r),q),conv(r,diff(q)))
    K=mod(W)
    N=sub(conv(diff(T),P),conv(T,diff(P)))
    H=add(conv(K,K),add(conv(N,K),sc(sub(conv(sd(N),K),conv(N,sd(K))),2)))
    return K,N,H

def main():
    for n in range(1,51):
        q,r=pos_lag(n,3),pos_lag(n+1,3)
        P=mod(q)
        for j in range(1,n+1):
            assert P[j]*j*(2*j+2)*(j+2)*(2*j+1)==P[j-1]*(n-j+1)*(n+j+2)
        K,N,H=boundary(q,r)
        assert min(K)>0 and min(H)>=0 and H[0]>0,(n,H)
    print('Reflected c=3: modulus recurrence and boundary certificate n=1..50 PASS')
    for d in range(1,8):
        for m in range(1,21):
            c=2*m+d;q,r=neg_lag(m,c),neg_lag(m+1,c)
            P=mod(q)[::-1]
            for k in range(1,m+1):
                assert P[k]*k*(k+d)==P[k-1]*(m-k+1)*(m+k+d)*(2*k+d-1)*(2*k+d)
            K,N,H=boundary(q,r)
            assert min(K)>0 and min(N)>=0 and len(N)==len(K)
            assert all(N[i]*K[i-1]>=N[i-1]*K[i] for i in range(1,len(K)))
    print('Negative parameter: recurrence and ratio monotonicity m=1..20,d=1..7 PASS')
    import sympy as sp
    x=sp.Symbol('x')
    for m in range(1,5):
        for n in range(0,5):
            M=m+n-1
            ck=lambda k: sum(Fraction(comb(M,k-l),factorial(l))*x**l for l in range(max(0,k-M),k+1)) if k>=0 else 0
            G=sp.Poly(sp.Matrix([[ck(n+j-i) for j in range(m)] for i in range(m)]).det(method='domain-ge'),x)
            ps=[sum(a*x**i for i,a in enumerate(pos_lag(n+j,m))) for j in range(m)]
            W=sp.Poly(sp.Matrix([[sp.diff(p,x,i) for p in ps] for i in range(m)]).det(method='domain-ge'),x)
            assert G.monic()==W.monic(),(m,n)
    print('Toeplitz/Wronskian monic identity: m=1..4,n=0..4 PASS')
if __name__=='__main__': main()
