#!/usr/bin/env python3
"""Characteristic-uniform accessibility certificate; no field enumeration.
Types 0..11 denote binary labels 4..15; missing masks use bit i for type i.
"""
from itertools import combinations, permutations
from collections import Counter

FULL = (1 << 12) - 2
DUALS = tuple(tuple(i for i in range(12) if ((i+4)&w).bit_count()%2)
              for w in range(16))
def bits(xs):
    return sum(1 << x for x in xs)

def good(E):
    return (len(E)==3 and (len({i//4 for i in E})==1 or
            (len({i//4 for i in E})==3 and (E[0]^E[1]^E[2])%4==0)))

def orbit(E):
    delta = [-1 if i==0 else int(i in E) for i in range(12)]
    reps = set()
    for w in DUALS:
        diff = len(w)-2*sum(delta[i] for i in w)
        if diff < 0: return None
        if diff == 0:
            v = tuple(1-x if i in w else x for i,x in enumerate(delta))
            if v[0] != -1 or not set(v[1:]) <= {0,1}: return None
            reps.add(tuple(i for i,x in enumerate(v) if x==1))
    return tuple(sorted(reps))

ORB = {o for E in combinations(range(1,12),4) if (o:=orbit(E)) is not None}
assert len(ORB)==61

def corrections(E,missing):
    return [h for h in E if not missing>>h&1 and good(tuple(i for i in E if i!=h))]

def sumrow(m,E,hs):
    o=orbit(E); assert o in ORB
    assert len(o)==len(hs)
    row=[0]*13
    for rep,h in zip(o,hs):
        assert h in corrections(rep,m), (m,rep,h,hs)
        row[h]+=1
    row[-1]=1
    return row

def eqrow(m,E,a,b):
    assert orbit(E) in ORB
    assert a in corrections(E,m) and b in corrections(E,m)
    row=[0]*13;row[a]=1;row[b]=-1
    return row

def same(m,h):
    assert 1<=h<=3 and not m>>h&1
    row=[0]*13;row[h]=row[-1]=1
    return row

BAD = [(1,2,3,5,8),(2,3,4,5,8,9),(2,3,6,7,8,9),(1,4,5,7,8,9,10)]
GOOD = [(1,2,4,5),(1,2,3,4,8),(1,4,5,6,7),(1,6,7,8,9),(3,4,5,6,8)]

def certificate():
    m=bits(BAD[0]);rows=[
        sumrow(m,(4,5,6,7),(4,9)),
        sumrow(m,(4,5,6,11),(11,7)),
        sumrow(m,(4,5,7,10),(10,6)),
        sumrow(m,(1,2,3,4),(4,9,10,11)),
        sumrow(m,(1,2,3,9),(9,4,7,6))]
    yield rows,(-2,-1,-1,1,1)
    m=bits(BAD[1]);rows=[
        sumrow(m,(4,5,6,11),(11,7)),
        sumrow(m,(4,5,7,10),(10,6)),
        sumrow(m,(1,5,6,7),(1,10,11)),
        sumrow(m,(1,8,10,11),(1,7,6)),same(m,1)]
    yield rows,(-1,-1,1,1,-2)
    m=bits(BAD[2]);rows=[
        eqrow(m,(8,9,10,11),10,11),eqrow(m,(4,5,6,7),4,5),
        sumrow(m,(4,5,6,7),(4,10)),
        sumrow(m,(1,5,6,7),(1,10,11)),
        sumrow(m,(1,8,9,10),(1,5,4)),same(m,1)]
    yield rows,(1,1,-2,1,1,-2)
    m=bits(BAD[3]);rows=[
        sumrow(m,(4,5,6,7),(6,11)),
        sumrow(m,(1,2,5,8),(2,3,11,6)),same(m,2),same(m,3)]
    yield rows,(-1,1,-1,-1)

PERMS=[]
for l in permutations((1,2,3)):
    t=(0,)+l
    for s in range(4):
        for ex in (0,1):
            PERMS.append(t+tuple(4+4*ex+(t[i]^s) for i in range(4))+
                          tuple(8-4*ex+(t[i]^s) for i in range(4)))
assert len(set(PERMS))==48

def transforms(E):
    return {bits(t[i] for i in E) for t in PERMS}

def main():
    triples={t for t in combinations(range(12),3) if good(t)}
    assert len(triples)==28
    assert all({tuple(sorted(t[i] for i in w)) for w in DUALS}==set(DUALS)
               for t in PERMS)
    assert all({tuple(sorted(t[i] for i in w)) for w in triples}==triples
               for t in PERMS)
    small=set().union(*(transforms(E) for E in GOOD))
    large=set().union(*(transforms(E) for E in BAD))
    assert len(small)==64 and len(large)==36
    assert Counter(m.bit_count() for m in small)=={4:24,5:40}
    assert all(not a&b==a for a in small for b in small if a!=b)
    for m in range(0,FULL+1,2):
        if not m&14: continue
        allowed=any(m&s==s for s in small)
        forbidden=any(m&b==m for b in large)
        assert allowed != forbidden,(m,allowed,forbidden)
    for rows,cs in certificate():
        result=[sum(c*r[j] for c,r in zip(cs,rows)) for j in range(13)]
        assert result[:-1]==[0]*12 and abs(result[-1])==2,result
    print('PASS: 61 minimum orbits, 48 symmetries, 64 minimal patterns, '
          '36 maximal contradictory masks, 4 integer 0=+/-2 witnesses')

if __name__=='__main__':main()
