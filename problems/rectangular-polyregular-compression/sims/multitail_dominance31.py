"""Exact support matching, shifts, and strict population-arity witnesses."""
from collections import defaultdict
from itertools import product
from math import comb
from random import Random


def clean(p):
    return {u:c for u,c in p.items() if c}


def plus(*terms):
    r=defaultdict(int)
    for c,p in terms:
        for u,v in p.items(): r[u]+=c*v
    return clean(r)


def mul_u(u,v):
    return (tuple(a+b for a,b in zip(u[0],v[0])),
            tuple(tuple(sorted(a+b)) for a,b in zip(u[1],v[1])))


def mul(p,q):
    r=defaultdict(int)
    for u,a in p.items():
        for v,b in q.items(): r[mul_u(u,v)]+=a*b
    return clean(r)


def prod(ps,one):
    p={one:1}
    for q in ps: p=mul(p,q)
    return p


def weight(u):
    return sum(u[0])+sum(sum(a)+1 for g in u[1] for a in g)


def le(a,b):
    return all(x<=y for x,y in zip(a,b))


def matches(a,b):
    # Standard augmenting-path bipartite matching.
    if len(a)>len(b): return False
    partner={}
    def augment(i,seen):
        for j,y in enumerate(b):
            if j in seen or not le(a[i],y): continue
            seen.add(j)
            if j not in partner or augment(partner[j],seen):
                partner[j]=i
                return True
        return False
    return all(augment(i,set()) for i in range(len(a)))


def dominates(u,v):
    return le(u[0],v[0]) and all(matches(a,b) for a,b in zip(u[1],v[1]))


def negative_maximal(p):
    by_weight=sorted(p,key=weight,reverse=True)
    for u,a in p.items():
        if a>=0: continue
        if not any(dominates(u,v) for v in by_weight if weight(v)>weight(u)):
            return u
    return None


def shifted_monomial(u,L):
    e,groups=u
    one=((0,)*len(e),tuple(() for _ in groups))
    p={one:1}
    for i,n in enumerate(e):
        q={}
        for j in range(n+1):
            a=list(one[0]); a[i]=j
            q[(tuple(a),one[1])]=comb(n,j)*L**(n-j)
        p=mul(p,q)
    for i,group in enumerate(groups):
        for a in group:
            q={}
            for b in product(*(range(n+1) for n in a)):
                c=L**(sum(a)-sum(b))
                for x,y in zip(a,b): c*=comb(x,y)
                gs=list(one[1]); gs[i]=(b,)
                q[(one[0],tuple(gs))]=c
                if not any(b): q[one]=c*L
            p=mul(p,q)
    return p


def face(k,groups,individuals):
    """None is a free coordinate; integer >= 0 is fixed."""
    free=[(i,c) for i,t in enumerate(individuals) for c in range(k) if t[c] is None]
    one=((0,)*len(free),tuple(() for _ in groups))
    def moment(alpha):
        r=defaultdict(int)
        for g,t in enumerate(groups):
            a=tuple(alpha[c] for c in range(k) if t[c] is None)
            coeff=1
            for c,x in enumerate(t):
                if x is not None: coeff*=x**alpha[c]
            gs=list(one[1]); gs[g]=(a,)
            r[(one[0],tuple(gs))]+=coeff
        for i,t in enumerate(individuals):
            coeff=1
            for c,x in enumerate(t):
                if x is not None: coeff*=x**alpha[c]
            e=tuple(alpha[c] if i==j else 0 for j,c in free)
            r[(e,one[1])]+=coeff
        return clean(r)
    E=[tuple(int(i==c) for i in range(k)) for c in range(k)]
    P=[moment(a) for a in E]
    Q=[moment(tuple(2*x for x in a)) for a in E]
    p=plus((-1,prod(Q,one)),*((1,prod([P[c],P[c]]+[Q[d] for d in range(k) if d!=c],one)) for c in range(k)))
    for c in range(k):
        for d in range(c+1,k):
            T=lambda c,d: moment(tuple(2*x+y for x,y in zip(E[c],E[d])))
            p=plus((1,p),(1,prod([T(c,d),T(d,c)]+[Q[j] for j in range(k) if j not in (c,d)],one)))
    return p


def main():
    rng=Random(3112026)
    checks=0
    for _ in range(60):
        u=(tuple(rng.randrange(3) for _ in range(2)),
           tuple(tuple(sorted(tuple(rng.randrange(3) for _ in range(2)) for _ in range(rng.randrange(3)))) for _ in range(2)))
        a=shifted_monomial(u,1); b=shifted_monomial(u,3)
        assert set(a)==set(b)
        for v,c in a.items():
            assert dominates(v,u) and c>0
            assert b[v]==c*3**(weight(u)-weight(v))
            if v!=u: assert weight(v)<weight(u)
            checks+=1
        # Independent downward-submonomial candidates, including nonmatches.
        for _ in range(40):
            v=(tuple(rng.randrange(3) for _ in range(2)),
               tuple(tuple(sorted(tuple(rng.randrange(3) for _ in range(2)) for _ in range(rng.randrange(3)))) for _ in range(2)))
            assert dominates(v,u)==(v in a)
            checks+=1
    print('shift/matching checks:',checks)
    n=0
    for k in range(2,7):
        axes=[tuple(None if c==d else 0 for c in range(k)) for d in range(k)]
        p=face(k,axes,[])
        u=negative_maximal(p)
        assert u is not None and p[u]==-1
        print('negative witness k=',k,'support',len(p))
    # Exhaustive two-color one-tail faces, fixed populations, individual blocks.
    masks=list(product((None,0,1,2),repeat=2))
    for t in masks:
        for fixed in product(range(2),repeat=2):
            for individual in masks:
                p=face(2,[t,fixed],[individual])
                assert negative_maximal(p) is None,(t,fixed,individual)
                n+=1
    # Random mixed faces of higher arity, including fixed groups and individuals.
    for k in range(3,5):
        for _ in range(70):
            groups=[tuple(rng.choice((None,0,1,2)) for _ in range(k)) for _ in range(rng.randrange(k))]
            groups += [tuple(rng.randrange(3) for _ in range(k)) for _ in range(rng.randrange(2))]
            individuals=[tuple(rng.choice((None,0,1,2)) for _ in range(k)) for _ in range(rng.randrange(2))]
            p=face(k,groups,individuals)
            assert negative_maximal(p) is None,(k,groups,individuals)
            n+=1
    print('lower-arity face checks:',n)


if __name__=='__main__': main()
