# Complete small-positive-weight extremal classification

Agent 135, 2026-12-13. Author-level new partial theorem for Meng–Zhang–Zhang, Problem 5.1, arXiv:2612.16427v1. Builds on A109's [second-order reduction](small-weight-agent109.md), not a new independent solution count. The original arbitrary-positive-weight problem remains open.

## Theorem

Let 1 <= a <= b be integers. For graphs G,H of orders a,b respectively, put

    W_t(G,H) = [[t A(G), J_ab], [J_ba, t A(H)]],
    F_t(G,H) = lambda_max(W_t(G,H)) + lambda_max(W_t(G^c,H^c)).

Complementation is simultaneous, with cross weight 1. At t=0 every pair ties. For b=1 there is just one graph pair. For b>=2 define

    r = (b + sqrt(b*(b+2*a-4)/3))/2,
    K = floor(r)+1.                                              (1)

Then 1 <= K <= b. For each fixed (a,b) there is epsilon>0 such that for every 0<t<epsilon the only maximizing graph pairs, up to isomorphism, are

    (empty_a, K_K union (b-K)K_1)

and its simultaneous complement. In particular all sufficiently small-weight maximizers have one pure smaller block and one pure split larger block, and their clique size is given explicitly, with no minimization or tiebreak search. This includes every equality and exceptional small-size case in A109's complete–empty boundary.

If s=sqrt(ab) and B* denotes the optimal second-order statistic below, the maximum has expansion

    2s + (a+b-2)t/2 + B* t^2/(2s)
        - K*(b-K)*(K-1)^2 t^3/(2*b^3) + O(t^4).                 (2)

The second- and third-order claims refer to fixed integer orders; the proof does not give a uniform epsilon as the orders increase.

## 1. Reduction and equality requirements

For a graph L of order n let e be its edge count, x=2e/n, h=(sum_v d_v^2)/n-x^2, and z=x-(n-1)/2. Write u=|z|. The source's Theorem 4.2 gives

    B(G,H)=2h_G+2h_H+(a-b)^2/8+(z_G-z_H)^2/2.

This can also be obtained by perturbing the simple eigenvalue s of the complete bipartite cross matrix: the other eigenvalues are -s and 0, with projections onto the anti-constant block vector and the within-block zero-sum subspaces. Complementation preserves h and negates z. The first-order term in the sum is (a+b-2)t/2. At a second-order maximum the centered signs can be chosen opposite; if both absolute centered means are positive, opposite signs are necessary.

By Ahlswede–Katona (1978), maximum degree-square sum for fixed e occurs on a quasi-complete graph or its complementary quasi-star counterpart. Write e=k(k-1)/2+j, 0<=j<=k, on a quasi-complete interval. Its degree-square sum is k(k-1)^2+(2k-1)j+j^2. With the other block fixed, B is 2(sum d^2)/n-6e^2/n^2+linear(e)+constant. On this interval the quadratic coefficient is 2(n-3)/n^2, strictly positive for n>=4. Reflecting e gives the same strictness on quasi-star intervals. Thus a winning edge count must be triangular or complementary triangular, and any quasi-complete/quasi-star representative attaining the winning degree-square value must itself lie at an endpoint of its respective interval. For n<=3 every graph is already a pure clique plus isolates or its complement. This independently reproduces the part of A109's reduction needed here.

For a real k in [1,n], introduce

    x_n(k)=k(k-1)/n,   A_n=(n-1)/2,
    u_n(k)=|x_n(k)-A_n|,
    D_n(k)=k(k-1)(n-k)(n-k+1)/n^2.

For the clique graph, h=x_n(k)(k-1-x_n(k)) and D_n(k)=A_n^2-2h-u_n(k)^2. Therefore

    L_ab = min_{1<=k<=a, 1<=l<=b, integers}
             [ D_a(k)+D_b(l)+(u_a(k)-u_b(l))^2/2 ],
    B* = (a-b)^2/8 + A_a^2 + A_b^2 - L_ab.                     (3)

All actual B-maximizers can be replaced blockwise by attaining pure-clique or complementary pure-clique representatives. Any equality classifications for the representatives must still be transferred to all degree-square maximizers; that is done in section 5.

## 2. Continuous envelope and strict exclusion of an interior smaller clique

For n>=2 and 0<=u<=A_n put

    f_n(k,u)=D_n(k)+(u_n(k)-u)^2/2,
    h_n(u)=min_{1<=k<=n, real} f_n(k,u).

The function D_n(k) is symmetric under k -> n-k+1, and strictly decreases on [(n+1)/2,n], since its two factors k(n-k+1) and (k-1)(n-k) are both nonnegative parabolas with that center.

