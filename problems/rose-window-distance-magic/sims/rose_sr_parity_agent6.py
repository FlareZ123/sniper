#!/usr/bin/env python3
"""Exact diagnostics for the analytic exceptional Rose-window SR theorem."""
from itertools import product


def triples(a, b, c, d):
    f, g = (a, b, -a-b), (c, d, -c-d)
    H = tuple(f[(t+1) % 3] - g[(t-1) % 3] for t in range(3))
    K = tuple(g[(t+1) % 3] + f[(t-1) % 3] for t in range(3))
    return f, g, H, K


def F(i, e, f, g):
    s, t = i % 8, i % 3
    if s % 2 != e:
        return 0
    return (f[t], g[t], -f[t], -g[t])[(s-e)//2]


def primitive_row(is_A, i, e, a=8):
    vals = []
    for z in range(4):
        x = [0]*4
        x[z] = 1
        f, g, _, _ = triples(*x)
        vals.append(F(i,e,f,g) if is_A else
                    F(i+1-a,e,f,g) + F(i-1-a,e,f,g))
    return vals


def dot(a, b):
    return sum(x*y for x,y in zip(a,b))


def matmul(A, B):
    return [[dot(a,b) for b in zip(*B)] for a in A]


def main():
    residue_checks = 0
    cross_checks = 0
    for a,b,c,d in product(range(4), repeat=4):
        f,g,H,K = triples(a,b,c,d)
        T = sum(x*x for v in (f,g,H,K) for x in v)
        p,q = tuple(x%2 for x in f),tuple(x%2 for x in g)
        assert (T % 4 == 0) == (p == q)
        if p == q:
            assert T % 8 == (0 if not any(p) else 4)
            for t in range(3):
                assert f[t]+g[t]+H[t]+K[t] == -2*g[(t-1)%3]
        residue_checks += 1
    for a,b,c,d in product(range(-6,7), repeat=4):
        f,g,H,K = triples(a,b,c,d)
        if any(f[t]*g[t]*H[t]*K[t]==0 or abs(f[t])==abs(g[t])
               or abs(H[t])==abs(K[t]) for t in range(3)):
            continue
        for t in range(3):
            assert len({abs(f[t]),abs(g[t]),abs(H[t]),abs(K[t])})==4
        cross_checks += 1
    G = [[12,6,0,-6],[6,12,6,0],[0,6,12,6],[-6,0,6,12]]
    J = [[4,-2,0,2],[-2,4,-2,0],[0,-2,4,-2],[2,0,-2,4]]
    assert matmul(G,J)==[[24*int(i==j) for j in range(4)] for i in range(4)]
    for e in (0,1):
        Q=[primitive_row(A,i,e) for A in (True,False)
           for i in range(24) if i%2==(e if A else 1-e)]
        assert matmul(list(zip(*Q)),Q)==G
        assert all(x%2==0 for row in matmul(matmul(Q,J),list(zip(*Q))) for x in row)
    cases = 0
    checks = 0
    for mp,mm in [(3,1),(9,1),(3,5),(3,7),(9,5),(3,11),(15,7)]:
        m=mp*mm; n=8*m
        a=next(x for x in range(0,n,8) if (x-2)%mp==0 and (x+2)%mm==0)
        r=next(x for x in range(3,n,8) if (x-1)%m==0)
        c=next(x for x in range(1,2*m,2) if (2*x-a)%m==0)
        for e in (0,1):
            # Every primitive basis column is an actual kernel vector.
            A=[primitive_row(True,i,e,a) for i in range(n)]
            B=[primitive_row(False,i,e,a) for i in range(n)]
            for i in range(n):
                assert all(A[(i-1)%n][z]+A[(i+1)%n][z]+B[i][z]+B[(i-a)%n][z]==0 for z in range(4))
                assert all(B[(i-r)%n][z]+B[(i+r)%n][z]+A[i][z]+A[(i+a)%n][z]==0 for z in range(4))
                checks += 8
            # Integer-scaled projection parity recovers exactly the rook relation.
            V=[(i if isA else (i+c)%(2*m),1 if isA else -1,
                primitive_row(isA,i,e,a)) for isA in (True,False)
               for i in range(n) if i%2==(e if isA else 1-e)]
            reps=[v for v in V if v[1]==1 and v[0]<2*m]
            for j,eps,p in V:
                for k,eta,q in reps:
                    I=(j-k)%(2*mp)==0; L=(j-k)%(2*mm)==0
                    ordinary=eps*eta*(mp*I+mm*L-1)
                    primitive=dot(matmul([p],J)[0],q)
                    assert ((ordinary+primitive)%2==0)==(I!=L)
                    checks+=1
        cases+=1
    print(f'PASS residue identities={residue_checks}, injective offset cases={cross_checks}, Gram identities=2, parameter cases={cases}, kernel/projection checks={checks}')


if __name__=='__main__':
    main()
