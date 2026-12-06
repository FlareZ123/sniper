from functools import lru_cache
from itertools import combinations
import random,sys

def complement_pm(adj, mask):
    @lru_cache(None)
    def go(m):
        if m==0:return True
        if m.bit_count()%2:return False
        bit=m&-m; i=bit.bit_length()-1
        targets=(m^bit)&~adj[i]
        while targets:
            j=targets&-targets; targets^=j
            if go(m^bit^j):return True
        return False
    return go(mask)

def odd_biclique(adj,mask):
    if not mask:return False
    i=(mask&-mask).bit_length()-1
    B=adj[i]&mask; A=mask^B
    if A.bit_count()%2==0 or B.bit_count()%2==0:return False
    return all((adj[j]&mask)==(B if (A>>j)&1 else A) for j in range(len(adj)) if mask>>j&1)

def components(adj):
    n=len(adj); unseen=(1<<n)-1
    while unseen:
        seen=unseen&-unseen
        while True:
            old=seen
            for i in range(n):
                if seen>>i&1:seen|=adj[i]
            if old==seen:break
        yield seen
        unseen^=seen

def even_large_biclique(adj,m):
    i=(m&-m).bit_length()-1;B=adj[i]&m;A=m^B
    if min(A.bit_count(),B.bit_count())<4 or A.bit_count()%2 or B.bit_count()%2:return False
    return all((adj[j]&m)==(B if A>>j&1 else A) for j in range(len(adj)) if m>>j&1)

def exception(adj,s):
    comps=list(components(adj)); big=[m for m in comps if even_large_biclique(adj,m)]
    if len(big)!=1:return False
    rest=[m.bit_count() for m in comps if m!=big[0]]
    return (rest==[2] and s==2) or (len(rest)>=2 and len(rest)%2==0 and all(x==1 for x in rest) and s==len(rest)//2+1)

def valid_completion(adj,S,U):
    n=len(adj); N=(1<<n)-1; t=U.bit_count()
    if t>S.bit_count():return False
    for p in combinations([i for i in range(n) if S>>i&1],t):
        T=sum(1<<i for i in p)
        if complement_pm(adj,N^(T|U)):return True
    return False

def direct_completion(adj,S):
    n=len(adj); N=(1<<n)-1; C=S
    for i in range(n):
        if S>>i&1:C|=adj[i]
    U=N^C
    @lru_cache(None)
    def go(m):
        if not m:return True
        b=m&-m; i=b.bit_length()-1
        choices=(m^b)&~adj[i]
        if U&b:choices&=S
        elif not S&b:choices&=~U
        while choices:
            c=choices&-choices;choices^=c
            if go(m^b^c):return True
        return False
    return go(N)

def graphs(n):
    def gen(adj):
        k=len(adj)
        if k==n:yield tuple(adj);return
        for S in range(1<<k):
            if any(S>>j&1 and adj[j]&S for j in range(k)):continue
            yield from gen([a|((1<<k) if S>>j&1 else 0) for j,a in enumerate(adj)]+[S])
    yield from gen([])

stats={'graphs':0,'lemma':0,'matchable':0,'eligible':0,'sets':0,'fixed_fail':0,'exception':0,'direct':0}

def check(adj,full=False):
    n=len(adj);N=(1<<n)-1
    stats['graphs']+=1
    assert complement_pm(adj,N)==(not odd_biclique(adj,N)),adj
    stats['lemma']+=1
    if odd_biclique(adj,N):return
    stats['matchable']+=1
    C=[0]*(1<<n); best=[-1]*(n+1); candidates=[[] for _ in range(n+1)]
    for S in range(1,1<<n):
        b=S&-S;i=b.bit_length()-1;C[S]=C[S^b]|b|adj[i];s=S.bit_count()
        if C[S].bit_count()>best[s]:best[s]=C[S].bit_count();candidates[s]=[S]
        elif C[S].bit_count()==best[s]:candidates[s].append(S)
    for s in range(1,n+1):
        if best[s]+s<n:continue
        stats['eligible']+=1
        ok=False
        for S in candidates[s]:
            U=N^C[S];a=valid_completion(adj,S,U)
            if full or n<=6:
                assert a==direct_completion(adj,S),(adj,S,U,a)
                stats['direct']+=1
            stats['sets']+=1
            if a:ok=True
            else:stats['fixed_fail']+=1
        e=exception(adj,s)
        assert ok != e,(adj,s,best[s],candidates[s],e,ok)
        if e:
            stats['exception']+=1
            assert best[s]+s==n
            assert not any(direct_completion(adj,S) for S in range(1,1<<n) if S.bit_count()==s)

def biclique_plus(a,b,isolates,edge):
    n=a+b+isolates+2*edge;adj=[0]*n
    for i in range(a):
        for j in range(a,a+b):adj[i]|=1<<j;adj[j]|=1<<i
    if edge:adj[-1]=1<<(n-2);adj[-2]=1<<(n-1)
    return tuple(adj)

if __name__=='__main__':
    for n in (2,4,6):
        for adj in graphs(n):check(adj,False)
        print(n,stats,flush=True)
    for a,b in [(2,2),(2,4),(2,6),(4,4),(4,6),(6,6)]:
        for isolates,edge in [(0,0),(2,0),(4,0),(0,1)]:
            if a+b+isolates+2*edge<=14:check(biclique_plus(a,b,isolates,edge),False)
    print('structured',stats,flush=True)
    rng=random.Random(5404047)
    for n in (8,10,12):
        for t in range(100):
            adj=[0]*n;edges=list(combinations(range(n),2));rng.shuffle(edges);p=rng.uniform(.15,.95)
            for i,j in edges:
                if not adj[i]&adj[j] and rng.random()<p:adj[i]|=1<<j;adj[j]|=1<<i
            check(tuple(adj),False)
        print('random',n,stats,flush=True)
