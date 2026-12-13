"""Exact replay of every binary (a,3) boundary between analytic lower/upper bounds.
Fixed seeded packings are witnesses only; no probabilistic inference. All count
tables, joined subsets, mark placements, and forced-value updates are exact.
"""
from itertools import product, permutations
from functools import reduce, lru_cache
from operator import and_, or_

TYPES = [(1,0),(0,2),(2,1),(1,2),(2,0),(2,3)]
def blocks(n,a,b,T,R):
    assert len(T)==a and len(R)==b and len(set(T+R))==a+b
    assert all(0<=i<n for i in T+R)
    return [T,R]+[(i,) for i in range(n) if i not in T and i not in R]


def initial(a,b):
    return tuple(range(a)),tuple(range(a,a+b))


def profile(n,a,b,m,Q):
    P=blocks(n,a,b,*initial(a,b)); Q=blocks(n,a,b,*Q)
    par=list(range(n))
    def root(x):
        while x!=par[x]:
            x=par[x]
        return x
    for s in P+Q:
        for x in s[1:]:
            par[root(x)]=root(s[0])
    G={root(i):[0,0] for i in range(n)}
    for i,s in enumerate(P):
        G[root(s[0])][0]+=1+(a-1)*(i==m[0])+(b-1)*(i==m[1])
    for s in Q:
        G[root(s[0])][1]+=1
    return tuple(sorted(map(tuple,G.values())))


