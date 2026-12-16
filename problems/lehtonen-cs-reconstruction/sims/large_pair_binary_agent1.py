"""Exact finite boundary certificate for strong binary (a,2)-reconstruction.

No numerical arithmetic, solver, randomness, or search for a proof at replay.
The six arities are the only exceptions to the manuscript's analytic stock bound.
"""
from itertools import product, permutations
from functools import reduce, lru_cache
from operator import and_, or_

TYPES = [(1,0),(0,2),(2,1),(1,2),(2,0),(2,3)]
CERT = {
    (5,10): [((0,1,2,3,7),(4,5)),((0,1,2,5,9),(6,7)),
             ((0,1,2,3,5),(7,9)),((0,1,2,3,8),(6,7)),
             ((0,1,2,3,8),(5,6)),((0,1,2,3,9),(4,5)),
             ((0,1,2,3,5),(4,6)),((0,1,2,3,7),(4,9)),
             ((0,1,2,5,8),(6,9)),((0,1,2,3,4),(7,9)),
             ((0,1,2,3,4),(5,7))],
    (5,11): [((0,1,2,3,4),(7,9)),((0,1,2,3,8),(9,10))],
    (5,12): [((0,1,2,3,9),(5,7)),((0,1,2,9,10),(8,11))],
    (6,12): [((0,1,2,3,4,9),(6,7)),((0,1,2,3,4,10),(5,9)),
             ((0,1,2,3,4,10),(8,11))],
    (6,13): [((0,1,2,3,4,10),(5,8)),((0,1,2,3,8,10),(9,11)),
             ((0,1,2,10,11,12),(6,7)),((0,1,6,7,8,10),(11,12)),
             ((4,6,7,9,11,12),(2,3))],
    (7,14): [((0,1,2,7,11,12,13),(8,9)),((0,1,2,10,11,12,13),(3,4)),
             ((0,1,2,3,4,5,11),(7,10)),((0,1,2,3,4,5,11),(6,9))],
}
EXPECTED = {(5,10):64,(5,11):14,(5,12):2,(6,12):96,(6,13):30,(7,14):178}


def blocks(n,a,T,R):
    assert len(T)==a and len(R)==2 and len(set(T+R))==a+2
    assert all(0<=i<n for i in T+R)
    return [T,R]+[(i,) for i in range(n) if i not in T and i not in R]


def initial(a):
    return tuple(range(a)),(a,a+1)


def profile(n,a,m,Q):
    P=blocks(n,a,*initial(a)); Q=blocks(n,a,*Q)
    par=list(range(n))
    def root(x):
        while x!=par[x]:
            x=par[x]
        return x
    for b in P+Q:
        for x in b[1:]:
            par[root(x)]=root(b[0])
    G={root(i):[0,0] for i in range(n)}
    for i,b in enumerate(P):
        G[root(b[0])][0]+=1+(a-1)*(i==m[0])+(i==m[1])
    for b in Q:
        G[root(b[0])][1]+=1
    return tuple(sorted(map(tuple,G.values())))


def possible_pairs(a,base):
    out=set()
    for i,j in product(range(len(base)),repeat=2):
        if i==j and base[i][1]<2:
            continue
        out.add(tuple(sorted((x,y+(a-1)*(k==i)+(k==j))
                             for k,(x,y) in enumerate(base))))
    return out


def subset_pairs(pairs):
    out={(0,0)}
    for a,b in pairs:
        out|={(x+a,y+b) for x,y in out}
    return out


def bounded_comps(n,caps):
    if not caps:
        if n==0:
            yield ()
        return
    for i in range(max(0,n-sum(caps[1:])),min(n,caps[0])+1):
        for tail in bounded_comps(n-i,caps[1:]):
            yield (i,)+tail


