"""Exact integer cochain certificate for C(16,4) diameter 107."""
from base64 import b64decode
from itertools import combinations
from math import comb
import struct
import zlib

N,D,K=16,1000,66
A={(0,2,10),(0,2,11),(0,3,9),(0,3,10),(0,3,11),(0,4,7),(0,4,8),(0,4,9),(0,4,10),(0,5,7),(0,5,8),(0,6,8),(0,12,14),(1,3,5),(1,3,6),(1,3,7),(1,3,8),(1,3,9),(1,3,10),(1,4,6),(1,4,7),(1,4,8),(1,4,9),(1,5,7),(1,11,14),(1,11,15),(1,12,14),(1,12,15),(2,11,14),(2,11,15),(2,12,14),(3,10,15),(3,11,14),(3,11,15),(3,12,14),(4,8,15),(4,9,14),(4,9,15),(4,10,13),(4,10,14),(4,10,15),(4,11,13),(4,11,14),(4,11,15),(4,12,14),(5,8,13),(5,8,14),(5,8,15),(5,9,13),(5,9,14),(5,9,15),(5,10,12),(5,10,13),(5,10,14),(5,11,13),(6,8,13),(6,8,14),(6,8,15),(6,9,12),(6,9,13),(6,10,12),(6,10,13),(7,9,12),(7,9,13),(7,10,12),(8,10,12)}
B={(0,2,4),(0,2,5),(0,2,6),(0,6,14),(0,7,13),(0,7,14),(0,8,12),(0,8,13),(0,9,11),(0,9,12),(0,9,13),(1,6,14),(1,6,15),(1,7,12),(1,7,13),(1,7,14),(1,8,11),(1,8,12),(1,8,13),(1,9,11),(1,9,12),(2,4,15),(2,5,13),(2,5,14),(2,5,15),(2,6,12),(2,6,13),(2,6,14),(2,6,15),(2,7,10),(2,7,11),(2,7,12),(2,7,13),(2,7,14),(2,8,10),(2,8,11),(2,8,12),(2,9,11),(3,5,12),(3,5,13),(3,5,14),(3,5,15),(3,6,10),(3,6,11),(3,6,12),(3,6,13),(3,7,10),(3,7,11),(3,7,12),(3,8,10),(4,6,10),(4,6,11),(4,6,12),(4,7,10),(4,8,10),(5,7,9),(5,7,10),(5,8,10),(7,13,15),(8,13,15),(9,11,13),(9,11,14),(9,11,15),(9,12,15),(9,13,15),(11,13,15)}
ENCODED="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"

def separated(t):
    return min(t[1]-t[0],t[2]-t[1],N+t[0]-t[2])>=2

def intertwines(a,b):
    return a[0]<b[0]<a[1]<b[1]<a[2]<b[2] or b[0]<a[0]<b[1]<a[1]<b[2]<a[2]

for T in (A,B):
    assert len(T)==K and all(separated(t) for t in T)
    assert not any(intertwines(a,b) for a,b in combinations(T,2))
assert not A&B
assert max(sum(v in t for t in A|B) for v in range(N))==25
raw=zlib.decompress(b64decode(ENCODED,validate=True))
assert len(raw)==2*comb(N-1,5)
z=dict(zip(combinations(range(1,N),5),(x[0] for x in struct.iter_unpack("<h",raw)),strict=True))

def weight(s):
    return z.get(s,0)

def potential(T):
    cells=[s for s in combinations(range(N),5) if all(not separated(t) or t in T for t in combinations(s,3))]
    assert len(cells)==comb(N-3,2)
    return sum(map(weight,cells))

deltas=[sum((-1)**i*weight(s[:i]+s[i+1:]) for i in range(6)) for s in combinations(range(N),6)]
assert len(deltas)==8008 and max(map(abs,deltas))==998<=D
p,q=potential(A),potential(B)
assert (p,q)==(-52841,53839) and q-p==106680
lower=(q-p+D-1)//D
upper=2*K-(6*K+N-1)//N
assert lower==upper==107
print("circuits:",len(deltas),"scaled potentials:",p,q,"denominator:",D,"diameter:",upper)
