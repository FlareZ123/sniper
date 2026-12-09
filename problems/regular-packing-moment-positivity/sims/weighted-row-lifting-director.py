"""Exact finite regression for weighted-row-lifting-director.md."""
from fractions import Fraction as F

def det(M):
    M = [list(map(F, r)) for r in M]
    d = F(1)
    n = len(M)
    for i in range(n):
        if M[i][i] == 0:
            j = next((j for j in range(i+1, n) if M[j][i]), None)
            if j is None:
                return F(0)
            M[i], M[j] = M[j], M[i]
            d = -d
        p = M[i][i]
        d *= p
        for j in range(i+1, n):
            c = M[j][i] / p
            for k in range(i+1, n):
                M[j][k] -= c * M[i][k]
            M[j][i] = 0
    return d

def main():
    checks = 0
    for c in [F(-1), F(-1, 2), F(0), F(1, 2), F(1)]:
        a = [[F(1)]]
        for n in range(1, 14):
            r = []
            for k in range(n+1):
                r.append((r[-1] if k else F(0)) + (2*n+k+c)*(a[-1][k] if k<n else F(0)))
            a.append(r)
        weights = [lambda k, q=q: q**k for q in (F(0), F(1,5), F(1,2), F(1))]
        weights += [lambda k: F(1,k+1), lambda k: F(1,(k+1)**2)]
        for w in weights:
            m = [sum(v*w(k) for k,v in enumerate(row)) for row in a]
            for size in range(1,8):
                for shift in (0,1):
                    assert det([[m[i+j+shift] for j in range(size)] for i in range(size)]) > 0
                    checks += 1
    assert checks == 420
    print("Passed", checks, "exact leading Hankel determinants.")

if __name__ == "__main__":
    main()
