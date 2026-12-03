"""Exact rank-144 certificate; no discovery search or external packages."""
from collections import Counter
F,G,MISS=0x2a6a80c0,0xea6a40c0,0x5000a
S={s for s in range(1,32) if not MISS>>s&1}
CERT=[[1,9,2,4,9,18,8],[2,2,1,4,8,16,0],[3,7,3,6,8,16,2],[4,4,1,2,8,16,0],[5,1,4,2,8,18,0],[6,10,1,10,4,16,2],[7,15,10,26,5,3,10],[8,8,1,2,4,16,0],[9,13,9,2,12,16,0],[10,3,3,8,12,16,0],[11,6,7,6,14,16,7],[12,12,1,2,15,16,9],[13,5,8,2,13,18,8],[14,11,3,10,20,16,0],[15,14,11,10,28,16,0],[16,16,1,2,4,9,0],[17,17,17,2,4,25,8],[18,26,1,18,23,25,11],[19,18,19,1,22,8,4],[20,20,1,2,21,8,4],[21,21,17,2,5,8,0],[22,19,18,3,4,8,0],[23,27,17,18,7,27,14],[24,24,1,2,4,25,8],[25,25,17,2,4,9,0],[26,30,1,18,21,11,7],[27,22,19,1,7,26,6],[28,28,1,2,22,27,12],[29,29,17,2,22,11,4],[30,23,18,3,23,26,3],[31,31,17,18,5,9,2]]
def par(x): return x.bit_count()&1
def bit(f,x): return (f>>x)&1
def expand(ws,t):
    v=0
    for i,w in enumerate(ws):
        if t>>i&1: v^=w
    return v
def basis(a):
    p=a.bit_length()-1
    return [(1<<j)^(((a>>j)&1)<<p) for j in range(5) if j!=p]
assert sorted(row[0] for row in CERT)==list(range(1,32))
assert sorted(row[1] for row in CERT)==list(range(1,32))
for a,b,*rest in CERT:
    ws,e=rest[:4],rest[4]
    U=[expand(basis(a),t) for t in range(16)]
    W=[expand(ws,t) for t in range(16)]
    assert len(set(U))==len(set(W))==16
    assert all(0<=u<32 and not par(a&u) for u in U)
    assert all(0<=w<32 and not par(b&w) for w in W)
    assert all((U[t] in S)==(W[t] in S) and
      (U[t] not in S or bit(F,U[t])^bit(G,W[t])==par(e&t)) for t in range(16))
inv=[]
for f in (F,G):
    Q=[sum(1-2*(bit(f,s)^par(s&p)) for s in S) for p in range(32)]
    assert all((q+9)%4==0 and q>=-9 for q in Q)
    m=[(q+9)//4 for q in Q]
    assert Counter(m)==Counter({0:3,1:7,2:8,3:8,4:5,5:1})
    assert sum(m)==72
    weights=[sum(m[p] for p in range(32) if par(u&p)^b) for u in range(32) for b in (0,1)]
    assert set(weights)=={0,32,36,40,72}
    z=[i for i,v in enumerate(m) if not v];mx=m.index(5)
    inv.append(z[0]^z[1]^z[2]==mx)
    print(hex(f),'weights',sorted(Counter(weights).items()),'zeros',z,'max',mx)
assert inv==[False,True]
print('PASS: 31 hyperplanes, rank144, weights and affine invariant')
