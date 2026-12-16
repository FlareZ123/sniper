#!/usr/bin/env python3
"""Solver-free fixed Gray-port Q5 obstruction; independent Agent27 gadget check."""
from itertools import permutations, combinations

A = (0, 15)
B = (3, 5, 6, 9, 12, 10)
PORTS = set(A+B)

def neighbors(v, n):
    return {v ^ (1 << j) for j in range(n)}

def closed(S, n):
    return set(S).union(*(neighbors(v,n) for v in S))

def path_ok(P):
    return len(P) == len(set(P)) and all(
        ((v^w).bit_count()==1) == (j==i+1)
        for i,v in enumerate(P) for j,w in enumerate(P) if i<j)

def cycle_ok(C):
    return len(C) == len(set(C)) and all(
        ((v^w).bit_count()==1) == (j==i+1 or (i,j)==(0,len(C)-1))
        for i,v in enumerate(C) for j,w in enumerate(C) if i<j)

def audit_gadget():
    P = [0,1,5,7,39,38,46,14,30,31,29,61,53,52,48,56,40,41,43,59,51,19]
    A6 = {0,15}; B6 = {16+sum(1<<j for j in c) for c in combinations(range(4),2)}
    assert len(P)==22 and path_ok(P) and closed(P,6)==set(range(64))
    assert set(P)&(A6|B6)=={0,19}
    pairs=set()
    for perm in permutations(range(4)):
        for shift in (0,15):
            Q=[((v&48)|sum(((v>>i)&1)<<perm[i] for i in range(4)))^shift for v in P]
            assert path_ok(Q) and closed(Q,6)==set(range(64))
            assert set(Q)&(A6|B6)=={Q[0],Q[-1]}
            pairs.add((Q[0],Q[-1]))
    assert pairs=={(a,b) for a in A6 for b in B6}
    small=[(4,[0,1,3,7,6,14,12,8],1),
           (5,[0,1,3,7,6,14,10,26,27,25,29,21,20,16],1),
           (7,P+[64+v for v in (19,18,16,0)],2)]
    for n,C,r in small:
        assert cycle_ok(C)
        assert max(min((v^u).bit_count() for u in C) for v in range(1<<n))==r
    print('Agent27 finite gadget: all 12 port pairs and small cycles PASS')

def endpoints(x, m):
    p=(x&-x).bit_length()-1
    a=A[(x>>1).bit_count()%2]
    b=B[(3*(p%2)+(x>>(p+2)).bit_count())%6 if 0<=p<m-1 else 2]
    return frozenset((a,b))

def enumerate_paths(a,b):
    """Complete induced simple a-b paths, with no other reserved ports."""
    found=set()
    def visit(P):
        if P[-1]==b:
            found.add(frozenset(P)); return
        for w in sorted(neighbors(P[-1],5)):
            if w in P or (w in PORTS and w!=b): continue
            if any((w^v).bit_count()==1 for v in P[:-1]): continue
            visit(P+(w,))
    visit((a,))
    return found

DOMAINS={frozenset((a,b)): enumerate_paths(a,b) for a in A for b in B}
assert all(len(D)==164 for D in DOMAINS.values())

def missing_ports(x,m):
    return PORTS.difference(*(endpoints(y,m) for y in {x}|neighbors(x,m)))

def certificate(m,U):
    S={x:endpoints(x,m) for x in U}
    D={x:{P for P in DOMAINS[S[x]] if missing_ports(x,m)<=closed(P,5)} for x in U}
    arcs=[(x,y) for x in sorted(U) for y in sorted(neighbors(x,m)&U)]
    sizes=[tuple(len(D[x]) for x in sorted(U))]
    while True:
        E={x:D[x].copy() for x in U}
        for x,y in arcs:
            common=S[x]&S[y]
            E[x]={P for P in E[x] if any(P&Q==common for Q in D[y])}
        sizes.append(tuple(len(E[x]) for x in sorted(U)))
        if any(not e for e in E.values()): break
        assert E!=D, ('no contradiction',m)
        D=E
    print('m',m,'vertices',sorted(U),'round sizes',sizes)

if __name__=='__main__':
    audit_gadget()
    U5={4,16,20,21,22,24,25,26,28,29,30,31}
    U6={4,32,33,34,36,37}
    U7={6,7,68,69,70,71,100,101,102,103,111}
    for m,U in ((5,U5),(6,U6),(7,U7),(8,U7)):
        certificate(m,U)
    for x in U7:
        assert x and x<128 and (x&-x).bit_length()-1<=5
        assert 128 not in {x}|neighbors(x,8)
        assert endpoints(x,8)==endpoints(x,9)
        for y in neighbors(x,8): assert endpoints(y,8)==endpoints(y,9)
        assert endpoints(x^128,8)==endpoints(x^256,9)
    print('Fixed-port obstruction for every base m>=5 PASS')
