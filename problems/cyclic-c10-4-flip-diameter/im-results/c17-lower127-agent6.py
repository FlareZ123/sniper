"""Discover and exactly check an integer lower-127 cochain for C(17,4)."""
from itertools import combinations
from math import comb
import json
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix, vstack

N,K,D=17,78,1000
A_TEXT="02b 02c 03a 03b 03c 049 04a 04b 058 059 05a 068 069 06a 139 13a 13b 148 149 14a 158 159 168 1cg 1dg 1eg 246 248 249 258 268 2cg 2dg 2eg 368 3bg 3cg 3dg 3eg 468 4af 4ag 4bf 4bg 4ce 4cf 4cg 4df 4dg 4eg 5af 5ag 5bf 5ce 5cf 68g 69g 6af 6ag 6bf 6ce 6cf 79b 79c 79d 79e 79f 79g 7ac 7ae 7af 7ag 7bf 7ce 7cf 9ce ace acf"
B_TEXT="025 026 035 07f 08e 08f 09e 09f 0ad 0ae 0af 0bd 0be 0bf 135 16e 16f 16g 17e 17f 17g 18d 18e 18f 19d 19e 1ac 1ad 1ae 1bd 25f 25g 26d 26e 26f 26g 27d 27e 28d 28e 29b 29c 29d 2ac 2ad 357 35d 35e 35f 35g 36d 36e 36f 37d 38b 38c 38d 39b 39c 39d 47b 47c 47d 48b 48c 48d 49b 57b 57c 57d 58a 58b 59b 68a 68b bdf bdg beg"
def decode(text):return {tuple(int(c,17) for c in t) for t in text.split()}
def sep(t):return min(t[1]-t[0],t[2]-t[1],N+t[0]-t[2])>=2
def inter(a,b):return a[0]<b[0]<a[1]<b[1]<a[2]<b[2] or b[0]<a[0]<b[1]<a[1]<b[2]<a[2]
a,b=decode(A_TEXT),decode(B_TEXT)
for T in (a,b):
    assert len(T)==K and all(sep(t) for t in T)
    assert not any(inter(x,y) for x,y in combinations(T,2))
assert not a&b
assert max(sum(v in t for t in a|b) for v in range(N))==28
gauge=list(combinations(range(1,N),5))
idx={t:i for i,t in enumerate(gauge)}
rows,cols,data=[],[],[]
for r,c in enumerate(combinations(range(N),6)):
    for j in range(6):
        face=c[:j]+c[j+1:]
        if face in idx:
            rows.append(r);cols.append(idx[face]);data.append((-1)**j)
mat=csr_matrix((data,(rows,cols)),shape=(comb(N,6),len(gauge)),dtype=np.int64)
def chain(T):
    return np.array([all(not sep(t) or t in T for t in combinations(s,3)) for s in gauge],dtype=np.int64)
q=chain(b)-chain(a)
M=vstack([mat,-mat]).tocsr()
sol=linprog(-q,A_ub=M,b_ub=np.ones(M.shape[0]),bounds=(-1,1),method="highs-ipm")
assert sol.success,sol.message
v=np.rint(sol.x*(D-3)).astype(np.int64)
# All proof checks are integer; the optimizer only generates data.
z=dict(zip(gauge,map(int,v),strict=True))
def weight(s):return z.get(s,0)
deltas=[sum((-1)**i*weight(s[:i]+s[i+1:]) for i in range(6)) for s in combinations(range(N),6)]
assert len(deltas)==12376 and max(map(abs,deltas))<=D
def potential(T):
    cells=[s for s in combinations(range(N),5) if all(not sep(t) or t in T for t in combinations(s,3))]
    assert len(cells)==comb(N-3,2)
    return sum(map(weight,cells))
p=potential(b)-potential(a)
assert p>126*D and p==int(q@v)
print(json.dumps({"denominator":D,"difference":p,"max_abs_circuit":max(map(abs,deltas)),"coefficients":list(map(int,v))}))
