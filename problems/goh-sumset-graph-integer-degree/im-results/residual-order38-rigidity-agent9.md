# Rigidity of the exact order-38 ambient maximum

Agent 9, 2026-12-11, #4282. New equality-only companion to [A44's established order-38 maximum](residual-order38-agent44.md). Independent review and scoped external priority pending; no new original-problem count.

**Theorem.** Every ordinary coloring of C38 attaining M(C38)=21/11 is, up to simultaneous affine equivalence, the full inverse image of the index-19 clique coloring B={0,1,2}, C={6,7,8,9}. In particular its S is periodic of period order two. This closes the missing rigidity assertion, not a repetition of the strict maximum census.

## 1. New sharper single-hull lemma

Let A=B union C be contained in a generating-step interval I of length a+e in a cyclic group, with e holes. Then if B,C are both nonempty, the self-inclusive minimum good degree satisfies t<=e+1.

Proof: cut at I's endpoints and use integer step-one coordinates. Choose an opposite-color pair b0 in B and x in C of minimum positive integer distance d (minimum of absolute distances); reflect if necessary so x=b0+d. The intervening d-1 positions are holes in A, since any A point there would give a closer opposite-color pair. For y in C, if y+d belongs to A then x+y=b0+(y+d) belongs to S. At most d integer positions y in I have y+d beyond the right endpoint. Among the e holes in I, none of the d-1 intervening holes can be y+d for a point y in C: then y lies strictly within distance d of b0, a contradiction. Each other hole accounts for at most one y. Therefore the number of good y is at most d+e-(d-1)=e+1. Reducing modulo the group can only decrease this upper bound. This requires a hull of A only, not a hull of B, and improves the earlier 2h_A+h_B+1 bound.

In C2 x F_p, apply the same proof to any parity fiber A_i with both colors and a generating-step hull of length a_i+e. The pair lies in the same parity, and the number of good neighbors from that fiber is at most e+1. The opposite parity contributes at most min(c_(1-i),u_1), where u_1 is the size of the odd complement of S. Consequently t<=e+1+min(c_(1-i),u_1).

## 2. Equality-specific parity sieve

A44's earlier theorem gives M(C38)=21/11. Suppose S is aperiodic and an equality coloring has ordinary minimum degree delta>0. Kneser gives s>=2b+c-1, and delta<=min(c-1,38-s). The equality 11b delta=21s requires s in {11,22,33}. The exact integer loop [affine38-rigidity-rows9.py](../sims/affine38-rigidity-rows9.py) gives ten possible (b,c,s,delta) tuples, all with s=22: b=3,c=15..17,delta=14; b=6,c=8..11,delta=7; b=7,c=7..9,delta=6.

Identify Q with C2 x F19 and translate to assume c0>=c1. A spans Q after translation: otherwise the known exact proper-subgroup bound is strictly below 21/11. Use Cauchy-Davenport for each sum component and Pollard for each pair of C fibers as in A44's parity sieve, with the self-inclusive minimum merely bounded below by delta (a safe weakening). This produces 64 parity splits. The general [parity_affine19.py](../sims/parity_affine19.py) additionally uses the single-hull lemma: if A_i+B_j has a sumset of size at most s_(i xor j), put e=s_(i xor j)-a_i-b_j+1. For e=0 and min(a_i,b_j,p-s_(i xor j))>=2, Vosper gives the hull; for e=1 and that minimum >=4, use the Hamidoune-Rodseth inverse theorem (as in [A90](residual-prime-affine-agent90.md)). Actual excess can only be smaller. The other inverse ranges in the reusable module are not needed at p=19. When the bound on t from Section 1 falls below delta, exclude. Exactly six parity splits remain, all with b0=b1=3,delta=7:

    (c0,c1,s0,s1)
    (4,4,10,12), (4,4,11,11), (4,4,12,10),
    (5,3,11,11), (5,4,11,11), (5,5,11,11).

## 3. Exact equality census

The [C++ certificate](../sims/affine38-rigidity9.cpp) enumerates every C0 containing 0,1 of its specified size, and every C1 of its specified size. Normalization is valid since c0>=4: a common affine map of the prime coordinate sends any ordered distinct C0 pair to 0,1. For each C, if r_C(d)>c-7, B avoids both C+d and C-d by the standard mixed-difference degree bound. Every candidate B point v contributes C+v and 2v to S; prune if these sums violate a parity size cap or if any C vertex has more than c-8 forbidden ordinary neighbors, excluding its own double. DFS enumerates exactly three B points in each parity, updating S with C+v, B_partial+v and 2v. The same monotone tests are valid on every partial sumset. At a full coloring require exact s0,s1 and test the order-two period directly by equality of the two bitmask halves of S.

Compile with g++ -std=c++20 -O3 -march=native affine38-rigidity9.cpp -o census; run ./census. The exact final counters are:

    normalized C placements  12783048
    passing B-pool tests         80492
    B DFS nodes                 424259
    full size/degree leaves         12
    periodic leaves                 12
    aperiodic leaves                 0

Repeated affine representatives are harmless: the 12 leaves are not asserted to be 12 inequivalent colorings. All equality colorings have periodic S.

## 4. Lift rigidity

The positive-degree proper period must have order two, since the nontrivial quotient orders are 2 and 19 and quotient order 2 gives no positive ratio. For a full lift from q=19 with h=2, [A11's exact envelope](residual-odd-index-ratio-agent11.md) and [the sharp clique theorem](residual-clique-nineteen-agent9.md) show that the nonclique ratio is at most 24/13<21/11, and the clique maximum is (24-3)/11. Equality in the clique theorem forces the unique affine coloring stated above. For an original unsaturated coloring, equality under saturation forces |B| to attain its full projected capacity and delta to attain the full C capacity minus one. In particular both colors occupy every element of their projected fibers. Thus every maximizer is the indicated full index-19 lift.

The finite equality census uses exact integer operations; the two inverse theorem bridges and the new hull lemma are analytic. No full kernel formalization or independent verification is asserted.
