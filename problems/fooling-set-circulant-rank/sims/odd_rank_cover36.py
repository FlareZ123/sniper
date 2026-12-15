from itertools import product,combinations_with_replacement
from functools import lru_cache
from time import perf_counter
def phi(p,a):return (p-1)*p**(a-1) if a else 1


def search(primes,exps,T,maxnodes=3000000,projection=True):
    n=len(primes)
    allbl=list(product(*(range(a+1) for a in exps)))
    weights=[1]*len(allbl)
    for i,x in enumerate(allbl):
        for p,a in zip(primes,x):weights[i]*=phi(p,a)
    keep=[i for i,w in enumerate(weights) if w<T]
    bl=[allbl[i] for i in keep];w=[weights[i] for i in keep];N=len(bl);M=len(allbl)
    index={x:i for i,x in enumerate(allbl)}
    pairs=[];cov=[[0]*N for _ in range(N)];opts=[[] for _ in range(M+n)]
    for i,j in combinations_with_replacement(range(N),2):
        if w[i]+(w[j] if j!=i else 0)>=T:continue
        x,y=bl[i],bl[j];m=0
        for z in product(*(range(a+1) if a==b else [max(a,b)] for a,b in zip(x,y))):m|=1<<index[z]
        cov[i][j]=cov[j][i]=m
        mask=(1<<i)|(1<<j)
        for k in range(M):
            if m>>k&1:opts[k].append(mask)
    for i,x in enumerate(bl):
        for k in range(n):
            if x[k]==exps[k] and sum(a>0 for a in x)>=2:opts[M+k].append(1<<i)
    for l in opts:
        l.sort(key=lambda s:sum(w[i] for i in range(N) if s>>i&1))
    # projected rank lower bound from known results. Any projected support below its
    # lower bound needs at least one as-yet-unselected block with new image.
    # Forbidden opposite-coset architectures: nontrivial quotient levels
    # j<=J, k<=K. Pure-Y-constant component has no low-high cross
    # interaction; nontrivial Y modes have just one low axis.
    forbidden=[]
    if n==3 and exps[0]==1 and all(p%2 for p in primes):
        for J,K in product(range(1,exps[1]),range(1,exps[2])):
            allowed=0
            for i,(y,j,k) in enumerate(bl):
                if (y==0 and not ((j>J and 0<k<=K) or (k>K and 0<j<=J))) or (y>0 and ((0<j<=J and k==0) or (j==0 and 0<k<=K))):
                    allowed|=1<<i
            forbidden.append(allowed)
    projs=[]
    if projection:
        for shift in product(*(range(a+1) for a in exps)):
            if not any(shift):continue
            ex=tuple(a-b for a,b in zip(exps,shift));sz=[p**a for p,a in zip(primes,ex) if a]
            if len(sz)==1:target=phi(next(p for p,a in zip(primes,ex) if a),next(a for a in ex if a))
            elif len(sz)==2:target=sum(sz)-1
            elif len(sz)==3 and (sum(a>1 for a in ex)<=1 or min(primes)==primes[0] and ex[0]==1):target=min(sz[0]*sz[1]+sz[2]-1,sz[0]*sz[2]+sz[1]-1,sz[1]*sz[2]+sz[0]-1)
            else:continue
            pbl=list(dict.fromkeys(tuple(max(a-b,0) for a,b in zip(x,shift)) for x in bl));pi={x:i for i,x in enumerate(pbl)}
            pw=[]
            for x in pbl:
                c=1
                for p,a in zip(primes,x):c*=phi(p,a)
                pw.append(c)
            pb=[1<<pi[tuple(max(a-b,0) for a,b in zip(x,shift))] for x in bl]
            projs.append((target,pw,pb))
    @lru_cache(None)
    def cost(s):
        c=0
        while s:
            i=(s&-s).bit_length()-1;c+=w[i];s^=1<<i
        return c
    full=(1<<(M+n))-1
    seen=set();nodes=0;limit=False
    def dfs(s,c,covered):
        nonlocal nodes,limit
        if s in seen:return None
        seen.add(s);nodes+=1
        if nodes>maxnodes:limit=True;return None
        need=full^covered
        best=None
        # All currently available ways to cover a requirement, after deduplicating new additions.
        while need:
            k=(need&-need).bit_length()-1;need^=1<<k
            choices=set()
            for pair in opts[k]:
                add=pair&~s
                if c+cost(add)<T:choices.add(add)
            if not choices:return None
            if best is None or len(choices)<len(best):best=choices
            if len(best)==1:break
        if best is None:
            if projection:
                for target,pw,pb in projs:
                    pp=0
                    for i in range(N):
                        if s>>i&1:pp|=pb[i]
                    cc=sum(v for i,v in enumerate(pw) if pp>>i&1)
                    if cc<target:
                        choices={1<<i for i in range(N) if not(s>>i&1) and not(pb[i]&pp) and c+w[i]<T}
                        if not choices:return None
                        if best is None or len(choices)<len(best):best=choices
            for allowed in forbidden:
                if s&~allowed==0:
                    choices={1<<i for i in range(N) if not(allowed>>i&1) and c+w[i]<T}
                    if not choices:return None
                    if best is None or len(choices)<len(best):best=choices
            if best is None:return s
        for add in sorted(best,key=cost):
            if limit:return None
            t=s|add;newcov=covered
            for i in range(N):
                if add>>i&1:
                    x=bl[i]
                    for k in range(n):
                        if x[k]==exps[k] and sum(a>0 for a in x)>=2:newcov|=1<<(M+k)
                    v=t
                    while v:
                        j=(v&-v).bit_length()-1;v^=1<<j;newcov|=cov[i][j]
            ans=dfs(t,c+cost(add),newcov)
            if ans is not None:return ans
        return None
    t0=perf_counter();ans=dfs(0,0,0);elapsed=perf_counter()-t0
    return {'status':'limit' if limit else 'excluded' if ans is None else 'survivor','nodes':nodes,'seconds':round(elapsed,3),'N':N,'support':None if ans is None else [x for i,x in enumerate(bl) if ans>>i&1],'cost':None if ans is None else cost(ans)}

if __name__=='__main__':
    from itertools import permutations
    import sys
    ps=[3,5,7,11,13,17,19,23,29,31]
    rs=set(map(int,sys.argv[1:])) if len(sys.argv)>1 else set(ps)
    count=nodes=0;worst=(0,None);start=perf_counter()
    for r,p,q in permutations(ps,3):
        if r not in rs or p>q:continue
        for a,b in product(range(2,7),repeat=2):
            E=p**a;F=q**b;T=min(E*F+r-1,E*r+F-1,F*r+E-1)
            ans=search((r,p,q),(1,a,b),T,maxnodes=100000)
            assert ans['status']=='excluded',(r,p,q,a,b,T,ans)
            count+=1;nodes+=ans['nodes'];worst=max(worst,(ans['nodes'],(r,p,q,a,b)))
    if rs==set(ps):assert count==9000 and nodes==66912
    print(sorted(rs),count,nodes,worst,round(perf_counter()-start,1))
