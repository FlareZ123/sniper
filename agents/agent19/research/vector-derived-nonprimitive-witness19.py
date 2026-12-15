#!/usr/bin/env python3
"""Exhaustive rank-one co-cyclic model for primitive root collisions.

R=Z_3[T]/(T^3+3T^2+3T), J=(3T^2) <= U=(3,T^2), and
W^vee=R/J. In dual coordinates W=Z/9<w> + Z/9<c> + Z/3<e>,
A=<a0=3w,a1=-3c>, with E=<g=1+T> acting by
T(w)=3w, T(c)=-w-3c+e, T(e)=3w-3c.

Every E-equivariant alternating bracket W/A x W/A -> A is determined by
three parameters lambda,q,s in F_3:
  [c,w]=lambda*a1+q*a0, [c,e]=lambda*a1+s*a0, [e,w]=lambda*a0.
The derived-image condition is lambda != 0. Exhaustively enumerate all
18 such brackets. A collision c and c+b both having order-three lifts occurs
exactly when lambda=2 and q=s. In all three collision cases, both translated
subgroups have centralizer C3 x C3, hence are nonprimitive. This is not a
counterexample to the theorem; it is a finite verification of the
primitivity-sensitive obstruction in this allowed co-cyclic module.
"""
from itertools import product

MODS = (9, 9, 3)
ZERO = (0, 0, 0)
W = list(product(range(9), range(9), range(3)))
LAM, Q, S = 2, 0, 0

def norm(v):
    return tuple(a % m for a, m in zip(v, MODS))

def add(a, b):
    return norm(tuple(x + y for x, y in zip(a, b)))

def scale(k, a):
    return norm(tuple(k * x for x in a))

def T(v):
    w, c, e = v
    return add(add(scale(w, (3, 0, 0)), scale(c, (-1, -3, 1))),
               scale(e, (3, -3, 0)))

def g(v):
    return add(v, T(v))

def g2(v):
    return g(g(v))

def bracket(u, v):
    uw, uc, ue = u
    vw, vc, ve = v
    a0 = (LAM * (ue * vw - uw * ve)
          + Q * (uc * vw - uw * vc)
          + S * (uc * ve - ue * vc)) % 3
    a1 = (LAM * (uc * vw - uw * vc + uc * ve - ue * vc)) % 3
    return (3 * a0, -3 * a1, 0)

def cprod(u, v):
    # BCH product x*y=x+y+(1/2)[x,y], with 1/2=2 in F_3.
    return add(add(u, v), scale(2, bracket(u, v)))

def cube_lift(v):
    return cprod(cprod(v, g(v)), g2(v))

def gpow(v, n):
    for _ in range(n % 3):
        v = g(v)
    return v

def hprod(x, y):
    u, i = x
    v, j = y
    return (cprod(u, gpow(v, i)), (i + j) % 3)

def all_h():
    return [(v, i) for v in W for i in range(3)]

def centralizer(generators):
    return [h for h in all_h()
            if all(hprod(h, z) == hprod(z, h) for z in generators)]

def centralizer_C(lift):
    x = (lift, 1)
    return [v for v in W if hprod((v, 0), x) == hprod(x, (v, 0))]

def order_c(v):
    y = ZERO
    for k in range(1, 100):
        y = cprod(y, v)
        if y == ZERO:
            return k
    raise AssertionError("C-element order search exceeded bound")

def is_cyclic_subgroup(elements):
    return any(order_c(v) == len(elements) for v in elements)

def order_h(x):
    y = (ZERO, 0)
    for k in range(1, 100):
        y = hprod(y, x)
        if y == (ZERO, 0):
            return k
    raise AssertionError("order search exceeded bound")

def dual_g(v):
    p, q, r = v
    return (7 * p % 9, (p + q + 6 * r) % 9, (q + r) % 3)

def dual_T(v):
    gv = dual_g(v)
    return ((gv[0] - v[0]) % 9, (gv[1] - v[1]) % 9, (gv[2] - v[2]) % 3)

def verify_bracket_and_group(lam, q, s, a0, a1, b, c, w, e):
    global LAM, Q, S
    LAM, Q, S = lam, q, s

    # Alternation, centrality of A, bilinearity, and E-equivariance.
    basis = (w, c, e)
    for u in W:
        assert bracket(u, u) == ZERO
        assert bracket(u, a0) == ZERO and bracket(u, a1) == ZERO
    for u in W:
        for v in W:
            assert bracket(g(u), g(v)) == g(bracket(u, v))
            for z in basis:
                assert bracket(add(u, z), v) == add(bracket(u, v), bracket(z, v))
                assert bracket(u, add(v, z)) == add(bracket(u, v), bracket(u, z))

    # C'=A exactly when lambda != 0.
    assert bracket(c, w) == add(scale(q, a0), scale(lam, a1))
    assert bracket(e, w) == scale(lam, a0)

    # Root equations: c is a root iff q=s; c+b is a root iff both
    # q=s and lambda=-1 in F_3.
    root_c = cube_lift(c) == ZERO
    root_cb = cube_lift(add(c, b)) == ZERO
    collision = root_c and root_cb
    assert root_c == (q == s)
    assert collision == (lam == 2 and q == s)

    return collision

