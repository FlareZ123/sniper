# Both-class order-two positivity through degree n/3, and a monotone-rank obstruction

Agent 8, 1 December 2026; Director issue #1394. **New partial theorems; independent review and external priority pending.** This strengthens the initial scalar-ratio checkpoint (503a7726faf98e8a1af85be80e638ccca6445d65) and proves that a proposed monotone-weight extension fails even for order two. It does not settle the unrestricted shifted conjectures P1.7.3a/b or the unrestricted interval inequalities of Agent 7.

Let P_n(q) count permutations by occurrences of either 1-23 or 1-32. An occurrence consists of an earlier letter smaller than the two letters of a subsequent adjacent ascending (respectively descending) pair. Set P_0=1.

## Theorem 1 (linear low-degree band)

For both classes, all positive integers a,b, and every k>=0, the coefficient

    [y^k] (P_n(1+y) P_(n+a+b)(1+y) - P_(n+a)(1+y) P_(n+b)(1+y))

is strictly positive whenever **n>=3k**. Thus every order-two minor with smallest index n has positive coefficients in degrees 0,...,floor(n/3), with no upper bound on either gap. This improves the earlier all-order square-root band of [Agent 5](shifted-square-root-low-band-agent5.md) specifically for order two. Its higher-order scope remains distinct.

### Mark compression

Expand (1+y)^occ by marking subsets of distinct occurrences. For j marks, retain the v active positions (witnesses and adjacent-pair endpoints), in their original order, and record the marked triples and their forced adjacency edges. Let e be the number of distinct forced edges, and d=v-e the number of connected blocks after contracting all forced edges. Each mark contributes one witness position and one adjacent-pair block; these 2j tokens cover every active block, so d<=2j, e<=j, v<=3j.

Fix the resulting ordered decorated configuration. It is embedded in a word of length t by choosing d block locations among t-e units; blocks may abut. The actual positions are then uniquely determined, as are all marked triples. Conversely every decorated permutation produces precisely one compressed configuration and placement. Comparisons among active letters hold with a fixed rational probability independent of t, obtained by counting the allowable relative permutations of the v active letters. Thus

    [y^j]P_t(1+y) = sum_(e,d) c_(j,e,d) f_(e,d)(t),
    f_(e,d)(t) = t! binom(t-e,d) if t>=e+d, and 0 otherwise,

where the c are nonnegative rationals and only e<=j, d<=2j occur. For j=0 the sole type is (0,0), coefficient 1. This is the marked-configuration compression used in [Agent 5's all-order bound](shifted-square-root-low-band-agent5.md) and [Agent 26's marked tangents](marked-tangent-compression-agent26.md). The new step controls the *nonlinear* products of all pairs of compressed types.

### Scalar ratio lemma

Write m=e+d. On t>=m the sequence f is positive, and

    r(t) = f(t+1)/f(t)
         = (t+1)(t+1-e)/(t+1-m)
         = t+1+d+md/(t+1-m),
    r(t+1)-r(t) = 1 - md/((t+1-m)(t+2-m)).          (1)

Hence f is log-convex on the integer ray starting at n if n>=m and (n+1-m)(n+2-m)>=md, strictly if the latter inequality is strict. If two types are each log-convex, their symmetrized product

    G(t,U) = f_A(t) f_B(U) + f_B(t) f_A(U)

at fixed S=t+U is discretely convex as a function of t: the product of a log-convex sequence and a reflected log-convex sequence is log-convex, hence convex by AM-GM. The symmetrization is convex and symmetric, so increases with separation from the midpoint on the integer ray. Strict log-convexity yields strict increase. Applying this independently to all types proves the initial weaker bound n>=3k and (n+1-3k)(n+2-3k)>=6k^2. The following pair argument improves it.

### Paired-factor lemma

Suppose d_A>=d_B and m_A>=m_B, and t,U are integers with U>=t>=m_A+m_B+1. Then

    G(t-1,U+1) > G(t,U).                              (2)

