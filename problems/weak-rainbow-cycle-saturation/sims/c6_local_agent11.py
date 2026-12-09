"""Independent exact C6 small-order exclusion, Python 3 standard library.
No enumeration of whole-graph colorings; only local partitions on <=7 edges.
"""
from itertools import combinations, permutations, product
from functools import lru_cache


def degseq(n, total, lo=2):
    if n == 0:
        if total == 0:
            yield ()
        return
    for d in range(lo, total // n + 1):
        for tail in degseq(n-1, total-d, d):
            yield (d,) + tail


def labeled_graphs(d):
    n = len(d)
    def go(v, rem, edges):
        if v == n:
            if not any(rem):
                yield frozenset(edges)
            return
        k = rem[v]
        cand = [i for i in range(v+1,n) if rem[i]>0]
        if not 0 <= k <= len(cand):
            return
        for nbr in combinations(cand,k):
            a = list(rem); a[v] = 0
            for u in nbr:
                a[u] -= 1
            if any(a[u] > n-v-2 for u in range(v+1,n)):
                continue
            yield from go(v+1,a,edges+[(v,u) for u in nbr])
    yield from go(0,list(d),[])


def connected(n,E,skip=None):
    v = {0}
    while True:
        w = v | {b for a,b in E if a in v and (a,b)!=skip} | {a for a,b in E if b in v and (a,b)!=skip}
        if w == v:
            return len(v)==n
        v = w


def graph_reps(n,m):
    for d in degseq(n,2*m):
        if d[-1]>=n:
            continue
        groups = [tuple(i for i in range(n) if d[i]==a) for a in sorted(set(d))]
        seen = set()
        for E in labeled_graphs(d):
            if E in seen:
                continue
            if not connected(n,E) or any(not connected(n,E,e) for e in E):
                continue
            # Every graph can be degree-sorted; isomorphisms preserve degree.
            for blocks in product(*(permutations(g) for g in groups)):
                p = tuple(x for g in blocks for x in g)
                seen.add(frozenset(tuple(sorted((p[a],p[b]))) for a,b in E))
            yield E


@lru_cache(None)
def partitions(n):
    if n==0:
        return [()]
    return [p+(c,) for p in partitions(n-1) for c in range(max(p,default=-1)+2)]


def hit(fam,s,nj):
    # Each rectangle of (added edge, color) is a bitset; remove row and column
    # upon choosing a pair. This is a finite exhaustive partial-injection test.
    @lru_cache(None)
    def go(cs):
        if not cs:
            return True
        C=min(cs,key=int.bit_count)
        while C:
            b=C&-C; C-=b
            j,c=divmod(b.bit_length()-1,s)
            strip=(((1<<s)-1)<<(s*j)) | sum(1<<(s*a+c) for a in range(nj))
            if go(tuple(sorted(set(x&~strip for x in cs if not x&b)))):
                return True
        return False
    return go(tuple(sorted(set(fam))))


def simple_paths(n,e):
    x,y=e
    for mid in permutations([v for v in range(n) if v not in e],4):
        p=(x,)+mid+(y,)
        yield frozenset(tuple(sorted(f)) for f in zip(p,p[1:]))


def block(P,E,A,target,limit):
    if not P:
        return (0,0)
    if set.intersection(*(set(p)&E for p in P)):
        return (1,1)
    if limit==1:
        return None
    E=sorted(E); J=[target]+sorted(A)
    X=[(p,sum(1<<j for j,e in enumerate(J) if j==0 or e in p)) for p in P]
    # If the all-distinct full palette admits the insertion, no local universal
    # obstruction can exist. This is just an acceleration, not an exclusion.
    def killed(S,pat):
        s=len(S); fam=[]
        for p,jm in X:
            cs=[pat[i] for i,e in enumerate(S) if e in p]
            if len(set(cs))!=len(cs):
                continue # a repeated color already kills this path
            jm2=sum(1<<(s*j) for j in range(len(J)) if jm>>j&1)
            fam.append(jm2*sum(1<<c for c in cs))
        return hit(fam,s,len(J))
    if not killed(E,tuple(range(len(E)))):
        return None
    for s in range(2,min(limit,len(E))+1):
        for S in combinations(E,s):
            if any(not (p & set(S)) for p,j in X):
                continue
            if not killed(S,tuple(range(s))):
                continue
            if all(killed(S,pat) for pat in partitions(s)):
                return (s,len(partitions(s)))
    return None


def closure(n,E,limit):
    missing=set(combinations(range(n),2))-E
    P={e:list(simple_paths(n,e)) for e in missing}
    A=set()
    while True:
        good=[]; final={}
        for e in sorted(missing-A):
            available=[p for p in P[e] if p<=E|A]
            b=block(available,E,A,e,limit)
            if b is None:
                good.append(e)
            else:
                final[e]=b
        if not good:
            return A,final
        A.update(good)


def main():
    for n,m in [(6,i) for i in range(7,11)]+[(7,8),(7,9),(8,9)]:
        classes=passes=failed=0; maxs=cases=0
        for E in graph_reps(n,m):
            classes+=1
            A,F=closure(n,E,1)
            if len(A)<n*(n-1)//2-m:
                continue
            passes+=1
            A,F=closure(n,E,7)
            assert len(A)<n*(n-1)//2-m,(n,m,E)
            failed+=1
            maxs=max(maxs,max(s for s,c in F.values()))
            cases+=sum(c for s,c in F.values())
            print('local',n,m,sorted(E),'closed added',sorted(A),'remaining',len(F),'max subset',max(s for s,c in F.values()),'terminal partition checks',sum(c for s,c in F.values()),flush=True)
        print('SUMMARY',n,m,classes,passes,failed,maxs,cases,flush=True)
        assert passes==failed

if __name__=='__main__':
    main()