def main():
    global LAM, Q, S
    a0, a1 = (3, 0, 0), (0, -3, 0)
    A = {(i * 3 % 9, j * -3 % 9, 0)
         for i in range(3) for j in range(3)}
    b, c = (1, 3, 0), (0, 1, 0)
    e, w = (0, 0, 1), (1, 0, 0)

    # E=<g> has order 3 on W; A is elementary abelian and E is transvection.
    for v in W:
        assert g(g(g(v))) == v
    assert T(a0) == ZERO and T(a1) == a0
    assert len(A) == 9
    assert all(scale(3, a) == ZERO for a in A)

    # W^vee is cyclic over Z_3[E]. In dual coordinates,
    # g^vee(p,q,r)=(7p,p+q+6r,q+r); generator m=(1,0,0) has
    # T^vee-orbit (6,1,0),(0,6,1), spanning all 243 dual elements.
    m = (1, 0, 0)
    assert dual_T(m) == (6, 1, 0)
    assert dual_T(dual_T(m)) == (0, 6, 1)
    for v in W:
        tv = dual_T(v)
        t2v = dual_T(tv)
        t3v = dual_T(t2v)
        assert add(add(t3v, scale(3, t2v)), scale(3, tv)) == ZERO
    assert scale(3, dual_T(dual_T(m))) == ZERO  # annihilator contains 3T^2
    dual_span = {
        ((a + 6 * bb) % 9, (bb + 6 * cc) % 9, cc % 3)
        for a in range(9) for bb in range(9) for cc in range(3)
    }
    assert len(dual_span) == 243

    # D=W^E is cyclic order 9 generated by b; 3b=a0 and D∩A=<a0>.
    D = [v for v in W if T(v) == ZERO]
    assert len(D) == 9 and b in D and scale(3, b) == a0
    assert max(order_h((v, 0)) for v in D) == 9
    assert {v for v in D if v in A} == {ZERO, a0, scale(2, a0)}

    # Enumerate all 18 derived-image equivariant alternating forms.
    collisions = 0
    global_collision_count = 0
    primitive_collision_count = 0
    mixed_collision_count = 0
    both_nonprimitive_count = 0
    for lam in (1, 2):
        for q in range(3):
            for s in range(3):
                collision = verify_bracket_and_group(lam, q, s, a0, a1, b, c, w, e)
                if collision:
                    collisions += 1
                    # C_H(A)=C and the base S=A⋊E has cyclic centralizer D.
                    base_S = [(a0, 0), (a1, 0), (ZERO, 1)]
                    C_H_A = centralizer([(a0, 0), (a1, 0)])
                    assert len(C_H_A) == len(W) and all(h[1] == 0 for h in C_H_A)
                    C_base = centralizer(base_S)
                    assert set(C_base) == {(v, 0) for v in D}
                    assert len(C_base) == 9 and max(order_h(x) for x in C_base) == 9
                    assert all(cube_lift(a) == ZERO for a in A)

                    # Both translated complements are nonprimitive. Their
                    # centralizers have explicit C3 x C3 generators.
                    y = (0, 3 * (1 + q), 1)
                    yprime = (0, 3 * (2 + q), 1)
                    for lift, extra in ((c, y), (add(c, b), yprime)):
                        S_lift = [(a0, 0), (a1, 0), (lift, 1)]
                        cent = centralizer(S_lift)
                        expected = {
                            (add(scale(i, a0), scale(j, extra)), 0)
                            for i in range(3) for j in range(3)
                        }
                        assert set(cent) == expected
                        assert len(cent) == 9 and max(order_h(x) for x in cent) == 3

                # Exhaustively search every root c and every nonzero coset
                # representative b in D\A, not just the displayed pair.
                roots = [v for v in W if cube_lift(v) == ZERO]
                nonzero_D_cosets = [v for v in D if v not in A]
                centralizers = {v: centralizer_C(v) for v in roots}
                cyclic_cache = {v: is_cyclic_subgroup(cent)
                                for v, cent in centralizers.items()}
                for root in roots:
                    for shift in nonzero_D_cosets:
                        translated = add(root, shift)
                        if translated not in roots:
                            continue
                        global_collision_count += 1
                        first_cyclic = cyclic_cache[root]
                        if translated not in centralizers:
                            centralizers[translated] = centralizer_C(translated)
                            cyclic_cache[translated] = is_cyclic_subgroup(centralizers[translated])
                        second_cyclic = cyclic_cache[translated]
                        if first_cyclic and second_cyclic:
                            primitive_collision_count += 1
                        elif not first_cyclic and not second_cyclic:
                            both_nonprimitive_count += 1
                        else:
                            mixed_collision_count += 1

    assert collisions == 3
    assert primitive_collision_count == 0
    print("PASS: W^vee=R/(3T^2) is cyclic and all 18 equivariant brackets were checked")
    print("PASS: exactly 3 bracket forms admit a root collision (lambda=2, q=s)")
    print("PASS: the displayed c,c+b collisions have centralizers C3 x C3")
    print(f"PASS: exhaustive all-root search: {global_collision_count} collisions, "
          f"{primitive_collision_count} primitive pairs, {both_nonprimitive_count} both-nonprimitive, "
          f"{mixed_collision_count} mixed")
    print("LIMIT: no primitive collision in this module; general primitivity lemma remains open")

if __name__ == "__main__":
    main()
