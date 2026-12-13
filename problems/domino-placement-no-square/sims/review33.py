"""Independent exact replay for MSE 5158273, Conjecture B.
No external packages, no bounding box, no author-checker imports.
"""
from itertools import product

WITNESS = [
 (3,6,3,7), (4,7,4,6), (4,5,5,5), (5,6,6,6),
 (7,6,7,7), (8,7,8,6), (8,5,9,5), (9,4,8,4),
 (7,4,7,3), (8,3,8,2), (8,1,7,1), (6,1,6,0),
 (5,0,5,1), (5,2,4,2), (4,1,3,1), (2,1,2,0),
 (1,0,1,1), (1,2,0,2), (0,3,1,3), (1,4,1,5),
 (2,5,3,5), (3,4,2,4), (2,3,2,2), (3,2,3,3),
 (4,3,4,4), (5,4,5,3),
]
EXPECTED_CHOICES = [2,2,2,3,2,2,2,2,2,3,3,2,2,2,3,2,2,2,2,2,1,2,1,2,2]
DIRS = [(1,0),(-1,0),(0,1),(0,-1)]
def distance(a,b):
    return abs(a[0]-b[0])+abs(a[1]-b[1])
def neighbors(a):
    return {(a[0]+i,a[1]+j) for i,j in DIRS}
def horizontal(a,b):
    return a[0]==b[0]
def blocks(s):
    # p is in all four translated copies iff its four cells are occupied.
    return set.intersection(*[{(x-i,y-j) for x,y in s} for i,j in product(range(2),repeat=2)])
def legal_candidates(s,h,previous_orientation,P):
    B = blocks(s)
    passing={}
    for x in neighbors(h)-s:
        for y in neighbors(x)-s:
            C=blocks(s|{x,y})-B
            if P and any(not any(r!=a and c!=b for a,b in P) for r,c in C):
                continue
            if not C and horizontal(x,y)==previous_orientation:
                continue
            passing[x,y]=C
    # Quantify over all unrestricted candidates before imposing forcing.
    if any(passing.values()):
        passing={m:C for m,C in passing.items() if C}
    return passing

def replay(witness,verbose=True):
    s=set();h=None;P=set();prev=None;counts=[];history=[]
    for turn,(a,b,c,d) in enumerate(witness,1):
        x,y=(a,b),(c,d)
        assert distance(x,y)==1 and x not in s and y not in s
        if turn>1:
            choices=legal_candidates(s,h,prev,P)
            assert (x,y) in choices,(turn,x,y,choices)
            counts.append(len(choices))
        C=blocks(s|{x,y})-blocks(s)
        if C:P=C
        s.update((x,y));h=y;prev=horizontal(x,y);history.append(C)
        assert len(s)==2*turn
        if verbose: print(turn, sorted(C), counts[-1] if counts else '-')
    return s,counts,history

if __name__=='__main__':
    s,counts,history=replay(WITNESS)
    assert counts==EXPECTED_CHOICES
    assert set(product(range(1,6),repeat=2))<=s
    print('PASS: all 26 moves legal; 52 distinct cells; filled [1,5]^2; all 25 legal-choice counts match.')
