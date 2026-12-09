from collections import Counter
from itertools import product
E = [(1,3),(2,2),(2,8),(2,10),(3,11),(4,4),(4,6),(5,1),
     (5,11),(5,13),(6,0),(6,6),(6,8),(8,2),(8,4),(9,9)]
def squarefree_suffix(s):
    return all(s[-2*d:-d] != s[-d:] for d in range(1,len(s)//2+1))
W=[()]
for _ in range(14):
    W=[w+(c,) for w in W for c in range(3) if squarefree_suffix(w+(c,))]
U=[w for w in W if w[:2]==(0,1)]
assert (len(W),len(U))==(456,76)
H=Counter(sum(u[i]==v[j] for i,j in E) for u in U for v in W)
assert H=={1:1024,2:2405,3:4066,4:5296,5:5982,6:5640,7:4566,
           8:2885,9:1553,10:861,11:305,12:67,13:6}
for l,(p,q,b) in zip((2,3,5,7,11,13),((1,1,1),(1,1,2),(1,3,0),(0,1,2),(0,1,4),(0,1,1))):
    F=[p,q]+[b+j*q-i*p for i,j in E]
    assert sum(x%l==0 for x in F)<=(0 if l==2 else 1)
print("PASS",len(U)*len(W),"word pairs; all six small-prime witnesses")
