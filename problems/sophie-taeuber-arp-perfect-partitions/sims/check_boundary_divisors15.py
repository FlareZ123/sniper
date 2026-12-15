from itertools import combinations
from math import isqrt

# Primitive unit triangles in axial coordinates.
def triangles(X,Y):
    for i in range(X):
        for j in range(Y):
            yield ((i,j),(i+1,j),(i,j+1))
            yield ((i+1,j+1),(i+1,j),(i,j+1))

def check(X,Y,c,p):
    sides=(X-p,Y-c,c,X-c,Y-p,p)
    if len(set(s%2 for s in sides)) != 1: return None
    if 2*X*Y-c*c-p*p <= 0:return None
    def slacks(v):
        x,y=v
        return (x,X-x,y,Y-y,x+y-p,X+Y-c-x-y)
    def boundary(v):return tuple(i for i,s in enumerate(slacks(v)) if s==0)
    def inside(v):return min(slacks(v))>=0
    # Nonzero side constraints, including 0-length redundant support planes:
    # a vertex with at least two tight support lines is a genuine corner.
    for k in (X,Y,X+Y-c-p):assert k>=2,(X,Y,c,p,k)
    corners={v for v in ((x,y) for x in range(X+1) for y in range(Y+1)) if inside(v) and len(boundary(v))>=2}
    assert len(corners)<=6
    exceptional=[]; associated={v:[] for v in corners}; eligible=0
    for T in triangles(X,Y):
        if not all(map(inside,T)):continue
        B=[v for v in T if boundary(v)]
        if len(B)<2:continue
        if any(len(boundary(v))==1 and boundary(v)==boundary(w) for v,w in combinations(B,2)):
            eligible+=1; continue
        exceptional.append(T)
        cs=[v for v in T if v in corners]
        if cs:
            for v in cs:associated[v].append(T)
            continue
        u,v=B[:2]
        i,j=boundary(u)[0],boundary(v)[0]
        assert i//2!=j//2
        # Two common unit neighbors, one is the intersection of supporting lines.
        third=next(t for t in T if t not in (u,v))
        w=(u[0]+v[0]-third[0],u[1]+v[1]-third[1])
        # If both boundary vertices on different support lines, their intersection
        # is either third or reflected third. Third isn't a corner here.
        assert w in corners and {i,j}<=set(boundary(w)),(X,Y,c,p,T,w)
        associated[w].append(T)
    assert all(len(ts)<=2 for ts in associated.values()),(X,Y,c,p,associated)
    assert len(exceptional)<=2*len(corners)<=12
    return len(exceptional),eligible,len(corners)

if __name__=='__main__':
    n=0; mx=0; ex=0; good=0
    for X in range(1,17):
        for Y in range(1,17):
            for c in range(min(X,Y)+1):
                for p in range(min(X,Y)+1):
                    r=check(X,Y,c,p)
                    if r is not None:
                        n+=1; mx=max(mx,r[0]);ex+=r[0];good+=r[1]
    print(f'PASS parity polygons={n} eligible unit triangles={good} exceptional unit triangles={ex} maximum exceptional={mx}')

def check_core(X,Y,c,p):
    q=X+Y-c
    # Open shaved region: x,y strict bounds and sum strictly between p+1,q-1.
    if X<=2 or Y<=2 or q-p<=2 or q<=3 or p>=X+Y-3:return None
    box={(i,j) for i in range(X) for j in range(Y)}
    full={v for v in box if p<=sum(v) and sum(v)+2<=q}
    cut={v for v in box if sum(v) in (p-1,q-1)}
    def interior(x,y): return 0<x<X and 0<y<Y and p<x+y<q
    forced={v for v in full if 0<v[0]<X-1 and 0<v[1]<Y-1}
    # Every seed cell meets the shaved region. Work with twice-coordinates
    # or explicit intersection of the open sum intervals.
    for i,j in forced:
        assert max(i+j,p+1)<min(i+j+2,q-1)
    # Propagate through a shared side with both endpoints interior.
    frontier=list(forced)
    while frontier:
        i,j=frontier.pop()
        for di,dj,edge in ((1,0,((i+1,j),(i+1,j+1))),(-1,0,((i,j),(i,j+1))),
                           (0,1,((i,j+1),(i+1,j+1))),(0,-1,((i,j),(i+1,j)))):
            v=(i+di,j+dj)
            if v in full-forced and all(interior(*w) for w in edge):
                forced.add(v);frontier.append(v)
    unforced=full-forced
    assert len(unforced)<=4,(X,Y,c,p,unforced)
    residual_cut=set()
    incidence={v:0 for v in unforced}
    for i,j in cut:
        ds=((1,0),(0,1)) if i+j==p-1 else ((-1,0),(0,-1))
        adj={(i+di,j+dj) for di,dj in ds}&box
        assert adj<=full
        bad=adj&unforced
        if bad:residual_cut.add((i,j))
        for v in bad:incidence[v]+=1
    assert max(incidence.values(),default=0)<=2
    assert len(residual_cut)<=min(2*len(unforced),4)
    assert 2*len(unforced)+len(residual_cut)<=12
    return len(unforced),len(residual_cut),len(full),len(cut)

if __name__=='__main__':
    count=0;mf=mc=0;sumf=sumc=0
    for X in range(1,13):
        for Y in range(1,13):
            for c in range(min(X,Y)+1):
                for p in range(min(X,Y)+1):
                    if 2*X*Y-c*c-p*p<=0:continue
                    r=check_core(X,Y,c,p)
                    if r is not None:
                        count+=1;mf=max(mf,r[0]);mc=max(mc,r[1]);sumf+=r[2];sumc+=r[3]
    print(f'PASS shaved polygons={count} full cells={sumf} cut triangles={sumc} max unforced full={mf} max residual cut={mc}')
    # Independent factor-pair comparison for all areas through 4096 and
    # all base caps through 64, including triangular a=0 cases.
    counts={}
    for b in range(1,65,2):
        for a in range(0,b,2):
            K=b*b-a*a
            if K%8!=1:continue
            counts.setdefault(K,[]).append((a,b))
    pairs=0
    for K in range(1,4097,8):
        expected=[]
        for d in range(1,isqrt(K)+1):
            if K%d:continue
            v=K//d
            assert (d+v)%2==0 and (v-d)%2==0
            a,b=(v-d)//2,(v+d)//2
            if b<=64:
                assert a%2==0 and b%2==1
                expected.append((a,b))
        assert sorted(expected)==sorted(counts.get(K,[])),(K,expected,counts.get(K,[]))
        pairs+=len(expected)
    print(f'PASS factor pairs={pairs} exact areas=512 base cap=64')
