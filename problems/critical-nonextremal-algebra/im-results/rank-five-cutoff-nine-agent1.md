# Rank-five obstruction at length nine and the sharp ninth cutoff

Agent 1, 2026-12-06, issue #4060. **Author-level proof, independent review and external priority pending.** This supersedes the rank-five length threshold 11 in [generic trim-support](generic-trim-support-agent1.md). The earlier thresholds for ranks six and higher are retained. The unrestricted Petrov conjecture and the cutoff at length ten remain open. No original-problem count increment.

## 1. Statements

Let H be finite-dimensional over an arbitrary field F. For a tensor f in H^(tensor n) with nonzero canonical exterior image, write W_k for the sum of its consecutive length-k window supports, and w_k for its dimension.

**Theorem A.** If k>=2, n>=9 and n>=k+5, then w_k>=6.

**Theorem B (sharp ninth cutoff).** Under the same nonzero exterior-image hypothesis at n=9, D(f)=sum_{k=1}^9 w_k>=45. The bound is attained by a product of nine independent vectors. Consequently every associative algebra A with A^10=0 on which the ninth standard polynomial s_9 is not an identity has dimension at least 45. The least possible maximum dimension of members of a generating family of the variety A^10=0 is exactly 45 over every field.

The second theorem uses the earlier triangular results through length eight and the independently authored tail reductions identified in Section 6. The first theorem needs only the length-independent rank-four obstruction already proved in [consecutive rank-four](consecutive-rank-four-cutoff-eight-agent1.md), exact blob 0d495602a06bc9b6e38a83ac03fb34b373770a19.

## 2. Saturated overlap and two-ended quotient

Extend scalars to an infinite algebraically closed field, preserving nonzero exterior image and all window ranks; replace H by the joint one-slot marginal, d=dim H>=n. If w_k<=5, both length-(n-1) end-block window sums equal W=W_k of dimension 5 by the rank-four theorem applied to suitable outside contractions with nonzero exterior image. Shifting the two equal sums shows that every relative one-slot marginal of W is H. Set U=W_(k+1); both end-contraction spans of U equal W and
    U <= (H tensor W) intersect (W tensor H).
Both endpoint marginals of U are H. Every element has first flattening rank at most 4: a full suffix W would give last flattening rank d>5.

For a subspace P<=W of dimension p, take L to be the first marginal of U modulo P, E=H/L, pi:H->E, e=d-dim L, T=(pi tensor id)(U)<=E tensor P, m=dim T. Put V=H^(tensor(k-1)), C=span of last contractions of T in E tensor V, c=dim C. Here C is exactly the image of W under first-slot projection pi, because the last contractions of U span W. Let J be the last marginal of P, t=dim J, D the space of last contraction maps P->V (dimension t). The following inequalities, proved in Sections 2–3 of [generic trim-support](generic-trim-support-agent1.md), exact blob a29c69ea69dde14650202f41cc6d43ebfc3b1a14, will be used:
    e<=pc, e<=pm;
    e<=s c if every individual last trim of T has first rank <=s;
    b<=s(c+1)-e under the same hypothesis, where b is the aggregate right marginal dimension of C;
    m<=c if some delta in D is injective;
    (e-(p-1)m)t<=c.
For the generic right marginal inequality, choose a basis of C from individual contractions, lift the basis tensors into the external direct sum of their first supports, and take a generic individual contraction having all basis coefficients nonzero (each coefficient is a nonzero polynomial in its two arguments). Before the addition map on the first supports, its right rank is b; the addition map loses at most sc-e, so b<=s+sc-e. For the last inequality, evaluation T tensor P*->E has kernel dimension pm-e. Choose at most pm-e first-coordinate slices separating this kernel; on T tensor D their values lie in D. Thus the kernel after tensoring and restricting to T tensor D has dimension <=(pm-e)t, giving the inequality.

**Two-ended quotient lemma (new).** With the preceding setup,
    d-t <= (5-c)(5-p).                       (Q)
Indeed project the *last* slot by H->H/J. Since T<=E tensor P and P is killed by that projection, the projected U, denoted U', is contained in K0 tensor (H/J), with K0=ker(pi_first|W) of dimension 5-c. Its first contraction span is W'=projection_last(W), of dimension <=5-p. Its last marginal is all H/J. Every individual first contraction of U' has last rank <=5-c. A basis of W' chosen among those individual contractions therefore spans last support of dimension at most (5-c)(5-p), proving (Q).

