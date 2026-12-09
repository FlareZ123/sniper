"""Independent inverse-shift verification of A9's five-vertex fan witness."""
from collections import Counter, defaultdict
from itertools import product, permutations, combinations

Q = 7
B = [[6,5,5,2,6,3],[4,5,5,3,6,3],[4,1,4,2,6,1],
     [6,1,5,3,6,3],[4,1,4,2,2,3],[4,1,5,2,2,1]]
C = [[4,3,4,3,3,3],[6,1,6,6,6,1],[2,5,1,2,2,2],
     [5,5,5,6,2,5],[6,1,1,1,6,1],[4,4,4,3,4,3]]
# Fix hub zero, enumerate all proper relative path colors directly. Mark
# the bad worlds in absolute coordinates by each of the seven translations.
misses = defaultdict(list)
proper = Counter()
num = 0
for a,b,c,d in product(range(1,7), repeat=4):
    if a==b or b==c or c==d:
        continue
    num += 1
    hit = (a==2*b%7 or b==B[a-1][c-1] or c==C[b-1][d-1] or d==-2*c%7)
    for x in range(Q):
        rim = tuple((v+x)%Q for v in (a,b,c,d))
        proper[rim] += 1
        if not hit:
            misses[rim].append(x)
assert num == 750
assert len(proper) == 1512
assert sum(proper.values()) == 5250
assert sum(v*(v-1)//2 for v in proper.values()) == 6720
assert sum(map(len,misses.values())) == 1344
assert all(len(v)==1 for v in misses.values())
assert all(proper[t]==7-len(set(t)) for t in proper)
# Check every actual hub output, independently using the inverse translation
# map; at all worlds omitted from misses, some rim vertex already wins.
for rim,k in proper.items():
    allowed = set(range(Q))-set(rim)
    bad = misses.get(rim,[])
    hub = bad[0] if bad else (rim[0]+min((x-rim[0])%Q for x in allowed))%Q
    assert hub in allowed
    for x in allowed:
        rel = [(v-x)%Q for v in rim]
        a,b,c,d=rel
        hits = [a==2*b%7,b==B[a-1][c-1],c==C[b-1][d-1],d==-2*c%7]
        assert any(hits) or hub==x
print('PASS: 750 relative assignments; 5250 full proper worlds, 1512 rim tuples; 6720 hub pairs; 1344 distinct bad-hub worlds; literal decoder valid.')
print('Bad-hub multiplicities:',Counter(len(misses.get(r,[])) for r in proper))
# Independently verify count argument on three-color quotient, not by guessing
# a strategy: each player sees exactly two distinct classes and each view
# has exactly q-2 possible missing colors.
triples=list(permutations(range(8),3))
for i in range(5):
    views=Counter((a,b,a,b) if i==0 else (x,b) if i==1 else (x,a,a) if i==2 else (x,b,b) if i==3 else (x,a) for x,a,b in triples)
    assert len(views)==56 and set(views.values())=={6}
assert len(triples)==336>5*56
print('PASS: 336 three-class worlds, 56 views per player, six possible missing colors each; maximum union 280.')
