from fractions import Fraction as F
from itertools import combinations_with_replacement
W=(1,2,4,-1,-2,-4)
def basis(d):
    S={m for m in combinations_with_replacement(range(6),d) if sum(W[i] for i in m)%7==0}; O=[]
    while S:
        m=min(S); o={tuple(sorted(3*(i//3)+(i+j)%3 for i in m)) for j in range(3)}; S-=o; O.append(o)
    B=[]
    for i,o in enumerate(O):
        q={tuple(sorted((j+3)%6 for j in m)) for m in o}
        if o==q:B.append({m:1 for m in o})
        elif i<O.index(q):B.extend([{**{m:1 for m in o},**{m:1 for m in q}},{**{m:1j for m in o},**{m:-1j for m in q}}])
    return B
# Integer pair arithmetic (no floating-point evaluation).
def mul(x,y):a,b=x;c,d=y;return (a*c-b*d,a*d+b*c)
def ev(P,z):
    y=z+[(a,-b) for a,b in z]; s=t=0
    for m,c in P.items():
        v=(int(c.real),int(c.imag))
        for i in m:v=mul(v,y[i])
        s+=v[0];t+=v[1]
    assert t==0
    return s
def lap(P):
    Q={}
    for m,c in P.items():
        for j in range(3):
            a,b=m.count(j),m.count(j+3)
            if a*b:
                l=list(m);l.remove(j);l.remove(j+3);l=tuple(l)
                Q[l]=Q.get(l,0)+4*a*b*c
    return Q
atoms=[ [(-1,0),(-3,3),(0,0)], [(-1,0),(-4,-3),(0,0)], [(4,-1),(-4,-1),(0,0)], [(-3,-4),(-1,1),(0,0)], [(-3,2),(-1,1),(0,0)], [(0,-1),(-4,4),(0,0)], [(-1,4),(2,3),(0,0)], [(2,0),(3,-3),(-4,1)], [(-3,-4),(-1,1),(4,2)], [(4,1),(-1,-2),(-4,4)], [(-3,-2),(3,0),(-4,-3)], [(-2,-4),(-2,-4),(3,-4)], [(-1,0),(-3,1),(-2,-3)], [(2,3),(3,4),(3,-1)], [(0,-1),(-3,-3),(-3,-3)], [(2,4),(0,4),(1,0)], [(-4,2),(0,-4),(-2,3)], [(1,-2),(0,-1),(-2,-2)], [(-1,0),(2,0),(0,3)], [(-3,-1),(-3,3),(-2,3)], [(1,4),(1,3),(1,0)], [(3,4),(-2,1),(-2,3)], [(4,0),(3,-2),(0,-2)], [(1,-2),(1,0),(3,3)] ]
x=[(1,2),(3,5),(7,11)];B=basis(6);assert len(B)==len(atoms)==24
A=[[ev(p,z) for z in atoms] for p in B];b=[ev(lap(p),x) for p in B];M=[list(map(F,row+[v])) for row,v in zip(A,b)]
for j in range(24):
    i=next(i for i in range(j,24) if M[i][j]);M[i],M[j]=M[j],M[i];q=M[j][j];M[j]=[v/q for v in M[j]]
    for i in range(24):
        if i!=j:
            q=M[i][j];M[i]=[u-q*v for u,v in zip(M[i],M[j])]
w=[row[-1] for row in M];assert all(v>0 for v in w);assert [sum(q*v for q,v in zip(row,w)) for row in A]==b
print('PASS: 24-dimensional invariant sextic basis, invertible evaluation matrix, 24 strictly positive rational weights')
