"""Exact certificate for a nonzero geodesically convex cone in (4-star)^4.
All arithmetic is integer. The verifier independently checks every crossing;
no search, numerical LP, or numerical hull routine is needed.
"""
from itertools import permutations, combinations
from functools import lru_cache

N=4
Z=N
REPS = (
 ((0,0,0,0),(2999,1000,1000,1000)),
 ((0,0,0,4),(500,167,306,0)),
 ((0,0,0,4),(1000,429,530,0)),
 ((0,0,4,4),(1000,897,0,0)),
 ((0,4,4,4),(1,0,0,0)),
 ((0,2,4,4),(200,167,0,0)),
 ((0,2,3,4),(1000,479,388,0)),
 ((0,2,3,4),(1000,279,584,0)),
 ((0,2,3,4),(1000,584,279,0)),
 ((0,2,3,4),(1000,341,526,0)),
 ((0,0,3,4),(1000,650,279,0)),
 ((0,0,3,4),(250,139,91,0)),
 ((0,0,3,4),(1000,771,144,0)),
 ((0,0,3,4),(1000,429,476,0)),
 ((0,0,3,4),(500,367,93,0)),
 ((0,0,1,4),(500,404,47,0)),
 ((0,0,1,4),(1000,650,251,0)),
 ((0,0,1,4),(1000,697,206,0)),
 ((0,2,4,2),(1000,279,0,596)),
 ((0,2,4,2),(250,75,0,144)),
)

def permute(ray,p):
    b,v=ray
    ip=tuple(p.index(j) for j in range(N)); p=p+(Z,)
    return tuple(p[b[k]] for k in ip),tuple(v[k] for k in ip)

RAYS=tuple(sorted({permute(ray,p) for ray in REPS for p in permutations(range(N))}))

def crossing(x,y,k):
    b,v=x; c,w=y
    assert b[k]!=c[k] and v[k]>0 and w[k]>0
    B=[]; V=[]
    for i in range(N):
        a=w[k]*v[i]; d=v[k]*w[i]
        if b[i]==c[i]:
            h=a+d; label=b[i]
        elif a>=d:
            h=a-d; label=b[i]
        else:
            h=d-a; label=c[i]
        B.append(label if h else Z); V.append(h)
    return tuple(B),tuple(V)

@lru_cache(None)
def compatible(b):
    return tuple(v for c,v in RAYS if all(x==Z or x==y for x,y in zip(c,b)))

def det2(a,b,i,j):
    return a[i]*b[j]-a[j]*b[i]

def det3(a,b,c,I):
    i,j,k=I
    return a[i]*det2(b,c,j,k)-a[j]*det2(b,c,i,k)+a[k]*det2(b,c,i,j)

def member(b,v):
    I=tuple(i for i in range(N) if v[i]); vs=compatible(b)
    assert 1<=len(I)<=3
    # Caratheodory in the coordinate subspace: at most three independent rays.
    for a in vs:
        i=I[0]
        if a[i] and all(a[j]*v[i]==v[j]*a[i] for j in I):
            return True
    if len(I)>=2:
        for a,c in combinations(vs,2):
            for i,j in combinations(I,2):
                d=det2(a,c,i,j)
                if not d: continue
                e=det2(v,c,i,j); f=det2(a,v,i,j)
                if d*e>=0 and d*f>=0 and all(d*v[k]==e*a[k]+f*c[k] for k in I):
                    return True
                break
    if len(I)==3:
        for a,c,e in combinations(vs,3):
            d=det3(a,c,e,I)
            if d and all(d*q>=0 for q in (det3(v,c,e,I),det3(a,v,e,I),det3(a,c,v,I))):
                return True
    return False

def verify():
    assert all(any(v) and all((z==Z)==(a==0) and a>=0 for z,a in zip(b,v)) for b,v in RAYS)
    assert all(any(b[i]==i and v[i]>0 for i in range(N)) for b,v in RAYS)
    assert ((0,0,0,0),(2999,1000,1000,1000)) in RAYS
    assert ((0,4,4,4),(1,0,0,0)) in RAYS
    total=0; shapes=set()
    for x in REPS:
        for y in RAYS:
            for k in range(N):
                if x[0][k]==y[0][k] or not x[1][k] or not y[1][k]: continue
                b,v=crossing(x,y,k)
                assert any(v), ('zero crossing',x,y,k)
                assert member(b,v), ('missing crossing',x,y,k,b,v)
                total+=1; shapes.add(b)
    assert 2999<3*1000
    print(f'PASS: {len(REPS)} representatives; {len(RAYS)} rays; {total} crossings; {len(shapes)} output branch patterns; exact integer arithmetic')

if __name__=='__main__':
    verify()
