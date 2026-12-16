from itertools import permutations, combinations_with_replacement
from collections import defaultdict, Counter
from functools import lru_cache
from fractions import Fraction
from math import factorial, prod

# Connected simple bipartite graph classes, fixed ordered bipartition a<=b.
# Canonical row multisets over all column permutations (transpose too if square).
@lru_cache(None)
def perms(b):
    return tuple(permutations(range(b)))

@lru_cache(None)
def pmaps(b):
    return tuple(tuple(sum(((r>>j)&1)<<i for i,j in enumerate(p)) for r in range(1<<b)) for p in perms(b))

def canon(rows,b):
    return min(tuple(sorted(p[r] for r in rows)) for p in pmaps(b))

def connected(rows,b):
    a=len(rows)
    reach=1
    while True:
        nc=0
        for i,r in enumerate(rows):
            if reach>>i&1: nc|=r
        nr=sum(1<<i for i,r in enumerate(rows) if r&nc)
        if nr==reach: return nr==(1<<a)-1 and nc==(1<<b)-1
        reach=nr

def components(s):
    for a in range(1,s//2+1):
        b=s-a
        # All rows nonempty, sorted, use multiset enumeration.
        for rows in combinations_with_replacement(range(1,1<<b),a):
            if not connected(rows,b) or rows!=canon(rows,b): continue
            if a==b:
                tr=tuple(sum(((r>>j)&1)<<i for i,r in enumerate(rows)) for j in range(b))
                if canon(tr,b)<rows: continue
            yield (s,a,rows)

@lru_cache(None)
def comps(s):return tuple(components(s))

def sources(n,lo=2,prev=None):
    if n==0: yield ();return
    # At the first step, rule out the single-component case.
    for s in range(lo,n-1 if prev is None else n+1):
        if n-s==1:continue
        for c in comps(s):
            if prev is not None and c<prev:continue
            for tail in sources(n-s,s,c):yield (c,)+tail

def edges(cs):
    out=[];offset=0
    for s,a,rows in cs:
        for i,r in enumerate(rows):
            for j in range(s-a):
                if r>>j&1:out.append((offset+i,offset+a+j))
        offset+=s
    return tuple(out)

# partitions by blocks: choose a block containing least unused vertex.
@lru_cache(None)
def parts(mask):
    if not mask:return ((),)
    lb=mask&-mask; rem=mask^lb;sub=rem;ans=[]
    while True:
        for p in parts(rem^sub):ans.append((lb|sub,)+p)
        if sub==0:break
        sub=(sub-1)&rem
    return tuple(ans)

@lru_cache(None)
def prepared(n):
    out=defaultdict(list)
    for p in parts((1<<n)-1):
        typ=tuple(sorted((b.bit_count() for b in p),reverse=True))
        ass=[-1]*n
        for j,b in enumerate(p):
            for i in range(n):
                if b>>i&1:ass[i]=j
        out[typ].append((p,tuple(ass)))
    return out

def profile(es,ass,k):
    adj=[0]*k
    for i,j in es:
        u,v=ass[i],ass[j]
        adj[u]|=1<<v;adj[v]|=1<<u
    return tuple(sorted(10*(a>>i&1)+(a&~(1<<i)).bit_count() for i,a in enumerate(adj)))

def matrix(es,n,k):
    rows=sorted(t for t in prepared(n) if len(t)==k)
    ds=[Counter(profile(es,ass,k) for p,ass in prepared(n)[t]) for t in rows]
    cols=sorted(set().union(*ds))
    return rows,cols,[[d[c] for c in cols] for d in ds]

def rankcols(A,prime=None):
    B=[[a if prime else Fraction(a) for a in row] for row in A]
    k=len(B);r=0;inds=[]
    for c in range(len(B[0])):
        j=next((j for j in range(r,k) if (B[j][c]%prime if prime else B[j][c])),None)
        if j is None:continue
        B[j],B[r]=B[r],B[j]
        inv=pow(B[r][c]%prime,-1,prime) if prime else 1/B[r][c]
        B[r]=[(a*inv)%prime if prime else a*inv for a in B[r]]
        for j in range(r+1,k):
            v=B[j][c]
            B[j]=[(a-v*b)%prime if prime else a-v*b for a,b in zip(B[j],B[r])]
        inds.append(c);r+=1
        if r==k:break
    return r,inds

def intparts(n,largest):
    if n==0: yield ();return
    for a in range(min(n,largest),0,-1):
        for t in intparts(n-a,a):yield (a,)+t

def verify_partitions(n):
    groups=prepared(n)
    assert set(groups)==set(intparts(n,n))
    for typ,ps in groups.items():
        expected=factorial(n)//(prod(factorial(a) for a in typ)*prod(factorial(v) for v in Counter(typ).values()))
        assert len(ps)==expected
    return sum(map(len,groups.values()))

def check_full(es,n):
    ranks=[]
    for k in range(1,n+1):
        types,cols,A=matrix(es,n,k)
        r,_=rankcols(A,101)
        ranks.append((len(types),r))
    return ranks

# Classification is exact: failed length-two tests use rational arithmetic,
# and each other graph is certified full rank over the prime field F_101.
def classify(n):
    count=Counter(); good=Counter();fail=[];success=[]
    for cs in sources(n):
        es=edges(cs); shape=tuple(c[0] for c in cs);count[shape]+=1
        types,cols,A=matrix(es,n,2)
        assert len(types)==4 and len(cols)==4
        if rankcols(A)[0]<len(types):
            fail.append(cs);continue
        ranks=check_full(es,n)
        assert all(t==r for t,r in ranks), (cs,ranks)
        success.append(cs);good[shape]+=1
    return count,good,fail,success

if __name__=='__main__':
    from argparse import ArgumentParser
    parser=ArgumentParser();parser.add_argument('--ranks-10-11',action='store_true');args=parser.parse_args()
    expected={8:(33,29,4140),9:(86,77,21147)}
    assert [len(comps(s)) for s in range(2,8)]==[1,1,3,5,17,44]
    for n in (8,9):
        count,good,fail,success=classify(n)
        assert (sum(count.values()),len(success),verify_partitions(n))==expected[n]
        print(n, 'component counts',[(k,count[k],good[k]) for k in sorted(count)])
        print(n, 'failed classes',fail)
        print(n, 'successful edge-count distribution',sorted(Counter(len(edges(cs)) for cs in success).items()))
        assert min(len(edges(cs)) for cs in success)==(n+1)//2
        assert sum(len(edges(cs))==(n+1)//2 for cs in success)==1
        for es in ({8:((0,3),(1,3),(2,3),(4,7),(5,7),(6,7)),9:((0,2),(0,3),(0,5),(1,2),(1,3),(1,4),(6,8),(7,8))}[n],):
            assert all(t==r for t,r in check_full(es,n))
        print(n, 'all classification assertions passed')
    if args.ranks_10_11:
        for n in (10,11):
            es=tuple((i,i+1) for i in range(0,n-1 if n%2==0 else n-3,2))+(((n-3,n-2),(n-3,n-1)) if n%2 else ())
            ranks=check_full(es,n)
            assert verify_partitions(n)=={10:115975,11:678570}[n]
            assert all(r==t-(k==2) for k,(t,r) in enumerate(ranks,1))
            print(n,'rank lower bound',sum(r for t,r in ranks),'of',sum(t for t,r in ranks),'rows',ranks)
