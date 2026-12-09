from itertools import product
from pathlib import Path
import sys
S=[x for x in product(range(7),repeat=3) if sum(t*t for t in x)%7==1]
assert len(S)==42
D=lambda x,y:sum(a*b for a,b in zip(x,y))%7
G=[(a,b,c) for a,b,c in product(S,repeat=3) if D(a,b)==D(a,c)==D(b,c)==0]
assert len(G)==672
lines=Path(sys.argv[1]).read_text().splitlines()
E={frozenset(tuple(map(int,t.split(','))) for t in l.split()) for l in lines if ',' in l}
assert len(E)==104 and all(len(a)==13 and a<=set(S) and (0,0,1) in a for a in E)
A=frozenset([(0,0,1),(0,1,0),(0,2,5),(0,5,5),(2,0,2),(2,0,5),(2,2,0),(2,3,3),(2,3,4),(2,4,3),(2,4,4),(2,5,0),(4,3,5)])
Z={(0,0,0)}
for a in A:
    T={tuple((x+y)%7 for x,y in zip(z,a)) for z in Z}
    assert (0,0,0) not in T
    Z|=T
assert len(Z)==343
O={frozenset(tuple(sum(x[j]*g[j][i] for j in range(3))%7 for i in range(3)) for x in A) for g in G}
assert len(O)==336 and E=={a for a in O if (0,0,1) in a}
print('group',len(G),'extremizers',len(O),'contain e',len(E),'PASS')
