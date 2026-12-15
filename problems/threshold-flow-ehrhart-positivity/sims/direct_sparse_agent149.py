"""Exact direct integer-flow recursion using sparse bivariate polynomials.
No partial fractions, tableau formula, numerical approximations or packing.
"""
from collections import Counter
from functools import lru_cache


def compositions(n,d):
    if d==1:
        yield (n,);return
    for k in range(n+1):
        for p in compositions(n-k,d-1):yield (k,)+p


def times(p,q):
    r=Counter()
    for (i,j),a in p.items():
        for (k,l),b in q.items():r[i+k,j+l]+=a*b
    return {e:c for e,c in r.items() if c}


@lru_cache(None)
def local_weight(f):
    p={(0,0):1}
    for s in f:
        if s:p=times(p,{(s-1-j,j):1 for j in range(s)})
    for _ in range(sum(s>0 for s in f)-1):
        p=times(p,{(1,0):1,(0,1):1,(1,1):-1,(0,0):-1})
    return p


def polynomial(degrees):
    # Vertex 0 is the root; vertex i has edges to 0,...,degrees[i-1]-1.
    assert all(1<=d<=i for i,d in enumerate(degrees,1))
    @lru_cache(None)
    def F(a):
        if not a:return {(0,0):1}
        p=Counter();s=a[-1];d=degrees[len(a)-1]
        for f in compositions(s,d):
            target=list(a[:-1])
            for j in range(1,d):target[j-1]+=f[j]
            p.update(times(local_weight(f),F(tuple(target))))
        return {e:c for e,c in p.items() if c}
    return F((1,)*len(degrees))


def row(p,d):return [p.get((i,d-i),0) for i in range(d+1)]


def main():
    g=(1,2,3,4,5,6,4,4,2,2,2)
    h=g[:-1]+(1,)
    G=polynomial(g);H=polynomial(h)
    P=Counter(G);P.subtract(H);P={e:c for e,c in P.items() if c}
    for name,p in [('G',G),('H',H),('G-H',P)]:
        assert all(c>0 and p.get((j,i))==c for (i,j),c in p.items())
        print(name,len(p),'degree',max(i+j for i,j in p),'degree-17 row',row(p,17))
    assert G[7,10]==10606 and G[8,9]==10605
    assert P[7,10]==7111 and P[8,9]==7110
    assert len(G)==325 and len(H)==300 and len(P)==324
    print('PASS: both Schur-positive strengthenings fail; all three polynomials remain coefficientwise nonnegative.')


if __name__=='__main__':main()
