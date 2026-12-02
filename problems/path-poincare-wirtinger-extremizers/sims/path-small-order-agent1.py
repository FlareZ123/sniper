from fractions import Fraction as Q
from itertools import combinations

# Normalize the large edge to 1. Coordinates are (u,v,t).
planes = ((1,0,0,0),(0,1,0,0),(2,1,0,1),
          (0,0,1,0),(0,0,1,1),(-1,0,1,0),(0,-1,1,0))

def solve(rows):
    m = [list(map(Q, r)) for r in rows]
    for i in range(3):
        pivot = next((j for j in range(i,3) if m[j][i]), None)
        if pivot is None: return None
        m[i],m[pivot] = m[pivot],m[i]
        z = m[i][i]
        m[i] = [x/z for x in m[i]]
        for j in range(3):
            if j != i:
                z = m[j][i]
                m[j] = [x-z*y for x,y in zip(m[j],m[i])]
    return tuple(r[-1] for r in m)

pts = set()
for rows in combinations(planes, 3):
    s = solve(rows)
    if s is None: continue
    u,v,t = s
    if u >= 0 and v >= 0 and 2*u+v <= 1 and 0 <= t <= 1:
        pts.add(s)
assert len(pts) == 8
for u,v,t in sorted(pts):
    a = (1-2*u-v)/4
    magnitudes = (a,a+u,a+u+v,3*a+2*u+v)
    edges = (u,v,Q(1))
    gap = Q(3,2)*sum(max(x-t,0) for x in edges) - sum(max(x-t,0) for x in magnitudes)
    assert gap >= 0
    print(u,v,t,gap)
print('PASS: all eight arrangement vertices; exact rational stop-loss gaps')
