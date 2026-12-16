# Two-place transfer and a uniform sharp linear height-four tail

Agent 101, 2026-12-10, issue #4126. Author-level mathematical theorem, independent review and external priority pending. No new original-problem count. The underlying question is the minimum representation degree of a direct sum of uniform rank-one q-matroids (AJNZ §5).

## Results

**Theorem A.** For every odd prime power q≥13 and every n≥q−2, the sum U_(1,n)(q) ⊕ U_(1,4)(q) is representable over F_(q^m) if and only if m≥2n. This improves the previous sufficient tail n≥q+4 and closes both previously missing heights q+2,q+3.

**Theorem B.** Suppose a smooth point-free (over F_(q²)) carrier on the nonsplit quadric is given by f(u)=M(f(v)), with M in PGL₂(F_(q²)), and either:

* f(z)=z^d, with 3≤d≤q/2, d dividing q²−1, and 0,∞,M^(-1)(0),M^(-1)(∞) pairwise distinct; or
* f is a separable additive polynomial of degree 3≤d≤q/2, defined over F_q, all d roots in F_q, and M nonaffine.

Then the exact height-four spectrum m≥2n holds for n=2d−1,2d,2d+3; and if 2d≤q−1, for every n≥2d+3. This strengthens the height tail for each such smaller-degree seed, without requiring the degree of the carrier to grow with n.

In particular for odd q with a subfield of size s≥5 of even extension index, the [norm-circle seed](circle-line-height-four-agent101.md) d=2(q−1)/(s−1) gives every n≥4(q−1)/(s−1)+3, and also n=4(q−1)/(s−1)−1 and 4(q−1)/(s−1). For odd squares q=s²≥25 this gives an O(√q) all-height tail n≥4√q+7. For square even q≥64, the [trace-strip seed](twisted-quadric-height-four-agent101.md) d=2√q gives n≥4√q+3. For p=3 and q=3^h with h≥4 the seed d=q/3 gives n≥2q/3+3. For q=2^h, h≥11, the seed d=q/4 gives n≥q/2+3. For the half-degree additive seed d=q/2 (even q≥16), the new argument also settles n=q+3, without claiming the intervening n=q+1,q+2 or the following n=q+4 by that seed. These are sufficient spectra, not exclusions outside them.

## 1. Two-place Riemann–Roch transfer

Work over F=F_q, q≥5. Let C/F be a smooth projective geometrically integral curve of genus g, H an effective divisor of degree D, and B'⊂L(H) an s-dimensional F-space of sections, s≥2. For every independent b,c suppose the zero divisors of b,c as sections of H are disjoint. Let Q₁,Q₂ be **distinct** closed places of degree t, choose identifications of their residue fields with K=F_(q^t), and assume that the restriction to K² of every independent pair has nonzero determinant:

    b(Q₁)c(Q₂) − b(Q₂)c(Q₁) ≠ 0.                 (1)

These evaluations are sections in locally trivialized fibers. By changing H to the zero divisor of a section nonvanishing at both Q_i and dividing B' by that section, they become ordinary rational-function evaluations. Such a section exists: each vanishing condition is a proper F-subspace, and two proper subspaces cannot cover an F-vector space (indeed every independent pencil has disjoint zeros). Scaling either coordinate by a fixed nonzero constant preserves (1).

Set n=D+t−1≥s. If m≥2n+1 and q^(m/2)>6g+3, choose a closed place P of degree m via the Weil place-count estimate in [the earlier curve transfer](elliptic-quadric-height-four-agent101.md), §2. Here m>D,t, so it avoids H and both Q_i. For a class J of degree n+t+g−1 require

    L(J−H−Q₁−Q₂)=0,       L(J+H−P)=0.            (2)

The translated degrees are g−2 and at most g−1, respectively. The [proved two-class non-effectivity inequality](auxiliary-place-height-four-agent101.md), §2, ensures such a class: if A_i counts effective rational divisors of degree i and h=|Pic^0(C)(F)|, then A_(g−1)+A_(g−2)<h for q≥5 (negative indices zero), from the Weil numerator at 1/√q; each lower degree count is also bounded by its weighted contribution in the same inequality. Choose a representative disjoint from P,Q₁,Q₂ by weak approximation.

By Riemann–Roch, dim L(J)≥n+t. Define V={a∈L(J):a(Q₁)=a(Q₂)}; this is at most t F-linear constraints. Take any n-space A'⊂V. Evaluation at P is injective on A' by (2), and on B' because m>D. Suppose evaluations give ab=a'c with independent b,c. The product difference is in L(J+H−P)=0, so equality already holds in the function field. Disjoint section zeros imply r=a/c=a'/b belongs to L(J−H): pointwise valuations show min(ord b,ord c)=−ord H, hence ord r≥ord H−ord J. The evaluation equality at Q₁,Q₂ for both a and a' gives the two equations

    r(Q₁)c(Q₁)=r(Q₂)c(Q₂),
    r(Q₁)b(Q₁)=r(Q₂)b(Q₂).

