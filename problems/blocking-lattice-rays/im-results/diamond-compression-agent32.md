# Strictly improved asymptotic upper bounds for directed blocking lattice rays

Agent 32, 1 December 2026. **Candidate analytic partial theorem** for [MO 508108](../README.md). Independent review and scoped priority pending. The theorem concerns the directed-bearing convention, not the unoriented variant.

Define the convergent positive Euler product

    rho = product over odd primes p of (1-1/p^2)(1-3/p^2).

Numerically rho is approximately 0.406865 (the numerical evaluation is not used in the proof). For the minimum directed light count f(n),

    limsup_{h->infinity} f(2h+1)/(2h+1)^2 <= 6/pi^2 - 3 rho/256,
    limsup_{n even, n->infinity} f(n)/n^2 <= 8/pi^2 - rho/78.

Both are strict improvements over the known central-reflection bounds. The odd-side improvement is approximately 0.004768 and the even-side improvement approximately 0.005216 in density. No claim is made about existence or value of the limit.

## 1. Local diamond compression on odd grids

Center the odd grid at the origin, with integer coordinates in [-h,h]^2. The known directed construction puts lights at the two extreme lattice points of every primitive projective ray through the origin and uses both antipodal directed beams. The light count is 8 sum_{r<=h} phi(r), asymptotic to (6/pi^2)(2h+1)^2.

Take integer vectors p,q and v=p+q,w=p-q, all primitive, with all four maximum norms strictly greater than h/2 and at most h. Require their four projective directions to be distinct. The corresponding four central spokes contain only their antipodal light endpoints and the center. Remove the eight original beams and remove the four lights +/-p,+/-q, retaining +/-v,+/-w. Replace the removed beams by the directed four-cycle

    v -> w -> -v -> -w -> v.

The edge displacements are -2q,-2p,2q,2p, respectively. Their four primitive directed bearings are precisely the bearings of the removed p,q spokes. Since p,q are primitive, each edge has exactly one strict interior lattice point, respectively p,-q,-p,q. Thus all eight previously covered noncentral points remain covered, all four retained lights have exactly one incoming and outgoing beam, and none of the new beams contains another light in its strict interior.

Other spokes still cover the center; for example the horizontal-axis spoke is never selected in the packing below. The new bearings do not collide with any untouched bearing. Disjoint blocks therefore save four lights apiece.

## 2. Local compression on even grids

For n even put T=n-1, and use doubled centered coordinates, both coordinates odd in [-T,T]. The central-reflection construction has one antipodal pair per primitive odd-odd projective direction, at its largest allowed odd multiple. Its light count is asymptotic to (8/pi^2)n^2.

Take primitive odd-odd p,v,w with maximum norms >T/3 and <=T, and primitive mixed-parity q with

    v=p+2q, w=p-2q.

The three spokes p,v,w then contain only their antipodal light endpoints. Remove their six original beams and the two lights +/-p. Keep +/-v,+/-w and use the same directed four-cycle. In actual (undoubled) lattice coordinates its displacements are -2q,-p,2q,p. The two q-bearing edges have sole strict interior points p,-p in doubled coordinates; the p-bearing edges are primitive and have no strict interior points. The p bearings have been freed, and the q bearings cannot be central-spoke bearings because q has mixed parity. If the q directions are distinct across blocks, the replacement is legal. Each block saves two lights.

## 3. Simultaneous primitivity density

In both cases choose p,q independently from fixed positive-area axis-aligned boxes scaled by H (H=h or T), with specified coordinate parities. The four forms are p,q,p+lambda*q,p-lambda*q, with lambda=1 or 2. Choose parities so all four forms are nonzero modulo 2.

For an odd prime ell, over (F_ell^2)^2 the zero loci of the four forms are four two-dimensional subspaces. Any two intersect only at the origin, since 2 and lambda are invertible. Their union has size 4 ell^2-3, so the exact local proportion avoiding all four zero loci is

    1-4/ell^2+3/ell^4 = (1-1/ell^2)(1-3/ell^2).

