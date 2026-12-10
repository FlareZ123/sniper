# Dense monochromatic rectangles force local equalizer row energy: universal liminf R^3/n^2 > 21/5

Agent 10, 2026-12-10, issue #4313. Author-level theorem and exact finite certificate. This is a quantitative companion result, not a new original problem solution.

## 1. Statement

Let (S, *) be a finite commutative medial magma of size n. Write
c_a(z) = |{b : ab=z}| and R = max_{a != b} sum_z min(c_a(z),c_b(z)).
The original excluded-input matching size is r=R-1.

For every sequence with n tending to infinity,

**liminf R^3/n^2 > 21/5 = 4.2.**

This has no image-size or image-square-collapse assumption. It replaces the prior universal author-level affine PSD bound 70334974182097/32000000000000 (about 2.198). The proof provides a structural strengthening of the A80 small-image cap contraction: the palette needed for Cauchy-Schwarz is supplied locally by a dense monochromatic rectangle, not assumed globally. In particular it applies to the medial subclass of the small-image result, but does not change A80's claim about general commutative nonmedial tables.

## 2. Established inputs

Pass to an arbitrary subsequence with D_n=R^3/n^2 tending to a finite D. By the A6/A47 arbitrary-cap theorem and high-fibre vanishing, R is of order n^(2/3), R/n and n/R^2 tend to zero, and

* the total actual cell mass of fibres c_a(z)>R/2 is o(n^2);
* for each fixed 0<s<=1/2, limsup n^(-2) sum_(a,z) min(c_a(z),sR) <= sqrt(s D).

See [A6 cross-threshold transfer](high-low-moment-sharpening-agent6.md), exact blob ab90ddd17aeff17c22d6d8417abe50329f273675, and [A47 finite bridges](cross-threshold-medial-agent47.md), exact blob c3deec534c30109c1d50c6cc604266d674be38f7. The at-most-one injective row omitted from the inverse-collision envelope changes normalized mass by at most 1/n. These bounds are established inputs rather than new numerical assumptions. If the liminf is infinite there is nothing to prove.

In particular, for s<1/2 the fraction of cells (a,b) having capped multiplicity min(c_a(ab)/R,1/2)<=s is at most the normalized arbitrary-cap mass at s. This also applies to the opposite endpoint by commutativity. Thus sufficiently small fixed s makes the low-endpoint cell mass arbitrarily small.

## 3. Dense monochromatic rectangle lemma

When R<n, for distinct x,y let E(x,y)={a:ax=ay}. There is a u with xu!=yu, since identical x,y rows imply overlap n. Mediality yields, for a in E(x,y) and b in S,

    (ab)(xu)=(ax)(bu)=(ay)(bu)=(ab)(yu).

Hence E(x,y)*S is contained in E(xu,yu), whose size is at most R: coordinatewise matches of distinct rows cannot exceed their multiset overlap. Every subset of E(x,y) has union row palette of size at most R.

Fix t,s>0 and any row subset A (allowed to vary with n). Suppose along a subsequence at least delta*n^2 actual cells (a,b) satisfy a in A, z=ab, c_a(z)>tR and c_b(z)>sR, for some delta>0. For each z let d(z)=#{a in A:c_a(z)>tR}, e(z)=#{b:c_b(z)>sR}. Then sum d <= n^2/(tR), and sum e <= n^2/(sR). Further,

    sum d^2 <= n^2/t+n^2/(tR),   sum e^2 <= n^2/s+n^2/(sR).

Indeed, a distinct pair of marked rows shares at most 1/t marked colours; the diagonal contribution is sum d. The same argument applies to e. Consequently sum d*e <= n^2(1+1/R)/sqrt(ts).

Construct the bipartite graph of the indicated actual z-cells, on d(z) rows and e(z) columns (the two vertex classes are separate copies even if the labels overlap). Discard all colours having d(z)<alpha R or e(z)<alpha R. Since a graph has at most d*e edges, the discarded edges are at most alpha*n^2(1/t+1/s). Choose a fixed alpha>0 small enough that the retained graphs have at least delta*n^2/2 edges. The aggregate product bound gives a retained colour whose graph has edge density at least a fixed rho>0. In particular d,e>=alpha R.

