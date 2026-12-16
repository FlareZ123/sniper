"""Exact rational diagnostics for residual quadratic response identities.
Uses the same rational unit-degree weights as planted_hole30.py (A11).
No asymptotic or numerical optimizer assumptions enter these checks.
"""
from itertools import combinations
from random import Random
import sympy as sp
from planted_hole30 import instance


def gram(weights, V):
    idx = {v: i for i, v in enumerate(V)}
    out = sp.zeros(len(V))
    for e, w in weights.items():
        if e <= idx.keys():
            for v in e:
                for u in e:
                    out[idx[v], idx[u]] += w
    return out


def normal(V):
    return sp.Matrix([[int(t==0)-int(t==2), int(t==1)-int(t==2), a]
                      for t,a in V])


def inverse_gauge(G, F):
    assert G*F == sp.zeros(G.rows, 3)
    Pi=F*(F.T*F).inv()*F.T
    inv=(G+Pi).inv()-Pi
    assert G*inv == sp.eye(G.rows)-Pi
    return inv


def dot(x,y):
    return (x.T*y)[0]


def test(r, samples):
    n,den,weights,V=instance(r)
    weights={e:sp.Rational(w,den) for e,w in weights.items()}
    G=gram(weights,V)
    T=G-sp.eye(3*n)
    F=normal(V)
    inv=inverse_gauge(G,F)
    assert G*sp.ones(3*n,1)==3*sp.ones(3*n,1)
    assert T*inv*T-T == -T*inv + F*(F.T*F).inv()*F.T
    rng=Random(30+r)
    edges=list(weights)
    sets=[frozenset()]
    for m in range(1,1+min((r-1)//3,2)):
        for _ in range(samples):
            # Some samples need not be unions of edges; reject until balanced.
            while True:
                S=frozenset((t,a) for t in range(3)
                            for a in rng.sample(range(-r,r+1),m))
                if sum(a for t,a in S)==0:
                    break
            sets.append(S)
    for S in sets:
        z=sp.Matrix([int(v in S) for v in V])
        m=len(S)//3
        assert F.T*z==sp.zeros(3,1)
        idx=[i for i,v in enumerate(V) if v not in S]
        Vr=[V[i] for i in idx]
        H=gram(weights,Vr)
        Fr=normal(Vr)
        h=sp.ones(len(Vr),1)-sp.Matrix([H[i,i] for i in range(H.rows)])
        Hinv=inverse_gauge(H,Fr)
        assert Fr.T*h==sp.zeros(3,1)
        v=inv*T*z
        vr=v.extract(idx,[0])
        ell=sp.Matrix([sum(w for e,w in weights.items()
                          if u in e and (e-{u}) <= S) for u in Vr])
        assert h==(T*z).extract(idx,[0])-ell
        P=sum(w*len(e&S)*(len(e&S)-1)/2 for e,w in weights.items())
        L=sum(w for e,w in weights.items() if e<=S)
        assert dot(z,T*z)==2*P
        assert sum(ell)==P-3*L
        tau=sum(w for e,w in weights.items() if e.isdisjoint(S))
        assert tau==n-3*m+P-L
        d=h-H*vr
        assert dot(h,Hinv*h)==2*dot(h,vr)-dot(vr,H*vr)+dot(d,Hinv*d)
        assert dot(T*z,inv*T*z)-2*P==-dot(z,T*inv*z)
        p=sp.Rational(m,n)
        y=z-p*sp.ones(3*n,1)
        assert dot(z,T*inv*z)==2*n*p*p+dot(y,T*inv*y)
        assert dot(y,T*inv*y)==dot(y,T*y)-dot(T*y,inv*T*y)
    return len(sets)

if __name__=='__main__':
    checks=sum(test(r,4) for r in (4,5,7))
    print(f'PASS {checks} exact rational balanced-deletion matrix checks')