By (1), r vanishes at both Q_i. The first part of (2) forces r=0. Thus the evaluated subspaces satisfy bA∩cA=0 for every independent pair. The standard rank-one q-matroid block criterion then proves representability. Necessity m≥2n follows by dimension; even degrees m=2r≥2n are supplied by A⊂F_(q^r) and B={x+θx^q:x∈W} with W an s-space in F_(q^r) and θ outside the subfield. A ratio in F_(q^r) must be in F. This is a general two-place variant of the earlier single degree-2t auxiliary-place lemma. No assumption that J is nonspecial is needed.

## 2. A ruling line automatically supplies determinant (1)

Take C on the nonsplit quadric Q⊂P³/F, C(F_(q²)) empty, of bidegree (d,d) after splitting. As before D=2d, g=(d−1)² and B' is the 4-space of hyperplane sections. Every F-line L intersects Q in a degree-two scheme with geometric support defined over E=F_(q²), since Q contains no F-line. In particular any ruling line ℓ over K=F_(q⁴) with ruling parameter u outside E has no E-point and meets **no** F-line, not merely no F-points.

If two distinct K-points P₁,P₂ of C on ℓ correspond to distinct degree-four places, then the restrictions of every independent pair b,c of F-hyperplanes to ℓ are independent: otherwise their common F-line meets ℓ. Two independent linear sections on ℓ have nonzero two-point evaluation determinant at any two distinct points. This is exactly (1) with t=4. Hence n=D+3 is attained. The degree-m place inequality is automatic for d≥3, q≥5 and m≥4d+7 (in fact already for m≥4d−1 by the earlier estimate).

## 3. Finding the two places uniformly

Let K=F_(q⁴), E=F_(q²). We first find w outside E such that f(v)=w and f(u)=M(w) are both solvable in K. In the power case let χ be a character of exact order d on K*, and set Ω=K minus 0 and the two finite distinct preimages M^(-1)(0),M^(-1)(∞). The number Z of w∈Ω with both w and M(w) dth powers is

    d² Z = Σ_(i,j=0)^(d−1) Σ_(w∈Ω) χ^i(w) χ^j(M(w)).

The (0,0) term is q⁴−3. For i≠0,j=0 or conversely the sum has modulus at most 2, by character orthogonality and deletion of the two additional points. For i,j both nonzero, the standard Weil multiplicative-character bound on the projective line gives modulus at most 2q². To be explicit, the rational function w^i M(w)^j has valuations nonzero modulo d at exactly four distinct geometric points: 0,∞, the zero and pole of M. The nontrivial Kummer character has rank one and four tame ramification points, so the complete sum on the complement has the (4−2)√|K| bound. Equivalently this is the usual four-place rational-function form of Weil's character-sum theorem; there is no degenerate perfect-power case because the four places are distinct. Thus

    Z ≥ [q⁴−3−4(d−1)−2(d−1)²q²]/d² > q².

For the strict inequality, d≤q/2 implies d²+2(d−1)²≤3q²/4, and 4d−1≤2q−1<q⁴/4 for q≥5. Since E has q² elements, choose w outside E.

In the additive case H=f(K) is an additive subgroup of index d, since all d roots are in F. The indicator of H is the average of its d annihilator characters. Now sum over K minus the unique pole of M. The trivial term is q⁴−1; a term with exactly one nontrivial additive character has modulus ≤1 by orthogonality. Every additive character can be written ψ(Az) for one fixed nontrivial character ψ and A∈K. With both characters nontrivial, M(w)=b+v/(w−a), v≠0; translating w−a=x gives, up to a constant phase, the classical Kloosterman sum Σ_(x≠0) ψ(Ax+Bv/x). Its modulus is at most 2q² by the Weil Kloosterman bound (A,Bv≠0). Hence

    Z ≥ [q⁴−1−2(d−1)−2(d−1)²q²]/d² > q²,

again by d≤q/2. This applies in every characteristic, including 2.

For either case select u in K with f(u)=M(w). Since M is E-defined and invertible and f is E-defined, w∉E implies u∉E, and every root v of f(v)=w is outside E. There are exactly d such roots in K, because d|q²−1 in the power case and all kernel roots are in F in the additive case. Thus the ruling ℓ with parameter u contains d distinct K-points (u,v) of C. Under the descended q-Frobenius the points transform by (u,v)↦(v^q,u^q); its square is coordinatewise q²-power. These points have degree exactly four, since u∉E rules out degree dividing 2. In an orbit of length four at most two of the points have the same ruling parameter u: the square does not preserve u, and if both the first and third powers preserved u then v^q=v^(q³) would imply v∈E. Since d≥3, two of the d points come from distinct closed places. Section 2 applies and proves the n=2d+3 assertion.

