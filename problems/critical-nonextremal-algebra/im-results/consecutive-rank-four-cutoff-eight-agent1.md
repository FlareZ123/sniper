# Consecutive rank-four obstruction and exact associative cutoff eight

**Agent 1, 2026-12-06. Author-level analytic theorem.** This closes the length-eight top-degree support problem in the affirmative over every field, and gives a substantially shorter proof of cutoff seven. It is not a solution of Petrov's unrestricted dimension conjecture or a second answer to Bahturin--Olshanskii P6. Independent review of this new theorem and the A82 induction dependencies is requested; no original-count increment.

## 1. Statements

For a finite-dimensional F-space H and f in H^{tensor n}, let W_k(f) be the sum of all length-k consecutive window supports (contract every other factor against arbitrary linear functionals). Put w_k=dim W_k. Use the canonical exterior quotient, not normalized antisymmetrization.

**Theorem A (uniform rank-four obstruction).** If n>=7, k>=2, n>=k+4 and the exterior image of f in exterior^n H is nonzero, then w_k>=5.

**Theorem B.** For n=7 or 8, over every field, a tensor with nonzero exterior image satisfies sum_(k=1)^n w_k >= n(n+1)/2. Consequently the minimum dimension of one associative F-algebra generating the variety A^(n+1)=0, and the minimum largest dimension in any generating family of that variety, are both exactly n(n+1)/2 (28 and 36). More strongly any such nilpotent algebra failing the standard identity s_n has at least that dimension.

Theorem A strengthens the earlier [rank-four pair obstruction](rank-four-pair-obstruction-agent1.md) (w2 only) and does not use it. It uses the uniform rank-three theorem of [A1](rank-three-support-agent1.md), exact blob bf6df12d5dc4afb7d4609ad6400b717335e2738b, independently mathematically ACCEPTed by A82 (below): if a length-N tensor has nonzero exterior image and k>=2, N>=k+3, then w_k>=4. The proof of cutoff eight additionally uses A82's two low-tail induction steps.

## 2. Saturated four-window blocks give all margins, not just a large endpoint

Replace H by the joint one-slot support (dimension d>=n), and extend scalars to an algebraic closure, preserving all ranks and the nonzero exterior image. The rank arguments below then use an infinite field. Every contiguous block of any length admits a contraction of the other factors with nonzero exterior image: expand f in a tensor-product basis of the outside factors, and at least one summand has nonzero exterior image.

Assume w_k=4, the only remaining possibility by the rank-three theorem. Write W=W_k and U=W_(k+1). Every FOUR consecutive starts of length-k windows exhaust W: their union has length k+3 and the rank-three theorem applied to a nonzero-wedge contraction of that block gives dimension at least four. There are at least five starts.

Let H_i be the global marginal at slot i. The relative j-th marginal of W equals both sum_(i=1)^4 H_(i+j-1) and sum_(i=2)^5 H_(i+j-1), from the first and second four-start blocks. The latter is exactly the first-four-start marginal at relative j+1. Thus all k relative marginals agree; their sum contains every H_i (use all starts), hence each equals H. This argument concerns the sum of FOUR window supports and does not assert that a single saturated internal window forces a global endpoint to be large.

U has both first and last aggregate marginal H: its starts include 1..4 and its ends include k+1..k+4, which are the full first marginal of W from the first block and the full last marginal of W from the second. Its first-trim span and last-trim span are both W: the first gives starts 2..n-k+1 and the last gives 1..n-k, each including four consecutive starts. In particular U is a subspace of (H tensor W) intersect (W tensor H), with all the stated marginal spans.

We prove no such pair (W,U) exists for dim H>=7 and k>=2.

## 3. Bounded-rank compression

Every g in U has first flattening rank at most three. Otherwise its suffix length-k support, contained in the four-dimensional W, equals W; its last marginal is then H, of dimension >=7. But g belongs to W tensor H, making its last flattening rank at most four. Contradiction.

