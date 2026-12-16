"""Exact orbital and scalar certificate for rank-six signed multiset obstructions."""
from collections import defaultdict
from itertools import combinations, product
from math import gcd, comb


def signed_support(k):
    m = 6
    x = (1,)*k + (0,)*(m-k)
    pts = []
    for K in combinations(range(m), k):
        for sig in product((-1, 1), repeat=k):
            y = [0]*m
            for i, a in zip(K, sig):
                y[i] = a
            if tuple(y) != x:
                pts.append(y)
    def label(y):
        return (sum(z != 0 for z in y[:k]), sum(z == 1 for z in y[:k]))
    labs = sorted({label(y) for y in pts})
    rows = {}
    for s in range(k+1):
        for j in range(min(k-s, m-k)+1):
            row = dict.fromkeys(labs, 0)
            for y in pts:
                v = 1
                for i in range(s):
                    v *= y[i]
                for i in range(j):
                    v *= y[s+i]**2-y[k+i]**2
                row[label(y)] += v
            rows[s, j] = tuple(row[l] for l in labs)
    eqs = []
    for d in range(1, k+min(k, m-k)+1):
        rr = [v for (s,j), v in rows.items() if s+2*j == d]
        for v in rr[1:]:
            diff = [a-b for a,b in zip(rr[0], v)]
            g = gcd(*diff)
            if g:
                eqs.append((d, tuple(a//g for a in diff)))
    expected = {2: [(2,(-3,1,1,0,1))], 4: [
        (2,(-4,-4,-4,-1,5,5,-1,0,1,2,1)),
        (3,(4,0,-4,1,-7,7,-1,0,-2,0,2)),
        (4,(2,0,2,-1,-3,-3,-1,0,1,2,1)),
        (4,(1,2,1,-1,-3,-3,-1,0,2,0,2)),
        (5,(-2,0,2,1,5,-5,-1,0,-2,0,2))]}
    assert eqs == expected[k], (k,eqs)
    antipode = 1 << labs.index((k,0))
    good = []
    for mask in range(1 << len(labs)):
        if all(sum(v[i] for i in range(len(labs)) if mask>>i&1)==0 for _,v in eqs):
            good.append(mask)
    full = (1 << len(labs))-1
    assert set(good) == {0,antipode,full^antipode,full}
    print('signed support',k,'orbitals',len(labs),'masks',good)


def even_signed(r):
    m = 6
    allm = (1<<m)-1
    bs = [sum(1<<i for i in I) for I in combinations(range(m),r)]
    es = [e for e in range(1<<m) if e.bit_count()%2==0]
    b0 = bs[0]
    S = 3
    def label(a,b,e):
        c = tuple((s&e).bit_count() for s in (a&b,a&~b,b&~a,allm&~(a|b)))
        return ((a&b).bit_count(), min(c,(c[0],c[2],c[1],c[3])))
    diag = label(b0,b0,0)
    labs = sorted({label(b0,b,e) for b in bs for e in es}-{diag})
    idx = {l:i for i,l in enumerate(labs)}
    M = [[[0]*3 for _ in range(3)] for _ in labs]
    for i in range(3):
        a = next(B for B in bs if (B&S).bit_count()==i)
        for b in bs:
            for e in es:
                l = label(a,b,e)
                if l != diag:
                    M[idx[l]][i][(b&S).bit_count()] += (-1)**((S&e).bit_count())
    w = [comb(2,j)*comb(4,r-j) for j in range(3)]
    for T in M:
        assert all(w[i]*T[i][j]==w[j]*T[j][i] for i in range(3) for j in range(3))
    L = [0]*len(labs)
    for b in bs:
        v1 = ((b>>0)&1)-((b>>r)&1)
        v2 = v1*(((b>>1)&1)-((b>>(r+1))&1))
        for e in es:
            l = label(b0,b,e)
            if l!=diag:
                L[idx[l]] += v1-v2
    bound = lambda i,j: (sum(min(0,A[i][j]) for A in M), sum(max(0,A[i][j]) for A in M))
    A,B,C = (8,8,24) if r==2 else (30,20,60)
    assert [bound(i,j) for i,j in [(0,2),(1,2),(0,1)]] == [(-A,A),(-B,B),(-C,C)]
    if r==2:
        assert all(l%4==0 for l in L)
    else:
        assert all((T[0][0]-T[2][2])%4==0 for T in M)
    w0,w1,w2 = w
    poss = []
    for a in range(1,A+1):
        for b in range(1,B+1):
            if a==b or (w1*a*a)%(w2*b) or (w0*a**3)%(w2*b*b) or b*b%a or (w1*a)%w2 or w1*a*a>C*w2*b:
                continue
            D = (w0*a**3//(w2*b*b), w1*a//w2, b*b//a)
            poss.append((a,b,D))
            assert (sum(D)%4!=0 if r==2 else (D[0]-D[2])%4!=0)
    assert poss == ({2:[(2,4,(3,16,8)),(4,8,(6,32,16))],3:[(4,2,(16,12,1)),(4,8,(1,12,16)),(8,4,(32,24,2)),(8,16,(2,24,32))]}[r])
    print('even-signed',r,'orbitals',len(labs),'bounds',(A,B,C),'scalar cases',poss)


if __name__ == '__main__':
    for k in (2,4): signed_support(k)
    for r in (2,3): even_signed(r)
    print('PASS: all signed-orbit obstructions')
