"""Exhaustive ordinary and degree-associated reconstruction bound, no dependencies."""
from collections import Counter
N = 12
H = (1158,2121,537,294,2148,1176,402,609,1608,2436,2337,1554)
V = range(N)
def bit(x, j): return (x >> j) & 1
def star(A, y, s):
    return tuple(s if v == y else ((r & ~(1 << y)) | (bit(s, v) << y)) for v, r in enumerate(A))
def deg(A, v): return A[v].bit_count()
def profile(A, v): return sorted((A[v] & A[w]).bit_count() for w in V if w != v)
def iso(A, B, p, omit=None):
    return sorted(p) == list(V) and all(bit(A[u],v) == bit(B[p[u]],p[v]) for u in V for v in V if u != omit and v != omit)
def simple(A): return all(not bit(A[v],v) for v in V) and all(bit(A[v],w) == bit(A[w],v) for v in V for w in V)
def reachable(A):
    s=1
    for _ in V:
        for v in V:
            if bit(s,v): s |= A[v]
    return s == (1 << N)-1
assert simple(H) and all(deg(H,v)==4 for v in V)
assert reachable(H) and reachable(tuple(((1<<N)-1) ^ ((1<<v)|H[v]) for v in V))
assert all((H[v] ^ H[w]) & ~((1<<v)|(1<<w)) for v in V for w in V if v!=w)
# Dihedral left translations; vertex 2i+j represents r^i s^j.
for a in V:
    i,j=divmod(a,2)
    p=[2*((i+(-1 if j else 1)*(v//2))%6)+((j+v%2)%2) for v in V]
    assert p[0]==a and iso(H,H,p)
target=profile(H,0)
assert all(profile(H,v)==target for v in V)
assert all(not (H[v]&H[w]) for v in V for w in V if bit(H[v],w))
P4=[0,2,1,3,11,5,9,7,8,6,10,4]
P10=[0,1,7,6,9,8,11,10,4,5,2,3]
for s,certs,d in [(546,[(4,P4),(10,P10),(11,list(V))],3),(562,[(4,P4),(11,list(V))],4)]:
    F=star(H,11,s)
    assert simple(F) and deg(F,5)==5
    assert all(deg(F,y)==d and iso(F,H,p,y) for y,p in certs)
hard=[]; maxima=Counter(); counts=Counter()
for s in range(1<<11):
    if s==H[11] or not 3<=s.bit_count()<=5: continue
    F=star(H,11,s); d=deg(F,11)
    bound=2 if d==4 else 3
    D=[deg(F,v) for v in V]
    good=[y for y in V if D[y]==d and all(D[v]-bit(F[v],y) in (3,4) for v in V if v!=y)]
    if len(good)>bound:
        hard.append(s)
    viable=[]
    for y in good:
        R=star(F,y,sum(1<<v for v in V if v!=y and D[v]-bit(F[v],y)==3))
        if all(deg(R,v)==4 and profile(R,v)==target for v in V) and all(not (R[v]&R[w]) for v in V for w in V if bit(R[v],w)):
            viable.append(y)
    assert len(viable)<=bound,(s,viable)
    maxima[d]=max(maxima[d],len(viable)); counts[d]+=1
assert hard==[54,531,534,538,562,579,594,624,658,774,786,1043,1046,1050,1074,1106,1170,1298,1314,1539,1542,1546,1553,1556,1560,1569,1570,1584,1602,1616,1666,1680,1794,1808]
print('PASS: exhaustive masks by deleted degree',dict(counts),'maxima',dict(maxima),'hard masks',len(hard))
