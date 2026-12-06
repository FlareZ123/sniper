"""Exact checks of orientation-free parity certificates and fixed-hole failure.
Only the finite diagnostics are computational; the manuscript proves all-order claims.
"""
from fractions import Fraction
from itertools import permutations
from random import Random
from math import factorial


def matching(order, hole):
    n = len(order)
    seq = order[hole+1:] + order[:hole]
    mate = {x:y for a,b in zip(seq[::2],seq[1::2]) for x,y in ((a,b),(b,a))}
    pos = {v:i for i,v in enumerate(seq)}
    return mate,pos


def cert(R, B, a, b, pairs=True):
    # a and b are indices of the exposed labels in R and B.
    rm,rp = matching(R,a); bm,bp = matching(B,b)
    vis=set(); u=R[a]; blue=True
    while u is not None and u not in vis:
        vis.add(u); u=(bm if blue else rm).get(u); blue=not blue
    components=[]
    for x in R:
        if x in vis: continue
        C=[]; u=x; blue=True
        while u not in vis:
            vis.add(u); C.append(u); u=(bm if blue else rm)[u]; blue=not blue
        ri=min(range(len(C)),key=lambda i:rp[C[i]])
        rj=max(range(len(C)),key=lambda i:rp[C[i]])
        bi=min(range(len(C)),key=lambda i:bp[C[i]])
        bj=max(range(len(C)),key=lambda i:bp[C[i]])
        lo,hi=sorted((2*ri+ri%2,2*rj+rj%2))
        cross=(lo<2*bi+1-bi%2<hi)!=(lo<2*bj+1-bj%2<hi)
        if cross: return True
        components.append((rp[C[ri]],rp[C[rj]],bp[C[bi]],bp[C[bj]]))
    if pairs:
        for i,(l,h,p,q) in enumerate(components):
            for L,H,P,Q in components[i+1:]:
                if (l<L)==(h<H) and (p<P)==(q<Q):return True
    return False


def egf_coeff(m):
    # exp(sum q_k z^k/(2k)), q_1=1 and q_k=2(k-2)/(3(k-1)).
    a=[Fraction(1)]
    for j in range(1,m+1):
        a.append(sum((Fraction(1,2) if k==1 else Fraction(k-2,3*(k-1)))*a[j-k]
                     for k in range(1,j+1))/j)
    den=Fraction(1)
    for j in range(1,m+1):den*=Fraction(2*j-1,2*j)
    return a[m]/den


def run():
    for m in range(1,5):
        R=list(range(2*m+1)); bad=0
        for P in permutations(R[1:]):
            bad+=not cert(R,[0]+list(P),0,0,pairs=False)
        p=Fraction(bad,factorial(2*m))
        assert p==egf_coeff(m),(m,p,egf_coeff(m))
        print('exact fixed shared-hole single-cycle failure',m,p)
    rng=Random(67)
    for m in range(2,61):
        R=list(range(2*m+1)); pairs=[(1,3)]+[(2*i,2*i+3) for i in range(1,m-1)]+[(2*m-2,2*m)]
        for _ in range(8):
            O=list(range(m));rng.shuffle(O)
            B=[0]+[v for i in O for v in (pairs[i] if rng.randrange(2) else pairs[i][::-1])]
            # In the zigzag family all a != 0 have no cycle components.
            assert all(not cert(R,B,a,0) for a in range(1,2*m+1))
            assert cert(R,B,0,0)==(O[0]%2!=O[-1]%2)
    print('zigzag diagnostic PASS (472 arbitrary oriented block orders, m=2..60)')
    for _ in range(1000):
        m=rng.randrange(2,30); R=list(range(2*m+1)); B=[0]+rng.sample(R[1:],2*m)
        a=rng.randrange(2*m+1); C=B[:]
        for i in range(1,2*m,2):
            if rng.randrange(2):C[i],C[i+1]=C[i+1],C[i]
        assert cert(R,B,a,0)==cert(R,C,a,0)
    print('orientation diagnostic PASS (1000 random cases)')


if __name__=='__main__':run()