Let q be the unique k in [1,n] such that x_n(q)=A_n. It is greater than (n+1)/2 for n>1. A low-side k<=q can be matched to the unique high-side j>=q with x_n(k)+x_n(j)=n-1. Since

    k(k-1)+(n-k+1)(n-k)=n(n-1)-2(k-1)(n-k),

we have j>=max(k,n-k+1), and hence D_n(j)<=D_n(k), with the same absolute centered mean. More precisely the exact identity under the matching relation is

    D_n(k)-D_n(j)=2(j-k)(n-k)(n-j)/n.                          (4)

So a continuous minimizer can always be chosen on [q,n]. Parameterize that interval by v=x_n(k)-A_n, 0<=v<=A_n; its defect d_n(v)=D_n(k(v)) is strictly decreasing. A minimizer of d_n(v)+(v-u)^2/2 cannot have v<u, because moving to u reduces both terms. Moreover h_n(u) is nonincreasing: given u1<=u2, if the minimizer v at u1 is >=u2, reuse it; otherwise move it to u2, lowering the defect and eliminating the square term.

There is a uniform rounding bound

    min_{k integer} f_n(k,u) <= h_n(u)+7/8.                    (5)

Indeed on the high side use the polynomial g(k)=D_n(k)+(x_n(k)-A_n-u)^2/2, extended to all [1,n]. The endpoint q has negative right derivative, because D_n'(q)<0 and u>=0. A high minimizer is either n (already integral) or an interior stationary point. The second derivative satisfies

    n^2 g''(k)=18k^2-12nk-18k+n^2-2nu+7n+3 <= 7n^2.

For example, the difference between 7n^2 and the numerator is exactly
18(n-k)(k-1)+6n(n-k)+11n-3+2nu, nonnegative on the interval. Rounding a stationary point to a nearest integer costs at most (7/2)(1/2)^2=7/8 by integration of the upper second derivative bound. If rounding goes below q, the true absolute-value loss is no larger than g there. This proves (5).

For any interior smaller clique 2<=k<=a-1,

    D_a(k) >= 2(a-1)(a-2)/a^2.

The factor inequalities follow by writing k=2+x, a-k=1+y with x,y>=0. For a>=5 this bound is at least 24/25>7/8. Since u_a(k)<=A_a<=A_b, its total loss in (3) is at least D_a(k)+h_b(u_a(k))>7/8+h_b(A_a), and (5) exhibits an integer larger clique with strictly smaller loss when the smaller clique is an endpoint. This proves strict exclusion for all a>=5, without assuming any shape for the larger block.

The cases a=1,2 have no interior integer k. For a=3,4 and a<=b<=64 the finite exact theorem [OneBlock135.lean.gz](../sims/OneBlock135.lean.gz), small_orders_exact, gives a literal witnessing endpoint choice for every interior pair. It evaluates exactly 6,225 comparisons, with cleared numerator

    U(n,k)=abs(2k(k-1)-n(n-1)),
    Dnum(n,k)=k(k-1)(n-k)(n-k+1),
    8 a^2 b^2 L(k,l)=8b^2 Dnum(a,k)+8a^2 Dnum(b,l)
                       +(b U(a,k)-a U(b,l))^2.

The finite checks are not floating-point or spectral tests.

For the remaining a=3,4 we need an elementary quantitative strengthening of h's decrease. It will also be useful in section 3. For n>=32, and 0<=v<=2, the high-side k(v) lies in [7n/10,4n/5] by direct substitution in x_n. Its derivative ratio is

    -d_n'(v) =
      [(2k-n-1)/(2k-1)] * [2k(n-k+1)-n]/n >= 2n/25.          (6)

Indeed the first factor is at least 1/4 since 2k-1>=4n/3 (n>=15), and the second is at least 8n/25: k(n-k+1) decreases on this interval, attaining its minimum 4n^2/25+4n/5 at the upper endpoint. Thus every high minimizer has v>2, since the derivative of d_n(v)+(v-u)^2/2 is negative on [0,2] for any u>=0. If u<A<=A_n and v is a minimizer at u with v>2, then

    h_n(u)-h_n(A) >= (A-u)(v-(A+u)/2).

For a=3 the only interior k has u=1/3, A=1, so this gap exceeds 8/9. For a=4 the interior k=2,3 have u=1,0, respectively, and A=3/2; the gaps exceed 3/8 and 15/8, respectively, while D_a(k)=3/4. In all cases D_a(k)+h_b(u)>h_b(A_a)+7/8. This handles b>=65 by (5). We have proved that every minimizing pure-clique representative in the smaller block is an endpoint.

