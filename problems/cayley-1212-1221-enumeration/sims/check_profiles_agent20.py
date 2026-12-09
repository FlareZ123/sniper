from collections import Counter, defaultdict
from itertools import combinations, combinations_with_replacement
from math import comb
import sys


def profile(w, p):
    n = len(w)
    if p == 1212:
        return tuple(max((i for i in range(1,j+1) if w[i-1] in w[j:]), default=0)
                     for j in range(1,n+1))
    return tuple(max((i for i in range(1,j) if w[i-1] in w[i:j]), default=0)
                 for j in range(1,n+1))


def transition(h, gaps, p):
    N, r = len(h), len(gaps)
    first, last = gaps[0], gaps[-1]
    if p == 1212 and any(g and h[g-1] > first for g in gaps): return None
    if p == 1221 and last and h[last-1] > first: return None
    f = [0]*(N+1)
    tags, t = [], 0
    for g in range(N+1):
        while t < r and gaps[t] == g:
            tags.append(0); t += 1
        if g < N:
            tags.append(g+1); f[g+1] = len(tags)
    out = []
    g = seen = newest = penult = 0
    for i, tag in enumerate(tags,1):
        if tag: g = tag
        else:
            seen += 1; penult, newest = newest, i
        old = f[h[g-1]] if g else 0
        new = (newest if 0 < seen < r else 0) if p == 1212 else penult
        out.append(max(old,new))
    return tuple(out)


def tables(L,p):
    A = [{(): Counter({0:1})}]
    for n in range(1,L+1):
        out = defaultdict(Counter)
        for N in range(n):
            for h, counts in A[N].items():
                mult = Counter()
                for gaps in combinations_with_replacement(range(N+1),n-N):
                    q = transition(h,gaps,p)
                    if q is not None: mult[q] += 1
                for q,m in mult.items():
                    for k,c in counts.items(): out[q][k+1] += m*c
        assert len(out) <= comb(2*n,n)//(n+1)
        if p == 1212:
            assert len(out) == comb(2*n,n)//(n+1)
            distribution = Counter()
            for h, counts in out.items():
                k = n-sum(i==v for i,v in enumerate(h,1))
                assert set(counts)=={k}
                distribution[k] += 1
                w = canonical(h)
                assert profile(w,p)==h and max(w)==k
                assert all(not (a==c and b==d and a!=b) for a,b,c,d in combinations(w,4))
            for k in range(1,n+1):
                assert distribution[k] == comb(n,k)*comb(n,k-1)//n
        A.append(dict(out))
    return A


def canonical(h):
    n = len(h)
    last = {v:j for j,v in enumerate(h,1) if v}
    predecessor = {j+1:i for i,j in last.items()}
    w = []
    k = 0
    for j in range(1,n+1):
        if j in predecessor: w.append(w[predecessor[j]-1])
        else:
            k += 1; w.append(k)
    return tuple(w)


def packed(n):
    if not n: yield (); return
    for w in packed(n-1):
        k=max(w,default=0)
        for a in range(1,k+1): yield w+(a,)
        for a in range(1,k+2): yield tuple(b+(b>=a) for b in w)+(a,)


def avoids(w,p):
    if p==1212: return not any(a==c and b==d and a<b for a,b,c,d in combinations(w,4))
    return not any(a==d and b==c and a<b for a,b,c,d in combinations(w,4))


def primitive(w): return all(a!=b for a,b in zip(w,w[1:]))


def ds(w):
    return primitive(w) and not any(a==c==e and b==d and a!=b for a,b,c,d,e in combinations(w,5))


def reverse_first(w):
    first=list(dict.fromkeys(w)); rank={a:len(first)-i for i,a in enumerate(first)}
    return tuple(rank[a] for a in w)


def main(L=10,B=7):
    D={p:tables(L,p) for p in (1212,1221)}
    C={p:[sum(d.values(),Counter()) for d in A] for p,A in D.items()}
    P=[Counter({0:1})]+[Counter() for _ in range(L)]
    for n in range(1,L+1):
        for k in range(1,n+1):
            P[n][k]=sum((-1)**(n-m)*comb(n-1,m-1)*C[1212][m][k] for m in range(1,n+1))
            assert P[n][k]>=0
    probes=ds_checks=0
    for n in range(min(B,L)+1):
        actual={p:defaultdict(Counter) for p in D}; prim=Counter()
        for w in packed(n):
            k=max(w,default=0)
            for p in D:
                if avoids(w,p): actual[p][profile(w,p)][k]+=1
            if avoids(w,1212) and primitive(w):
                prim[k]+=1; assert ds(w)
            if ds(w):
                assert avoids(reverse_first(w),1212); ds_checks+=1
            probes+=1
        for p in D: assert actual[p]==D[p][n],(p,n)
        assert prim==P[n],(n,prim,P[n])
    for p,A in D.items():
        print(p,'profiles:',[len(x) for x in A])
        print(p,'total:',[sum(x.values()) for x in C[p]])
    print('1212 primitive:',[sum(x.values()) for x in P])
    print('PASS',probes,'packed hosts;',ds_checks,'DS relabelings; all canonical profiles and Narayana counts')


if __name__=='__main__': main(*(int(x) for x in sys.argv[1:]))
