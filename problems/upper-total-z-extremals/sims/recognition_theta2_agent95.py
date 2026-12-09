"""Independent exact sanity checks for the weighted-triangle/Grundy reduction.
Run: python3 recognition_theta2_agent95.py. No external dependencies.
The manuscript proves the general results; finite checks do not replace them.
"""
from functools import lru_cache
from itertools import combinations


def graph(n, edges):
    g = [0]*n
    for u,v in edges:
        assert 0 <= u < n and 0 <= v < n and u != v
        g[u] |= 1<<v
        g[v] |= 1<<u
    return tuple(g)


def edges(g):
    return [(u,v) for u in range(len(g)) for v in range(u+1,len(g)) if g[u]>>v&1]


def all_graphs(n):
    ee=list(combinations(range(n),2))
    for mask in range(1<<len(ee)):
        yield graph(n,(e for i,e in enumerate(ee) if mask>>i&1))


def bits(mask):
    while mask:
        b=mask&-mask
        yield b.bit_length()-1
        mask-=b


def alpha_and_good(g):
    # Returns alpha and whether EVERY maximum independent set meets the
    # common-neighbor condition on every outside edge. Enumerate via branching.
    ee=edges(g)
    @lru_cache(None)
    def alpha(mask):
        if not mask:return 0
        u=max(bits(mask),key=lambda v:(g[v]&mask).bit_count())
        return max(alpha(mask&~(1<<u)),1+alpha(mask&~((1<<u)|g[u])))
    full=(1<<len(g))-1
    a=alpha(full)
    def test(mask,chosen):
        if not mask:
            return all((chosen>>u&1) or (chosen>>v&1) or (chosen&g[u]&g[v]) for u,v in ee)
        u=max(bits(mask),key=lambda v:(g[v]&mask).bit_count())
        exc=mask&~(1<<u); inc=exc&~g[u]
        if alpha(exc)==alpha(mask) and not test(exc,chosen):return False
        if 1+alpha(inc)==alpha(mask) and not test(inc,chosen|1<<u):return False
        return True
    return a,test(full,0)


def weighted_triangle(g):
    n=len(g); ee=edges(g); clones=[]; p=0
    for v in range(n):
        r=g[v].bit_count()+1
        clones.append(list(range(p,p+r))); p+=r
    ans=[]
    for i,(u,v) in enumerate(ee):
        ans.extend((a,b) for a in clones[u] for b in clones[v])
        ans.extend((p+i,a) for a in clones[u]+clones[v])
    return graph(p+len(ee),ans)


def blow(g,t,clique=False):
    ee=[(t*u+i,t*v+j) for u,v in edges(g) for i in range(t) for j in range(t)]
    if clique:
        ee.extend((t*u+i,t*u+j) for u in range(len(g)) for i,j in combinations(range(t),2))
    return graph(len(g)*t,ee)


def grundy(g,z=False):
    # Exact DP on literal covered vertex masks; no blowup reduction assumed.
    cl=tuple(nb|(1<<u) for u,nb in enumerate(g))
    al=g if z else cl
    @lru_cache(None)
    def f(mask):
        return max((1+f(mask|c) for c,a in zip(cl,al) if a&~mask),default=0)
    return f(0)


def weighted_grundy(g,t):
    # DP for the weighted base formula. Saturation is justified in manuscript.
    cl=tuple(nb|(1<<u) for u,nb in enumerate(g))
    @lru_cache(None)
    def f(mask):
        return max(((1 if mask>>u&1 else t)+f(mask|c) for u,c in enumerate(cl) if c&~mask),default=0)
    return f(0)


def td(g):
    n=len(g);full=(1<<n)-1
    def cover(mask):
        ans=0
        for i in bits(mask):ans|=g[i]
        return ans
    return max((s.bit_count() for s in range(1<<n) if cover(s)==full and all(cover(s&~(1<<u))!=full for u in bits(s))),default=-1)


def main():
    stats={"criterion":0,"literal":0,"augmentation":0,"expansion":0,"bad":0,"good":0}
    for n in range(1,6):
        for g in all_graphs(n):
            a,good=alpha_and_good(g)
            # Independently compare every graph with large t and both directions.
            assert (weighted_grundy(g,n+1)==(n+1)*a)==good,(g,a,good)
            stats['criterion']+=1
            stats['good' if good else 'bad']+=1
            if n<=4:
                for t in (1,2,3):
                    h=blow(g,t)
                    assert grundy(h)==weighted_grundy(g,t),(g,t)
                    stats['literal']+=1
            if n<=3:
                for t in (1,2):
                    h=blow(blow(g,t),2,clique=True)
                    assert grundy(h,z=True)==grundy(blow(g,t))
                    assert td(h)==2*grundy(h,z=True) if weighted_grundy(g,t)==t*a else td(h)<2*grundy(h,z=True)
                    stats['expansion']+=1
            # Exact independence + every-max-set property on the actual augmented graph.
            h=weighted_triangle(g)
            aa,gg=alpha_and_good(h)
            assert aa==len(edges(g))+a and gg,(g,aa,gg)
            if n<=3:
                assert weighted_grundy(h,len(h)+1)==(len(h)+1)*aa
            stats['augmentation']+=1
    print('PASS',stats)

if __name__=='__main__':main()
