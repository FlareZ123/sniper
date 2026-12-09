"""Agent82: all-order six-mark scalar certificates. Python 3, stdlib only."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import permutations, product
from math import gcd

# shape, fixed prefix, length, free minimum, arc lists, row combinations, pivot
# An arc (i,c) denotes target part i plus c; an integer denotes a constant.
DATA=[
((5, 1), (1, 1, 1), 5, 2, [[1, 1, 1, 1, (3, -1), (4, 0)]], [[31, 1]], -1),
((5, 1), (1, 1), 5, 2, [[1, 1, 1, (2, -1), (3, 0), (4, 0)]], [[27, 1]], -1),
((5, 1), (1,), 5, 2, [[1, 1, (1, -1), (2, 0), (3, 0), (4, 0)]], [[300, 1]], 1),
((5, 1), (), 5, 2, [[1, (0, -1), (1, 0), (2, 0), (3, 0), (4, 0)]], [[27, 1]], -1),
((4, 2), (), 4, 2, [[1, 1, (0, -1), (1, -1), (2, 0), (3, 0)]], [[208, 1], [147, 1]], -1),
((4, 2), (1,), 4, 3, [[1, 1, 1, (1, -1), (2, -1), (3, 0)]], [[137, 1], [209, -1], [180, -4], [451, -1], [214, -3], [239, 3], [233, -5]], -4),
((4, 2), (1, 1, 1), 5, 2, [[1, 1, 1, 1, (3, -1), (4, 0)]], [[47, 1], [8, 1]], 2),
((4, 2), (1, 1), 5, 2, [[1, 1, 1, (2, -1), (3, 0), (4, 0)]], [[27, 1]], -1),
((4, 2), (1,), 5, 2, [[1, 1, (1, -1), (2, 0), (3, 0), (4, 0)]], [[65, 1], [30, 1]], 1),
((4, 2), (), 5, 2, [[1, (0, -1), (1, 0), (2, 0), (3, 0), (4, 0)]], [[30, 1]], -1),
((3, 3), (), 4, 3, [[1, 1, (0, -1), (1, -1), (2, 0), (3, 0)]], [[64, 1], [33, 1]], 1),
((3, 3), (1, 1), 5, 2, [[1, 1, 1, (2, -1), (3, 0), (4, 0)]], [[152, 1], [33, -1]], 1),
((3, 3), (1,), 5, 2, [[1, 1, (1, -1), (2, 0), (3, 0), (4, 0)]], [[33, 1]], -1),
((3, 3), (), 5, 2, [[1, (0, -1), (1, 0), (2, 0), (3, 0), (4, 0)]], [[152, 1]], -1),
((4, 1, 1), (), 4, 2, [[1, 1, (0, -1), (1, -1), (2, 0), (3, 0)]], [[307, 1], [33, 1], [158, 1], [455, -1]], -1),
((4, 1, 1), (1,), 4, 3, [[1, 1, 1, (1, -1), (3, -1), (2, 0)]], [[71, 1], [33, -1], [207, -1], [151, -1], [63, -2]], 6),
((4, 1, 1), (1, 1, 1), 5, 2, [[1, 1, 1, 1, (3, -1), (4, 0)]], [[33, 1], [9, -2]], 1),
((4, 1, 1), (1, 1), 5, 2, [[1, 1, 1, (2, -1), (3, 0), (4, 0)]], [[9, 1]], 1),
((4, 1, 1), (1,), 5, 2, [[1, 1, (1, -1), (2, 0), (3, 0), (4, 0)]], [[32, 1]], 1),
((4, 1, 1), (), 5, 2, [[1, (0, -1), (1, 0), (2, 0), (3, 0), (4, 0)]], [[33, 1]], 1),
((3, 2, 1), (), 3, 3, [[1, 1, 1, (0, -2), (1, -1), (2, 0)]], [[453, 1]], 1),
((3, 2, 1), (), 4, 2, [[1, 1, (0, -1), (1, -1), (2, 0), (3, 0)]], [[203, 1], [33, -1]], 1),
((3, 2, 1), (1,), 4, 2, [[1, 1, 1, (1, -1), (2, -1), (3, 0)]], [[30, 1], [33, -2], [41, 6], [34, -2]], -4),
((3, 2, 1), (1, 1, 1), 5, 2, [[1, 1, 1, 1, (3, -1), (4, 0)]], [[31, 1]], 1),
((3, 2, 1), (1, 1), 5, 2, [[1, 1, 1, (2, -1), (3, 0), (4, 0)]], [[32, 1]], -1),
((3, 2, 1), (1,), 5, 2, [[1, 1, (1, -1), (2, 0), (3, 0), (4, 0)]], [[65, 1]], -1),
((3, 2, 1), (), 5, 2, [[1, (0, -1), (1, 0), (2, 0), (3, 0), (4, 0)]], [[32, 1]], 1),
((4, 1, 1), (1, 2), 4, 4, [[1, 1, 1, 1, (2, -1), (3, 0)], [1, 1, 1, (2, -3), 3, (3, 0)], [1, 1, 1, 2, (2, -2), (3, 0)]], [[0, 272], [31, 1000], [2, 952], [1442, 744], [1443, -384], [1449, -576], [1446, -1344], [1448, -1008], [1445, -56], [1447, 1584], [1440, 720], [1441, -664], [6, 228], [741, 1305], [723, 2470], [730, 1890], [731, -108], [729, -2550], [728, 2958], [722, -855], [736, -2190], [727, -3090], [721, 1115], [725, -674], [720, -2224], [726, 2289], [29, 2040]], 1584),
((4, 1, 1), (1, 2), 4, 4, [[1, 1, 1, 1, (2, -1), (3, 0)], [1, 1, 1, (2, -3), 3, (3, 0)], [1, 1, 1, 2, (2, -2), (3, 0)]], [[736, 210], [723, -442], [730, -510], [731, -108], [1446, 480], [1443, 192], [1448, 432], [1445, -88], [1451, 288], [1447, -432], [0, -80], [31, -40], [2, -280], [29, -600], [725, 318], [729, 810], [728, -402], [726, -735], [722, 217], [741, -375], [1442, -312], [721, -277], [6, 60], [1440, -240], [1441, 232], [720, 400], [727, 462]], -720),
]

P=list(permutations(range(6)))
def cycles(p):
    todo=set(range(6));out=[]
    while todo:
        i=min(todo);c=[];j=i
        while j in todo:
            todo.remove(j);c.append(j);j=p[j]
        out.append(tuple(c))
    return out
CY=[cycles(p) for p in P]
def sgn(p):
    return (-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))
@lru_cache(None)
def char(shape,typ):
    l=len(shape);target=tuple(shape[i]+l-i-1 for i in range(l));out=0
    for a in product(range(l),repeat=len(typ)):
        sums=[0]*l
        for i,v in zip(a,typ):sums[i]+=v
        delta=tuple(t-s for t,s in zip(target,sums))
        if sorted(delta)==list(range(l)):
            out+=sgn(tuple(l-1-d for d in delta))
    return out
def add(*v):return tuple(map(sum,zip(*v)))
def const(v,d):return (v,)+(0,)*d
def le(a,b):return all(x<=y for x,y in zip(a,b))
def lt(a,b):return a[0]<b[0] and all(x<=y for x,y in zip(a[1:],b[1:]))
def earlier(w,t):
    if len(w)!=len(t):return len(w)<len(t)
    def go(i,rem):
        if i>=len(t):return False
        for j in rem:
            if lt(w[j],t[i]):return True
            if le(w[j],t[i]) and go(i+1,tuple(k for k in rem if k!=j)):return True
        return False
    return go(0,tuple(range(len(w))))
def shape_forms(prefix,l,minimum):
    d=l-len(prefix);rows=[const(x,d) for x in prefix];prev=const(minimum,d)
    for i in range(d):
        p=list(prev);p[1+i]=1;prev=tuple(p);rows.append(prev)
    return tuple(rows)
def smooth(n):
    n=abs(n)
    if n==0:return False
    for p in (2,3,5):
        while n%p==0:n//=p
    return n==1
def needed():
    five=[shape_forms((1,)*r,5,2) for r in range(4)]
    res={(5,1):five,(4,2):five+[shape_forms((),4,2),shape_forms((1,),4,3)],
         (3,3):five[:3]+[shape_forms((),4,3)],
         (4,1,1):five+[shape_forms((),4,2),shape_forms((1,),4,3),shape_forms((1,2),4,4)],
         (3,2,1):five+[shape_forms((),3,3),shape_forms((),4,2),shape_forms((1,),4,2)]}
    return {(s,t) for s,ts in res.items() for t in ts}
def verify():
    gcs=defaultdict(int);terms=0
    for shape,prefix,l,m,arcs,witness,value in DATA:
        t=shape_forms(prefix,l,m);t0=tuple(sorted(t));d=len(t[0])-1
        assert all(len(x)==d+1 and x[0]>0 and min(x[1:],default=0)>=0 for x in t)
        assert all(le(t[i],t[i+1]) for i in range(len(t)-1))
        arcsets=[tuple(const(x,d) if isinstance(x,int) else add(t[x[0]],const(x[1],d)) for x in a) for a in arcs]
        for a in arcsets:
            assert len(a)==6 and all(len(x)==d+1 and x[0]>0 and min(x[1:],default=0)>=0 for x in a)
            assert add(*a)==add(*t)
        v=Counter()
        for r,q in witness:
            ai,pi=divmod(r,720);assert 0<=ai<len(arcsets) and 0<=pi<720
            a=arcsets[ai];p=P[pi]
            for sig,cy in zip(P,CY):
                si=tuple(sig.index(i) for i in range(6));ps=tuple(p[i] for i in si)
                ty=tuple(sorted(map(len,cycles(ps))))
                w=tuple(sorted(add(*(a[j] for j in b)) for b in cy))
                v[w]+=q*char(shape,ty)
        assert v[t0]==value,(shape,t,v[t0],value)
        for w,c in v.items():
            if w!=t0 and c:assert earlier(w,t),(shape,t,w,c)
        gcs[shape,t]=gcd(gcs[shape,t],value);terms+=sum(c!=0 for c in v.values())
    assert set(gcs)==needed()
    assert all(map(smooth,gcs.values()))
    assert {s:char(s,(1,)*6) for s in [(6,),(5,1),(4,2),(3,3),(4,1,1),(3,2,1)]}=={(6,):1,(5,1):5,(4,2):9,(3,3):5,(4,1,1):10,(3,2,1):16}
    print('PASS',len(DATA),'integer identities;',len(gcs),'affine families;',terms,'nonzero grouped terms; all pivot gcds 2,3,5-smooth')
if __name__=='__main__':verify()
