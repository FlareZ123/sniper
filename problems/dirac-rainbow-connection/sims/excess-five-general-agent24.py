"""Finite local-pattern and exact global certificates for universal excess five."""
from itertools import product,combinations
from math import prod
from fractions import Fraction as Q

def prime_factors(n):
    p=2
    while p*p<=n:
        k=0
        while n%p==0:n//=p;k+=1
        if k:yield p,k
        p+=1
    if n>1:yield n,1

def partitions(n,m=1):
    if n==0:yield ()
    else:
        for k in range(m,n+1):
            for tail in partitions(n-k,k):yield (k,)+tail

def abelian_types(h):
    choices=[]
    for p,k in prime_factors(h):
        choices.append([(p**k,)] if p==2 else [tuple(p**a for a in v) for v in partitions(k)])
    for v in product(*choices):yield sum(v,())

def check_local(ds,offset):
    elems=list(product(*(range(d) for d in ds))); h=len(elems)
    ind={v:i for i,v in enumerate(elems)}
    zero=ind[tuple(0 for d in ds)]
    minus_off=ind[tuple((-a)%d for a,d in zip(offset,ds))]
    inv=[ind[tuple((-a-b)%d for a,b,d in zip(v,offset,ds))] for v in elems]
    assert all(inv[inv[i]]==i for i in range(h))
    reflect=[[ind[tuple((a-b)%d for a,b,d in zip(w,v,ds))] for v in elems] for w in elems]
    classes=[frozenset((i,inv[i])) for i in range(h) if i<=inv[i]]
    assert len(set.union(*(set(x) for x in classes)))==h
    def covers(F,Y):
        forbidden=F|Y
        return all(w==minus_off or any(reflect[w][i] not in forbidden for i in F) for w in range(h))
    holes=[frozenset()]+classes+[a|b for a,b in combinations(classes,2) if len(a|b)<=2]
    good_patterns=[(c,F) for k in [1,2] for c in combinations(range(len(classes)),k)
                   if len(F:=frozenset().union(*(classes[i] for i in c)))<=4]
    nc=0
    for Y in holes:
        available={i for i,c in enumerate(classes) if not c&Y}
        unseen=set(available)
        witness_count=0
        for c,F in good_patterns:
            if F&Y or not covers(F,Y):continue
            witness_count+=1
            unseen.intersection_update(c)
            if not unseen and witness_count>=2:break
        assert not unseen and witness_count>=2,(ds,offset,Y,unseen,witness_count)
        nc+=1
    assert any(len({reflect[a][b] for a,b in ((zero,i),(i,zero),(zero,j),(j,zero),(i,j),(j,i))})==6
               for i,j in combinations(range(1,h),2))
    return nc

groups=affine_cases=hole_cases=0
for h in range(21,51):
    for ds in abelian_types(h):
        assert prod(ds)==h
        groups+=1
        offsets=[tuple(0 for d in ds)]
        if h%2==0:
            offsets.append(tuple(1 if i==0 else 0 for i,d in enumerate(ds)))
            assert ds[0]%2==0
        for offset in offsets:
            hole_cases+=check_local(ds,offset);affine_cases+=1
print('groups',groups,'affine cases',affine_cases,'invariant hole configurations',hole_cases)

def deficit(t):
    c=12
    ordinary=c*t+(4*t*t-2*t)//3
    small=2*c*t+max(0,2*t-c)**2//4
    half=max((t-l)*(20 if l<=2 else max(50,8*l+15))+l*(c+l) for l in range(0,t,2))
    return max(ordinary,small,half)

def V(k):
    E=5+k
    return Q(3 if (E+1)%5==0 else 2,2**(E-E//5+1))

H=Q(0)
for k in range(1,129):
    a=V(k-1)-2*V(k)+V(k+1)
    assert a>=0
    d=deficit(2*k)
    assert d<=40*k*k+160*k
    H+=a*d/4
j=64
M0=Q(2,2**j); M1=Q(2*j+2,2**j); M2=Q(2*j*j+4*j+6,2**j)
H+=Q(3,4)*(320*M2+1120*M1+680*M0)
assert H<Q(935,1000)
for k in range(7):
    E=5+k
    assert Q(1,2**(E-E//4))-V(k)<=Q(1,128)
assert Q(1,2**(12-12//4))<Q(1,128)
assert Q(935,1000)+Q(1,128)+Q(99,4096)<1

def ceildiv(a,b):return -(-a//b)
count=0
for n in range(12,180,2):
    pairs=(n-12)//4
    if Q(pairs,16)<1:count+=1;continue
    v=n;power=1
    while v%3==0:v//=3;power*=3
    E=max(5,ceildiv(ceildiv(n,6)+3,2))
    low3=Q(min(pairs,(power-1)//2),2**(E-E//3))
    low4=Q(1,128) if n%4==0 else Q(0)
    assert Q(935,1000)+low3+low4<1,(n,low3,low4)
    count+=1
print('high-order budget',float(H),'small-order cases',count)
