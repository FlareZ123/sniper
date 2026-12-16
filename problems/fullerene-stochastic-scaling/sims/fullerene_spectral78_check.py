#!/usr/bin/env python3
"""Finite numerical normalization/pairing check on subdivided icosahedral fullerenes.

Requires NumPy/SciPy. Generates exact integer combinatorics (no metric tolerance
for gluing); eigensolvers are numerical. This is not a random fullerene sampler
or a proof of spectral convergence. Run: python fullerene_spectral78_check.py.
"""
import argparse
from collections import Counter, defaultdict
import json
from math import sqrt
import numpy as np
from scipy.spatial import ConvexHull
from scipy.sparse import coo_matrix, bmat, csr_matrix
from scipy.sparse.linalg import eigsh


def ico_faces():
    p = (1 + sqrt(5)) / 2
    points = []
    for a in [-1, 1]:
        for b in [-p, p]:
            points.extend([(0, a, b), (a, b, 0), (b, 0, a)])
    faces = [tuple(sorted(map(int, row))) for row in ConvexHull(points).simplices]
    assert len(set(faces)) == 20
    return sorted(faces)


def fullerene(q):
    # Vertex key is sparse barycentric integer weights on original vertices.
    # Shared sides match exactly even when the two face orders are different.
    ids = {}
    tris = []
    def vertex(face, i, j):
        key = tuple((v, w) for v, w in zip(face, [q-i-j, i, j]) if w)
        return ids.setdefault(key, len(ids))
    for f in ico_faces():
        for i in range(q):
            for j in range(q-i):
                v = lambda a, b: vertex(f, a, b)
                tris.append((v(i,j),v(i+1,j),v(i,j+1)))
                if i+j <= q-2:
                    tris.append((v(i+1,j),v(i+1,j+1),v(i,j+1)))
    nfaces = len(tris)
    assert nfaces == 20*q*q
    edge_faces = defaultdict(list)
    degree = Counter()
    for i, t in enumerate(tris):
        degree.update(t)
        for j in range(3):
            edge_faces[tuple(sorted((t[j],t[(j+1)%3])))].append(i)
    assert len(ids)-len(edge_faces)+nfaces == 2
    assert Counter(degree.values()) == Counter({5:12,6:len(ids)-12})
    rows, cols = [], []
    for fs in edge_faces.values():
        assert len(fs) == 2 and fs[0] != fs[1]
        a,b = fs
        rows += [a,b]
        cols += [b,a]
    P = coo_matrix((np.full(len(rows),1/3),(rows,cols)),shape=(nfaces,nfaces)).tocsr()
    assert np.all(np.diff(P.indptr) == 3)
    assert np.max(np.abs(np.asarray(P.sum(axis=1)).ravel()-1)) < 1e-14
    return P


def eigvals(P,k,which):
    # Deterministic initial vector, no symmetry restriction.
    v = np.random.default_rng(20261211).normal(size=P.shape[0])
    if P.shape[0] <= 700:
        vals = np.linalg.eigvalsh(P.toarray())
        return vals[-k:] if which == 'LA' else vals[:k]
    # Shift-invert outside the spectrum, with a large Krylov space.
    # Small-K ordinary Lanczos can miss multiplicities on symmetric meshes.
    sigma = 1.00001 if which == 'LA' else -1.00001
    return np.sort(eigsh(P,k=k,sigma=sigma,which='LM',return_eigenvectors=False,v0=v,ncv=min(P.shape[0],max(80,6*k+20)),tol=2e-10))


def check(q,k):
    P = fullerene(q)
    N = P.shape[0]
    n = N//2
    plus = n*(1-eigvals(P,k,'LA')[::-1])
    minus = n*(1+eigvals(P,k,'SA'))
    # Explicit graph double cover; its top spectrum is the merged two edges.
    Z = csr_matrix(P.shape)
    Q = bmat([[Z,P],[P,Z]],format='csr')
    cov = n*(1-eigvals(Q,k,'LA')[::-1])
    merged = np.sort(np.r_[plus,minus])[:k]
    assert np.max(np.abs(cov-merged)) < 5e-6 * max(1,n/100)
    # Exact parity support and lifted kernel density on a small example.
    if N <= 100:
        d = P.toarray()
        dq = Q.toarray()
        for m in range(1,7):
            pp = np.linalg.matrix_power(d,m)
            qq = np.linalg.matrix_power(dq,m)
            allowed = qq[:N,m%2*N:(m%2+1)*N]
            forbidden = qq[:N,(1-m%2)*N:(2-m%2)*N]
            assert np.max(np.abs(pp-allowed)) < 1e-14
            assert np.max(np.abs(forbidden)) < 1e-14
            avg_l2 = np.sum((N*pp-1)**2)/N**2
            assert abs(avg_l2 - (np.trace(pp @ pp)-1)) < 1e-12
    return dict(q=q,N=N,n=n,positive_edge=plus.tolist(),negative_edge=minus.tolist(),cover_edge=cov.tolist(),pairing_max_error=float(np.max(np.abs(cov-merged))))

if __name__ == '__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--q',nargs='+',type=int,default=[1,2,4,8,12,16,24])
    parser.add_argument('--k',type=int,default=5)
    args=parser.parse_args()
    for q in args.q:
        print(json.dumps(check(q,args.k)),flush=True)
