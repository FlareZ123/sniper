"""Exact standard-library replay of the F16 transversal complement theorem."""
from fractions import Fraction

q = 16

def mul(a, b):
    z = 0
    while b:
        if b & 1:
            z ^= a
        b >>= 1
        a <<= 1
        if a & q:
            a ^= 19  # x^4+x+1
    return z

M = [[mul(i,j) for j in range(q)] for i in range(q)]
def sm(t, a):
    return M[t][a % q] + q*M[t][a // q]
def evaluate(v, t):
    a,b = v % 256, v // 256
    return b if t == q else a ^ sm(t,b)
def det(v):
    a,b = v % 256, v // 256
    return M[a % q][b // q] ^ M[a // q][b % q]

S = [0]
for a,b in zip([1,2,4,8,16,192], [23,242,155,87,25,198]):
    S += [v ^ (a+256*b) for v in S]
assert len(set(S)) == 64 and all(det(v) for v in S[1:])

# Enumerate all additive cosets; only v=0 or det(v)=0,b!=0 collides at
# some finite time.  A nonzero stationary difference never collides.
rep = [-1]*65536
for v in range(65536):
    if rep[v] == -1:
        for s in S:
            rep[v ^ s] = v
assert len(set(rep)) == 1024
bad = {rep[v] for v in range(65536) if v == 0 or (v//256 and not det(v))}
good = sorted(set(rep)-bad)
assert good == [171,234,325,345,354,411,431,434,480,495,499,579,607,662,702,745,757,814,818,888,900,920,998]

# Row = occupancy equation for one of three missing O_t-cosets.
A = []
for t in range(q):
    O = {evaluate(v,t) for v in S}
    assert len(O) == 64
    R = {x:min(x^o for o in O) for x in range(256)}
    for c in sorted(set(R.values())-{0}):
        A.append([int(R[evaluate(v,t)] == c) for v in good])
assert len(A)==48
n0 = [int(v in [234,325,431]) for v in good]
k = [0,2,0,0,2,-2,2,-2,2,0,0,-1,3,-2,0,-1,-1,-1,-1,-2,-1,3,0]
assert all(sum(a*b for a,b in zip(row,n0))==1 for row in A)
assert all(sum(a*b for a,b in zip(row,k))==0 for row in A)
# Exact row rank, no floating-point LP assumption.
R = [list(map(Fraction,row)) for row in A]
r = 0
for j in range(len(good)):
    p = next((i for i in range(r,len(R)) if R[i][j]),None)
    if p is None: continue
    R[r],R[p]=R[p],R[r]
    R[r]=[x/R[r][j] for x in R[r]]
    for i in range(r+1,len(R)):
        if R[i][j]:
            c=R[i][j]
            R[i]=[x-c*y for x,y in zip(R[i],R[r])]
    r+=1
assert r==22
# Thus every normalized count vector is n0+tau*k. At the zero
# coordinates 354 and 411 nonnegativity forces tau=0.
assert n0[good.index(354)]==n0[good.index(411)]==0
assert k[good.index(354)]==2 and k[good.index(411)]==-2

T = [v ^ s for v in (234,325,431) for s in S]
assert len(set(T))==192 and len({v//256 for v in T})==128
D = [1,16,49,209,97,145,33,161,241,177,113,129,81,225,33,17]
directions = [1+16*y for y in range(16)]+[16]
assert len({D[t] for t in range(16) if t not in (6,14)})==14
assert all(D[t] in directions for t in range(16))
holes=[];horizontal=0
for t in range(16):
    O={evaluate(v,t) for v in S}
    C=[evaluate(v,t) for v in T]
    assert len(C)==len(set(C))==192 and set(C)==set(range(256))-O
    if t in (6,14):
        holes.extend(a+256*t for a in O)
        assert all(not {a^sm(u,d) for u in range(16)} <= O
                   for a in O for d in directions)
    else:
        lines={frozenset(a^sm(u,D[t]) for u in range(16)) for a in O}
        assert len(lines)==4 and set().union(*lines)==O
        horizontal+=len(lines)
assert horizontal==56 and len(holes)==128
assert D[0]==1 and D[1]==16
assert 192+horizontal-(128+14)==106
print('PASS: 23 affine-good cosets; rank 22; unique complement; 192 transversals, 56 horizontals, 128 holes, 142 directions, excess 106')
