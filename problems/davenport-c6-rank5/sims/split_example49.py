#!/usr/bin/env python3
from collections import Counter
G=[3,5,7,8,10,12,14,16,17]
Y=[139]*7+[207]*2
A=[1,3,9,27,81,1,3,9,27]
splits=[(82,162),(84,162),(18,18),(81,189),(162,162),(82,162),(84,162),(18,18),(81,189)]
def add(x,y):
    return sum(((x//3**i+y//3**i)%3)*3**i for i in range(5))
def counts(seq):
    D=Counter({(0,0):1})
    for g,y in seq:
        D.update({(b^g,add(z,y)):c for (b,z),c in D.items()})
    return D
singletons=list(zip(G,Y))
D=counts(singletons+[(0,a) for a in A])
assert D[0,0]==2 and sum(D.values())==2**18
for i,(x,y) in enumerate(splits):
    assert add(x,y)==A[i]
    S=singletons+[(0,a) for j,a in enumerate(A) if i!=j]
    R=counts(S)
    assert R[16,add(x,x)]==R[16,add(y,y)]==0
    assert counts(S+[(16,x),(16,y)])[0,0]==2
print("compressed atom and all nine independent one-pair splits verified")
