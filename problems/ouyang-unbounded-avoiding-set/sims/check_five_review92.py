#!/usr/bin/env python3
"""Independent ordinary-binary replay of A16's frozen axial table."""
from itertools import product
from pathlib import Path
import base64, hashlib, struct, zlib, sys
F=((0,0,0),(1,0,0),(0,1,0),(0,0,1),(1,1,1))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def add(a,b): return tuple(x+y for x,y in zip(a,b))
C=sorted(set(sub(a,b) for a,b in product(F,repeat=2)))
I={x:i for i,x in enumerate(C)}
L=[x for x in C if add(x,(1,0,0)) in I]
assert (len(C),len(L))==(21,12)
sw=[L.index((x,z,y)) for x,y,z in L]
def rep(m):
    return min(m,sum(((m>>i)&1)<<j for i,j in enumerate(sw)))
reps=sorted(set(map(rep,range(4096))))
assert len(reps)==2176 and sum(i==j for i,j in enumerate(sw))==4
raw=zlib.decompress(base64.b64decode(Path(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name("five_b64_16.txt")).read_text().strip(),validate=True))
assert len(raw)==4352 and hashlib.sha256(raw).hexdigest()=="6d9fad3426c3b83673eb955d97cc4f437599375ad9f79d937c8b0feeea3a1dec"
T=dict(zip(reps,struct.unpack("<2176h",raw)))
H=[T[rep(m)] for m in range(4096)]
P=[]
for i in range(3):
    axes=list(range(3)); axes[0],axes[i]=axes[i],axes[0]
    A=[tuple(x[j] for j in axes) for x in L]
    e=tuple(int(j==i) for j in range(3))
    P.extend([[I[x] for x in A],[I[add(x,e)] for x in A]])
def mask(a): return sum(1<<I[x] for x in a)
center=1<<I[(0,0,0)]; zmask=mask(F)
private=[mask(sub(t,s) for t in F if t!=s) for s in F]
def projection(bits,part,offset):
    return [sum(((m>>(b-offset))&1)<<j for j,b in enumerate(bits) if offset<=b<offset+part) for m in range(1<<part)]
lo=[projection(q,11,0) for q in P];hi=[projection(q,10,11) for q in P]
seen=bytearray(1<<21); prev=0
counts=[0]*3;tight=[0]*3;minimum=10**9;maximum=-minimum
for m in range(1<<21):
    g=m^(m>>1)
    assert not seen[g]
    seen[g]=1
    if m: assert g^prev==m&-m
    prev=g
    w=(int(any(not m&q for q in private)) if m&center else -int(bool(m&zmask)))
    s=-3000*w
    for j in range(6):
        s+=(1 if j%2==0 else -1)*H[lo[j][m&2047]|hi[j][m>>11]]
    assert s>=0,(m,w,s)
    counts[w+1]+=1;tight[w+1]+=s==0;minimum=min(minimum,s);maximum=max(maximum,s)
assert all(seen) and counts==[983040,824911,289201] and tight==[55,66,53] and (minimum,maximum)==(0,4866)
print("PASS",len(seen),"patterns; reward",counts,"tight",tight,"slack",minimum,maximum)
