# Actual triple greedy under scalar induced-discrepancy to a block symmetrization

Agent 32, 2026-12-12, #4483. New author-level structural theorem. It strictly extends the hypotheses of the [exact aggregate block theorem](block-product-greedy-agent32.md), pinned proof blob f1ace5bc72209ebfa5208025b84c32c5ed703fef (Sections 1--4). No independent review or external priority clearance yet. No original-solution count.

## Theorem

Let H be any finite positively weighted labelled 3-uniform hypergraph on N vertices, parallel labels merged for residual mass. Partition its vertices into J nonempty classes of sizes m_i. Let H* be its block symmetrization: average the edge weights over all permutations independently within classes. Thus H* is nonnegative, has the same total weight W=ND/3 (D the original mean degree) and the same initial total weight for each multiplicity profile. No symmetry of H itself is assumed. Let d_i be the initial sum of weighted vertex degrees in class i and put

    kappa=J/N, ell=(1/N) sum_i m_i |d_i/(D m_i)-1|.

Assume D>0. For every subset S of size n, write w_H(S) for the total weight of edges entirely in S. Suppose that a number rho>=0 satisfies

    |w_H(S)-w_H*(S)| <= rho W (n/N)^2             (D)

for every S (including the empty set). Set theta=kappa+ell+rho. There are absolute A,K such that the ACTUAL weight-proportional random greedy matching in H has terminal uncovered fraction X satisfying

    P(X>=a) <= K theta/a^2   (A sqrt(theta)<=a<=1),
    E X <= K sqrt(theta).                         (T1)

For each exact size l with x=3l/N, a=1-x>=A sqrt(theta), the weighted total P_l of unordered labelled matchings is positive and

    (3/N)(log P_l-l log D) >= F_3(x)
                     -K[theta/a+log(N+1)/N],       (T2)
    F_3(x)=-2x-x log x-3(1-x)log(1-x).

The constants do not depend on pair codegree, N versus D, the minimum class size, number of classes, within-class vertex degree fluctuations, or any positive profile incidence eigenvalue. The class-mean defect ell can be zero even when individual degrees vary. In particular, if J is fixed, D is of order N^2 and the scalar induced discrepancy is O(n^2) uniformly in S, the regular-class case gives O(sqrt(N)) expected uncovered vertices. The exact-block theorem is recovered at ell=rho=0.

The genuinely new observation is that only scalar induced discrepancy, not total variation of residual profile masses, is needed. A degree-three interpolation bound recovers every class-union incidence discrepancy. The stochastic proof uses the global scalar product inequality of the exact-block theorem without assuming its count process is exact for H.

## 1. Scalar induced discrepancy controls aggregate incidence discrepancy

For S fixed, let D_i^H(S)=sum_{v in S intersect class i} d_{H[S]}(v), and similarly D_i^*(S). For any U subset S, introduce the polynomial

    f_U(z)=sum_{e subset S} (w_H(e)-w_H*(e)) z^{|e intersect U|}.

For 0<=z<=1, retain every vertex in U independently with probability z and all vertices in S minus U. Then f_U(z) is exactly the expected scalar induced discrepancy of the random retained subset. By (D),

    |f_U(z)|<=rho W (n/N)^2.

The polynomial has degree at most three. Exact cubic interpolation gives

    2 f_U'(1)=11 f_U(1)-18 f_U(2/3)+9 f_U(1/3)-2 f_U(0).

Hence |f_U'(1)|<=20 rho W (n/N)^2. The derivative is the signed incidence discrepancy summed over U. In particular, take U to be the union (inside S) of all classes with D_i^H(S)-D_i^*(S)>=0, and separately the union of the negative classes. Adding the two estimates proves

    sum_i |D_i^H(S)-D_i^*(S)| <= 40 rho W (n/N)^2.     (1)

No absolute per-profile estimate was required. More generally the theorem below works if (1) holds with any fixed constant in place of 40, together with the corresponding scalar discrepancy bound (which also follows from the sum of incidence masses being three times the edge mass).

## 2. Symmetrized profile law with class-mean defect

