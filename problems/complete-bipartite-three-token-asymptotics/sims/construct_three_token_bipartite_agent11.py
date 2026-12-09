"""Deterministic near-optimal dominating sets for F_3(K_{a,b})."""
from itertools import combinations
from fractions import Fraction


def predicted(a,b):
    if a < b:
        a,b=b,a
    if a<=2*b:
        return Fraction(a*a+b*b,4)+Fraction((2*b-a)**2+(2*a-b)**2,24)
    return Fraction(a*a,4)+Fraction(a*b,2)-Fraction(3*b*b,8)


def mixed_pairs(X,Y):
    """Use X-pairs in balanced cliques, and meet every X x Y incidence."""
    X,Y=list(X),list(Y)
    a,L=len(X),len(Y)
    assert a>=2 and L>=1
    q=(a+1)//2
    D=set()
    covered={x:set() for x in X}
    for C in (X[:a//2], X[a//2:]):
        for (i,x),(j,z) in combinations(enumerate(C),2):
            c=Y[((i+j)%q)%L]
            D.add(tuple(sorted((x,z,c))))
            covered[x].add(c);covered[z].add(c)
    for c in Y[q:]:
        for x,z in zip(X[::2],X[1::2]):
            D.add(tuple(sorted((x,z,c))))
            covered[x].add(c);covered[z].add(c)
    # <=2 missing old labels per vertex; one more per new label if a odd.
    for x in X:
        z=X[0] if x!=X[0] else X[1]
        for c in Y:
            if c not in covered[x]:
                D.add(tuple(sorted((x,z,c))))
                covered[x].add(c);covered[z].add(c)
    return D


def pure_cover(S,whole):
    S,whole=list(S),list(whole)
    m=len(S)
    D=set();covered=set()
    for i,j in combinations(range(m),2):
        k=(-i-j)%m
        if k not in (i,j):
            t=tuple(sorted((S[i],S[j],S[k])))
            D.add(t);covered.update(combinations(t,2))
    for x,y in combinations(S,2):
        if (x,y) not in covered:
            z=next(z for z in whole if z not in (x,y))
            t=tuple(sorted((x,y,z)))
            D.add(t);covered.update(combinations(t,2))
    return D


def construct(a,b):
    assert a>=2 and b>=2
    if a<b:
        a,b=b,a
    X,Y=list(range(a)),list(range(a,a+b))
    ellY=min(b,(a+1)//2)
    ellX=max(1,(b+1)//2,a-(3*b+1)//2)
    X1,Y1=X[:ellX],Y[:ellY]
    return mixed_pairs(X,Y1)|mixed_pairs(Y,X1)|pure_cover(X[ellX:],X)|pure_cover(Y[ellY:],Y)


def check(a,b,D):
    if a<b:
        a,b=b,a
    X,Y=set(range(a)),set(range(a,a+b))
    assert all(len(t)==3 and len(set(t))==3 for t in D)
    dominated=set(D)
    for t in D:
        for v in t:
            for w in (Y if v in X else X):
                if w not in t:
                    dominated.add(tuple(sorted((set(t)-{v})|{w})))
    from math import comb
    assert len(dominated)==comb(a+b,3), (a,b,len(dominated),comb(a+b,3))
    assert len(D)<=predicted(a,b)+10*(a+b),(a,b,len(D),predicted(a,b))


if __name__=='__main__':
    for a in range(2,31):
        for b in range(2,a+1):
            D=construct(a,b);check(a,b,D)
    print('435 pairs (2 <= b <= a <= 30): PASS')
    for a,b in [(100,100),(150,100),(200,100),(250,100),(300,100),(600,100)]:
        D=construct(a,b)
        print(a,b,'construction',len(D),'leading',float(predicted(a,b)),'error',float(len(D)-predicted(a,b)))
