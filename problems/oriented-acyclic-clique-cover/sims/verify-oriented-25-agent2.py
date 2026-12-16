#!/usr/bin/env python3
"""Independent exact directed-4-cycle obstruction, via pair-witness masks.
No author code, source deletion, or fixed-size vertex-subset enumeration.
"""
from itertools import product, combinations

R = [(3,17,24,12,6),(26,13,22,11,21),(3,17,24,12,6),
     (26,13,22,11,21),(3,21,24,13,6)]
M=32
pairs=list(combinations(range(5),2))

def vertices(mask):
    return [v for v in range(5) if mask>>v&1]

def arc(i,x,j,y):
    if (i+1)%5==j:
        return R[i][x]>>y&1
    if (j+1)%5==i:
        return 1-(R[j][y]>>x&1)
    return 0

def witnesses(i,j,Y,X):
    ans=0
    for h,(a,b) in enumerate(pairs):
        if Y>>a&1 and Y>>b&1:
            for x in vertices(X):
                if arc(i,a,j,x) and arc(j,x,i,b):
                    ans |= 1<<(2*h)
                if arc(i,b,j,x) and arc(j,x,i,a):
                    ans |= 1<<(2*h+1)
    return ans

def conflict(w):
    return bool(w & (w>>1) & 0x55555)

L=[[[witnesses(i,(i-1)%5,Y,X) for X in range(M)] for Y in range(M)] for i in range(5)]
F=[[[witnesses(i,(i+1)%5,Y,Z) for Z in range(M)] for Y in range(M)] for i in range(5)]
allowed=[[[[Z for Z in range(M) if not conflict(L[i][Y][X]|F[i][Y][Z])]
            for Y in range(M)] for X in range(M)] for i in range(5)]
P=[[[not conflict(F[i][X][Y]) and not conflict(L[(i+1)%5][Y][X])
     for Y in range(M)] for X in range(M)] for i in range(5)]
W=[m.bit_count() for m in range(M)]
max_by_first_size=[-1]*6
accepted_pair_starts=0
transitions=0
for x0,x1 in product(range(M),repeat=2):
    if not P[0][x0][x1]: continue
    accepted_pair_starts+=1
    states={(x0,x1):W[x0]+W[x1]}
    for i in range(1,4):
        new={}
        for (X,Y),v in states.items():
            for Z in allowed[i][X][Y]:
                if not P[i][Y][Z]: continue
                if i==3 and (not P[4][Z][x0] or conflict(L[4][Z][Y]|F[4][Z][x0])
                             or conflict(L[0][x0][Z]|F[0][x0][x1])): continue
                transitions+=1
                key=(Y,Z)
                new[key]=max(new.get(key,-1),v+W[Z])
        states=new
    if states:
        max_by_first_size[W[x0]]=max(max_by_first_size[W[x0]],max(states.values()))
print('pair starts:',accepted_pair_starts,'transitions:',transitions)
print('maxima conditioned on size of part 0:',max_by_first_size)
assert max(max_by_first_size)==12
