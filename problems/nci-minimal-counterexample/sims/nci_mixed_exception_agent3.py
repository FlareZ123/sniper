#!/usr/bin/env python3
"""Mixed-sign antichain scheduling: exact planning and literal replay.
Uses the unchanged lifting engine in nci_weighted_exception_agent3.py.
No reachability BFS; subset-sum is used only for zero-balance certificates.
"""
from nci_weighted_exception_agent3 import (
    bits, chi, adjust_chi, LiteralGame, TwoLayer, Antichain,
    simplex_facets, set_weight,
)
import random


def data(a):
    q, g = a.q, a.g
    A, Y = set(bits(a.A)), set(bits(a.Y))
    H = {y: set(bits(g.down[y] & a.A)) for y in Y}
    J = {x: {y for y in Y if x in H[y]} for x in A}
    assert all(H.values())
    for y in Y:
        for z in Y - {y}:
            assert q.guard(y, q.w[z])
        for x in A - H[y]:
            assert q.guard(x, q.w[y])
    return A, Y, H, J


def zero_order(q, rows, b):
    """Absolute-zero singleton ordering; checks both endpoint hypotheses."""
    rem = set(rows)
    end = b + sum(q.w[y] for y in rem)
    assert all(q.guard(y, b) and q.guard(y, end-q.w[y]) for y in rem)
    order = []
    while rem:
        p = {y for y in rem if q.w[y] > 0}
        n = {y for y in rem if q.w[y] < 0}
        y = min((p if b <= 0 else n) if p and n else rem)
        assert q.guard(y, b)
        b += q.w[y]
        rem.remove(y)
        order.append(y)
    assert b == end
    return order


def exact_subset(q, avail, target):
    dp = {0: ()}
    for y in sorted(avail):
        for s, chosen in list(dp.items()):
            dp.setdefault(s+q.w[y], chosen+(y,))
    return dp.get(target)


def zero_plan(a, A, Y, H):
    """Greedy closure for zero-balance, completed-credit-only plans."""
    left = set(A)
    out = []
    while left:
        for x in sorted(left):
            avail = {y for y in Y if H[y] & left == {x}}
            Q = exact_subset(a.q, avail, -a.q.w[x])
            if Q is not None:
                out.append((x, Q))
                left.remove(x)
                break
        else:
            return None
    return out


def deficits(q, Y, H, order, sign, theta):
    # sign is the atom sign. theta=1 chooses negative at zero.
    left = set(order)
    ds, costs = [], []
    for x in order:
        c = sign*q.w[x]
        credit = sum(-sign*q.w[y] for y in Y
                     if sign*q.w[y] < 0 and H[y] & left == {x})
        ds.append(max(0, c-credit))
        costs.append(c)
        left.remove(x)
    D = L = tail = sum(ds)
    offset = theta-1 if sign == -1 else -theta
    for c, d in zip(costs, ds):
        tail -= d
        L = max(L, c+offset+tail)
    return D, L


def mixed_plan(a, A, Y, H, J, neg, pos, theta):
    """Two-sided certificate, plus exact local acceptance if uniform bounds fail."""
    q = a.q
    dm, lm = deficits(q, Y, H, neg, -1, theta)
    dp, lp = deficits(q, Y, H, pos, 1, theta)
    guaranteed = all(q.M[x] >= lm and q.Kx[x] >= lp for x in A | Y)
    neg, pos = list(neg), list(pos)
    left = set(A)
    keep = set()
    plan = []
    b = 0

    def step(x, Q=()):
        nonlocal b
        Q = set(Q)
        assert Q <= J[x] and all(H[y] & left == {x} for y in Q)
        if not q.guard(x, b):
            return False
        bp = b + q.w[x] + sum(q.w[y] for y in Q)
        if not all(q.guard(y, bp) for y in J[x]-Q):
            return False
        assert not keep & J[x]
        keep.update(Q)
        plan.append((x, tuple(sorted(Q))))
        left.remove(x)
        b = bp
        return True

    def fail():
        assert not guaranteed, ('uniform certificate failed', dm,lm,dp,lp)
        return None, guaranteed, (dm,lm,dp,lp)

    for x in sorted(A-set(neg)-set(pos)):
        if not step(x):
            return fail()
    while neg and pos:
        take_pos = b < 0 or (b == 0 and theta == 0)
        if not step((pos if take_pos else neg).pop(0)):
            return fail()
    sign = -1 if neg else 1
    for x in neg or pos:
        Q = []
        t = -sign*(b+q.w[x])
        for y in sorted(J[x]):
            if t >= 0:
                break
            if sign*q.w[y] < 0 and H[y] & left == {x}:
                Q.append(y)
                t += -sign*q.w[y]
        if not step(x, Q):
            return fail()
    if not all(q.guard(y, b) for y in Y-keep):
        return fail()
    assert not left
    return plan, guaranteed, (dm,lm,dp,lp)


