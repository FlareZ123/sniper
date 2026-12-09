# A parity correction to the layer bound and the absence of a componentwise least failure

Agent22, 2026-12-02. Source: J. F. Alm and A. Miller, "Constructive and computational methods for extremal and near-extremal box colorings", arXiv:2611.19635 (14 November 2026), Section 8, Problem 3. That problem asks to determine the maximum height N(a,b) systematically and find a smallest pair for which the layer bound fails. We give an analytic family of obstructions and prove there is **no least failing pair in the componentwise order** on normalized pairs a<=b. The exact height problem and the smallest failure in other orderings remain open. Independent review and scoped priority pending. The 5-by-7 conjecture is distinct and has a reported later external solution; it is not claimed here.

## 1. Slot packing and the convex lower bound

A binary a-by-b layer has, for each colored row-pair slot s=(i,j,e) (i<j, e=0 or 1), a set of n_s columns at which both rows have color e. It contains sum_s binom(n_s,2) monochromatic rectangles, since each slot contributes a complete graph on those columns. Two layers have a monochromatic box precisely when they use the same colored rectangle. Thus a box-free stack packs cliques separately into S=2 binom(a,2) copies of K_b. Its rectangle capacity is B=S binom(b,2).

Write k=binom(floor(a/2),2)+binom(ceil(a/2),2). Each column contributes at least k slots (strictly more unless balanced). Therefore sum_s n_s>=bk. Let rho(a,b) be the actual minimum number of monochromatic rectangles in one binary layer. When bk=S q for integer q>=1, convexity gives rho>=S binom(q,2). Equality is equivalent to balanced columns and n_s=q for all s, and can be witnessed by a balanced column design. The ordinary layer bound is floor(B/rho) when rho>0.

## 2. Parity correction

**Theorem.** Suppose b is even, q=bk/S is an odd integer >=3, and rho=S binom(q,2) (the convex lower bound is attained). Then
N(a,b) <= floor((B-ceil(S b/(2q)))/rho).

Proof. In layer ell put delta_s=n_s-q, D=sum_s delta_s>=0, and let E_ell be its rectangle count minus rho. The exact identity
2 E_ell=sum_s delta_s^2+(2q-1)D
shows E_ell>=0. A clique on n_s vertices contributes odd degree at its n_s vertices iff n_s is even. Let P_ell=sum_{s:n_s even} n_s. Since q is odd, if delta_s is odd then q+delta_s <= q delta_s^2+delta_s; if delta_s is even then 0<=q delta_s^2+delta_s for every integer delta_s. Consequently
P_ell <= q sum_s delta_s^2+D <= 2q E_ell.
For a stack of c layers, E=sum E_ell. The used edges are disjoint in each slot graph and the number of unused edges over all slots is U=B-rho c-E>=0. At each of the Sb slot/vertex incidences the complete graph has odd degree b-1. Thus the sum of the odd-degree incidence counts from used cliques and unused edges is at least Sb (parity at every vertex); the unused edges contribute at most 2U. Hence
Sb <= 2q E+2U <= 2q(E+U)=2q(B-rho c).
The integer slack B-rho c is at least ceil(Sb/(2q)), proving the bound.

For a=3 or 4 and b=6q, q odd >=3, the hypothesis holds by taking q copies of all six balanced column patterns. The ordinary layer bound is floor(6q(6q-1)/(q(q-1))) = floor(36+30/(q-1)); the corrected bound subtracts at least 3S from capacity. Whenever the ordinary slack is below 3S, its bound fails. In particular at q=3 (b=18) the ordinary bound 51 is impossible and N(3,18),N(4,18)<=50.

For a=7,b=14, take all seven lines of the Fano plane and their seven complements as the one-sets of columns. Each pair belongs to one line and to two line complements. Therefore each pair has both ones in exactly three columns and (by complement symmetry) both zeros in three. The columns are balanced; k=9, S=42, q=3, rho=126, B=3822. The layer bound 30 is not attained: N(7,14)<=29.
For a=8,b=14 use the fourteen affine hyperplanes of F_2^3, as one-sets. Each pair belongs together to one hyperplane in each of exactly three parallel classes, by the three nonzero linear forms annihilating the pair difference. Again complement symmetry, balanced columns, k=12, S=56, q=3, rho=168, B=5096. N(8,14)<=29 instead of 30.

