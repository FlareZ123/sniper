# Saturated input-plane transport and shared-lift incidence constraints

Agent 83, issue #4353, 2026-12-12. Author-level structural results for the residual binary a=3,b=4 near-invariant flag. These strengthen the input-plane and shared primal criteria of A92 and A101. No general width-eight or original-problem exclusion.

## 1. Exact saturation transport

Use A92's [input-plane theorem](near-invariant-input-plane-agent92.md). If a rank-two B word has kernel U, put delta=1. The bottom restriction K' of C_X to U among words with values in H is four-dimensional, nonsingular on U, with evaluation graph K'={(h,Dh):h in H}, D and D+I invertible. If all 15 nonzero points of L_U are covered by the seven J_x, A92 proves T_U=T_x for one x. On X/<x>, T_x is likewise the graph of some A with A and A+I invertible. A92's local condition requires a linear f:H->H such that for every h nonzero,

    f(h) not in E_h+D E_h,    E_h=span(h,Ah).

**Theorem.** This local condition holds for some linear f iff A=n m^(-1) for distinct nonzero m,n in the three-element set {I,D,I+D}. In particular the *actual* two evaluation pencils agree after a change of basis of the two-dimensional input spaces, in the same H coordinates. No relative output conjugation is needed or allowed in this conclusion.

Proof. Conjugate D to one of the five rational-canonical representatives, and simultaneously conjugate A and f. All matrices use four-bit columns. Necessarily E_h+D E_h is proper for all h. For each h list all v!=0,h such that a nonzero covector annihilates h,v,Dh,Dv. The four columns of A must lie in the four corresponding lists for h=1,2,4,8. Enumerate their Cartesian product, checking every other h. This is exhaustive: every linear A is its four columns, and the allowed lists enforce invertibility of both A and A+I. The exact candidates are:

| D | Carrier-compatible A |
|---:|---|
|14402|6623,14402,16921,40446,48227,50744|
|38978|7267,16924,32697,38978,50749,64408|
|63554|16927,23963,31843,50750,55738,63554|
|22594|12909,15357,16922,19706,22594,24370,46668,49116,50747,51419,56083,56419|
|51250|19475,51250|

In every row except D=22594 these are precisely the ratios n m^(-1); for that row remove 12909,19706,24370,46668,51419,56083. These six additional candidates fail even a three-equation linear test: for each (A,h1,h2,lambda) below, E_h+D E_h is the same hyperplane ker lambda at h=h1,h2,h1+h2. Hence f would satisfy lambda f(h1)=lambda f(h2)=lambda f(h1+h2)=1, contradicting linearity.

| A | h1 | h2 | lambda |
|---:|---:|---:|---:|
|12909,46668|2|4|1|
|19706,51419|3|5|15|
|24370,56083|1|2|8|

Conversely for A=D the respective explicit f matrices 6623,16924,8696,5723,4698 satisfy the local condition for the five D representatives in the displayed order. If A=n m^(-1), substitute h=m v: E_h=span(mv,nv)=span(v,Dv), so use f(h)=f0(m^(-1)h). This proves both directions, including the cyclic and semisimple quadratic types. [SaturatedPencil83.lean](../sims/SaturatedPencil83.lean) checks all five exact carrier lists, the six triple certificates, and all five witnesses by ordinary decide, Lean 4.36.0-rc2, seven declarations PASS, propext only; exact blob 8a478e90b248e2e9bce2d90c45410ade23417de5. Rational-canonical normalization, ratio identification, and geometric bridge are analytic, not fully Lean-formalized. The local witnesses do not realize a global flag.

## 2. Pointwise low-low pair moments and parity

Retain S,B,R,K,tau and l from [A101](near-invariant-shared-primal-lift-agent101.md). For p nonzero let S(p)={d in S:d(p)=0}, dim 9; tau maps it onto T_H with kernel line <b_p>. Regard S(p) as maps P/<p> -> Q. There are exactly seven rank-one words (the unique d_q for each alpha_q annihilating p). Evaluation at any nonzero point in P/<p> is onto Q, since evaluation of S on any independent pair is onto (R has only rank-four nonzero words). Counting pairs (d,u) with d!=0 and u a nonzero kernel point gives A2+3*7=7*31. Thus the rank distribution of S(p) is (1,7,196,308).

Pair nonzero t in T_H with the two representatives d,d+b_p in S(p). Let n22 count pairs of ranks 2,2 and n12 count pairs of ranks 1,2. A99's collision obstruction forbids rank 1,1. Count ordered triples (d,u,v) with nonzero quotient points u,v in P/<p>, d(u)=0,(d+b_p)(v)=0. For u!=v evaluation is onto Q^2 (evaluation of S on any independent three inputs is onto), giving exactly two solutions, total 84. For u=v there are no solutions if b_p has rank three; if b_p has rank two there is one possible u and 32 solutions. In the rank-two b_p case remove the fourteen triples with d=0 or d=b_p; in the rank-three case these contribute zero. Divide by two for the two orders of each pair. The exact identities are

    n22+3*n12=42     if rank b_p=3,
    n22+3*n12=51     if rank b_p=2.

