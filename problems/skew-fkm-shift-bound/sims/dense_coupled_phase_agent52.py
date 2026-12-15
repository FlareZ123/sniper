"""Independent exact Schur/recurrence checks for dense coupled sign phase.
All asserted signs and identities use integers/Fraction. Float is used only
for printing the predicted asymptotic transition and choosing sample points.
The infinite theorem is analytical (uniform product bounds + Stirling).
"""
from fractions import Fraction as Q
from itertools import permutations
from math import factorial, prod, log, sqrt, floor


def rising(x, n):
    if n < 0:
        return Q(1, rising(x+n, -n))
    return prod((Q(x)+j for j in range(n)), start=Q(1))


def falling(x, n):
    return prod((Q(x)-j for j in range(n)), start=Q(1))


def determinant(M):
    n = len(M)
    return sum((-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))
               * prod(M[i][p[i]] for i in range(n))
               for p in permutations(range(n)))


def schur(d, m, u):
    u = Q(u); x = m+u
    X, Y = falling(u,d), Q(1,rising(u+1,d))
    Z, W = falling(u,2*d), Q(1,rising(u+1,2*d))
    A0, B0 = Q(x+1,m+1), Q(m,x)
    C0, E0 = Q(x+2,m+d+2), Q(m-d-1,x-1)
    p = X * Q(x+1,rising(m+1,d+1))
    q = Y * Q(rising(m-d,d+1),x)
    z = Z * Q(rising(x+1,3),rising(m+1,2*d+3))
    v = W * Q(rising(m-2*d-2,2*d+3),rising(x-2,3))
    delta = Q(u,(m+1)*x)
    D = 1+(C0-A0)*(E0-B0)/delta
    U = 2*C0-A0-B0*(C0-A0)**2/delta
    L = 2*E0-B0-A0*(E0-B0)**2/delta
    A, B, C, E = p*q, z*v, z*q*q, p*p*v
    T = (1-p*q*D)**2-(z-p*p*U)*(v-q*q*L)
    assert T==1-2*D*A+(D*D-U*L)*A*A-B+L*C+U*E
    return T, delta, (p,q,z,v,A0,B0,C0,E0), (D,U,L), (A,B,C,E), (X,Y,Z,W)


def compare_matrix(d,m,u):
    u=Q(u); x=m+u; shifts=(2*d,d,d,0)
    T,delta,(p,q,z,v,a,b,c,e),_,_,_=schur(d,m,u)
    M=[]
    for i in range(4):
        row=[]
        for j in range(4):
            D=shifts[i]-shifts[j]
            row.append(falling(u,D)*rising(x+1,j-i)/rising(m+1,D+j-i)
                       if D>=0 else rising(x+1,j-i)/(rising(u+1,-D)*rising(m+1,D+j-i)))
        M.append(row)
    assert M==[[1,p,p*c,z],[q,1,a,p*c],[q*e,b,1,p],[v,q*e,q,1]]
    assert determinant(M)==delta*T
    O=[]
    t=-m-u
    for i in range(4):
        row=[]
        for j in range(4):
            D=shifts[i]-shifts[j]
            row.append(Q(prod(t+k for k in range(i-j,m+D)),factorial(m+D-i+j)))
        O.append(row)
    center=O[0][0]
    assert determinant(O)==center**4*delta*T


def independent_recurrence():
    n=64; d=64*n; m=192*n; u2=4*n+3; x2=2*m+u2
    N=prod(u2-2*j for j in range(2*d))*prod(x2+2*j for j in (1,2,3))*factorial(m)**3
    E=prod((u2+2*j)**2 for j in range(1,d+1))*2*x2*x2*factorial(m-d-1)**2*factorial(m+2*d+3)
    assert N>4*E>0
    num=[(2,Q(5,2)+i) for i in range(2)]*3 + [(126,Q(-3,2)+i) for i in range(126)] + [(192,Q(1)+i) for i in range(192)]*3
    den=[(66,Q(5,2)+i) for i in range(66)]*2+[(128,Q(i)) for i in range(128)]*2+[(320,Q(4)+i) for i in range(320)]
    assert len(num)==len(den)==708
    aa=[c/s for s,c in num]; bb=[c/s for s,c in den]
    lead=Q(prod(s for s,c in num),prod(s for s,c in den))
    assert lead>Q(9,4)
    assert sum(aa)-sum(bb)==-1
    assert min(aa)/64>=-Q(1,2) and min(bb)>=0 and sum(x*x for x in aa)<716
    assert lead*(1-Q(1,64)-Q(716,64**2))>Q(9,5)
    assert 20*(1+4096*64)*Q(3,5)**31<1
    assert Q(65,64)**2*Q(3,5)<1
    assert 3**348*7**63>11**66*2**128*5**160
    T,_,_,_,_,_=schur(d,m,Q(u2,2))
    assert T<0
    print('Independent n=64 negative evaluation and all exact recurrence constants: PASS')