def packing_reps(n,a,m):
    # The stabilizer of the marked initial packing permutes independently
    # the actual a-block, actual pair, and all unmarked free points.
    marked=sorted({a+x for x in m if x>=2})
    strata=[tuple(range(a)),(a,a+1)]+[(x,) for x in marked]+[
        tuple(x for x in range(a+2,n) if x not in marked)]
    caps=tuple(map(len,strata))
    for t in bounded_comps(a,caps):
        for r in bounded_comps(2,tuple(c-u for c,u in zip(caps,t))):
            T=tuple(x for s,u in zip(strata,t) for x in s[:u])
            R=tuple(x for s,u,v in zip(strata,t,r) for x in s[u:u+v])
            yield T,R


def star_candidates(a,n):
    # Endpoints both zero w.l.o.g.; bit j represents the (n-1)-bit truth
    # table j for counts 1,...,n-1, in the usual binary encoding.
    U=(1<<(1<<(n-1)))-1
    ones=[0]+[U//((1<<(1<<i))+1)*(1<<(1<<i))
              for i in range(n-1)]+[0]
    @lru_cache(None)
    def eqs(pairs):
        res=U
        for x,y in subset_pairs(pairs):
            res&=U^(ones[x]^ones[y])
        return res
    @lru_cache(None)
    def allowed(base):
        return reduce(or_,(eqs(p) for p in possible_pairs(a,base)),0)
    candidates=[]
    for m in TYPES:
        p=tuple(sorted((len(b),1+(a-1)*(i==m[0])+(i==m[1]))
                       for i,b in enumerate(blocks(n,a,*initial(a)))))
        rem=U^eqs(p)
        for base in set(profile(n,a,m,q) for q in packing_reps(n,a,m)):
            rem&=allowed(base)
            if not rem:
                break
        while rem:
            low=rem&-rem; rem^=low
            candidates.append((m,(low.bit_length()-1)<<1))
    return candidates


def card(a,n,p):
    B=blocks(n,a,*p);m=len(B)
    bm=[sum(1<<x for x in b) for b in B]
    W=[sum(bm[j] for j in range(m) if s>>j&1) for s in range(1<<m)]
    wordbits=[1<<w for w in W];D=sum(wordbits)
    tables=[]
    for x,y in permutations(range(m),2):
        counts=[0]*(n+1)
        for s,b in enumerate(wordbits):
            counts[s.bit_count()+(a-1)*(s>>x&1)+(s>>y&1)]|=b
        tables.append(counts)
    return D,tables


def option(F,table):
    out=0
    while F:
        low=F&-F;F^=low
        out|=table[low.bit_length()-1]
    return out


def reject(F,Pm,carddata):
    D,tables=carddata[0]
    one=option(F,tables[Pm]);zero=D^one
    opts=[(D,set(option(F,t) for t in tables)) for D,tables in carddata[1:]]
    rounds=0
    while True:
        rounds+=1;old=(one,zero)
        for i,(D,oo) in enumerate(opts):
            vv={o for o in oo if not(o&zero or ((D^o)&one))}
            if not vv:
                return rounds
            opts[i]=(D,vv)
            one|=reduce(and_,vv,D)
            zero|=reduce(and_,(D^o for o in vv),D)
        if (one,zero)==old:
            return 0


def main():
    total=0
    for (a,n),packings in CERT.items():
        cand=star_candidates(a,n)
        assert len(cand)==EXPECTED[a,n]
        data=[card(a,n,p) for p in [initial(a)]+packings]
        perms=list(permutations(range(n-a),2))
        rounds=[reject(F,perms.index(m),data) for m,F in cand]
        assert all(rounds),(a,n,[(m,F) for (m,F),r in zip(cand,rounds) if not r])
        total+=len(cand)
        print(f'a={a} n={n}: {len(cand)} residual initial cards rejected; '
              f'{len(packings)} additional packings; max sweeps {max(rounds)}')
    assert total==384
    print('PASS: all 384 residual marked-card possibilities rejected.')

if __name__=='__main__':
    main()
