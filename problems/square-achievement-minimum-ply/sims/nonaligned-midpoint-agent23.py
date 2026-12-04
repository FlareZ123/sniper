from itertools import combinations, product
from random import Random

def mid(a,b):
    p,q=b[0]-a[0],b[1]-a[1]
    if abs(p)==2*abs(q) and q and p%2==0:
        return {(a[0]+p//2,a[1]),(a[0]+p//2,b[1])}
    if abs(q)==2*abs(p) and p and q%2==0:
        return {(a[0],a[1]+q//2),(b[0],a[1]+q//2)}
    return set()

def exceptional(p,q):
    E=set()
    if (p+q)%2==0:
        E.add(((p+q)//2,(p+q)//2))
        E.add(((p-q)//2,(q-p)//2))
    if abs(p)==2*abs(q): E.update(((p//2,-q),(p//2,2*q)))
    if abs(q)==2*abs(p): E.update(((-p,q//2),(2*p,q//2)))
    return E

count=0
for p,q in product(range(-12,13),repeat=2):
    if not p or not q or abs(p)==abs(q):continue
    P,Q=(0,0),(p,q)
    E=exceptional(p,q)
    for x,y in product(range(-24,25),repeat=2):
        if x in (0,p) or y in (0,q) or (x,y) in E: continue
        Z=x,y
        assert sum([abs(x)==abs(y),abs(x-p)==abs(y-q)])<=1
        A,B,C=mid(P,Q),mid(P,Z),mid(Q,Z)
        assert not (A&B or A&C or B&C),(P,Q,Z,A,B,C)
        count+=1
print('relative midpoint configurations',count)

def raw(a,b):
    x,y=a;u,v=b;dx=u-x;dy=v-y
    if not dx and dy:return [((x+dy,y),(x+dy,v)),((x-dy,y),(x-dy,v))]
    if not dy and dx:return [((x,y+dx),(u,y+dx)),((x,y-dx),(u,y-dx))]
    if dx and abs(dx)==abs(dy):return [((x,v),(u,y))]
    return []

def tactics(X,O,n):
    edges=set(); completions=set()
    for a,b in combinations(X,2):
        for c,d in raw(a,b):
            if not all(0<=v<n for z in (c,d) for v in z) or c in O or d in O:continue
            if c in X and d not in X:completions.add(d)
            elif d in X and c not in X:completions.add(c)
            elif c not in X and d not in X:edges.add(tuple(sorted((c,d))))
    return completions,edges

def forks(E):
    deg={}
    for a,b in E:
        deg[a]=deg.get(a,0)+1;deg[b]=deg.get(b,0)+1
    return {a for a,d in deg.items() if d>=2}

r=Random(231204); trials=0; fourths=0
while trials<4000:
    n=r.randrange(3,18);B=list(product(range(n),repeat=2));P,Q,Z,O1,O2=r.sample(B,5)
    p,q=Q[0]-P[0],Q[1]-P[1];x,y=Z[0]-P[0],Z[1]-P[1]
    if not p or not q or abs(p)==abs(q) or x in (0,p) or y in (0,q) or (x,y) in exceptional(p,q):continue
    X={P,Q,Z};O={O1,O2};C,E=tactics(X,O,n)
    assert not C and len(E)<=1
    g=next(iter(E))[0] if E else next(a for a in B if a not in X|O)
    O.add(g)
    assert tactics(X,O,n)==(set(),set())
    for w in B:
        if w in X|O:continue
        XX=X|{w};C,E=tactics(XX,O,n);F=forks(E)
        assert not C and len(F)<=1,(n,X,O,w,E,F)
        if F:h=next(iter(F))
        else:h=next(a for a in B if a not in XX|O)
        C,E=tactics(XX,O|{h},n)
        assert not C and not forks(E)
        fourths+=1
    trials+=1
print('board states',trials,'fourth moves',fourths)
