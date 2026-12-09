"""Exact alternant-coefficient regression for slanted masks; not the proof."""
import itertools, collections, functools

def run(d,m,smax):
    inc=collections.defaultdict(list)
    for x in itertools.product(range(d),repeat=m):
        inc[sum(x)].append(x)
    @functools.lru_cache(None)
    def transitions(x,a):
        out=collections.Counter()
        for y in inc[a]:
            z=[u+v for u,v in zip(x,y)]
            if len(set(z))<m:
                continue
            parity=sum(z[i]>z[j] for i in range(m) for j in range(i+1,m))%2
            out[tuple(sorted(z))]+=(-1)**parity
        return {x:v for x,v in out.items() if v}
    start=tuple(range(0,m*d,d)); counts=0
    def dfs(poly,aa,s):
        nonlocal counts
        if len(aa)==smax:
            return
        for a in range(s,m*(d-1)):
            new=collections.Counter()
            for x,c in poly.items():
                for y,k in transitions(x,a).items():
                    new[y]+=c*k
            counts+=1
            assert all(c>=0 for c in new.values()), (d,m,aa+(a,),new)
            dfs({x:c for x,c in new.items() if c},aa+(a,),a)
    dfs({start:1},(),1)
    print("PASS",d,m,smax,counts,flush=True)

if __name__=="__main__":
    for d,m,s in [(3,3,7),(3,4,5),(3,5,4),(4,3,6),(4,4,4),(5,3,5)]:
        run(d,m,s)
