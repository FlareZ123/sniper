"""Exact independent finite certificate for A62 and A109, no dependencies."""
B = [1656,1926,6246,6552,27808,29504,43532,46098,49364,49450,73930,74036,
84498,87052,101696,103072,140357,151683,165937,197385,272643,279077,
296073,331857,395968,398624,417816,491526,533137,542793,561413,590883,
655532,655698,706048,735232,789524,791050,827488,868736,1060905,1066257,
1081923,1116293,1182730,1184276,1220992,1261664,1310898,1311052,
1366016,1385984,1575712,1578176,1597446,1671192]
n = len(B)
assert n == 56 and len(set(B)) == n and all(B)
N = [sum(1<<j for j in range(n) if i!=j and not (B[i]&B[j])) for i in range(n)]
C = [N[i] | (1<<i) for i in range(n)]
assert all(x.bit_count()==10 for x in N)
for i in range(n):
    for j in range(n):
        assert bool(N[i]>>j&1) == bool(N[j]>>i&1)
        assert (C[i]&C[j]).bit_count()==(11 if i==j else 2)
        if i!=j:
            assert (N[i]&N[j]).bit_count()==(0 if N[i]>>j&1 else 2)
M=[(0,54),(1,55),(2,51),(3,47),(4,49),(5,48),(6,53),(7,19),(8,44),(9,45),
(10,52),(11,42),(12,46),(13,38),(14,40),(15,41),(16,39),(17,36),(18,37),
(20,34),(21,35),(22,33),(23,32),(24,31),(25,43),(26,30),(27,29),(28,50)]
assert len(M)==28 and sorted(v for e in M for v in e)==list(range(n))
assert all(N[i]>>j&1 for i,j in M)
U=[0,7,14,16,20,24,27,31,37,48,49,53]
W=[1,2,10,22,23,25,33,36,38,42,44,51]
assert len(U)==len(W)==12 and len(set(U+W))==24
assert all(not (N[i]>>j&1) for i in U for j in W)
for a in range(9,13):
    b=25-a
    assert 2*a*a-46*a+336-6*b<0
print("PASS: 56 vertices; 3136 closed-neighborhood pair checks; matching 28; residual 24; integer exclusion for 25.")
