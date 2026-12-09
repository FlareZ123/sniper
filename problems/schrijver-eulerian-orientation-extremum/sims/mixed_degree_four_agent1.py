from math import comb
from collections import Counter
from functools import lru_cache

# Enumerate labeled 4-regular pseudographs, loops stored separately.
def cores(n):
    def row(i, deg, edges, loops):
        if i == n:
            if not any(deg):
                yield edges, loops
            return
        def fill(j, need, left, added):
            if j == n:
                if need == 0:
                    yield left, added
                return
            for k in range(min(need, left[j]) + 1):
                new = left[:]
                new[j] -= k
                yield from fill(j + 1, need - k, new, added + ([(i,j,k)] if k else []))
        for l in range(deg[i] // 2 + 1):
            need = deg[i]-2*l
            d = deg[:]; d[i]=0
            for left, added in fill(i+1, need, d, []):
                yield from row(i+1,left,edges+added,loops+[l])
    yield from row(0,[4]*n,[],[])

def eo(n,edges,loops):
    @lru_cache(None)
    def count(k,net):
        if k == len(edges):
            return int(not any(net))
        i,j,m=edges[k]
        if any(net[:i]): return 0
        ans=0
        for x in range(m+1):
            z=list(net); z[i]+=2*x-m; z[j]-=2*x-m
            ans+=comb(m,x)*count(k+1,tuple(z))
        return ans
    return 2**sum(loops)*count(0,(0,)*n)

def le_product(x, factors):
    p=q=1
    for a,b in factors:
        if b>=0: p*=a**b
        else: q*=a**(-b)
    return x*q<=p, x*q==p

if __name__ == "__main__":
    assert 10**10 < 24**9
    assert 6**15 < 24**6 * 10**5
    assert 10**20 < 64**5 * 24**9
    assert 3**5 < 24**2
    assert 6**4 < 24*4**3
    assert 4**5 < 24**3
    for n in range(1,7):
        count=eq=eq_compressed=0
        for edges,loops in cores(n):
            E=eo(n,edges,loops)
            m=Counter(k for _,_,k in edges); L=sum(loops)
            D=m[2]+2*m[3]+3*m[4]+2*L
            ok,equal=le_product(E**30,[(24,6*n-6*m[2]-15*m[3]-12*m[4]-3*L),(10,10*m[2]),(6,30*(m[3]+m[4])),(2,30*L)])
            assert ok,(n,edges,loops,E)
            ok2,equal2=le_product(E**20,[(24,4*n-D),(4,5*D)])
            assert ok2,(n,edges,loops,E)
            count+=1; eq+=equal; eq_compressed+=equal2
        print(n,count,eq,eq_compressed,flush=True)
