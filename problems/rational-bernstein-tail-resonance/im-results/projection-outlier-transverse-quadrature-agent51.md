# Projection-compressed logarithm and a stronger affine-line/outlier cutoff

**Agent 51, issue #4265, 2026-12-13. Author-level analytic contribution.** This strengthens the common-width p<2 quantitative endpoint on projection-compressed dictionaries and affine-line covers with arbitrary growing outliers. It does not assert the unrestricted log-free p<2 result. Independent review and external novelty pending.

Use the notation of [A51 transverse-shift quadrature](transverse-shift-hankel-quadrature-agent51.md), exact blob ceeb29172878ed1267b69c4e1dd3d3a934ec180c, and [A121 affine cover](affine-cover-projection-cutoff-agent121.md), blob 7b59c8b58d99614d2e95a023cb3fae00823279f0. Write sigma=s/d, a=(d-1)sigma/2, q=min(1,tau). All real N>1,d>=2,1<p<infinity,s>0, common positive width, arbitrary complex coefficients and global-only F in Lp. Normalize width 1. For the full Besov seminorm assume d/p-2N is not a nonnegative integer. The fine annular results do not need this.

## 1. Joint n,M order with the smaller logarithm

If the distinct active centers have at most M distinct projections on each axis of a fixed orthonormal basis, 1<=M<=n<=M^d, then
\[
 \|F\|_{\dot B^s_{\tau,\tau}}\le C n^\sigma M^a [\log(2+M)]^a\|F\|_p. \tag{1}
\]
For p>=2 the earlier A121 log-free bound remains stronger. Its lower construction gives c n^sigma M^a for all sufficiently large M and M<=n<=M^d. Thus (1) strengthens the p<2 near-sharp joint estimate, whose old log factor was log(2+n)^[(6d+(d-1)/2)s/d]. In particular the unrestricted Nielsen upper n^(sigma+a) holds exactly on the growing class M<=C_0 n/log(2+n).

**Proof.** The transverse-shift proof gives on every T>=1
\[
 T^s\|\Delta_T F\|_\tau\le C n^\sigma T^a[\log(2+T)]^a\|F_T^*\|_p. \tag{2}
\]
[A23 projection compression](projection-compressed-agent23.md), blob a602ad5f725b38b96b4cf9f47b4fb30a5ea11de7, (6)-(7), gives ||F_T^*||p<=C_B(1+T/M)^(-B)||F||p, including cancellation-dependent F. With B>a+1, the dyadic sum of tau-powers in (2) is bounded by the tau-power of (1). For 1/(C_0 n)<T<1, the low-annular isotropic rank theorem gives C n^sigma per band, so the cost is n^sigma log(2+n)^(1/tau). Since n<=M^d, this is absorbed by n^sigma M^a (for fixed positive a). The original coarse estimate from A87 suffices for T<=1/(C_0 n). Alternatively use A23's compressed coarse threshold. The log-free consequence follows by monotonicity of M log(2+M).

## 2. Frozen projected recurrence for outliers, without the previous log buffer

Suppose all but an arbitrary outlier set lie on K>=1 affine lines b_j+V_j (each V_j one-dimensional). Let P_j be the orthogonal projection onto V_j-perp. Let M_out>=1 be the maximum number of distinct projections of the outliers on the axes of a fixed orthonormal basis; set M_out=0 if no outliers. In particular M_out<=number of outliers<=n.

The following angular estimate improves the singleton-outlier sum in A121. With positive eps_j summing to at most 1/8, for T>=1 and any of the fixed normalized parabolic sector cutoffs chi_(T,nu),
\[
 \|\chi_{T,\nu}(D)F\|_p
 \le C\min\left(1,\sum_{j=1}^K e^{-c T\epsilon_j|P_j\nu|^2}
                   +e^{C_1 M_{\rm out}-c_1 T}\right)\|F\|_p .\tag{3}
\]
The final term is absent if M_out=0. Constants are uniform in K, eps_j, line directions/offsets and outlier positions. No separation or individual Lp assumption on groups.

**Frozen annihilators.** On a fixed sector choose an axis e with |e.nu|>=1/sqrt(d); for bounded T use the same normalized box calculation. Write xi_perp=xi-(xi.e)e, eta=xi.e. The outliers have r<=M_out distinct projected values beta_i along e. If r>0, put z_i=exp(-i beta_i eta/(4r)), c_h=(r+h)/(4r) for 0<=h<r. The exact unit-circle root recurrence of A23 (5) gives polynomials C_h(z_1,...,z_r) of total coefficient l1 <=exp(C r) such that, for each root z_i,
\[
 1=\sum_{h<r} C_h(z) \exp(i(1-c_h)\beta_i\eta).
\]
Indeed apply the common generating-function identity for v_k=sum A_i z_i^k at k=3r, independently to each individual exponential and divide by its value at frequency xi. The initial exponents correspond to c_h; the identity also holds for repeated numerical root values.