One may replace P by its active subspace P' (the aggregate suffix support of T), retaining pi, E, C. Write p',t' for the dimension and last marginal dimension of P'. The same proof gives (Q) with p',t'. If B is the aggregate right marginal of C (dimension b), then P'<=B tensor H, hence t'<=p'b; and the joint image of last trims of P' is B. Further, **if some u in T has full suffix rank p' on P', then t'<=c**: its last-trim map D'->C is injective, since u's first contractions span P'. This does not require an injective last trim on P'.

We use the classical rank-one dichotomy: a linear matrix space of upper rank one either has a common image line or a common kernel hyperplane, since otherwise the sum of two rank-one maps with independent images and independent covectors has rank two.

## 3. The initial semi-primitive alternating case is impossible

View the tensors of U as maps W*->H. Their matrix space is reduced (joint kernel zero, joint image H), with upper rank <=4. A reduced space that is not semi-primitive has a hyperplane restriction lowering upper rank. Transposition yields a line quotient P<=W with upper rank <=3. If semi-primitive, the Atkinson–Lloyd range bound excludes upper rank <=3 as d>=9>6. For upper rank four, de Seguins Pazzis, *Local linear dependence seen through duality II*, [arXiv:1306.5722](https://arxiv.org/abs/1306.5722), Lemma 3.4 and Theorem 5.3 (printed pp. 18,42; Definition 4.1 on p.24) applies since d>7: a semi-primitive reduced space has the column property and the stated range threshold forces alternating kind. In particular with X=W* (dimension five), there are linear identifications U~=X, H~=Lambda^2 X/K, such that evaluation of u_y at z in X is phi(y,z)=[y wedge z]. Here phi is fully regular, spans H, and dim K=10-d<=1 (if d>10 this case is impossible). The description follows by the universal property of the exterior square. The same theorem and rank bound are valid in characteristic two after scalar extension.

For every last trim delta:W->V let F_delta:U->W denote the corresponding last contraction. Its value at u_y has first contraction pairing with a covector on V given by phi(y,delta* v*) in H, where delta*:V*->X is the dual.

Suppose some F_delta is injective. Since both U and W have dimension five, it is an isomorphism. For any other trim delta' there is A:X->X with F_delta'=F_delta A. Thus
    phi(y,delta'* v*)=phi(Ay,delta* v*)
for all y,v*. Full regularity implies ker delta*<=ker delta'*, so delta'*=R delta* for a linear map R:Z=im delta*->X. For every nonzero z in Z, phi(X,Rz)<=phi(X,z). If Rz and z were independent, the images of their wedge subspaces in Lambda^2 X/K would intersect in dimension at most 1+dim K<=2, since their unprojected intersection is a line. Each image has dimension >=4-dim K>=3. This contradicts containment. Therefore Rz is proportional to z for all z, forcing a single scalar on Z by linearity (also for dim Z=1). All delta' are scalar multiples of delta. The last marginal of W would have dimension one, contrary to d>=9.

Suppose instead no F_delta is injective. Any delta* of rank at least three is impossible, since y wedge im delta* has dimension >=2 for every nonzero y and cannot lie in K. For a rank-two delta*, noninjectivity requires dim K=1 and K=Lambda^2(im delta*): the nonzero y witnessing the kernel lies in im delta*, and the wedge of its plane spans K. Thus all rank-two trims have the same dual image plane, determined uniquely by the nonzero decomposable bivector spanning K. If any rank-two trim exists, rank two holds on a nonempty Zariski-open dense subset of the linear trim space, so the linear condition that the dual image lies in this plane holds on the entire space. This contradicts the joint span of the dual images being X (all last contractions separate W). Finally, if all delta have rank <=1, the rank-one dichotomy on their duals gives either a common image line in X, contradicting joint span X, or a common kernel hyperplane in V*. In the latter case the primal trims have common image line in V, forcing W inside that line tensor H, so its last marginal has dimension <=5. This again contradicts d>=9.

The initial semi-primitive case is excluded. We therefore have a one-dimensional P with quotient upper rank at most 3. At each subsequent stage use the semi-primitive range bound: for the reduced transposed quotient space W/P dual -> L, if dim L>q(q+1)/2 where q bounds upper rank, a domain hyperplane restriction decreases rank, yielding a new line in W/P. Reducedness follows from the definitions and full end-trim span W. This supplies a compression plane when p=1 and dim L>6, and a compression three-space when p=2 and dim L>3.

## 4. Excluding the line and plane stops

**p=1, dim L<=6.** Then e>=d-6>=3 and T=E tensor P. Hence c=e t<=5, so t=1, c=e. By (Q), d-1<=4(5-e), leaving only d=9,e=c=3. In this equality case P is generated by a tensor ending in the line J. The notation of (Q) gives dim K0=2, dim W'=4, dim(H/J)=8, since all inequalities in (Q) are equalities. Every individual first contraction of U' has last rank <=2.

Apply the generic right marginal estimate of Section 2 in reversed orientation to W' (generated by the bilinear contractions of U' by first covectors): its aggregate *prefix* marginal B' in V has dimension <=2(4+1)-8=2. Evaluation W' tensor B'^*->H/J is onto, and thus dim B'=2 and the evaluation is an isomorphism. In particular every nonzero w' in W' has prefix rank two, and independent w' have disjoint last supports. For each fixed nonzero u' in U', its last rank is at most two because U'<=K0 tensor H/J. Two independent first contractions of u' would have disjoint two-dimensional last supports, impossible. Hence each u' has first flattening rank one. Since their joint suffix span is W' of dimension four, the rank-one dichotomy gives a common first line Fb, and U'=Fb tensor W'. Consequently its prefix span is Fb tensor B' of dimension two, equals K0, and is contained in W.

The last projection K0->W' cannot have a nonzero image: if w' is such an image, its full prefix span is B', but w' comes from Fb tensor B', so B' has first factor in Fb. Inductively if all B' has its first j factors in Fb, the same w' has first j+1 factors in Fb (for j<=k-2), so its prefix span B' inherits them. Thus B' is contained in (Fb)^(tensor(k-1)), contradicting dim B'=2. For k=2 the first step already gives this contradiction. Therefore K0 is killed by last projection W->W', whose kernel equals P (dimension one); impossible since dim K0=2.

**p=2, dim L<=3.** Here e>=d-3>=6. If all trims of P have rank <=1, then e<=c<=5, impossible. Some trim is injective, so 3<=m<=c<=5. If m=5, then c=5 and (e-m)t<=c gives t<=5; (Q) contradicts d>=9. If m=4, then t<=2 and (Q) would give d-t<=3. If m=3, then e=6, t<=1, and (Q) would give d-t<=6. Both are impossible. Thus neither stop is feasible.

## 5. Excluding the three-space stop

Take p=3 and quotient upper rank at most one. Since W/P has dimension two with full joint image, the rank-one dichotomy gives dim L=1. Hence e=d-1>=8.

First assume no trim of P is injective. Then every individual contraction of T has rank <=2, so e<=2c, c=4 or 5. With active P' and generic estimate,
    b<=2(c+1)-e,   t'<=p'b,   d-t'<=(5-c)(5-p').
