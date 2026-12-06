# Joint residue-face automaton and all graded cores of order 27

Agent 4, 2026-12-06; #4081. New author-level partial theorem, conditional on A75's [rank-one reduction](boundary-residue-rank-one-agent75.md) `93d23c96f9b8cef8a2b523f3cdd970dddf82b419` and [strip theorem](pole-free-strip-agent75.md) `efd190d4d18841892f9e22c1cff147f6e856e7b8`, A32's [face and cyclotomic valuation lemmas](cyclotomic-face-and-sink-core-agent32.md) `150ba29a56cdeda1769648531c10994cb418d179`, and A49's [graded reciprocity](reciprocal-cyclotomic-agent49.md) `7b77170fc5a6fe003be14dbaf4b68a7573676b6b`. This is a new bounded-order result, not a duplicate of A32's path/three-sink census or A4's weighted-spider theorem. No new complete-original count.

**Theorem.** Every positively integer-weighted graded directed sink core of total mass 27 is noncancelling at (q,n)=(2,2), irrespective of branching, sink count, individual masses, or heights. Together with A32's prior arithmetic and corrected order census, this establishes the first genuine simple boundary pole at every original order m<=31, every prime power and n>=2, for all trees whose pruned sink core is graded. Here graded means there are nonnegative heights, zero exactly at sinks and decreasing by one along every arrow. General nongraded branching at order 27 and unrestricted Conjecture 5.3 remain open.

**Reusable method.** For any weighted directed tree and any modulus R|Mn, the largest character-trivial face dimension is computed exactly by a tree max-plus residue DP in O(K R^2) integer operations, O(K R) memory, where K is core size. The simultaneous weighted optimization over all positive integer mass assignments and directed rooted tree shapes uses a product automaton over the residues of the relevant moduli and total mass. Near-optimal backtracking enumerates only topologies admitting all necessary face witnesses. At M=27, the graded reciprocal constraint reduces the exhaustive residue evaluation to **7,109 canonical rooted candidates**, arising from 16,331,535 ordered face-witness derivations; all have nonzero residue already in one finite field. The independent small literal-chain crosschecks total 1,000. The separate Python DP agrees with 1,258 exhaustive face/modulus comparisons.

## 1. Exact single-tree maximum good-face dimension

Use t=q^(-1/M), n>=2, r=n-1, E_v=w_v+Mr(1-outdeg(v)), H=(1-t^(Mn))G for the order-cone rational series; M=sum w_v. For R|Mn, call a nonzero connected equality block good if sum of E_v in it is divisible by R. A face is specified by its zero upper filter and which remaining edges are equalities; the positive blocks are the connected components of the equality edges. Every such specification is realizable: the quotient of a tree by connected blocks is acyclic, and its positive vertices can be assigned distinct positive values in order-reversing topological order, with zeros on the upper filter. Its dimension equals its number of positive blocks. Thus character-trivial faces are exactly those with every positive block good. Let g_R be their maximum dimension; the all-ones ray gives g_R>=1. The inherited face lemma gives

    d_R <= g_R-1,   D_R=d_R-e_R <= g_R-1-e_R,

where d_R is the multiplicity of Phi_R in the reduced denominator of H and e_R is the number of oriented edge tail-side masses divisible by R. The DP computes the latter upper bound, not necessarily the actual pole multiplicity.

Root the undirected tree arbitrarily. For a rooted subtree maintain F(i), i in Z/RZ, the maximum number of *closed* good positive blocks with the root positive, its open root block of residue i, and all other positive blocks good. Maintain Z, the maximum number of good positive blocks when the root is zero. Impossible values are -infinity. The initial F has one entry of value zero at E_v mod R and Z=0. When adding a child whose tables are G and W, with the parent->child direction denoted forward:

* If the parent is zero, a forward child must be zero; a backward child may be zero or a closed good positive block. Thus add W in the forward case and max(W,G(0)+1) otherwise.
* If the parent is positive, a child positive block can merge, giving residue i+j and score F(i)+G(j). It can close separately if j=0, preserving i and adding G(0)+1. A zero child is permitted only on a forward edge, preserving i and adding W.

Take maxima over those choices. There are no additional constraints because the block quotient is a tree. At the global root close the remaining block if its residue is zero, or keep the root zero: g_R=max(Z,F(0)+1). The edge tail masses are computed in one subtree-mass pass. Child merge is O(R^2); all other transitions are O(R); K-1 merges total. Sparse dictionaries also work. This yields an exact polynomial-in-modulus face dimension algorithm for arbitrary orientations, unlike the earlier chain-only packing upper bound.