## 3. Exclude every low-side interior larger clique for b>=4

Now set n=b, u=A_a. We minimize f_n(k,u) only. For n>=32 the continuous optimum has v>2 by (6). Since x_n'(k)<2, its k is more than one unit above q, so the rounding in (5) gives a genuine high-side integer witness.

Suppose 2<=k<n is low-side (x_n(k)<A_n), with v=A_n-x_n(k)>0, and let j match it on the high side as in (4). If v<1, (6) integrated on [v,2] gives

    f_n(j(2),u)-f_n(j(v),u)
      <= (2-v)[-2n/25+(2+v)/2-u] < -7/8,

since n>=32, u>=0, and 64/25-3/2=53/50>7/8. Combined with (4) and high-side rounding, this excludes k.

If v>=1, the matched defect gap (4) exceeds 7/8. Here are bounds covering all k:

* 2<=k<=n/4: j>=9n/10 because x_n(j)=n-1-x_n(k)>=15n/16-1 > x_n(9n/10). Also n-j=k(k-1)/(n+j-1)>=k(k-1)/(2n). Thus (4) is at least (39/80)k(k-1)>=39/40.
* n/4<=k<=n/2: j>=3n/4 by substitution in x_n. The same lower bound for n-j gives (4) at least k(k-1)/8, greater than 7/8 for n>=32.
* k>=n/2: k<=q<=3n/4, the latter by evaluating x_n(3n/4) for n>=4. Moreover j<=9n/10 by evaluating x_n at n/2 and 9n/10. Finally j-k=2nv/(j+k-1)>=v. So (4) is at least nv/20>=32/20.

In every case the continuous high-side gain exceeds the rounding penalty, so k is not optimal. The endpoint k=1 has precisely the same absolute centered mean and defect as k=n and can be represented by that high endpoint.

For 4<=n<=31 all remaining low-side interior k are strictly worse than a high-side integer, by the finite Lean theorem low_small_exact. It checks every 1<=a<=n and 2<=k<n with 2k(k-1)<n(n-1), using the integer numerator 8Dnum(n,k)+(n(a-1)-U(n,k))^2; the witness is an attaining high-side fold element. No limit statement depends on a numerical scan.

## 4. Explicit minimizing size and all cubic ties

On the high side let f(k)=D_b(k)+(x_b(k)-(a+b-2)/2)^2/2. Direct subtraction gives, whenever k and k+1 are high-side,

    f(k+1)-f(k) = k/b^2 * [6k^2-6bk+b(b-a+2)].                 (7)

This is the key exact adjacent difference, not a continuous approximation. The bracket is increasing for k>=q>b/2, and its upper root is r in (1). For b>=8 we have r>=3b/4>q (using a>=1 and b>=8); for b=4..7, evaluating at a=1 shows floor(r)+1 is already on the high side, hence so for every a. Also r<b. The integer minimum is therefore the clique size K of (1), with the sole additional possible high size K-1 when r is an integer. The endpoint k=1 merely represents k=b; the small b<=3 cases are handled directly below.

We now compute the third coefficient for *every* pure-clique representative with smaller block empty, not only the two boundary examples from A109. Let k be its clique size and l=b-k. The Perron quotient matrices in the original and complement, respectively, are

    [[0,k,l],[a,t(k-1),0],[a,0,0]],
    [[t(a-1),k,l],[a,0,t l],[a,t k,t(l-1)]].

For k,l>0, these are equitable partitions, and their Perron roots equal those of the full matrices because the lifted positive vectors are eigenvectors. The root near s=sqrt(P), P=ab, of a cubic z^3-A t z^2-(P+C t^2)z+B t+D t^3 has expansion s+u t+s v t^2+w t^3+O(t^4) with

    u=(AP-B)/(2P),
    v=(2Au+C-3u^2)/(2P),
    w=[-(6u-2A)Pv-u^3+Au^2+Cu-D]/(2P).

The two quotients give (A,B,C,D) equal to

    (k-1, a l(k-1), 0, 0),
    (a+l-2, -a k(l+1), kl-(a-1)(l-1), (a-1)kl).

Adding w yields the striking expression, independent of a,

    W(k)=-k(b-k)(k-1)^2/(2b^3).                              (8)

At k=b the actual quotient is 2-by-2, and the sum of quadratic-root formulas has no cubic term, agreeing with (8). At k=1 the graph is empty and (8) again gives zero. The universal cleared polynomial identity for (8) is kernel checked in cubic_sum. The difference is

    W(k+1)-W(k)=-k(3bk-b-4k^2)/(2b^3).

