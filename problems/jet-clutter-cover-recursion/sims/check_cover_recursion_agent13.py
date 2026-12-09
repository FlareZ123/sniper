"""Independent exact census of the residual-subclutter recursion."""
from itertools import product, combinations
from functools import lru_cache


def covers(edges,n):
    out=[]
    for mask in range(1<<n):
        if all(mask&e for e in edges) and all(not all((mask^(1<<v))&e for e in edges) for v in range(n) if mask>>v&1):out.append(mask)
    return out


def recursion(edges,n,demands):
    @lru_cache(None)
    def go(r):
        if not any(r):return frozenset({(0,)*n})
        active=tuple(e for e,d in zip(edges,r) if d)
        candidates=set()
        for U in covers(active,n):
            child=tuple(max(0,d-(e&U).bit_count()) for e,d in zip(edges,r))
            assert max(child,default=0)<max(r)
            for b in go(child):candidates.add(tuple(x+(U>>v&1) for v,x in enumerate(b)))
        minimal=[]
        for a in sorted(candidates,key=sum):
            if not any(all(x<=y for x,y in zip(b,a)) for b in minimal):minimal.append(a)
        return frozenset(minimal)
    return go(tuple(demands))


def brute(edges,n,demands):
    out=set()
    for a in product(range(max(demands,default=0)+1),repeat=n):
        sums=[sum(x for v,x in enumerate(a) if e>>v&1) for e in edges]
        if any(s<d for s,d in zip(sums,demands)):continue
        if all(not x or any(s==d and e>>v&1 for e,d,s in zip(edges,demands,sums)) for v,x in enumerate(a)):out.add(a)
    return out


def clutters(n):
    es=range(1,1<<n)
    def visit(i,chosen):
        if i==len(es):yield tuple(chosen);return
        yield from visit(i+1,chosen)
        e=es[i]
        if all(e&f not in (e,f) for f in chosen):yield from visit(i+1,chosen+[e])
    yield from visit(0,[])


if __name__=='__main__':
    count=0
    for n in range(1,5):
        for E in clutters(n):
            for k in range(1,5):
                d=(k,)*len(E)
                assert recursion(E,n,d)==brute(E,n,d),(n,E,d);count+=1
            for d in product(range(3),repeat=len(E)):
                assert recursion(E,n,d)==brute(E,n,d),(n,E,d);count+=1
        print(n,count,flush=True)
    print('PASS',count,'exact cases')