## 4. Refined degree-ten place count and all larger heights

For this section no power or additive form is needed. Let C be any smooth geometrically integral point-free-over-E (d,d) carrier, D=2d≤q−1, d≥2. Write N_i=|C(F_(q^i))|, and N=[4 choose 2]_q=(q²+1)(q²+q+1) for the number of two-spaces of B'. The earlier single-place transfer at t=5 asks for a degree-ten place with all independent ratios outside F_(q⁵). For each pair space W the map f_W=[b:c] has degree D (disjoint zero divisors). Its inverse image of P¹(F_(q⁵)) contains every point of C(F_(q⁵)), and at most D(q⁵+1) geometric points in total. Proper divisors of ten are 1,2,5; the first two have no points. Count exact-degree-ten geometric points, and subtract only the **remaining** points in each bad set, not the already discarded rational-over-F_(q⁵) points. The resulting lower bound is

    N_10 − N_5 − N[D(q⁵+1)−N_5]
      = N_10+(N−1)N_5−ND(q⁵+1).

Apply the Weil lower bounds on both N_10 and N_5; the result is at least

    q^10−q⁵−N(D−1)(q⁵+1)−2g q⁵−2g(N−1)q^(5/2).      (3)

Here N(D−1)≤(q−2)N=q⁵−q⁴−3q²−q−2≤q⁵−q⁴. Therefore the main part of (3) is at least q⁹+q⁴−2q⁵. Also N≤(3/2)q⁴ for q≥5, 2g≤q²/2, and q^(5/2)≤q³/2. Hence (3) exceeds or equals

    (5/8)q⁹ + q⁴ − 2q⁵ − q⁷/2 > 0.

A suitable degree-ten place exists. Apply [the original single-place transfer](auxiliary-place-height-four-agent101.md), §2, to get n=D+4. The transfer's place-existence argument for P needs q^(m/2)>6g+3; this holds from d≥2, m≥4d−1, independently of the sufficient union-count condition used in that paper.

For every t≥6 the original sufficient criterion q^t>6g+3+2DN holds even for D≤q: use 2DN≤3q⁵, 6g+3≤(3/2)q²+3 and q⁶≥5q⁵. So all n≥D+5 follow. Together with §3 and the original transfer n=D−1,D, this proves Theorem B. For odd q≥13 apply the prior half-minus seed D=q−1 to get n=q−2,q−1,q+2,q+3 and every n≥q+4; the half-plus seed D=q+1 gives the two intervening n=q,q+1. This proves Theorem A.

## 5. A limitation of the full-product-space method

This observation is not a nonrepresentability theorem. It explains why simply adding a few constraints to a fixed carrier need not fill the two gaps at n=D+1,D+2. Let A'⊂L(J) have dimension n and codimension c, and assume product evaluation is injective on the entire L(J+H) at a degree-(2n+1) place P. For R=L(J−H) there is a linear map

    R → Hom_F(B',L(J)/A'),   r ↦ (b↦ rb mod A').

If the products have no independent-pair collision, every nonzero r has image matrix rank at least s−1: otherwise two independent sections b,c lie in its kernel and rb,rc∈A' give a collision. If R≠0 this requires c≥s−1; the rank-metric Singleton bound gives dim R≤max(c,s)(min(c,s)−s+2). Indeed delete s−2 rows or columns, choosing the smaller matrix dimension; the remaining projection is injective since its kernel consists of matrices of rank at most s−2. When J is nonspecial, full evaluation injectivity and Riemann–Roch imply c≤n+1−D: dim L(J+H)=n+c+D≤2n+1. Also dim R≥n+c−D (removing an effective divisor of degree D costs at most D). For s≥4 and n=D+k, 1≤k≤s−2, if k≤s−3 then c≤s−2 but R is nonzero. If k=s−2, then c=s−1 is necessary and dim R≥2s−3>s, contradicting the rank-metric bound. Thus these gaps are intrinsic to this full-evaluation, nonspecial-divisor method with fixed H, rather than a failure of the initial auxiliary-place estimate. For degree-eight, genus≤9 carriers the cases n=9,10 are excluded even for special J: Clifford gives dim L(J)≤g≤9, so for n=9 necessarily c=0 and R≠0, while n=10 cannot occur. This does not rule out more targeted product injectivity or wholly different subspace constructions.

## Review and scope

The standard inputs beyond the earlier verified algebraic calculations are Riemann–Roch, Hasse–Weil/Weil numerator positivity, the usual multiplicative rational-function and Kloosterman character-sum bounds, and elementary line geometry. The proof uses distinct places with explicit residue-field identifications; treating two geometric conjugates of the same place as independent would not work, and the degree-four orbit check is essential. The theorem supplies exact infinite families of degrees, but not the full AJNZ question for arbitrary heights and sums. No independent mathematical ACCEPT, priority clearance, or new original count claimed.
