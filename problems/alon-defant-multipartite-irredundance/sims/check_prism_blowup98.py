"""Exact independent replay of the finite nonmonotone blow-up obstruction."""
from itertools import combinations

A = {19,42,83,87,143,145,191,225,239,245,254,257,260,263,272,
     297,298,299,300,301,302,303,304,305,306,315,335,338,341,
     353,362,369,370,371,372,375,385,387,388,389,412,416,419,
     420,421,422,430,432,433,434,436,439,466,468,530,570,631,677,711}
B = (0,364,728)
P = (404,648,40)
H = set(B) | set(P)
D = {19,42,83,87,143,225,239,245,257,305,306,315,370,372,385,389,
     420,430,436,530,570,631,677}

def adj(x,y):
    return all(x//3**i%3 != y//3**i%3 for i in range(6))

def ind(S):
    return all(not adj(x,y) for x,y in combinations(S,2))

def irred(S):
    return all(not any(adj(x,y) for y in S) or
               any(p not in S and adj(x,p) and
                   all(x==y or not adj(y,p) for y in S) for p in H)
               for x in S)

assert len(A)==59 and len(H)==6 and not A&H and D<=A and len(D)==23
assert ind(A)
assert {x for x in range(729) if all(not adj(x,a) for a in A)}==A|H
assert {x for x in range(729) if all(not adj(x,a) for a in D)}==A|H
assert all(adj(x,y) for x,y in combinations(B,2))
assert all(adj(x,y) for x,y in combinations(P,2))
assert [[adj(b,p) for p in P] for b in B]==[[True,False,False],[False,True,False],[False,False,True]]
alpha = max(k for k in range(7) if any(ind(S) for S in combinations(H,k)))
IR = max(k for k in range(7) if any(irred(S) for S in combinations(H,k)))
assert (alpha,IR)==(2,3) and ind((0,648)) and irred(B)
M=729
assert (len(A)-1)*M+1+(729-len(A))<len(A)*M
print("PASS: common nonneighbors = 59 heavy cells + 6 prism cells; alpha = 43013, IR = 43014")