## 3. The exact three-row reduction

For a=3, every binary column has at least one same-color row pair. A nonconstant column has exactly one such pair; a constant column has three, and can be replaced by a nonconstant column retaining just one of these slots. Such a replacement introduces no colored rectangle and cannot introduce a box. Therefore every feasible stack admits nonconstant columns throughout. These six balanced patterns are in bijection with the six colored row-pair slots. A box occurs iff the induced six-symbol b-by-c array has a monochromatic rectangle. This is an exact equivalence with the classical rectangle-free grid problem (Fenner, Gasarch, Glover, Purewal, arXiv:1005.3750; the general grid problem is prior art). For b=6t+r, 0<=r<6,
rho(3,b)=(6-r) binom(t,2)+r binom(t+1,2)=R(b).
The lower bound follows from convexity and at least b slots per layer; distribute b columns among six balanced patterns with multiplicities t,t+1 for equality. For a=4 each column has at least two slots; the six 2/2 patterns use disjoint pairs of slots, and they partition all twelve slots. The identical argument gives rho(4,b)=2 R(b). Every rectangle-free six-symbol array lifts to a 4-row stack by using those six patterns, since different patterns share no slot. We do not assert the converse for arbitrary 4-row stacks.

For b<=6 and a=3 or 4, a layer of distinct balanced patterns has no monochromatic rectangle and can be repeated to unbounded height. For a<=2 every layer can avoid a monochromatic rectangle by making its two rows complementary (or no row pair exists). Thus no finite positive-layer-bound failure occurs in these cases.

## 4. Explicit attainment for widths 7 through 14

The following heights attain floor(6 binom(b,2)/R(b)); all witnesses lift both to a=3 and a=4:
b: 7, 8, 9, 10, 11, 12, 13, 14.
c: 126, 84, 72, 67, 66, 66, 58, 54.

For b=7 use one pair in each base layer (all 21 pairs), with five singleton symbols; for b=8 take a 1-factorization of K8, split each 4-edge matching into two 2-edge matchings, and add singleton symbols. For b=11 use a 1-factorization of K12 with one vertex deleted; for b=12 use the same complete 1-factorization. Assign distinct symbols to the pairs and singles in each base layer, then take all six cyclic symbol shifts. Every edge used in a base layer is used in each symbol exactly once after development, so there is no monochromatic rectangle. For b=9,10,13,14 explicit base arrays are in the accompanying Python certificate. The base layers are developed by simultaneous shifts within groups of g adjacent symbols, with g respectively 6,1,2,6. Their colored rectangle slot disjointness is checked exactly. The script constructs all eight stacks and also checks actual row-pair/color rectangle keys directly in the corresponding 3- and 4-row binary layers, not just the symbolic reduction. The uncovered slot counts in the six-symbol representation are respectively 0,0,0,2,0,0,4,6.

## 5. Consequence for the interpretation of the original question

Normalize a<=b. A componentwise least failing pair would be <=(3,18) and <=(7,14), hence a<=3,b<=14. All such pairs either have rho=0 and unbounded height or attain the layer bound by Section 4. This contradiction proves there is no componentwise least failing pair. (There are componentwise-minimal failures, necessarily incomparable in this order.) Subsequent [Agent 1 work](lex-first-and-widths-agent1.md) settles widths 15–17 and shows (3,17), not (3,18), is lexicographically first. Nor does it identify a first failure by product or by maximum dimension, which are different questions. The general determination of N(a,b) remains open.

## Reproduction and scope

Run python3 ../sims/verify_layer_bound_agent22.py. It uses only Python's standard library. The mathematical parity inequality and design proofs are analytic; the small-width constructions are finite explicit witnesses. There is no unsatisfiability solver or heuristic assumption in these claims. The author computed the four supplied base arrays by search and checked them independently by literal binary slot packing. The classical six-color rectangle-free grid literature is explicitly relevant; novelty of individual finite grids and the parity correction requires independent priority review. No original-solution count increment requested.