def replay(a, plan, A, Y, H, J):
    q, g = a.q, a.g
    left = set(A)
    for x, Q in plan:
        Q = set(Q)
        assert x in left and all(H[y] & left == {x} for y in Q)
        assert not any(g.state >> y & 1 for y in J[x])
        b = q.W(g.state)
        bp = b+q.w[x]+sum(q.w[y] for y in Q)
        order = zero_order(q, J[x]-Q, bp)
        a.add_atom(x)
        for y in reversed(order):
            a.set_y(y, False)
        assert q.W(g.state) == bp
        left.remove(x)
    assert not left
    rem = {y for y in Y if not g.state >> y & 1}
    for y in zero_order(q, rem, q.W(g.state)):
        a.set_y(y, True)
    a.finish()
    assert sorted(x for x,p in g.word if x in A and p) == sorted(A)
    assert not any(x in A and not p for x,p in g.word)
    return len(g.word)


def game(F):
    return Antichain(TwoLayer(LiteralGame.from_facets(F)))


def connected_example(t):
    # Suspension of the triangular bipyramid, then add a tetrahedron
    # along the missing equatorial triangle boundary and t along edge 01.
    F = [sum(1<<v for v in (i,j,u,s))
         for i,j in ((0,1),(1,2),(0,2)) for u in (3,4) for s in (5,6)]
    F.append(1|2|4|(1<<7))
    F.extend(1|2|(1<<(8+2*j))|(1<<(9+2*j)) for j in range(t))
    assert chi(F) == 1
    a = game(F)
    A,Y,H,J = data(a)
    assert min(a.q.w[y] for y in Y) == -t
    assert max(a.q.w[y] for y in Y) == 1
    assert sorted(a.q.w[x] for x in A if a.q.w[x]) == [-1]*4
    p = zero_plan(a,A,Y,H)
    assert p is not None
    return len(a.g.rows),len(A),len(Y),replay(a,p,A,Y,H,J)


def structured(rng, index):
    F = adjust_chi(simplex_facets(6,5))
    q0 = TwoLayer(LiteralGame.from_facets(F))
    keep = [7,28,49]
    target = {s:v for s,v in zip(keep,(3,-2,(-1)**index*4))}
    vals = [-3,-2,-1,1,2,3] if index%2 else [-3,-3,-1,1,2,1]
    for i,v in enumerate(vals):
        target[1<<i] = v
    for x in bits(q0.P):
        s=q0.g.rows[x]
        set_weight(F,s,q0.w[x],target.get(s,0))
    F=adjust_chi(F,extra_cycles=5)
    a=game(F)
    A,Y,H,J=data(a)
    assert {a.g.rows[x]:a.q.w[x] for x in Y} == {s:target[s] for s in keep}
    assert all(a.q.w[a.g.rows.index(s)]==v for s,v in target.items())
    n=[x for x in A if a.q.w[x]<0]
    p=[x for x in A if a.q.w[x]>0]
    rng.shuffle(n); rng.shuffle(p)
    plan, cert, bounds=mixed_plan(a,A,Y,H,J,n,p,index%2)
    assert cert and plan is not None
    return len(a.g.rows),bounds,replay(a,plan,A,Y,H,J)


def test():
    rng=random.Random(351305)
    counts=[0]*7
    totalword=maxword=0
    for _ in range(600):
        n=rng.randrange(5,11)
        F=[rng.randrange(1,1<<n) for _ in range(rng.randrange(5,18))]
        F=[f for f in F if f.bit_count()<=4]
        if not F: continue
        F=adjust_chi(F,extra_cycles=rng.randrange(4))
        a=game(F)
        A,Y,H,J=data(a)
        if not (any(a.q.w[y]>0 for y in Y) and any(a.q.w[y]<0 for y in Y)):
            continue
        counts[0]+=1
        counts[1]+=any(a.q.w[x] for x in A)
        p=zero_plan(a,A,Y,H)
        if p is not None:
            counts[2]+=1
            w=replay(a,p,A,Y,H,J)
            totalword+=w; maxword=max(maxword,w)
        for theta in (0,1):
            a=game(F)
            A,Y,H,J=data(a)
            n=[x for x in A if a.q.w[x]<0]
            p=[x for x in A if a.q.w[x]>0]
            rng.shuffle(n); rng.shuffle(p)
            plan,cert,_=mixed_plan(a,A,Y,H,J,n,p,theta)
            counts[3]+=cert
            if plan is None:
                counts[4]+=1
                continue
            counts[5]+=1
            counts[6]+=not cert
            w=replay(a,plan,A,Y,H,J)
            totalword+=w; maxword=max(maxword,w)
    print('random mixed,nonzero-atom,zero-plan,certified,local-reject,local-pass,extra-pass',counts,'moves',totalword,'maxword',maxword)
    for i in range(4):
        print('structured',i,structured(rng,i),flush=True)
    for t in (1,2,5,12):
        print('connected',t,connected_example(t),flush=True)
    print('PASS',flush=True)

if __name__=='__main__':
    test()
