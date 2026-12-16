"""Exact replay of a 17-landmark resolving set for J(34,17).
No MILP solver or floating-point computation is required for verification.
"""
from itertools import product

# Columns of the four-dimensional odd-parity Walsh detecting core.
COLS = [(S, i) for S in range(1, 16) for i in range(S.bit_count())]
FLIPS = {(2,0), (3,1), (5,1), (7,2), (8,0), (9,1), (10,0), (10,1),
         (11,0), (11,1), (13,2), (14,0), (14,1), (15,0), (15,1), (15,2)}
WORDS = [[1], [2], [2], [1,2], [4], [4], [1,4], [2], [2,4], [1], [1,7],
         [1,2,4,7], [8], [8], [1,8], [8], [2,8], [1], [2,11], [1,2,8,11],
         [8], [4,8], [1], [8,13], [1,4,8,13], [4], [4,8], [2,4,8,14],
         [11], [11,14], [1,4,7,8], [1,2,4,7,8,11,13,14]]


def witness():
    assert len(COLS) == len(WORDS) == 32
    for (S, i), W in zip(COLS, WORDS):
        assert len(set(W)) == len(W) == 2**i
        assert all(w & S == w and w.bit_count() % 2 == 1 for w in W)
    core = [[int(((x&S) in W) ^ ((S,i) in FLIPS))
             for (S,i), W in zip(COLS, WORDS)] for x in range(16)]
    assert all(15 <= sum(r) <= 17 for r in core)
    assert sum(core[0]) == 16
    rows = [r+[int(sum(r)<17), int(sum(r)<16)] for r in core]
    rows.append(core[0]+[0,1])
    assert len(rows) == len(set(map(tuple,rows))) == 17
    assert all(len(r) == 34 and sum(r) == 17 for r in rows)
    # Relabel: pads first, then reverse column order for triangular pruning.
    perm = [32,33] + list(range(31,-1,-1))
    return [[r[j] for j in perm] for r in rows]


def reduced_system(rows):
    raw = rows + [[1]*34]
    # Coefficients of integer combinations of actual incidence equations.
    T = [[int(j==0)-int(j==16) for j in range(18)],
         [int(j==17) for j in range(18)],
         [int(j==0) for j in range(18)]]
    for S in range(16):
        c = [(-1 if (x&S).bit_count()%2 else 1) for x in range(16)]
        c[0] -= sum(c)
        T.append(c+[0,0])
    R = [[sum(c*raw[j][i] for j,c in enumerate(t)) for i in range(34)] for t in T]
    return raw,T,R


def vector_check(R):
    cols = list(zip(*R))
    slack = [[sum(abs(x) for x in r[i:]) for r in R] for i in range(35)]
    visits = [0]*35
    solutions = []
    def dfs(i,t,d):
        visits[i] += 1
        if any(abs(a)>b for a,b in zip(t,slack[i])):
            return
        if i==34:
            solutions.append(d)
            return
        for a in (-1,0,1):
            dfs(i+1,[u-a*v for u,v in zip(t,cols[i])],d+[a])
    dfs(0,[0]*len(R),[])
    assert solutions == [[0]*34]
    assert sum(visits) == 11101
    return sum(visits)


def scalar_check(raw,T,R):
    order = [0]+list(range(18,3,-1))+[2,1,3]
    base = 32
    c = [sum(T[r][j]*base**(18-i) for i,r in enumerate(order)) for j in range(18)]
    w = [sum(a*r[j] for a,r in zip(c,raw)) for j in range(34)]
    assert w == [sum(R[r][j]*base**(18-i) for i,r in enumerate(order)) for j in range(34)]
    slack = [sum(abs(x) for x in w[i:]) for i in range(35)]
    solutions = []
    visits = 0
    def dfs(i,t,d):
        nonlocal visits
        visits += 1
        if abs(t)>slack[i]:
            return
        if i==34:
            solutions.append(d)
            return
        for a in (-1,0,1):
            dfs(i+1,t-a*w[i],d+[a])
    dfs(0,0,[])
    assert solutions == [[0]*34]
    assert visits == 52915
    return visits,c,w


if __name__ == '__main__':
    rows=witness()
    raw,T,R=reduced_system(rows)
    print('legal rows (relabeled 34-point ground set):')
    for r in rows:
        print(''.join(map(str,r)))
    print('vector interval nodes:', vector_check(R))
    visits,c,w=scalar_check(raw,T,R)
    print('scalar interval nodes:',visits)
    print('combo weights:',c)
    print('scalar signature:',w)
    print('only the all-zero signed ternary solution: PASS')
