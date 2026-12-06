from itertools import product, combinations
from functools import lru_cache

q=7; n=5; zero=(0,)*n
pts=list(product(range(q),repeat=n))

def add(a,b): return tuple((x+y)%q for x,y in zip(a,b))
def sub(a,b): return tuple((x-y)%q for x,y in zip(a,b))
def mul(c,a): return tuple(c*x%q for x in a)
def span_basis(vectors):
    rows=[]
    for v in vectors:
        v=list(v)
        for p,r in rows:
            c=v[p]; v=[(a-c*b)%q for a,b in zip(v,r)]
        if not any(v): continue
        p=next(i for i,x in enumerate(v) if x); c=pow(v[p],-1,q); v=tuple(x*c%q for x in v)
        rows=[(j,tuple((a-r[p]*b)%q for a,b in zip(r,v))) for j,r in rows]
        rows.append((p,v)); rows.sort()
    return tuple(r for p,r in rows)

def normal_anchor(anchor,basis):
    v=anchor
    for row in basis:
        p=next(i for i,x in enumerate(row) if x); v=sub(v,mul(v[p],row))
    return v

def flat(points):
    a=points[0]; b=span_basis(sub(x,a) for x in points)
    assert len(points)==q**len(b)
    return normal_anchor(a,b),b

def join(F,G):
    a,b=F; c,d=G; h=span_basis((*b,*d,sub(c,a)))
    return normal_anchor(a,h),h

blocks={}
for t,x,y,u,v in pts:
    if x==0 and y!=0: key=('A',y)
    elif t>=2 and x!=0: key=('B',t,x)
    elif t>=2: key=('C',t)
    else:
        w=(u,v)[t]
        if y==w*x%q: key=('D',t,w)
        else: key=('E',t,x,(w-y*pow(x,-1,q))%q)
    blocks.setdefault(key,[]).append((t,x,y,u,v))
bs=list(blocks.values()); fs=list(map(flat,bs)); owner={p:i for i,B in enumerate(bs) for p in B}
assert len(bs)==127 and len(owner)==q**n
assert sorted(map(len,bs))==[49]*91+[343]*36
# Independent literal coverage, directions and intersection.
assert not any(all(normal_anchor(v,B)==zero for _,B in fs) for v in pts if v!=zero)

@lru_cache(maxsize=None)
def closes(F):
    a,B=F
    if len(B)==n: return True
    # Enumerate current affine span; a meeting block extending its span raises dimension.
    for coeff in product(range(q),repeat=len(B)):
        p=tuple((a[j]+sum(c*r[j] for c,r in zip(coeff,B)))%q for j in range(n))
        G=fs[owner[p]]
        H=join(F,G)
        if len(H[1])>len(B): return closes(H)
    return False

for i,j in combinations(range(len(fs)),2):
    assert closes(join(fs[i],fs[j])), (i,j)
print('PASS: 16807 points, 127 flats (36 dimension 3, 91 dimension 2), trivial direction intersection, all 8001 pair closures reach ambient space')
print(closes.cache_info())
