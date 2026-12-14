"""Exact, standard-library-only certificate for D_7 saturation of Paley(281)."""
from itertools import combinations
from math import isqrt

p,m=281,7
assert all(p%d for d in range(2,isqrt(p)+1)) and p%4==1
S={x*x%p for x in range(1,p)}
assert 1 in S and 3 not in S
adj=[sum(1<<j for j in range(p) if (j-i)%p in S) for i in range(p)]

def bits(b):
    while b:
        x=b&-b
        yield x.bit_length()-1
        b^=x

def cliques(b,k):
    if k==0:
        yield ()
        return
    while b.bit_count()>=k:
        x=b&-b
        u=x.bit_length()-1
        b^=x
        for C in cliques(b&adj[u],k-1):
            yield (u,)+C

def has_partner(slots):
    if not slots:
        return True
    i=min(range(len(slots)),key=lambda i:slots[i].bit_count())
    for v in bits(slots[i]):
        if has_partner([b&adj[v] for j,b in enumerate(slots) if j!=i]):
            return True
    return False

count=0
for rest in cliques(adj[0],m-1):
    C=(0,)+rest
    count+=1
    cm=sum(1<<u for u in C)
    slots=[]
    for u in C:
        b=adj[u]&~cm
        for w in C:
            if w!=u:
                b&=~adj[w]
        slots.append(b)
    assert not has_partner(slots), C
assert count==74480

def check(pairs,toggle):
    vertices=[u for u,v in pairs]+[v for u,v in pairs]
    assert len(set(vertices))==2*m
    assert all(0<=v<p for v in vertices)
    for i,j in combinations(range(2*m),2):
        u,v=vertices[i],vertices[j]
        wanted=(i<m)==(j<m) or i%m==j%m
        actual=((v-u)%p in S)
        if {u,v}==set(toggle):
            actual=not actual
        assert actual==wanted,(i,j,u,v)
check([(280,1),(78,204),(28,37),(231,51),(0,2),(241,41),(245,254)],(0,1))
check([(231,30),(3,89),(0,98),(7,254),(163,26),(165,96),(172,258)],(0,3))
print("PASS: Paley(281), D_7 absent; 74480 anchored cliques; both toggle orbits certified.")