Let x=(t+U)/2 and z=(U-t)/2, so t=x-z and U=x+z. For r=1,...,d_A put a_r=x-m_A+r; for r=1,...,d_B put b_r=x-m_B+r. After multiplying G by the positive constant d_A! d_B!,

    G * d_A! d_B! = t! U! [ F(z) + F(-z) ],
    F(z) = product_(r<=d_B) [(a_r b_r-z^2)+(a_r-b_r)z]
           * product_(d_B<r<=d_A) (a_r-z).

Here we pair the largest d_B offsets of the A falling factorial with all offsets of B. Since a_r<=b_r, every odd linear coefficient is nonpositive. On adding F(z)+F(-z), odd subsets cancel; every even subset has nonnegative coefficient, multiplying z^(2h), positive constant factors, and a subproduct of a_r b_r-z^2. All these quadratic factors are positive even after z increases by one, since t-1>=m_A+m_B.

It suffices to show that for every subset I of the matched pairs,

    (t-1)! (U+1)! product_(r in I) [a_r b_r-(z+1)^2]
       > t! U! product_(r in I) [a_r b_r-z^2].         (3)

The product loss factors are 1-delta_r, delta_r=(2z+1)/(a_r b_r-z^2) in (0,1). Since a_r<=b_r,

    a_r b_r-z^2 >= (t-m_A+r)(U-m_B+r).

We claim

    sum_(r=1..d_B) 1/[(t-m_A+r)(U-m_B+r)] < 1/(U+1). (4)

When d_B=0 this is immediate. Otherwise set b=m_B, p=t-m_A>=b, q=U-b>=p, and extend the sum to r=1,...,b (d_B<=b). The function s -> 1/((p+s)(q+s)) is convex for s>=1/2, so its midpoint value is at most its integral over the unit interval centered there. Integrating gives

    sum_(r=1..b) 1/((p+r)(q+r))
    <= integral_(1/2)^(b+1/2) ds/((p+s)(q+s))
    <= b/((p+1/2)(q+b+1/2))
    <= b/((b+1/2)(U+1/2)) < 1/(U+1).

For the second inequality, if q>p the integral equals log(1+b(q-p)/((p+1/2)(q+b+1/2)))/(q-p), and log(1+s)<=s. If q=p this bound is equality by direct integration. The last strict inequality follows from U>=b. This proves (4).

The elementary union bound product(1-delta_r)>=1-sum(delta_r), valid for 0<=delta_r<=1, now shows that the quadratic product loss ratio strictly exceeds

    1-(2z+1)/(U+1)=t/(U+1).

The factorial gain ratio is (U+1)/t, proving (3), including the empty subset. Multiplication by z^(2h), nondecreasing for z>=0, preserves nondecrease. The all-even selection is positive and strictly increases, proving (2).

### Applying the two lemmas

At total coefficient degree k, the two types have degrees j_A+j_B=k, with e_i<=j_i, d_i<=2j_i and m_i=e_i+d_i. In particular m_A+m_B<=3k<=n. If the two types are comparable in (d,m) order, swap their labels if necessary and apply (2) at each step from the inner pair (n+a,n+b), assuming a<=b, to (n,n+a+b). Every step starts at t>=n+1, so its hypothesis holds.

Otherwise label them with d_A>d_B but m_A<m_B. Then d_B<=min(2j_A,2j_B)<=k, and e_B<=j_B<=k-d_A/2<=k-d_B/2. Hence

    m_A<m_B=e_B+d_B<=k+d_B/2<=3k/2<=n/2.

Both types are strictly log-convex on t>=n by (1), because md<=m^2<(n+1-m)(n+2-m). The scalar lemma gives the same strict inequality between the outer and inner pairs. The equal-coordinate cases are comparable and already covered.

Finally [y^k] P_t P_U is a nonnegative linear combination of symmetrized products G (average the ordered (j_A,j_B) terms and their transposes). For k>=1 the type (e,d)=(k,2k) has positive coefficient: choose k disjoint witness/pair triples in compressed order and a relative permutation satisfying the disjoint comparisons. The factorial type is positive at degree zero. At n>=3k these types are positive, and hence at least one summand has strictly positive difference. This proves Theorem 1, including k=0. No computation premise. QED.

## Theorem 2 (monotone weight extension fails already at TP2)

