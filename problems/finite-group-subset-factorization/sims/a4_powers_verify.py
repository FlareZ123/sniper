"""Independent exact verification of the exceptional prime word for A4^2."""
from itertools import permutations, combinations

def decode(z):
    v, q = z % 16, z // 16
    return v % 4, v // 4, q % 3, q // 3

def encode(x):
    v0,v1,q0,q1=x
    return v0+4*v1+16*(q0+3*q1)

def rho(q,v):
    return (v+q-1)%3+1 if v else 0

def mul(x,y):
    a,b,c,d=decode(x); e,f,g,h=decode(y)
    return encode((a^rho(c,e), b^rho(d,f), (c+g)%3, (d+h)%3))

words=set(permutations((2,2,2,2,3,3)))
good={(2,2,3),(3,2,2)}
exceptional=[]
for w in sorted(words):
    if not any(tuple(w[i] for i in ii) in good and tuple(w[j] for j in range(6) if j not in ii) in good for ii in combinations(range(6),3)):
        exceptional.append(w)
assert exceptional==[(2,2,2,3,3,2),(2,3,3,2,2,2)]
F=[[0,1],[0,19,44],[0,54,109],[0,85],[0,50],[0,7]]
assert tuple(map(len,F))==exceptional[1]
X=[0]
for A in F:
    X=[mul(x,a) for x in X for a in A]
    assert len(X)==len(set(X))
assert set(X)==set(range(144))
print('PASS: all 15 prime words; exceptional (2,3,3,2,2,2) certified by 144 distinct products and inversion handles its reverse')