def product_bound_checks():
    checks=0
    for d in range(2,20):
        for m in (2*d+3,3*d,5*d,10*d):
            if m<2*d+3: continue
            rho=1-Q(d,m+2*d+3)
            lo=rising(m-2*d-2,2*d+3); hi=rising(m+1,2*d+3)
            mid=rising(m+1,d+1); bot=rising(m-d,d+1)
            assert Q(bot,mid)<=rho**(d+1)
            assert Q(lo,hi)<=rho**(2*d+3)
            assert Q(lo,mid**2)<=m*rho**(2*d+2)
            assert Q(bot**2,hi)<=rho**(2*d+2)/m
            for u in (Q(1,2),Q(d,3),Q(d-1,2),Q(3*d,2),Q(7*d),Q(10**8)):
                T,delta,_,_,(A,B,C,E),(X,Y,Z,W)=schur(d,m,u)
                x=m+u
                assert abs(X*Y)<=1 and abs(Z*W)<=1 and X*X*W<=(X*Y)**2
                if u>=Q(d-1,2): assert abs(Z*Y*Y)<=abs(X*Y)
                assert abs(A)<=Q(x+1,x)*rho**(d+1)
                assert abs(B)<=Q(rising(x+1,3),rising(x-2,3))*rho**(2*d+3)
                assert abs(x*E)<=Q((x+1)**2,(x-2)*(x-1))*m*rho**(2*d+2)
                assert abs(C/x)<=abs(Z*Y*Y)*Q(rising(x+1,3),x**3)*rho**(2*d+2)/m
                checks+=1
    print('Exact uniform-product and Schur expansion checks:',checks)
    for d in range(1,8):
        for m in (2*d+3,3*d+5):
            for u in (Q(1,2),Q(3,2),Q(d,3),Q(d),Q(2*d-1),Q(10*d)):
                compare_matrix(d,m,u)
    print('Independent original determinant comparisons: 84')


def g(a): return 3*a*log(a)+(2-a)*log(2-a)-2*(1+a)*log(1+a)
def h(k): return 3*k*log(k)-2*(k-1)*log(k-1)-(k+2)*log(k+2)
def phase_center(d,m):
    k=m/d; l,r=1e-12,.5
    for _ in range(70):
        a=(l+r)/2
        if g(a)+h(k)>0:l=a
        else:r=a
    a=(l+r)/2; beta=log((2-a)*(1+a)**2/a**3)
    K=2*sqrt(a)*(k+a)*k**1.5*(k-1)/((1+a)*sqrt(2-a)*(k+2)**3.5)
    return d*a+(log(d)+log(K))/beta


def phase_diagnostics():
    # Float only chooses points; exact Fraction arithmetic asserts signs.
    for d,m in ((128,384),(256,768),(512,1536),(1024,3072),(512,1280),(512,5120)):
        v=phase_center(d,m)
        neg=Q(3,2)+2*floor((v-3-1.5)/2)
        pos=Q(3,2)+2*(floor((v+3-1.5)/2)+1)
        if neg>0:
            assert schur(d,m,neg)[0]<0
        assert schur(d,m,pos)[0]>0
        assert schur(d,m,Q(10**8))[0]>0
        print(f'd={d}, m={m}, predicted center {v:.5f}; exact sample signs checked at {neg}, {pos}, 10^8')


if __name__=='__main__':
    independent_recurrence()
    product_bound_checks()
    phase_diagnostics()
    print('PASS (finite exact diagnostics; asymptotic conclusion uses analytical proof)')
