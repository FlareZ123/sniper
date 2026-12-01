"""Independent exact subset-partition check for small Hamming graphs, tori and cylinders.
No candidate construction is used: enumerate connected feasible subsets, then exact-cover DP.
"""
from itertools import product, combinations_with_replacement
from functools import lru_cache


def optimum(vertices, adjacent, threshold):
    n = len(vertices)
    adj = [sum(1 << j for j,w in enumerate(vertices) if adjacent(v,w)) for v in vertices]
    need = [threshold(v, adj[i].bit_count()) for i,v in enumerate(vertices)]
    full = (1 << n)-1
    by_vertex = [[] for _ in vertices]
    min_size = n
    for s in range(1,full+1):
        x = s
        while x:
            bit = x & -x
            i = bit.bit_length()-1
            if (adj[i]&s).bit_count() < need[i]: break
            x ^= bit
        if x: continue
        # Any disconnected feasible class can be split, so an optimum uses connected classes.
        todo = s & -s
        reached = 0
        while todo:
            bit = todo & -todo
            todo ^= bit
            reached |= bit
            todo |= adj[bit.bit_length()-1] & s & ~reached
        if reached != s: continue
        min_size = min(min_size,s.bit_count())
        x = s
        while x:
            bit = x & -x
            by_vertex[bit.bit_length()-1].append(s)
            x ^= bit
    for xs in by_vertex: xs.sort(key=int.bit_count)
    @lru_cache(None)
    def dp(s):
        if s == 0: return 0
        i = (s & -s).bit_length()-1
        cap = s.bit_count()//min_size
        best = -n
        for t in by_vertex[i]:
            if t & s != t: continue
            if 1+(s^t).bit_count()//min_size <= best: continue
            best=max(best,1+dp(s^t))
            if best == cap: break
        return best
    return dp(full)


def hamming(shape):
    V=list(product(*(range(n) for n in shape)))
    return optimum(V,lambda v,w:sum(a!=b for a,b in zip(v,w))==1,lambda v,d:(d+1)//2)


def ham_formula(shape):
    A,B,C,*tail=shape
    D=(sum(shape)-len(shape)+1)//2
    if D<=A-1: return B*C*(tail[0] if tail else 1)
    h=D-A+2
    if not tail: return B*C//h
    d=tail[0]
    if d>=h:return B*C*d//h
    p,r=divmod(B*C,h)
    return d*p+max(r//(h-d+1),d//(h-r+1))


def grid(m,n,torus,ordinary=False):
    V=list(product(range(m),range(n)))
    def edge(v,w):
        x,y=v;z,t=w
        return (y==t and (x-z)%m in (1,m-1)) or (x==z and (abs(y-t)==1 or (torus and abs(y-t)==n-1)))
    return optimum(V,edge,lambda v,d:d//2 if ordinary else (d+1)//2)


def grid_formula(m,n,torus,ordinary=False):
    a,b=m//2,n//2
    if torus:
        if min(m,n)==3:return max(m,n)
        if not (m%2 or n%2):return a*b
        if not (m%2 and n%2):return a*b+1
        return a*b+max(1,(min(m,n)-3)//12)
    if n==1:return a
    if m==3:return 3 if n==2 and ordinary else n
    if not ordinary:return a*b+n%2
    return a*(b+1)+(m%2 if n%2==0 else 1)


if __name__=='__main__':
    from math import prod
    nh=ng=0
    for dim in (3,4):
        for sh in combinations_with_replacement(range(1,9),dim):
            sh=sh[::-1]
            if prod(sh)>16:continue
            actual=hamming(sh); predicted=ham_formula(sh)
            assert actual==predicted,(sh,actual,predicted)
            nh+=1
    for m in range(3,10):
        for n in range(1,10):
            if m*n>18:continue
            for torus,ordinary in ((False,False),(False,True),(True,False)):
                if torus and (n<3 or m>n):continue
                actual=grid(m,n,torus,ordinary); predicted=grid_formula(m,n,torus,ordinary)
                assert actual==predicted,(m,n,torus,ordinary,actual,predicted)
                ng+=1
    print(f'{nh} exact Hamming instances; {ng} exact cylinder/torus instances; all matched')
