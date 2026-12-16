"""Independent exact checks for the canonical pivot-block parking statistic.
Python 3 standard library only. Integer arithmetic throughout.
"""
from itertools import product, combinations
from math import factorial, comb
from functools import lru_cache


def cost(x,y,N): return 0 if x==-1 else 1 << (x*N+y)


def assignment_catalog(adj,n):
    """For every feasible (d,S), canonical assignment; plus free-subset optimum per d."""
    m=len(adj); by_sub={}; by_d={}
    opts=[tuple(x for x in range(m) if y in adj[x])+(-1,) for y in range(n)]
    for a in product(*opts):
        d=tuple(a.count(x) for x in range(m))
        S=sum(1<<y for y,x in enumerate(a) if x!=-1)
        c=sum(cost(x,y,n) for y,x in enumerate(a))
        for dic,key in ((by_sub,(d,S)),(by_d,d)):
            if key not in dic or c<dic[key][0]: dic[key]=c,a
    return {k:v[1] for k,v in by_sub.items()},{k:v[1] for k,v in by_d.items()}


def potentials(adj,n,a):
    """Compute minimal root potentials from non-dummy assigned slots."""
    X=tuple(sorted(set(a)-{-1})); p={-1:0}
    edges=[]
    for y,x in enumerate(a):
        if x==-1: continue
        for z in (-1,)+X:
            if z!=x and (z==-1 or y in adj[z]):
                edges.append((z,x,cost(x,y,n)-cost(z,y,n)))
    for _ in X:
        q=p.copy()
        for z,x,w in edges:
            if z in p: q[x]=max(q.get(x,p[z]+w),p[z]+w)
        p=q
    assert set(p)==set(X)|{-1}
    assert all(p[x]>=p[z]+w for z,x,w in edges)
    return p


def extend(adj,n,a):
    p=potentials(adj,n,a); X=tuple(x for x in p if x!=-1)
    piv={}; K=[]
    for y in range(n):
        cand={x:cost(x,y,n)-p[x] for x in (-1,)+X if x==-1 or y in adj[x]}
        v=min(cand.values()); M=[x for x,c in cand.items() if c==v]
        if len(M)==1: x=M[0]
        else:
            assert len(M)==2 and a[y] in M and a[y]!=-1
            x=a[y]; assert x not in piv; piv[x]=y
        if a[y]!=-1: assert x==a[y]
        K.append(x)
    assert set(piv)==set(X)
    return tuple(K),piv


def verify_matching(m,n):
    checked=graphs=0
    for masks in product(range(1<<n),repeat=m):
        adj=tuple(frozenset(y for y in range(n) if mask>>y&1) for mask in masks)
        by_sub,by_d=assignment_catalog(adj,n); graphs+=1
        image={}
        for (d,S),a in by_sub.items():
            K,piv=extend(adj,n,a); k=tuple(K.count(x) for x in range(m))
            assert K==by_d[k]
            K0,piv0=extend(adj,n,K)
            assert K0==K and piv0==piv
            assert all(S>>y&1 for y in piv.values())
            key=(k,S); assert key not in image; image[key]=d
            checked+=1
        # Converse: enumerate every pivot-containing subset of each canonical block.
        expected={}
        for k,K in by_d.items():
            KK,piv=extend(adj,n,K); assert K==KK
            selected=sum(1<<y for y,x in enumerate(K) if x!=-1)
            mandatory=sum(1<<y for y in piv.values())
            opt=selected^mandatory
            s=opt
            while True:
                S=s|mandatory
                d=tuple(sum(1 for y,x0 in enumerate(K) if x0==x and S>>y&1) for x in range(m))
                assert (k,S) not in expected
                expected[k,S]=d
                if not s: break
                s=(s-1)&opt
        assert image==expected
    print('matching:',m,n,'graphs',graphs,'feasible subset/profile pairs',checked,flush=True)
    return graphs,checked


def block_stat(block,subword,pivot,root=None):
    """block slots sorted; subword ordered by original car positions.
    Integer preferences <n are ordinary; filters represented as tuples.
    """
    block=tuple(sorted(block)); assert len(block)==len(subword)
    e={label:pos for pos,label in zip(block,subword) if isinstance(label,int) and label!=root}
    assert set(e)<=set(block) and pivot not in e and (root is None or root not in e)
    assert len(set(e.values()))==len(e)
    incoming=set(e.values()); seen=set(); weight=0
    for s in block:
        if s in incoming: continue
        path=[s]
        while path[-1] in e: path.append(e[path[-1]])
        assert len(set(path))==len(path)
        seen.update(path)
        if path[-1]==root: continue
        if path[-1]==pivot: weight+=len(path)
        else: weight+=path.index(min(path))+1
    # Unseen vertices lie on directed cycles, weight zero.
    assert all(y in e and e[y] not in seen for y in set(block)-seen)
    return weight


