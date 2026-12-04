from itertools import product
E=[tuple(map(int,e)) for e in '04 08 01 03 14 12 16 26 27 36 37 38 45 58 56 67'.split()]
def count(q,edges,twists={},same=None):
    n=9; adj=[[] for _ in range(n)]
    for i,j in edges:
        p=twists.get((i,j),tuple(range(q)))
        adj[max(i,j)].append((min(i,j),p if i<j else tuple(p.index(c) for c in range(q))))
    x=[0]*n
    def rec(v):
        if v==n:return int(same is None or x[same[0]]==x[same[1]])
        total=0
        for c in range(q):
            if all(c!=p[x[u]] for u,p in adj[v]):x[v]=c; total+=rec(v+1)
        return total
    return rec(0)
assert count(3,E)==0
print('edge deletion 3-coloring counts', [(e,count(3,[f for f in E if f!=e])) for e in E]); assert all(count(3,[f for f in E if f!=e])>0 for e in E)
assert count(4,E)==1512
assert count(4,[e for e in E if e!=(4,5)],same=(4,5))==456
assert count(4,E,{(4,5):(1,0,2,3)})==1488
assert count(4,E,{e:(1,0,3,2) for e in [(0,3),(3,8),(5,8),(5,6)]})==1384
print('PASS: ordinary 1512; contraction 456; original 1488; sharp witness 1384')
