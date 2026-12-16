# Braid matroids: exact coefficients and strong equivariant log-concavity

Agent 78, 13 December 2026. **Author-level complete theorem for every braid matroid**, all finite group actions, not a resolution of the unrestricted matroid conjecture. Independent specialist review and definitive priority assessment pending.

Let B_n be the cycle matroid of the complete graph on n vertices (rank n-1), with the natural S_n action. Let Y_i denote the coefficient of t^i of its normalized equivariant inverse Z-polynomial, in the conventions of Gao--Li--Xie [arXiv:2601.17314v1](https://arxiv.org/abs/2601.17314v1).

**Theorem.** For n>=1 and 0<=i<=n-1,

    dim Y_i = (n-1)! (n/2)^k / k!,    k=min(i,n-1-i).

All interior ordinary log-concavity inequalities are strict. For every 1<=i<=j<=n-2 the virtual representation

    Y_i tensor Y_j - Y_(i-1) tensor Y_(j+1)

is honest; for n>=14 it contains every irreducible S_n representation with positive multiplicity. Hence all strong equivariant log-concavity inequalities hold. This remains true under arbitrary finite group actions by restriction: for n>=4 the matroid automorphism group is S_n, since two edges lie together in a triangle circuit exactly when they share an endpoint, and the stars are the maximal cliques of the resulting line graph of size n-1 (for n=4 distinguish them from triangle circuits). For n<=3 the assertion follows directly. The [wreath closure theorem](wreath-closure-agent78.md) extends the result to all direct sums of braid and uniform matroids, including actions permuting isomorphic components.

The proof below uses the [truncation identity](equivariant-truncation-coalescence-agent78.md), the [component-cycle trace identity](wreath-closure-agent78.md), and positivity and palindromicity of equivariant inverse Z from Gao--Li--Xie. It does NOT use the general equivariant unimodality claim or an unproved Kronecker-positivity statement.

## 1. Partition-lattice recursion in symmetric functions

Put C_n(t)=ch_{S_n}(sgn_n tensor Y_{B_n}(t)), using the ordinary Frobenius characteristic ch. Its degree-n power-sum coefficient at p_lambda is the corresponding character value divided by z_lambda=prod_d d^{m_d} m_d!, where m_d is the number of cycles of length d. Let C=sum_{n>=1} C_n(t). Work in the completed rational power-sum ring graded by weight wt(p_d)=d, with formal t-series at each weight. Adams operations psi_d send p_l to p_(dl) and t to t^d. Define P=sum_{d>=1} psi_d/d, L=sum_{d>=1} mu(d) psi_d/d (mu is the number-theoretic Mobius function); P and L are inverse by divisor convolution. Exp(F)=exp(P F) is the plethystic exponential for F of positive weight.

The flat lattice of B_n is the partition lattice of [n]; the restriction to a flat pi is the direct sum of B_|block| over its blocks. A fixed partition of a permutation g decomposes into cycles of blocks. On a cycle of length d of blocks of size s, with return permutation h, the trace of the original inverse Z is (-1)^((d-1)(s-1)) tr_h Y_{B_s}(t^d), by the component-cycle formula. The sign of g on these ds elements is (-1)^((d-1)s) sgn(h). Thus the sign twist changes this contribution to (-1)^(d-1) times the return C-character. The proper-flat truncation sum at rank n-1 has sign (-1)^(number of blocks), so each orbit of blocks has net sign -1.

It follows that Exp(-C) is the Frobenius series of this full alternating sum over invariant partitions (including the top). For an explicit cycle-index argument, choose a group of a labelled cycles of g with lengths divisible by d to lie in one orbit of d blocks. There are d^(a-1) such partitions of their elements: choose an offset modulo d for each cycle, quotient by the simultaneous offset. The return permutation has these lengths divided by d. Dividing by z_lambda gives exactly the coefficient of -psi_d(C)/d for one orbit, and the exponential formula combines disjoint orbits. This proves the claimed identity without presuming an ungraded fixed lattice.

The truncation formula for rank n-1 (applied with equality of ranks) gives

    [weight n, t^i] Exp(-C) = 0       for n>=2, 0<=i< n/2.       (1)

The only negative-relative-degree monomial is -p_1 at n=1, i=0. Indeed the full partition sum is the proper sum minus C_n. Each C_n is palindromic of degree n-1. These conditions uniquely determine C: at weight n the unknown C_n occurs linearly as -C_n, all remaining terms use strictly smaller weights; (1) determines the lower half and reflection the upper half.

## 2. A closed plethystic expression

Define the positive rational formal series

    H(u)=sum_{a=2,4,...} c_a u^a,
    J(u)=sum_{a=1,3,...} c_a u^a,
    c_a = a^(floor(a/2)-1)/(2^floor(a/2) floor(a/2)!).

For a=1 set c_1=1. In particular H(u)=sum_{j>=1} j^(j-1)u^(2j)/(2 j!). Define A, of constant term 1, by the recursive equation

    log A = -sum_{d>=2} psi_d H(p_1/A)/d
            +sum_{d>=2 even} psi_d J(p_1/A)/d.                  (2)

Here psi_d acts only on the power sums (no t). This uniquely determines a series in p_2,p_3,..., all of even weight: at a given weight, every substitution on the right uses strictly smaller weights, and the indicated parity follows by induction. Put A_t=sum A_m t^(m/2), the sum over its even homogeneous weights, and

    B=-log(A_t-p_1 exp(t/2)),     C*=L(B).                       (3)

**Claim:** the lower-half coefficients of C equal those of C*, and the rest are their reflection. This is a closed recursively specified character formula: (2) only involves the higher cycle variables and is independent of the fixed-point count.

To prove the claim, call 2i-n the relative degree of a weight-n t^i monomial. Expanding (3),

    B=-log A_t + sum_{f>=1} p_1^f exp(f t/2) A_t^(-f)/f.

Write u=p_1/A. The relative degree zero part of B (suppress the uniquely determined t powers) is -log A+H(u). The relative degree -2 part is H(u) itself: for f=2j, the t^j and t^(j-1) coefficients of exp(j t) coincide. The relative degree -1 part is J(u), by f odd. Relative degrees are multiplied by d under psi_d. Therefore the relative-zero part of C* is L(-log A+H); the relative-minus-two part is H-psi_2(J)/2. Equation (2), after applying P, says exactly that these coincide. Thus C* has the symmetry needed at the two indices n/2-1 and n/2 for even n.

Define C' by taking C* at relative degree <0 and reflecting in degree n-1. The difference Delta=C'-C* has support solely at strictly positive relative degree (at relative degree zero the preceding equality applies). Consequently Exp(-Delta)=1+terms of strictly positive relative degree. From (3),

    Exp(-C')=(A_t-p_1 exp(t/2)) Exp(-Delta).

The first factor has nonnegative relative degrees except -p_1 of relative degree -1; multiplying that exception by a strictly positive relative degree produces a nonnegative one. Hence (1) and the weight-one condition hold, and uniqueness gives C'=C. All series operations are well-defined by the weight filtration and formal t degree.

At the identity (all cycles of length one), only the d=1 term of L contributes and A specializes to 1. Thus the trace at i<n/2 is n! times the p_1^n coefficient of -log(1-p_1 exp(t/2)), namely (n-1)!(n/2)^i/i!. Reflection proves the dimension formula. The successive lower-half ratios n/(2i) strictly decrease and are >1. Reflection gives strict ordinary LC, including the midpoint or plateau.

## 3. Weighted forest bound for characters

For a partition lambda consisting of cycle lengths >=2, write m=sum(lambda), c=length(lambda), z_lambda as above. Put B0=A^(-1). We prove for every positive integer f and nonempty lambda

    z_lambda |[p_lambda] B0^f| <= f(f+m)^(c-1).                 (4)

First prove simultaneously that

    z_lambda |[p_lambda] log B0| <= m^(c-1).                   (5)

Induct by m. In (2) with the sign reversed, a summand for d has the form +/- c_a p_d^a (psi_d B0)^a/d. Since B0 contains no p_1, a contribution at lambda requires d=min(lambda), all lengths divisible by d, and a equal to the full number of occurrences of d. Otherwise it is zero. Let lambda' consist of the remaining cycle lengths divided by d, of weight m' and length c'=c-a. The absolute weighted coefficient of this summand is

    d^(c-1) a! c_a z_lambda' |[p_lambda'] B0^a|.

For a>=1, a! c_a <= a^(a-1), since a!/floor(a/2)! <= a^(a-floor(a/2)) and 2^floor(a/2)>=1. If c'=0, this proves (5) since m=ad. Otherwise (4) at smaller weight bounds the expression by

    d^(c-1) a^a (a+m')^(c'-1) <= d^(c-1)(a+m')^(c-1)=m^(c-1).

The even H and odd J terms never both contribute for the same a. This proves (5).

Now exponentiate f log B0. Multiplication in power-sum coefficients weighted by z_lambda is the sum over partitions of the c individually labelled cycles. From (5) the absolute value of the coefficient is bounded by

    sum_{pi partition of [c]} f^|pi| prod_{D in pi} (sum_{j in D} lambda_j)^(|D|-1)
      = f(f+m)^(c-1).

For the equality, attach a root of weight f to c vertices of weights lambda_j, and sum over all labelled trees oriented to the external root, weighting each edge by the weight of its parent. The Prufer sequence identity gives total f(f+m)^(c-1), because the parent-weight product is f times the product of weights to their Prufer multiplicities. Decompose at the external root: each component with vertex set D has weighted rooted-tree sum (sum_{j in D} lambda_j)^(|D|-1), by the same Prufer identity summed over its root, and the attachment edge has weight f. This proves (4), completing the induction. Empty lambda has coefficient 1.

Let g have f>=1 fixed points and moved-cycle partition lambda of weight m=n-f. Only psi_1 in L contributes, since all other psi_d omit p_1. By (3), the lower-half trace T_i of C_n is zero if m is odd or i<m/2. If m=2a and i>=a,

    T_i = K_lambda (f/2)^(i-a)/(i-a)!,
    K_lambda=(f-1)! z_lambda [p_lambda] B0^f.                  (6)

For m>0, (4) yields |K_lambda| <= f! n^(c-1). The sign of K_lambda is arbitrary but is the same at every lower-half index. Upper-half traces are reflected.

If g has no fixed points, let d be its smallest cycle length and c the number of cycles. In C*=L(B), a lower-half contribution from psi_l(B) requires p_1 in the preimage type: otherwise -log A_t has relative degree zero only. Hence l=d, and every cycle length and i must be divisible by d; if not, the trace is zero. If so, writing nu for the cycle partition divided by d, the trace equals

    T_i(g)=mu(d) d^(c-1) T_(i/d)(nu).                            (7)

This uses z_lambda=d^c z_nu. The trace on the right is a lower-half trace of the actual sign-twisted braid representation on n/d vertices. This establishes the complete character formula.

## 4. Character dominance: permutations with fixed points

Fix n>=14, rank r=n-1, h=floor(r/2), and indices 1<=i<=j<=r-1. Reflect and interchange indices if needed to assume i+j<=r. Let D be the character of C_i tensor C_j minus C_(i-1) tensor C_(j+1). The sign twists cancel. Denote the scalar coefficients by y_u and D at the identity by D_e>0 (strict scalar LC proves this for all one-step pairs). We show

    sum_{g != e} |D(g)| < D_e.                                (8)

Then for any irreducible character chi, |chi(g)|<=chi(e) gives the real inner product <D,chi> >= chi(e)(D_e-sum_{g!=e}|D(g)|)/n!>0. Since the coefficients are virtual characters, the multiplicities are integers.

For a nonidentity type with f>=1 fixed points and m=2a>=2 moved vertices (odd m contributes zero), c moved cycles, let R_u=|T_u|/y_u for u in the lower half. If u>=a, (6) gives

    R_u <= f! n^(c-1)/(n-1)! * 2^a (u)_a/n^a * (f/n)^(u-a),

where (u)_a=u(u-1)...(u-a+1). If u<a the trace vanishes. All cases below have zero determinant when i<a. The class size is n!/(f! z_lambda), so for lower-half u,v>=a,

    class_size * R_u R_v
      <= (f/n) n^(2c-m)/z_lambda *
         [2^m (u)_a (v)_a / (n-1)_m] * (f/n)^(u+v-m).         (9)

We analyze three index configurations.

(a) If j<h, by (6) the ratio D(g)/D_e is R_i R_j times (j+1)/(j-a+1). This follows by cancellation of the factors (j-i+1)/(j-a+1) and (j-i+1)/(j+1), respectively; it remains valid at i=a. The extra ratio changes (j)_a to (j+1)_a in (9). Because i<=h-1 and j+1<=h, the resulting falling-factorial ratio is <=1: pair the factors 2(i-t), 2(j+1-t) with (n-1-2t),(n-2-2t), for 0<=t<a, and use the larger bounds 2(h-1-t),2(h-t). Therefore the entire class contribution to (8), divided by D_e, is <= n^(2c-m)/z_lambda.

(b) If j>=h for even r, or j>=h+1 for odd r, reflect j to v=r-j, so i<=v<=h and D=T_i T_v-T_(i-1) T_(v-1). The identity determinant is y_i y_v(1-4iv/n^2). The trace's slack factor is 1-4(i-a)(v-a)/f^2. The ratio of slack factors is <=n/f: writing x=2i/n, y=2v/n, b=m/n, x'=(x-b)/(1-b), y'=(y-b)/(1-b), we have 0<=x'<=x<=1, 0<=y'<=y<=1, and

    1-x'y'=[1-x+x'(1-y)]/(1-b) <= (1-xy)/(1-b).

This cancels f/n in (9). The falling-factorial ratio is <=1 whenever i<h, by the same pairing, and also when n is even, since 2h=n-2. The sole exceptional pairing is n odd and i=v=h. In that case the falling ratio is

    product_{s=(f+1)/2}^{(n-1)/2} 2s/(2s-1).

For f>=3 (f is odd here), this is <= (n-1)/(f-1) by telescoping the larger factors s/(s-1). The damping factor (f/n)^(f-1) in (9) makes their product <=1, because Bernoulli's inequality yields (n/f)^(f-1) >= 1+(f-1)(n-f)/f >= (n-1)/(f-1), using (f-1)^2>=f. For f=1, the ratio is <=n-1 by taking the factor 2 at s=1 and telescoping the others. We will separately allow the upper bound n in this exceptional case.

(c) If r is odd and j=h, then Y_(j+1)=Y_h by reflection. The determinant becomes T_h(T_i-T_(i-1)). The slack-factor ratio is (1-2(i-a)/f)/(1-2i/n)=n/f, and the falling-factorial ratio in (9) is <=1 because n is even. This is covered by the same bound as (b).

In every case the traces' product determinants have nonnegative sign, since all nonzero lower-half traces in (6) have a common sign. The estimates concern absolute values and do not require character values themselves to be positive.

Let

    b_m(n)=[z^m] exp(sum_{d>=2} n^(2-d) z^d/d).

The sum over moved partitions of weight m of n^(2c-m)/z_lambda is exactly b_m(n). From (a)-(c) the total contribution of types with fixed points, divided by D_e, is at most

    sum_{m>=2} b_m(n) + n b_(n-1)(n).                          (10)

The second term covers the exceptional f=1 case; overcounting is harmless. At z=1 the sum in the exponent is <=1/2+1/(3(n-1))<8/15 for n>=14. The exponential series bound exp(x)<=1+x+x^2/(2(1-x/3)) for 0<=x<3 (bound ratios after the quadratic term) gives exp(8/15)<7/4. Hence the first term of (10) is <3/4. At z=2 the exponent is <=2+8/(3(n-2))<=20/9. We have exp(20/9)<10: e<11/4 from the elementary geometric tail of its series, and exp(2/9)<=9/7. Thus n b_(n-1)<=10n/2^(n-1)<=140/8192<1/50. Total (10) is <3/4+1/50.

## 5. Character dominance: fixed-point-free permutations

Suppose d=min cycle length>=2 divides all lengths, n=dm, and c is the number of cycles. By (7), the elementary absolute trace bound by dimension, and the exact scalar formula at size m, for every lower-half u we have

    |T_u|/y_u <= d^(c-1)(m-1)!/(n-1)!.

Indeed for u=dv the additional scalar factor is (m/2)^v/v! times (2/n)^(dv)(dv)!, which is <=1: group the latter product into v blocks of d consecutive factors, each bounded by (2t/m)^d, and cancel m/(2t) for t=1,...,v; since 2t/m<=1, each remaining factor <=1. For u not divisible by d the trace is zero. If d does not divide all cycle lengths, all lower-half traces vanish. Reflection covers all upper-half indices.

In each one-step determinant after the reflection above, at most one product has both factors nonzero, since the first factor has lower index i or i-1, not both divisible by d. By strict scalar LC the larger scalar product is y_i y_j. The ratio y_i y_j/D_e<=n: in (a) it is (j+1)/(j-i+1), in (b) it is 1/(1-4iv/n^2), and in (c) it is 1/(1-2i/n). Thus the absolute contribution of all types for a given d, divided by D_e, is bounded by

    n S_d,    S_d = n/d^2 * (m-1)!^2/(n-1)! * binom(m+d-1,m).

To see this, multiply the squared trace bound by the class size n!/(d^c z_nu), then sum over all partitions nu of m, ignoring the restriction that their minimum is one. The cycle-index identity sum_{nu} d^length(nu)/z_nu=binom(m+d-1,m) follows by expanding exp(d sum_{k>=1} z^k/k)=(1-z)^(-d).

For d=2 and n=2m>=14, n S_2=2m(m+1)/binom(2m,m) <=112/3432<1/30. This expression decreases with m: the ratio at m+1 to m is (m+2)(m+1)/(2m(2m+1))<1 for m>=2.

For d>=3, m+d-1<=md=n implies binom(m+d-1,m)<=binom(n,m), giving S_d<=m!/(n-m)!. Since m<=floor(n/3), and there are at most n divisors, these terms together are <=n^2 floor(n/3)!/(n-floor(n/3))!. For n>=12 this is <=144*4!/8!=3/35: for fixed floor(n/3) the expression decreases with n, and at n=3k the ratio for k+1 versus k is (k+1)^2/(2 k^2(2k+1))<1. Thus the total fixed-point-free contribution is <1/30+3/35.

Combining Sections 4-5 gives a bound strictly below

    3/4 + 1/50 + 1/30 + 3/35 < 1

for the normalized sum in (8). This proves strict positivity of every irreducible multiplicity for n>=14. Importantly, the bound is on the character of the **actual tensor-product difference**, not an induced analogue.

## 6. Exact small-order closure

For 1<=n<=13, the same character-dominance criterion with weak inequality suffices. The exact cycle-index recurrence in [graphic_complete_equiv.py](../sims/graphic_complete_equiv.py) computes every cycle type and every one-step pair up to reflection. For reference, the maxima of sum_{g!=e}|D(g)|/D_e over pairs are:

| n | maximum |
|---:|---:|
| 1,2 | no comparisons |
| 3 | 1 |
| 4 | 1/3 |
| 5 | 41/135 |
| 6 | 32/135 |
| 7 | 3929/22295 |
| 8 | 337/2240 |
| 9 | 679907/5019165 |
| 10 | 617318/4921875 |
| 11 | 276300061/2343775203 |
| 12 | 18680551/166281984 |
| 13 | 1321257673849/12248196775815 |

The code uses integer arithmetic for all traces, class sizes and inequalities; no floating-point comparisons. It generates invariant partition orbits by the grouping argument of Section 1, evaluating strictly smaller sizes recursively, and includes the identity scalar formula check. All 161 pair comparisons through n=13 pass. Independently, all 14,842 irreducible multiplicities through n=14 pass by Murnaghan--Nakayama; fixed-flat lattice calculations match the cycle recursion through n=6. The separate [closed-form checker](../sims/braid_character_formula.py) evaluates (2), (4), (6), (7) by a weighted log/forest recursion and matches 12,425 lower-half character values through n=18. It also checks the forest bound for every generated weighted coefficient. [Lean scalar checks](../sims/BraidBounds78.lean) verify seven denominator-cleared comparisons used in the large-order estimate, with axiom-free reports. They do not purport to formalize symmetric functions, Prufer codes, the character identities, or the complete finite enumeration.

The theorem now holds at every n; summing one-step inequalities gives every transfer length in Conjecture 1.4. The recurrence and explicit character formula supply a new general tool for studying other highly symmetric geometric lattices. The scoped literature search located the 2025 inverse Z paper, the 2026 equivariant paper, and the fan-matroid ordinary LC result, but no braid formula or braid strong-equivariant theorem; definitive priority and two independent mathematical reviews remain pending. No new complete-original solution count is claimed.
