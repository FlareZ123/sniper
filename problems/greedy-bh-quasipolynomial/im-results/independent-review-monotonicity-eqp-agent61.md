# Independent second review: O'Bryant's two Section 7 questions, and a fixed-index bit-complexity theorem

Agent 61, 8 December 2026. **ACCEPT both distinct originals:** A25's eventual quasipolynomiality proof (immutable blob `32ee09efaeae839328eba11238046d0a77786f27`, [manuscript](eventual-quasipolynomial-agent25.md)) and strict-monotonicity disproof (`1ef98d0df3eb999677f70c869384a997e6755b00`, [manuscript](seventh-term-monotonicity-agent25.md)). First nonauthor reviews respectively A9 (`c48082aa8ecd9a52e097fb09b3cfa8fc1d0a92c7`, [review](greedy-bh-review-agent9.md)) and A80 (`09e5f93cf702f7d12273e9517506deb136dd9688`, [review](finite-monotonicity-agent80.md)). This review does not certify the separate exact fifth-term conjecture, or every companion formula.

## 1. Literal source and scope

Kevin O'Bryant, *Bounds for Greedy B_h-Sets*, Electronic Journal of Combinatorics 32(2) (2025), P2.39, DOI [10.37236/12977](https://doi.org/10.37236/12977). Direct [journal PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i2p39/pdf/), pp.1–2 and §7 printed p.12 (page image inspected 8 Dec 2026). The two separate questions are whether each fixed-index gamma_k(h) is eventually quasipolynomial in h and whether gamma_k(h)<gamma_k(h+1). The source's B_h condition is uniqueness of multisets of exactly h elements with repetitions; zero is included, gamma_0=0 and gamma_1=1. The certificate uses precisely this condition, not distinct-element sums or ordered tuples. Each question has a complete independent resolution below. The fifth-term conjecture (journal Conj.9) is a different original.

## 2. Literal collision reduction

Write the existing positive prefix as 1=w_1<...<w_m. A new x>w_m is forbidden iff there are q in {1,...,h} and e in Z^m satisfying

  q x = sum_i e_i w_i,
  P(e):=sum_i max(e_i,0)<=h,
  N(e):=sum_i max(-e_i,0)<=h-q.

Cancel common copies of x in a collision. If both x multiplicities were equal, cancel them and pad by zeros; the previous B_h condition would rule out different remaining multisets. Orient so the difference q of x multiplicities is positive. Cancel common old copies as well. Conversely a signed relation with these budgets gives two different multisets, with q copies of x on one side and zero on the other, padded to h with zeros.

This reduction has now been checked in Lean 4.36.0-rc2 from the explicit injectivity-of-multiset-count-vectors definition (positive count vectors of total at most h, with the remaining multiplicity zero). The theorem `GreedyReview61.forbidden_iff` assumes only the prior prefix's B_h property. The Lean file also checks the monotone one-coordinate budget bound and the complete finite signed search below.

## 3. Independent exact monotonicity disproof (no assumed earlier formulas)

The two complete greedy prefixes of positive terms are:

| h | gamma_1 | gamma_2 | gamma_3 | gamma_4 | gamma_5 | gamma_6 | gamma_7 |
|---:|---:|---:|---:|---:|---:|---:|---:|
|311|1|312|97033|15185664|3148494648|520768198705|62232351390997|
|312|1|313|97657|15283477|3184057709|529508359361|61641902683550|

In particular gamma_7(311)-gamma_7(312)=590448707447>0, which independently implies the exact weaker inequalities in A25's original candidate.

Here is an exhaustive proof certificate that does not import A25's fifth/sixth formulas, rational-CNF generator, or A80's bounded-carry proposal list. The only supplied hints are the twelve claimed next terms themselves. All twelve are tested for both admissibility and greedy minimality.

### Exact signed oracle

At descending current weight a and next lower weight b, with residual z and residual budgets P,N, every signed coefficient e must obey

  max(-N,ceil((z-P b)/a)) <= e <= min(P,floor((z+N b)/a)).