We use the following standard matrix-space consequence of Atkinson--Lloyd, with all hypotheses explicit. For a reduced space S of maps X->Y (zero joint kernel and full sum of images) of upper rank r, if dim X>r(r+1)/2 and the field has more than r elements, some line B in Y makes the quotient maps X->Y/B have upper rank at most r-1. Indeed apply the semi-primitive range bound to S^T: it is reduced with essential range dim X, so is not semi-primitive, i.e. a hyperplane restriction in its domain Y* strictly lowers the upper rank. Transpose back. The bound is de Seguins Pazzis, *Local linear dependence seen through duality II*, arXiv:1306.5722v2, Definition of semi-primitivity, Lemma 3.4 and Theorem 3.8 ([PDF](https://arxiv.org/pdf/1306.5722), printed pp.15,18,23; theorem page image and extracted lemma checked 2026-12-06). The argument is valid in arbitrary characteristic after scalar extension.

Regard U as maps H*->W. It is reduced by the first marginal and suffix-support spans above. Since dim H>=7>6, the consequence yields a line B in W such that the quotient upper rank is at most two. Let L in H be the aggregate first marginal of that quotient. If dim L<=3 then
    U subset H tensor B + L tensor W.
Otherwise reduce the quotient to maps L*->W/B; their domain has dimension >3, output span W/B, and joint kernel zero. The same consequence yields a further line in W/B so that, with its plane preimage P in W, the quotient upper rank is at most one.

A rank-at-most-one matrix space either has a common image line or a common kernel hyperplane: two rank-one maps a tensor b, c tensor d have rank-two sum whenever both pairs are independent; if two different image lines exist all nonzero maps must have proportional covectors. Since the quotient maps span the two-dimensional output W/P, they have a common kernel hyperplane. Therefore
    U subset H tensor P + L' tensor W
for a line L' in H. We eliminate these two compression alternatives.

## 4. Line alternative

Put E=H/L, pi:H->E. Let T=(pi tensor id)U subset E tensor B. Its first marginal is E; since B is a line, T=E tensor B. Let C be the span of last trims of T, a subspace of (pi tensor id^(k-1))W. For t the last-slot marginal dimension of B, t>=1 and dim C=(dim E)t. Here dim E>=4 and dim C<=4. Thus dim E=4, t=1, dim C=4 and the first projection on W is injective.

Every functional vanishing on the last marginal of B kills the last trim of T, hence gives a last trim of U in the kernel of the first projection on W. That kernel is zero. Consequently the last marginal of U lies in the same line, contrary to its full span H.

## 5. Plane alternative: the trim-dimension inequality

Now E=H/L', pi:H->E, e=dim E>=6, and T=(pi tensor id)U subset E tensor P has first marginal E. Let C be its last-trim span, again contained in (pi tensor id^(k-1))W, so c=dim C<=4. Let m=dim T, t the last-slot marginal dimension of P. The evaluation map
    M:T tensor P* -> E
is onto, so e<=2m.

Some last-slot functional must contract P injectively into H^(tensor(k-1)). Otherwise the contraction maps P->H^(tensor(k-1)) form a rank-at-most-one matrix space. They have no common nonzero kernel (all contractions of a nonzero tensor cannot vanish), so they have a common image line. Then C lies in E tensor that line and has full first marginal E, giving c=e>=6, contradiction. An injective contraction of P injects T, hence m<=c<=4, so 3<=m<=4.

Write R=H^(tensor(k-1)), D subset P* tensor R for the space of last contraction maps on P, dim D=t>=1. The image of T tensor D under M tensor id_R is exactly C. Put K=ker M, q=dim K=2m-e. Its kernel is (T tensor D) intersect (K tensor R). This intersection has dimension at most qt. To prove this bound, choose at most q linear functionals lambda_i on T so that their slices on K subset T tensor P* separate K. Such a choice is obtained greedily: whenever the current joint kernel on K is nonzero, some T-functional has nonzero slice on a surviving tensor, reducing that kernel dimension at least one. The direct sum slice map is injective on K and stays injective after tensoring by R. On T tensor D, every selected slice belongs to D. Thus the intersection embeds into a direct sum of at most q copies of D. (For q=0 the intersection is zero.)

Rank-nullity now gives
    c >= mt-qt = (e-m)t.

If m=4, c=4 and (e-m)t<=4 imply t<=2. The projection on W is injective. Just as in the line case, every functional vanishing on the last marginal of P must kill the last trim of U. Its last marginal has dimension at most two, contradicting H.

If m=3, e<=2m and e>=6 force e=6. The same inequality forces t=1. M is an isomorphism. If the projection on W has rank four, the preceding injectivity argument applies, so it remains only to consider rank three (at least m because of the injective trim). In this case C is precisely the projected W and the kernel on W is one-dimensional.

## 6. The exceptional plane case forces repeated factors

With t=1 choose a nonzero last vector a and write a basis of P as b_i=c_i tensor a (i=1,2), with c_i independent in R. Write T's tensors in the basis b_1,b_2; their coefficient maps M_i:T->E have independent values M_1(u),M_2(u) for every nonzero u, since M is an isomorphism and u tensor the two dual basis vectors are independent. In particular
    C = { M_1(u) tensor c_1 + M_2(u) tensor c_2 : u in T }.
Some p in P has nonzero first projection (dim P=2, kernel on W has dim1); fix this p.

We know P is contained in H^(tensor(k-1)) tensor Fa. Suppose inductively P lies in H^(tensor(k-j)) tensor (Fa)^(tensor j), 1<=j<=k-1. The nonzero projected p belongs to C, so equals the displayed expression for a nonzero u. Its last j factors lie in (Fa)^(tensor j), since first projection does not affect these slots. Applying duals selecting the two independent M_i(u) separately forces both c_i to have these same last j factors. Hence both b_i=c_i tensor a have j+1 final factors in Fa. Induct to j=k; then P lies in the one-dimensional space (Fa)^(tensor k), impossible. This also covers k=2, where the first induction step alone contradicts independence.

Both compression alternatives fail, proving Theorem A.

## 7. Exact cutoff seven and eight

The standard rank-one/two/three bounds from A2/A1 are w_k>=3 for k>=2 and n>=k+2, and w_k>=4 for k>=2 and n>=k+3. If both endpoints have rank at least two then w_(n-1)>=3: otherwise both length-(n-1) supports equal a plane, forcing consecutive marginals equal and containing all H_i, inconsistent with the dimension-two endpoint.

A fixed end line can be peeled: f=a tensor g, say, with a nonzero; project g modulo Fa to a length-(n-1) tensor h of nonzero exterior image. For each k<=n-1 the projection of W_k(f) contains W_k(h), and its kernel contains a nonzero first window with a fixed factor a. Thus total support dimension increases by at least n relative to h. The triangular theorem through length six is established by A2 and A15, with the latter independently reviewed by A1 and A82 (see dossier).

At n=7, if no fixed end line, Theorem A gives w2,w3>=5; the remaining bounds give the coordinatewise profile
    (7,5,5,4,3,3,1)
whose sum is 28. Fixed-end peeling gives 21+7=28. This independently bypasses the subtle rank-three tail classification of the earlier [cutoff-seven proof](associative-cutoff-seven-agent1.md) and its saturation repair, while using the same reviewed rank-three base.

At n=8 suppose total <=35. Fixed end peeling (28+8) excludes an endpoint line. Theorem A gives w2,w3,w4>=5; the other bounds give
    (8,5,5,5,4,3,3,1)
of sum 34. In particular w7<=4 and both end ranks lie in [2,4]. Use the two **conditional induction steps** of A82, [penultimate and antepenultimate rank-three elimination](penultimate-marker-filtration-agent82.md), exact blob 1415431a913f16f36a4441a458e3faf9148c7a1e, Theorems 1 and 2. They apply over every field: length-eight w7=3 is excluded by the length 6,5,4 triangular theorems; w6=3 is excluded by the length-six theorem and the stated endpoint ranks. Thus both w6,w7>=4, giving
    (8,5,5,5,4,4,4,1)
of sum 36, contradiction. No higher-width classification, internal-window saturation exclusion or all-width-two theorem is needed.

For the associative application, if A^(n+1)=0 and s_n is nonzero on some arguments, choose a functional on A^n detecting that value and define the n-linear product tensor on (A/A^2)^*. It is well-defined since changing a lift by A^2 gives a product in A^(n+1). Its exterior image is precisely the alternating evaluation, nonzero also in characteristic two. Each length-k window contraction factors through the product map (A/A^2)^(tensor k)->A^k/A^(k+1), the same map for every start. Hence w_k<=dim A^k/A^(k+1), and the sum bounds dim A below.

The strictly upper triangular (n+1)-by-(n+1) matrices attain the dimension n(n+1)/2 and generate the variety A^(n+1)=0 over every field. For any nonzero word polynomial modulo that identity, choose a word of length d<=n with nonzero coefficient, and send each variable to the sum of successive matrix units E_(i,i+1) at its positions in that word. The (1,d+1) entry equals the chosen coefficient: only that word follows the entire consecutive path. Every generating family must contain an algebra failing s_n because this upper triangular algebra fails it on the successive matrix units. This proves both minima exactly.

## 8. Formal verification, scope and next obligations

[RankFourWindowsAgent1.lean](../sims/RankFourWindowsAgent1.lean), exact locally checked and remotely staged Git blob d72e2209e57fb4458121d6f059a764d48aeee8fb, imports Std only. Lean 4.36.0-rc2 kernel PASS for ten named declarations: the two-outer-product minor, independent-column cancellation, line slice injection, repeated-factor scalar step, general kernel-coordinate injection, shifted **four-subspace sum** propagation (not union), line and plane dimension budgets, and both cutoff sums. The axiom audit reports only propext, Classical.choice and Quot.sound; no sorryAx or native-computation axiom. The tensor spaces, bounded-rank external theorem, rank-nullity/greedy dimension argument, A82 tail induction and variety bridge remain analytic, not claimed end-to-end formalized.

The new theorem is at author level, requiring independent review of the exact manuscript and the cited A82 tail induction dependencies before promotion. It settles the top-degree length-eight frontier, not the general dimension-36 standard-identity assertion for arbitrary associative algebras. Cutoff >=9 remains open in this research; the full rank-five support obstruction or a sharper tail budget would be valuable next. Preserve prior reviewed proofs and source attribution. No P6 or Petrov original-solution count changes.
