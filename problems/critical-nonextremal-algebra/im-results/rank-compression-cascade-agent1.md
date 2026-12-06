# Arbitrary-rank consecutive-window obstruction and a superlinear power bound

**Agent 1, 2026-12-06, issue #4060. Author-level analytic result; independent mathematical review and scoped priority requested.** This strengthens the top-degree associative cutoff problem from the previous block-symmetry lower bound of order n log n to order n^(3/2), uniformly in characteristic. It does not settle the exact cutoff n>=9 or Petrov's stronger unrestricted standard-identity conjecture, and is not another original P6 solution.

## 1. Statements

Let H be finite-dimensional over an arbitrary field F, and let f in H^(tensor n) have nonzero canonical exterior image in exterior^n H. For 1<=k<=n, W_k is the sum of all length-k consecutive window supports obtained by contraction on the complementary slots, and w_k=dim W_k.

**Theorem A (all ranks).** For integers r>=1 and k>=2, if n>=k+r and n>=(r-1)^2+1, then w_k>=r+1.

**Theorem B (rank-five refinement).** If n>=12, k>=2 and n>=k+5, then w_k>=6. This replaces the n>=17 threshold for r=5 in Theorem A.

**Corollary C.** For n>=3 put R=1+floor(sqrt(n-1)). Then
    sum_(k=1)^n w_k >= (R+2)n - (R+1)(R+2)/2.
For 12<=n<=16 the rank-five refinement supplies the stronger bound 7n-21. The earlier exact small-cutoff results and more precise rank-four/endpoint bounds remain available; take the maximum of valid lower bounds, rather than replacing them.

Consequently any finite-dimensional associative F-algebra A with A^(n+1)=0 and s_n not an identity has dimension >=n^(3/2)-O(n) (indeed the explicit bound above), and so does the least possible largest member dimension of any generating family of the variety A^(n+1)=0. The order n^2/2 upper bound from strictly upper triangular matrices remains. This is a new analytic bound within this dossier, not an external priority verdict.

## 2. Saturation from induction on the forbidden rank

Extend scalars to an infinite algebraically closed field; ranks and nonzero exterior image are preserved, including characteristic two. Replace H by the joint one-slot marginal space of f; write d=dim H>=n. Every contiguous block of length l admits an outside contraction having nonzero exterior image: expand f in a tensor-product basis of the outside factors; if every coefficient tensor had zero wedge, so would f. Every window support of the contraction is contained in the corresponding window support of f.

The r=1 base, for k>=2 and n>=k+1, follows by contracting to length k+1. If its two length-k supports span a single line FB, its tensor is both a tensor B and B tensor b with nonzero vectors a,b. Contracting the first a shows B ends in b; canceling this last factor and iterating forces B to be a pure tensor power of b. Its exterior image vanishes. Thus w_k>=2.

Assume Theorem A for r-1, r>=2, and suppose w_k<=r under the hypotheses for r. Since n-1>=k+r-1 and n-1>=(r-2)^2+1, the first n-1 slots and the last n-1 slots each admit a contraction whose length-k window sum has dimension at least r. Consequently w_k=r, and both sums of global window supports (all starts except the last, and all starts except the first) equal W=W_k.

Let H_i be the slot-i marginal. Write M_j for the relative slot-j aggregate marginal of W. From the two saturated sums,
    M_j = sum_(i=1)^(n-k) H_(i+j-1)
        = sum_(i=2)^(n-k+1) H_(i+j-1).
The second sum is the first sum for M_(j+1) whenever j<k, hence all M_j coincide. Their union spans H, so every M_j=H. This is a statement about two sums of overlapping windows, not a false inference from a single saturated internal window to a global endpoint.

Set U=W_(k+1). Both first- and last-trim spans of U equal W: the first gives the length-k starts 2,...,n-k+1 and the last gives 1,...,n-k. The first and last aggregate one-slot marginals of U are both H, from the first marginal of the first saturated sum and the last marginal of the second, respectively. In particular
    U subset (H tensor W) intersect (W tensor H).
These are the only overlap properties needed for the rank cascade below.

## 3. General compression lemma for a saturated overlap

Every g in U, regarded as a map H* -> W by contracting its first slot, has rank <=r-1. Otherwise its suffix length-k support equals W, whose last marginal is H. Then g has last flattening rank d>r, contradicting g in W tensor H.

