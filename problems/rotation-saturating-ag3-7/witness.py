from itertools import combinations,product
S={tuple(map(int,s)) for s in '000 111 001 010 100 036 360 603 112 121 211 256 562 625'.split()}
assert len(S)==14 and {(b,c,a) for a,b,c in S}==S
U={tuple((a[i]+t*(b[i]-a[i]))%7 for i in range(3)) for a,b in combinations(S,2) for t in range(7)}
assert U==set(product(range(7),repeat=3))
print(len(U))
