"""Exact ordered-orbit separation bounds for KG(13,5), and packing DP."""
from itertools import combinations
from math import comb, lcm
from fractions import Fraction as Q

N,K=13,5
U=(1<<N)-1
V=[sum(1<<i for i in c) for c in combinations(range(N),K)]
nb={x:[y for y in V if not x&y] for x in V}
D=lcm(*(r*comb(N,r) for r in range(K,N-K+1)))

def extend(C, last_only=False):
    # Representatives of candidate vertices under stabilizer of ordered C.
    cells={}
    for i in range(N):
        s=sum(1<<j for j,x in enumerate(C) if x>>i&1)
        cells.setdefault(s,[]).append(i)
    for x in sorted(set().union(*(set(nb[y]) for y in (C[-1:] if last_only else C)))-set(C)):
        if all([i for i in cell if x>>i&1]==cell[:sum(x>>i&1 for i in cell)]
               for cell in cells.values()):
            yield C+(x,)

def cost(C):
    good=set()
    for a in C:
        for b in C:
            if a&b: continue
            free=U^(a|b)
            s=free
            while True:
                good.add(a|s)
                if not s: break
                s=(s-1)&free
    total=0
    for s in good:
        inter=s
        for a in C:
            if a&s==a: inter&=a
        r=s.bit_count()
        total+=inter.bit_count()*(D//(r*comb(N,r)))
    return Q(total,D)

def cover(C):
    edges=[(i,j) for i in range(len(C)) for j in range(i) if not C[i]&C[j]]
    for t in range(len(C)+1):
        for ss in combinations(range(len(C)),t):
            s=set(ss)
            if all(i in s or j in s for i,j in edges): return t

def orbit(C):
    return tuple(sorted(sum(1<<j for j,x in enumerate(C) if x>>i&1) for i in range(N)))

def census():
    P=[(31,992)]
    result={}
    expected={4:13,5:527,6:37987}
    for m in range(3,7):
        P=[Y for C in P for Y in extend(C,m<=4)]
        if m<4: continue
        assert len(P)==len(set(map(orbit,P)))==expected[m],(m,len(P))
        for C in P:
            key=(m,cover(C))
            result[key]=min(result.get(key,Q(1)),cost(C))
        print(m,len(P),{t:v for (n,t),v in result.items() if n==m},flush=True)
    assert result=={(4,2):Q(1,66),(5,2):Q(17,924),(5,3):Q(30,1001),
                    (6,2):Q(103,5148),(6,3):Q(43,2002)}
    return result

def packing(result):
    triples=sorted(sum(1<<i for i in c) for c in combinations(range(8),3))
    star={}
    for m in range(2,17):
        L=[255^x for x in triples[:m-1]]
        star[m]=2*sum(Q(comb(12-r,4),1287)*Q(
            sum(any(s&a==a for a in L)
                for s in [sum(1<<i for i in c) for c in combinations(range(8),r)]),
            comb(8,r)) for r in range(5,9))
    opts=[(m,1,c) for m,c in star.items()]+[(m,t,c) for (m,t),c in result.items()]
    den=lcm(*(c.denominator for _,_,c in opts))
    T=71
    inf=10**100
    dp=[[inf]*(T+1) for _ in range(497)]
    dp[0][0]=0
    for m in range(497):
        for t in range(T+1):
            if dp[m][t]==inf: continue
            for v,c,w in opts:
                if m+v>496: continue
                z=min(T,t+c)
                dp[m+v][z]=min(dp[m+v][z],dp[m][t]+int(w*den))
    best=min((Q(dp[496-I][T],den)+Q(2*I,1287)
              +Q(I*max(0,7*(I-165)),33*150150),I) for I in range(496))
    print("minimum",best)
    assert best==(Q(147977,132132),200)

if __name__=="__main__":
    packing(census())
