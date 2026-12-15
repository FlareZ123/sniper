"""Exact independent review and vertex-minimality census for PL 3-balls.
Python standard library; all determinants and interpolation are exact.
"""
from collections import Counter, defaultdict
from itertools import combinations, permutations
from fractions import Fraction
from math import factorial

def faces(ts,k):
    return sorted({f for t in ts for f in combinations(t,k)})

def det(a):
    a=[list(r) for r in a]; n=len(a)
    if not n:return 1
    sign,prev=1,1
    for k in range(n-1):
        pivot=next((i for i in range(k,n) if a[i][k]),None)
        if pivot is None:return 0
        if pivot!=k:
            a[k],a[pivot]=a[pivot],a[k]; sign=-sign
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                a[i][j],r=divmod(p*a[i][j]-a[i][k]*a[k][j],prev)
                assert r==0
            a[i][k]=0
        prev=p
    return sign*a[-1][-1]

def char_values(a):
    n=len(a)
    return tuple(det([[x*(i==j)-a[i][j] for j in range(n)] for i in range(n)]) for x in range(n+1))

def mulpoly(a,b):
    p=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):p[i+j]+=x*y
    return p

def from_values(values):
    # Newton forward interpolation, coefficients in ascending order.
    cur=list(values); falling=[1]; result=[Fraction(0)]*len(values)
    for k in range(len(values)):
        scale=Fraction(cur[0],factorial(k))
        for i,x in enumerate(falling):result[i]+=scale*x
        cur=[b-a for a,b in zip(cur,cur[1:])]
        falling=mulpoly(falling,[-k,1])
    assert all(x.denominator==1 for x in result)
    assert result[-1]==1
    return tuple(int(x) for x in result)

def dual(ts):
    return [[int(i!=j and len(set(t)&set(u))==len(t)-1) for j,u in enumerate(ts)] for i,t in enumerate(ts)]

def graphlap(n,es):
    a=[[0]*n for _ in range(n)]
    for u,v in es:
        a[u][u]+=1; a[v][v]+=1; a[u][v]-=1; a[v][u]-=1
    return a

def boundary(cols,rows):
    idx={t:i for i,t in enumerate(rows)}
    a=[[0]*len(cols) for _ in rows]
    for j,t in enumerate(cols):
        for i in range(len(t)):a[idx[t[:i]+t[i+1:]]][j]=(-1)**i
    return a

def hodge(ts):
    fs=[faces(ts,k) for k in range(1,5)]
    d=[None]+[boundary(fs[k],fs[k-1]) for k in range(1,4)]
    for k in (1,2):
        assert all(sum(x*y for x,y in zip(row,col))==0 for row in d[k] for col in zip(*d[k+1]))
    values=[]
    for k,basis in enumerate(fs):
        n=len(basis)
        down=list(zip(*d[k])) if k else [()]*n
        up=d[k+1] if k<3 else [()]*n
        lap=[[sum(x*y for x,y in zip(down[i],down[j]))+
              sum(x*y for x,y in zip(up[i],up[j])) for j in range(n)] for i in range(n)]
        values.append(from_values(char_values(lap)))
    return tuple(values)

def total(cp):
    p=[1]
    for c in cp:p=mulpoly(p,c)
    return tuple(p)

def connected(vs,es):
    if not vs:return False
    st={next(iter(vs))}
    while True:
        nxt=st|{v for u,v in es if u in st}|{u for u,v in es if v in st}
        if nxt==st:return st==set(vs)
        st=nxt

def disk_candidate(n,ts):
    # Necessary conditions only: over-inclusion cannot invalidate a no-collision result.
    ec=Counter(e for t in ts for e in combinations(t,2))
    if len({v for t in ts for v in t})!=n or max(ec.values())>2:return None
    if n-len(ec)+len(ts)!=1:return None
    bd=[e for e,c in ec.items() if c==1]; bc=Counter(v for e in bd for v in e)
    if len(bc)<3 or set(bc.values())!={2} or not connected(set(bc),bd):return None
    for v in range(n):
        lk=[tuple(x for x in t if x!=v) for t in ts if v in t]
        lc=Counter(x for e in lk for x in e)
        if not connected(set(lc),lk):return None
        if v in bc:
            if sorted(lc.values()).count(1)!=2 or max(lc.values())>2:return None
        elif set(lc.values())!={2}:return None
    return sorted(ec)

def isomorphic(ts,old,ps):
    target=set(ts)
    return any(target=={tuple(sorted(p[v] for v in t)) for t in old} for p in ps)

