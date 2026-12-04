"""Exact replay of a counterexample to Jaeger Q8.12. Python 3, stdlib only."""
from itertools import combinations, permutations
from fractions import Fraction

E = ((0,3),(0,4),(0,5),(1,3),(1,4),(1,5),(2,3),(2,4))
R = ((0,1,2),(3,4,5),(6,7),(6,3,0),(4,7,1),(2,5))
START = (4,1)
ALL = frozenset(range(8))
B = tuple(frozenset(map(int,s)) for s in ('347','247','034','027','023'))
T = tuple(ALL-b for b in B)
EXPECTED_TIMES = (((3,11),(4,14),(9,15)), ((1,9),(7,14),(4,15)),
                  ((7,13),(3,12),(4,9)), ((2,9),(1,6),(11,15)),
                  ((2,13),(1,6),(8,12)))
ORDERS = ('0234 15','0145 23','04 23 15','04 23 15','15 04 23',
          '04 1235','04 15 23','23 04 15','0234 15','0145 23')

def connected(S):
    seen={0}
    for _ in range(5):
        for i in S:
            u,v=E[i]
            if u in seen or v in seen:seen.update((u,v))
    return len(seen)==6

def times(S):
    v,i=START;vis={}
    for k in range(16):
        assert (v,i) not in vis
        vis[v,i]=k
        if i in S:v=sum(E[i])-v
        i=R[v][(R[v].index(i)+1)%len(R[v])]
    assert (v,i)==START
    return tuple((vis[E[j][0],j],vis[E[j][1],j]) for j in sorted(ALL-S))

def det(M):
    # Tiny exact Leibniz determinant, independent of numerical linear algebra.
    return sum((-1)**sum(p[i]>p[j] for i,j in combinations(range(len(M)),2))
               *prod(M[i][p[i]] for i in range(len(M)))
               for p in permutations(range(len(M))))

def prod(xs):
    a=1
    for x in xs:a*=x
    return a

def coord(j):
    u,v=E[j]
    return (int(u==0),int(u==1),int(v==3),int(v==4))

def tree_and_geometry():
    trees=[frozenset(s) for s in combinations(ALL,5) if connected(s)]
    J={s for s in trees if all(a<b for a,b in times(s))}
    assert len(trees)==36 and J==set(T)
    assert tuple(times(s) for s in T)==EXPECTED_TIMES
    for s in T:
        v,*rest=map(coord,sorted(s))
        assert abs(det([[x-y for x,y in zip(w,v)] for w in rest]))==1
    for (s,t),order in zip(combinations(T,2),ORDERS):
        level={int(v):j for j,C in enumerate(order.split()) for v in C}
        assert len(level)==6
        for i in s&t:
            u,v=E[i];assert level[u]==level[v]
        for i in s-t:
            u,v=E[i];assert level[u]<level[v]
        for i in t-s:
            u,v=E[i];assert level[u]>level[v]
    print('PASS: 36 spanning trees, exactly five Jaeger trees, five unit determinants, ten DAG certificates.')

def no_greedoid():
    elems=set().union(*B)
    low=[frozenset(s) for k in (1,2) for s in combinations(sorted(elems),k)]
    assert len(low)==15 and all(any(s<=b for b in B) for s in low)
    cycle=[0,2,7,4,3]
    assert set(B)=={frozenset(cycle[(i+j)%5] for j in (0,1,2)) for i in range(5)}
    allowed={frozenset((cycle[i],cycle[(i+1)%5])) for i in range(5)}
    for s in low:
        if len(s)==2 and s not in allowed:
            assert any(all((s|{e}) not in B for e in b-s) for b in B)
    # Every feasible set is a subset of a base, and the five triples and
    # empty set are fixed. The remaining 15 binary choices cover all greedoids.
    acc=0
    for mask in range(1<<15):
        F={frozenset(),*B,*(s for i,s in enumerate(low) if mask>>i&1)}
        if any(s and not any(s-{e} in F for e in s) for s in F):continue
        acc+=1
        assert any(len(x)>len(y) and not any(y|{e} in F for e in x-y)
                   for x in F for y in F)
    print('PASS: all 32768 candidate feasible families rejected; accessibility alone leaves',acc)

if __name__=='__main__':
    tree_and_geometry()
    no_greedoid()
