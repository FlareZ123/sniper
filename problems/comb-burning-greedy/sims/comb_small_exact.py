from itertools import permutations
from functools import lru_cache

def comb_possible(n,m,T):
    V=[(i,d) for i in range(n) for d in range(m)]
    full=(1<<len(V))-1
    def dist(a,b):
        i,d=a;j,e=b
        return abs(d-e) if i==j else d+e+abs(i-j)
    balls=[[sum(1<<j for j,v in enumerate(V) if dist(v,c)<=r) for c in V] for r in range(T)]
    def bmask(r,i,d):return balls[r][i*m+d]
    assert m>T>=n
    # Distinct leaves require distinct radii; canonical shallowest leaf center.
    @lru_cache(None)
    def complete(missing,rs):
        if not missing:return True
        if not rs:return False
        rem=[r for r in range(T) if rs>>r&1]
        cap=sum(max((x&missing).bit_count() for x in balls[r]) for r in rem)
        if cap<missing.bit_count():return False
        choices=[]
        bits=missing
        while bits:
            bit=bits&-bits;bits-=bit
            a=[]
            for r in rem:
                a += [(r,b) for b in balls[r] if b&bit]
            if not choices or len(a)<len(choices):choices=a
            if not a:return False
        for r,b in choices:
            if complete(missing&~b,rs^(1<<r)):return True
        return False
    cnt=0
    for assigned in permutations(range(T),n):
        if assigned>assigned[::-1]:continue
        covered=0;rs=(1<<T)-1
        for i,r in enumerate(assigned):
            covered|=bmask(r,i,m-1-r);rs^=1<<r
        cnt+=1
        if complete(full&~covered,rs):return True,cnt,complete.cache_info()
    return False,cnt,complete.cache_info()

if __name__=='__main__':
    for n,T,m in [(3,3,4),(3,4,6),(4,4,5),(4,5,7),(4,6,11),(4,7,15)]:
        result=comb_possible(n,m,T)
        print(n,T,m,result,flush=True)
        assert not result[0]