def disks(n):
    # F=2n-b-2 for boundary length 3<=b<=n; relabel one face 012.
    triples=list(combinations(range(n),3)); ps=list(permutations(range(n)))
    groups=defaultdict(list); seen=0
    for f in range(n-2,2*n-4):
        for rest in combinations(triples[1:],f-1):
            ts=(triples[0],)+rest; es=disk_candidate(n,ts)
            if es is None:continue
            seen+=1
            key=(tuple(sorted(Counter(v for e in es for v in e).values())),tuple(sorted(sum(r) for r in dual(ts))))
            if not any(isomorphic(ts,old,ps) for old in groups[key]):groups[key].append(ts)
    reps=[t for g in groups.values() for t in g]; sig=set()
    for ts in reps:
        s=(char_values(graphlap(n,faces(ts,2))),char_values(dual(ts)))
        assert s not in sig; sig.add(s)
    print("disks",n,"fixed-face candidates",seen,"classes",len(reps),"spectra",len(sig),flush=True)
    return reps,seen

def boundary_spheres():
    out={}
    for b in range(4,8):
        reps,seen=disks(b-1)
        assert (seen,len(reps))==[(1,1),(6,2),(78,4),(1632,16)][b-4]
        spheres=[]; ps=list(permutations(range(b)))
        for ts in reps:
            ec=Counter(e for t in ts for e in combinations(t,2))
            sph=tuple(sorted(ts+tuple(e+(b-1,) for e,c in ec.items() if c==1)))
            if not any(isomorphic(sph,old,ps) for old in spheres):spheres.append(sph)
        out[b]=spheres
        assert len(spheres)==[1,1,2,5][b-4]
        print("boundary spheres",b,len(spheres),flush=True)
    return out

def fill(n,bd):
    # Required triangle incidences: boundary exactly 1; others 0 or 2.
    ts=list(combinations(range(n),4)); fs=list(combinations(range(n),3)); idx={f:i for i,f in enumerate(fs)}
    masks=[sum(1<<idx[f] for f in combinations(t,3)) for t in ts]
    bm=sum(1<<idx[f] for f in bd)
    support=[sum(1<<i for i,m in enumerate(masks) if m&(1<<f)) for f in range(len(fs))]
    nodes=0; leaves=[]
    def dfs(chosen,once,closed,need):
        nonlocal nodes
        nodes+=1
        if not need:leaves.append(chosen);return
        best=None; r=need; forbidden=closed|(once&bm)
        while r:
            bit=r&-r; r-=bit; f=bit.bit_length()-1
            opts=support[f]&~chosen; good=[]
            while opts:
                x=opts&-opts; opts-=x; i=x.bit_length()-1
                if not(masks[i]&forbidden):good.append(i)
            if not good:return
            if best is None or len(good)<len(best):best=good
            if len(best)==1:break
        for i in best:
            m=masks[i]; dfs(chosen|(1<<i),once^m,closed|(once&m),need^m)
    dfs(0,0,0,bm)
    return [[t for i,t in enumerate(ts) if c&(1<<i)] for c in leaves],nodes

def necessary_ball(n,ts,bd):
    if len({v for t in ts for v in t})!=n:return False
    es=faces(ts,2); fs=faces(ts,3)
    if n-len(es)+len(fs)-len(ts)!=1:return False
    de=[(i,j) for i,j in combinations(range(len(ts)),2) if len(set(ts[i])&set(ts[j]))==3]
    if not connected(set(range(len(ts))),de):return False
    bverts={v for t in bd for v in t}
    for v in range(n):
        lk=[tuple(u for u in t if u!=v) for t in ts if v in t]
        verts=sorted({u for t in lk for u in t}); ren={u:i for i,u in enumerate(verts)}
        lk=[tuple(ren[u] for u in t) for t in lk]
        if v in bverts:
            if disk_candidate(len(verts),lk) is None:return False
        else:
            ec=Counter(e for t in lk for e in combinations(t,2))
            if set(ec.values())!={2} or len(verts)-len(ec)+len(lk)!=2:return False
            for u in range(len(verts)):
                el=[tuple(x for x in t if x!=u) for t in lk if u in t]; count=Counter(x for e in el for x in e)
                if set(count.values())!={2} or not connected(set(count),el):return False
    return True

A7=[(0,1,2,3),(0,2,3,5),(0,2,4,5),(0,3,5,6),(0,4,5,6),(1,2,3,4),(1,2,4,6),(1,3,4,5),(1,4,5,6),(2,3,4,5)]
B7=[(0,1,2,5),(0,1,3,4),(0,1,4,5),(0,2,4,5),(0,3,4,6),(1,2,5,6),(1,3,4,5),(2,3,4,5),(2,3,4,6),(2,3,5,6)]

def allfaces(ts):
    return {f for t in ts for k in range(1,len(t)+1) for f in combinations(t,k)}

def shell(ts,order):
    assert sorted(order)==list(range(len(ts)))
    cur=[]
    for i in order:
        t=ts[i]
        if cur:
            shared=allfaces([t])&allfaces(cur)
            tri=[f for f in shared if len(f)==3]
            bc=Counter(f for u in cur for f in combinations(u,3))
            assert 1<=len(tri)<=3 and all(bc[f]==1 for f in tri) and allfaces(tri)==shared
        cur.append(t)

def subdivide(ts,t,v):
    assert t in ts and all(v not in u for u in ts)
    return (ts-{t})|{tuple(sorted(e+(v,))) for e in combinations(t,2)}

