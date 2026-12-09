from itertools import combinations, permutations
from collections import Counter
from functools import lru_cache
N=7; FULL=(1<<N)-1; CUTS=range(1<<(N-1)); U=(1<<len(CUTS))-1
SETS=[s for s in range(1,FULL+1) if s.bit_count()>=2]
MONO={s:sum(1<<a for a in CUTS if s&a==s or s&a==0) for s in SETS}
LINES0=[(0,1,2),(0,3,4),(0,5,6),(1,3,5),(1,4,6),(2,3,6),(2,4,5)]
FANOS=sorted({tuple(sorted(sum(1<<p[i] for i in l) for l in LINES0)) for p in permutations(range(N))})
assert len(FANOS)==30 and all(sum(1 for a in CUTS if any((e&a==e or e&a==0) for e in f))==len(CUTS) for f in FANOS)
PARTS={s:[] for s in SETS}
for s in SETS:
    a=FULL^s
    p=a
    while True:
        q=a^p
        if p.bit_count()<=2 and q.bit_count()<=2:PARTS[s].append((p,q))
        if p==0:break
        p=(p-1)&a

def cert(G):
    ind=[not any(e&s==e for e in G) for s in range(FULL+1)]
    avail={s for s in SETS if not ind[s] or any(ind[p] and ind[q] for p,q in PARTS[s])}
    for f in FANOS:
        if all(s in avail for s in f):return f,'Fano',0
    edges=sorted((s for s in avail if not any(t!=s and t&s==t for t in avail)),key=lambda s:(s.bit_count(),s))
    masks=[MONO[s] for s in edges]
    bycut=[tuple(i for i,m in enumerate(masks) if m>>a&1) for a in CUTS]
    calls=0
    @lru_cache(None)
    def dfs(rem,k):
        nonlocal calls
        calls+=1
        if not rem:return ()
        if k==0:return None
        cand=[(rem&m).bit_count() for m in masks]
        if sum(sorted(cand,reverse=True)[:k])<rem.bit_count():return None
        cuts=[a for a in CUTS if rem>>a&1]
        a=min(cuts,key=lambda a:len(bycut[a]))
        for i in sorted(bycut[a],key=lambda i:-cand[i]):
            v=dfs(rem&~masks[i],k-1)
            if v is not None:return (i,)+v
        return None
    res=dfs(U,7)
    if res is None:return None,'FAIL',calls
    return tuple(edges[i] for i in res),'cover',calls

def run():
    hist=Counter();calls=0
    for a in range(N//2+1):
        E=[(1<<i)|(1<<j) for i in range(a) for j in range(a,N)]
        for code in range(1<<len(E)):
            G=[e for i,e in enumerate(E) if code>>i&1]
            c,typ,z=cert(G);calls+=z
            assert c is not None
            assert len(c)<=7 and all(any(e&s==e for e in G) or any(not any(e&p==e or e&q==e for e in G) for p,q in PARTS[s]) for s in c)
            m=0
            for s in c:m|=MONO[s]
            assert m==U
            hist[typ]+=1
        print('split',a,'passed',dict(hist),'calls',calls,flush=True)
    print('PASS',sum(hist.values()),'labeled bipartite graphs',dict(hist),'cover recursion calls',calls,flush=True)
if __name__=='__main__':run()
