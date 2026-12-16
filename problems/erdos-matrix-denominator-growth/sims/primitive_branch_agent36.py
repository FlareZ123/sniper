"""Exact recurrence and algebra regression for the new mixed-forest theorem.
The manuscript, not finite regression, proves primitivity for arbitrary n.
"""
from itertools import combinations
from math import gcd


def states(a, k):
    p, q, f, g, total = 0, 1, 0, 0, 0
    out = []
    for _ in range(k + 1):
        out.append((p, q, f, g, total))
        total += g
        p, q, f, g = q, a*q-p, g, g+q
    return out


def recurrence(a, st, lengths):
    t = [st[i] for i in lengths]
    p = [u[0] for u in t]
    z = [u[0]+u[1] for u in t]
    F = sum(u[2] for u in t)
    b = [u[2]+u[3]-F for u in t]
    d = z[0]*z[1]*z[2]-sum(p[i]*z[(i+1)%3]*z[(i+2)%3] for i in range(3))
    w = []
    for i in range(3):
        j, k = (i+1)%3, (i+2)%3
        w.append(b[i]*(z[j]*z[k]-p[j]*z[k]-p[k]*z[j])+b[j]*p[j]*z[k]+b[k]*p[k]*z[j])
    W = sum(u[3]*v-d*u[4] for u,v in zip(t,w))
    return (a*(a+2)+1)*d+a*W, gcd(d,*w)


def primitive(a, lengths):
    return (all(gcd(i,2*a+1)==1 for i in lengths)
            and all(gcd(2*i+1,2*j+1)==1 for i,j in combinations(lengths,2))
            and not (a%2 and all(i%3==2 for i in lengths)))


def triples(T):
    for r in range(1,T//3+1):
        for s in range(r,(T-r)//2+1):
            yield r,s,T-r-s


def exact_large(n):
    """Returns lex-greatest primitive arms and the proved exact D_n for n>=6000."""
    if n < 6000:
        raise ValueError('Effective global theorem requires n>=6000')
    a, T = n-2, 2*n-4
    for r in range((T-3)//3,0,-1):
        if gcd(r,T+1)!=1:
            continue
        for s in range((T-r-1)//2,r,-1):
            L = r,s,T-r-s
            if primitive(a,L):
                h,g = recurrence(a,states(a,T),L)
                assert g==1
                return L,h
    raise AssertionError('verified witness guarantees nonempty search')


def symbolic():
    import sympy as S
    x,u,v,w,T,C = S.symbols('x u v w T C')
    us=[u,v,w]; a=x+1/x; beta=a-2
    p=[x/(1-x*x)*(1/t-t) for t in us]
    z=[(1-x*t*t)/((1-x)*t) for t in us]
    F=[(1/t+x*t-1-x)/((1+x)*beta) for t in us]
    G=[(x/t+t-1-x)/((1+x)*beta) for t in us]
    b=[F[i]+G[i]-sum(G) for i in range(3)]
    d=S.prod(z)-sum(p[i]*z[(i+1)%3]*z[(i+2)%3] for i in range(3))
    t=[]
    for i in range(3):
        j,k=(i+1)%3,(i+2)%3
        t.append(b[i]*(z[j]*z[k]-p[j]*z[k]-p[k]*z[j])+b[j]*p[j]*z[k]+b[k]*p[k]*z[j])
    W=sum(F[i]*t[i] for i in range(3))-d*(sum(p)-T)/beta
    D=S.cancel(d*u*v*w*(1-x)**3*(1+x))
    U=S.cancel((W-d*T/beta)*u*v*w*(1-x)**3*(1+x)*beta**2)
    s1,s2,s3=S.symbols('s1 s2 s3')
    D0=1-2*x+x*x*(s1*s1+2*s1*s3-s2*s2-2*s2)+(-x**4+2*x**3)*s3*s3
    U0=((2*x**3-2*x*x)*s1*s1+(-2*x**3+2*x)*s1*s2
        +(-2*x**4+2*x**3-2*x*x+2*x)*s1*s3+(2*x*x-2)*s1
        +(2*x*x-2*x)*s2*s2+(2*x**4-2*x*x)*s2*s3
        +(-2*x**3+2*x*x-2*x+2)*s2+(-6*x**3+6*x*x)*s3*s3
        +(6*x**3-6*x)*s3-6*x*x+6*x)
    sym={s1:u+v+w,s2:u*v+u*w+v*w,s3:u*v*w}
    assert S.expand(D-D0.subs(sym))==0
    assert S.expand(U-U0.subs(sym))==0
    X,c=S.symbols('X c')
    poly=S.Poly((C*D0+U0).subs({s1:X+w,s2:c+w*X,s3:c*w}),X)
    assert poly.degree()==2
    assert S.expand(poly.nth(2)-(C*x*x*(1-w*w)-2*x*(x-w)*(w-1)*(x-1)))==0
    assert S.expand(poly.nth(1)+2*(1-w)*(1-x*x)*(1-c*x)*(1+w*x))==0
    print('Exact symmetric expansions and exchange coefficients: PASS')


def regression():
    count=0
    for n in range(8,121):
        a,T=n-2,2*n-4
        st=states(a,T)
        last=-1
        for L in triples(T):
            h,g=recurrence(a,st,L)
            assert (g==1)==primitive(a,L),(n,L,g)
            if n>=13 and L[0]<L[1]<L[2]:
                assert h>last,(n,L)
                last=h
            count+=1
    print('Exact gcd and order regression: PASS',count,'triples')


if __name__=='__main__':
    symbolic()
    regression()
