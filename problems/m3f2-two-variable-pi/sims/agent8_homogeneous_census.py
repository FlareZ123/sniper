"""Independent exact matrix identity census for M3(F2), Python 3 + NumPy.
Enumerate conjugacy classes in the first argument only. Each representative
is paired with all 512 possible second matrices. No random sampling.
"""
import numpy as np

I = np.eye(3, dtype=np.uint8)
# Column-major bit convention, independent of the original certificate.
M = ((np.arange(512, dtype=np.uint16)[:, None] >> np.arange(9)) & 1).astype(np.uint8).reshape(512, 3, 3).transpose(0, 2, 1)
weights = (1 << np.arange(9)).astype(np.uint16)
def encode(a):
    return (a.swapaxes(-1, -2).reshape(-1, 9) @ weights).astype(int)

def mm(a, b):
    return (a @ b) & 1

# Exhaustively compute GL3(F2) and inverses using direct matrix products.
left, right = np.where(np.all(mm(M[:, None], M[None, :]) == I, axis=(-2, -1)))
assert len(left) == len(set(left)) == 168
G, H = M[left], M[right]
assert np.all(mm(H, G) == I)
unseen = set(range(512))
reps, sizes = [], []
while unseen:
    r = min(unseen)
    orbit = set(encode(mm(mm(G, M[r]), H)))
    assert r in orbit and orbit <= unseen
    reps.append(r)
    sizes.append(len(orbit))
    unseen -= orbit
assert sum(sizes) == 512
print('conjugacy representatives:', reps, 'orbit sizes:', sizes, flush=True)

A = np.repeat(M[reps], 512, axis=0)
B = np.tile(M, (len(reps), 1, 1))
N = len(A)
P = np.broadcast_to(I, (N, 1, 3, 3)).copy()

def gf2_rank_and_kernel(columns):
    """Eliminate entire binary evaluation columns with exact Python XOR."""
    pivots, kernel = {}, []
    for i, column in enumerate(columns):
        v = int.from_bytes(np.packbits(column, bitorder='little').tobytes(),'little')
        c = 1 << i
        while v:
            j = v.bit_length() - 1
            if j not in pivots:
                pivots[j] = (v, c)
                break
            w, u = pivots[j]
            v ^= w
            c ^= u
        else:
            kernel.append(c)
    assert len(pivots) + len(kernel) == len(columns)
    return len(pivots), kernel

def support(c, d):
    return {format(i, f'0{d}b').translate(str.maketrans('01', 'XY')) for i in range(1 << d) if c >> i & 1}

def mul(a, b):
    c = set()
    for x in a:
        for y in b:
            c.symmetric_difference_update({x+y})
    return c

def add(*a):
    c = set()
    for b in a:
        c.symmetric_difference_update(b)
    return c

def comm(a,b):
    return add(mul(a,b),mul(b,a))

from itertools import permutations
C = [comm({'X'*j}, {'Y'}) for j in range(1,4)]
S = add(*(mul(mul(C[i], C[j]), C[k]) for i,j,k in permutations(range(3))))
assert S and {len(w) for w in S} == {9}

expected_h = [1,2,4,8,16,32,64,128,256,502]
expected_f = [1,3,7,15,31,63,127,252,487,906]
all_columns = []
for d in range(10):
    Z = P.transpose(1,0,2,3).reshape(1 << d, 9*N)
    all_columns.append(Z)
    rh, kh = gf2_rank_and_kernel(Z)
    rf, kf = gf2_rank_and_kernel(np.concatenate(all_columns))
    print(f'degree {d}: homogeneous rank {rh}, nullity {len(kh)}; filtered rank {rf}, nullity {len(kf)}', flush=True)
    assert rh == expected_h[d] and rf == expected_f[d]
    if d == 9:
        v = np.zeros(9*N,dtype=np.uint8)
        for w in S:
            v ^= Z[int(w.translate(str.maketrans('XY','01')),2)]
        assert not v.any()
        print('s3([X,Y],[X^2,Y],[X^3,Y]) support:', sorted(S))
        print('homogeneous kernel support sizes:', [len(support(c,d)) for c in kh])
        break
    P = np.stack([mm(P,A[:,None]),mm(P,B[:,None])],axis=2).reshape(N,1<<(d+1),3,3)
