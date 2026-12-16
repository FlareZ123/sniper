"""Exact small-order Johnson-triple incidence verifier. No external dependencies."""
from itertools import combinations

# Supports of the ground elements on landmark vertices, numbered from zero.
WITNESSES={
6:(4,[(1,),(0,2,3),(2,),(0,3),(1,3),(0,1,2)]),
7:(5,[(1,2,3),(2,),(0,3,4),(1,3,4),(0,1),(0,2,4),()]),
8:(5,[(1,2),(0,1,2,4),(2,3),(0,),(0,3,4),(),(1,3),(4,)]),
9:(6,[(1,4),(0,3,4,5),(1,3),(3,),(1,2,5),(2,4),(0,2),(0,5),()]),
10:(7,[(6,),(0,1,5),(0,4),(4,6),(1,2,3),(),(1,3,5,6),(2,4),(0,2),(3,5)]),
11:(7,[(0,),(1,),(2,),(3,),(0,1),(2,4),(3,5),(4,5),(4,6),(0,5,6),(1,2,3,6)]),
12:(8,[(),(5,),(3,7),(0,1,2,3),(1,5),(4,5,7),(1,3,6),(2,4),(2,6,7),(4,),(0,),(0,6)]),
13:(8,[(0,1,4),(0,),(4,),(),(1,5,7),(4,6,7),(1,),(2,3,7),(3,6),(0,6),(5,),(2,3,5),(2,)]),
20:(12,[()]+[(i,) for i in range(12)]+[tuple(range(3*i,3*i+3)) for i in range(4)]+[tuple(range(i,12,3)) for i in range(3)]),
25:(15,[(),(0,),(1,),(2,), (0,3),(0,6),(3,6),(3,9),(6,12),(1,4),(1,7),(4,7),(4,10),(7,13),(2,5),(2,8),(5,8),(5,11),(8,14),(9,10),(10,11),(9,11),(12,13),(13,14),(12,14)])}

def code(E): return sum(4**v for v in E)

def valid(m,l,H):
    assert len(H)==m and all(tuple(sorted(set(E)))==E and all(0<=v<l for v in E) for E in H)
    assert all(sum(v in E for E in H)==3 for v in range(l))
    C=list(map(code,H))
    for k in (1,2,3):
        x=[sum(t) for t in combinations(C,k)]
        assert len(set(x))==len(x)

# Complete search of normalized incidence families. A valid family can have
# at most one empty support and one singleton per vertex. Relabel its vertices
# to make the singletons {0},...,{a-1}. Remaining supports are distinct and can
# be arranged in the fixed order (size, lexicographic support).
def exclude(m,l):
    options=[(E,code(E)) for k in range(2,l+1) for E in combinations(range(l),k)]
    nodes=0
    def dfs(pos,need,deg,C):
        nonlocal nodes
        nodes+=1
        inc=sum(deg)
        if need==0:return inc==0
        if max(deg)>need or len(options)-pos<need or inc>l*need:return False
        old2={x+y for x,y in combinations(C,2)}
        old3={x+y+z for x,y,z in combinations(C,3)}
        for k in range(pos,len(options)-need+1):
            E,z=options[k]
            if len(E)*need>inc:break # all subsequent supports have >= size
            if any(deg[v]==0 for v in E):continue
            if any(d==need and v not in E for v,d in enumerate(deg)):continue
            # New sums involving z are translates of old distinct sums.
            # They cannot collide among themselves; check versus old sums.
            if z in C or any(z+x in old2 for x in C) or any(z+x in old3 for x in old2):continue
            d=tuple(q-(v in E) for v,q in enumerate(deg))
            if dfs(k+1,need-1,d,C+(z,)):return True
        return False
    for z in (0,1):
        for a in range(l+1):
            need=m-z-a;deg=tuple(3-(v<a) for v in range(l));inc=sum(deg)
            if need<0 or 2*need>inc or inc>l*need:continue
            # Empty/nonempty charge theorems; no floating-point rounding.
            if z and 5*(m-1)>8*l:continue
            if not z and 24*m>39*l+10:continue
            C=(0,)*z+tuple(4**v for v in range(a))
            assert not dfs(0,need,deg,C),(m,l,z,a)
    return nodes

if __name__=='__main__':
    for m,(l,H) in WITNESSES.items():
        valid(m,l,H);print('WITNESS',m,l)
    for m,l in [(7,4),(10,6),(12,7)]:
        print('EXCLUDED',m,l,'nodes',exclude(m,l))
