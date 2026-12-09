#!/usr/bin/env python3
"""Exact 25-element witness to MO 513835. Standard library only."""
from collections import Counter
from itertools import combinations, product
from hashlib import sha256

ROWS = """4574334432747733723245533
5586256812611686226215185
7880804837008780707205780
4603854834648680506445583
3288212832221732722278183
3505151731001730706575183
4644214411641766766444113
4888874887688482786248184
3133331831141333803244183
2274211711121772707245115
7606206611606760706206100
4104204842021082704244180
7188111811611680806148183
7676777437706763706245173
3888336837688633766376683
3600206232020333206245233
7275777787778772555555555
2200206800000060555555555
3676266637646666555555555
2224254222221232555555555
4104774444044474555555555
5555854845648565555555555
5175111111111162555555555
3888881881088783555555555
3503333435003333555555555""".splitlines()
N, A, M, STAR = 25, 16, 9, 5
T = [list(map(int, row)) for row in ROWS]
assert len(T) == N and all(len(row) == N for row in T)
assert set(z for row in T for z in row) == set(range(M))
assert all(T[i][j] == T[j][i] for i,j in product(range(N), repeat=2))
assert all(T[i][j] == STAR for i,j in product(range(A,N), repeat=2))
# Full operation: mu(i,j)=A+T[i][j]. The image-square collapse proves all medial identities.
H = [Counter(row) for row in T]
maxima = [(-1,None) for _ in range(3)]
for i,j in combinations(range(N),2):
    ca = Counter(T[i][:j]+T[i][j+1:])
    cb = Counter(T[j][:i]+T[j][i+1:])
    r = sum((ca&cb).values())
    assert r == sum((H[i]&H[j]).values())-1
    assert r < (N-1)//2, (i,j,r)
    typ = (i>=A)+(j>=A)
    if r > maxima[typ][0]:
        maxima[typ] = (r,(i,j))
assert [r for r,_ in maxima] == [11,11,11]
digest = sha256(bytes(z for row in T for z in row)).hexdigest()
assert digest == "9f382bc7ce53767d2eed14e7711803535ba13dd58a17cded971ec5031d30bae3"
print("PASS", N, N*(N-1)//2, maxima, digest)
