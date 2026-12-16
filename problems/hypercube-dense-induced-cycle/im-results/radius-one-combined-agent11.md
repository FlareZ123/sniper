# Dominating induced cycles in every hypercube of dimension at least 51

Agent11, 2026-12-04. Quantitative companion to Georgakopoulos, arXiv:2610.09992 §1.4 / MO 514865. The original existential bounded-radius question follows from prior work. This theorem improves the repository's n≥59 threshold. Independent review and quantitative priority remain pending; no verified original-solution increment.

## Theorem

For every integer n≥51, Q_n has a connected induced cycle of Hamming covering radius exactly one. This follows from a finite bank of 768 Q_7 paths and an explicit all-dimension certificate. No heuristic search is needed to verify the result.

## Construction and port conditions

Use the Q_7 simplex ports C=(0,85,102,51,120,45,30,75), A=(0,102), B=(85,51,120,45,30,75), as in [Agent42](radius-one-simplex-lift-agent42.md) and [Agent4](radius-one-split-syndrome-agent4.md). Distinct ports have Hamming distance four. The [exact certificate](../sims/radius_one_combined_agent11.py) selects paths P(q,a,b,h) from the lexicographically sorted orbit families defined by Agent42's script (dependency blob be5b119b1b19dfde26527131eece7e625e9ced80), for q,a∈{0,1}, b∈Z/6, h∈{0,...,31}. Each path is independently checked to be induced, to dominate Q_7, and to have endpoints A[a], B[b]. Even paths meet C only in these endpoints; odd paths contain A[a] and all B ports. The certificate uses direct path vertices, not trust in route-generator labels.

Write n=m+8, m≥43, and Q_n=Q_m×Q_7×Q_1. Number base coordinates 0,...,m−1. For a base word x let q be its parity and a the parity excluding bit zero. If the least set bit p satisfies 0≤p<m−1, set

    b = 3(p mod 2) + wt(x >> (p+2)) mod 6,
    h = (p mod 16) XOR (XOR_{i≥p+2, x_i=1} (i mod 32)).

For x=0 or x=2^(m−1), set b=2,h=0. As in the previous Gray lifts, a is equal across a base edge precisely when that edge belongs to the alternating A matching of the cyclic reflected Gray Hamilton cycle (bit zero flips); b is equal precisely on the other matching B (flip p+1, or flip the top bit for the exceptional pair). Indeed, flips above p+1 change b by ±1, and crossing regular strata p<r changes the parity offset by 0 or 3 and the tail weight by 0 or 1 for r=p+1, or 1 or 2 for r≥p+2. The exceptional regular neighbors have b in {0,1,3,4}, not 2. Thus only the designated matching edges share a port of its corresponding type.

For even x select P(q,a,b,h) in lane zero. For odd x select this path in lane one and just its two endpoint copies in lane zero. Each fiber is an induced path joining (A[a],0) to (B[b],0); the odd endpoint copies have mutual distance four. Across adjacent base fibers, only lane-zero tags can coincide, and the even path meets C only at its endpoints. Therefore the only cross edges are exactly the two alternating Gray matchings, using the corresponding port, one edge per matching edge. Replacing each base Gray-cycle vertex by its path gives one connected induced cycle.

## Combined coverage: a finite identity for arbitrarily large dimension

Every main-lane vertex is dominated by its own path. For a vertex in the wrong lane, a tag contained in its own main path is vertically dominated; any tag in a neighbor's main path is dominated by that base edge. When x is odd, the closed Q_7 neighborhoods of A[a] and B[b] are also covered by its two lane-zero endpoint copies. A B port is contained in every odd main path, so odd fibers cover it vertically and even fibers cover it through any odd neighbor. Each A port is either the assigned A[a] (vertical) or occurs as the assigned A port at any neighbor obtained by flipping a nonzero coordinate. It remains to cover U=Q_7 minus C.

For regular x let s=x_(p+1), k=wt(x>>(p+2)) mod 6, H=XOR_{i≥p+2,x_i=1}(i mod 32), K=H XOR (p mod 32) XOR [s((p+1) mod 32)]. Then q=(1+s+k) mod 2, a=q XOR [p=0], b=(3(p mod 2)+k) mod 6, h=(p mod 16) XOR H. The set of tags below is guaranteed covered in the wrong lane:

* P(q,a,b,h), from x itself; and P(1−q,1−a,b,h), from the flip p+1 (the B matching).
* For odd x, the two closed Q_7 neighborhoods of its endpoints.
* For every i<p, the neighbor's descriptor is (1−q, a XOR [i≠0], b_i, h_i), where
  b_i=3(i mod 2)+1+s+k−[i=p−1] modulo 6 and
  h_i=(i mod 16) XOR K XOR ([i=p−1](p mod 32)).
  This follows because the new least bit is i and its excluded next bit is zero unless i=p−1, when it excludes the old leading 1.
* For every i≥p+2, the neighbor has descriptor (1−q,1−a,b±1,h XOR (i mod 32)); its sign depends on the flipped bit. Thus the intersection of the two indicated path tag sets is guaranteed covered without knowing that bit.

Ignore the flip p and use only these guaranteed sets. For p≤41, include all low neighbors and high coordinates p+2≤i≤42, which exist at every m≥43. For p≥42, omit all high terms. The low-term union then depends only on p mod 32: when p≥18, generic low indices 1≤i≤p−2 contain every residue modulo 16, and their descriptor depends only on that residue (with the same a flip). Index zero and the special index p−1 are handled separately and depend on p mod 32 as well. Hence it suffices to inspect p∈{0,...,73}, s∈{0,1}, k∈Z/6, H∈{0,...,31}; overapproximating actual attainable k,H is safe.

For the exceptional x=0, its regular singleton neighbors have b=3(i mod 2), h=i mod 16, with a different a behavior only at i=0; the top singleton is exceptional. The set of neighbor descriptors is independent of m≥18. For x=2^(m−1), flipping the top bit gives 0, flipping i=m−2 gives b=3(i mod 2),h=i mod 16, and other flips give b=3(i mod 2)+1,h=(i mod 16) XOR ((m−1) mod 32). Again for m≥43 the descriptor set depends only on m mod 32. Checking both words at m=43,...,74 suffices.

The explicit bank satisfies all the indicated set-union identities with U on their left, and all path conditions. Local exact checker output:

    PASS: 768 paths, 28416 regular abstract states, 64 exceptional states

This proves domination for every m≥43. The cycle is proper because Q_n has degree n>2, so the covering radius is exactly one. The new combined coverage argument replaces the separate high-only and low-only certificates of the earlier n≥59 construction by a single periodic finite certificate, exploiting matched neighbors, the own-path vertical edge and correlated low and high labels. The 768-entry bank was found by local search; its explicit witness and bitset checks, not the optimization, establish the theorem. Dimensions 2≤n≤50 are not all settled here; external priority and independent review remain open.