def witness8():
    sphere=set(combinations((1,2,3,5),3))
    for t,v in [((1,2,3),0),((1,3,5),4),((1,2,5),6)]:sphere=subdivide(sphere,t,v)
    ds=[sorted(sphere-{t}) for t in ((0,1,2),(0,2,3))]
    for ts,outer,inner in zip(ds,((0,1,2),(0,2,3)),(3,1)):
        rebuilt={outer}
        for t,v in [(outer,inner),((1,2,3),5),((1,3,5),4),((1,2,5),6)]:rebuilt=subdivide(rebuilt,t,v)
        assert rebuilt==set(ts)
        assert disk_candidate(7,ts) is not None
    assert faces(ds[0],2)==faces(ds[1],2)
    assert [v for v,d in Counter(v for e in faces(ds[0],2) for v in e).items() if d==6]==[1]
    for ts,has in zip(ds,(True,False)):
        ec=Counter(e for t in ts for e in combinations(t,2))
        assert any(1 in e and c==1 for e,c in ec.items())==has
    assert all(from_values(char_values(dual(ts)))==(8,20,-30,-59,22,45,-4,-12,0,1) for ts in ds)
    cones=[[t+(7,) for t in ts] for ts in ds]
    for ts in cones:
        assert set.intersection(*(set(t) for t in ts))=={7}
        es=[(i,j) for i,j in combinations(range(len(ts)),2) if len(set(ts[i])&set(ts[j]))==3]
        assert connected(set(range(len(ts))),es)
        for v in range(8):
            vs={i for i,t in enumerate(ts) if v in t}
            assert connected(vs,[(i,j) for i,j in es if i in vs and j in vs])
    assert hodge(cones[0])==hodge(cones[1])
    print("PASS eight-vertex degreewise witness",flush=True)

def witness7():
    shell(A7,(0,1,2,3,4,9,5,7,8,6)); shell(B7,(0,2,1,3,4,6,7,8,9,5))
    a,b=hodge(A7),hodge(B7)
    assert tuple(len(c)-1 for c in a)==(7,21,25,10)
    assert a[0]==b[0] and a[2]==b[2] and a[3]!=b[3] and total(a)==total(b)
    P=(1,)
    for q in [(-5,1),(-53,45,-12,1),(992,-2488,2223,-948,209,-23,1)]:P=mulpoly(P,q)
    Q=(1,)
    for q in [(-4,1),(-62,52,-13,1),(1060,-2650,2308,-964,210,-23,1)]:Q=mulpoly(Q,q)
    R=[1]
    for _ in range(5):R=mulpoly(R,[-7,1])
    assert a[3]==tuple(Q) and b[3]==tuple(P)
    assert a[2]==tuple(mulpoly(mulpoly(R,P),Q))
    assert a[1]!=b[1]
    print("PASS seven-vertex direct-sum witness: shellings, exact characteristic polynomials, distinct top spectrum",flush=True)

def census3():
    sp=boundary_spheres(); union={}; collisions=[]
    for n in range(4,8):
        allc=[]
        for b in range(4,n+1):
            for i,bd in enumerate(sp[b]):
                cs,nodes=fill(n,bd); keep=[t for t in cs if necessary_ball(n,t,bd)]
                allc+=keep
                print("fill",n,b,i,"nodes",nodes,"leaves",len(cs),"necessary",len(keep),flush=True)
        groups=defaultdict(list); ps=list(permutations(range(n)))
        for ts in allc:
            es=faces(ts,2); fs=faces(ts,3)
            key=(len(ts),len(es),len(fs),tuple(sorted(Counter(v for t in ts for v in t).values())),
                 tuple(sorted(Counter(e for t in ts for e in combinations(t,2)).values())))
            if not any(isomorphic(ts,old,ps) for old in groups[key]):groups[key].append(ts)
        reps=[t for g in groups.values() for t in g]; graded=set(); ungraded=set()
        for ts in reps:
            cp=hodge(ts)
            assert cp not in graded,("graded collision",n,ts); graded.add(cp)
            full=total(cp)
            if full in union:collisions.append(((n,ts),union[full]))
            else:union[full]=(n,ts)
            ungraded.add(full)
        assert (len(reps),len(graded),len(ungraded))==[(1,1,1),(3,3,3),(12,12,12),(167,167,166)][n-4]
        print("ball census",n,"classes",len(reps),"graded",len(graded),"ungraded",len(ungraded),flush=True)
    assert len(union)==182 and len(collisions)==1
    (n,x),(m,y)=collisions[0]
    assert n==m==7
    ps=list(permutations(range(7)))
    assert (isomorphic(x,A7,ps) and isomorphic(y,B7,ps)) or (isomorphic(x,B7,ps) and isomorphic(y,A7,ps))
    print("PASS: minima 8 graded, 7 combined; unique combined collision across all orders <=7 matches A7,B7",flush=True)

if __name__=="__main__":
    witness8(); witness7(); census3()
