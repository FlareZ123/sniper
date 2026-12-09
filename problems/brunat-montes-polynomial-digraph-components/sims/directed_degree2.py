#!/usr/bin/env python3
"""Exact degree-two directed counterexample certificate (uses certificate.Z)."""
from certificate import Z, ZERO, Q

MAPS=((Z(3),Z(1),Z(-6,1),Z(-2,1)),
      (Z(-1,2),Z(0,1),Z(3,-2),Z(0,-1)))

def image(j,x):
    a,b,c,d=MAPS[j]
    return (a*x+b)/(c*x+d)

def inverse(j,y):
    a,b,c,d=MAPS[j]
    return (d*y-b)/(-c*y+a)

def factor(j,x,y):
    a,b,c,d=MAPS[j]
    return (c*x+d)*y-a*x-b

def bfs(seed,expected):
    points=[seed]; seen={seed:0}; rows=[]
    for x in points:
        targets=[image(j,x) for j in range(2)]
        sources=[inverse(j,x) for j in range(2)]
        assert len(set(targets))==len(set(sources))==2
        assert x not in targets and x not in sources
        assert all(factor(j,x,y)==ZERO for j,y in enumerate(targets))
        assert all(factor(j,y,x)==ZERO for j,y in enumerate(sources))
        row=[]
        for y in targets:
            if y not in seen:
                seen[y]=len(points);points.append(y)
                assert len(points)<=expected
            row.append(seen[y])
        rows.append(row)
    assert len(points)==expected
    assert all(inverse(j,x) in seen for x in points for j in range(2))
    assert all(any(rows[k][j]==i for k in range(i) for j in range(2)) for i in range(1,expected))
    # Strong connectivity (the closure of finite permutations implies it already).
    for i in range(expected):
        seen_i={i}; queue=[i]
        for k in queue:
            for v in rows[k]:
                if v not in seen_i: seen_i.add(v);queue.append(v)
        assert len(seen_i)==expected
    return points,rows

def main():
    assert all(a*d-b*c!=ZERO for a,b,c,d in MAPS)
    assert all(c!=ZERO for a,b,c,d in MAPS)
    A,ar=bfs(Z(0),6); B,br=bfs(Z(Q(1,2)),12)
    assert set(A).isdisjoint(B)
    print('PASS: nonsingular strongly connected components of orders',len(A),len(B))
    for label,pts,rows in [('A',A,ar),('B',B,br)]:
        print(label)
        for j,(p,row) in enumerate(zip(pts,rows)):
            print(j,p.triple(),tuple(row))

if __name__=='__main__':main()
