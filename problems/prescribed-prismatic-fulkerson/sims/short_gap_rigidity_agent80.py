"""Exact diagnostics for short-gap and signed-rigidity theorems (Agent80)."""
import itertools
import math
import random


def sd(x, n):
    return (x + n // 2) % n - n // 2


def admissible_positions(positions, n):
    p = sorted(positions)
    return bool(p) and all((b-a) % 2 for a, b in zip(p, p[1:] + [p[0]+n]))


def pair_data(order, W):
    n = len(order)
    pos = [i for i, x in enumerate(order) if x in W]
    m = len(pos)
    gaps = [b-a for a,b in zip(pos,pos[1:]+[pos[0]+n])]
    phases = {i % 2 for i,x in enumerate(gaps) if x % 2 == 0}
    if len(phases) != 1:
        return None
    phase = next(iter(phases))
    return [(order[pos[i]], order[pos[(i+1)%m]], 1-gaps[i]%2)
            for i in range(phase,m,2)]


def pair_pass(R, B, W):
    e, f = pair_data(R,W), pair_data(B,W)
    if e is None or f is None:
        return False
    G = {u:[] for u in W}
    for u,v,c in e+f:
        G[u].append((v,c))
        G[v].append((u,c))
    bit = {}
    for u in W:
        if u in bit:
            continue
        bit[u] = 0
        todo = [u]
        while todo:
            v = todo.pop()
            for w,c in G[v]:
                z = bit[v]^c
                if w in bit:
                    if bit[w] != z:
                        return False
                else:
                    bit[w] = z
                    todo.append(w)
    return True


def check(q, test_residual=False):
    n = len(q)
    m = n//2
    p = [(pow(m,-1,n)*v)%n for v in q]
    def S(i,a):
        return sd(q[(i+a)%n]-q[i%n],n)
    def D(i,a,b):
        z = S(i,a)+S(i+a,b)-S(i,a+b)
        assert z % n == 0 and abs(z) <= n
        return z//n
    d = [S(i,1) for i in range(n)]
    assert sum(d)%n == 0
    k = sum(d)//n
    A = []
    B = []
    T = 0
    for i in range(n):
        row = []
        for a in range(1,n-1,2):
            v = D(i,1,a)
            assert bool(v) == admissible_positions((p[i],p[(i+1)%n],p[(i+1+a)%n]),n)
            row.append(v)
        A.append(sum(row))
        T += sum(bool(x) for x in row)
        B.append(sum(D(i,a,1) for a in range(1,n-1,2)))
    assert T == sum(map(abs,A))
    assert all(d[i]-k == 2*A[i]-B[i]-B[(i+1)%n] for i in range(n)),(q,d,k,A,B)
    assert sum(x!=k for x in d) <= 3*T
    assert sum(abs(x-k) for x in d) <= 4*T
    if n >= 7:
        assert T or any(D(i,3,a) for i in range(n) for a in range(1,n-3,2))
    E = {}
    for i,v in enumerate(d):
        E.setdefault(v,set()).add(q[i])
    support = any((x+m)%n in e for e in E.values() for x in e)
    if not support:
        assert T >= (m+3)//3
        if k == 0:
            assert T >= (n+2)//3
    if T == 0:
        assert all(x==k for x in d)
        t=abs(k)
        assert math.gcd(n,t)==1 and (n%(4*t)==1 or n%(4*t)==2*t-1),(n,t)
        assert support
    bad_residual = False
    if test_residual:
        R = tuple(range(n))
        B_order = tuple(sorted(R,key=p.__getitem__))
        X = set(R)
        ts = [set(s) for s in itertools.combinations(R,3)
              if admissible_positions(s,n) and admissible_positions([p[x] for x in s],n)]
        bad_residual = not any(pair_pass(R,B_order,X-t) for t in ts)
    return T,bad_residual


def main():
    for n in (5,7,9):
        N = zero = bad = 0
        for p in itertools.permutations(range(1,n)):
            if p[0]>p[-1]:
                continue
            q=(0,)+p
            T,bad_residual=check(q,True)
            N+=1
            zero+=T==0
            bad+=bad_residual
        print('exhaustive',n,N,'zero adjacent incidences',zero,'no balanced common-triple residual',bad,flush=True)
    rng=random.Random(80)
    for n in (11,13,17,31,61,101,201):
        for _ in range(100):
            check(tuple(rng.sample(range(n),n)))
        print('random',n,100,flush=True)
    count=0
    for n in range(5,1000,2):
        m=n//2
        for t in range(1,m+1):
            if math.gcd(n,t)!=1:
                continue
            no=all(t+sd(a*t,n)<=m for a in range(1,n-1,2))
            assert no==(n%(4*t)==1 or n%(4*t)==2*t-1),(n,t)
            count+=1
    print('all slope classifications n<1000 PASS:',count)


if __name__ == '__main__':
    main()
