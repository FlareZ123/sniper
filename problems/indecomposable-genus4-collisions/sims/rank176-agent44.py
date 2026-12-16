"""Exact rank-176 certificate (Python 3; no search or external packages)."""
from collections import Counter
F,G=0x4eeeb000,0x66682228
CERT=[[1,4,1,10,16,2,0],[2,22,20,6,29,19,12],[3,23,20,6,13,3,12],[4,2,4,8,16,1,0],[5,20,20,8,10,1,0],[6,21,20,28,25,19,12],[7,24,4,24,5,3,12],[8,3,4,8,16,3,8],[9,25,24,4,6,17,0],[10,28,20,24,13,3,12],[11,29,12,20,29,19,12],[12,18,4,8,9,18,0],[13,19,4,8,17,18,4],[14,8,6,1,2,22,12],[15,12,1,15,2,30,12],[16,1,4,8,2,24,0],[17,5,8,16,5,15,5],[18,9,4,16,9,15,6],[19,13,12,16,9,7,7],[20,6,7,8,9,16,4],[21,7,5,8,11,16,0],[22,10,11,4,5,16,6],[23,11,9,4,7,16,2],[24,14,11,12,16,13,8],[25,15,9,12,16,15,0],[26,16,4,8,10,1,2],[27,17,4,8,10,17,3],[28,26,24,4,1,19,8],[29,27,24,4,17,3,9],[30,30,20,12,1,19,10],[31,31,20,12,17,3,11]]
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
    assert all(bit(F,U[t])^bit(G,W[t])==par(e&t) for t in range(16))
inv=[]
for f in (F,G):
    W=[sum(1-2*(bit(f,s)^par(s&p)) for s in range(32)) for p in range(32)]
    assert all((w+10)%4==0 and w>=-10 for w in W)
    m=[(w+10)//4 for w in W]
    assert Counter(m)==Counter({0:3,1:2,2:7,3:12,4:5,5:2,6:1})
    assert sum(m)==88
    weights=[sum(m[p] for p in range(32) if par(u&p)^b) for u in range(32) for b in (0,1)]
    assert set(weights)=={0,40,48,88}
    i=Counter(sum(bit(f,s)^bit(f,x)^bit(f,s^x) for x in range(32)) for s in range(1,32))
    inv.append(i)
    print(hex(f), 'weights',sorted(Counter(weights).items()),'triple invariant',sorted(i.items()))
assert inv[0]!=inv[1]
print('PASS: all 31 hyperplanes, 496 phase equalities, rank 176, weights, nonisometry invariant')