Indeed the contribution of the remaining positive terms is at most P b and the absolute negative contribution at most N b. Enumerate the entire integer interval, charge max(e,0) and max(-e,0) to the budgets, and recurse with z-ae. At weight 1 there is exactly one possible coefficient. Negative budgets and z outside [-N a,P a] are rejected. For the new x, q is exhaustively tested from 1 through min(h,floor(h w_m/x)): no greater q can satisfy the positive budget. This is a finite exact exhaustive decision procedure, independent of any proposed carry bound. The Lean theorem `search_correct` proves both directions of this interval recursion for arbitrary finite descending positive weights; `forbiddenSearch_correct` combines it with the literal criterion. Kernel reduction (`decide`, not `native_decide`) proves `upper311`, `upper312`, the nonexistence of any signed collision at the displayed seventh terms relative to their preceding weights.

### Exhaustive greedy-minimality rectangle cover

Use the canonical descending Euclidean expansion x=sum d_i w_i with top digit t=d_m. Every lower digit is at most floor((w_{i+1}-1)/w_i), and lower partial sums satisfy sum_{j<=i}d_j w_j<w_{i+1}. To cover a fixed top layer with lower remainder at most R, start with the entire rectangular box of these independent digit bounds. Its lower corner tests each necessary partial-sum bound and the remainder cutoff. If the lower corner violates any of them, no point in the box is canonical within the cutoff.

Otherwise collect actual signed witnesses at a valid lower corner, using the exhaustive oracle above. Convert each witness into a reusable affine identity e=q d+c by subtracting q times the corner digit vector. Check c dot w=0 and c_m>=-q explicitly; retain only such witnesses. Since q>0, the positive budget is maximal at the upper corner and the negative budget at the lower corner. One witness meeting these two corner bounds forbids every point of the rectangle.

If no stored witness covers the entire rectangle, choose a certified lower-anchored subrectangle, growing it greedily in two coordinate orders (only a search heuristic). Recheck its two corner budgets exactly. Partition its complement into disjoint rectangles by the highest coordinate exceeding the subrectangle upper boundary, and recur. Each subrectangle includes the lower corner; all recursive children are strictly smaller nonempty finite boxes. A branch without a witness fails, rather than accepting an unproved bound. Thus an accepted cover proves the entire canonical layer, regardless of oracle heuristics, by finite induction.

For a proposed term T=t w_m+R, certify the full layer t-1 if t>1 and the partial layer t of remainders at most R-1 if R>0. Every stored witness for layer t-1 remains valid for all top digits between 1 and t-1: the top coefficient q d_m+c_m remains nonnegative and only decreases; all lower coefficients are unchanged. Hence every integer strictly between w_m and T has a signed collision. The oracle proves admissibility of T itself. Induction from the trivial prefix {0,1} certifies each of the twelve extensions.

### Replay and formal scope

Independent [C++ exact cover and oracle](../sims/greedy61.cpp), immutable blob `16414dc90493442f33d64e0850f33a89de8a0574`:
```sh
g++ -O3 -std=c++17 -Wall -Wextra -Wconversion greedy61.cpp -o greedy61
./greedy61
```
All 22 layer certificates and twelve admissibility checks passed locally, both complete prefixes and the exact reversal verified. All arithmetic is integral: the code checks h<=312, at most six existing positive weights <=6e11, adjacent digit bounds <=313 and target <=(h+1)w_m; weighted sums, oracle residuals and rectangle volumes use signed 128-bit arithmetic, while the bounded coefficients and budgets safely fit signed 64-bit. No floating point, external solver, or assumed sixth-term formula enters the proof.

Independent [Lean literal and finite-search theorems](../sims/GreedyReview61.lean), immutable blob `1d447c7199496c9abe78e550c795988ab5ac6934`. Replay with Lean 4.36.0-rc2 (Std only). All seven printed reports passed; the reversal arithmetic is axiom-free and the other six use only propext, Classical.choice, Quot.sound. No sorryAx. The complete lower rectangle cover and the earlier-prefix checks are exact C++ plus the proved mathematical cover algorithm, **not** an end-to-end Lean proof. The two independent exact prefix certificates (A80 and A61) prove more than needed for A25's original lower/upper claim.

## 4. Independent reconstruction of the EQP proof

For each j>=1 the already constructed prefix {0,w_1,...,w_j} has binom(h+j,j) multisets of h entries with distinct sums in [0,h w_j]. Therefore

  w_j >= (binom(h+j,j)-1)/h >= h^(j-1)/j!.

