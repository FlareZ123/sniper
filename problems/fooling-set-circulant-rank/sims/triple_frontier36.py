"""Three pair-frontiers + exact shadow rank allocation for odd prime powers."""
from itertools import combinations, product
from functools import lru_cache
from math import comb
from double_cut36 import phi, antichains, weighted, joint_certificate

PAIRS=list(combinations(range(3),2))

@lru_cache(None)
def compatible(a,b,d):
    if not d:return (a&b&1)!=0
    top=1<<d
    if a&b&top:return True
    if (a|b)&top:return compatible(a&(top-1),b&(top-1),d-1)
    return False

@lru_cache(None)
def mask_data(p,d):
    n=1<<(d+1)
    w=[phi(p,i) for i in range(d+1)]
    costs=tuple(sum(w[i] for i in range(d+1) if m>>i&1) for m in range(n))
    heights=tuple(m.bit_length()-1 for m in range(n))
    compat=tuple(sum(1<<j for j in range(1,n) if compatible(i,j,d)) for i in range(n))
    return costs,heights,compat

@lru_cache(None)
def allowed_masks(p,d,maxlevel,required):
    return tuple(m for m in range(1,1<<(maxlevel+1)) if m&required==required)


def groups(f, cut, outer, slicer, pair_frontier):
    """List (allowed max slicing level, mandatory mask, original orbit weight).
    Pair frontier coordinates are ordered by axis index.
    """
    q,b=f[outer];p,a=f[slicer]
    frontier=pair_frontier[tuple(sorted((outer,slicer)))]
    if outer>slicer:frontier=tuple((j,i) for i,j in frontier)
    d={}
    for i in range(cut+1,b+1):
        maxlevel=max((j for ii,j in frontier if ii>=i),default=0)
        must=sum(1<<j for ii,j in frontier if ii==i)
        d[maxlevel,must]=d.get((maxlevel,must),0)+phi(q,i)
    return tuple((m,s,w) for (m,s),w in sorted(d.items()))


def exact_shadow(p,a,G,J,limit=100000):
    """Min over compatible masks for outer conductor groups.
    None if computational cap, infinity if infeasible.
    The mean cost is at least P - min(max support height powers)+1.
    """
    P=p**a
    if a>9:return None
    cost,ht,compat=mask_data(p,a)
    g=[(allowed_masks(p,a,m,s),w) for m,s,w in G]
    j=[(allowed_masks(p,a,m,s),w) for m,s,w in J]
    if any(not opts for opts,w in g+j):return float('inf')
    def prod(xs):
        n=1
        for opts,w in xs:n*=len(opts)
        return n
    if prod(g)>prod(j):g,j=j,g
    if prod(g)>limit:return None
    jbits=[(sum(1<<m for m in opts),w) for opts,w in j]
    # Precompute exact minimum partner cost by height bound for a mask set.
    @lru_cache(None)
    def min_by_height(bits,h):
        best=None
        while bits:
            l=bits&-bits;m=l.bit_length()-1;bits^=l
            if ht[m]<=h and (best is None or cost[m]<best):best=cost[m]
        return best
    best=float('inf')
    g.sort(key=lambda x:len(x[0]))
    def rec(k,co,mx,bits):
        nonlocal best
        if co>=best:return
        if k==len(g):
            for h in range(a+1):
                cc=co+P-p**min(mx,h)+1
                for opts,w in jbits:
                    c=min_by_height(opts&bits,h)
                    if c is None:break
                    cc+=w*c
                else:best=min(best,cc)
            return
        opts,w=g[k]
        for m in opts:
            bb=bits&compat[m]
            if any(not(bb&opts2) for opts2,w2 in jbits):continue
            rec(k+1,co+w*cost[m],max(mx,ht[m]),bb)
    rec(0,0,0,(1<<(1<<(a+1)))-1)
    return best


def cost_pair(f,pair,D):
    i,j=pair;p,a=f[i];q,b=f[j]
    return sum(phi(p,u)*phi(q,v) for u,v in D)


def missing_required(f,F):
    req=[{e} for p,e in f]
    seen=[set() for _ in f]
    for (i,j),D in F.items():
        if max((u for u,v in D),default=0)<f[i][1]:req[j].update(range(1,f[j][1]+1))
        if max((v for u,v in D),default=0)<f[j][1]:req[i].update(range(1,f[i][1]+1))
        seen[i].update(u for u,v in D);seen[j].update(v for u,v in D)
    return [a-b for a,b in zip(req,seen)]


def bound_cut(f,F,pair,u,v,T):
    i,j=pair;k=3-i-j
    q,b=f[i];r,c=f[j];p,a=f[k];X,Y,P=q**b,r**c,p**a
    d,e=q**u,r**v; M,N=X-d+1,Y-e+1
    assert all(s<=u or t<=v for s,t in F[pair])
    # Mixed XY payments, plus collapsed slicing-pair payments.
    pay=0
    for s,t in F[pair]:
        x,y=phi(q,s),phi(r,t)
        pay+=x*y-(x if s>u else y if t>v else 1)
    for out,cut in [(i,u),(j,v)]:
        pp=tuple(sorted((out,k)));pf=F[pp]
        if out>k:pf=tuple((y,x) for x,y in pf)
        q0,b0=f[out]
        pay+=sum((phi(q0,s)-1)*phi(p,t) for s,t in pf if s<=cut)
    missing=missing_required(f,F)
    for out,cut in [(i,u),(j,v)]:
        q0,b0=f[out]
        pay+=sum(phi(q0,s)-1 for s in missing[out] if s<=cut)
    lower=weighted(P,X,Y,d,e,p)+pay
    if lower>=T:return lower
    G=groups(f,u,i,k,F);J=groups(f,v,j,k,F)
    exact=exact_shadow(p,a,G,J)
    if exact is None:return lower
    return max(lower,exact+pay)


