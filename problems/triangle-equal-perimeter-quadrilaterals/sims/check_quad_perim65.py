"""Exact rational-side regression for the acute equiarclength construction.
The proof handles all nondegenerate real triangles; this is a finite check only.
Coordinates use the basis (B-A,C-A), with its exact rational Gram matrix.
"""
from fractions import Fraction as Q
from itertools import product


def add(v, w): return tuple(a+b for a,b in zip(v,w))
def sub(v, w): return tuple(a-b for a,b in zip(v,w))
def scale(v, s): return tuple(a*s for a in v)
def det(v,w): return v[0]*w[1]-v[1]*w[0]


def verify(a,b,c):
    a,b,c = map(Q,(a,b,c))
    assert a>=b>=c>0 and a<b+c
    P=a+b+c; t=P/3; L=max(a-t,t-c)
    A=(Q(0),Q(0)); B=(Q(1),Q(0)); C=(Q(0),Q(1))
    H=(a*a+c*c-b*b)/2
    def dot(v,w):
        x,y=v; u,z=w
        return a*a*x*u+H*(x*z+y*u)+c*c*y*z
    def cut(x):
        u=x+t-a; w=t-x
        return ((x/a,Q(0)),(1-u/b,u/b),(Q(0),w/c))
    def signs(x):
        V=cut(x)
        assert det(sub(V[1],V[0]),sub(V[2],V[0]))>0
        return [dot(sub(V[(i+1)%3],V[i]),sub(V[(i+2)%3],V[i])) for i in range(3)]
    lsign,rsign=signs(L),signs(t)
    assert lsign[1]>0 and rsign[0]>0 and rsign[2]>0
    if a<=31*c/20: assert min(rsign)>0
    def test(x):
        X,Y,Z=cut(x)
        U,V=sub(Y,X),sub(Z,X)
        uu,vv,uv=dot(U,U),dot(V,V),dot(U,V)
        delta=uu*vv-uv*uv
        assert delta>0
        if min(uv,uu-uv,vv-uv)<=0: return False
        alpha=vv*(uu-uv)/(2*delta); beta=uu*(vv-uv)/(2*delta)
        assert alpha>0 and beta>0 and alpha+beta<1
        O=add(X,add(scale(U,alpha),scale(V,beta)))
        r2=dot(sub(O,X),sub(O,X))
        assert r2==dot(sub(O,Y),sub(O,Y))==dot(sub(O,Z),sub(O,Z))
        if a>=31*c/20: assert 4*r2>=(t*a/(2*b))**2
        high=t>=2*c or 4*r2>(2*c-t)**2
        if a>=31*c/20: assert high
        if not high: return False
        if not L<x<t: return False
        for W in [(A,X,O,Z),(B,Y,O,X),(C,Z,O,Y)]:
            assert all(det(sub(W[(i+1)%4],W[i]),sub(W[(i+2)%4],W[(i+1)%4]))>0 for i in range(4))
        return True
    # The right endpoint is acute in the small-ratio case, with strict high-q.
    # In the other case, any acute triple is high-q. Search exact dyadic points.
    lo,hi=L,t
    left_acute=min(lsign)>0; right_acute=min(rsign)>0
    found=False
    for _ in range(1000):
        x=(lo+hi)/2
        if test(x): found=True; break
        sx=signs(x)
        if right_acute: lo=x
        elif left_acute: hi=x
        elif sx[1]<=0: hi=x
        else: lo=x
    assert found, (a,b,c)
    # Rational surrogate for arbitrary real q>2c; exact strip identities.
    D=P-2*c; q=2*c+c/17
    levels=[Q(1)]
    for _ in range(8):
        levels.append((q+D*levels[-1])/P)
        assert levels[-1]>levels[-2]
    for m in (1,3,8):
        s=1/levels[m]
        v=[s*y for y in levels[:m+1]]
        assert 0<v[0]<v[-1]==1
        assert all(P*y-D*x==s*q for x,y in zip(v,v[1:]))


def main():
    triples=[(a,b,c) for a in range(1,31) for b in range(1,a+1)
             for c in range(1,b+1) if a<b+c]
    triples += [(10**k,10**k,1) for k in range(1,9)]
    triples += [(2*10**k-1,10**k,10**k) for k in range(1,9)]
    triples += [(31,30,20),(31,20,20),(25,20,15),(3,3,3)]
    for triple in triples: verify(*triple)
    print(f"PASS: {len(triples)} exact rational-side triangles; acute/high-perimeter/strict-convexity and strip checks")

if __name__=='__main__': main()
