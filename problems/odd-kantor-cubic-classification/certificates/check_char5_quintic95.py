#!/usr/bin/env python3
"""Independent exact census of monic quartic/quintic zero-constant PPs over F25.
Use F5[a]/(a^2-2); 2 is nonsquare in F5. Every coefficient tuple is checked.
This diagnoses the classical line classification at the smallest claimed field;
it is not the proof over all extensions.
"""
from itertools import product
q=25

def add(x,y):
    return (x%5+y%5)%5+5*((x//5+y//5)%5)
def neg(x):
    return (-x%5)%5+5*((-(x//5))%5)
def mul(x,y):
    a,b=x%5,x//5;c,d=y%5,y//5
    return (a*c+2*b*d)%5+5*((a*d+b*c)%5)
A=[[add(x,y) for y in range(q)] for x in range(q)]
M=[[mul(x,y) for y in range(q)] for x in range(q)]
def power(x,j):
    r=1
    for _ in range(j):r=M[r][x]
    return r
P=[[power(x,j) for x in range(q)] for j in range(6)]
# Monic, constant zero: each nonzero input must give a new nonzero output.
# Horner is independent of the predicted coefficient identity.
def ispp(cs):
    seen=1
    for x in range(1,q):
        y=1
        for c in cs:y=A[M[y][x]][c]
        bit=1<<y
        if seen&bit:return False
        seen|=bit
    return seen==(1<<q)-1
fourth={P[4][x] for x in range(1,q)}
square={P[2][x] for x in range(q)}
linear={(0,0,0,e) for e in range(q) if neg(e) not in fourth}
translated=set()
for w in range(q):
    if w in square:continue
    for b in range(q):
        c=neg(M[2][w]);d=neg(M[1][M[w][b]]) # -6 = -1 in F5
        e=A[M[w][w]][neg(M[w][M[b][b]])]
        translated.add((0,c,d,e))
expect=linear|translated
assert len(linear)==19 and len(translated)==300 and len(expect)==319
actual=set()
for B,C,D,E in product(range(q),repeat=4):
    if ispp((B,C,D,E,0)):
        actual.add((B,C,D,E))
        assert B==0
        assert A[A[P[3][C]][M[C][E]]][neg(M[2][P[2][D]])]==0
assert actual==expect,(actual-expect,expect-actual)
quartics=[(B,C,D) for B,C,D in product(range(q),repeat=3) if ispp((B,C,D,0))]
assert not quartics
print(f'F25: {q**4} monic quintic tuples; {len(actual)} PPs = {len(linear)} additive + {len(translated)} translated; {q**3} quartic tuples, no PPs. PASS.')