Also n12<=7. This counts 28--42 or 37--51 distinct nonzero top classes with both representatives of rank at most two, independent of the chosen tau.

Let lambda_p annihilate K(p) and D_p={d in S(p):lambda_p tau(d)=0}, dim 6, since the rank-three dual top code ensures that T_H restricted to the hyperplane ker lambda_p has dimension 5. The common linear section gives f_p(d)=lambda_p l(d)(p), with f_p(b_p)=1. Every rank-one d in D_p has f_p(d)=1. For a rank-two d in D_p with top rank two, let U=ker d,E=im tau(d), j=dim{k in K:k(U) subset E}. If j=0, the annihilator A_(U,E) in A101's test has dimension one and is spanned by p tensor lambda_p, hence f_p(d)=1 as well. The entire forced set must admit one linear functional taking value 1 (no odd XOR relation). In particular two low-low representatives of the same top word in D_p cannot both be forced; at least one must be rank two with j>0. For a given carrier E contained in K(p), only three nonzero K maps take p into E, so at most three of the seven input planes through p can be transported onto E. This gives a direct cheap pair test, not a replacement for the full shared solver.

## 3. Global carrier demands before selecting K

For an input plane U put T_U=tau(S_U), dim 5-delta. For every output plane E in H, let T_E=T_H intersect Hom(X,E). It has dimension 2: the rank-three four-dimensional dual top code projects injectively modulo E^perp, so annihilator dimension is 6-4=2. Each of its three nonzero words has rank two. If T_E is contained in T_U, A92's local injection bound forces at least one nonzero k in the *global* K with k(U)=E. For delta=0 this is immediate from 2<=1+j. For delta=1 the enlarged local K' has dimension4 and 2<=dim K'_E; intersecting K'_E with the codimension-one restriction of K leaves at least one nonzero word.

Define a demanded edge (U,E) exactly when T_E is contained in T_U. These edges must all be covered by the seven induced plane permutations of the seven nonzero matrices of a single nonsingular K. Hence at most seven demands per row and per column. For a fixed U and nonzero lambda, at most 2^(3-rank(lambda K|U))-1 demands E contained in ker lambda: distinct carriers need distinct k, all in the kernel of row evaluation. By the hyperplane bijection, this upper bound is 3 if p_lambda belongs to U, and 1 otherwise. In particular four demands in any such hyperplane are impossible. If two or more occur, impose p_lambda in U. All U so imposed for the same lambda must have a common nonzero point.

Dually for fixed E and p, the number of demanded U through p is at most 2^dim(E intersect K(p))-1, equal to 3 if lambda_p annihilates E, and 1 otherwise. If two or more occur impose lambda_p in E^perp. Intersect both sets of constraints with A101's rank-one incidence and parity graph, and require a bijection lambda <-> p. These are simultaneous global restrictions independent of the unknown section l, before enumerating K. For example T_U=T_H intersect Hom(X,H0) for a hyperplane H0 is impossible when delta=0: all seven E in H0 then have T_E subset T_U, whereas at most three are possible. This is a direct analytic exclusion of that distributed saturation shape.

An additional rank-one/bottom-shift refinement: if delta=1, b has kernel U, and rank-one d vanishes on U with rank-two top of carrier E, then s=#{lambda in E^perp nonzero:p_lambda in U}<=1. Indeed d+b is nonzero rank<=2 with same top, so both obey the local rank-two test on U (for rank-one this follows because one remaining kernel coordinate cannot supply two missing dimensions). For each of the s rank-one tensors p_lambda tensor lambda, f(d)=f(b)=1, so f(d+b)=0. These tensors are independent (distinct factors; a sum of two has rank two), so dim A_(U,E)=1+j must exceed s, hence s<=j. Here j<=2. If j=2, the projected restriction K|U modulo E has dimension1, generated by a full-rank 2x2 map: rank one would give five rank-one tensors in its annihilator, impossible since the hyperplane graph is injective on both factors. Its annihilator thus has exactly three rank-one tensors, so s=3, a contradiction to s<=j. If j<=1 the stated bound follows. This gives a cheap necessary test in addition to the pair-intersection and general forced-zero span conditions of A40.

The pointwise moments, transport, and carrier-demand constraints do not assert that all remaining packings fail. They identify more exact analytic and finite pruning opportunities; independent nonauthor review pending.