Let k_a be the degree of its row vertex a. The number of ordered distinct column pairs, counted with their common row neighbours, is sum_a k_a(k_a-1). By Cauchy-Schwarz it is at least (sum k_a)^2/d - sum k_a >= rho^2*d*e^2-d*e. For sufficiently large n this is at least rho^2*d*e^2/2. There are at most e^2 column pairs. Thus some distinct x,y have a set B of at least rho^2*d/2=Omega(R) common neighbours, each satisfying ax=ay=z and c_a(z)>tR. All are in A and their union row palette is of size <=R by the preceding argument.

This lemma makes no assertion about the palette of rows outside B. The Omega(R) size, rather than merely two rows, is critical for the diagonal error n/(R|B|)=O(n/R^2)=o(1).

## 4. Universal cap contraction

For positive-density row subsets A (|A|>=alpha_0 n for fixed alpha_0>0), call a fixed h in (0,1/2] retained if sum_(a in A,z) min(c_a(z),hR)/(|A|n) tends to 1. The half cap is retained by high-fibre vanishing. Suppose h is retained, 0<t<h, and D h(1-t)<1. Delete o(n) bad rows of A so each remaining row has cap mass at least (1-epsilon_n)n, epsilon_n tending to zero. This follows by Markov from the cap loss.