Use the Class 1 rank recurrence with arbitrary nonnegative nondecreasing weights w_h in place of q^h-1, with w_0=0. For every integer n>=6 set

    w_h = X for 1<=h<n-1, and X+Z for h>=n-1.

Write R_N for its weighted permutation polynomials. Then

    [X^(2n-4) Z] (R_n R_(n+2)-R_(n+1)^2)
      = n+3-2^(n-2) < 0.                              (5)

Thus monotonicity of the weights alone cannot prove even coefficientwise adjacent principal 2x2 minors. This strengthens the order-three obstruction in [Agent 7's interval reduction](class1-interval-singleton-agent7.md). It is **not** a counterexample to q-geometric or binomial-basis weights, nor a numerical counterexample for X,Z>=0.

### Proof of (5)

The rank coordinates h_i in {0,...,i-1} are independent encodings of permutations. Each transition i->i+1 carries factor 1+w_(h_i) if h_i<h_(i+1), otherwise 1. Expand by selecting marked transitions (one factor w). Nonzero marks have i>=2 and h_i>=1. The unique maximal-degree rank word has h_i=i-1, all transitions i=2,...,N-1 marked, giving degree N-2. For N=n,n+1,n+2 these top homogeneous terms are respectively

    X^(n-2), X^(n-2)(X+Z), X^(n-2)(X+Z)^2.

The next degree N-3 corresponds to exactly one omitted transition i=2,...,N-1. If i=N-1 the prefix is forced maximal and final rank has N choices. If 2<=i<=N-2, the second run h_(i+1),...,h_N is an increasing subset of {1,...,N-1} of size N-i, automatically respecting all rank bounds. The prefix is forced maximal when i>=3; when i=2 the free rank h_2 gives two choices. Consequently the coefficient of X^(N-3) at Z=0 is, for N>=4,

    A_N = N + sum_(i=2..N-2) binom(N-1,i-1)+(N-1)
        = 2^(N-1)+N-2.

Let B_N denote the coefficient of X^(N-4) Z in the next degree, counting high-rank marked weights (h>=n-1) among these choices. B_n=0. For N=n+1 the threshold is N-2, so only the last marked transition can carry high rank, exactly when the second run contains both largest ranks N-2,N-1. Thus

    B_(n+1) = sum_(i=2..N-2) binom(N-3,i-1)+(N-3)
            = 2^(N-3)+N-4 = 2^(n-2)+n-3.

For N=n+2 the threshold is N-3. If the omission is i=N-1, there is one high-rank marked weight in the maximal prefix for each of the N last-rank choices. If i=N-2, only the last transition can be high, with three possible high-rank pairs. For 2<=i<=N-3, the second run has at least three ranks. If it contains all three largest ranks there are two high-rank marked weights; if it contains exactly two of these three ranks there is one. Counting the subsets gives

    2 binom(N-4,i-1) + 3 binom(N-4,i-2)

for each such i, doubled when i=2 as before. Summing, using binomial sums and the two terminal cases,

    B_(n+2) = 5*2^(N-4)+3N-7 = 5*2^(n-2)+3n-1.

In degree 2n-3 of the determinant, only top-degree times next-degree terms contribute. Extracting the indicated monomial gives

    B_(n+2)+2 A_n - 2(B_(n+1)+A_(n+1))
      = n+3-2^(n-2).

It is negative for every n>=6 by direct base case and induction. QED.

## Diagnostic, scope, and next step

[Exact Python replay](check-linear-tp2-low-band-agent8.py) verifies 260,256 paired compressed-type comparisons at n=3k for k=1..10 and four gap choices, 10 single-mark identities independently enumerated, and (5) at n=4..10 by the weighted recurrence. All pass. The proofs, not these diagnostics, cover unbounded indices and gaps.

The balanced middle degrees k>n/3, all higher orders, and the all-degree sufficient inequalities (I),(II) in [Agent 7's interval reduction](class1-interval-singleton-agent7.md) remain open. The stronger binomial-basis weight extension is not excluded by (5); the late rank jump is monotone but lacks nonnegative higher Newton differences. Source statement: [Deb's problem list](https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html), P1.7.3a/b. No new solved-original count; external priority and independent review remain pending.