def prep_word_type(n,rel,filters,weights):
    alphabet=tuple(range(n))+tuple((j,c) for j,v in enumerate(weights) for c in range(v))
    neighborhoods=tuple(frozenset(y for y in range(n) if rel[x]>>y&1) for x in range(n))+tuple(filters)
    @lru_cache(None)
    def data(a,b):
        H=tuple(x for x in range(n) if a[x]>=2)
        S=sum(1<<y for y in range(n) if a[y]==0)
        d=tuple(a[x]-1 if x in H else 0 for x in range(n))+b
        adj=tuple(N-set(H) for N in neighborhoods)
        # independently solve only the missing slots, not the extended profile.
        opts=[tuple(x for x,N in enumerate(adj) if y in N and d[x]>0) if S>>y&1 else (-1,) for y in range(n)]
        best=None
        for A in product(*opts):
            if tuple(A.count(x) for x in range(len(d)))!=d: continue
            c=sum(cost(x,y,n) for y,x in enumerate(A))
            if best is None or c<best[0]: best=(c,A)
        if best is None: return None
        K,piv=extend(adj,n,best[1]);
        blocks=[]
        for x,p in piv.items():
            slots={y for y,r in enumerate(K) if r==x}
            root=x if x<n else None
            if root is not None: slots.add(root)
            blocks.append((x,slots,p,root))
        return blocks
    def statistic(word):
        a=tuple(word.count(x) for x in range(n))
        b=tuple(sum(isinstance(x,tuple) and x[0]==j for x in word) for j in range(len(filters)))
        B=data(a,b)
        if B is None: return None
        s=0
        for x,slots,p,root in B:
            subword=tuple(y for y in word if (isinstance(y,int) and y in slots) or (root is None and isinstance(y,tuple) and y[0]==x-n))
            s+=block_stat(slots,subword,p,root)
        return s
    return alphabet, neighborhoods, statistic


def direct_feasible(word,n,neighborhoods):
    # Literal existence of injective assignment of car preferences to slots.
    used={0}
    for x in word:
        i=x if isinstance(x,int) else n+x[0]
        used={mask|1<<j for mask in used for j in neighborhoods[i] if not mask>>j&1}
        if not used: return False
    return bool(used)


def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c


def magic_from_evals(E):
    n=len(E)-1; out=[0]*(n+1); q=[1]
    for d in range(n+1):
        c=E[0]*factorial(n)//factorial(d)
        row=mul(q,[(-1)**j*comb(n-d,j) for j in range(n-d+1)])
        for i,x in enumerate(row): out[i]+=c*x
        E=[y-x for x,y in zip(E,E[1:])]
        q=mul(q,[-d,d+1])
    return tuple(out)


def literal_ehrhart(n,neighborhoods,weights,t):
    # Count by all Hall inequalities, enumerate possible integer coordinate tuples.
    # This is equivalent to literal integral capacity matching by Hall.
    masks=tuple(sum(1<<y for y in N) for N in neighborhoods)
    caps=[sum(w for M,w in zip(masks,weights) if M&S)*t for S in range(1<<n)]
    # recursively prune all subset inequalities among assigned coordinates
    counts=[0]*(1<<n)
    def rec(i):
        if i==n: return 1
        cap=min(caps[S|1<<i]-counts[S] for S in range(1<<i))
        total=0
        for a in range(cap+1):
            for S in range(1<<i): counts[S|1<<i]=counts[S]+a
            total+=rec(i+1)
        return total
    return rec(0)


def verify_word(n,rel,filters=(),weights=(),literal=True):
    alph,neighborhoods,statistic=prep_word_type(n,rel,filters,weights)
    cnt=[0]*(n+1); allwords=0
    for word in product(alph,repeat=n):
        s=statistic(word)
        if literal: assert (s is not None)==direct_feasible(word,n,neighborhoods),(rel,filters,weights,word,s)
        if s is not None:
            assert 0<=s<=n; cnt[s]+=1
        allwords+=1
    E=[literal_ehrhart(n,neighborhoods,(1,)*n+weights,t) for t in range(n+1)]
    exp=magic_from_evals(E)
    assert tuple(cnt)==exp,(rel,filters,weights,cnt,exp,E)
    return allwords


def preorders(n):
    for rel in product(*[tuple(mask for mask in range(1<<n) if mask>>i&1) for i in range(n)]):
        if all(not (rel[j]&~rel[i]) for i in range(n) for j in range(n) if rel[i]>>j&1): yield rel


def all_filters(n,rel):
    return [frozenset(i for i in range(n) if S>>i&1) for S in range(1,1<<n) if all(not(rel[i]&~S) for i in range(n) if S>>i&1)]


def run_words():
    instances=words=0
    for n in range(1,5):
        for rel in preorders(n):
            words+=verify_word(n,rel); instances+=1
            if n<=3:
                fs=all_filters(n,rel)
                for f in fs:
                    for v in (1,2):
                        words+=verify_word(n,rel,(f,),(v,)); instances+=1
                for f,g in combinations(fs,2):
                    words+=verify_word(n,rel,(f,g),(1,1)); instances+=1
        print('words through n=',n,'instances',instances,'literal words',words,flush=True)
    import random
    rng=random.Random(437031)
    p4=list(preorders(4)); p5=list(preorders(5))
    for n,ps,num in ((4,p4,150),(5,p5,45)):
        for _ in range(num):
            rel=rng.choice(ps); fs=all_filters(n,rel)
            f=tuple(rng.sample(fs,min(len(fs),rng.choice((1,2)))))
            v=tuple(rng.choice((1,2)) for _ in f)
            words+=verify_word(n,rel,f,v); instances+=1
        print('weighted random n=',n,'instances',instances,'literal words',words,flush=True)
    print('PASS all',instances,words,flush=True)


if __name__=='__main__':
    import sys
    if 'matching' in sys.argv:
        for m,n in ((1,4),(2,4),(3,3),(3,4),(4,3)): verify_matching(m,n)
    if 'words' in sys.argv: run_words()
