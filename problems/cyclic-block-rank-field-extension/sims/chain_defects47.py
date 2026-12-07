#!/usr/bin/env python3
"""Exact F2 diagnostics for score-maximizing bridges and one-turn defect chains."""
from three_mixed_path47 import *

def bridge(X,C,N,p,t,q):
    return t+rank(xor(N,mul(X,C)))+p-rank(hstack(X,N,t))+q-rank(C+N)

def bridge_score(P,X,C,B,p,u,t,q,s):
    return max(score(B,mul(P,N),q) for N in matrices(u,q)
               if bridge(X,C,N,u,t,q)<=t+s)

def composed(As):
    T=As[-1]
    for X in As[-2::-1]: T=mul(X,T)
    return T

def predicted(As,B,dims,a,b,cs):
    p,q=dims[0],dims[-1]
    R=max(p+q-rank(B),max(x+y-rank(X) for x,y,X in zip(dims,dims[1:],As)))
    W=a*p+b*q+sum((c+1)*t for c,t in zip(cs,dims[1:-1]))
    return max(R,ceildiv(W+defect(B,composed(As),p,q),a+b+sum(c+1 for c in cs)))

def literal_chain(As,B,dims,a,b,cs):
    """Exhaust intermediate rectangular maps; no new score/chain theorem used.
    Base case uses prior opposite-center theorem. Long mixed path uses prior probe lemma.
    Each bridge is evaluated by exact full-map factorization cost.
    """
    p,q=dims[0],dims[-1]
    R=max(p+q-rank(B),max(x+y-rank(X) for x,y,X in zip(dims,dims[1:],As)))
    for r in range(R,sum(dims)+1):
        cur={As[-1]}
        for i in range(len(dims)-2,0,-1):
            t,u=dims[i],dims[i-1]
            c=cs[i-1]; X=As[i-1]
            if c:
                cur={M for M in matrices(t,q) if t+q-rank(M)<=r and
                     any(dr(C,M,q)<=c*(r-t) for C in cur)}
            cur={N for N in matrices(u,q) if u+q-rank(N)<=r and
                 any(bridge(X,C,N,u,t,q)<=r for C in cur)}
        if any(defect(B,A,p,q)<=a*(r-p)+b*(r-q) for A in cur): return r
    raise AssertionError('no completion')

def check():
    rng=Random(471234)
    n=n2=0
    for p,u,t,q in product(range(1,3),repeat=4):
        if p==u==t==q==2: continue
        for P,X,C,B in product(matrices(p,u),matrices(u,t),matrices(t,q),matrices(p,q)):
            f0=score(B,mul(P,mul(X,C)),q)
            for s in range(max(u-rank(X),q-rank(C)),max(u,q)+1):
                act=bridge_score(P,X,C,B,p,u,t,q,s)
                pred=min(q,rank(P),f0+s)
                assert act==pred,(P,X,C,B,p,u,t,q,s,act,pred)
                n+=1
            for a,b,cs in [(1,1,[0,0]),(1,1,[1,0]),(1,1,[0,1])]:
                As=[P,X,C];dims=[p,u,t,q]
                act=literal_chain(As,B,dims,a,b,cs);pred=predicted(As,B,dims,a,b,cs)
                assert act==pred,(As,B,dims,a,b,cs,act,pred)
                n2+=1
    for _ in range(500):
        p,u,t,q=(rng.randrange(1,4) for _ in range(4))
        P,X,C,B=(tuple(rng.randrange(1<<j) for _ in range(i)) for i,j in [(p,u),(u,t),(t,q),(p,q)])
        f0=score(B,mul(P,mul(X,C)),q)
        s=rng.randrange(max(u-rank(X),q-rank(C)),max(u,q)+1)
        act=bridge_score(P,X,C,B,p,u,t,q,s);pred=min(q,rank(P),f0+s)
        assert act==pred,(P,X,C,B,p,u,t,q,s,act,pred)
        n+=1
    for _ in range(500):
        l=rng.randrange(0,6);dims=[rng.randrange(1,4) for _ in range(l+2)]
        As=[tuple(rng.randrange(1<<j) for _ in range(i)) for i,j in zip(dims,dims[1:])]
        B=tuple(rng.randrange(1<<dims[-1]) for _ in range(dims[0]))
        a,b=rng.randrange(1,4),rng.randrange(1,4);cs=[rng.randrange(3) for _ in range(l)]
        act=literal_chain(As,B,dims,a,b,cs);pred=predicted(As,B,dims,a,b,cs)
        assert act==pred,(As,B,dims,a,b,cs,act,pred)
        n2+=1
    print(f'PASS {n} exact bridge score maxima; {n2} exact chain rank comparisons')

