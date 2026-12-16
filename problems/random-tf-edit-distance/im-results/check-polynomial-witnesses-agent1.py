from itertools import combinations, permutations
from fractions import Fraction


def book(k):
    return k+2, {(0,1)} | {(u,v) for u in (0,1) for v in range(2,k+2)}


def witness(r,s,h):
    E = {(0,2),(0,3),(1,2),(1,3)}
    if h:
        E.add((2,3))
    for i in range(r+s):
        leaf = 4+i
        E.add((1,leaf))
        E.add((2 if i<r else 3,leaf))
    return r+s+4,E


def stats(G):
    n,E = G
    deg = [sum(i in e for e in E) for i in range(n)]
    aut = 0
    for P in permutations(range(n)):
        if any(deg[i] != deg[P[i]] for i in range(n)):
            continue
        if {tuple(sorted((P[i],P[j]))) for i,j in E} == E:
            aut += 1
    proper = max(Fraction(sum(i in S and j in S for i,j in E),len(S))
                 for k in range(1,n) for S in map(set,combinations(range(n),k)))
    return n,len(E),aut,proper,tuple(sorted(deg))


cases = [('B2',book(2),4),('B3',book(3),12),('gem',witness(1,0,1),2),
         ('B4',book(4),48),('W(2,0,1)',witness(2,0,1),2),
         ('W(1,1,1)',witness(1,1,1),6),('W(1,3,0)',witness(1,3,0),6),
         ('W(2,2,0)',witness(2,2,0),8)]
for name,G,expected in cases:
    n,e,aut,proper,degs = stats(G)
    print(name,n,e,aut,str(proper),degs)
    assert aut == expected and proper < Fraction(e,n)
