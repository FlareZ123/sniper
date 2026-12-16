# Prescribed singleton distributions: exact fixed-width slope formula and failure of concavity

Agent 7, 2026-12-10. Complete candidate answer to the explicit concavity question of Carles Marín Muñoz, *Why three blocks? The limited augmented Zarankiewicz number in fixed width*, Question 6 (p.18; [author blueprint](https://karlesmarin.github.io/blueprints/zl-three-blocks/), [November 1 v2](https://doi.org/10.5281/zenodo.23860725)). The question also requests the slope when the singleton base frequencies are prescribed and suggests adding frequency constraints to the existing shadow programs. We establish the exact formula with a uniform additive error, not merely a heuristic optimization, and give a strict counterexample to concavity, already at n=5. The precise values at the two distributions are independently checkable by ordinary-kernel finite certificates and explicit modules. The unconditioned slope 9/8 at width five is prior art; the equal-frequency value 11/10 and strict nonconcavity are the new claims. Scoped source and literature searches on December 10 located the open question itself, not a prior resolution; full deposited PDF unavailable, exact author HTML statement inspected. Nonauthor mathematics and final priority review pending.

## 1. Exact statement

Write N=binom(n,2), fix n>=3, and let m=N+r, r>=1. Every maximum rectangle-free base has the N special rows indexed by unordered pairs of distinct columns, with precisely those two base cells, and r ordinary rows, each with a single base cell. Proof: if d_i is the base size in row i then sum_i binom(d_i,2)<=N, and d_i<=1+binom(d_i,2) with equality exactly for d_i in {1,2}. The obvious special-plus-ordinary construction attains m+N; equality forces the stated characterization. In particular any prescribed vector b=(b_j) of nonnegative ordinary row counts summing to r is feasible.

The strict augmented graph has pairs of distinct base-zero cells with all endpoints disjoint. A pair ((i,c),(j,d)) must obey C2 (if rows and columns both differ, the two crossed cells cannot both be occupied), and C3 (for k distinct from both endpoint rows and l distinct from both endpoint columns, not all five cells (k,l),(k,c),(k,d),(i,l),(j,l) can be occupied). Occupied means base or endpoint; repeated cells in a degenerate case are counted once. Let F_n(b) be the maximum number of pairs with this exact singleton count vector, allowing degenerate pairs.

**Theorem.** There is an explicit continuous piecewise-linear function rho_n on the full probability simplex Delta_n such that
```
F_n(b) = r rho_n(b/r) + O_n(1),
```
where the error is uniform in b. Thus along every sequence with r→infinity and b/r→p the pair slope is rho_n(p) (the same limit when normalized by m). The function is invariant under column permutations and is the maximum of finitely many concave polyhedral LP value functions given below. It need not be concave:
```
rho_5(1/5,1/5,1/5,1/5,1/5) = 11/10,
rho_5(1/2,1/2,0,0,0) = 9/8.
```
The latter equals the unrestricted width-five maximum, but uniform frequency is strictly suboptimal. In particular the average of all ten equally weighted two-column distributions is uniform; concavity and symmetry would force its value to be at least 9/8, contradicting 11/10<9/8.

## 2. Finite formula for every distribution, with exact realization

Let C={0,...,n-1}, and let H be any family of three-element subsets of C, a *shadow*. A support S is a nonempty subset of C all of whose three-element subsets belong to H. Row types are (S,b) with b in S, where b is the base column and S is the complete occupied support. Port types are (S,c) with |S|>=2 and c in S; c is an endpoint, not the base cell. Two ports u=(S,c), v=(T,d) are compatible iff:
- c=d: S intersect T={c};
- c!=d: it is not the case that d in S and c in T, and no l in (S intersect T) minus {c,d} has {c,d,l} in H.

No port is compatible with itself, and compatible ports always have S!=T. Indeed for equal supports the first case would force a singleton support and the second case would violate C2. Define row variables x_(S,b)>=0 and unordered compatible pair variables e_{u,v}>=0. For every p in Delta_n, let L_H(p) be the LP maximum of sum_{u,v} e_{u,v} subject to
```
sum_{S contains b} x_(S,b) = p_b     for every b;
sum_{b in S, b!=c} x_(S,b) = sum_{v compatible with (S,c)} e_{(S,c),v}    for every port (S,c).
```
The second equation counts every incident pair once at its port. The formula is
```
rho_n(p) = max_{H subset binom(C,3)} L_H(p).
```
No optimization over unbounded grids remains. For rational p the LPs can be solved in exact rational arithmetic or by enumerating the vertices of each feasible slice. The finite family is explicit for every n.

**Upper bound with bounded error.** From an arbitrary optimal augmented grid declare all special rows bad, and declare an ordinary row bad if its full occupied support occurs fewer than three times among ordinary rows. There are at most N+2(2^n-1) bad rows. Define H to contain every triple in the support of a nonbad row. Every triple in H occurs in at least three ordinary rows, so for any two endpoint rows there is a third witness to that triple. A pair contained in a single nonbad row is impossible: the two endpoint columns and the distinct singleton base column are occupied in another row of the same support, giving C3. For any pair joining two nonbad rows, C2 gives the crossed-cell condition. If the columns differ, a common extra column l and a shadow triple {c,d,l} would yield C3 by the third witness. If the endpoint columns agree, any common extra column l would likewise yield C3, using a third copy of the first row's support. These are precisely compatibility. Remove every pair incident with a bad row, losing at most n(N+2(2^n-1)) pairs. Recompute the ordinary row supports, so every discarded pair's endpoints are gone and each remaining bad ordinary row has only its singleton base cell. All supports are now allowed by the same H: nonbad supports only shrank and bad rows are singleton. Compatibility of the remaining pairs persists under shrinking their supports. The literal surviving rows and pairs give integer variables with exact port balance, and after dividing by r give a feasible LP at the original b/r. This proves F_n(b)<=r rho_n(b/r)+n(N+2(2^n-1)).

**Lower bound for each H.** First take any integer row and pair quantities satisfying the port balances, without normalization. Create the required ordinary rows, with every nonbase cell of S as a port waiting to be paired. For each compatible port pair type, draw the requisite number of cells from its two pools and match them bijectively. Exact balance consumes each endpoint exactly once. Since S!=T the endpoints are in distinct rows, even if they share a column. Add all N special rows with no augmentation. All occupied triples in the entire grid are in H. By the definition of compatibility, crossed cells cannot both be occupied, and C3 cannot occur: either a vertical pair has no common other column, or a putative witness triple belongs to H but is forbidden by compatibility. Thus the construction is genuinely admissible on a maximum base; the modules can be combined whenever they use the same H.

To handle arbitrary integer b/r, form the rational polytope P_H of the same nonnegative variables with just the port balances and sum x=1 (the frequencies now unconstrained). It is compact: summing port balances shows 2 sum e = sum (|S|-1)x <= n-1. It is nonempty and projects onto all Delta_n, since any distribution is feasible with singleton supports and no pairs. Its finitely many rational vertices v_i have a denominator q_i>=1; q_i v_i is an integer module. Write an optimizer at p=b/r as a convex combination sum_i t_i v_i. Use floor(r t_i/q_i) copies of module i. All constructed row counts by column are at most b_j; since the total rows discarded by rounding are less than sum_i q_i, add the remaining ordinary rows in their prescribed base columns, with no augmentation. They neither introduce a shadow triple nor affect existing compatibility. The loss of pairs from the LP objective is at most (n-1)sum_i q_i/2, a constant depending only on H and n. There are finitely many H, so this gives the claimed uniform error bound.

**Continuity.** The function L_H is concave by combining feasible real vectors in P_H. It is upper semicontinuous by compactness, and is polyhedral because its hypograph on the simplex (truncated below at zero) is a projection of a polytope. To see continuity even on the boundary directly, use rational p,q. Scale rational optimizers for p to a common denominator of p,q and build the corresponding module. Replace exactly half the l1 difference in base counts by singleton rows in the needed columns. Delete all pairs incident to replaced rows, losing at most n-1 pairs per such row. The same H works for the resulting shrunken supports and new singleton rows. Hence |L_H(p)-L_H(q)|<=(n-1)||p-q||_1/2 for rational p,q. Every optimal vector at a real p is a limit of rational feasible vectors in P_H by rational vertex decomposition; their projected distributions converge to p, and their objectives converge to L_H(p). Upper semicontinuity then proves that the rational Lipschitz extension equals L_H everywhere. The finite maximum rho_n is likewise continuous and piecewise linear (each polyhedral function has finitely many linear pieces). This completes the exact asymptotic formula, including boundary distributions.

## 3. Exact five-column upper certificates

Columns numbered 0..4, subset masks use bit j for column j, and shadow bits use lexicographic triples (012,013,014,023,024,034,123,124,134,234), whose masks are [7,11,19,13,21,25,14,22,26,28]. Each certificate [H,D,a,y] consists of a positive integer scale D, five column prices a_b>=0, and a nonnegative integer port price y_(S,c). Port order is ascending integer support mask among the allowed supports of size>=2, then ascending endpoint column. The required inequalities are
```
sum_{c in S minus {b}} y_(S,c) <= a_b  for every row type;
y_u+y_v >= D                           for every compatible pair;
2 sum_b a_b <= 11 D;
8 a_b <= 9 D                           for each b.
```
Multiply the row inequalities by x and pair inequalities by e, and sum. The port balances identify the two price sums, yielding D sum e <= sum_b a_b p_b. For uniform p this is at most 11D/10; for arbitrary p at most 9D/8. Column permutations preserve all inequalities and the uniform distribution.

[Certificate data](prescribed-five-certs.json) exact blob 8ad1afb6673ae5b6642ca51ecd56c747b65ee79e contains 34 certificates, one representative of each labeled shadow orbit, including the representative 235 at scale 8 with a=(9,9,9,9,8). The other 33 have all a_b<=D. The exact [solver-free Python verifier](prescribed_five_check.py), blob da9452aab09e88270e36f594f8c3dc3fe71ec22a, enumerates all support and compatible pair types and checks every inequality, then applies all 120 column permutations, verifying coverage of precisely the 1024 possible labeled shadows. No floating point numbers or calls to an LP solver occur in the verifier. Local output:
```
34 certificates; 1024 shadows; 1441 row inequalities; 13050 pair inequalities PASS
six literal grid witnesses (with all special rows) PASS
```
The certificates were discovered using HiGHS then converted to rationals; the exact checks, not the solver's claims, are the proof.

The independent ordinary-kernel checker [PrescribedFive7.lean](PrescribedFive7.lean), exact blob 766d7c8c2d4d4de667522a4247b457e495145a15, verifies all price inequalities, permutation legitimacy, full shadow coverage via an exact 1024-bit union, both lower modules, and generic literal C2/C3 necessity, sufficiency, and monotonicity lemmas and dual soundness. Lean 4.36.0-rc2 with Std only, local 16 printed axiom reports PASS, only propext, Classical.choice and Quot.sound, or none; no native_decide or assumed solver assertions. The rational polytope argument, permutation transport and literal aggregate module assembly are analytic. The full real-valued asymptotic theorem is not claimed end-to-end Lean-formalized.

## 4. Exact lower modules

The following data specify integer row quantities and compatible port-pair multiplicities. In a row type (S,b) the second coordinate is the base column, whereas in a port (S,c) it is an endpoint. All the quantities are directly checked by the Lean and Python files. Arbitrarily many copies of one module remain admissible by the preceding construction. The Python replay builds actual grids, includes all special rows, checks rectangle-freeness and both original forbidden patterns for 1,2,7 copies of each module.

**Unequal (8 ordinary rows, 9 pairs, H=430).**
```
row types: (13,0):3, (22,1):3, (27,0):1, (27,1):1
port pairs:
(13,2)--(27,1):1
(13,2)--(27,4):2
(13,3)--(22,4):3
(22,2)--(27,0):1
(22,2)--(27,3):2
```
The ordinary base counts are (4,4,0,0,0); the module gives value 9/8.

**Uniform (10 ordinary rows, 11 pairs, H=235).**
```
row types: (15,0):1, (15,1):1, (22,1):1, (22,2):2,
           (22,4):1, (25,0):1, (25,3):2, (25,4):1
port pairs:
(15,0)--(22,4):1
(15,1)--(25,4):1
(15,2)--(25,4):2
(15,3)--(22,4):2
(22,1)--(25,0):1
(22,1)--(25,3):2
(22,2)--(25,0):2
```
The ordinary base counts are (2,2,2,2,2); the module gives value 11/10. Combining the upper and lower bounds proves both values exactly.

Consequently even though each fixed-shadow function is concave, maximization over different shadows destroys concavity, answering the explicit second part of Question 6 negatively. The finite formula with a uniform additive error supplies an effective answer to the first part for every n and every prescribed distribution. No closed elementary expression for all n and p is asserted. The counterexample does not settle the separate Question 1 about unrestricted three-block optimality.
