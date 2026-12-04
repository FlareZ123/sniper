"""Exact arithmetic and adversarial-ranking diagnostics for the analytic star proof.
The manuscript, not finite word testing, proves the theorem for all n >= 10000.
"""
from fractions import Fraction as F
from random import Random


def walk(word, i, j):
    last = max(t for t, a in enumerate(word) if a == j)
    H, h = [], 0
    for t, a in enumerate(word):
        h += -1 if a == i else int(a == j and t != last)
        H.append(h)
    J = H.copy()
    for t in range(len(word) - 2, -1, -1):
        J[t] = max(J[t], J[t + 1])
    return H, J, last


def replay_lift(word, i, j):
    H, J, last = walk(word, i, j)
    pair = [t for t, a in enumerate(word) if a in (i, j)]
    slots = [[] for _ in range(len(pair) + 1)]
    for t, a in enumerate(word):
        if a not in (i, j):
            y = next(y for y in range(t, len(word)) if H[y] == J[t])
            slots[sum(p <= y for p in pair)].append(t)
    rank = slots[0].copy()
    for k, p in enumerate(pair):
        rank += [p] + slots[k + 1]
    m = len(word)
    score = {p: m - k for k, p in enumerate(rank)}
    # Every observer pick is sincere on the designated chronological allocation.
    assert all(score[t] > score[y] for t, a in enumerate(word) if a == i
               for y in range(t + 1, m))
    assert all(score[t] > score[last] for t, a in enumerate(word)
               if a == j and t != last)
    direct = sum(score[t] for t, a in enumerate(word) if a == j and t != last)
    direct -= sum(score[t] for t, a in enumerate(word) if a == i)
    assert direct == sum(H[t] if a in (i, j) else J[t]
                         for t, a in enumerate(word))
    bi, bj = word.count(i), word.count(j)
    assert sum(J) - direct <= (bi + bj) * (bj - 1)
    return H, J


def constants():
    N = 9999
    for b in range(5, 17):
        Bc, Bl = (2*b+1)*b, (2*b+1)*(b-1)
        K = Bl+2*b
        assert Bc <= 528 and Bl <= 495 and K+F(b+1, 2) <= 540
        assert F(Bc-b+4, 2) <= 260
        assert F((b-1)*(3*b-13), 8) >= 1
        assert 4*b-14 >= 6
        assert F(b-4, 3) > F(720*(b-4)+2107, N)
    assert 1-F(2214+540,N) > 0
    assert F(38,N) < F(1,4)
    assert F(68,1)+F(72,N) < 70
    assert F(188,1)/F(12,5) < 79
    assert F(1,50)-F(106+35,N) > 0
    # Verify both factorizations used in the proof on exact rational samples.
    for b in range(4,17):
        u=b-1
        for k in range(201):
            mu=F(b-1)+F(k,100)
            assert u*mu-mu*mu/2-(3*u-mu)**2/8 == (mu-u)*(9*u-5*mu)/8
            if b==4:
                assert 3*mu-mu*mu/2-(12-2*mu)**2/2 == F(5,2)*(mu-F(24,5))*(6-mu)


def main():
    constants()
    rng=Random(261202800)
    checked=0
    for _ in range(1000):
        b=rng.randint(3,16); n=rng.randint(2,7)
        w=[0]*b
        for i in range(1,n+1):
            w += [i]*rng.randint(b-1,b+1)
        rng.shuffle(w)
        t=[p for p,a in enumerate(w) if a==0][-2]
        X=t+1-(b-1); M=len(w)-b
        total=0
        for i in range(1,n+1):
            replay_lift(w,0,i)
            H,J=replay_lift(w,i,0)
            total += sum(J[p] for p,a in enumerate(w) if a!=0)
            checked += 2
        baseline=X*(n*(b-1)-X)+sum(n*(b-1)-s for s in range(X+1,M+1))
        assert total>=baseline
        assert baseline == n*(b-1)*M-F(M*M+X*X,2)+F(X-M,2)
    print(f'PASS exact constants, 2613 first and 201 second polynomial identities, {checked} adversarial arc replays, 1000 aggregate baselines')

if __name__=='__main__':
    main()