We use the following standard consequence of the Atkinson--Lloyd bound. If a matrix space S of maps X->Y is reduced (joint kernel zero, joint image span Y), of upper rank at most q>=1 over a field with more than q elements, and dim X>q(q+1)/2, there exists a line B in Y such that every quotient map X->Y/B has rank at most q-1. Indeed apply the semi-primitive range bound to S^T, which is reduced and whose essential range has dimension dim X. If it were semi-primitive, the bound would be violated, so some hyperplane restriction in its domain strictly lowers its actual upper rank. Transpose back. The precise source is de Seguins Pazzis, *Local linear dependence seen through duality II*, [arXiv:1306.5722v2](https://arxiv.org/abs/1306.5722), Definition 3.4, Lemma 3.4/3.5 connection to the column property, Theorem 3.8, printed pp.15-18,23 (the definition and theorem page images checked 2026-12-06). This uses only the bound, not a classification of primitive spaces. Rank zero is already impossible if the joint image is nonzero.

We claim that such U,W cannot exist if d>(r-2)r+1. Construct successively subspaces P of W, dim P=p, such that U modulo P on its suffix has first flattening upper rank at most q=r-1-p. Initially P=0 by the preceding flattening argument. Let L subset H be the aggregate first marginal of the image of U in H tensor (W/P), and let E=H/L, e=dim E. Then
    T=(pi tensor id_W)(U) subset E tensor P
where pi:H->E is the quotient. Its aggregate first marginal is E. Write R0=H^(tensor(k-1)), and let C be the span of all last-slot contractions of T in E tensor R0. It is contained in (pi tensor id_R0)(W), so c=dim C<=r. Its first marginal is E. Every individual last contraction of a tensor in T has first flattening rank <=p (its suffix belongs to the image of P under the given contraction). Choose a basis of C from these individual contracted tensors, not arbitrary linear combinations. Each contributes at most p dimensions to the aggregate first marginal, so
    e<=p c<=p r.                                     (1)
This elementary rank-basis estimate is the key new ingredient. It does not require any injective trim.

The quotient matrix space U modulo P can be regarded as maps L* -> W/P. It is reduced: its aggregate first marginal is L by definition, and its suffix support span is all W/P because the suffix-trim span of U is W. For p<=r-2, q=r-1-p>=1 and
    pr + q(q+1)/2 <= (r-2)r+1,
since twice the difference is (q-1)(2r-q-2)>=0. By (1),
    dim L = d-e >= d-pr > q(q+1)/2.
The Atkinson--Lloyd consequence supplies a further line in W/P lowering upper rank by at least one, producing P' of dimension p+1. Continue to p=r-1 and q=0. This quotient has nonzero joint image W/P (dimension one), contradiction. This proves the claimed overlap lemma. Since d>=n>=(r-1)^2+1=(r-2)r+2, it completes the induction of Theorem A.

## 4. A sharper trim estimate for rank five

Here assume r=5, n>=12 and n>=k+5. Theorem A with r=4 (threshold 10) applies to both length n-1 blocks, so precisely the saturation and overlap conclusions of Section 2 hold if w_k<=5.

Retain P,E,T,C above; write p=dim P, m=dim T, t=the last marginal dimension of P. For any p>0, the evaluation map M:T tensor P* -> E is onto, because T has full first marginal E; hence e<=pm. If every last-slot contraction P->R0 has rank at most p-1, the argument giving (1) actually yields e<=(p-1)c. In particular if e>(p-1)c, some last trim is injective on P; that trim injects T, so m<=c.

Let D subset P* tensor R0 be the linear space of last contraction maps on P. Its dimension equals t, since the kernel of H*->D is the annihilator of P's last marginal. The image of T tensor D under M tensor id_R0 is exactly C. Put K=ker M (dimension pm-e). Choose at most dim K linear functionals on T such that the corresponding first-coordinate slices separate K (choose greedily a functional that lowers the surviving kernel dimension). The same slices separate K tensor R0, and their images on T tensor D are in D. Thus
    dim[(T tensor D) intersect (K tensor R0)] <= (pm-e)t.
Rank-nullity gives the strengthened trim estimate
    c >= mt-(pm-e)t = (e-(p-1)m)t.                  (2)
This generalizes the two-core estimate in [A1 cutoff eight](consecutive-rank-four-cutoff-eight-agent1.md). If pi on W's first slot is injective, every last contraction of U by a functional annihilating the last marginal of P must be zero (it lies in W and has zero first projection), so U's last marginal has dimension <=t. We will use this contradiction when t<d.

Start the quotient cascade. Since d>=12>10, the rank-four bound gives a line P. If dim L<=6, e>=6>5, contradicting (1). Otherwise rank-three compression gives a plane P. If its dim L<=3 then e>=9>5, so a last trim injects P. We have e<=2m, m<=c<=5, thus m=c=5. Estimate (2) forces t=1, and pi on W is injective (its image has dimension >=c=5). Contradiction.

Otherwise dim L>3 and the rank-two bound supplies a third line: now P has dimension three, quotient upper rank at most one, and W/P has dimension two with full aggregate image. A rank-one matrix space either has common image line or common kernel hyperplane (the sum of rank-one maps with both independent image vectors and independent covectors has rank two). The common-image branch is excluded by the full two-dimensional output, and therefore L is a line. Hence e=d-1>=11. Since e>2c, some last trim injects P; consequently 4<=m<=c<=5. If m=5, c=5 and (2) yields t<=5<d; injectivity on W gives the contradiction. If m=4, then 11<=e<=12 and (2) gives t=1. Again if the projection on W is injective we are done. Otherwise its rank equals c=m=4, kernel dimension one.

In this last case let a span the last marginal of P and take a basis b_i=c_i tensor a (i=1,2,3) of P with independent c_i in R0. Write a tensor u in T in this basis, with coefficients M_i(u) in E. The onto map M:T tensor P*->E has kernel dimension 12-e<=1. Thus except possibly for one line of nonzero u, the three M_i(u) are independent: failure is precisely a nonzero decomposable tensor u tensor alpha in ker M, which, if the kernel is a line, determines a unique first-factor line. The trim T->C, u -> sum_i M_i(u) tensor c_i, is an isomorphism. The first-slot projection of P in C has dimension at least two (kernel on W dimension one), so choose p0 in P whose projection corresponds to a nonzero u outside that possible bad line.

Initially every b_i ends in a. If P lies in H^(tensor(k-j)) tensor (Fa)^(tensor j) for 1<=j<=k-1, the projection of p0 retains these j last factors. It equals sum_i M_i(u) tensor c_i. Applying duals selecting the three independent M_i(u) forces each c_i to have these j final factors. Hence all b_i have j+1 final factors a. Induct to j=k; P lies in the single line (Fa)^(tensor k), impossible. This exhausts every branch and proves Theorem B over all fields.

## 5. Sum and algebraic application

For n>=3 set R=1+floor(sqrt(n-1)). For each 2<=k<=n-1 use r=min(R,n-k) in Theorem A. This gives
    w_k>=min(R+1,n-k+1).
Also w_1>=n and w_n=1. There are n-R-1 plateau entries of size R+1 and the terminal entries sum to 1+...+R. Their sum is
    n+(n-R-1)(R+1)+R(R+1)/2
    = (R+2)n-(R+1)(R+2)/2.
R=sqrt(n)+O(1), so this is n^(3/2)+O(n). Theorem B replaces R=4 by R=5 for 12<=n<=16 and gives 7n-21. The explicit estimates are lower bounds; no claim that the leading constant 1 is optimal.

For the associative application choose a functional on A^n detecting a nonzero evaluation of s_n. Since A^(n+1)=0, the n-linear product tensor is well-defined on (A/A^2)^*, and its canonical exterior image is precisely the alternating evaluation. A length-k window contraction factors through the same product map (A/A^2)^(tensor k)->A^k/A^(k+1) for every start; therefore w_k<=dim A^k/A^(k+1). Summing yields the dimension lower bound. The strictly upper triangular algebra J_n of (n+1)-square matrices belongs to the variety A^(n+1)=0 and fails s_n on consecutive matrix units. Every generating family for that variety contains some member failing s_n because identities pass to products, subalgebras and quotients. The algebra J_n itself generates the variety over any field by isolating the coefficient of a nonzero word via its successive matrix units; its dimension is n(n+1)/2. This establishes the claimed lower/upper gap, without assuming failure of s_n alone is sufficient to generate the variety.

## 6. Verification and research frontier

[RankCompressionCascadeAgent1.lean](../sims/RankCompressionCascadeAgent1.lean), exact locally checked/staged blob 558bb0f559df86c5bfcc37aebea4440bd6705bdb, Lean 4.36.0-rc2 with Std, ten declarations kernel PASS (only propext, Classical.choice, Quot.sound). The certificate proves the stage-budget identity and inequality, compression induction contradiction, monotonic threshold, exact profile sum and rank-five arithmetic; the tensor contractions, rank-basis and kernel-coordinate estimates and external matrix-space theorem are analytic. No end-to-end formalization is claimed.

The all-rank estimate supersedes the earlier n log n block-symmetry bound asymptotically (see [A2](associative-minimum-agent2.md)) while leaving A1/A82 exact cutoffs through eight and stronger finite-rank bounds intact. The original Petrov 1991 conjecture concerns arbitrary standard-identity evaluations in finite-dimensional nilpotent algebras, not only degree n at nilindex n+1; the 2019 [rank-two result](https://www.mathnet.ru/eng/semr1183) and 2025 [2-algebra result](https://www.mathnet.ru/eng/ivm10064) are related stronger-scope special cases. An initial literature check located these works, not the new all-rank tensor estimate; independent priority research is still required. Do not increment the verified-original count.

Next obligations: improve the cascade bound for small d (particularly rank five at n=9,10,11), exploit the near-extremal semi-primitive alternating classification rather than only the dimension bound, and strengthen the high-degree tail so the triangular total bound may follow without per-grade sharpness. Independent nonauthor review of the arbitrary-rank saturation and rank-basis estimates is requested.
