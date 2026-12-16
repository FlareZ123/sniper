"""Dependency-free exhaustive verification of compact windmill strategies.
Each guess uses center x and the other peripheral color a. A value
of g is indexed by the nonzero difference a-x (mod q).
"""
from itertools import permutations, product

G6 = ((3,3,4,1,3),(2,4,1,1,2))
G7 = (3,3,5,5,2,2)

def guess(q, blade, x, a):
    z=(a-x)%q
    assert z
    if q==6:
        return (x+G6[blade][z-1])%q
    d=blade+1
    return (x+d*G7[(z*pow(d,-1,7))%7-1])%7

def bad(q,s,x,a,b):
    return x not in (a,b) and a!=b and guess(q,s,x,b)!=a and guess(q,s,x,a)!=b

def verify(q,m):
    Q=range(q)
    for s,x,a in product(range(m),Q,Q):
        if a!=x: assert guess(q,s,x,a) not in (x,a)
    pair_count=0
    for x,y in permutations(Q,2):
        witnesses=[]
        for s in range(m):
            if all(not(bad(q,s,x,a,b) and bad(q,s,y,a,b)) for a,b in permutations(Q,2)):
                witnesses.append(s)
        assert witnesses,(q,x,y)
        pair_count+=1
    checked=0
    for peripheral in product(tuple(permutations(Q,2)),repeat=m):
        candidates=[x for x in Q if all(bad(q,s,x,a,b) for s,(a,b) in enumerate(peripheral))]
        assert len(candidates)<=1,(q,peripheral,candidates)
        checked+=1
    print(f'q={q}, blades={m}: {pair_count} ordered center pairs; {checked} peripheral tuples PASS')

if __name__=='__main__':
    verify(6,2)
    verify(7,3)
