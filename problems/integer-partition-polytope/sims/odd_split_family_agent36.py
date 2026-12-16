from math import gcd


def family(r):
    assert r >= 3 and r % 2 == 1
    k = r + 1
    E = [dict() for _ in range(k)]
    for i in range(1, k):
        E[0][i] = 2 if i == 1 else 1
    for i in range(1, k):
        if i == 1:
            E[i] = {j: (2 if j == 2 else 3) for j in range(k) if j != i}
        else:
            E[i][0] = 1
            E[i][1 + i % r] = 2 if i == r else 1
    Q = 2 ** (r - 2)
    a = 5 * Q - 1
    B = ((9 * r + 15) // 2) * Q + 1
    h = B - 3 * a
    w = [h, a] + [B - (B + a) // 2 ** (i - 1) for i in range(2, r)]
    w += [((6 * r + 10) * Q - 3 * r - 7) // 2]
    m = [1, 3] + [1] * (r - 1)
    c = [1, 2] + [1] * (r - 1)
    L = [[sum(E[i].values()) if i == j else -E[i].get(j, 0)
          for j in range(k)] for i in range(k)]
    assert all(row[1] % 2 == 0 for row in L)
    D = [[v // (2 if j == 1 else 1) for j, v in enumerate(row)] for row in L]
    assert len(set(w)) == k and min(w) > 0 and 2*a not in w
    assert gcd(*w) == gcd(a, (9*r+25)//2)
    assert all(sum(w[i] * D[i][j] for i in range(k)) == 0 for j in range(k))
    assert all(sum(row[j] * c[j] for j in range(k)) == 0 for row in D)
    N = sum(u*v for u,v in zip(w,m))
    assert N == (r+2)*h
    Y = [tuple(m[i] + D[i][j] for i in range(k)) for j in range(k)]
    assert len(set(Y)) == k and tuple(m) not in Y and min(map(min,Y)) >= 0
    return w, m, c, N, Y


def count(w, N):
    dp = [1] + [0]*N
    for a in w:
        for n in range(a, N+1):
            dp[n] += dp[n-a]
    return dp[-1]


def lift(y, p, h):
    z = list(y)
    z[1] -= p*h
    z.append(h)
    assert min(z) >= 0
    return tuple(z)


def check(r, enumerate_fiber=True):
    w, m, c, N, Y = family(r)
    C = sum(c)
    caps = [y[1]//2 for y in Y]
    assert C % 2 == 1 and caps[1]*2 >= C and all(cap == 0 for j,cap in enumerate(caps) if j != 1)
    heights = {0}
    for cj, cap in zip(c,caps):
        heights = {u+cj*h for u in heights for h in range(cap+1)}
    assert C not in heights
    a, b = C//2, (C+1)//2
    newY = [lift(y,2,0) for j,y in enumerate(Y) if j != 1]
    newY += [lift(Y[1],2,a), lift(Y[1],2,b)]
    neww = w+[2*w[1]]
    assert len(set(newY)) == r+2
    assert all(sum(y[i] for y in newY)==C for i in range(len(neww)))
    assert all(sum(u*v for u,v in zip(neww,y))==N for y in newY)
    g = gcd(*w)
    if enumerate_fiber:
        assert g == 1
        npoints = count(w,N)
        assert npoints == r+2, (r,npoints)
        print(f'r={r} old-index={r+1} new-index={r+2} N={N} old-fiber={npoints}', flush=True)
    return g


if __name__ == '__main__':
    for r in (3,5,7,9,11):
        check(r)
    for r in range(3,202,2):
        check(r,False)
    print('100 distinct odd parameters plus five exact fiber counts')
    w,m,c,N,Y=family(29)
    g=gcd(*w)
    z=[5,25,-1,0,-1,0,0,1,-1,1,-1,0,0,0,-1,0,-1,0,0,1,-1,1,-1,0,0,0,-1,0,-1,0]
    assert g==13 and len(z)==len(w)
    assert sum(u*v for u,v in zip(w,z))==0
    extra=tuple(a+b for a,b in zip(m,z))
    assert min(extra)>=0 and extra!=tuple(m) and extra not in Y
    print('r=29 g=13 extra nonclean point verified; reduced total',N//g)