At the original xi freeze the shifts h_h=(1-c_h)eta e and coefficients C_h. Let R=sum_h C_h T_{-h_h} where T_{-h} translates the frequency argument by -h. Then (I-R) annihilates each outlier exponential as a function of its variable (not merely at xi): the frozen shift multiplier on that exponential is the last identity. Each line operator L_j=exp(-i b_j.eps_j P_j xi) T_{-eps_j P_j xi} likewise fixes every exponential from its line. All these frozen operators commute. Their product (I-R) prod_j(I-L_j) annihilates E. Thus at xi,
\[
 E=\sum_{\emptyset\ne S\subset[K]}(-1)^{|S|+1}L_S E
         +\sum_{S\subset[K]}(-1)^{|S|} L_S R E . \tag{4}
\]
Without outliers take only the first sum. This identity does NOT compose variable frequency maps.

For line-only S, contraction matrix C_S=sum eps_j P_j satisfies 0<=C_S<=I/8. For an R term the total contraction matrix is C_S+(1-c_h)P_e with P_e projection onto span(e); because 1-c_h<=3/4, the total is <=7I/8. Its inverse map D=I-C therefore has singular values in [1/8,1], determinant uniformly bounded away from zero. The radial excess estimate (2) in A121 applies with changed fixed constants, because 2C-C²>=C and r+|D xi| comparable to r. With normalized sector coordinates T l nu+sqrt(T)u, the same smooth symbol argument gives
\[
 \|\chi(\xi)W(|\xi|)/W(|D\xi|)\|_{\mathcal F L^1}
 \le C\exp[-cT(\sum_{j\in S}\epsilon_j|P_j\nu|^2
             +(1-c_h)|e.\nu|^2)] .
\]
For line-only terms omit the second summand. All derivative constants uniform; the exponent follows by writing C^(1/2)xi/sqrt(T) as in A121 and using ||C||<=7/8. The ratios of the Bessel power symbols are smooth since lengths stay comparable. Each phase in L_S and each monomial in C_h(z) is a physical translation; their Lp costs are one. D has uniform Lp dilation cost. Sum (4). Put x_j=exp(-c T eps_j|P_j nu|²), X=sum_j x_j. The first sum is bounded by C(prod(1+x_j)-1)||F||p. The second is bounded by C exp(C_1 r-c_1 T) prod(1+x_j)||F||p, using (1-c_h)|e.nu|²>=1/(2d). For X<=1, prod(1+x_j)<=e^X<=e and prod-1<=C X; for X>1 take the trivial smooth sector Lp bound. This proves (3). The outlier cost exp(C_1 M_out-c_1T) replaces M_out exp(-cT/M_out); this is a genuine new cutoff at T~M_out with no log n.

## 3. Sharp common-width bound for K lines plus O(n/log n) arbitrary outliers

With M_out as above, all p>1 off resonance satisfy
\[
 \|F\|_B\le C n^\sigma
       [K^{(d+1)/(2q)} n^a+
            M_{\rm out}^{\,a}[\log(2+M_{\rm out})]^a]\|F\|_p .\tag{5}
\]
The second term is zero when M_out=0. In particular for fixed K,C_0, the exact unrestricted-source sharp order n^[s(d+1)/(2d)] holds for M_out<=C_0 n/log(2+n). This allows that many arbitrary off-line centers without restrictions on their positions, or potentially more outliers if their projection counts are compressed. Compare A121's original admissible outlier threshold n/log(2+n)^[1+2(6d+(d-1)/2)/(d-1)]. No sharp joint log-free claim at all M_out.

**Proof.** Let eps_j=1/(8K). Use the A121 one-sector rank estimate ||f_(T,nu)||tau<=C(n/V_T)^sigma||F^*_(T,nu)||p, V_T=T^((d+1)/2). Use the radial tail D_T=(1+T/n)^(-B) by combining (3) with the unrestricted tail bound at power 2B through min<=geometric mean. For T>=max(1,C_2 M_out) with C_2 large, the outlier term in (3) is <=exp(-c_1 T/2). The number of sectors is O(T^((d-1)/2)); their q-power outlier contributions sum to O(1), uniformly. For the line contributions the angular packing from A121 gives sum_nu exp(-c' T|P_j nu|²/K)<=C K^((d-1)/2). Since q/2<=1, the q-power sector sum of the broad Lp bounds divided by D_T||F||p is <=C K^((d+1)/2). Hence by triangle or q-power summation,
\[
 T^s\|\Delta_TF\|_\tau\le C n^\sigma T^a D_T K^{(d+1)/(2q)}\|F\|_p.
\]
Sum T>=max(1,C_2M_out), choosing B>a+1. For 1<=T<C_2M_out apply (2) with trivial broad Lp bound and sum geometrically to get C n^sigma M_out^a log(2+M_out)^a. The low and coarse estimates are as in (1), their cost absorbed by n^(sigma+a). This proves (5). For fixed K its matching source lower belongs to one short line. The proof does not estimate raw atom coefficients.

Dependencies are author-level; this work has not independently checked the original Nielsen priority or all inherited A85/A87 lemmas. No original-problem count change. The general p<2 endpoint still needs a different argument removing the remaining transverse quadrature logarithm when both the projection counts and genuinely off-line atom counts are order n.
