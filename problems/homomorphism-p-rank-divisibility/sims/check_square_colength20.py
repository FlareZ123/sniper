"""Exact modular matrix diagnostics for the square-presentation spectrum."""
import numpy as np


def modrank(a, p):
    a = np.array(a, dtype=np.int64, copy=True) % p
    n, m = a.shape
    r = 0
    for j in range(m):
        inds = np.flatnonzero(a[r:, j])
        if not len(inds):
            continue
        k = r + int(inds[0])
        if k != r:
            a[[k, r]] = a[[r, k]]
        a[r, j:] = a[r, j:] * pow(int(a[r, j]), -1, p) % p
        if r + 1 < n:
            a[r+1:, j:] = (a[r+1:, j:] - a[r+1:, j, None] * a[r, None, j:]) % p
        r += 1
        if r == n:
            break
    return r


def multmat(poly, p):
    a = np.zeros((p*p, p*p), dtype=np.int64)
    for x, y in np.argwhere(poly % p):
        for u in range(p-int(x)):
            for v in range(p-int(y)):
                a[(u+x)*p+v+y, u*p+v] = poly[x, y] % p
    return a


def colength(L, p):
    s = L.shape[0]
    A = np.block([[multmat(L[i, j], p) for j in range(s)] for i in range(s)])
    return s*p*p-modrank(A, p)


def main():
    rng = np.random.default_rng(20261209)
    count = 0
    for p in (3, 5, 7, 11):
        for s in (1, 2, 3):
            for typ in ("regular", "singular", "high"):
                vals = []
                for _ in range(20):
                    L = rng.integers(p, size=(s,s,p,p), dtype=np.int64)
                    L[:,:,0,0] = 0
                    if typ == "regular":
                        L[:,:,1,0] = np.eye(s, dtype=np.int64)
                    elif typ == "singular":
                        L[:,:,1,0] = 0
                        L[:,:,0,1] = 0
                        if s == 2:
                            L[0,0,1,0] = 1
                            L[1,0,0,1] = 1
                        if s == 3:
                            L[0,1,1,0] = 1
                            L[0,2,0,1] = 1
                            L[1,0,1,0] = 1
                            L[2,0,0,1] = 1
                    else:
                        L[:,:,1,0] = 0
                        L[:,:,0,1] = 0
                        if s == 2:
                            L[0,0,1,0] = 1
                            L[1,0,0,1] = 1
                            L[:,1,2,0] = [1,0]
                            L[:,1,1,1] = [1,1]
                            L[:,1,0,2] = [0,1]
                    b = colength(L, p)
                    vals.append(b)
                    if b < p*p and b < 4*p-4:
                        assert b in {p,2*p-1,2*p,3*p-2,3*p-1,3*p}
                    if typ == "regular":
                        assert b == s*p
                    if typ == "singular" and s == 3:
                        assert b >= 4*p-3
                    if typ == "high" and s == 2:
                        assert b >= 4*p-4
                    count += 1
                print(p, s, typ, sorted(set(vals)))
    assert count == 720
    print("PASS", count)


if __name__ == "__main__":
    main()
