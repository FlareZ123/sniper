from math import gcd
from collections import defaultdict


def orbit(B, M, x):
    out = [x]
    y = M*x % B
    while y != x:
        out.append(y)
        y = M*y % B
    return out


def supported(n, b):
    out = 1
    while (g := gcd(n, b)) > 1:
        out *= g
        n //= g
    return out


def components(B, M, H, c, compressed=True):
    S = sum(H)
    SB = supported(S, B)
    Q = SB if compressed else S // supported(S, M)
    D = (M-1)*Q
    assert D % B == 0
    hs = set(H)
    vs = [z for z in range(Q) if (c+(M-1)*z) % B in hs]
    par = {z:z for z in vs}
    def root(x):
        while x != par[x]:
            par[x] = par[par[x]]
            x = par[x]
        return x
    def join(x,y):
        assert y in par, (B,M,H,c,Q,x,y)
        par[root(y)] = root(x)
    # Full oracle scans actual lower windows as arithmetic progressions,
    # keeping their digit values; compressed uses an interval congruence.
    P = supported(D, B)
    stop = Q if compressed else P
    p = 1
    while p % stop:
        g = gcd(p*B,D)
        for z in vs:
            r = c+(M-1)*z
            if compressed:
                ds = (d for d in range(1,B) if (r-d*p)%g < p)
            else:
                # Jump to the first progression member in each next digit
                # interval, rather than scan potentially many identical digits.
                a = r%g
                digits = []
                while a < p*B:
                    d = a//p
                    digits.append(d)
                    a += ((d+1)*p-a+g-1)//g*g
                ds = digits
            for d in ds:
                join(z, (z+p*d)%Q)
        p *= B
    if not compressed:
        # At this and all higher positions every digit is feasible. A
        # single shift p generates all the higher-position increments.
        for z in vs:
            join(z,(z+p)%Q)
    return Q, {z:root(z) for z in vs}


def check():
    orbits = classes = comparisons = 0
    max_shrink = (0,None)
    for B in range(2,26):
        for M in range(2,51):
            if gcd(B,M)!=1: continue
            unseen=set(range(1,B))
            while unseen:
                H=orbit(B,M,min(unseen)); unseen.difference_update(H)
                orbits += 1
                for c in range(M-1):
                    q,A=components(B,M,H,c)
                    Q,F=components(B,M,H,c,False)
                    assert Q%q==0
                    classes+=1
                    # Bijection of component labels under the reduction.
                    fw={};bw={}
                    for z,f in F.items():
                        a=A[z%q]
                        assert fw.setdefault(f,a)==a
                        assert bw.setdefault(a,f)==f
                        comparisons+=1
                    assert set(bw)==set(A.values())
                    if Q//q>max_shrink[0]: max_shrink=(Q//q,(B,M,H,c,Q,q))
    print('full quotient comparison PASS',orbits,classes,comparisons,'max shrink',max_shrink)
    # Exact original decimal six classes, with every nonzero residue mod40.
    expected=[{1,3,9,27},{2,6,14,18,22,26,34,38},{4,8,12,16,24,28,32,36},{5,15,25,35},{7,21,23,29},{11,13,17,19,31,33,37,39}]
    groups=defaultdict(set)
    for n in range(1,40):
        if n%10==0: continue
        H=orbit(10,3,n%10); c=n%2
        q,A=components(10,3,H,c)
        groups[(tuple(sorted(H)),c,A[((n-c)//2)%q])].add(n)
    assert {frozenset(s) for s in groups.values()}=={frozenset(s) for s in expected}
    print('decimal six classes PASS')
    # Huge multipliers, same B: no dependence on the numeric M in graph size.
    for B,M in [(10,10**120+3),(21,10**90+1),(60,60**100+1),(64,2**220-1)]:
        assert gcd(B,M)==1
        H=orbit(B,M,1)
        q,A=components(B,M,H,1)
        assert q<=B*(B-1)//2
        print('large multiplier',B,M.bit_length(),q,len(A))


if __name__=='__main__':
    check()
