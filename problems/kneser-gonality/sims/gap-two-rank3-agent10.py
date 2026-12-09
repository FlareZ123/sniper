"""Integer-exact component certificates for KG(8,3); see gap-two-finite-and-trace-agent10.md."""
from functools import lru_cache
from itertools import combinations

def bits(mask):
    while mask:
        bit=mask&-mask
        yield bit.bit_length()-1
        mask^=bit

def check(limit,goal,weak=False):
    n=8
    vertices=list(combinations(range(n),3));sets=list(map(set,vertices))
    adj=[sum(1<<j for j,t in enumerate(sets) if s.isdisjoint(t)) for s in sets]
    all_vertices=(1<<len(vertices))-1
    assert all(a.bit_count()==10 for a in adj)
    def valid(C):
        if not weak:return True
        for v in bits(C):
            for i,j in combinations(bits(adj[v]&C),2):
                if len(sets[i]&sets[j])>=2:return False
        return True
    def components(U,seed):
        seen={seed};stack=[seed]
        while stack:
            C=stack.pop()
            if not valid(C):continue
            b=0
            for v in bits(C):b|=adj[v]
            yield C,U&~(C|b)
            if C.bit_count()<limit:
                for w in bits(b&U&~C):
                    D=C|(1<<w)
                    if D not in seen:seen.add(D);stack.append(D)
    @lru_cache(None)
    def exists(U,target):
        if target<=0:return 0
        if U.bit_count()<target:return None
        v=max(bits(U),key=lambda i:(adj[i]&U).bit_count())
        if (adj[v]&U).bit_count()<=1:return U
        x=exists(U^(1<<v),target)
        if x is not None:return x
        for C,R in components(U,1<<v):
            x=exists(R,target-C.bit_count())
            if x is not None:return C|x
        return None
    a=vertices.index((0,1,2));b=vertices.index((3,4,5));cnt=0
    for C,R in components(all_vertices,(1<<a)|(1<<b)):
        cnt+=1;x=exists(R,goal-C.bit_count())
        if x is not None:
            print('FOUND',limit,goal,weak,[vertices[v] for v in bits(C|x)],'seed',cnt,'nodes',exists.cache_info().misses)
            return False
    print('PASS',limit,goal,weak,'seed',cnt,'nodes',exists.cache_info().misses)
    return True
if __name__=='__main__':
    assert check(3,22,True)
    assert check(3,22,False)
    assert check(4,23,False)