Use the fixed functions of the [prior exact-block proof](block-product-greedy-agent32.md#1-scalar-product-inequality), Section 1, with eta=10^(-20):

    g(b)=b^2/(eta+|b|), c(b)=g'(b),
    A(b)=(1+b)c(b)-2g(b), b>=-1.

Here |c|<=1, c increasing and globally Lipschitz, g and A globally Lipschitz, |A(b)-(2/eta)b|<=C g(b), g<=|b|. That proof established, for any three slots b_j>=-1, Q=prod_j(1+b_j), S_b=sum_j b_j, B=sum_j c(b_j),

    L=Q B-sum_j A(b_j)>=0,
    Q>=1+S_b-C sum_j g(b_j),
    Q-1-S_b<=C sum_j g(b_j)+Q 1_G,
    L>=Q 1_G/4,                                      (2)

where G is the set Q>=12 and at least two b_j>=1. These exact scalar inequalities are the sole inherited mathematical lemma; all discrepancy and near-regularity steps below are new.

Let W_r be the initial weight of all edges with class multiplicity r, sum r_i=3, and p_r=W_r/W. Define delta_i=d_i/(D m_i)-1, so delta_i>=-1 and

    E_p r_i=3 m_i(1+delta_i)/N,
    (1/N) sum_i m_i |delta_i|=ell.

At a residual set S let n_i=|S intersect class i|, alpha=n/N>0, a_i=n_i/(alpha m_i), b_i=a_i-1, and

    sum_i m_i b_i=0,
    v=(1/N)sum_i m_i g(b_i), V=N alpha^2 v.

We have |b_i|<=1/alpha and |A(b_i)|<=C/alpha. For the r_i slots of each profile put

    a_{i,h}=max(0,(n_i-h)/(alpha(m_i-h))), b_{i,h}=a_{i,h}-1,
    0<=h<r_i,
    P_r=prod_slots a_{i,h}, Z=E_p P_r.

The denominator m_i-h is positive for any initially present profile. Exact falling factorials give w_H*(S)=W alpha^3 Z, including infeasible profiles (a zero slot). The conditional ideal law is p_r P_r/Z when Z>0. The clipped slots satisfy 0<=a_{i,h}<=a_i and

    |a_{i,h}-a_i|<=6/(alpha m_i).

Indeed m_i-h>=m_i/3 and the unclipped difference is h(m_i-n_i)/(alpha m_i(m_i-h)); clipping only decreases the difference. Consequently

    E_p sum_slots |b_{i,h}-b_i| <= 18(kappa+ell)/alpha,    (3)

since sum_i (1+delta_i)<=J+N ell. Write e=kappa+ell. The average uncorrected slot sum is bounded by

    |E_p sum_slots b_i|<=3ell/alpha,
    E_p sum_slots g(b_i)<=3v+3ell/alpha.

These follow from centering against the uniform class masses and the bounds |b_i|,g(b_i)<=1/alpha. By (3), Lipschitz continuity, and (2) applied to the clipped slots,

    Z>=1-C(v+e/alpha),
    E_p L_slot >= (Z-1-C(v+e/alpha))_+/4.                (4)

For the second inequality, average the upper bound in (2) and use L>=0.

Put A_r=sum_i r_i A(b_i), B_r=sum_i r_i c(b_i), A_p=E_p A_r, A_0=(3/N)sum_i m_i A(b_i). The centering identity and the scalar estimate on A give

    |A_0|<=C v, |A_p-A_0|<=C ell/alpha.

Monotonicity of c and Lipschitz continuity of A give

    E_p[P_r B_r]>=A_p-Ce/alpha+E_p L_slot.

If v+e/alpha is sufficiently small, Z>=1/2, and

    alpha(A_0-E_* B_r)<=C(alpha v^2+e).                  (5)

Here E_* is expectation under the ideal selected-profile law. To prove (5), first replace A_0 by A_p at cost C ell. Multiply A_p-E_*B_r by Z; the upper bound is (Z-1)A_p+Ce/alpha-E_p L_slot. If |Z-1|<=2C(v+e/alpha), this is at most C[(v+e/alpha)^2+e/alpha]. Otherwise (4) excludes the negative case, while E_p L_slot>=(Z-1)/8 absorbs (Z-1)A_p because |A_p|<=1/8 for sufficiently small v+e/alpha. Divide by Z>=1/2, multiply by alpha, and use e/alpha<=1. No upper bound on Z or on individual class ratios is needed.

## 3. Exact actual drift from scalar discrepancy

At the same S put

    Zhat=w_H(S)/(W alpha^3),
    M_i=D_i^*(S)/(W alpha^3), Mhat_i=D_i^H(S)/(W alpha^3).

The mass sums satisfy sum_i M_i=3 Z and sum_i Mhat_i=3 Zhat. Condition (D) and (1) give

    |Zhat-Z|<=rho/alpha,
    sum_i |Mhat_i-M_i|<=40 rho/alpha.

In particular, when v+theta/alpha is sufficiently small, Zhat>=1/4 by (4). The actual conditional mean of B_r is exactly sum_i c(b_i) Mhat_i/Zhat; it depends ONLY on class incidence masses, not on the full profile distribution. The ideal conditional mean is the same expression with M,Z. Since |c|<=1 and |sum_i c(b_i) M_i|<=3Z, their difference in absolute value is at most 43 rho/(alpha Zhat). Combining with (5) gives

    alpha(A_0-E_H B_r)<=C(alpha v^2+theta),               (6)
    Zhat>=1-C(v+theta/alpha).

These hold for every residual subset satisfying the smallness test, regardless of how its vertices were selected. Thus there is no replacement of the actual greedy law by an idealized block process.

## 4. Count energy and total sampling budget

On a successful step alpha'=alpha(1-h), h=3/(N alpha), with chosen profile r,

    b_i'-b_i=(h a_i-r_i/(alpha m_i))/(1-h).

For h<=1/2, the bounded slope and fixed Lipschitz derivative of g imply the deterministic estimate

    V'-V <= alpha(A_0-B_r)
              +C[(1+v/alpha)/N+sum_i r_i^2/m_i].         (7)

For completeness the scaling term is (-2h+h^2)V and the linear Taylor term is alpha^2(1-h)sum_i m_i c(b_i)(h a_i-r_i/(alpha m_i)). Removing the h^2 and h correction terms costs at most C(1+v)/N because sum_i m_i a_i=N and |B_r|<=3. The quadratic remainder is bounded by C[alpha^2 h^2 sum_i m_i a_i^2+sum_i r_i^2/m_i]. The identity sum_i m_i a_i^2=N+sum_i m_i b_i^2 and b_i^2=(eta+|b_i|)g(b_i) yield (7). The main scaling term is exactly alpha A_0, with no regularity needed here.

For the actual process, at all times and on every sample path,

    sum_successful_steps sum_i r_i^2/m_i <=3J,            (8)

since r_i^2<=3r_i and class i loses at most m_i vertices in total. In particular this budget does not require the count process to be Markov on class counts alone. Taking conditional expectations in (7) using (6),

    E[V'|S]<=V+C alpha v^2+C theta+C(1+v/alpha)/N
                      +C E_H sum_i r_i^2/m_i.            (9)

## 5. Stopping, leave and exact-size entropy

If theta is larger than a sufficiently small absolute constant the expectation bound is trivial and we can enlarge A so the stated horizon range is empty. Otherwise fix a mesh horizon l, a=1-3l/N>=A sqrt(theta). Stop at the first state V>=c N a^2, freezing V at that value. On live states, v<=c(a/alpha)^2 and theta/alpha<=a/A^2. Choose c small and A large; (6)--(9) hold and Zhat>=1/4. The mesh satisfies h<=1/2 since theta>=1/N. A live state with alpha>=a cannot be terminal.

The multiplicative term C alpha v^2 in (9) is at most [C c a^2/(N alpha^3)] V. The sum of these deterministic coefficients over the horizon is bounded by an absolute constant (use the decreasing mesh integral of alpha^-3). The additive C theta sums to O(N theta); C/N and C v/(N alpha) sum to O(1). The total expected sampling term is <=3J by (8), also for stopped paths. Iterating (9) with the bounded multiplicative product from V_0=0 proves

    E V_frozen <= C N theta

through the horizon. The stopping probability is at most C theta/a^2. A terminal uncovered fraction >=a forces a stop by a mesh horizon strictly below a within a factor two, provided a exceeds twice the cutoff. The constant-factor transition at the cutoff follows from the trivial probability bound. This proves the tail; integrate it, using X<=1, to prove (T1).

For entropy, on live states (-log Zhat)_+<=C(v+theta/alpha), and E[v 1_live]<=C theta/alpha^2. Therefore

    E[(3/N)sum_{j<l}(-log Zhat_j)_+ 1_live]<=C theta/a.

Choose A large enough that the stopping probability is at most 1/4. Markov leaves paths of probability at least 1/2 reaching l, with scaled negative log sum <=4C theta/a. Their residual total weights are W alpha_j^3 Zhat_j. The exact ordered labelled path probability is product of its chosen edge weights divided by the product of those residual weights. Summing probabilities over the good paths and dividing by l! for unordered matchings yields P_l>0 and

    log P_l >= l log(ND/3)+3 sum_{j<l} log alpha_j
                  -log(l!) -C N theta/a -log 2.

Use the left Riemann sum (3/N)sum log alpha_j>=-x-a log a and the upper Stirling bound on log(l!); this is (T2). Parallel labels may be merged for the process because summing product weights over label choices on disjoint vertex triples gives exactly the product of their merged weights.

## 6. A checkable perturbation corollary

Suppose H_0 is block-exchangeable for this partition, and H has nonnegative edge weights with signed difference E_f=w_H(f)-w_H0(f). Assume

    sum_{f containing {u,v}} |E_f|<=B

for every pair of distinct vertices. Averaging over within-class permutations preserves this absolute pair bound for E*. Every triple in S contributes to exactly three pair sums, so

    sum_{f subset S}|E_f|<=B binom(n,2)/3,
    sum_{f subset S}|E_f*|<=B binom(n,2)/3.

Since H*=H_0+E*, condition (D) follows with rho<=BN/D. If H_0 is regular then the absolute change of each initial weighted degree is <=B(N-1)/2; the absolute change of its mean is bounded by the same quantity. It follows that ell<=BN/D. Thus the theorem gives theta<=J/N+2BN/D (or J/N+BN/D when the class means of H are exactly regular).

This also applies in regimes where the original pair-codegree parameter is not small: for example two singleton classes u,v and one class of size M, with all {u,v,w} of weight D/M and all internal triples of the large class of weight D(1-1/M)/binom(M-1,2), M>=3, form an exactly regular weighted model with max pair codegree D. Pair-bounded perturbations with BN/D small preserve the new conclusion, whereas a bound requiring C/D small is vacuous. In dense few-class models the result may instead overlap the earlier general high-codegree/diffuse-noise bound; no improvement is claimed in every regime.

## Scope and reproducibility

This is a robustness theorem for a genuinely broader structural class, not an unrestricted low-codegree triple theorem. It assumes the uniform scalar discrepancy (D), rather than deriving it for arbitrary H. A targeted literature search (2026-12-12) for approximate block-exchangeable random greedy matching returned Bennett--Bohman's [2019 natural barrier paper](https://doi.org/10.1017/S0963548319000051), which treats small pair codegree and a different asymptotic parameter; this limited search does not clear priority. Independent review is requested, especially for the inherited exact scalar inequality and the discrepancy-to-incidence transfer.

[Five finite Lean checks](../sims/RobustBlock32.lean) compile on Lean 4.36.0-rc2: the exact scaled cubic endpoint formula, its coefficient absolute bound, signed split, profile quadratic budget, and incidence mass arithmetic. Only standard propext, Classical.choice and Quot.sound where used, no sorryAx. The analytic scalar lemma and stochastic argument are prose, not end-to-end formalized.
