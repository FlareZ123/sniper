"""Exact certificate for f(6)>=62. Standard Python, no LP solver."""
from itertools import product
from math import comb

SIDES = [(0,), (1,), (2,), (1, 2), (0, 2), (0, 1)]
BOXES = [(a, b, tuple(3*x+y for x in SIDES[a] for y in SIDES[b]))
         for a in range(6) for b in range(6)]
BY_POINT = [[i for i, (_, _, pts) in enumerate(BOXES) if p in pts]
            for p in range(9)]
ROLES = [(a, b) for a in range(5) for b in range(a, 5)]
ROLE_INDEX = {p: i for i, p in enumerate(ROLES)}
W = [-4132, 0, 780, 588, 236, -8, 1112, 920, 568,
     1332, 1220, 1148, 1308, 1396, 1784, 692]
SCALE = 119680

def plane_features(indices):
    lines = [[[] for _ in range(3)] for _ in range(2)]
    at = [[] for _ in range(9)]
    for i in indices:
        a, b, pts = BOXES[i]
        for v in SIDES[b]: lines[0][v].append(a)
        for v in SIDES[a]: lines[1][v].append(b)
        for p in pts: at[p].append((a, b))
    is_pair_only = [[sorted(line) == [3, 4, 5] for line in ls] for ls in lines]
    result = [0]*16
    for p, pair in enumerate(at):
        assert len(pair) == 2
        bc, dc = pair
        x, y = divmod(p, 3)
        roles, mixed_sign = [], []
        for i, z in enumerate([y, x]):
            b, d = bc[i], dc[i]
            if b < 3 and d < 3: roles.append(0)
            elif (b < 3) != (d < 3):
                roles.append(1)
                mixed_sign.append(b >= 3)
            elif b == d: roles.append(2)
            elif is_pair_only[i][z]: roles.append(4)
            else: roles.append(3)
        if roles == [1, 1] and mixed_sign[0] != mixed_sign[1]: j = 15
        else: j = ROLE_INDEX[tuple(sorted(roles))]
        result[j] += 1
    assert sum(result) == 9
    return result

def enumerate_covers():
    remaining = [2]*9
    selected = []
    def dfs(p=0, last=0):
        while p < 9 and remaining[p] == 0:
            p += 1
            last = 0
        if p == 9:
            yield tuple(selected)
            return
        for i in BY_POINT[p]:
            if i < last: continue
            pts = BOXES[i][2]
            if any(remaining[j] == 0 for j in pts): continue
            for j in pts: remaining[j] -= 1
            selected.append(i)
            yield from dfs(p, i)
            selected.pop()
            for j in pts: remaining[j] += 1
    yield from dfs()

def point_features(t):
    a, b, c, e, f, g = t
    n = [a, b+c, e, f, g]
    out = []
    for i, j in ROLES:
        if i == j == 1: out.append(comb(b, 2)+comb(c, 2))
        elif i == j: out.append(comb(n[i], 2))
        else: out.append(n[i]*n[j])
    out.append(b*c)
    assert sum(out) == 15
    return out

def point_types():
    for a,b,c,e,f in product(range(7), repeat=5):
        g = 6-a-b-c-e-f
        if g >= 0 and b <= c: yield a,b,c,e,f,g

def dot(x,y): return sum(a*b for a,b in zip(x,y))

def main():
    count, maximum = 0, -10**20
    for C in enumerate_covers():
        score = dot(W, plane_features(C))
        assert score <= 7596, C
        count += 1
        maximum = max(maximum, score)
    assert count == 84102 and maximum == 7596
    ntypes, minslack = 0, 10**20
    for t in point_types():
        a,b,c,e,f,g=t
        ks = (b+e+f+g, c+e+f+g)
        assert all(SCALE % (2**k) == 0 for k in ks)
        slack = (sum(SCALE//2**k for k in ks) + dot(W, point_features(t))
                 -22600-77390*ks.count(0)-28470*ks.count(1))
        assert slack >= 0, t
        ntypes += 1
        minslack = min(minslack, slack)
    assert ntypes == 296 and minslack == 0
    base = 22600*3**6 - 7596*comb(6,2)*3**4
    assert base == 7246260
    assert base + 77390*2 > SCALE*61
    assert base + 56940*3 > SCALE*61
    print('Exact certificate:',count,'plane covers,',ntypes,'point types; f(6)>=62')

if __name__ == '__main__': main()
