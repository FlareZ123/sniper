"""Order-18 witness: exact graph invariants and restricted lower bound sanity."""
from itertools import combinations
from functools import lru_cache

ROWS = [((0,), (0,1,2)), ((0,1),(3,4)), ((1,2),(0,1)),
        ((1,3,4),(2,)), ((2,),(2,3,4)), ((3,4),(0,3)), ((3,4),(1,4))]


def complement(universal=False):
    n=17+universal
    F=[0]*n
    def edge(u,v):
        F[u]|=1<<v; F[v]|=1<<u
    for u in range(5):
        for v in range(5,10): edge(u,v)
    for i,(U,V) in enumerate(ROWS):
        for u in U: edge(10+i,u)
        for v in V: edge(10+i,5+v)
    return F


def invariants(F):
    n=len(F); full=(1<<n)-1
    H=[full ^ (1<<v) ^ F[v] for v in range(n)]
    def opt(kreq):
        for k in range(1,n+1):
            for D in combinations(range(n),k):
                mask=sum(1<<v for v in D)
                if all(mask>>v&1 or (H[v]&mask).bit_count()>=kreq for v in range(n)):
                    return k,D
    @lru_cache(None)
    def m(S):
        vertices=[v for v in range(n) if S>>v&1]
        deg=[(H[v]&S).bit_count() for v in vertices]
        mx=max(deg,default=0)
        if mx==0:return len(vertices),len(vertices)
        children=[m(S^(1<<v)) for v,d in zip(vertices,deg) if d==mx]
        return min(x[0] for x in children),max(x[1] for x in children)
    return opt(1),opt(2),m(full),m.cache_info().currsize


def main():
    F=complement()
    assert all(F[u]&F[v] for u,v in combinations(range(17),2))
    assert all(any((F[u]&F[v]).bit_count()>1 for u,v in combinations(T,2))
               for T in combinations(range(17),3)
               if all(F[u]>>v&1 for u,v in combinations(T,2)))
    print('H:',invariants(F))
    print('G:',invariants(complement(True)))
    assert invariants(F)[:3][0][0]==3
    assert invariants(complement(True))[0][0]==1
    assert invariants(complement(True))[1][0]==4
    assert invariants(complement(True))[2]==(2,2)
    # Arithmetic lower-order candidates after excluding x<=3 analytically.
    candidates=[]
    for x in range(4,17):
        for y in range(x,17):
            for a in range(1,18-x-y-1):
                if a*((x-1)**2//4)>=x*y:
                    candidates.append((a+x+y+1,a,x,y))
    assert candidates==[(17,8,4,4)],candidates
    print('sub-18 area candidates:',candidates,'PASS')

if __name__=='__main__':main()