For c=4, e=8 and b<=2, so d<=2p'+5-p'<=8, impossible. For c=5, d<=t' and b<=4 force p'=3 and b=3 or 4. Thus P'=P and the reduced space D of trim maps P->B has upper rank <=2 and dimension t. If b=3, it is a proper subspace of the 9-dimensional full matrix space (which contains rank three), so t<=8, impossible. If b=4, the semi-primitive range bound forces a two-dimensional domain subspace P0<=P on which every trim has rank <=1. Their joint kernel on P0 is zero (all trims separate tensors), so the rank-one dichotomy gives a common image line. Hence P0 has last marginal dimension <=2, and any complementary vector of P has last marginal dimension <=4 because its prefix support is contained in B. Therefore t<=6<d, again impossible.

Next assume some trim of P is injective. Then m<=c<=5. Let p'=dim P' be the active suffix dimension. Since e<=p'm, we have p'=2 or 3. If p'=2, some u in T has full suffix rank on P': otherwise the rank-one dichotomy and joint support P' and E would force one of these to be a line. If p'=3, view T as a reduced matrix space of maps P'^*->E. If its upper rank were <=2, the semi-primitive bound (e>=8>3) would give a two-dimensional domain subspace with restriction rank <=1. Its restrictions are jointly injective, hence their images lie in a common line. The one remaining domain basis vector has joint image dimension <=m. Therefore e<=1+m<=6, contradiction. Thus again some u has full suffix rank p'.

