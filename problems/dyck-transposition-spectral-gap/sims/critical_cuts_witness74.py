"""Exact integer witness: local Dyck Hodge residual negative at four cuts."""
from itertools import accumulate

c = [2,2,1,0,2,1,0,2,1,0,0]
ell = len(c)
H = list(accumulate(k-1 for k in c))
cuts = [k+1 for k,h in enumerate(H) if h == 1]
assert H[-1] == 0 and min(H[:-1]) > 0 and cuts == [1,4,7,10]
s, u = [2,3,3,3], [3,3,3,2]
cells = [(i,j) for i in range(4) for j in range(i,4)]
v = [0,1,-1,-1,1,-1,-1,1,1,0]
value = dict(zip(cells,v))
q = 0
for i,j in cells:
    for a,b in cells:
        overlap = max(i,a) <= min(j,b)
        R = (ell-1)*((i,j)==(a,b)) + overlap*(s[a]-(i==a))*(u[b]-(j==b))
        q += s[i]*u[j]*value[i,j]*R*value[a,b]
assert q == -10, q
# Independent actual slot enumeration.
selected = {(k,h) for k,occ in enumerate(c) for h in range(occ)}
holes = {(k,h) for k,occ in enumerate(c) for h in range(occ,2)}
moves = []
for a in sorted(selected):
    for b in sorted(holes):
        if a >= b:
            continue
        cross = [i for i,k in enumerate(cuts) if a[0] < k <= b[0]]
        if cross:
            moves.append((a,b,set(cross),value[cross[0],cross[-1]]))
z = (ell-1)*sum(d*d for a,b,I,d in moves)
z += sum(d*e for a,b,I,d in moves for x,y,J,e in moves
         if a != x and b != y and I & J)
assert z == q == -10, (z,q)
print("PASS: critical cuts",cuts,"active moves",len(moves),"quadratic",q)
