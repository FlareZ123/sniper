"""Exact combinatorial diagnostics; analytic theorems are in the manuscript."""
from fractions import Fraction
from itertools import product
import random


def grid_means():
    groups = 0
    for p in (2,3,5,7,11,13,17,19,23,29,31):
        pts = [Fraction(j,p*p) for j in range(1,p*p) if j%p]
        for k in range(1,p):
            mu = sum(pts[(k-1)*p:k*p], Fraction(0))/p
            x = Fraction(k,p)
            assert mu == x + Fraction(p+1,p*p)*(x-Fraction(1,2))
            groups += 1
    return groups


def weights(r,z):
    N=1<<r
    W=[sum(z[g-1] for g in range(1,N) if (g&t).bit_count()%2) for t in range(N)]
    s=sum(z)
    F=[s-2*w for w in W]
    assert sum(W)*2==N*s
    assert sum(f*f for f in F)==N*sum(v*v for v in z)
    assert max(map(abs,z))*N<=sum(map(abs,F))
    return W[1:]


def majorizes(v,w):
    assert len(v)==len(w) and sum(v)==sum(w)
    a=b=0
    for x,y in zip(sorted(v,reverse=True), sorted(w,reverse=True)):
        a+=x;b+=y
        if a<b: return False
    return True


def check(r,z):
    N=1<<r; M=N-1; s=sum(z); W=weights(r,z)
    if s==0:
        assert majorizes(W,[0]*M)
    if abs(s)==1:
        v=[0]*(N//2-1)+[1]*(N//2)
        if s<0: v=[-x for x in v]
        assert majorizes(W,v)
        if sorted(W)==sorted(v): assert sum(x*x for x in z)==1
    if abs(s)==2:
        v=[0]*(N//4-1)+[1]*(N//2)+[2]*(N//4)
        if s<0: v=[-x for x in v]
        assert majorizes(W,v)
        if sorted(W)==sorted(v): assert sum(x*x for x in z)==2
    if r==3 and abs(s)==3:
        V=W if s>0 else [-x for x in W]
        I=[1,1,1,2,2,2,3];J=[0,2,2,2,2,2,2]
        if max(V)>=3: assert majorizes(V,I)
        else: assert sorted(V)==J
        if min(V)<=0: assert majorizes(V,J)
        else: assert majorizes(V,I)
        if sorted(V) in (I,J): assert sum(x*x for x in z)==3
        # Exact strict orientation for arbitrary sample rational x.
        for x in (Fraction(1,3),Fraction(1,2),Fraction(2),Fraction(3)):
            diff=sum(x**w for w in J)-sum(x**w for w in I)
            assert diff==(1-x)**3
    if 0<s<M and max(W)-min(W)<=1:
        assert s in (1,M-1)


def main():
    print('exact grid groups',grid_means())
    ex=0
    for z in product(range(-2,3),repeat=7):
        if -3<=sum(z)<=6:
            check(3,z);ex+=1
    print('exhaustive signed rank-three deviations',ex)
    rng=random.Random(83); total=0
    for r in (2,3,4,5,6):
        M=(1<<r)-1
        for _ in range(400):
            s=rng.choice((0,1,-1,2,-2,3,-3))
            z=[rng.randrange(-2,3) for _ in range(M-1)]
            z.append(s-sum(z));rng.shuffle(z)
            check(r,z);total+=1
    print('seeded signed checks',total)
    print('All checks passed; no numerical premises.')

if __name__=='__main__':main()
