#!/usr/bin/env python3
"""Independent literal graph replay of A108's three-copy construction.

No author code is imported. Edges are selected by a predicate on labelled
vertices. An automatically refined equitable partition reduces the rational
linear solve, after which EVERY original vertex equation is checked.
"""
from fractions import Fraction as F
from math import lcm
from collections import deque
import json


def solve_integer(a, b):
    n = len(b)
    z = [list(row)+[rhs] for row, rhs in zip(a,b)]
    old = 1
    for k in range(n-1):
        pivot = z[k][k]
        assert pivot != 0
        for i in range(k+1,n):
            a_ik = z[i][k]
            for j in range(k+1,n+1):
                numerator = pivot*z[i][j]-a_ik*z[k][j]
                assert numerator % old == 0
                z[i][j] = numerator//old
            z[i][k] = 0
        old = pivot
    x = [F(0)]*n
    for i in range(n-1,-1,-1):
        x[i] = (F(z[i][n])-sum(z[i][j]*x[j] for j in range(i+1,n)))/z[i][i]
    assert all(sum(a[i][j]*x[j] for j in range(n)) == b[i] for i in range(n))
    return x


def construct(m, anchors, digits):
    assert m >= 5 and len(digits) == m
    sizes = [3]+[1]*(m-3)+[2,2]
    sides = [[],[]]
    groups = []
    for position in range(1,m+1):
        side = (position-1)%2
        copies = []
        for copy in range(2 if position == m else 3):
            labels = [('p',position,copy,ell) for ell in range(sizes[position-1])]
            sides[side].extend(labels)
            copies.append(labels)
        groups.append(copies)
    special = [('v',0,0,ell) for ell in range(3)]
    sides[1].extend(special)
    for side in range(2):
        sides[side].extend(('a',0,0,j) for j in range(anchors))
        sides[side].append(('r',0,0,0))
    N = max(map(len,sides))
    assert N == anchors+(3*m)//2+10
    for side in range(2):
        sides[side].extend(('pad',0,0,j) for j in range(N-len(sides[side])))
    local = [{label:i for i,label in enumerate(side)} for side in sides]

    def untrimmed(row, col):
        if row[0] == col[0] == 'p' and abs(row[1]-col[1]) == 1:
            prev, nxt = (row,col) if row[1] < col[1] else (col,row)
            if nxt[1] == m:
                if prev[2] == 2:
                    return prev[3] == nxt[3]
                return prev[2] == nxt[2]
            return prev[2] == nxt[2]
        if row[0] == 'p' and row[1] == 1 and col[0] == 'v':
            return row[3] == col[3]
        return True

    raw = [(i,j) for i,row in enumerate(sides[0]) for j,col in enumerate(sides[1])
           if untrimmed(row,col)]
    deg_raw = [[0]*N for _ in range(2)]
    for i,j in raw:
        deg_raw[0][i] += 1
        deg_raw[1][j] += 1
    delta = []
    for i,gg in enumerate(groups):
        side = i%2
        degrees = {deg_raw[side][local[side][vertex]] for group in gg for vertex in group}
        assert len(degrees) == 1
        delta.append(N-degrees.pop())
    assert delta == [4,8]+[4]*(m-5)+[6,4,3]
    word = [N-9-digit for digit in digits]
    omitted = []
    cursors = [0,0]
    for i,w in enumerate(word):
        opposite = 1-i%2
        count = N-delta[i]-w
        assert 0 <= count < anchors
        omitted.append({(cursors[opposite]+j)%anchors for j in range(count)})
        cursors[opposite] += count
    def present(row,col):
        if not untrimmed(row,col):
            return False
        if row[0] == 'p' and col[0] == 'a' and col[3] in omitted[row[1]-1]:
            return False
        if col[0] == 'p' and row[0] == 'a' and row[3] in omitted[col[1]-1]:
            return False
        return True
    support = [{j for j,col in enumerate(sides[1]) if present(row,col)} for row in sides[0]]
    adj = [set() for _ in range(2*N)]
    for i,neighbors in enumerate(support):
        for j in neighbors:
            adj[i].add(N+j)
            adj[N+j].add(i)
    degree = list(map(len,adj))
    assert min(degree)*10 >= 9*N
    b = [3]*(2*N)
    for vertex in groups[0][0]:
        b[local[0][vertex]] = 2
    for vertex in special:
        b[N+local[1][vertex]] = 2
    assert sum(b[:N]) == sum(b[N:]) == 3*N-3
    for i,gg in enumerate(groups):
        side = i%2
        assert all(degree[side*N+local[side][v]] == word[i] for g in gg for v in g)

    # Equitable refinement, independent of the intended group symmetries.
    keys = [(v//N,b[v]) for v in range(2*N)]
    def class_ids(seq):
        ids = {}
        return [ids.setdefault(key,len(ids)) for key in seq]
    cls = class_ids(keys)
    while True:
        count = max(cls)+1
        signatures = []
        for v in range(2*N):
            counts = [0]*count
            for neighbor in adj[v]:
                counts[cls[neighbor]] += 1
            signatures.append((cls[v],tuple(counts)))
        new = class_ids(signatures)
        if new == cls:
            break
        cls = new
    count = max(cls)+1
    cells = [[v for v in range(2*N) if cls[v] == c] for c in range(count)]
    qmat = [[0]*count for _ in range(count)]
    qb = []
    for c,cell in enumerate(cells):
        v = cell[0]
        qmat[c][c] = degree[v]
        for neighbor in adj[v]:
            qmat[c][cls[neighbor]] += 1
        qb.append(b[v])
    ground = cls[2*N-1]
    ungrounded = [c for c in range(count) if c != ground]
    reduced = [[qmat[c][d] for d in ungrounded] for c in ungrounded]
    x = solve_integer(reduced,[qb[c] for c in ungrounded])
    xp = [F(0)]*count
    for c,value in zip(ungrounded,x):
        xp[c] = value/3
    potentials = [xp[cls[v]] for v in range(2*N)]
    # All literal equations, including the omitted grounded equation.
    assert all(degree[v]*potentials[v]+sum(potentials[j] for j in adj[v]) == F(b[v],3)
               for v in range(2*N))
    u,v = potentials[:N],potentials[N:]
    shift = (min(v)-min(u))/2
    u = [x+shift for x in u]
    v = [x-shift for x in v]
    assert min(u) == min(v) >= F(1,18*N)
    assert max(u+v) <= F(10,9*N) and max(u+v) < F(1,30)
    gp = []
    for i,gg in enumerate(groups):
        side = i%2
        pot = (u,v)[side]
        vals = []
        for g in gg:
            values = {pot[local[side][vertex]] for vertex in g}
            assert len(values) == 1
            vals.append(values.pop())
        gp.append(vals)
    assert len({v[local[1][vertex]] for vertex in special}) == 1

    # Exactly one three-edge matching is replaced by the K3,3 chain gadget.
    U = [local[0][vertex] for vertex in groups[0][0]]
    V = [local[1][vertex] for vertex in special]
    for i,j in zip(U,V):
        assert j in support[i]
        support[i].remove(j)
    e = (u[U[0]]+v[V[0]])/3+F(1,9)
    f = F(2,9)-(u[U[0]]+v[V[0]])/3
    newrow = e-v[V[0]]
    newcol = e-u[U[0]]
    assert min(newrow,newcol,f) > 0
    n = N+3
    for i in U:
        support[i].update(range(N,n))
    support.extend([set(V)|set(range(N,n)) for _ in range(3)])
    ur = u+[newrow]*3
    vc = v+[newcol]*3
    E = [{j:ur[i]+vc[j] for j in neighbors} for i,neighbors in enumerate(support)]
    assert all(sum(row.values()) == 1 for row in E)
    colsum = [F(0)]*n
    L = 1
    norm = F(0)
    fullgraph = [set() for _ in range(2*n)]
    for i,row in enumerate(E):
        for j,value in row.items():
            assert value > 0
            colsum[j] += value
            norm += value*value
            L = lcm(L,value.denominator)
            fullgraph[i].add(n+j)
            fullgraph[n+j].add(i)
    assert colsum == [F(1)]*n
    assert norm == sum(ur)+sum(vc)
    seen = {0}
    queue = deque([0])
    while queue:
        for vertex in fullgraph[queue.popleft()]:
            if vertex not in seen:
                seen.add(vertex)
                queue.append(vertex)
    assert len(seen) == 2*n
    matching = [-1]*n
    def augment(i,visited):
        for j in support[i]:
            if j in visited:
                continue
            visited.add(j)
            if matching[j] < 0 or augment(matching[j],visited):
                matching[j] = i
                return True
        return False
    assert all(augment(i,set()) for i in range(n))
    assert sum(E[i][j] for j,i in enumerate(matching)) == norm

    x = [g[1]-g[0] for g in gp]
    y = [g[0]+g[1]-2*g[2] for g in gp[:-1]]
    for i in range(m):
        value = word[i]*x[i]
        if i:
            value += sizes[i-1]*x[i-1]
        if i+1 < m:
            value += sizes[i+1]*x[i+1]
        assert value == (F(1,3) if i == 0 else 0)
    for i in range(m-1):
        value = word[i]*y[i]
        if i:
            value += sizes[i-1]*y[i-1]
        if i+1 < m-1:
            value += sizes[i+1]*y[i+1]
        assert value == (F(-1,3) if i == 0 else 0)
    P = [1,word[0]]
    for i in range(1,m):
        P.append(word[i]*P[-1]-sizes[i-1]*sizes[i]*P[-2])
        assert P[-1] > 4*P[-2]
    assert x[-1] == F((-1)**(m-1)*2,P[-1])
    assert y[-1] == F((-1)**(m-1),P[-2])
    def actual(i,copy):
        side = i%2
        vertex = local[side][groups[i][copy][0]]
        anchor = local[1-side][('r',0,0,0)]
        return E[vertex][anchor] if side == 0 else E[anchor][vertex]
    assert actual(m-1,1)-actual(m-1,0) == x[-1]
    assert actual(m-2,0)+actual(m-2,1)-2*actual(m-2,2) == y[-1]
    assert (2*L)%P[-1] == 0 and L%P[-2] == 0
    p,q = P[-1],P[-2]
    recovered = []
    for i in range(m-1,-1,-1):
        digit = (p+q-1)//q
        recovered.append(digit)
        if i:
            a = digit*q-p
            h = sizes[i-1]*sizes[i]
            assert a%h == 0
            p,q = q,a//h
    assert recovered[::-1] == word
    return {'m':m,'anchors_each_side':anchors,'main_order':N,'final_order':n,
            'word':word,'deleted_degrees':delta,'minimum_degree':min(degree),
            'equitable_classes':count,'edges':sum(map(len,E)),
            'minimum_potential':str(min(ur+vc)),'lcd_bits':L.bit_length(),
            'continuant_pair':P[-2:]}


if __name__ == '__main__':
    results = [construct(m,100,[(i+k)%2 for i in range(m)])
               for m in (5,6,7,8) for k in range(2)]
    print(json.dumps({'status':'PASS','cases':len(results),
        'method':'Independent edge predicate, equitable refinement, literal vertex and matrix checks',
        'checks':['all literal reduced vertex equations','density and rational positive gauge',
                  'group constancy','both full tridiagonal mode systems',
                  'all final rational margins and positive extension','connected final support',
                  'actual perfect matching and Frobenius identity',
                  'two literal entry-combination witnesses and LCD divisibility',
                  'weighted ceiling word recovery'],
        'results':results},indent=2))