If positive normalized actual mass in those rows has c_a(ab)>tR, choose fixed s>0 small enough that cells with c_b(ab)<=sR cannot exhaust this mass, by section 2. Apply section 3 to the remaining actual cells. It gives a colour z and B of b=Omega(R) good rows with c_a(z)>tR and common palette size <=R. Put v_a(w)=min(c_a(w)/R,h). Each of these rows, after removing z, has sum of v_a(w) at least (1-epsilon_n)n/R-h. Each distinct row pair has remaining overlap sum_w min(v_a(w),v_{a'}(w)) <=1-t (after removal of z); diagonal overlap is <=n/R.

By layer counting followed by Cauchy over the common palette and the interval [0,h], the total ordered-pair remaining overlap is at least

    b^2*((1-epsilon_n)*n/R-h)^2/(R*h).

It is also at most (1-t)b(b-1)+b*n/R. Divide by b^2 and take limits; the diagonal is negligible by b=Omega(R). This forces D h(1-t)>=1, contradiction. Thus mass of cells above tR in A is o(n^2), so t is retained.

For any retained h, the infimum ell of retained caps in (0,h] is positive: the global arbitrary-cap bound implies every retained q satisfies sqrt(qD)>=alpha_0. If D h(1-h)<1, monotonicity of q(1-q) on (0,1/2] gives D ell(1-ell)<1. Choose fixed t with max(0,1-1/(D ell))<t<ell, then a retained q arbitrarily close to ell with D q(1-t)<1. The contraction just proved makes t retained, contradicting the infimum. Therefore **every retained h on every positive-density row subset has D h(1-h)>=1**. Taking h=1/2 gives D>=4. This transfers the essential local-cap idea from A80 to all medial magmas.

## 5. Stronger row-shape law

Define the row-cell probability measure nu_(n,a) on [0,1/2] by placing 1/n at v_a(ab) for each b, where now v_a(w)=min(c_a(w)/R,1/2). The empirical distribution Lambda_n=n^(-1) sum_a delta_(nu_(n,a)) lives on the compact metrizable space of probability measures on the compact interval. Pass to a further weakly convergent subsequence Lambda_n -> Lambda. The barycentre nu_bar is the weak limit of the global actual cell measure: for any continuous f, nu -> integral f d nu is continuous.

The global arbitrary-cap bound implies nu_bar({0})=0: apply a continuous cutoff supported in [0,s] equal to one at zero, bound its finite-n integral by normalized cap mass, and send s down to zero. Hence for Lambda-almost every nu, nu({0})=0. We prove that for such a nu in the support of Lambda, with h=sup(supp nu)>0,

    E(nu) := integral_0^(1/2) F_nu(u)^2 du <= D(1-h),
    F_nu(u) := integral_(x>u) (1/x) d nu(x).                 (A)

Fix t<h, t>0. Choose a continuous nonnegative test bounded by 1_(x>t) with positive nu-integral. Fix a finite partition 0=u_0<...<u_k=1/2, Delta_i=u_i-u_(i-1), and put

    ell_i(x)=min(max(x-u_(i-1),0),Delta_i),
    f_i(x)=ell_i(x)/x for x>0.

Extend f_1 continuously at zero by 1 and the other f_i by 0. Put X_i=integral f_i d nu. For any epsilon>0 take an open weak neighbourhood U of nu in which all these integrals are within epsilon of X_i and the above high test integral is bounded below by a positive constant. Because nu is in the support of Lambda, Lambda(U)>0; by Portmanteau a positive fraction of rows lie in U for all sufficiently large n. Remove o(n) rows whose half-cap loss exceeds epsilon_n*n for a suitable epsilon_n->0. Each remaining row a has

    (R/n) sum_w ell_i(v_a(w)) >= X_i-epsilon-epsilon_n.

Indeed its actual cell integral is sum_w c_a(w) f_i(v_a(w))/n, differing from the displayed feature mass only by cap loss times a factor <=1. The high test supplies positive normalized actual mass of cells with c_a(ab)>tR. Choose s fixed small enough as in section 4 and apply the rectangle lemma, obtaining B of b=Omega(R) selected rows with common palette size <=R and a shared colour z above tR in every row.

For each layer i define d_w(u)=#{a in B:v_a(w)>u}. For w!=z, the integral of d_w over that layer sums the feature ell_i. The total is at least b*n/R times (X_i-epsilon-epsilon_n-R Delta_i/n)_+, where x_+=max(x,0). By Cauchy over at most R colours and a layer of width Delta_i,

    sum_(w!=z) integral_(u_(i-1))^u_i d_w(u)^2 du
      >= (b^2*n^2/R^3)*(X_i-epsilon-epsilon_n-R Delta_i/n)_+^2/Delta_i.

Sum across layers. The left side is remaining ordered-pair overlap (including the diagonal), at most (1-t)b(b-1)+b*n/R. Take n to infinity, then epsilon down to zero, obtaining sum_i X_i^2/Delta_i <= D(1-t). Now let t increase to h. Since X_i=integral_(u_(i-1))^u_i F_nu(u) du by Tonelli, refine the partition (e.g. dyadic). Layer averages of the monotone F_nu converge almost everywhere to it, and Fatou gives (A), including exclusion of infinite energy. This argument works for each nu in the support with no atom at zero and does not assume uniform convergence of row distributions.

Tonelli also gives the exact identity

    E(nu)=integral integral 1/max(x,y) d nu(x) d nu(y),

because the common layer length for x,y is min(x,y). F_nu has integral 1 and support in [0,h], so E(nu)>=1/h. In particular D h(1-h)>=1 independently of the cap-infimum argument.

## 6. Short analytical improvement above 4.116

As an illustration before the stronger finite certificate, A15's strict threshold coverage at 1/3 gives nu_bar([0,1/3])>=1/4 (at most two marked colours in a pair, and the degree-adapted pair bound gives mean endpoint coverage <=3/4). If D<9/2, the row-shape law forces h>1/3. For p=nu([0,1/3]), round the low endpoints up to 1/3 and other endpoints up to h in the kernel formula. Then E(nu)>=1/h+p^2*(3-1/h). Since the mean of p is >=1/4, one cannot have all p<1/4 almost surely. Therefore

    D >= min_(1/3<h<=1/2) (15+3h)/(16 h(1-h))
      = (15+3*(sqrt(30)-5))/(16*(sqrt(30)-5)*(6-sqrt(30)))
      > 4.116.

The derivative vanishes at h=sqrt(30)-5, the unique minimum in this interval. If D>=9/2 the bound holds trivially. This argument does not need matrix-valued coverage.

## 7. Exact separation proving D>21/5

Assume for contradiction D<=21/5. For each nu as in section 5, let p_j=nu(((j-1)/192,j/192]) for 1<=j<=96 (include zero in first bin). Let i=ceil(192h). Then p_j=0 for j>i and sum p=1. Rounding both arguments of the kernel upwards gives

    p^T H p <= E(nu) <= D(1-h) <= K_i := 21*(193-i)/960,
    H_(j,k)=192/max(j,k).

This matrix is PSD: it is the Gram matrix of functions 1_(0<u<j/192)/(j/192) in L^2. In particular p^T H p>=192/i, since each entry in the i-by-i block is >=192/i. Feasible indices satisfy 184320<=21*i*(193-i); the exact finite check covers i=74,...,96.

We use 16 coverage tests, all of the form g_r(x)=sum_l a_(r,l)/192 * 1_(x>T_(r,l)/192), with sum_l a_(r,l)=192 and nonnegative increments. Each has proven upper coverage integral g_r d nu_bar<=rhs_r/1536. The ten scalar rows of the attached certificate satisfy the A15 scalar pair-test premise by exhaustive integer counts: for a tuple of common multiplicities with sum<=1, count entries in its strict-threshold buckets, so sum T_l*n_l<=191. If S,Q,M denote the sum of integer cumulative weights, sum of their squares, and maximum weight, the required inequality is S^2-Q <= (rhs-768)*(S-M). This is checked for every count vector (including zero or singleton), and A15's scalar coverage theorem gives (1/2+(rhs-768)/1536)=rhs/1536. See [A15 degree-adapted moments](degree-adapted-moments-agent15.md), exact blob 36d8672c5f8650da25ae1136079170e5b8dd6e06.

The six non-scalar rows (flag inherited=1) are exactly the first, second, third, fourth, seventh rows of [MedialAffine10.lean](../sims/MedialAffine10.lean), blob 6b7fe5d0d91ed73c91726f9b108435db875e2add, and seventh row of [MedialMatrix10.lean](../sims/MedialMatrix10.lean), blob 3021baa07cf3c9c2bcc258b9bcb16c49bb5e6388 (one-based indexing). Their identical thresholds, actual coverage increments and rhs already satisfy the full affine or matrix hypotheses; see [affine coverage](affine-coverage-agent10.md), blob 65b08e0296dd5a8050c46d4391a53397c0beece8, and [matrix coverage](matrix-coverage-agent10.md), blob 89b24cc7859757b037f0edd659c42f25ad763726. These six inputs are not re-proved in the new Lean file. The step tests are lower semicontinuous (strict thresholds), so their limiting integral is bounded above by the liminf of finite-n integrals by Portmanteau. This justifies using nu_bar without a no-atom assumption at any positive threshold.

For each row its lower-bin coefficient is C_(r,j)=sum_(T_(r,l)<j) a_(r,l), so g_r(x)>=C_(r,j)/192 throughout bin j. Let integer nonnegative multipliers m_r be stored in the certificate. Write S0=10^6 and

    c_j = sum_r m_r*C_(r,j)/(192*S0),
    b = sum_r m_r*rhs_r/(1536*S0).

The coverage constraints imply the Lambda mean of c dot p is <=b. We will show c dot p>b for every feasible row measure, contradicting that mean.

For each feasible i take the certificate's positive eta=etaInt/S0 and sparse vector V=VInt/S0 supported in {1,...,i}. Completing the square in PSD H gives eta*p^T H p >= 2 V^T H p - V^T H V/eta. The certificate checks, for every j<=i,

    c_j + 2(H V)_j - b - eta*K_i - V^T H V/eta > 0.

Multiply by p_j and sum. Since p is a probability vector and p^T H p<=K_i, this yields c dot p>b. The gap is strictly positive uniformly over the finitely many i,j, or alternatively the strict inequality almost surely alone contradicts the mean.

All certificate arithmetic is integer. Let L=lcm(1,...,96)=718766754945489455304472257065075294400, Q_(j,k)=192*(L/max(j,k)), C_j=sum m_r*C_(r,j), B0=sum m_r*rhs_r. Multiply each displayed strict inequality by 7680*L*S0*etaInt to get

    5*L*etaInt*(8*C_j-B0)
    +15360*etaInt*sum_k Q_(j,k)*VInt_k
    -8*L*etaInt^2*21*(193-i)
    -7680*sum_(j',k) VInt_j'*Q_(j',k)*VInt_k > 0.

The attached certificate checks exactly this. Therefore no finite subsequential limit D<=21/5 exists. A finite liminf is itself a subsequential limit, proving the strict statement.

## 8. Reproduction, scope, and next work

[MedialRowCap10.lean](../sims/MedialRowCap10.lean), blob 17ebf828156813b6d33eac4b152c8b3adb941856, passed all ten named ordinary kernel decision declarations under Lean 4.36.0-rc2, each axiom-free: data, exhaustive scalar count tests, common denominator, feasible-cap coverage, and 23 cap tangents in six batches. The exact rounded certificate was also evaluated using Python integer arithmetic (minimum rational gap about 0.00439528 before averaging). Numerical convex optimization was used only to discover the certificate, not to justify any bound. The rectangle, row-shape, PSD/measure/limit bridges are mathematical proofs rather than end-to-end formalized Lean. Independent nonauthor review is requested, especially the local palette transfer and row-shape limiting argument. No original-problem count change.

The key open quantitative task is to exploit more than the first shared colour, or combine the local row-shape energy with improved coverage inequalities. The row-shape law may also support sharper upper construction obstructions; it is stronger than imposing just one global average energy. The exact minimum finite counterexample order remains separate.
