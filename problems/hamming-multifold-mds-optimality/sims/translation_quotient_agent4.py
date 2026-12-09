"""Exact stdlib checks for the 68-word witness and quotient identities."""
from collections import Counter
W = [2, 3, 8, 10, 20, 23, 29, 31, 32, 34, 40, 41, 53, 55, 61, 62, 65, 67, 69, 70, 79, 80, 84, 86, 90, 91, 101, 105, 107, 108, 111, 112, 113, 122, 124, 126, 134, 137, 141, 142, 146, 147, 155, 158, 163, 164, 167, 172, 177, 180, 184, 185, 196, 200, 204, 207, 208, 209, 217, 221, 226, 229, 230, 238, 243, 247, 250, 251]
R = [8,20,32,40,80,84,108,112,124,164,172,180,184,196,200,204,208]

def digits(x, q=4):
    return tuple(x//q**i%q for i in range(4))

def rep(x):
    a,b,c,d = digits(x)
    return 4*((b-a)%4)+16*((c-a)%4)+64*d

assert sorted(W)==[x for x in range(256) if rep(x) in R]
assert len(set(W)) == len(W) == 68
hist = Counter(sum(sum(a!=b for a,b in zip(digits(x),digits(y)))<=1
                   for y in W) for x in range(256))
assert [hist[i] for i in range(5)] == [4,0,28,68,156]
assert max(hist)==4
for q in range(4,9):
    cells = [(u,v) for u in range(q) for v in range(q)]
    def lines(x):
        u,v=x
        return u,v,(v-u)%q
    N = {x:{y for y in cells if y!=x and any(a==b for a,b in zip(lines(x),lines(y)))}
         for x in cells}
    for x in cells:
        assert len(N[x])==3*(q-1)
        for y in cells:
            assert len(N[x]&N[y]) == ((q-6)*(y in N[x])+3*(q-3)*(x==y)+6)
    for k in range(3):
        for j in range(q):
            L={x for x in cells if lines(x)[k]==j}
            assert all(len(N[x]&L)==(q-1 if x in L else 2) for x in cells)
print("PASS: 68 distinct words, all 256 balls, histogram", dict(sorted(hist.items())))
print("PASS: cyclic Latin-square graph identities q=4,...,8")
