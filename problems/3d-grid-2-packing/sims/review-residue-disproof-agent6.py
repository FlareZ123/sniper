rows = [
    (1, 3, 2, 0), (2, 1, 3, 0), (3, 2, 1, 2),
    (4, 5, 1, 2), (5, 1, 4, 3), (6, 4, 2, 0),
]

for a, b, n, t in rows:
    count = sum((x + 2*y + 3*z) % 7 == t
                for x in range(a) for y in range(b) for z in range(n))
    ceiling = (a*b*n + 6) // 7
    assert count == ceiling + 1, (a, b, n, t, count, ceiling)
    print(f"PASS residual {a}x{b}x{n}: color {t}, count {count}, ceil {ceiling}")

for dx in range(-2, 3):
    for dy in range(-2, 3):
        for dz in range(-2, 3):
            norm = abs(dx) + abs(dy) + abs(dz)
            if 1 <= norm <= 2:
                assert (dx + 2*dy + 3*dz) % 7 != 0, (dx, dy, dz)
print("PASS all nonzero displacement vectors of L1 norm <= 2")

for a, b, n, t in rows:
    for u, v, w in ((0,0,0), (1,0,0), (0,1,0), (0,0,1), (2,3,1)):
        A, B, N = a + 7*w, b + 7*u, n + 7*v
        counts = [0]*7
        for x in range(A):
            for y in range(B):
                for z in range(N):
                    counts[(x + 2*y + 3*z) % 7] += 1
        residual = sum((x + 2*y + 3*z) % 7 == t
                       for x in range(a) for y in range(b) for z in range(n))
        assert counts[t] == (A*B*N - a*b*n)//7 + residual, (a,b,n,t,u,v,w)
print("PASS full-block lift in all tested dimensions")