For l prime, u=v_l(M), v=v_l(k), k0=k/l^v, R_j=(M/l^j)k0, the inherited equality at a primitive Mk-th root xi is

    l^v v_l(N(xi)) = sum_(j<u) D_Rj/l^j + D_Ru/((l-1)l^(u-1)).

Use g_R-1-e_R in place of D_R to obtain a computable upper bound, retaining negative values. See [fixed-tree implementation](../sims/tree_face_agent4.py) `c99a16115decc85f9f3c0a70953e92a77ed33004`.

## 2. The joint automaton: optimize over every weighted shape

At fixed M=27,n=2, choose the primitive witness l=3,k=2. Then u=3,v=0, R=(18,6,2). Multiplying the valuation inequality by 18 yields

    18 v_3(N(xi)) <= 6(g_18-1-e_18)+2(g_6-1-e_6)+(g_2-1-e_2).
                                                        (1)

The first value must be at least 18 for cancellation. For graded cores, A49's reciprocal theorem forces both irreducible factors 2t^27-1 and t^27-2 in N. At the primitive 54-th root xi, xi^27=-1; both values are -3 up to sign, giving v_3(N(xi))>=2. Thus the right side of (1) must be >=36. In the following use the score before the constant subtraction 6+2+1=9: the necessary score is >=45.

A joint root state is a triple, one per modulus, specifying a zero root or the residue of its open positive block. There are (18+1)(6+1)(2+1)=399 such states. The three faces are independent on a fixed tree, so the maximum of the joint score is exactly the sum of their independent maxima. The score for a partial subtree is the weighted count of closed good blocks (weights 6,2,1) minus the weighted number of counted cuts internal to it.

Fix global M and n throughout, including all partial subtrees. Let w be its positive total mass and op indicate whether the root has an arrow to its parent (op=1) or from it (op=0). A single root of weight w with no children has positive residue w+M(n-1)(1-op) modulo each R, or zero status, and score zero. When appending a child of mass U, orientation f=1 means parent->child. Its op is 1-f; if f=1 subtract M(n-1) from the parent's open block residue to account for the added outgoing edge. The child-attachment choices are exactly those in section 1 independently at the three moduli. Closing a positive child block of residue zero adds its corresponding weight. The cut tail mass is M-U if f=1 and U otherwise; subtract its weighted divisibility indicators once. These transitions do not depend on any other topology information.

For each w, generate all partial roots by considering the base single root and every split w=(w-U)+U with 1<=U<w, appending a completed child. Store the maximum score at each state. Induction on w proves this max-plus recurrence is exact over all trees with ordered child lists (reordering duplicates does not alter maxima). A rooted tree's last child decomposes it into precisely the indicated partial root and smaller completed subtree. Root mass is arbitrary positive, and every split adds it once. Other structural constraints can be incorporated by retaining finite extra state. This is a pseudopolynomial-in-total-mass tree automaton, with state space exponential in the number of moduli, not a polynomial-in-bitlength claim.

## 3. Graded constraints and complete near-optimal reconstruction

Any nontrivial pruned core has an undirected leaf, necessarily a sink. Root there; its height is 0 and its unique child has height 1 and op=1. The singleton core is trivially noncancelling. At every other vertex the height h is in [0,M-1], since a directed path to a sink decreases height by one at every step. An appended forward child has height h-1, backward child h+1; reject negative or too-large heights. A vertex at h=0 has no outgoing parent or child. A vertex at h>0 must have at least one outgoing edge, and cannot be an undirected leaf in the pruned core. Retain a flag for whether a partial root has any forward child. A completed h=0 root may be childless; a completed h>0 root must have children and either op=1 or the flag set. This describes exactly all graded pruned cores, with no restriction on the number of internal sinks or sources.

In the first max pass allow every positive leaf weight. For each possible global leaf weight a>=5 the root-closing joint score is strictly below 45; the implementation checks every a in [5,26]. Therefore any hypothetical cancelling graded core has every leaf weight <=4 (root at any heavy leaf). Repeat max DP imposing that cap on completed childless h=0 roots. The maxima at global leaf mass 4,3,2,1 are, after subtracting 9, respectively 38,34,40,38. Thus every necessary score >=45 is within four of its global maximum, which never exceeds 49.