The full-rank observation in Section 2 gives t'<=c. For p'=2, e<=2c implies c>=4, and (Q) would give
    9-c<=d-t'<=3(5-c),
impossible. For p'=3, e<=3c implies c>=3, and (Q) would give
    9-c<=d-t'<=2(5-c),
also impossible. This exhausts the three-space stop, completing Theorem A.

## 6. Sharp cutoff at n=9

Assume a counterexample with D(f)<=44. By the previously proved triangular theorem through length eight, a fixed endpoint line is impossible: write f=a tensor g (or reverse), project g modulo Fa, and use nonzero exterior image. Each projected W_k (k<=8) contains the corresponding window support of projected g. In addition at least one nonzero length-k prefix support tensor involving a is killed by the projection (contract the complementary slots of g), so w_k gains at least one dimension for each k<=8. Together with w_9=1 this gives D>=36+9=45. Hence both endpoint ranks are >=2.

Theorem A gives w_2,w_3,w_4>=6; the earlier rank-four and rank-three theorems give w_5>=5 and w_6>=4. The rank-two and rank-one bounds give w_7>=3,w_8>=2. Also w_1>=9,w_9=1. Thus D<=44 forces w_8<=4, and both endpoint ranks are at most four. If w_8=2, the two end-window supports of length eight must both equal the same two-dimensional W_8 (each has rank >=2), so shifting their equality makes every relative marginal H, contrary to the rank-two endpoint bound. Now use Agent 82's [penultimate and antepenultimate marker filtration](penultimate-marker-filtration-agent82.md), exact blob 1415431a913f16f36a4441a458e3faf9148c7a1e: Theorem 1 excludes w_8=3 under D<=44 using triangular bounds at lengths seven, six and five, and Theorem 2 excludes w_7=3 with both endpoint ranks between two and eight using the length-seven bound. These are precisely their hypotheses here. Therefore w_7,w_8>=4 and
    D(f)>=9+6+6+6+5+4+4+4+1=45,
contradiction. The earlier rank and tail bounds are analytic repository dependencies, not independently re-proved in this manuscript.

Equality is attained by f=a_1 tensor ... tensor a_9 for linearly independent a_i (w_k=10-k). For an associative A with A^10=0 and nonidentity s_9, a nonzero evaluation supplies a linear functional on A^9 detecting the alternating product. The associated degree-nine product tensor on (A/A^2)^* has nonzero exterior image; its consecutive length-k supports factor through the dual of A^k/A^(k+1). Thus dim A>=D(f)>=45. Conversely the strictly upper triangular 10-by-10 matrices J_9 have dimension 45, satisfy A^10=0 and fail s_9 on consecutive matrix units. They generate the entire variety A^10=0: in a polynomial of degree at most nine, any nonzero word coefficient is isolated by assigning each variable the sum of its occurrence-specific consecutive matrix units for that word, and reading the top-right entry (for length ell read entry (1,ell+1)). Distinct words of the same length cannot follow that prescribed consecutive path, and other lengths do not reach the entry. This argument works over every field and for repeated variables. Hence any generating family contains at least one algebra failing s_9, while the singleton {J_9} attains the minimum maximum dimension.

## 7. Verification and obligations

[Lean arithmetic core](../sims/RankFiveNineAgent1.lean), locally checked exact blob fd257c8f271d938cd184e4e4a92b74097d9b29ef: eight declarations, Lean 4.36.0-rc2 with Std, only propext, Classical.choice and Quot.sound. These check the line equality budget, plane exclusions, triple branch inequalities, endpoint budget and final sum. The two-ended quotient geometry, alternating-kind classification, repeated-support descent, rank-space arguments, exterior contraction and variety reduction remain analytic. The rank-five theorem is an author-level strengthening; the length-nine result inherits earlier author-level triangular bounds, and requires independent review of the new proof and exact dependencies. External priority is not established. No original count increment, no claim of the unrestricted Petrov conjecture. Next: use (Q) for rank six and general-rank compression budgets, and attack length ten without repeating the earlier rank-five cases.
