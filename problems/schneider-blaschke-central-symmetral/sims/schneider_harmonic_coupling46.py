#!/usr/bin/env python3
"""Independent exact polynomial-moment replay of Agent46 harmonic coupling.
No numerical quadrature or dependencies. The analytic proofs are in im-results.
"""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import product
from math import comb, prod

Z = (0, 0, 0, 0)
def add(*ps):
    out = {}
    for p in ps:
        for a,b in p.items():
            out[a] = out.get(a, 0) + b
    return {a:b for a,b in out.items() if b}
def scale(p,c):
    return {a:b*c for a,b in p.items() if b*c}
def mul(p,q):
    out = {}
    for a,b in p.items():
        for c,d in q.items():
            e=tuple(i+j for i,j in zip(a,c))
            out[e]=out.get(e,0)+b*d
    return {a:b for a,b in out.items() if b}
def diff(p,i):
    out={}
    for a,b in p.items():
        if a[i]:
            e=list(a); e[i]-=1
            out[tuple(e)]=b*a[i]
    return out
def dot(v,w):
    return add(*(mul(a,b) for a,b in zip(v,w)))
def grad(p):
    return [diff(p,i) for i in range(4)]
def hess(p):
    return [diff(diff(p,i),j) for i,j in product(range(4),repeat=2)]
def lap(p):
    return add(*(diff(diff(p,i),i) for i in range(4)))
@lru_cache(None)
def power(p,n):
    # p supplied as a tuple of monomial/coefficient pairs
    if n==0: return {Z:1}
    return mul(dict(p),power(p,n-1))
def pw(p,n): return power(tuple(sorted(p.items())),n)
X=[{tuple(int(i==j) for j in range(4)):1} for i in range(4)]
R2=add(*(mul(x,x) for x in X))
@lru_cache(None)
def moment(a):
    if any(v%2 for v in a): return Q(0)
    # normalized sphere S^3: E x_1^(2a1)... = prod((1/2)_ai)/(2)_sum ai
    s=sum(a)//2
    return Q(prod(prod(range(1,v,2)) for v in a),prod(range(4,4+2*s,2)))
def integral(p):
    return sum((c*moment(a) for a,c in p.items()),Q(0))
def eig(n): return n*(n+2)
def alpha(n): return eig(n)-3
def K(l,m,n):
    a,b,c=map(eig,(l,m,n))
    return Q(a*b)-Q((a+b-c)**2,4)-a-b-c+6

def harmonic_projection(p,l):
    # Top Fischer projection: H_l = sum_j c_j r^(2j) Delta^j p.
    # Delta(r^(2j) h_{l-2j}) = r^(2j) Delta h + 4j(l-j+1) r^(2j-2) h, n=4.
    c=Q(1); deriv=p; out=p
    for j in range(1,l//2+1):
        deriv=lap(deriv)
        c=-c/Q(4*j*(l-j+1))
        out=add(out,scale(mul(pw(R2,j),deriv),c))
    assert not lap(out), (l,out)
    return out
@lru_cache(None)
def harm(l,mode):
    if mode==0:
        # Re(x0 + i*x1)^l
        return {(l-k,k,0,0):(-1)**(k//2)*comb(l,k) for k in range(0,l+1,2)}
    if mode==1:
        # axisymmetric Gegenbauer U_l, homogenized
        return add(*(scale(mul(pw(X[0],l-2*j),pw(R2,j)),(-1)**j*comb(l-j,j)*2**(l-2*j)) for j in range(l//2+1)))
    # An anisotropic harmonic projection of a product of integer linear forms.
    a=add(X[0],X[1],scale(X[3],2))
    b=add(X[1],scale(X[2],-1),X[3])
    return harmonic_projection(mul(pw(a,l//2),pw(b,l-l//2)),l)

def literal_B(f,g,l,m):
    # Q_f=P Hess_R4(f) P +(1-l) f P on |x|=1, P=I-xx^T.
    # Euler: Hess(f)x=(l-1)grad(f), x^T Hess(f)x=l(l-1)f.
    fg=mul(f,g)
    tangent_hess_inner=add(dot(hess(f),hess(g)),
        scale(dot(grad(f),grad(g)),-2*(l-1)*(m-1)),
        scale(fg,l*(l-1)*m*(m-1)))
    # trace(P Hess f) = -l(l-1) f for harmonic f.
    qinner=add(tangent_hess_inner,
        scale(fg,-(1-m)*l*(l-1)-(1-l)*m*(m-1)+3*(1-l)*(1-m)))
    return add(scale(fg,(3-eig(l))*(3-eig(m))),scale(qinner,-1))

def main():
    triples=0; nonzero=0; forbidden=0
    for l,m in product((1,3,5,7,9),repeat=2):
        for mode in (0,1,2):
            f=harm(l,mode); g=harm(m,(mode+1)%3)
            assert not lap(f) and not lap(g)
            lhs=literal_B(f,g,l,m); fg=mul(f,g)
            for n in sorted(set((0,2,4,6,8,abs(l-m),l+m,l+m+2))):
                phi=harm(n,1 if mode==0 else mode)
                assert not lap(phi)
                gaunt=integral(mul(phi,fg))
                actual=integral(mul(phi,lhs))
                assert actual==K(l,m,n)*gaunt,(l,m,n,mode,actual,K(l,m,n)*gaunt)
                triples+=1
                nonzero+=bool(gaunt)
                if n<abs(l-m) or n>l+m:
                    assert not gaunt and not actual
                    forbidden+=1
    assert nonzero>100
    signs=0
    for l in range(3,102,2):
        assert K(l,l,0)==-2*alpha(l)
        assert K(l,l,2)==6*alpha(l)
        for m in range(3,102,2):
            assert K(l,m,l+m)==2*(l-1)*(m-1)*(l+m+3)
            for n in range(max(2,abs(l-m)),l+m+1,2):
                k=K(l,m,n)
                assert k>0 and k==K(n,m,l)
                signs+=1
    assert [K(3,l,6) for l in (5,7,9)]==[432,600,240]
    assert sum(K(3,l,6)**2/(alpha(3)*alpha(l)) for l in (5,7,9))==1036
    assert 49*1036<226**2
    ks=list(range(-6,7,2))
    assert 7*sum((k*k-46)**2 for k in ks)==53508<232**2
    assert 7*sum((1-k*k)**2 for k in ks)==20433<143**2
    assert Q(630+35*232,64)<137
    assert Q(99,50)**2<Q(63,16)
    assert Q(226,115)+Q(137,13225)<Q(99,50)
    assert Q(226,130)+Q(137,16900)+Q(219,1000)*(1+Q(1,16900))<Q(99,50)
    eps=Q(1,100)
    assert (1+Q(3,2)*eps)/(1-eps)**3<Q(11,10)
    assert 3+3*eps+eps**2<Q(304,100)
    assert Q(11,10)*Q(304,100)+Q(3,2)*143<219
    print(f"PASS: {triples} literal polynomial integrations ({nonzero} nonzero, {forbidden} forbidden), {signs} positive admissible triples, all rational tail margins.")
if __name__=="__main__": main()
