"""Exact finite certificates for epsilon > 1/4; no numerical optimizer."""
from itertools import combinations, permutations, product


def cost(s, w):
    p = {x:x for x in s}
    def root(x):
        while p[x] != x:
            x = p[x]
        return x
    edges = sorted((sum(w[i] for i in range(len(w)) if (x^y)>>i&1),x,y)
                   for x,y in combinations(s,2))
    total = 0
    for c,x,y in edges:
        a,b = root(x),root(y)
        if a != b:
            p[a] = b
            total += c
    return total


def pack(s, trees, a, b, k):
    # All tree loads averaged <= a/b. Check connectivity, endpoints, sizes.
    load = [0]*k
    for t in trees:
        p = {x:x for x in s}
        def root(x):
            while p[x] != x:
                x = p[x]
            return x
        assert len(t) == len(s)-1
        for x,y in t:
            assert x in p and y in p and root(x)!=root(y)
            p[root(x)] = root(y)
            for i in range(k):
                load[i] += (x^y)>>i&1
        assert len({root(x) for x in s}) == 1
    assert all(b*x <= a*len(trees) for x in load), (s,load)
    return load


def project(s, coords):
    return {sum(((x>>c)&1)<<i for i,c in enumerate(coords)) for x in s}


def triangle(t):
    if len(t)==5:
        return len({x.bit_count()%2 for x in set(range(8))-t})==1
    if len(t)==6:
        x,y = set(range(8))-t
        return x^y==7
    return False


def crosses(s,i,j):
    return len(project(s,(i,j))) == 4


# Tripod: bits 0,1,2 are the restricted shores, bit 3 is M.
# For each canonical outside set, use the displayed integer multiplier
# for no private / private atom. None is the allowed tripod signature.
tripod = {
    (0,7):       ((1,1,1,1),(1,1,1,1)),
    (0,1,6):     ((1,1,1,1),(1,1,1,1)),
    (0,1,2,4):   ((1,1,1,2),(1,1,1,1)),
    (1,6):       ((1,1,1,2),None),
    (1,6,7):     ((1,1,1,1),(2,1,1,1)),
    (1,2,4):     ((1,1,1,2),(1,1,1,2)),
    (3,5,6):     ((1,1,1,1),(1,1,1,1)),
    (3,5,6,7):   ((1,1,1,1),(1,1,1,0)),
}
seen = set()
for m in range(1,256):
    o = tuple(x for x in range(8) if m>>x&1)
    if any(len(project(o,(i,))) != 2 for i in range(3)):
        continue
    if any(3 in (t:=project(o,ij)) and t not in ({0,3},{1,2,3})
           for ij in combinations(range(3),2)):
        continue
    c = min(tuple(sorted(sum(((x>>p[i])&1)<<i for i in range(3)) for x in o))
            for p in permutations(range(3)))
    seen.add(c)
assert seen == set(tripod)
for o, ww in tripod.items():
    for private,w in enumerate(ww):
        s = list(o)+[9,10,12]+([8] if private else [])
        if w is not None:
            assert 4*cost(s,w) >= 7*sum(w), (o,private,w)
        else:
            assert o == (1,6) and private
print('tripod: 8 canonical exterior supports; 15 exact exclusions; one survivor')

# Four disjoint restrictions: bits 0..3 are the leaves; bit 4 is M.
s4 = [3,12,16,17,18,20,24]
base = [(16,x) for x in (17,18,20,24)]
t4 = []
for x,y in product((17,18),(20,24)):
    t4 += [base+[(3,x),(12,y)]]*5
for x,y in ((3,17),(3,18),(12,20),(12,24)):
    t4 += [base+[(3,12),(x,y)]]*2
assert cost(s4,(1,1,1,1,3)) == 12
assert pack(s4,t4,12,7,5) == [48]*5
print('four leaves: 28-tree equality pack; load 48 in every coordinate')

# Wheel with a four-cycle rim: bits 0..3 are rim, bit 4 centre.
# Each omitted canonical support is ruled out by the triangle criterion.
# These eight integer multipliers exclude the remaining bad supports.
wheel_bad = {
    (0,1,2,6,9,19,28):(1,1,1,1,2),
    (0,1,3,4,12,22,25):(0,1,1,1,2),
    (0,3,12,16,22,25):(1,1,1,1,0),
    (1,2,3,6,9,20,22,24,25,28):(1,1,1,1,1),
    (1,2,3,6,9,20,22,25,28):(1,1,0,1,1),
    (1,3,4,12,22,25):(1,1,0,1,2),
    (1,3,6,9,20,22,25,28):(1,1,0,1,1),
    (1,3,12,17,22,25):(2,1,0,1,1),
}
# Common edges and three lists of varying edges, all on the displayed support.
wheel_good = {
    (1,2,3,6,9,19,28): ([(1,3),(1,9),(2,3),(2,6),(3,19)], [[(6,28)],[(9,28)],[(19,28)]]),
    (1,2,3,6,9,22,25,28): ([(1,3),(1,9),(2,3),(2,6)], [[(6,22),(9,25),(22,28)],[(25,28),(6,22),(9,25)],[(22,28),(25,28),(6,22)]]),
    (1,3,6,9,19,28): ([(1,3),(1,9),(3,19),(3,6)], [[(6,28)],[(9,28)],[(19,28)]]),
    (1,3,6,9,22,24,25,28): ([(1,3),(1,9),(6,22),(24,25),(24,28)], [[(9,25),(3,6)],[(9,25),(22,28)],[(22,28),(3,6)]]),
    (1,3,6,9,22,25,28): ([(1,3),(1,9),(6,22),(3,6)], [[(9,25),(22,28)],[(25,28),(9,25)],[(22,28),(25,28)]]),
    (3,6,9,19,28): ([(3,19),(3,6),(3,9)], [[(6,28)],[(9,28)],[(19,28)]]),
    (3,6,9,22,25,28): ([(3,6),(3,9),(6,22)], [[(9,25),(22,28)],[(25,28),(22,28)],[(9,25),(25,28)]]),
}

def wheel_canon(s):
    return min(tuple(sorted(sum(((x>>((a+b*i)%4))&1)<<i for i in range(4)) |
                            ((((x>>4)&1)^c)<<4) for x in s))
               for a,b,c in product(range(4),(-1,1),(0,1)))

rim = [(1<<i)|(1<<((i+1)%4)) for i in range(4)]+[1<<i for i in range(4)]+[0]
seen=set(); raw=0
for states in product(*(range(1,4) if j<4 else range(4) for j in range(9))):
    s = [x|(b<<4) for x,z in zip(rim,states) for b in (0,1) if z>>b&1]
    if not all(triangle(project(s,(i,(i+1)%4,4))) for i in range(4)):
        continue
    assert all(crosses(s,i,4) for i in range(4))
    raw += 1
    seen.add(wheel_canon(s))
assert raw == 130 and seen == set(wheel_bad)|set(wheel_good)
for s,w in wheel_bad.items():
    assert 4*cost(s,w) >= 7*sum(w), (s,w)
for s,(base,more) in wheel_good.items():
    pack(s,[base+x for x in more],5,3,5)
    assert all(crosses(s,i,j) == (j==4 or (j-i)%4 in (1,3))
               for i,j in combinations(range(5),2))
print('four-wheel: 130 raw, 15 canonical, 8 exact exclusions, 7 three-tree packs')
print('PASS')
