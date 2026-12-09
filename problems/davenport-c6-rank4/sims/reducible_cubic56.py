#!/usr/bin/env python3
"""Exact post-census elimination of the two h-orbits from linear_factor56.cpp.
Requires NumPy; all arithmetic is bounded integer mod 5 (no floating-point rank).
"""
from itertools import product, combinations
from collections import Counter, defaultdict
import numpy as np


def rref(mat):
    """Reduced echelon form of augmented mod-5 matrix; None iff inconsistent."""
    mat = np.asarray(mat, dtype=np.int16).copy() % 5
    row = 0
    piv = []
    for j in range(mat.shape[1] - 1):
        ix = np.flatnonzero(mat[row:, j])
        if len(ix):
            i = row + ix[0]
            mat[[row, i]] = mat[[i, row]]
            mat[row] = mat[row] * pow(int(mat[row, j]), -1, 5) % 5
            x = mat[:, j:j+1].copy()
            x[row] = 0
            mat = (mat - x * mat[row]) % 5
            piv.append(j)
            row += 1
            if row == mat.shape[0]:
                break
    return (None if np.any(mat[row:, -1]) else mat[:row]), piv


def rank(mat):
    return len(rref(np.column_stack([mat, np.zeros(len(mat), dtype=np.int16)]))[1])


def triple_system(h):
    dual = [sum(1 << j for j in range(12) if ((j+4) & w).bit_count() % 2)
            for w in range(16)]
    triples = defaultdict(list)
    for i, j, k in combinations(range(12), 3):
        m = (1 << i) | (1 << j) | (1 << k)
        triples[min(m ^ d for d in dual)].append((i, j, k))
    assert Counter(map(len, triples.values())) == {1: 28, 2: 72, 3: 16}
    pairs = list(combinations(range(12), 2))
    ix = {p: i for i, p in enumerate(pairs)}
    mat = np.zeros((116, 67), dtype=np.int16)
    for r, ts in enumerate(triples.values()):
        mat[r, -1] = 1
        for i, j, k in ts:
            mat[r, ix[j, k]] += h[i]
            mat[r, ix[i, k]] += h[j]
            mat[r, ix[i, j]] += h[k]
    R, piv = rref(mat)
    assert R is not None
    free = sorted(set(range(66)) - set(piv))
    assert len(free) <= 1
    for vals in product(range(5), repeat=len(free)):
        x = np.zeros(66, dtype=np.int16)
        x[free] = vals
        for r, i in enumerate(piv):
            x[i] = (R[r, -1] - np.dot(R[r, :66], x)) % 5
        assert np.all((mat[:, :66] @ x - 1) % 5 == 0)
        G = np.zeros((12, 12), dtype=np.int16)
        for (i, j), v in zip(pairs, x):
            G[i, j] = G[j, i] = v
        yield vals, G


