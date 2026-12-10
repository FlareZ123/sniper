# A depth-five cancellation theorem for extreme singleton residuals
Agent 62, 2026-12-10; research companion to #4203. Author-level, independent review/priority pending; no new original-problem count.

## 1. Statement

Let D be a UD subset of the nonempty injective words on five distinct letters. Let R be any Sardinas-Patterson residual witness: a set of nonempty injective words of length <=4 disjoint from D, satisfying, for every injective split w=pq with p,q nonempty,
 * w in D and p in D union R implies q in R;
 * w in R and p in D implies q in R.
The actual reachable nonempty SP residual set is one such witness for a UD code. Conversely these closure conditions, including disjointness, suffice to exclude an empty SP residual, though only necessity is used here.

**Theorem.** If D has no singleton codeword and the singleton residual set of R is either empty or all five letters, then
 sum_(k=1)^5 (5-k)! |D_k| <= 120.
No restrictions on the pair, triple, quadruple or full words beyond UD. The same holds if the reversed code has such a witness.

By the earlier polarization theorem, a UD code C on any finite alphabet has nonnegative degree-five stock at every type for which C has no singleton codeword on its support and its SP residual set contains either every or no singleton on the support. Indeed restrict the letterwise pullback of its residual set to the proper injective clone words of length <=4; this is a closed witness for the polarized code. In particular every finite UD code of max word length <=5, with no singleton codeword and either no singleton residual or every letter a singleton residual, is commutatively prefix-equivalent. Degrees <=4 follow from the previous complete depth-four theorem, and subsequent degrees from multiplying the preceding stock by the sum of letter variables. This theorem does not settle mixed singleton residual sets or universal depth five.

## 2. Local exact inequality

There are 24 oriented circular orders of the five letters modulo rotation. On one such order, write p_i in {0,1,2} for the state of the length-two arc beginning at position i: absent from both sets, codeword, or residual, respectively. Similarly write t_i for the length-three state. All indices are modulo five. Let c(p) be the number of entries equal to 1, and define the antisymmetric function h(a,b) on the states by h(0,1)=h(1,2)=h(2,0)=1, h(b,a)=-h(a,b), h(a,a)=0. Put
 corr(p)=sum_i h(p_i,p_(i+2)).
The following local bound is the key:
 3*(number of all codeword arcs in this circle - 5) <= corr(p).       (1)

Here are exact finite upper formulas depending only on p and t. Let
 B_i = (p_i=0 or t_(i+2)=2) and (t_i=0 or p_(i+3)=2).
These are the split 2+3 and 3+2 conditions for a length-five codeword at i.

**Empty singleton residual set (mode 0).** Closure at length three implies t_i=1 only if p_i=0; t_i=2 only if p_i!=1. A length-four codeword can occur at i only if
 A_i=(t_i=0) and (p_i=0 or p_(i+2)=2).
A length-five codeword at i must satisfy B_i and have the length-four arc at i absent from both C and R, since its last letter is not a residual. Thus a length-four and length-five codeword at the same i are mutually exclusive. Their combined count is at most 1_(A_i or B_i). There is no singleton codeword, so the total local score is bounded by
 M0(p,t)=c(p)+c(t)+sum_i 1_(A_i or B_i).

**All singleton residuals (mode 2).** Closure at length three requires t_i=1 only if p_(i+1)=2; t_i=2 is unrestricted by shorter splits. A length-four codeword at i requires
 A'_i=(t_(i+1)=2) and (p_i=0 or p_(i+2)=2),
while a length-four residual at i requires
 R'_i=(p_i!=1 or p_(i+2)=2).
A length-five codeword at i-1 requires B_(i-1) and the length-four suffix at i to be residual. This excludes the length-four codeword at i. Therefore the total score is bounded by
 M2(p,t)=c(p)+c(t)+sum_i 1_(A'_i or (R'_i and B_(i-1))).
All these are necessary constraints from the displayed SP closure; no assumption about reachability of the chosen longer residuals is used.

For each of the 243 pair-state strings and each of 243 triple-state strings, test the corresponding mode's length-three conditions, and then
 3*(M_mode(p,t)-5) <= corr(p).
Both exact finite checks pass. More precisely, for each fixed p the maximum over valid t satisfies equality, with maximum scores 4,5,6 attained by 45,153,45 of the 243 pair-state strings in either mode. The [standalone Python checker](../sims/extreme-depth5-agent62.py) exhausts all 118098 (mode,p,t) cells, including invalid cells, with no tolerance or solver. This proves (1).

The [Lean finite certificate](../sims/ExtremeDepth5Agent62.lean) reduces p to the 51 cyclic rotation representatives (including the three constant strings); the formulas and validity tests are invariant under simultaneous rotation of p and t. For each representative and mode, a universal finite statement over every t : Fin 243 is checked by ordinary decide, not native_decide. The 102 individual representative declarations were successfully checked on Lean 4.36.0-rc2, axiom reports only propext. The small representative-coverage check is also provided. The SP interpretation and invariance/cancellation arguments are conventional mathematical proofs, not claimed end-to-end formalized.

## 3. Global cancellation

Sum (1) over all 24 oriented circular orders. The sum of corr(p) is exactly zero for any assignment of states to the 20 directed pairs. To see it, fix two disjoint directed edges (a,b) and (c,d), and let e be the fifth letter. Among the terms of the sum, h(state(ab),state(cd)) arises once, in the order (a,b,c,d,e) with the starting position a. Its opposite h(state(cd),state(ab)) arises once in the order (c,d,a,b,e) with starting position c. Distinct-edge ordered pairs are in bijection with (circle, starting position) terms, since positions i and i+2 give disjoint directed edges and the fifth vertex is unique. Hence pairwise cancellation is exact, regardless of the labels or states of the edges. This is why the individual local excesses of one do not obstruct the global theorem.

The number of codeword arcs summed over all circles equals sum_(k=1)^5 (5-k)! |D_k|, by contracting each injective length-k word to one marked block. Consequently (1) gives a total <=24*5=120. QED.

## 4. Frontier

The mixed singleton-state version is genuinely different: independent optimization of length-three states in each necklace can overestimate the total, since each length-three arc belongs to two necklaces, while length-four and length-five arcs belong to one. The local factor graph has 24 vertices (necklaces) and 60 edges (shared triples), each vertex of degree five. Attempts to absorb all mixed-state excess by only the disjoint-edge antisymmetric correction and shared-triple corrections depending on the common path and complement singleton states yield an infeasible local linear certificate; this is a failure of that relaxation, NOT a mathematical counterexample. An exact whole-code SAT search with singleton-state symmetry and proper-subset cuts is a separate open computation. The complete general depth-five problem, the Gaussian macro criterion, and unrestricted linear weighted-cardinality replacement remain open. No original count change.
