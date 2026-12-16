"""Independent literal witness replay from au10_cyclic40 stdout (CERT lines)."""
import sys
from collections import Counter
from functools import reduce
from operator import xor

Q=32; mask=31
# Use polynomial convolution and reduction, independent of the C++ shift loop.
def mul(a,b):
    z=reduce(xor,(a<<i for i in range(5) if b>>i&1),0)
    for i in range(8,4,-1):
        if z>>i&1: z^=0x25<<(i-5)
    return z
M=[[mul(a,b) for b in range(Q)] for a in range(Q)]
I=[0]+[next(b for b in range(1,Q) if M[a][b]==1) for a in range(1,Q)]
T=[]
for a in range(Q):
    x=a; v=0
    for _ in range(5): v^=x; x=M[x][x]
    assert v<2; T.append(v)

def mat(v): return [(v>>(5*i))&31 for i in range(4)]
def action(c,s):
    a,b,u,v=c; x=s&31;y=s>>5
    return (M[a][x]^M[b][y])|((M[u][x]^M[v][y])<<5)
def hd(w): return M[2][w&31]|(((w&31)^M[2][w>>5])<<5)
def head(s): return (M[2][s&31]^(s>>5))|(M[2][s>>5]<<5)
def sp(vs):
    z=[0]
    for v in vs:z += [v^w for w in z]
    return z

def replay(line):
    vals=list(map(int,line.split()[1:])); assert len(vals)==10
    bs,s,k=vals[:8],vals[-2],vals[-1]; vs=sp(bs); assert len(set(vs))==256
    Cs=[mat(v) for v in vs[1:]]; Ds=[]
    for a,b,c,e in Cs:
        x=a^e;y=c^M[2][x]
        assert T[x]==T[M[4][x]]==T[y]==T[M[4][y]]==0
        z=M[a][e]^M[b][c]; assert z
        Ds.append((M[I[z]][e],M[I[z]][b],M[I[z]][c],M[I[z]][a]))
    # Reconstruct each literal two-dimensional right-kernel plane from all 8 evaluations.
    used=set()
    for t in [1]+[x|32 for x in range(Q)]:
        images=[action(mat(v),t) for v in bs]; ann=[]
        for w in range(1,1024):
            a,b=w&31,w>>5
            if all(T[M[a][v&31]^M[b][v>>5]]==0 for v in images): ann.append(w)
        assert len(ann)==3
        gens=[w for w in ann if hd(w) in ann]; assert len(gens)==1
        w=gens[0]; a,b=w&31,w>>5; g=0 if not b else 1+M[a][I[b]]
        assert g not in used;used.add(g)
    assert len(used)==33
    i,j=[(i,j) for i in range(10) for j in range(i+1,10)][k]
    def bitw(x,y): return ((x>>i&1)*(y>>j&1))^((x>>j&1)*(y>>i&1))
    a=head(s); r=M[16][s&31]|(M[16][s>>5]<<5)
    actual=reduce(xor,(bitw(action(c,s),action(c,a)) for c in Ds),0)
    assert actual!=bitw(s,r)
    return s

if __name__=='__main__':
    lines=sorted({x.strip() for x in sys.stdin if x.startswith('CERT ')})
    assert len(lines)==516
    hist=Counter(replay(x) for x in lines)
    print('Independent replay: all 516 distinct bases, trace constraints, 33 exact incidences, inverse-moment witnesses PASS',dict(hist))