def certify(f,limit=200000):
    f=tuple(sorted(f,key=lambda pe:pe[0]**pe[1]));A,B,C=[p**e for p,e in f];T=A*B+C-1
    sizes=[len(list(antichains(f[i][1],f[j][1]))) for i,j in PAIRS]
    n=1;m=1
    for s in sizes:n*=s;m*=s-1
    if n-m>limit:return None,{'cap':n-m}
    # Every full triple target requires at least one full pair.
    data=[]
    for pair in PAIRS:
        i,j=pair;b,c=f[i][1],f[j][1]
        data.append([(D,cost_pair(f,pair,D),D==((b,c),)) for D in antichains(b,c)])
    total=0; raw=0;checked=0;res=[]
    # Enumerate only cases with a full pair, not the much larger empty-full product.
    def cases():
        for mask in range(1,8):
            yield from product(*[[x for x in d if x[2]==bool(mask>>i&1)] for i,d in enumerate(data)])
    for tup in cases():
        total+=1
        F={pair:D for pair,(D,cost,full) in zip(PAIRS,tup)}
        missing=missing_required(f,F)
        if sum(x[1] for x in tup)+sum(phi(f[i][0],u) for i in range(3) for u in missing[i])>=T:raw+=1;continue
        checked+=1;best=0
        for pair,(_,_,full) in zip(PAIRS,tup):
            if full:continue
            i,j=pair;b,c=f[i][1],f[j][1]
            for u in range(b):
                for v in range(c):
                    if any(s>u and t>v for s,t in F[pair]):continue
                    best=max(best,bound_cut(f,F,pair,u,v,T))
                    if best>=T:break
                if best>=T:break
            if best>=T:break
        if best<T:res.append((F,T-best))
    return not res,{'total':total,'raw':raw,'checked':checked,'res':res}

def regressions():
    # Literal source-to-projection charge inequality.  Distinct odd primes
    # guarantee the sorted positive conductor weights are >=2,4,6.
    from itertools import permutations
    n=0
    for x,y,z in permutations((2,4,6)):
        for dx,dy,dz in product(range(4),repeat=3):
            X,Y,Z=x+dx,y+dy,z+dz
            assert X*Y*Z>=X*Y+X*Z+Y*Z
            for highx,highy in ((False,False),(True,False),(False,True)):
                image=(X if highx else Y if highy else 1)*Z
                # pair demands XY,XZ,YZ. A missing single conductor is
                # charged only if neither pair involving that axis is demanded.
                for a,b,c in product((0,1),repeat=3):
                    for d,e in product((0,1),repeat=2):
                        if d and (a or b) or e and (a or c):continue
                        pay=a*(X*Y-(X if highx else Y if highy else 1))
                        pay+=b*(X-1)*Z*(not highx)+c*(Y-1)*Z*(not highy)
                        pay+=d*(X-1)*(not highx)+e*(Y-1)*(not highy)
                        assert X*Y*Z-image>=pay
                        n+=1
    # Literal prime-power character sumsets validate the recursion.
    from math import gcd
    covers=0
    for p,a in [(3,3),(5,2),(7,2)]:
        P=p**a;sets=[]
        for m in range(1<<(a+1)):
            sets.append({x for x in range(P) if any(m>>i&1 and P//gcd(P,x)==p**i for i in range(a+1))})
        for i,S in enumerate(sets):
            for j,J in enumerate(sets):
                assert compatible(i,j,a)==(len({(x+y)%P for x in S for y in J})==P)
                covers+=1
    # Compare compressed and uncompressed grouped-shadow relaxations.
    # The distinct-base-prime weight condition must be enforced for grouping.
    checks=0
    for p,a,l,k in [(3,2,4,6),(5,2,2,6),(7,1,2,4)]:
        for m in range(a+1):
            for n0 in range(a+1):
                for r in (0,1<<m):
                    for s in (0,1<<n0):
                        g=((m,r,l),(m,r,2*l));j=((n0,s,k),(n0,s,2*k))
                        u=exact_shadow(p,a,g,j);v=exact_shadow(p,a,((m,r,3*l),),((n0,s,3*k),))
                        assert u==v,(p,a,g,j,u,v)
                        checks+=1
    profiles=[((3,5),(5,3),(13,2)),((3,5),(11,2),(13,2)),
        ((3,6),(7,3),(23,2)),((3,6),(17,2),(23,2)),((3,6),(19,2),(23,2)),
        ((5,4),(7,3),(23,2)),((5,4),(17,2),(23,2)),((5,4),(19,2),(23,2)),
        ((3,6),(5,4),(19,2)),((3,6),(5,4),(29,2)),((3,6),(5,4),(31,2)),
        ((5,5),(7,4),(13,3)),((7,3),(17,2),(19,2)),((7,4),(11,3),(13,3)),
        ((7,5),(11,4),(23,3)),((3,3),(11,2),(5,3))]
    total=0
    for f in profiles:
        ok,r=certify(f)
        assert ok is True,(f,r)
        sizes=sorted(p**a for p,a in f);A,B,C=sizes
        total+=r['total']
        print('exact',sizes,'rank',A*B+C-1,'frontier triples',r['total'])
    print('PASS simultaneous payments',n,'literal cover pairs',covers,'group compression',checks,'frontier triples',total)

if __name__=='__main__':regressions()