def possible_pairs(a,b,base):
    out=set()
    for i,j in product(range(len(base)),repeat=2):
        if i==j and base[i][1]<2:
            continue
        out.add(tuple(sorted((x,y+(a-1)*(k==i)+(b-1)*(k==j))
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


def packing_reps(n,a,b,m):
    # The stabilizer of the marked initial packing permutes independently
    # the actual a-block, actual b-block, and all unmarked free points.
    marked=sorted({a+b+x-2 for x in m if x>=2})
    strata=[tuple(range(a)),tuple(range(a,a+b))]+[(x,) for x in marked]+[
        tuple(x for x in range(a+b,n) if x not in marked)]
    caps=tuple(map(len,strata))
    for t in bounded_comps(a,caps):
        for r in bounded_comps(b,tuple(c-u for c,u in zip(caps,t))):
            T=tuple(x for s,u in zip(strata,t) for x in s[:u])
            R=tuple(x for s,u,v in zip(strata,t,r) for x in s[u:u+v])
            yield T,R


def star_candidates(a,b,n,verbose=False):
    # Endpoints both zero w.l.o.g.; bit j represents the (n-1)-bit truth
    # table j for counts 1,...,n-1, in the usual binary encoding.
    U=(1<<(1<<(n-1)))-1
    ones=[0]+[U//((1<<(1<<i))+1)*(1<<(1<<i))
              for i in range(n-1)]+[0]
    @lru_cache(4096 if n<=19 else 128)
    def eqs(pairs):
        res=U
        for x,y in subset_pairs(pairs):
            res&=U^(ones[x]^ones[y])
        return res
    @lru_cache(1024 if n<=19 else 64)
    def allowed(base):
        return reduce(or_,(eqs(p) for p in possible_pairs(a,b,base)),0)
    candidates=[]
    for m in TYPES:
        if max(m)>=n-a-b+2: continue
        p=tuple(sorted((len(s),1+(a-1)*(i==m[0])+(b-1)*(i==m[1]))
                       for i,s in enumerate(blocks(n,a,b,*initial(a,b)))))
        rem=U^eqs(p)
        bases=sorted(set(profile(n,a,b,m,q) for q in packing_reps(n,a,b,m)), key=lambda p:(-len(p),p))
        for base in bases:
            rem&=allowed(base)
            if not rem:
                break
        if verbose: print(" type",m,"bases",len(bases),"residual",rem.bit_count(),flush=True)
        while rem:
            low=rem&-rem; rem^=low
            candidates.append((m,(low.bit_length()-1)<<1))
    return candidates


@lru_cache(maxsize=256)
def card(a,b,n,p):
    B=blocks(n,a,b,*p);m=len(B)
    bm=[sum(1<<x for x in s) for s in B]
    words=[sum(bm[j] for j in range(m) if s>>j&1) for s in range(1<<m)]
    tables=[]
    for x,y in permutations(range(m),2):
        counts=[0]*(n+1)
        for s in range(1<<m):counts[s.bit_count()+(a-1)*(s>>x&1)+(b-1)*(s>>y&1)]|=1<<s
        tables.append(tuple(counts))
    return tuple(words),tuple(tables)

def option(F,table):
    out=0
    while F:
        low=F&-F;F^=low
        out|=table[low.bit_length()-1]
    return out

def propagate(a,b,n,m,F,packings):
    Q=n-a-b+2; full=(1<<(1<<Q))-1
    pairs=list(permutations(range(Q),2))
    words,tables=card(a,b,n,initial(a,b)); o=option(F,tables[pairs.index(m)])
    values={w:(o>>j)&1 for j,w in enumerate(words)}
    opts=[]
    for p in packings:
        words,tables=card(a,b,n,p)
        opts.append((words,set(option(F,t) for t in tables)))
    rounds=0
    while True:
        rounds+=1;old=len(values)
        for i,(words,oo) in enumerate(opts):
            one=zero=0
            for j,w in enumerate(words):
                v=values.get(w,-1)
                if v==1:one|=1<<j
                elif v==0:zero|=1<<j
            vv={o for o in oo if not(o&zero or ((full^o)&one))}
            if not vv:return rounds
            opts[i]=(words,vv)
            newone=reduce(and_,vv,full)&~one
            newzero=reduce(and_,(full^o for o in vv),full)&~zero
            while newone:
                low=newone&-newone;newone^=low;values[words[low.bit_length()-1]]=1
            while newzero:
                low=newzero&-newzero;newzero^=low;values[words[low.bit_length()-1]]=0
        if len(values)==old:
            return 0

def bounds(a,b):
    d=b-1;c=(a-1)%d
    A=2*a+max(c,d-c)-1
    e=a-b;r=b%e
    W=max(2*a-1,a+2*b-1+max(r,e-r))
    B=a+3*b+(b==3)
    return max(A,W),max(A,B),A,W

def random_packings(a,b,n,count,seed):
    import random
    rng=random.Random(seed)
    out=[];seen={initial(a,b)}
    T,R=initial(a,b);free=tuple(range(a+b,n))
    for x in T:
        for y in free:
            p=(tuple(sorted(set(T)-{x}|{y})),R)
            if p not in seen:seen.add(p);out.append(p)
    for x in R:
        for y in free:
            p=(T,tuple(sorted(set(R)-{x}|{y})))
            if p not in seen:seen.add(p);out.append(p)
    rng.shuffle(out)
    while len(out)<count:
        w=rng.sample(range(n),a+b);p=(tuple(sorted(w[:a])),tuple(sorted(w[a:])))
        if p not in seen:seen.add(p);out.append(p)
    return out


EXPECTED={(4,3,10):52,(4,3,11):0,(4,3,12):0,(4,3,13):0,
          (5,3,11):456,(5,3,12):168,(5,3,13):0,(5,3,14):0,
          (6,3,14):44,(6,3,15):0,(7,3,15):120,(7,3,16):112,
          (8,3,16):1644,(8,3,17):140}
EXPECTED_RESIDUAL={(5,3,11):12,(5,3,12):8,(8,3,16):10,(8,3,17):4}

def structured_packings(a,b,n):
    from itertools import combinations
    T,R=initial(a,b);C=tuple(x for x in range(n) if x not in T)
    ps=random_packings(a,b,n,350,1819+n);seen=set(ps)|{(T,R)}
    def add(p):
        if p not in seen:seen.add(p);ps.insert(0,p)
    for X in combinations(C,a):
        for Y in combinations(T,b):add((X,Y))
    for Y in combinations(C,b):add((T,Y))
    return ps

def main():
    total=second=0
    cases={(a,3,n) for a in range(4,10) for n in range(*bounds(a,3)[:2])}
    assert cases==set(EXPECTED)
    for a,b,n in sorted(cases):
        cand=star_candidates(a,b,n);assert len(cand)==EXPECTED[a,b,n]
        if cand:
            ps=random_packings(a,b,n,80,1701+a*100+n)
            left=[(m,F) for m,F in cand if not propagate(a,b,n,m,F,ps)]
        else:left=[]
        assert len(left)==EXPECTED_RESIDUAL.get((a,b,n),0)
        if left:
            ps=structured_packings(a,b,n)
            assert all(propagate(a,b,n,m,F,ps) for m,F in left)
        total+=len(cand);second+=len(left)
        print(f'a={a} b={b} n={n}: star={len(cand)}, second-stage={len(left)}, survivors=0',flush=True)
    assert total==2736 and second==34
    print('PASS: 14 boundary arities, 2736 residual marked cards, 34 second-stage cases, zero survivors.')

if __name__=='__main__':main()