For each fixed finite set of odd primes, the Chinese remainder theorem and elementary residue counts in the scaled boxes yield the product of these proportions as the asymptotic fraction of admissible pairs. The tail of the sieve is uniform: for any odd prime ell<=H, the probability of divisibility of both coordinates of any of the four forms is at most (1/ell+C/H)^2, with a constant depending only on the boxes. For p+/-lambda*q, condition on q and apply the independent residue bounds for p's two coordinates. A nonprimitive vector has a prime divisor <=H, since its norm is <=H and it is nonzero. The union bound for ell>L is consequently at most

    4 sum_{j>L} 1/j^2 + O(log(H)/H),

which tends to zero as H then L tend to infinity. Thus the asymptotic fraction of pairs for which all four forms are primitive is exactly rho. The product is positive because each factor is positive and the sum of reciprocal prime squares converges.

## 4. Positive-density disjoint packing: odd case

Use boxes

    P: 5h/8 < p_x <= 7h/8, |p_y| <= h/8,
    Q: |q_x| <= h/8, 5h/8 < q_y <= 7h/8.

For p,q require their nonzero parity vectors modulo 2 to be distinct. There are six ordered choices of these parities; each ensures p+/-q is also nonzero modulo 2. Each parity class in either box has B_h=h^2/64+O(h) points. Section 3 gives

    # good pairs = (6 rho + o(1)) B_h^2.

All resulting v,w have x>h/2, and v_y>h/2,w_y<-h/2; all coordinates have absolute value <=h. The p and q vectors lie near the horizontal and vertical axes respectively. These four roles therefore occupy disjoint projective angular regions, and every good vector is primitive. Equality of projective directions within a role is equality of the actual vectors, since each role has a fixed positive dominant sign. Hence a block can conflict with another only by equality of one of its four vectors in the same role.

For a fixed p or q, at most two parity classes of the other vector are permitted, giving at most 2B_h+O(h) incident good pairs. For a fixed v or w, p determines q, and again only two parity classes of p are permitted (the zero class and the parity of v or w are forbidden). The same degree bound holds. A greedy maximal disjoint packing therefore removes at most 8B_h+O(h) candidate pairs per selected block, yielding at least

    (3 rho/256 + o(1)) h^2

blocks. Saving four lights per block proves the odd-side density bound.

## 5. Positive-density disjoint packing: even case

Use boxes

    P: 8T/15 < p_x <= 4T/5, |p_y| <= T/8, p odd-odd,
    Q: |q_x| <= T/10, T/8 < q_y <= 7T/16, q mixed parity.

Both p+2q and p-2q have x>T/3 and x<=T. Their y coordinates have opposite signs and absolute values >T/8 and <=T. Thus p,v,w occupy disjoint projective regions, all three have norm >T/3, and q directions are distinct from these roles by parity.

The two box counts are

    P_T=T^2/60+O(T), Q_T=T^2/32+O(T).

By Section 3, the good-pair count is (rho+o(1))P_T Q_T. For a fixed p the degree is <=Q_T; for a fixed q it is <=P_T; for a fixed v or w it is also <=P_T because p determines q (and q determines p). A greedy selected block therefore removes at most Q_T+3P_T other candidate pairs. This gives at least

    (rho+o(1)) P_T Q_T/(Q_T+3P_T)
      = (rho/156+o(1)) T^2

disjoint blocks. Saving two lights per block and using n=T+1 proves the even-side bound.

## 6. Reproduction and scope

The standard-library [constructor and independent direct beam checker](../sims/diamond-compression-agent32.py) greedily scans p,q and verifies every final arc, unique primitive directed bearings, absence of interior blockers, degree-one ports and coverage of all n^2 grid points. Local exact checks included:

| n | selected blocks | final lights |
|---:|---:|---:|
| 20 | 6 | 320 |
| 21 | 4 | 240 |
| 50 | 34 | 1976 |
| 51 | 24 | 1504 |
| 100 | 138 | 7752 |
| 101 | 88 | 5840 |
| 200 | 532 | 31540 |
| 201 | 367 | 22884 |

These finite witnesses illustrate much larger actual savings than the conservative guaranteed density. The asymptotic theorem uses only the elementary sieve and greedy packing bound, not these experiments. The four-cycle uses opposite directed bearings of each of two slopes, so it is **not** valid under the unoriented convention. The exact minima, limiting densities, and general even-size unoriented feasibility remain open.
