"""Discover and exactly check an integer lower-150 cochain for C(18,4)."""
from itertools import combinations
from math import comb
import json
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix, vstack

N,K,D=18,91,1000
A_TEXT="02f 02g 035 03f 05f 06e 06f 07c 07d 07e 07f 08b 08c 08d 08e 09b 09c 09d 135 136 13f 15f 16c 16d 16e 16f 17c 17d 17e 18b 18c 19b 26c 26d 26e 26f 27b 27c 28b 28c 29b 2fh 35c 35d 35e 35f 35h 36c 36d 36e 36f 379 37a 37b 37c 38a 38b 39b 3fh 46c 479 47a 47b 47c 4fh 579 57a 57b 57c 5fh 6fh 7eg 7eh 7fh 8dg 8dh 8eg 8eh 9bh 9cg 9ch 9dg 9dh 9eg ace acg ach adg aeg beg ceg"
B_TEXT="03a 049 04a 058 059 068 0dg 0eg 13a 13h 148 149 14a 158 159 168 1ah 1bh 1ch 1dg 1dh 1eg 246 247 248 249 24a 257 258 268 2ah 2bg 2bh 2cf 2cg 2ch 2df 2dg 2dh 2eg 3ah 3bg 3bh 3cf 3cg 3df 49g 49h 4ae 4af 4ag 4ah 4bd 4be 4bf 4bg 4bh 4cf 4cg 4df 58g 58h 59e 59f 59g 59h 5ae 5af 5ag 5bd 5be 68f 68g 68h 69e 69f 69g 6ad 6ae 6bd 6be 79e 79f 7ad 7ae 7bd 8ac 8ad 8ae 8bd bdf"
def decode(text):return {tuple(int(c,18) for c in t) for t in text.split()}
def sep(t):return min(t[1]-t[0],t[2]-t[1],N+t[0]-t[2])>=2
def inter(a,b):return a[0]<b[0]<a[1]<b[1]<a[2]<b[2] or b[0]<a[0]<b[1]<a[1]<b[2]<a[2]
a,b=decode(A_TEXT),decode(B_TEXT)
for T in (a,b):
    assert len(T)==K and all(sep(t) for t in T)
    assert not any(inter(x,y) for x,y in combinations(T,2))
assert not a&b
assert max(sum(v in t for t in a|b) for v in range(N))==31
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
assert len(deltas)==18564 and max(map(abs,deltas))<=D
def potential(T):
    cells=[s for s in combinations(range(N),5) if all(not sep(t) or t in T for t in combinations(s,3))]
    assert len(cells)==comb(N-3,2)
    return sum(map(weight,cells))
p=potential(b)-potential(a)
assert p>149*D and p==int(q@v)
print(json.dumps({"denominator":D,"difference":p,"max_abs_circuit":max(map(abs,deltas)),"coefficients":list(map(int,v))}))
