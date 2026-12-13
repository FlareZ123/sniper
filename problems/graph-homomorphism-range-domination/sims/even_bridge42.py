"""Exact finite diagnostic for A42's even-bridge band and broom proof.
No finite parameter restriction is used by the analytic theorem.
"""
from itertools import product


def powers(w, n):
    p = [[[int(i == j) for j in range(w + 1)] for i in range(w + 1)]]
    for _ in range(n):
        prev = p[-1]
        p.append([[sum(prev[i][k] for k in (j-1, j+1) if 0 <= k <= w)
                   for j in range(w+1)] for i in range(w+1)])
    return p


def run():
    WMAX, TMAX = 15, 44
    pw = [powers(w, TMAX) for w in range(WMAX+1)]
    u = [[list(map(sum, p)) for p in P] for P in pw]
    gradients = bands = curvatures = brooms = 0
    for w in range(1, WMAX+1):
        for t in range(TMAX+1):
            v = u[w][t]
            old = u[w-1][t]
            lift = [old[min(i, w-i, (w-1)//2)] for i in range(w+1)]
            delta = [v[i]-lift[i] for i in range(w//2+1)]
            assert all(x >= 0 for x in delta)
            assert delta == sorted(delta)
            gradients += 1
    for a,b,d in product(range(1,12,2), range(1,12,2), range(2,14,2)):
        L = a+b+d
        last = {}
        for w in range(WMAX+1):
            K = [[u[w][a][i]*pw[w][d][i][j]*u[w][b][j]-pw[w][L][i][j]
                  for j in range(w+1)] for i in range(w+1)]
            for x,y in product(range(WMAX//2+1), repeat=2):
                val = sum(K[i][j] for i in range(x,w-x+1) for j in range(y,w-y+1))
                assert val >= last.get((x,y),0), (a,b,d,w,x,y,val)
                last[x,y] = val
                bands += 1
            if w >= 3 and w % 2:
                z = [sum(pw[w][d-1][i][j]*u[w][b][j] for j in range(1,w))
                     for i in range(w+1)]
                base = sum(pw[w][d+b-2][1][j] for j in range(1,w))
                assert 2*z[1]-z[0]-z[2] <= base
                curvatures += 1
    # Direct actual attachment profiles: products of path counts.
    attach = [(),(1,),(3,),(5,),(1,1),(1,3),(3,3),(1,1,1),(2,3)]
    for a,b,d in product(range(1,8,2), range(1,8,2), range(2,10,2)):
        L=a+b+d
        for x,y in product(attach, repeat=2):
            last=0
            for w in range(1,10):
                from math import prod
                f=[prod(u[w][t][i] for t in x) for i in range(w+1)]
                g=[prod(u[w][t][i] for t in y) for i in range(w+1)]
                val=sum(f[i]*(u[w][a][i]*pw[w][d][i][j]*u[w][b][j]-pw[w][L][i][j])*g[j]
                        for i in range(w+1) for j in range(w+1))
                assert val>=last, (a,b,d,x,y,w)
                last=val
                brooms+=1
    # Literal counterexample: X singleton; Y a three-leaf star pinned at a leaf.
    # Its profile at width two is (4,2,4). The counts C_2 are 30 versus 38.
    K=[[u[2][1][i]*pw[2][2][i][j]*u[2][1][j]-pw[2][4][i][j]
        for j in range(3)] for i in range(3)]
    assert sum(K[i][j]*[4,2,4][j] for i in range(3) for j in range(3)) == -8
    print('PASS', gradients, 'gradient increments;', bands, 'band transitions;',
          curvatures, 'curvature bounds;', brooms, 'actual broom transitions;',
          'arbitrary-attachment obstruction -8')


if __name__ == '__main__':
    run()
