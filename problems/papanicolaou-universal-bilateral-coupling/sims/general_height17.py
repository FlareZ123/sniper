"""Exact rational arbitrary-two-shift coefficients via stable tree moments."""
from fractions import Fraction as F
from math import comb, gcd

J = 7
def mul(a,b,n=J):
    out=[F(0)]*(n+1)
    for i,x in enumerate(a[:n+1]):
        for j,y in enumerate(b[:n+1-i]):
            out[i+j]+=x*y
    return out
def power(a,k,n=J):
    out=[F(1)]+[F(0)]*n
    for _ in range(k): out=mul(out,a,n)
    return out
def binom(n,j):
    out=F(1)
    for k in range(j): out*=F(n-k,k+1)
    return out
def catalan(n): return comb(2*n,n)//(n+1)
def moment(p,q,j):
    g=gcd(p,q); P,Q=p//g,q//g; d=(P+Q)*j
    a={t:j*(Q*(-p)**t+P*q**t) for t in range(2,7)}
    return [F(1),F(0),F((2*d-1)*a[2],6),F(0),
        F((4*d*d-1)*(7*a[2]**2-2*a[4]),360),F(0),
        F((2*d-1)*(2*d+1)*(2*d+3)*(24*a[6]-90*a[4]*a[2]+8*a[3]**2+93*a[2]**3),45360),F(0)]
def coefficients(p,q):
    g=gcd(p,q); P,Q=p//g,q//g; L=P+Q; k=2*L-1
    def N(j):return catalan(L*j-1)*comb(L*j,P*j)
    A=N(1)
    al=[F(0)]+[F(N(j),A**j) for j in range(1,J+2)]
    m=[[]]+[moment(p,q,j) for j in range(1,J+2)]
    def eq(Y):
        out=[F(0)]*(J+1)
        for j in range(1,J+2):
            c=mul(power(Y,j,J+1-j),m[j],J+1-j)
            for i,v in enumerate(c):out[i+j-1]+=al[j]*v
        return out
    Y=[F(1)]+[F(0)]*J
    for i in range(1,J+1):Y[i]=-eq(Y)[i]
    assert eq(Y)==[F(1)]+[F(0)]*J
    W=[[F(0)]*(J+1) for _ in range(J+1)]
    for j in range(J+1):
        for a in range(j+1):W[j][j-a]=Y[a]*binom(k-a,j-a)
    S=[[F(0)]*(2*J+1) for _ in range(J+1)]
    for h in range(J+1):
        for j in range(h+1):
            c=mul(W[j],W[h-j],2*J)
            for i,v in enumerate(c):S[h][i]+=(-1)**j*v
        if h%2:assert not any(S[h])
        else:S[h]=[(-1)**(h//2)*x for x in S[h]]
    def add(*terms):return [sum(c*v[i] for c,v in terms) for i in range(2*J+1)]
    s2s2=mul(S[2],S[2],2*J)
    Qp=add((F(1,2),S[2])); Up=add((F(1,2),S[4]),(F(-1,8),s2s2))
    Vp=add((F(1,2),S[6]),(F(-1,4),mul(S[2],S[4],2*J)),(F(1,16),mul(s2s2,S[2],2*J)))
    def evaluate(poly,t):return sum(c*t**i for i,c in enumerate(poly))
    def derivative(poly,t):return sum(i*c*t**(i-1) for i,c in enumerate(poly) if i)
    t0=al[2]/k; t2=-derivative(Up,t0)/k
    D=evaluate(Qp,t0); U=evaluate(Up,t0); V=evaluate(Vp,t0)-derivative(Up,t0)**2/(2*k)
    assert D==m[1][2]+al[3]-F(3*k+1,2*k)*al[2]**2
    a=-D/k
    b=-(binom(k,2)*a*a+(k-2)*D*a+U)/k
    c=-(k*(k-1)*a*b+binom(k,3)*a**3+D*((k-2)*b+binom(k-2,2)*a*a)+(k-4)*U*a+V)/k
    return (A,k,a,b,c,t0,t2)
if __name__=='__main__':
    assert coefficients(2,1)==(6,5,F(-128,9),F(29675801,6480),F(-7720656925,1944),F(7,2),F(-1855,3))
    assert coefficients(1,1)==(2,3,F(-49,12),F(981,4),F(-208295891,5184),F(5,2),F(-305,4))
    for p,q in [(1,1),(2,1),(3,1),(3,2),(4,2)]:print(p,q,*coefficients(p,q))
