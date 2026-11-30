"""Exact C(15,4) diameter-88 certificate, conditional on the general fan upper bound."""
from base64 import b64decode
from itertools import combinations
from math import comb
import struct
import zlib

N,D,K=15,264,55
A={(0,2,4),(0,2,12),(0,2,13),(0,3,12),(0,3,13),(0,4,12),(0,4,13),(0,5,12),(0,5,13),(0,6,10),(0,6,11),(0,6,12),(0,6,13),(0,7,10),(0,7,11),(0,8,10),(1,4,11),(1,4,12),(1,5,10),(1,5,11),(1,5,12),(1,6,9),(1,6,10),(1,6,11),(1,6,12),(1,7,9),(1,7,10),(1,8,10),(2,4,10),(2,4,11),(2,4,12),(2,5,9),(2,5,10),(2,5,11),(2,6,9),(2,6,10),(2,7,9),(3,5,7),(3,5,8),(3,5,9),(3,5,10),(3,6,9),(3,7,9),(5,7,9),(6,11,14),(6,12,14),(7,10,14),(7,11,13),(7,11,14),(7,12,14),(8,10,13),(8,10,14),(8,11,13),(8,11,14),(9,11,13)}
B={(0,2,8),(0,2,9),(0,3,7),(0,3,8),(0,4,6),(0,4,7),(1,3,6),(1,3,7),(1,3,8),(1,4,6),(1,4,7),(1,9,14),(1,10,14),(1,11,13),(1,11,14),(1,12,14),(2,4,6),(2,8,14),(2,9,13),(2,9,14),(2,10,13),(2,10,14),(2,11,13),(2,11,14),(3,7,14),(3,8,13),(3,8,14),(3,9,12),(3,9,13),(3,9,14),(3,10,12),(3,10,13),(3,11,13),(4,6,14),(4,7,13),(4,7,14),(4,8,12),(4,8,13),(4,8,14),(4,9,12),(4,9,13),(4,10,12),(5,7,12),(5,7,13),(5,7,14),(5,8,11),(5,8,12),(5,8,13),(5,9,11),(5,9,12),(5,10,12),(6,8,10),(6,8,11),(6,8,12),(6,9,11)}
ENCODED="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"

def separated(t):
    return min(t[1]-t[0],t[2]-t[1],N+t[0]-t[2])>=2

def intertwines(a,b):
    return a[0]<b[0]<a[1]<b[1]<a[2]<b[2] or b[0]<a[0]<b[1]<a[1]<b[2]<a[2]

for T in (A,B):
    assert len(T)==K and all(separated(t) for t in T)
    assert not any(intertwines(a,b) for a,b in combinations(T,2))
assert not A&B
assert all(sum(v in t for t in A|B)==22 for v in range(N))
raw=zlib.decompress(b64decode(ENCODED,validate=True))
assert len(raw)==2*comb(N-1,5)
values=[x[0] for x in struct.iter_unpack("<h",raw)]
assert max(map(abs,values))<=D
z=dict(zip(combinations(range(1,N),5),values,strict=True))

def weight(s):
    return z.get(s,0)

def potential(T):
    cells=[s for s in combinations(range(N),5) if all(not separated(t) or t in T for t in combinations(s,3))]
    assert len(cells)==comb(N-3,2)
    return sum(map(weight,cells))

p,q=potential(A),potential(B)
assert (p,q)==(-10236,12732) and q-p==87*D

tr=[t for t in combinations(range(N),3) if separated(t)]
idx={t:i for i,t in enumerate(tr)}
conf=[0]*len(tr)
pred=[0]*len(tr)
for s in combinations(range(N),6):
    i,j=idx[s[::2]],idx[s[1::2]]
    delta=sum((-1)**k*weight(s[:k]+s[k+1:]) for k in range(6))
    assert abs(delta)<=D
    conf[i]|=1<<j
    conf[j]|=1<<i
    # The side containing the even face is replaced by the side containing the odd face.
    if delta==D:pred[j]|=1<<i
    if delta==-D:pred[i]|=1<<j
assert sum(x.bit_count() for x in pred)==189
active=[(j,pred[j],conf[j]) for j in range(len(tr)) if pred[j]]
a,b=(sum(1<<idx[t] for t in T) for T in (A,B))
layer={a}
sizes=[1]
for k in range(1,88):
    nxt=set()
    for s in layer:
        for j,allowed,cf in active:
            h=s&cf
            if h and not h&(h-1) and h&allowed:
                t=s^h^(1<<j)
                if (b&~t).bit_count()<=87-k:
                    nxt.add(t)
    assert b not in nxt
    layer=nxt
    sizes.append(len(layer))
    if not layer:break
assert sizes==[1,11,59,211,574,1276,2429,4091,6224,8646,11007,12835,13688,13354,11945,9833,7479,5263,3422,2047,1116,556,263,126,66,37,18,6,1,0]
assert not layer
upper=2*K-(6*K+N-1)//N
assert upper==88
print("scaled potentials:",p,q,"denominator:",D,"saturated orientations:",189,"layers:",sizes,"diameter:",upper)