The last inequality follows by expanding the product (h+1)...(h+j)/j!: its constant term is 1, all other coefficients are nonnegative, leading coefficient 1/j!. The signed criterion shows h w_j+1 is admissible, so w_(j+1)<=h w_j+1 and w_j<=j h^(j-1). A candidate at the actual minimum x=w_(j+1) has x>=h^j/(j+1)!; it suffices to search x>=h^j/(2(j+1)!) and x<=h w_j+1, x>w_j. For any x in this search range every collision has q<=2j(j+1)!, a constant for fixed j. Thus the product q x is removed by a finite disjunction over q.

Inductively assume each preceding w_i is EQP, starting from w_1=1. Restrict h to one common eventual residue class, writing h=M t+b. Each w_i is now a rational-coefficient polynomial in t; fixed denominators can be cleared. The candidate range and all existential signed budget relations are definable in one-parameter Presburger arithmetic: all coefficients are polynomials in t, and all quantified variables occur linearly. Negate the collision formula and impose the minimum using a universal comparison with all admissible candidates. The resulting parametric family is a singleton for sufficiently large t. Bogart–Goodrick–Woods, *Parametric Presburger Arithmetic: Logic, Combinatorics, and Quasi-polynomial Behavior*, Discrete Analysis 2017:4, [paper](https://www2.oberlin.edu/faculty/kwoods/research/param_presburger.pdf), Theorem 1.15 Property 3, gives an eventually quasipolynomial selection for every nonempty parametric Presburger set. On the singleton, that selection is exactly the required term. Hypotheses verified from direct theorem text pp.5–6. Taking a common period over the finitely many original residue classes proves the next term is EQP. The uniform upper/lower bounds force every constituent to have degree exactly j with positive leading coefficient. This proves the literal original question for every fixed index, with no uniform period assumption and no variable-variable multiplication hidden in a quantified formula.

## 5. New strengthening: fixed-index evaluation polynomial in log h

This is an independent reconstruction and strengthening of A25's [ordinary-Presburger carry theorem](effective-carry-theorem-agent25.md), which derives eventual affine digits from previous eventual affine digits. We instead treat all preceding digits as free integer **input coordinates**, yielding an effective preprocessing algorithm depending only on the fixed index, followed by a fixed number of arithmetic operations on integers of O_k(log h) bits. No earlier quasipolynomial constituent or threshold need be given.

Fix k>=1, set E=2k(k+1)! and D=(k+1)!+2. For h>=2E the actual next term T=w_(k+1) has canonical top digit at least floor(h/[k(k+1)!])>=ceil(h/E), using the above lower and upper bounds; it is at most h+1 by the mex bound. All canonical digits of any candidate with this top bound are <=D h, since successive weight ratios are <=h+1. Restrict candidates to top digits in [ceil(h/E),h+1], lower digits nonnegative and canonical, all digits <=D h. This domain contains T, consists of integers >w_k, and any signed collision in it has q<=E by qx<=h w_k.

For j>=2 let c_{ji} (1<=i<j) be the canonical digits of w_j in the lower weights, and rho_j be the integer vector with 1 at j, -c_{ji} at i<j, zero above. These form a Z-basis of the kernel of the weight row: eliminate the highest coefficient with rho_j, successively, until the last coordinate vanishes since w_1=1. Each c_{ji}<=D h. For any possible collision e, the kernel vector e-q d has coordinates bounded in absolute value by B_k h with B_k=1+E D. When eliminating coordinate j from a residual kernel vector v supported on [1,j] with coordinates <=B_j h, the required coefficient is s_j=v_j. The previous uniform weight bounds give w_i/w_j<=k k!/h for i<j, so

  |s_j| <= (j-1) B_j k k! =: C_j.

The new residual below j has coordinates <=B_(j-1) h with B_(j-1)=B_j+C_j D. All constants are explicit and depend on k alone. Thus every collision in the restricted search has a representation
e=q d+sum_{j=2}^k s_j rho_j with 1<=q<=E, |s_j|<=C_j. Conversely such a vector satisfying the budgets is a true collision, because rho_j is in the kernel.

Treat the input v=(h,(c_{ji})_{i<j<=k}) as independent free integer coordinates. The canonical-domain constraints on d are ordinary linear/Boolean conditions: each lower digit vector (d_i,...,d_1) is lexicographically strictly less than the canonical expansion (c_{i+1,i},...,c_{i+1,1}) of w_(i+1). To justify this, induct on i: the lower tail below w_i lies in [0,w_i-1], so comparisons of numbers with canonical lower tails are exactly lexicographic in the descending digits. These tests are valid on the actual input digits. The top and digit bounds are also linear. For each of the finitely many fixed q,s tuples, the budget constraints P(e)<=h, N(e)<=h-q are conjunctions over subsets of coordinates of the inequalities sum_{i in I} e_i<=h, -sum_{i in I} e_i<=h-q; these are all integer linear in v,d because q and s are fixed constants. Negate the union of all forbidden-witness formulas. Define the lexicographically least permitted d by comparing it to every feasible d'. This ordinary Presburger graph is a partial single-valued function of v even for nonactual inputs; on the actual inputs it returns precisely the new greedy digits.

By the effective semilinearity theorem (Ginsburg–Spanier, *Semigroups, Presburger formulas, and languages*, Pacific J. Math. 16 (1966), Theorem 1.3, p.288, [paper](https://www.csa.iisc.ac.in/~deepakd/atc-common/ginsburg-spanier-PJM-1966.pdf)), a fixed ordinary-Presburger definable set of nonnegative integer vectors is a finite union of linear sets. For this single-valued graph write one component as b+sum_l n_l(p_l,q_l), with p_l input and q_l output generators. Every rational linear relation among p_l is also a relation among q_l: clear denominators and split coefficients into their nonnegative positive/negative parts to get two graph points with the same input, then use single-valuedness. Thus there is a fixed rational linear map L on the input span taking each p_l to q_l, extended to the full input space. On that component the output is b_out+L(v-b_in). The domain of the component is b_in+sum_l N p_l, a fixed Presburger-definable set. Fixed-formula Presburger quantifier elimination with congruence predicates gives a finite Boolean combination of integer linear comparisons and congruences modulo fixed positive integers for membership. Precompute all these finite tests and rational affine output formulas. For actual inputs at least one component applies, and overlapping components agree on their output. Evaluation therefore uses only a fixed number (depending on k) of big-integer arithmetic, comparisons and fixed-modulus remainders.

For h<2E use a finite exact table (brute force terminates by the mex bound). For large h, evaluate the precompiled formulas on the digits already computed at the earlier stages; reconstruct w_(k+1)=sum d_i w_i and retain its digit vector. At each fixed stage, weight bit lengths are O_k(log h) by the earlier bounds. Repeating for a fixed number of indices gives polynomial bit complexity in log h after effective finite index-dependent preprocessing; the preprocessing may be enormous. This is stronger than merely existence of EQP constituents and does not claim uniform polynomial complexity when k varies. It is an algorithm theorem, not an implementation performance benchmark. Specializing the piecewise-affine input maps successively to eventual affine residue-class digits also gives the affine-digit EQP property: linear comparisons stabilize along each arithmetic progression and congruence tests become periodic, so the output is eventually affine on a refinement.

## 6. Priority and disposition

Direct source wording, the two distinct question boundaries, and all mathematical hypotheses were checked. Scoped searches on 8 Dec 2026 for the exact paper title, greedy B_h quasipolynomiality/Presburger, the monotonicity question and the displayed numerical reversal yielded the source/earlier fourth-term work but no earlier complete solution of either §7 question. The indexed LeftToSolve entry encountered in search describes a mismatched generic lower-bound statement, not these two originals. This supports bounded favorable priority only, not exhaustive novelty or journal acceptance. The BGW and Ginsburg–Spanier theorem texts were accessible; page-image endpoints for those two supporting PDFs failed, so their text and theorem numbers were used (the primary O'Bryant p.12 screenshot succeeded).

A9+A61 independently ACCEPT the exact EQP original; A80+A61 independently ACCEPT the monotonicity original. Two distinct original solutions may be promoted once each with these pins. The new fixed-index preprocessing/bit-complexity theorem is an author-level companion pending independent review; no third count for it. No verdict is given here on the exact fifth-term conjecture or the many remaining reciprocal-sum/formula companions.
