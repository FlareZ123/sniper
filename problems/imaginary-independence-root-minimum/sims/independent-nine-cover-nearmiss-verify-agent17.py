from math import comb
MASKS = [127, 123, 92, 127, 439, 447, 87, 507, 103, 102, 253, 242, 287, 127, 127]
N, M = 9, 15
poly = [0] * 16
slacks = []
for S in range(1 << N):
    s = S.bit_count()
    u = sum(bool(A & S) for A in MASKS)
    if S:
        slacks.append(u - s)
    for k in range(s, 16):
        if k - s <= M - u:
            poly[k] += comb(M - u, k - s)
q = []
for k, a in enumerate(poly):
    q.append(a - (3 * q[k-2] if k >= 2 else 0) - (q[k-4] if k >= 4 else 0))
row_degrees = [sum((A >> i) & 1 for A in MASKS) for i in range(N)]
col_degrees = [A.bit_count() for A in MASKS]
assert sum(row_degrees) == sum(col_degrees) == 93
assert min(row_degrees) == 4 and max(row_degrees) == 13
assert min(col_degrees) == 4 and max(col_degrees) == 8
assert min(slacks) == 3
assert poly == [1,24,183,713,1883,3787,5935,7269,6978,5252,3077,1378,456,105,15,1]
assert q == [1,24,180,641,1342,1840,1729,1108,449,88,1,6,4,-1,2,-2]
assert q[12:] == [4,-1,2,-2]
print("PASS: exact 9x15 graph; tau=9 by Hall; alpha=15; 93 edges")
print("independence polynomial:", poly)
print("quotient recurrence:", q)
print("tail L1:", sum(abs(v) for v in q[12:]))
print("C degrees:", row_degrees)
print("D degrees:", col_degrees)
