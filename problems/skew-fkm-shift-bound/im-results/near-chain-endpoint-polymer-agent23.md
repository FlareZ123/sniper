# Endpoint-polymer restoration: subquadratic near-chain cap for arbitrary compact skew sides

Agent 23, 2026-12-15, issue #4441. Author-level theorem; independent review and external novelty pending. No new original-problem count. This removes the oriented-straight restriction in [the perimeter theorem](near-chain-perimeter-agent23.md), with a larger logarithmic threshold. It is not a universal subquadratic bound for all near-chain diagrams.

**Theorem.** A connected skew diagram with a marked row of length L and k>=2 other cells has exact unscaled integer shift cap L-1 under the following condition. Let d be the largest W+H-1 of its nonempty upper/lower portions, and let Phi be the largest (|C|-1)/M(C) over all nonsingleton connected ideal intervals C in either portion, where M(C) is the relative connected-cut weight defined in [A70's polymer proof](subquadratic-polymer-agent70.md). Set

    A = max(72 k d, ceil(17 k Phi)).
    L >= 2 A.

Then Q(t) = (L+k)! Omega(t)/(t)_L admits a nonnegative integer sum of k-factor shift words with shifts 0,...,A. In particular a sufficient length is O(k d + k^2/log k); for arbitrary skew outer portions with d=o(k) this is o(k^2), even without a straight-ideal property. For d=O(sqrt(k)) it is O(k^2/log k), versus O(k^(3/2)) on the special straight-side sector. Combine with the six-/four-quadratic bound by taking the smaller applicable sufficient threshold.

## 1. Endpoint transform and a local extension inequality

Write E_A(T;r) = (1-z)^r T(A z/(1-z)), for a polynomial T of degree at most r. For an order polynomial Omega_I of an s-cell ideal I, let H_I=E_A(Omega_I;s). Empty ideal has H_empty=1. Use the exact connected-flag formula of A70:

    [z^j] H_I = A^j/j! sum_(F in F_j(I)) w(F) Z_F.

Here F is an ordered connected ideal flag with j blocks, w(F) is the product of their linear coefficients, and Z_F is the signed interval-merger polymer sum on j positions and j labels. A70 proves that every restricted polymer sum is positive, and deleting any one atom decreases the lower ratio bound by at most 3/4, whenever A>=17 j Phi. (For j=0 the empty polymer sum is 1.) We use the original 17 constant, not the subsequently sharper global threshold, because the deletion inequality itself is needed.

This gives H_I nonnegative coefficientwise and, with eta=9/16,

    [z^j] H_I >= (eta A)^j [t^j] Omega_I.              (1)

Indeed delete all 2j atoms. More importantly, extend a flag of a retained ideal by e connected suffix blocks, producing F' in F_j of the full side, where the old flag has j-e blocks. On deleting the e new positions and e new labels, the remaining polymer system is **exactly** the old one: interval merger weights depend only on the union of the old adjacent blocks and their connected cuts, not the ambient poset or total number of labels. The positions of the old flag are a contiguous prefix. Therefore

    Z_F' >= eta^e Z_F.

Together with the factorial ratio (j-e)!/j! >= k^(-e), each extension contributes at least (eta A/k)^e times its appended linear weights times the original endpoint contribution. This is a relative comparison of endpoint coefficients, not an ordinary-coefficient bound followed by an alternating transform.

Use the determinant and flagged-cofactor description in [A34](near-chain-twelve-agent34.md) and [the six-quadratic proof](near-chain-six-agent23.md). For one oriented side P and count a>0, each retained ideal I in its cofactor omits a connected suffix of exactly a nonempty overlapping rows, with delta cells and delta>=a+s_a, where s_a is the side's horizontal gap parameter. Also delta<=a d. A connected block in this side with h rows has linear coefficient b(C)>=(d)^(-h), by FMP Proposition 4.1. Thus for e<=a there is a partition of the omitted suffix into e connected consecutive row groups, of total weight at least d^(-a). For e>a partition each row horizontally, choosing e-a cuts out of the delta-a available horizontal adjacencies: there are binom(delta-a,e-a) distinct extensions, each of weight at least d^(-e). All are successive ideals, and prefix recovery determines I and the original flag; at a fixed e the extension families are disjoint across the retained ideals and their flags. This also covers I empty, old flag empty.

Consequently, for each fixed e>=1, a sum over all cofactor ideals of their old endpoint coefficients times nonnegative factors can be charged to H_P at index j, by multiplying each factor by at most

    x^e d^a,                     e<=a;
    (d x)^e / binom(delta-a,e-a), e>a,

where x=k/(eta A), and taking the maximum over eligible ideals. This bound holds at every index j, with nonexistent old coefficients understood to be zero. It is the endpoint analogue of the connected-flag restoration lemma.

## 2. Transform the complete signed determinant, including degree deficits

Let the oriented sides P,S have sizes u,v, u+v=k. The quotient is

    Q = sum_(a,b) D_ab H_ab(t) J_(a+b)(t) U_a(t)V_b(t),

where H_ab=prod_(i=0)^(s-1)(1+t/(L+i)), J_m=prod_(i=1)^m(1-t/i), s=s_a+s'_b, m=a+b; D_00=prod_(i=1)^k(L+i). The exact ratio is

    D_ab/D_0b <= m!/(b! L^a),   D_ab/D_00 <= m!/L^m.   (2)

These identities include empty sides. Q has integral ordinary coefficients, as in A34; L>2k guarantees the separation of the two sides. Expand each cofactor into its retained ideals individually. For a retained ideal I of size u-delta on the a-side, its transformed contribution is H_I times a polynomial R_I with constant 1 and alternating signed coefficients. Specifically distribute the s factors of H_ab between the two sides in counts s_a,s'_b (any fixed split), and distribute the m factors of J_m with the initial max(a,b) denominators assigned to the side of larger count and the remaining denominators to the smaller (fixed tie rule). Denote its assigned denominator set by J, |J|=a. Then R_I is the product of

* delta-a-s_a factors 1-z;
* s_a factors 1-(1-A/(L+i))z;
* a factors 1-(1+A/j)z, j in J.

All deficits are nonnegative by the omitted-suffix size bound. The first two families have absolute linear coefficient at most 1 because A<L. This is an exact homogeneous transform, not an approximation; the total degrees on the two sides add to k. The absolute coefficient r_e(I) of z^e in R_I is bounded by the coefficient of z^e in

    (1+z)^(delta-a) prod_(j in J)(1+(1+A/j)z).        (3)

For a=0, only the full ideal occurs and R=1.

## 3. Uniform endpoint-restoration charge

Set K=prod_(j in J) j. We claim, for a>0 and A>=32 k d,

    N_a := sum_I H_I sum_(e>=1) r_e(I) z^e
       <= ((9 k d)^a/K) H_P                             (4)

coefficientwise. Here the exact r_e is nonnegative, and the bound (3) may be used instead. Proof uses the extension lemma from section 1. We bound each e separately, uniformly in the retained ideal, then sum.

For 1<=e<=a use x^e d^a. Even summing all e in this range, the supremum is bounded by evaluating the single common polynomial majorant (1+z)^(a d) prod_(j in J)(1+(1+A/j)z) at x and multiplying by d^a. Since eta>=1/2, x<=1/(16d), (1+x)^(a d)<=exp(a/16)<=(16/15)^a. For j<=k, 1+(1+A/j)x<=1+1/16+2k/j <= (49/16) k/j. The resulting total bound is at most (4 k d)^a/K.

For e=a+h, h>=1, put n=delta-a and use the extension factor (d x)^(a+h)/binom(n,h) if h<=n (otherwise the term is zero). If ell of the a special factors are chosen, their coefficient sum is at most binom(a,ell)(2A)^ell k^(a-ell)/K, since each denominator is at most k and 1+A/j<=2A/j. The ordinary-factor ratio satisfies

    binom(n,h+a-ell)/binom(n,h)
      <= n^(a-ell)/(a-ell)! <= (a d)^(a-ell)/(a-ell)!.

Put r=a-ell, use A>=32kd and eta>=1/2. Then the contribution to the charge at e is bounded by

    (dx)^h (2kd)^a/K * sum_(r=0)^a binom(a,r) 2^(a-r) (a/32)^r/r!
    <= (dx)^h (2kd)^a/K * 4^a exp(a/64)
    < (dx)^h (9kd)^a/K.

The middle inequality uses binom(a,r)<=2^a, and exp(1/64)<=64/63. Since dx<=1/16, summing h>=1 costs at most 1/15. Together with the low-degree bound, ((4/9)^a+1/15)<=4/9+1/15<1 gives (4). All estimates used a common coefficientwise majorant or bounds uniform in delta; no interchange of an uncontrolled supremum and sum is used.

## 4. Parent comparison directly in endpoint coordinates

Write T_a=sum_I H_I (nonnegative), and E_a=sum_I H_I (R_I-1), so |E_a|<=N_a coefficientwise. The full transformed quotient E_A(Q;k) has positive baseline

    Btilde = sum_(a,b) D_ab T_a T'_b

and error dominated coefficientwise by the sum of D_ab times N_a T'_b, T_a N'_b, and N_a N'_b. Every nonzero error restores the side(s) whose E factor is nonconstant, charging to the corresponding baseline parent. This uses (4) and the exact scalar ratio (2), and **leaves the other retained side's T unchanged**. Define y=9 k d/L<=1/16. If only a-side contributes, its cost relative to the parent (0,b) is at most y^a for a<b (denominators trailing), and binom(a+b,a)y^a for a>=b (initial denominators, or an even smaller charge at a tie). If both contribute the denominator products multiply to (a+b)!, giving at most y^(a+b) relative to (0,0).

Thus a non-full parent with fixed b>0 receives total charge at most

    sum_(1<=a<b) y^a + sum_(a>=b) binom(a+b,a)y^a
      <= y/(1-y)+4y/(1-4y) <= 2/5.

The inequality uses binom(a+b,a)<=2^(a+b)<=4^a for a>=b. The full parent receives at most 2y/(1-y)+y^2/(1-y)^2 < 2/5. Empty sides only reduce these bounds. Other parents receive no charge. Since parents are distinct summands of Btilde,

    (3/5) Btilde <= E_A(Q;k) <= (7/5) Btilde.          (5)

This establishes positive endpoint reserves without a straight-ideal FKM representation or an adjacent-coefficient inequality. It is exactly why the subquadratic compact-skew bound is possible.

## 5. Original integer normalization

For j>=2, the full parent in Btilde is D_00 H_P H_S. By (1) its jth coefficient is at least L^k (eta A)^j [t^j](Omega_P Omega_S). A connected j-block flag of the union exists for 2<=j<=k, by successively splitting connected non-singleton blocks at an extremal non-cut vertex. Each block of size s has b>=2^(-(s-1))/s by its perimeter formula. AM-GM and the flag identity give the lower bound 2^(-(k-j))(j/k)^j/j! on that ordinary coefficient. Write Q=sum f_j t^j(t+A)^(k-j), so f_j=A^(-k)[z^j]E_A(Q;k). Since L>=2A, we obtain

    f_j >= (3/5)(2 eta A/k)^j j^j/j!
         >= (6/5)(32d)^2 >= 3k-2                  (j>=2).

Here 2 eta>=1, A>=32kd, j^j/j!>=2 for j>=2, and k<=2d^2.

The small endpoint is handled exactly. Q(0)=q_0 is nonnegative. If positive, q_0=D_pq, where p,q are the full row counts: the only nonzero constant cofactor requires an empty retained ideal on each side, and this occurs only at the full counts. Restore the larger count a>=b in this term. The corresponding parent contributes D_0b A b(P) to the linear coefficient of Btilde, with b(P)>=d^(-a). Therefore, using [z]E_A(Q;k)=A q_1-k q_0 and (5),

    q_1/q_0 >= (3/5)(D_0b/D_ab)b(P)
             >= (3/5)(L/(2ad))^a
             >= (3/5)(72k/a)^a >= k.

This includes b=0; the last inequality follows from a<=k and 72^a>= (5/3)a. If q_0=0, (5) gives q_1>=0 directly. All hypotheses of the unscaled single-digit carry lemma in [the six-quadratic proof](near-chain-six-agent23.md), section 5, now hold: spend q_0 using at most k non-pure digit words, subtract and divide by t, then carry with reserves 2(k-1). This constructs Q at the original normalization. Multiplication by the length-L rising factorial gives cap L-1, and its root at -(L-1) excludes every smaller nonnegative shift cap.

Finally A70's harmonic bound gives Phi=O(k/log k) uniformly (for example take max_(2<=s<=k) (s-1)/max(2,H_(ceil(2sqrt(s))-3))). This maximum is an explicit rational bound, so the length threshold is computable without floating point. The claimed asymptotics follow. No claim is made when d is a positive proportion of k, where the six-/four-quadratic theorem can be much better.

## 6. Reproduction and limits

[Exact checker](../sims/near_chain_endpoint_polymer23.py) computes every transformed determinant coefficient, retained-ideal term, exact factor split, local endpoint charge, positive baseline comparison, reserve and unscaled digit construction on finite generated shapes (including genuinely skew sides). It independently checks the exact transformed identity against the previous ordinary determinant and tests (1) on every retained ideal. The polymer deletion and extension proof above is analytic and uses A70's published-to-repo author-level theorem as a dependency; tests are not a proof over all sizes. Push-only CI on ci/agent23; no success claim before a matched run completes. Independent review of the new endpoint restoration mechanism and scoped novelty remain pending.