def reachable(As,dims,cs,r):
    p,q=dims[0],dims[-1]
    cur={As[-1]}
    for i in range(len(dims)-2,0,-1):
        t,u=dims[i],dims[i-1]
        c=cs[i-1]; X=As[i-1]
        if c:
            cur={M for M in matrices(t,q) if t+q-rank(M)<=r and
                 any(dr(C,M,q)<=c*(r-t) for C in cur)}
        cur={N for N in matrices(u,q) if u+q-rank(N)<=r and
                 any(bridge(X,C,N,u,t,q)<=r for C in cur)}
    return cur

def two_arcs(As,Bs,da,db,a,b,ca,cb):
    p,q=da[0],da[-1]
    R=max(x+y-rank(X) for xs,ds in [(As,da),(Bs,db)] for x,y,X in zip(ds,ds[1:],xs))
    W=a*p+b*q+sum((c+1)*t for c,t in zip(ca,da[1:-1]))+sum((c+1)*t for c,t in zip(cb,db[1:-1]))
    n=a+b+sum(c+1 for c in ca+cb)
    pred=max(R,ceildiv(W+defect(composed(Bs),composed(As),p,q),n))
    for r in range(R,sum(da)+sum(db)+1):
        L=reachable(As,da,ca,r);M=reachable(Bs,db,cb,r)
        if any(defect(A,B,p,q)<=a*(r-p)+b*(r-q) for A in L for B in M):
            return pred,r
    raise AssertionError('no completion')

def test_two_arcs():
    rng=Random(471235)
    n=0
    for p,u,v,q in product(range(1,3),repeat=4):
        if p==u==v==q==2: continue
        for A,C,B,D in product(matrices(p,u),matrices(u,q),matrices(p,v),matrices(v,q)):
            pred,act=two_arcs([A,C],[B,D],[p,u,q],[p,v,q],1,1,[0],[0])
            assert pred==act,(A,C,B,D,p,u,v,q,pred,act)
            n+=1
    for _ in range(500):
        p,q=rng.randrange(1,4),rng.randrange(1,4)
        la,lb=rng.randrange(1,5),rng.randrange(1,5)
        da=[p]+[rng.randrange(1,4) for _ in range(la)]+[q]
        db=[p]+[rng.randrange(1,4) for _ in range(lb)]+[q]
        As=[tuple(rng.randrange(1<<j) for _ in range(i)) for i,j in zip(da,da[1:])]
        Bs=[tuple(rng.randrange(1<<j) for _ in range(i)) for i,j in zip(db,db[1:])]
        a,b=rng.randrange(1,4),rng.randrange(1,4)
        ca=[rng.randrange(3) for _ in range(la)];cb=[rng.randrange(3) for _ in range(lb)]
        pred,act=two_arcs(As,Bs,da,db,a,b,ca,cb)
        assert pred==act,(As,Bs,da,db,a,b,ca,cb,pred,act)
        n+=1
    print(f'PASS {n} exact two-arc comparisons')

if __name__=='__main__':
    check()
    test_two_arcs()
