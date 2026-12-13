"""Exact Fourier cluster and finite arithmetic regression; not a proof of incidence estimates."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import prod, isqrt
from random import Random

PRIMES = [2,3,5,7,11,13,17,19,23,29]

def rad(mask):
    return prod(p for i,p in enumerate(PRIMES) if mask>>i&1)

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def pair_data(U):
    S=sorted(U)
    terms=defaultdict(list)
    for a,b in combinations(S,2):
        terms[a^b].append((a,b))
    return terms

def components(U):
    D=pair_data(U); G={x:set() for x in U}
    for pairs in D.values():
        if len(pairs)>1:
            labels=set(x for pair in pairs for x in pair)
            for x in labels: G[x].update(labels-{x})
    unseen=set(U); out=[]
    while unseen:
        C={min(unseen)}; todo=list(C)
        while todo:
            z=todo.pop()
            for w in G[z]-C: C.add(w); todo.append(w)
        out.append(C); unseen-=C
    return out,G

def check_fourier(U):
    D=pair_data(U)
    assert sum(rad(a)*dot(v,v) for a,v in U.items())==1
    assert all(sum(rad(a&b)*dot(U[a],U[b]) for a,b in pairs)==0 for pairs in D.values())
    comps,G=components(U)
    assert sum(len(c)>1 for c in comps)<=1
    assert len(comps)<=3 and (not any(len(c)>1 for c in comps) or len(comps)<=2)
    for C in comps:
        for pairs in D.values():
            assert sum(rad(a&b)*dot(U[a],U[b]) for a,b in pairs if a in C and b in C)==0
        for a,b in product(C,set(U)-C): assert dot(U[a],U[b])==0
        if len(C)>1:
            V=list(U[a] for a in C)
            assert any(x[i]*y[j]!=x[j]*y[i] for x,y in combinations(V,2) for i,j in combinations(range(3),2))
    delta=max(map(len,G.values()),default=0)
    assert len(U)<=3*(delta+1)
    return sorted(map(len,comps))

def rotation(p,t):
    return (1-p*t*t)/(1+p*t*t), 2*t/(1+p*t*t)

def cube(k, singleton):
    V={0:(F(1),F(0),F(0))}
    for i in range(k):
        a,b=rotation(PRIMES[i],F(1,i+2)); W={}
        for m,(x,y,z) in V.items():
            W[m]=(a*x,a*y,F(0)); W[m|(1<<i)]=(-b*y,b*x,F(0))
        V=W
    if singleton:
        a,b=rotation(PRIMES[k],F(2,7))
        V={m:(a*x,a*y,F(0)) for m,(x,y,z) in V.items()}
        V[1<<k]=(F(0),F(0),b)
    assert all(any(v) for v in V.values())
    return V

def check_quadratic_norm():
    # K=Q(sqrt(2)), coefficient pair arithmetic.  Verify norm formula
    # in K(sqrt(-ab)) without numerical square roots.
    add=lambda x,y:(x[0]+y[0],x[1]+y[1])
    mul=lambda x,y:(x[0]*y[0]+2*x[1]*y[1],x[0]*y[1]+x[1]*y[0])
    neg=lambda x:(-x[0],-x[1])
    rng=Random(127)
    for _ in range(5000):
        a,b,u,v=[tuple(rng.randint(-6,6) for _ in range(2)) for _ in range(4)]
        N=add(mul(a,mul(u,u)),mul(b,mul(v,v)))
        X=mul(a,u); R=neg(mul(a,b))
        zz=add(mul(X,X),neg(mul(R,mul(v,v))))
        assert zz==mul(a,N)

def check_cube_cover():
    # Integer lattice with integer sqrt(H) for exact box arithmetic.
    rng=Random(217)
    for dim in [1,2,3,4,6]:
        for h in [1,2,3]:
            P={tuple(rng.randrange(-3*h,3*h+1) for _ in range(dim)) for _ in range(80)}
            cell=lambda p:tuple(x//h for x in p)
            boxes=defaultdict(set)
            for p in P: boxes[cell(p)].add(p)
            S={z:{p for p in P if max(abs(x-y) for x,y in zip(cell(p),z))<=1} for z in boxes}
            assert sum(map(len,S.values()))<=3**dim*len(P)
            for p,q in combinations(P,2):
                if max(abs(x-y) for x,y in zip(p,q))<=h: assert p in S[cell(q)]
            for A in S.values():
                sums={tuple(x+y for x,y in zip(p,q)) for p,q in product(A,repeat=2)}
                assert len(sums)<=(6*h+1)**dim

def main():
    for k in range(2,9):
        for singleton in (False,True):
            V=cube(k,singleton); C=check_fourier(V)
            assert C==([1,1<<k] if singleton else [1<<k])
            print('active labels',len(V),'component sizes',C)
    check_quadratic_norm(); check_cube_cover()
    print('all exact collision/height regression assertions passed')

if __name__=='__main__': main()
