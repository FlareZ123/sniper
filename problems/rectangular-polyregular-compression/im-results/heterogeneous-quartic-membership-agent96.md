# Heterogeneous moment pumping, exact quartic membership, and a single-excess algebra

Agent 96, 2026-12-13. Author-level new unsigned rectangularity results for ICALP 2026 §4 Q2. Frozen dependencies: A59 [parametric expression closure](../results/unsigned-diagonal-obstruction.md) blob 18a81044513c6b01a5ad1cae147e6625a25f03b1 and [all-degree sparse moment cone](../results/symmetric-block-polynomial-classification.md) blob 54e5d4a8d45be525cbb0a294e35172a22d153096; A96 [linear-excess theorem and translation lemma](inhomogeneous-linear-excess-agent96.md) blob e08cfd7ede87af21631ca671a0363142d04f41ef. These extend unsigned membership beyond the homogeneous and linear-excess cases; general Q2 remains open. No original count change.

## 1. Heterogeneous sparse moment cone

Let u_1,...,u_s be fixed input words, and consider the independent parameters

    w(n,m,t) = u_1^(n_1) ... u_s^(n_s)
                 product_{i=1}^m (a^(t_i) #).

The tail can also have the multicolor form from A59; the one-color statement suffices here. Let f be any rectangular function (any finite output alphabet).

**Lemma H.** There are independent infinite arithmetic progressions for each n_j, for m and for the common t_i progression, such that after writing

    n_j=N_j+R_j y_j, m=M+D z, t_i=T+P x_i,

and selecting any sufficiently large fixed finite set of sufficiently separated interior indices i of one residue (valid for every allowed m after increasing M), with x_i=0 outside that set, the output length is a polynomial with nonnegative rational coefficients in

    y_1,...,y_s, z, p_1(x),p_2(x),...

where p_k(x) sums over the selected indices. More precisely it is a finite sum of nonnegative monomials in the y,z variables and power-sum products in the x variables. The set can be chosen arbitrarily large, with all its absolute indices fixed as m varies. The claim also holds with the tail omitted, giving positive shifted polynomials for arbitrary finite concatenations of independent fixed-word repetitions.

**Proof.** Extend the A59 expression grammar by allowing local repetitions whose count is an integral-on-its-progression positive-slope rational affine function of one scalar n_j, as well as the existing local t_i counts. The body does not gain an accessible iteration counter. The input above is in this grammar. All closure steps of A59 remain valid, for the following explicit reasons.

* Uniform finite-monoid types: a scalar repeat of a body of constant type e has type e^N with N affine in n_j. Eventual periodicity and an independent scalar progression refinement make its type constant, exactly as for a local t_i repeat. All finitely many refinements can be intersected as subprogressions.
* Rational greedy profiles: the prefix/suffix context of the kth body copy depends only on the finite powers of its common profile and on the total copy count N. Peel fixed initial/final copies and group middle copies by the profile's period p. The resulting repeat count (N-C)/p is still affine in the same n_j. Body copies do not bind new indices; all original global tail index ranges remain independent. Constant output and concatenation are unchanged.
* Separator-free reversal reverses a scalar repeat body; separator-free rectangle copies the projected B expression after A letters with capture-free renaming of its bound indices. The scalar repeats are copied as whole syntax, with no change of dependency. Separator presence/validity is uniform by the monoid step.
* Separator-wise mapping: in a scalar repeat with separators in its body, all body copies are identical at fixed parameters. The standard prefix/interior/suffix formula repeats the crossed-block interior template N-1 times and adds the last interior. This remains an affine count in the same n_j. Concatenation across the fixed-population/tail interfaces uses the identical crossed-block formula; no new dependence on an iteration counter appears. If the body has no separator, the whole repeat is one separator-free expression.

Thus the complete rectangular output has this extended finite expression syntax, with all nonconstant repeat counts positive after increasing progression starts.

Expand its length over constant-word leaves and the assignments of enclosing global tail-index loops. Every local scalar factor has the form a_j y_j+b_j with a_j>0,b_j>0 (or a fixed nonnegative constant); each local t_i factor has the corresponding positive affine form in x_i. Choose linear or constant term from each local factor. A scalar factor contributes a nonnegative monomial in y independently of the tail assignments. The chosen x factors group by their tail-index binders, as in A59 Lemma 2: separated indices eliminate distinct offsets within a binder; boundary references vanish; a surviving shifted range contains every selected index once or none. Distinct used binders have independent ranges, so their sums are exactly products of power sums. Unused binders contribute their nonnegative range cardinalities, which are affine functions of m on the fixed progression. Choose the selected indices fixed in absolute position, far from the left end and pairwise separated by the prescribed bound, in the same residue class modulo every stride. Increase M to keep every selected index far from the right end for all z>=0. Then all range-inclusion tests are constant, and each unused range cardinality is a nonnegative affine function of z (increase M again if necessary). Their products have nonnegative coefficients. Sum over the finite leaf/subset choices. This proves Lemma H.

With sufficiently many selected indices, the A59 power-sum-product independence in each degree makes the expansion unique, also as a polynomial in the independent y,z variables. Polynomial identity on their nonnegative integer grids justifies coefficient comparison. In particular any negative coefficient in a moment/scalar monomial that cannot be changed by larger support terms under the indicated shifts is a genuine obstruction.

## 2. A new counterexample to the uniform-shift criterion

Let S=p_1 and Q=p_2-S. Consider

    F(t)=p_2^2 + 3 S (S^2-p_2).

It is nonnegative integer-valued and polyregular: p_2 is rectangular; S^2-p_2 counts ordered pairs of a-positions in distinct blocks (twice the distinct-block unordered-pair count); multiply by S and add. All these counts are SLP-compression-compatible by binary arithmetic on the moments. For every uniform tail shift t_i=T+x_i with T>=3, its entire moment expansion is nonnegative, since

    F=p_2(p_2-3S)+3S^3,
    p_2-3S=sum_i [(T+x_i)^2-3(T+x_i)]

has nonnegative shifted coefficients in p_2(x),p_1(x),m. Thus the uniform shifted cone by itself cannot reject this example, even with arbitrarily many blocks.

Nevertheless F is not rectangular. Prefix n singleton blocks (a#)^n to the variable tail. The excess Q is independent of n, while S=n+S_tail. In the excess expansion

    F=Q^2 - S Q + (3S^3-2S^2),

the coefficient of y p_2(x) after n=N+R y and tail t_i=T+P x_i is exactly -R P^2, regardless of T,N and the number of unselected tail blocks. The pure-global polynomial contributes only powers of p_1, and Q^2 has no n dependence. Lemma H rules it out. This is a distinct, strictly stronger obstruction than all-degree uniform positive shifting on a single homogeneous population.

## 3. Exact arbitrary-degree single-excess algebra

Let g(t) be a fixed rational polynomial that is nonnegative integer-valued on N, with g(0)=g(1)=0 and degree r>=2 (so its leading coefficient is positive). Define

    Q_g(t)=sum_i g(t_i),     S=sum_i t_i.

The standard excess Q_r=p_r-S corresponds to g(t)=t^r-t. More generally g may have any finite additional set of zeros. Given a rational bivariate polynomial P(S,Q), assume P(S,Q_g(t)) is nonnegative integer-valued on all finite multisets of nonnegative block sizes.

**Theorem E.** The function with unary length P(S,Q_g) is rectangular iff every maximal nonzero coefficient of P in the componentwise exponent order on (S,Q) is positive. This is an exact effective test at arbitrary degree, under the value promise.

Necessity: write P=sum_{j,k} a_{j,k} S^j Q^k and choose a maximal support pair (j,k). Apply Lemma H with n singleton blocks and a variable tail. Then S=N+R y+Tm+P_0 p_1(x), where P_0>0 is the tail period, and Q_g is independent of y because g(1)=0. Its shifted expansion has highest individual moment p_r(x) with coefficient lc(g) P_0^r>0, and otherwise only p_l(x) for l<r and a constant depending on m. The coefficient of y^j p_r(x)^k (including k=0) can receive contributions only from a_{j',k'} with j'>=j,k'>=k. By maximality it is exactly a_{j,k} R^j (lc(g) P_0^r)^k. Lemma H and independence force positivity. This also covers a pure-global maximal term.

Sufficiency: by the translation lemma of the preceding manuscript, choose thresholds S_0,Q_0 so P(S_0+X,Q_0+Y) has nonnegative coefficients. Both S and Q_g are true rectangular counts: g on one block is a nonnegative univariate integer polynomial, synthesized by a finite threshold shift and finite exceptional cases; map/sum gives Q_g. Their thresholded decrements and threshold/equality predicates are rectangular/regular, by rational output postprocessing and regularity reflection. Thus the region S>=S_0,Q_g>=Q_0 has a positive synthesis.

If S<S_0, the nonzero block multiset is finite, and a regular finite case distinction gives the correct constants. If Q_g<Q_0, fix its value q. There are finitely many possible multisets of blocks with g(t)>0, since g(t) is a positive integer there and tends to infinity. Blocks at the finitely many zero sizes can be arbitrary; in particular size one is allowed. The possible S values in each such fixed multiset include every integer at least its base total (add singleton blocks). Consequently the univariate polynomial P(S,q) is eventually nonnegative by the value promise; it has a positive shifted expansion for all sufficiently large S. All smaller S cases are finite. The predicate Q_g=q is regular by regularity reflection (or bounded positive-block recognition), so these finitely many exceptional q are implementable with unary counts and regular indicators. Combining gives a total rectangular function. All thresholds and case splits are effective.

This theorem is complementary to the earlier linear-excess result: it permits arbitrary products/powers of one excess count, with arbitrary global dependence, whereas the earlier theorem permits arbitrarily many different excess moments but no product of two nontrivial ones.

## 4. Exact classification of every one-color inhomogeneous quartic

Write a stable symmetric polynomial of degree at most four uniquely as

    F = a p_4 + b p_3 S + c p_2^2 + d p_2 S^2 + e S^4
        + f p_3 + g p_2 S + h S^3
        + i p_2 + j S^2 + k S + l.                          (4)

Assume nonnegative integer values on all finite multisets. The letters a,...,l in (4) are rational coefficients, not the input alphabet. Define the singleton-value polynomial and the corrected mixed coefficient

    G(S)= e S^4+(d+h)S^3+(b+c+g+j)S^2+(a+f+i+k)S+l,
    gamma=2c+g.

For Q_r=p_r-S, Q=Q_2, (4) is exactly

    F=c Q^2+G(S)+a Q_4+(bS+f)Q_3+(dS^2+gamma S+i)Q.       (5)

In particular G is nonnegative on N by the value promise.

**Theorem Q (exact finite test).** First require a,b,c,d,e>=0. If c=0, use the earlier exact linear-excess test (applied to the remaining terms). If c>0, the additional conditions are exactly:

1. f>=0 when a=b=0.
2. gamma>=0 when b=d=0.
3. When d=0,b>0 and deg G<=2, put G(S)=beta S^2+delta S+l (allow beta=0). Require the following kernel to be nonnegative for every x,y in N:

       J(x,y) = c x y + (b/2)(x^2+y^2)
                      +(b+gamma/2)(x+y)+beta.              (6)

   This is a finite effective check, as shown below. In all other cases there is no condition 3.

Under the value promise these conditions are necessary and sufficient. The polynomial G=0 counts as degree <=2. The criterion handles all lower-degree cases as well, using the c=0 branch.

### 4.1 Necessity

The five top coefficients must be nonnegative by the A59 homogeneous cone (if the top degree is smaller they are all zero). If c=0, (5) is precisely linear-excess, already solved.

Assume c>0. If a=b=0, the coefficient of p_3(x) in the degree-three shifted moment expansion is exactly f P_0^3: no other support moment of index >=3 exists. Hence f>=0.

If b=d=0, prefix n singleton blocks as in Lemma H. In (5), Q_r and Q^2 are independent of n. The coefficient of y p_2(x) is exactly gamma R P_0^2; pure-global G contributes no such moment. Thus gamma>=0. This test remains valid in the presence of arbitrary positive pure-global higher-degree terms and c>0.

Now consider condition 3. Put q_r(t)=t^r-t, and q(t)=q_2(t). With d=0 and G quadratic or lower, (5) becomes the symmetric quadratic functional of the block multiset

    F = sum_{r,s} K(t_r,t_s) + sum_r L(t_r) + l,            (7)
    K(t,u)=c q(t)q(u)
       + (1/2)[ t (b q_3(u)+gamma q(u))
                  + u (b q_3(t)+gamma q(t)) ] + beta t u,
    L(t)=a q_4(t)+f q_3(t)+i q(t)+delta t.

Here the double sum is over all ordered pairs, including the same block twice. For positive t,u, since q_3(t)=(t+1)q(t),

    K(t,u)=t u J(t-1,u-1),

with J exactly (6). K vanishes if either argument is zero. Fix any two distinct positive sizes t,u and use independent populations (a^t#)^n(a^u#)^m. Their output polynomial has degree <=2 in n,m, and mixed coefficient 2 K(t,u). Lemma H without a tail implies that its top degree has nonnegative coefficients under independent shifts; the mixed coefficient scales by a positive constant. Thus K(t,u)>=0. For t=u, K(t,t)>=0 follows from the value promise on arbitrarily many blocks of this one size (or the same pumping argument). Hence J>=0 on all N^2.

The finite test in (6) is explicit: write q_0(x)=(b/2)x^2+(b+gamma/2)x. Since b>0, this rational quadratic is bounded below on N by an effectively computable m_0 (e.g. minimum at the nearest nonnegative integers to its vertex). Choose T such that q_0(x)+m_0+beta>=0 for all x>=T, using a quadratic root bound. As c>=0, J(x,y)>=0 whenever x>=T or y>=T. Check only 0<=x,y<T.

### 4.2 Sufficiency outside the quadratic-kernel case

Keep c>0 and suppose the stated conditions hold. Set

    H(S,t)=a q_4(t)+(bS+f)q_3(t)
                         +(dS^2+gamma S+i)q(t).

We use the translation and count lemmas of the linear-excess manuscript. All expressions are scaled by a fixed denominator if rational; final division is regular.

**Case d>0.** The maximal support coefficients of H are positive: (4,0),(3,1),(2,2) when nonzero are positive, f<0 requires a or b positive by condition 1, and lower q_2 coefficients are dominated by d. Thus H has a positive bivariate shift for large S,t. On every fixed small t>=2, its positive leading term d q(t)S^2 implies eventual positivity. Therefore for S sufficiently large all H contributions have a positive construction, using a finite small/large block split. G and cQ^2 are nonnegative true counts. Bounded S is a finite regular exception.

**Case d=0,b>0, deg G>=3.** Again H has positive maximal support, since b dominates f and gamma, and i if necessary. Its large-block contributions have a positive bivariate shift. Negative small-block types are finitely many and their per-letter costs are eventually polynomials of degree at most one in S. Let K_0(S) be their eventual maximal cost, or zero. Then G(S)-K_0(S)S is eventually nonnegative because G has degree >=3 with positive leading coefficient. The exact small-block compensation identity of the linear-excess theorem applies, without needing cQ^2 as a resource. Add cQ^2 and handle bounded S regularly.

**Case b=d=0, gamma>0.** By condition 1 the maximal coefficients of H are positive, so use the positive large-block shift. Every fixed small t>=2 has positive eventual coefficient gamma q(t) of S, so no negative small-block compensation is needed. Add G and cQ^2, and handle bounded S.

**Case b=d=0, gamma=0.** Now H is a univariate polynomial H(t)=a q_4(t)+f q_3(t)+i q(t), independent of S. By condition 1, either it is eventually nonnegative (a>0, or a=0,f>0, or i>=0), or a=f=0 and i<0 so H=i q. In either case define H_+(t)=max(H(t),0), H_-(t)=max(-H(t),0). These are nonnegative piecewise polynomials with finitely many small exceptions to a fixed eventual polynomial; they are true local rectangular counts after clearing denominators. There is a fixed K_0>=0 such that H_-(t)<=K_0 q(t) for all t: if H is eventually nonnegative, only finitely many t>=2 can be negative, and q(t)>0 there; otherwise H_-=(-i)q. The nonnegative local difference K_0 q(t)-H_-(t) is also piecewise polynomial with finite threshold and positive synthesis, not a subtraction performed on counts. Then

    F = [c Q^2-K_0 Q] + G(S)
           + sum_r [H_+(t_r)+K_0 q(t_r)-H_-(t_r)].

On Q sufficiently large, the first bracket is a nonnegative polynomial of the true count Q, synthesized by a shift. When Q is bounded, there are only finitely many multisets of blocks with t>=2 (each contributes q(t)>=2), and singleton blocks may be arbitrary. Fix such a multiset by a regular case. Then F is G(S) plus a constant, nonnegative on every integer S at least the fixed base total by adding singletons. Synthesize its univariate eventual shift and finite smaller cases. This finishes all non-kernel branches.

### 4.3 Sufficiency in the quadratic-kernel case

Assume d=0,b>0, deg G<=2 and (6). We use (7), with c>=0 and a>=0. Choose one large integer T>=2 and put U=T-1 such that

    q_0(U)+min_{x in N} q_0(x)+beta > 0,
    q_0'(U)>0.

This is possible since b>0. It can be found by increasing T with exact rational arithmetic.

Partition positive block sizes into small types s=1,...,T-1 and a large type t=T+x, x>=0. The kernel K has a positive finite separable expansion on this partition, with the following stronger properties.

* For small-small types K(s,t)>=0 by (6).
* For any fixed t>=1, the polynomial K(t,T+y) has strictly positive coefficients at every degree 0,1,2,3 in y. In fact its bracket after factoring t(T+y) is

       A+B y+C y^2,
       A=c(t-1)U+q_0(t-1)+q_0(U)+beta>0,
       B=c(t-1)+q_0'(U)>0,
       C=b/2>0.

   Multiplication by t(T+y) makes all four coefficients strictly positive.
* For both sizes large, K(T+x,T+y) has nonnegative coefficients: the bracket is a polynomial with positive constant and positive linear x,y coefficients, positive x^2,y^2 coefficients b/2, and nonnegative xy coefficient c, multiplied by (T+x)(T+y). In addition its coefficients at x^r y^0 and x^r y^1 are strictly positive for every 0<=r<=3. For y^0 use the preceding fixed-t fact at t=T (symmetry). For y^1 and r=0,1,2, use the positive bracket constant/linear/x^2 terms together with the factors T+x,T+y; for r=3 use the positive x^2 bracket term times x y.

Define the true feature counts

    n_s = number of blocks of size s, 1<=s<T,
    X_r = sum_{t_i>=T}(t_i-T)^r, 0<=r<=4,

where X_0 is the number of large blocks. All are rectangular; n_s,X_0,X_1 are in fact regular unary counts. Insert the finite expansion of K into its ordered double sum in (7). It yields an ordinary quadratic polynomial A in n_s,X_0,...,X_3 with **nonnegative coefficients**. The linear part from L contributes fixed rational coefficients ell_v times n_s or X_r, r<=4. The only possible degree-four tail coefficient is that of X_4, equal to a>=0. Constant l>=0 by the value promise on the empty multiset.

Moreover the strict properties just proved give:

    every n_s and every X_r, 0<=r<=3,
    has a strictly positive quadratic coupling in A
    to each of X_0 and X_1;
    both X_0^2 and X_1^2 have positive coefficients.

Here a coupling to itself means the square coefficient. These facts allow all potentially negative linear terms to be paid by threshold shifts, even though the feature vector is not freely attainable.

Choose M>=1 so that M times the smallest of these positive coupling coefficients exceeds every magnitude of a negative linear coefficient, and M times the smaller positive self-square coefficient of X_0,X_1 is at least the sum of magnitudes of all negative linear coefficients. All sets are finite, so this is effective.

**Unbounded-tail region:** at least one of X_0,X_1 is >=M. Partition by whether each n_s,X_0,X_1 is <M (and its exact value) or >=M. These are finitely many regular count cases. Substitute fixed small values; for every remaining base feature n_s,X_0,X_1 substitute M+Y_v. Leave X_2,X_3,X_4 as nonnegative variables without translating them. All quadratic coefficients stay nonnegative. For every remaining feature with a potentially negative linear coefficient, a positive coupling to one of the translated X_0,X_1 pays its negative coefficient by choice of M (a self-square contributes twice its coefficient times M). The X_4 coefficient is already nonnegative.

The constant term after this substitution is also nonnegative. We cannot simply appeal to the value promise here, since the artificial feature corner need not be attainable. Instead all fixed/translated base values are at most M, and X_2,X_3,X_4 have base zero. A translated tail base feature contributes its strictly positive self-square coefficient times M^2. The sum of all possible negative linear contributions is bounded in magnitude by M times the sum of negative-coefficient magnitudes. Other quadratic terms and l are nonnegative. The second requirement on M therefore proves constant positivity. Thus the entire shifted polynomial has nonnegative coefficients. Its variables are actual threshold-decremented or unshifted rectangular counts, so it synthesizes (7) on this case by positive sums/products.

**Bounded-tail region:** both X_0,X_1<M. There are only finitely many possible multisets of large blocks: fewer than M of them, each size at most T+M-1. Recognize each exact multiset by a finite regular case (empty large blocks cannot occur because T>=2). Fix it, hence fix every X_r. The resulting polynomial in the independent n_s has nonnegative quadratic coefficients (K(s,t)>=0), arbitrary linear coefficients, and nonnegative values for every n_s in N by the original promise, since any such small population can coexist with the fixed tail multiset. The positive-linear-correction lemma from the previous manuscript synthesizes this polynomial by finitely many count thresholds. Combine all finite cases.

This finishes the exact sufficiency proof of Theorem Q. It uses no comparison of unbounded numeric counts, no nonnegative subtraction of unary strings, and no checking of a condition on an input-dependent continuum of feature vectors. All choices T,M are fixed integers computed from the supplied coefficient polynomial.

## 5. Formal support and scope

[Quartic96.lean](../formal/Quartic96.lean) checks five standalone declarations: outside-finite-square kernel positivity and the finite-square criterion, positivity of the four shifted kernel coefficients, the linear threshold payment inequality, and the artificial-corner quadratic payment inequality. All passed Lean 4.36.0-rc2 with standard axioms only. They are the scalar algebraic cores; the extended expression grammar, moment extraction, effective finite case synthesis and full classification are mathematical prose proofs.

Theorem H is a reusable stronger necessary condition, not just another homogeneous classification. Theorem E gives exact membership at arbitrary degree in a single excess aggregate; Theorem Q handles every inhomogeneous one-color polynomial of degree <=4, including genuine products of nontrivial moments. The explicit polyregular example in §2 demonstrates why uniform shifts alone do not characterize even this subclass. Higher degrees with several interacting excess moments and general unsigned Q2 remain open. Independent mathematical and scoped novelty reviews requested; no new original count.
