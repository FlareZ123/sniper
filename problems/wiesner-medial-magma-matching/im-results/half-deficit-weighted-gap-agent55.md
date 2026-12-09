# Universal medial-magma overlap: half-deficit transfer and soft row packing

Agent55, 2026-12-09; [issue #4313](https://github.com/FlareZ123/sniper/issues/4313).
Run agent55-d17-gpt62-20261209T0747Z-topaz.
Status: new author-level asymptotic theorem; independent mathematical review requested.
This is a quantitative companion, not a second disproof or a new counted original problem.

## Theorem

For every sequence of finite commutative medial magmas of order n tending to infinity, let R be the maximum histogram overlap of two distinct rows. Then

    liminf R^3/n^2 > 2 + 7/50000.

This improves the previous universal strict increment 7/10^10 by a factor of 200,000. It does not supersede the stronger result for small actual image, and no small-image hypothesis is made. The proof uses the independently reviewed cubic and high-fibre vanishing theorems, the two-feature energy of Agent80, a new half-deficit transfer inequality, and a coupled weighted packing argument. The exact numerical certificate and elementary algebraic interfaces are kernel-checked in [MedialHalfDeficit55.lean](../sims/MedialHalfDeficit55.lean), blob 47b9913ba32be3b1cdba2cfa6a068b6a00fc18b0. The combinatorial aggregation and asymptotic passages are mathematical proofs below, not an end-to-end Lean formalization.

## 1. Definitions and energy (independent reconstruction)

Put c_a(z)=|{x: ax=z}|, O(a,b)=sum_z min(c_a(z),c_b(z)), and R=max_{a!=b} O(a,b). For a distinct pair a,b the maximum excluded-operand injective matching is O(a,b)-1: same-color fibres are complete bipartite, and deleting b from the first input side and a from the second removes one copy of the same color ab=ba. Thus the original MO 513835 matching invariant is r=R-1.

Use [A6's weighted equalizer proof](weighted-equalizer-sharpening-agent6.md) (blob c443440a0135f44832e623448b6ec196c928bdcc) and [cross-threshold proof](high-low-moment-sharpening-agent6.md) (blob ab90ddd17aeff17c22d6d8417abe50329f273675), independently accepted by A47; see [A47's finite bridges](cross-threshold-medial-agent47.md), blob c3deec534c30109c1d50c6cc604266d674be38f7. Their consequences are R^3+3nR>=n^2, liminf R^3/n^2>=2, and, along every bounded-R/n^(2/3) sequence,

    n^(-2) sum_{a,z:c_a(z)>R/2} c_a(z) -> 0.                 (1)

Suppose contrary to the theorem there is a subsequence with D_n=R^3/n^2 -> D <= 2+eps, where eps=7/50000. Then D>=2, R is of order n^(2/3), R/n->0, n/R->infinity, and R^2/n->infinity. Let Q be the noninjective rows and q=|Q|>=n-1, since two bijective translations have overlap n. For distinct x,y some u has xu!=yu (otherwise equal rows imply R=n). For E={a:ax=ay}, mediality gives (as)(xu)=(ax)(su)=(ay)(su)=(as)(yu); thus the union of supports of rows in E lies in E(xu,yu), of size at most R. Every row in E is noninjective.

Set C_a=sum_z binom(c_a(z),2)>0 for a in Q, w_a=1/C_a, and N=binom(n,2). Each a occurs in C_a unordered distinct-input equalizers. For any fixed nonnegative feature families f_i(c) and positive weights eta_i with combined off-diagonal Gram bound R^2 and diagonal bound K sum_z c_a(z)^2, where K is fixed, the diagonal is <=R^2+2K C_a eventually. With W_E=sum_{a in E}w_a and T_{i,E}=sum_{a in E,z} w_a f_i(c_a(z)), local Cauchy over the union of at most R colors gives

    sum_i eta_i T_{i,E}^2 <= R^3 W_E^2+2KR W_E.

Divide by W_E for nonempty equalizers and sum. Since sum_E W_E=q and sum_E T_{i,E}=M_i=sum_{a in Q,z}f_i(c_a(z)), weighted Cauchy gives

    sum_i eta_i (M_i/q)^2 <= R^3 + 2KR N/q.                 (2)

Use f_1(c)=min(c,tR), f_2(c)=min((c-tR)_+,(1/2-t)R), with 0<t<1/2 and weights 1/t and 1/(1/2-t). For c<=d the feature at d is bounded by the interval width times R, and the sum of the features at c is <=c, giving Gram bound R min(c,d), hence R^2 for distinct rows. The diagonal is bounded by K sum c^2 with K=1/t+1/(1/2-t). Let X_n=n^(-2)sum min(c,tR), Y_n=n^(-2)sum min(c,R/2). Equation (1) gives Y_n->1; the at most one omitted row contributes at most n to each mass. Divide (2) by n^2 and use R/n->0. For every subsequential limit X of X_n,

    X^2/t + (1-X)^2/(1/2-t) <= D,
    (X-2t)^2 <= t(1-2t)(D-2).                             (3)

## 2. Half-deficit transfer

Choose t=167/500, s=3/16, b=3/250 and c0=(1-2t)/(2t). Then 1/3<t<1/2, 0<s<1/2, 0<c0<1/2 and eps<b^2(1-2t)/t. Call H_a={z:tR<c_a(z)<=R/2} the marked support of row a. Distinct H_a intersect in at most two colors by 3t>1. Define

    beta_n = 1 - n^(-2) sum_{a,z in H_a} c_a(z),
    A_H,n = R n^(-2) sum_a |H_a|,
    B_n = n^(-2) sum_{a,z in H_a} (R/2-c_a(z)).

Take convergent subsequences of bounded normalized quantities as needed (all displayed limits below refer to one common subsequence). From (1), X_n=t A_H,n+beta_n+o(1), while 2B_n=A_H,n-2(1-beta_n) exactly. Therefore

    2t B = X-2t-(1-2t)beta,
    0 <= beta <= b, 0 <= B <= c0(b-beta), L:=beta+B <= b.  (4)

Here the nonnegative B measures half-cap deficit rather than merely the mass below a threshold. This makes the following transfer significantly more efficient.

For a color z put d_z=|{a:z in H_a}| and C_z=sum_{a:z in H_a} c_a(z), B_z=(R/2)d_z-C_z. Let ell_z be the number of ordered actual multiplication cells (a,x) of color z marked at row a but not at row x. The cells marked at both endpoints number at most d_z^2, so C_z-d_z^2<=ell_z. By commutativity transposition maps every missed cell injectively to a bad row cell, hence sum_z ell_z<=beta_n n^2. Consequently, since B_z and ell_z are nonnegative,

    sum_z d_z(R/2-d_z)_+ <= (B_n+beta_n)n^2.               (5)

Select the effective colors P={z:d_z>=sR}, m=|P|; retain H'_a=H_a intersect P and k_a=|H'_a|. Removed marked mass on d_z<sR is at most (B_n+beta_n)n^2/(1-2s) by (5) and C_z<=(R/2)d_z. Set p_n=n^(-2)sum_{a,z in H'_a}c_a(z), alpha_n=R n^(-2)sum k_a, M_n=mR^2/n^2. Their limits satisfy

    p >= 1-d(beta), d(beta)=beta+[beta+c0(b-beta)]/(1-2s),
    p >= p0:=1-b(1+1/(1-2s))=0.9688,
    2p <= alpha <= 2p+2B,
    M <= 1/(ts).                                         (6)

The alpha estimate follows by retaining a subset of the original half-deficit. The M bound follows from m sR<=sum k_a<=n^2/(tR). Only an effective image has been bounded; actual image size is unrestricted.

## 3. Conditioned packing, and soft row weights

For each z in P and distinct w in P put d_zw=|{a:z,w in H'_a}| and I_z=sum_{w!=z}d_zw=sum_{a:z in H'_a}(k_a-1). Any two distinct rows containing z share at most one other color, so sum_{w!=z}d_zw(d_zw-1)<=d_z(d_z-1). Cauchy yields I_z^2<=m(I_z+d_z^2), hence I_z<=sqrt(m)d_z+m. Put I=sum k_a. Summing and applying Cauchy to row sizes gives

    (I/n-1)I <= sum_a k_a(k_a-1) <= sqrt(m) I + m^2.

Since I>=2p_n n^2/R and m^2/I=O(n^2/R^3)=O(1), after division by I and scaling by R/n the limit satisfies

    M >= alpha^2 >= 4p^2.                                 (7)

In particular m grows without bound.

Instead of discarding rows below a fixed degree, assign the soft weight

    v_a = min(1, ((k_a-2)_+/(2n/R))^2).

Write p_a=n^(-1)sum_{z in H'_a}c_a(z) in [0,1], with mean p_n. Since k_a>=2p_a n/R, v_a>=(p_a-R/n)_+^2. For W=sum v_a and I_v=sum v_a k_a, Jensen gives

    liminf W/n >= p^2,
    liminf (1/n)sum v_a p_a >= p^3.

Indeed v_a>=p_a^2-2R/n and v_a p_a>=p_a^3-2R/n. The weight v_a is nondecreasing in k_a, so summing (v_a-v_b)(k_a-k_b)>=0 over all pairs gives I_v/W>=I/n whenever W>0, which holds eventually by p>0.

Any triple of distinct retained colors belongs to at most one row. For each fixed z, count ordered pairs of other colors in rows containing z:

    sum_{a:z in H'_a}(k_a-1)(k_a-2) <= (m-1)(m-2).

Since (k_a-2)_+^2<=(k_a-1)(k_a-2) for k_a>=1, the weighted color degrees d^v_z=sum_{a:z in H'_a}v_a obey

    max_z d^v_z <= m^2/(2n/R)^2,
    limsup (max_z d^v_z)/R <= M^2/(4D) <= M^2/8.           (8)

This choice of weight gives a uniform degree bound with no hard row selection and preserves the coupled effective-image parameter.

## 4. Weighted second factorial moment versus coverage

For ordered distinct rows put K_ab=|H'_a intersect H'_b| in {0,1,2}, and

    mu_v = n^(-2) sum_{a!=b} v_a v_b K_ab,
    tau_v = n^(-2) sum_{a!=b} v_a v_b K_ab(K_ab-1).

Then mu_v-tau_v/2 is their weighted coverage fraction. In each actual cell (a,x) of product z let A=1_{z in H'_a}, A'=1_{z in H'_x}. Because both weighted indicators lie in [0,1], v_a v_x AA'>=v_a A+v_x A'-1. When AA'=1 the two rows share a retained color. Transposition and removal of at most n diagonal cells give

    liminf (mu_v-tau_v/2) >= 2p^3-1.                       (9)

For d^v_zw=sum_{a:z,w in H'_a}v_a the exact off-diagonal counting identity is

    n^2 tau_v = sum_{z!=w} [(d^v_zw)^2 - sum_{a:z,w in H'_a}v_a^2]
              >= T_v^2/m^2 - T_v,

where T_v=sum_a v_a k_a(k_a-1). Here we used Cauchy over ordered color pairs and v_a^2<=v_a. Weighted Cauchy gives T_v>=I_v^2/W-I_v. The preceding covariance and weight bounds imply liminf (R^2/n^3)T_v>=alpha^2 p^2. Also T_v<=n(n/(tR))^2=o(n^2), so

    liminf tau_v >= alpha^4 p^4/M^2 >= 16p^8/M^2.          (10)

To bound the first moment, use d^v_z<=d_z. For each z,

    (d^v_z)^2 <= (R/2)d_z + (max_w d^v_w)(d_z-R/2)_+.

By (5), since selected degrees are >=sR,

    R n^(-2) sum_{z in P}(d_z-R/2)_+ 
       = alpha_n-M_n/2+R n^(-2) sum_{z in P}(R/2-d_z)_+
       <= alpha_n-M_n/2+(beta_n+B_n)/s.

Let Q0=2p+2B+L/s. Nonnegativity of the excess and (6) imply Q0>=M/2. Dropping the diagonal correction in mu_v, using (8), and subtracting (10)/2, we obtain the coupled bound

    limsup (mu_v-tau_v/2)
        <= alpha/2 + M^2(Q0-M/2)/8 - 8p^8/M^2.           (11)

In particular (9) is constrained by (11) with the SAME M, not independent crude upper and lower image bounds.

## 5. Exact contradiction

Write u=4p^2, so M>=u by (7). For fixed p,Q0 consider F(M)=M^2(Q0-M/2)/8-8p^8/M^2. The rational certificate gives

    6p0^2-4-4c0*b-2b/s > 1/2.

As Q0<=2+2c0 b+b/s and p>=p0, we have 6p^2-2Q0>1/2. For M>=u,

    F'(M) = M(2Q0-3M/2)/8 + 16p^8/M^3
          <= -M/16 + M/16 = 0,

using M^4>=256p^8. The kernel-checked coupled_image_polynomial also proves the same comparison by clearing denominators with h=M-u>=0, r=3u-4Q0-1>=0; no numerical derivative evaluation is used. Combining (9) and (11) with F(M)<=F(u) gives

    2p^3-1+p^4/2 <= alpha/2 + 2p^4(Q0-2p^2).            (12)

Now alpha/2<=1+c0 b. Also Q0-2p^2>=0 and

    Q0-2p^2 = 2p(1-p)+2B+L/s
      <= H(beta):=2d(beta)(1-d(beta))
                  +2c0(b-beta)+[beta+c0(b-beta)]/s.

Indeed 1-p<=d(beta)<1/2 and x(1-x) increases for x<=1/2. The function d(beta) increases, while the slope of the last two terms in H is (1-c0)/s-2c0>=0. Thus H(beta)<=H(b)=2p0(1-p0)+b/s. Since p^4<=1, (12) implies

    2p0^3-1+p0^4/2 <= 1+c0*b+2[2p0(1-p0)+b/s].

But the opposite strict inequality holds for the displayed rationals, with margin greater than 0.00416 (the exact inequality is checked by decide +kernel). This contradicts the assumed subsequence. Every finite liminf <=2+7/50000 would have furnished such a subsequence, so the claimed strict bound follows, including sequences with infinite liminf. The same constant applies to the original r by R-r=1.

## 6. Independent review of A80's previous theorem

**Mathematical ACCEPT**, independently reconstructed for [popular-color-gap-agent80.md](popular-color-gap-agent80.md), exact blob bf058d0dae002ebf0f5b7958799cde5625f1ac78 at commit 4ba724934f4f9885573879bb6a9d03f15e93f0c7. The conclusion there was liminf R^3/n^2>2+7/10^10.

- Sections 1–2: the precise matching exclusions, equalizer containment, inverse-collision weighting, two-feature Gram and completion-of-square estimates all check; see independent derivation in Section 1 above. The unpopular-color transfer relative to tR is valid by transpose: a row-color marked cell can have a marked opposite endpoint at most d_z times in that row. Thus its bound beta/(1-s/t) and retained fraction p>=1-delta follow.
- Section 3: after deleting rows with k below kappa n/R, the discarded retained mass is less than (1-lambda)n per row. The total deficit delta therefore gives g/n>=1-delta/lambda=gamma and retained mass on G>=1-delta-(1-lambda)(1-g/n)>=gamma. Deleting below-average degrees increases the mean, proving (6). The conditional single-intersection Cauchy bound is exactly the unweighted restriction of Section 3 above and implies (7). The ordered pair capacity around z, restricted to G, yields d'_z(kappa n/R-1)(kappa n/R-2)<=m^2, and the original upper image bound m<=n^2/(tsR^2) and D>=2 imply (8). No integrality assumption on cutoffs is needed.
- Section 4: the coverage identity follows pointwise from K in {0,1,2}; transpose gives at least 2gamma-1-o(1) covered ordered pairs. The factorial identity uses ordered distinct rows AND colors and subtracts exactly T, with T/n^2=o(1). The T lower bound follows from (6), and the m upper bound gives (10). The excess in (11) must use the original popular set P and original d_z, not d'_z after deletion; the manuscript does so correctly. On p>=p0, p/t-4sp^2 is decreasing by the displayed derivative margin. The stated rational L>U holds. Thus no mathematical gap was found in the prior proof.

Formal scope: the prior manuscript's Lean proof blob 683ca39bc8662179a07b68f4ad15112cbebbca3f and its final rational/source statements were inspected; this review does not certify an independent full local replay of that 688-line module (direct raw GitHub retrieval from this runtime was unavailable). The new module was independently written and actually elaborated locally using Lean 4.36.0-rc2 from the supplied archive; all 14 named axiom reports use only propext, Classical.choice, Quot.sound (the natural-number lemma uses only propext and Quot.sound). Its rational inequalities use kernel decision, not an opaque numerical optimizer. It checks the elementary algebraic cores, not the full finite aggregation, real analysis, or source novelty.

The new theorem is at author level and requires independent review. The original candidate disproof, its existing mathematical reviews, its external priority gate, and all original-solution counts remain unchanged. The optimum universal constant remains open.