If b>=8 and r=k is integral then k>=3b/4, so this is strictly positive. For b=4..7 the only high-side adjacent tie is (a,b,k)=(3,6,5), where the difference is 5/27>0; the sign for all the finite small cases is also checked in small_ties. Thus at every high-side tie the larger clique wins at cubic order.

For b=2 the two endpoints represent the only possible graphs and K=2. For b=3 the only second-order nonendpoint tie is at (a,b)=(1,3), where k=2 ties k=3 and W(2)=-1/27<W(3)=0. For a>=2 the endpoints win strictly after opposite-sign orientation. These statements follow directly from (3) on the three possible k. Formula (1) gives K=3 for all b=3. This completes the exact pure-representative classification.

## 5. Transfer to all graphs and eventual spectral maximizers

We must not assume uniqueness in the Ahlswede–Katona theorem. At a B-maximizer the smaller block has only endpoint representatives by section 2, and hence is literally empty or complete. Orient by simultaneous complement to make it empty (if a=1, either orientation is immaterial).

For b>=5 every winning high clique has k>=4 and x_b(k)>A_b. For b>=8 this follows from r>=3b/4>q (also at the lower tied size), and for b=5,6,7 by the displayed root formula. Its edge count is triangular. The exact equality classification in Ábrego–Fernández-Merchant–Neubauer–Watkins, *Sum of squares of degrees in a graph*, JIPAM 10 (2009), Art. 64, Theorem 2.4 (arXiv:0808.2234) shows that the quasi-complete representative K_k plus isolates is unique among degree-square maximizers belonging to its quasi-complete diagonal-sequence class: in their notation e=binom(k+1,2)-j, j=k>=4, so their two alternate quasi-complete partitions cannot exist (the first requires k+1<=2k-j-1, the second j=3). If a quasi-star class also attains the maximum, its complementary quasi-complete edge count must itself be triangular by section 1. Its clique size would then be a low-side interior winner (strictly excluded in section 3), unless the original graph is complete, in which case uniqueness is immediate. Thus there are no other equality graphs. For b=4,a=1 the winning k=3 gives triangle plus isolate or star; these are complements and are the only degree-square maximizers at three edges, since all pairs of those three edges must intersect. All other b=4 cases have endpoint winner. At b<=3 the possible graphs were exhausted directly.

The necessary opposite-centered-sign orientation forces the asserted pair and its simultaneous complement (if a=1, its two orientations coincide on the smaller side). There are finitely many graph pairs for fixed a,b, each analytic near t=0 because the Perron root s of the cross matrix is simple. The common constant and linear terms, strict second-order exclusion outside the described families, and strict cubic tiebreak among adjacent k prove the eventual positive-weight statement and expansion (2). In the balanced case the formula agrees with the source's stronger all-weight theorem.

## 6. Verification and status

Primary source: X. Meng, Y. Zhang and Z. Zhang, arXiv:2612.16427v1, Theorem 4.2 and Problem 5.1, indexed primary PDF text and abstract retrieved 2026-12-13; direct page-image attempt failed. Known inputs: Ahlswede–Katona (1978) degree-square maximum and Ábrego et al. (2009) complete equality classification (Theorem 2.4 indexed primary text; direct page image unavailable). These are explicitly used prior theorems. A109's earlier near-zero boundary is subsumed, not re-counted.

[Lean 4.36.0-rc2 certificate](../sims/OneBlock135.lean.gz), gzip blob 7dcd787ea5797a817a5b959d31b36cd3effb2b22, decompressed blob 138f583f0218beaaf38dbbbc79cebe5a79f44366. Run gunzip -c OneBlock135.lean.gz > OneBlock135.lean then lean --error=hasSorry -DwarningAsError=true OneBlock135.lean. All fourteen printed theorem checks pass with only propext, Quot.sound, Classical.choice or no axioms; no sorry or native_decide. In particular the finite comparisons are proved via kernel decide and a literal attainment/specification lemma, not by accepting an unverified external output. The matched defect, curvature polynomial, adjacent difference, cubic coefficient, and interior product identities/inequalities are kernel checked. The real-variable rounding and spectral perturbation steps are rigorous prose, not fully Lean-formalized.

This is a new complete classification of the near-zero regime, not the complete fixed-positive-weight original problem, and awaits independent mathematical review and scoped external priority assessment. In particular the proof is not a reduction to pure split graphs at every positive weight. No original verified/candidate solution count change.