def normal_form():
    h1 = [2] + [1]*11
    h2 = [3,3,2,2] + [1]*8
    G1 = list(triple_system(h1))
    G2 = list(triple_system(h2))
    assert len(G1) == 1 and len(G2) == 5
    I = [0,1,4,5,6]
    assert rank(G1[0][1][np.ix_(I, [2,7,8,9,11])]) == 5
    for (t,), G in G2:
        if t != 3:
            assert rank(G[np.ix_(I, [2,3,7,8,10])]) == 5
            continue
        # All rows are constant on the six duplicate groups off the diagonal.
        B6 = G[np.ix_(list(range(0,12,2)), list(range(1,12,2)))]
        assert B6.tolist() == [[4,3,4,4,4,4],[3,3,4,4,4,4],
                               [4,4,0,3,1,4],[4,4,3,0,4,1],
                               [4,4,1,4,0,3],[4,4,4,1,3,0]]
        for i in range(12):
            for j in range(12):
                if i != j:
                    assert G[i,j] == B6[i//2,j//2]
        hh = np.array(h2[::2], dtype=np.int16)
        for k in range(6):
            assert rank(np.vstack([np.delete(B6, k, axis=0), hh])) == 4
        # These ranks force equal labels in each duplicate group: difference
        # annihilates all other groups' bilinear covectors and h itself.
        B = B6[:4,:4]
        assert rank(B) == 4
        C = np.array([[1,0,0,0,0,0], [0,1,0,0,1,1],
                      [0,0,1,0,0,4], [0,0,0,1,4,0]], dtype=np.int16)
        assert np.array_equal(C.T @ B @ C % 5, B6)
        assert np.array_equal(hh[:4] @ C % 5, hh)
        # Singleton Fourier terms of H*G are exactly 1; q/2-H*G has zero
        # singleton coefficients, hence its linear term vanishes on the basis.
        assert np.all(G @ np.array(h2, dtype=np.int16) % 5 == 1)
        assert 2*int(np.trace(B6)) % 5 == 4
    print('two h-orbits: 1 + 5 exact completions; only t=3 survives rank <=4')
    return B, hh[:4]


def split_census(B, h):
    N = 625
    vec = np.array([[i//5**j % 5 for j in range(4)] for i in range(N)], dtype=np.int16)
    def enc(v):
        return int(sum(int(x) % 5 * 5**j for j,x in enumerate(v)))
    A = np.array([[enc(v+w) for w in vec] for v in vec], dtype=np.int16)
    M = np.array([[enc(k*v) for v in vec] for k in range(5)], dtype=np.int16)
    Y = [1,1,5,5,25,25,125,125,505,505,105,105]
    assert np.array_equal(vec[Y] @ h % 5, [3,3,2,2]+[1]*8)
    T = 0
    for y in Y:
        T = A[T,y]
    T = M[4,T]
    assert T == 23
    half = M[3,T]
    W = vec[A[:, M[4,half]]]
    q = (W @ h * (3*np.sum((W @ B)*W, axis=1)+2)) % 5
    q = q.astype(np.int16)
    F = set()
    maskS = []
    for m in range(4096):
        g = s = 0
        for j,y in enumerate(Y):
            if m >> j & 1:
                g ^= j+4
                s = A[s,y]
        if not g:
            maskS.append((m,s))
            assert q[M[4,s]] == (1 if m == 0 else 4 if m == 4095 else 0)
            if 0 < m < 4095:
                F.add(int(M[4,s]))
    assert len(maskS) == 256 and len(F) == 38 and np.count_nonzero(q) == 410
    E = np.array([e for e in product(range(5), repeat=3) if sum(e)<=4], dtype=np.int16)
    assert len(E) == 35
    W3 = np.array([[i//5**j % 5 for j in range(3)] for i in range(125)], dtype=np.int16)
    MON = (np.prod(W3[:,None,:].astype(np.int32)**E[None,:,:], axis=2) % 5).astype(np.int16)
    base = np.array(sorted({0,int(T)}|F), dtype=np.int16)
    req = (base == 0).astype(np.int16)
    # Negatives of sums of all singleton masks with XOR g+4.
    Sg = [np.array(sorted({int(M[4,A[s,M[1 if not(m>>g&1) else 4,Y[g]]]])
                           for m,s in maskS}), dtype=np.int16) for g in range(12)]
    assert list(map(len,Sg)) == [44,44,40,40,42,42,42,42,42,42,42,42]

    def prepare(a):
        v = vec[a]
        j = next(i for i in range(4) if v[i])
        t = vec[:,j] * pow(int(v[j]),-1,5) % 5
        w = (vec-t[:,None]*v[None,:]) % 5
        wi = np.sum(w[:,[k for k in range(4) if k!=j]]*(5**np.arange(3))[None,:],axis=1).astype(np.int16)
        wv = A[np.arange(N),M[(-t)%5,a]]
        # Any q_i with q_i(s)-q_i(s-a)=q(s) is this primitive plus h0(w).
        prim = np.zeros(N,dtype=np.int16)
        for k in range(1,5):
            prim += (t>=k)*q[A[wv,M[k,a]]]
        prim %= 5
        assert np.array_equal((prim-prim[A[:,M[4,a]]])%5,q)
        # h0(w) is an arbitrary polynomial of degree <=4 in 3 coordinates.
        # All original masks with neither endpoint, and even complement symmetry.
        sref=A[A[T,M[4,a]],M[4,np.arange(N)]]
        mat=np.vstack([np.column_stack([MON[wi[base]],(req-prim[base])%5]),
                       np.column_stack([(MON[wi]-MON[wi[sref]])%5,(prim[sref]-prim)%5])])
        R,piv=rref(mat)
        if R is None:
            return None
        free=[i for i in range(35) if i not in piv]
        const=(prim+MON[wi][:,piv]@R[:,-1])%5
        lin=(MON[wi][:,free]-MON[wi][:,piv]@R[:,free])%5
        return const,lin,free,wi

    survivors=[]; counts=Counter()
    for a in range(1,N):
        o=prepare(a)
        if o is not None:
            const,lin,free,wi=o
            counts[len(free)]+=1
            survivors.append((a,const,lin,free,wi))
    assert len(survivors)==223
    print('base systems:',len(survivors),'nullity distribution',dict(sorted(counts.items())))
    splits=[]; tests=direct=0
    for a,const,lin,free,wi in survivors:
        for g in range(12):
            tg=Sg[g]
            ix=A[tg[None,:],M[4,np.arange(N)][:,None]]
            # Equal quotient points have equal h0; if constants differ, reject.
            pairs=[];wfirst={}
            for i,s0 in enumerate(tg):
                k=int(wi[s0])
                if k in wfirst:
                    pairs.append((wfirst[k],i))
                else:
                    wfirst[k]=i
            valid=np.ones(N,dtype=bool)
            for i,j in pairs:
                valid &= const[ix[:,i]]==const[ix[:,j]]
            tests+=N;direct+=int(np.sum(valid))
            for u in np.flatnonzero(valid):
                v=int(A[a,M[4,u]])
                # Both one-endpoint mask families must vanish literally.
                ii=np.concatenate([ix[u],ix[v]])
                mat=np.column_stack([lin[ii],(-const[ii])%5])
                R,piv=rref(mat)
                if R is not None:
                    splits.append((a,g,int(u),v,len(free)-len(piv)))
    expected=sorted((int(A[y,y]),g,y,y) for g,y in enumerate(Y))
    assert sorted((a,g,u,v) for a,g,u,v,_ in splits)==expected
    print('split tests',tests,'after equal-fiber rejection',direct,'surviving',len(splits))
    print('splits',splits)
    # Each nonisotropic singleton direction allows <=1 pair; each isotropic
    # one allows <=2 by the nonzero double contraction of h*B.
    labels=vec[Y[::2]]
    cube=np.sum((labels@B)*labels,axis=1)%5
    assert cube.tolist()==[4,3,0,0,0,0]
    assert np.all(labels@h%5!=0)
    for y in labels:
        assert np.any((2*(y@h)*(y@B)+((y@B@y)%5)*h)%5)
    assert sum(1 if c else 2 for c in cube)==10<13
    print('capacity contradiction: at most 10 of the required 13 pairs')


if __name__=='__main__':
    split_census(*normal_form())
