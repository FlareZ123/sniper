"""Exact rational diagnostics for projective-pair bound; not a premise of proof."""
from fractions import Fraction as F
from itertools import combinations
from random import Random

def transpose(a):
    return list(map(list, zip(*a)))


def mul(a, b):
    bt = transpose(b)
    return [[sum(x*y for x,y in zip(row,col)) for col in bt] for row in a]


def inv(a):
    n = len(a)
    b = [[F(x) for x in row] + [F(i == j) for j in range(n)] for i,row in enumerate(a)]
    for i in range(n):
        j = next(j for j in range(i,n) if b[j][i])
        b[i],b[j] = b[j],b[i]
        b[i] = [x/b[i][i] for x in b[i]]
        for j in range(n):
            if j != i:
                c = b[j][i]
                b[j] = [x-c*y for x,y in zip(b[j],b[i])]
    return [row[n:] for row in b]


def check(p, r, equality=False):
    n = len(p)
    assert sum(p[i][i] for i in range(n)) == r
    pos = [i for i in range(n) if p[i][i]]
    w = {i:p[i][i] for i in pos}
    prob = {i:w[i]/r for i in pos}
    h = {i:1/w[i] for i in pos}
    dot = {(i,j):(r*p[i][j]**2/(w[i]*w[j])-1)/(r-1) for i in pos for j in pos}
    c = {(i,j):prob[i]*prob[j]*(1-dot[i,j]) for i in pos for j in pos}
    assert all(v>=0 for v in c.values())
    assert all(c[i,i]==0 and sum(c[i,j] for j in pos)==prob[i] for i in pos)
    H = F(len(pos),r)
    assert sum(c[i,j]*h[i]*h[j] for i in pos for j in pos) <= H**2
    moment = sum(prob[i]*prob[j]*dot[i,j]**2 for i in pos for j in pos)
    E = sum(c[i,j]*(1-p[i][j]**2/(w[i]*w[j])) for i in pos for j in pos)
    assert E == F(r-1,r)*(1+moment)
    m = min(n,r*(r+1)//2)
    q = F(r,n)
    beta = F(r-1,r)*F(m,m-1)
    assert E >= beta
    for t in (F(1,100),F(1,3),F(1),F(17)):
        G = (2*t+2*q)/(t*t+2*t*q+beta*q*q)
        actual = min((2*t+p[i][i]+p[j][j]) / ((t+p[i][i])*(t+p[j][j])-p[i][j]**2) for i,j in combinations(range(n),2))
        assert actual <= G
        if equality:
            assert actual == G


def rank7(reps):
    # 28 centered two-subset vectors in the seven-dimensional sum-zero space.
    pairs = list(map(set,combinations(range(8),2)))*reps
    return [[F(2*len(s&t)-1,12*reps) for t in pairs] for s in pairs]


def simplex(r,reps):
    ids = list(range(r+1))*reps
    return [[F(r if i==j else -1,(r+1)*reps) for j in ids] for i in ids]


rng = Random(20261208)
count = 0
for n in range(3,13):
    for r in range(2,n):
        for trial in range(3):
            # Identity block guarantees full column rank; include zero rows.
            a = [[F(i==j) for j in range(r)] for i in range(r)]
            a += [[F(rng.randint(-3,3)) for _ in range(r)] for _ in range(n-r)]
            if trial==0:
                a[-1] = [F(0)]*r
            at = transpose(a)
            check(mul(mul(a,inv(mul(at,a))),at),r)
            count += 1
for r in range(2,9):
    check(simplex(r,1),r,True)
    if r==2:
        check(simplex(r,3),r,True)
for reps in (1,2,3):
    p = rank7(reps)
    if reps==1:
        assert mul(p,p)==p
    check(p,7,True)
print(f'PASS: {count} rational projections (including zero rows), 11 exact ETF/repetition cases; 4 contrasts per case')