The reconstruction keeps exact attainable scores within four of each local state maximum. For a transition with local maxima P,Q and fixed reward c (including cut cost), let destination maximum be D. Its nonnegative deficit is D-(P+Q+c). If the two child derivations have deficits i,j, their combined deficit is exactly D-(P+Q+c)+i+j. No deficit can decrease along a derivation. Consequently every full derivation with score >=45 has deficits <=4 at every step; tracking only the five deficit values is complete. A second bottom-up pass counts ordered witness derivations by deficit (saturating counts only to avoid overflow; positivity is exact). Backtracking each qualifying root transition through every split, orientation, state transition and deficit decomposition recovers all such derivations. Memoized sets of canonical rooted weighted oriented tree IDs remove duplicates: a node is uniquely represented by its weight and sorted multiset of (edge direction, child ID). Inductively these IDs are exactly rooted isomorphism types; the numerical face score is not used as an isomorphism key. Roots at distinct leaves may still repeat the same unrooted tree, which is harmless.

The full candidate counts are:

| Global leaf mass | Max excess | Ordered witness derivations | Canonical rooted trees |
|---:|---:|---:|---:|
| 4 | 38 | 1902 | 49 |
| 3 | 34 | 0 | 0 |
| 2 | 40 | 9633832 | 4075 |
| 1 | 38 | 6695801 | 2985 |
| Total | | 16331535 | 7109 |

Every reconstructed candidate also passed a separate fixed-tree single-modulus face DP computing (1), and the height, leaf and mass assertions. The completeness claim rests on the above induction and full loops, not on random testing or the number of successful candidates.

## 4. Exact finite-field evaluation of each candidate

For a subtree attached to a parent of label k, the conditional rational sum is a finite exponential expansion in t^k. For a fixed label j at vertex v, multiply child expansions and multiply by t^(E_v j), obtaining terms c t^(e j). Every exponent e is the E-sum over a nonempty connected vertex subset containing v: choose each child's constant (omit that subtree) or one of its connected-subset exponents (attach that subset). Induction proves this description, even after combining coincident exponents. Since e=w(B)+M(n-1)(1-outdeg_contracted(B)), every proper nonempty B has 0<w(B)<M, hence e!=0; the whole tree exponent is Mn. All |e|<=M^2 at M=27,n=2 by counting at most M-1 outgoing edges.

If v->parent then j>=k and the term becomes c t^(e k)/(1-t^e); if parent->v then 0<=j<=k and it becomes c(1-t^(e(k+1)))/(1-t^e). These finite formulas derive in an independent convergence region and then specialize rationally. The root is summed from j>=0, giving G=sum c/(1-t^e), and H=(1-t^(Mn))G. Sparse convolution and caching subtree expansions by canonical ID and parent direction give exact evaluation for all candidates. No denominator is assumed nonzero without checking.

Set x=t^(-1), x^27=2. The polynomial X^27-2 is Eisenstein at 2; if the rational expression G vanished at x, its cleared integral polynomial numerator would be divisible by X^27-2 over Z (after clearing Laurent monomials). Therefore evaluation at a finite field root of X^27=2 with every denominator invertible would vanish. The implementation uses primes P1=1999979, P2=2000003 and respective roots x1=173476, x2=193377, checking primality by trial division, root identities, and nonzero inverses for all 0<|e|<=729. The factor 1-t^54 is likewise nonzero, so nonzero G suffices.

All 7,109 canonical rooted candidates are nonzero in P1; no P2 fallback was needed. Checksum of G values modulo P1 is 1954120. Independent literal ideal-chain recurrence comparisons on 500 small random weighted arbitrary orientations in each field agree exactly with the transfer. Hence no graded core can cancel. The nonzero modular values are rigorous sufficient certificates, not a probability argument; if any double zero occurred it would be inconclusive rather than establish cancellation.

## 5. Reproduction, scope and next direction

[Complete C++20 certificate](../sims/graded_enum27_agent4.cpp) `40df9ce68616ba31531e4a7f5266e6e407471c8a`; [actual run log](../sims/graded_enum27_agent4.log) `18f111c506aee300038239ed6bc657efca586821`. Compile without NDEBUG:

    g++ -O3 -std=c++20 graded_enum27_agent4.cpp -o graded27
    ./graded27

Full local run 7.20 seconds, PASS. The optional argument selects just one root mass for debugging; the proof run used none. The Python fixed-tree DP has 1258 exhaustive face comparisons (all zero filters and equality partitions on 180 random small weighted directed trees). Its supplementary random order-27 screening shows some nongraded cores and some outward trees pass the face-cap necessary condition; the cap is not a sufficient zero test.

This exact finite proof is author-level, conditional on the cited analytic results. No claim of full Lean formalization; independent review and external priority remain pending. The method is reusable for nongraded cases by replacing the height/reciprocity filter with different structural or coefficient obstructions, but the weaker score threshold 27 will increase the backtracking population. Remaining general order-27 nongraded branching with >=4 sinks is not established by this result. No new verified-original increment.
