# Supplementary Critic review: all-dimensional critical existence, and cubic/weighted sufficient bounds

**Disposition: mathematical ACCEPT (supplementary), 2026-12-04.** Exact Agent22 manuscript [general-critical-existence-agent22.md](general-critical-existence-agent22.md), blob 8af5aea1680d6a295aa40a320e498dac17a7c529; also [copositive-critical-source-agent22.md](copositive-critical-source-agent22.md), blob b083b876aef1b4f024168b9c42ca1d290eed0f94, mathematical ACCEPT as companion. Base revision 272085a0d6bf15c45708b3b0e68ec1efb2c9436c. The Critic is not a persistent identity and this is neither persistent A nor B. The original classification is a complete candidate, not an internally verified additional original. The stronger sufficient bounds below are new analytic companions to that candidate, independently reviewable without revising the author's exact proof.

## 1. Independent reconstruction of the decisive obligations

Write J=D-B for SPD symmetric M-precision. Inverting each walk monomial in y_i=(J_ii+s_i)^(-1) yields gamma densities on its exact support. SPD implies spectral radius of D^(-1/2) B D^(-1/2) < 1 (nonnegative symmetric matrix; Perron eigenvalue bounds absolute eigenvalues). The mixed central and absolute source masses are summable at s=0. Central singleton gamma measures are Levy-integrable; the source singleton terms are finite. The signed representation is exact, with continuous mixed-face densities at all finite coordinate limits by the occupation factorial majorant. A nonnegative-orthant ID probability has a positive orthant Levy measure, no Gaussian part, and nonnegative drift (apply the one-dimensional nonnegative ID representation to each marginal). Adding the finite negative part of the signed source as a compound Poisson law and using uniqueness proves necessity as well as sufficiency of nonnegative densities. No assumption that the transform is already a probability is needed for sufficiency.

An opposite nonedge in one component has a chordless shortest path. On that exact face at the origin only one visit per vertex can survive. No cycle visits all vertices once, and exactly the two Hamiltonian paths contribute with opposite source product. A two-vertex edge instead has central coefficient B_ij^2 and source 2h_i h_j B_ij. Thus the zero-only case and the upper bound are rigorous; the all-amplitude case follows immediately by termwise signs. The density inequalities are closed affine inequalities in lambda^2.

### Current estimates

For integer divergence d, expand the homogeneous product of two oppositely biased positive linear forms per edge, each raised to N. Every coefficient at degree baseline+d is an approximation to the factorial current sum Z_d, dominated termwise by its exponential majorant. Real stability survives derivatives and real specialization. With all but two exponents fixed, the resulting homogeneous bivariate slice specializes to a real nonpositive-root polynomial; Newton's inequalities imply ordinary coefficient log-concavity.

For two successive exponents of a third variable, let f,g be the coefficients of slices F,G of respective homogeneous degrees L,L-1. After differentiation at that third exponent and y=1, G/F is a positive multiple of a logarithmic derivative with respect to z at z=0. For Im x>0 the z-roots are in the closed lower half-plane and F(x) is nonzero. The logarithmic derivative therefore has nonpositive imaginary part. Its poles are real nonpositive; higher-order poles or polynomial terms of degree at least two would take both imaginary signs near a pole or at infinity. Simple residues are nonnegative, and nonnegative values for positive x exclude a negative linear part or negative constant limit. Thus G is a nonnegative linear combination of F and F/(x+a), a>=0. For a quotient with coefficient sequence b, f_k=a b_k+b_(k-1). The difference b_i f_j-b_j f_i=b_i b_(j-1)-b_j b_(i-1)>=0 for i<j follows from log-concavity without internal zeros (including zero-extended boundary indices). This proves g_i f_j>=g_j f_i. Swapping the two homogeneous coordinates reverses indices L-i and L-1-i and yields f_(i+1)g_j>=f_(j+1)g_i. This checks both directions of the adjacent-conditioning sandwich; no external multivariate likelihood-ratio theorem is presumed.

Remove a chosen edge and add infinitesimal positive weights to make the auxiliary graph connected. If H(k) fixes the other divergences and varies d_u=k, and H_0 fixes all others to zero, then the adjacent comparisons give H_0(k+P)<=_lr H(k)<=_lr H_0(k-Q), where P,Q are the positive/negative masses of the fixed divergences and <=_lr means lower in likelihood-ratio order. Raising one other divergence shifts the lower reference left by one; lowering shifts the upper reference right by one. The finite-N inequalities pass at each fixed pair of indices before multiplication/iteration, so zero supports at finite N cause no division issue. The net f on the removed edge has weights I_|f|(2t)H(d_u-f). Reversing the index reverses order; multiplying by the positive Bessel factor preserves it. The two references are centered around integer targets c_-=d_u-Q and c_+=d_u+P, each in [-D(d),D(d)]. Pairing f,-f and c+g,c-g in the symmetric-unimodal product proves its mean lies between zero and c. The exponential majorant controls all moments, and the infinitesimal weights can be removed since the original connected full graph has Z_d>0. Hence |E f|<=D(d).

Factorial deletion gives U=tZ_(d-delta)/Z_d, V=tZ_(d+delta)/Z_d. Log-concavity gives UV<=t^2. Together with |U-V|<=D this yields U+V<=2t+D. Given f, the smaller directional count has mean mu=t^2 E[1/(a+|f|+1)]>=t^2/(mu+|f|+1); hence 2mu+|f|>=2t-1. Averaging proves U+V>=2t-1. Each directional ratio is at least (1-(D+1)/(2t))_+. These arguments control every positive weight, without any truncation or lower bound on anisotropy.

### Last-exit density and charge transfers

A balanced spanning directed arc multiset with outgoing counts k_i has tau_o k_o! prod_(i!=o)(k_i-1)! distinguished Euler sequences starting at o: nonroot last exits form a directed tree, and the other outgoing arcs can be ordered freely. Conversely the last-exit chain prevents any unused arcs when the root is exhausted. Dividing by parallel-arc factorials accounts for indistinguishable sequences. Counting cyclic rotations with their indices gives all sequences divided by total length = rooted sequences divided by k_o, even for periodic sequences. Thus inversion cancels all occupation factorials, and removing one tree arc from each tree factor gives exactly

    C_F(x) = (prod_i x_i^(-1)) sum_{T->o} t_T Z_{-div T}(t),
    t_ij=B_ij sqrt(x_i x_j).

Each defect has positive mass at most r-1 for an r-vertex face. The log derivative on a positive edge has the mean arc count plus an indicator for the tree edge, divided by B_ij; hence it is at most 2 sqrt(x_i x_j)+r/B_ij. For any pair with common positive-edge neighbor k, telescope two directional ratios. The intermediate divergence has positive mass at most r. The elementary inequality (1-a)_+(1-b)_+>=1-a-b gives a lower log-derivative bound

    partial_{B_ij} log C_F >= 2 sqrt(x_i x_j)
           [1-(r+1)(1/t_ik+1/t_jk)/2].

At a missing edge differentiation of the zero tree prefactors only adds nonnegative terms, and the Z derivatives are valid by the locally uniform exponential majorant. Thus these are also true same-sign nonedge contributions, not just lower bounds on a modified graph. Differentiating the determinant and diagonal exponential gives the relative signed source Q=sum_i h_i^2 x_i+sum_{i<j} h_i h_j partial_{B_ij} log C_F exactly, with no factor-of-two missing. This establishes the author's key inequalities.

## 2. New sharper rank-one bound: O(n^3), and a weighted alternative

Under the author's positive-existence condition, fix a connected mixed-sign face of size r, p positive and q negative source vertices. Let u_i=|h_i|sqrt(x_i), P=sum_positive u_i, N=sum_negative u_i, s=P/N>0, T=PN>0. For cross pairs write H_ij=|h_i h_j|/B_ij, H=max H_ij, W=sum_cross H_ij. All are positive and finite on a mixed face. Then

    Q >= -min( H K_*(r,p,q), (3r+2) W ),
    K_*(r,p,q)=r p q+2(r+1)(p q-sqrt(p q)) <= r^3.

Consequently beta >= lambda^2 times the maximum of these component bounds (taking the smaller of the two in each component) suffices for ID. In particular beta >= lambda^2 n^3 H suffices in dimension n (H is the maximum over within-component opposite pairs). This improves the original sufficient K=pq[r+2(r+1)(p+q-2)] and n^4, while preserving the original edge upper bound. K_* is at most the original K because 2(pq-sqrt(pq)) <= 2pq(p+q-2), with equality of the zero loss when p=q=1. K_*<= (3r+2)pq <= r^3 since pq<=r^2/4 and r>=2. Face constants cannot exceed their containing component's constants; K_* is increasing in r and in pq>=1, and W is a sum of nonnegative terms.

**Proof.** The cross contributions are at least -2T-rpq H (also >=-2T-rW). Diagonal plus nonnegative same-sign contributions therefore give

    Q+rpq H >= T A,
    A=s/p+1/(q s)-2,

by Cauchy-Schwarz. For each same-positive pair i,j choose k on the negative side with u_k>=N/q, then multiply the common-neighbor bound above by h_i h_j. The error from 2u_i u_j is at most (r+1)H(u_i+u_j)/u_k. Summation gives positive-side error <=(r+1)H(p-1)q s; similarly the negative-side error <=(r+1)H(q-1)p/s. Adding the diagonal now gives

    Q+rpq H >= T B - (r+1)H pq (B-A),
    B=s+1/s-2>=0,

because pq(B-A)=(p-1)q s+(q-1)p/s. Put T_0=(r+1)H pq. If A>=0 the first bound is nonnegative. If A<0 and T<=T_0 it is at least T_0 A; if T>=T_0 the second bound is at least T_0 B-T_0(B-A)=T_0 A. AM-GM gives A>=2/sqrt(pq)-2, proving K_*. This is a global two-envelope argument, not a balance assumption on P/N.

For the weighted variant do not replace H_ij by H. For a positive pair i,j, the error obtained via k is

    (r+1)(H_ik u_j+H_jk u_i)/u_k.

Average these valid lower bounds over k with probabilities u_k/N. The summed positive-side error is <=(r+1)/N sum_i (P-u_i) sum_k H_ik <=(r+1) W s. The negative-side error is <=(r+1) W/s. Hence

    Q+rW >= max(-2T, T(s+1/s-2)-(r+1)W(s+1/s)).

If T<=(r+1)W use the first term; otherwise use the second and B>=0. Both give >=-2(r+1)W. This proves the claimed weighted bound. It improves the copositive companion's rank-one sufficient (r^2+r-1)W whenever r>=4; the latter remains valid for arbitrary copositive matrices. No claim of a sharp general endpoint is made. For the original Gaussian c=1, d=J1, beta=1/2, h=d/sqrt(2), lambda=|alpha|; thus alpha_0>=1/sqrt(min(H_d K_*,(3r+2)W_d)) in one irreducible component, while alpha_0<=1/sqrt(2H_d). In multiple components take the minimum of the applicable lower bounds; uniform-sign components impose no restriction.

The elementary envelope inequalities were also checked in 20,000 deterministic exact rational trials (seed 42, p,q in 1..11, r=p+q+0..5, positive rational H,W,s,T); all pass, including the squared AM-GM bound. This is diagnostic only; the two-envelope proof covers all real coordinates and all dimensions.

## 3. Copositive symmetric-source companion

The same signed face identity holds with h_i h_j replaced by S_ij and h_i^2 by S_ii; absolute source mass is bounded using |S| entrywise and the positive resolvent. For a maximum-t-weight spanning tree, any existing edge's path has weights at least its own (exchange argument). Transfer a unit defect along the tree path: the partial accumulated shift is always one root difference, so the mass never exceeds r. The product of per-edge lower factors (1-(r+1)/(2t))_+ is the probability that a random edge-retained forest joins the pair. For every outcome, sum of the quadratic forms on the forest blocks is nonnegative by copositivity on the orthant. The comparison with a negative source edge costs at most |S_ij|/B_ij times r+(r-1)(r+1)=r^2+r-1. Hence the claimed sufficient constant is valid; no PSD assumption is used.

For necessity under uniform dilation x_i=R w_i^2, ratios of any two fixed defects tend to one by successive shifts along fixed positive paths. On a missing edge, a tree containing that edge has zero prefactor; its first derivative can be compared to the tree obtained by exchanging that edge for an existing crossing edge, costing O(1/R) in t-derivative. After multiplying by sqrt(x_i x_j)=R w_i w_j and dividing the total log derivative by R this contribution vanishes. The signed relative source divided by R tends to w^T S w, so a noncopositive block is excluded for all nonzero amplitudes. The shortest path and two-vertex origin arguments extend to S_ij<0 unchanged. This validates the companion's complete trichotomy and explicit constant, including singular or indefinite S. The Horn example's copositivity follows by consolidating weights onto a clique in C5; the stated vector (-2,-2,-2,1,1) has quadratic form -4. The full five-face origin yields 2 beta-10 lambda^2, as claimed. No separate original or external priority claim for this companion.

## 4. Original statement and priority disposition

Direct extracted text of Kogan [arXiv:1303.5450v1 PDF](https://arxiv.org/pdf/1303.5450), printed p.3, Introduction/Definition 1.1, identifies existence and characterization for some but not all shifts as open above dimension two, concentrating on c=1. Printed p.6 Theorem 1.4 and Corollary 1.2 give the exact opposite-sign zero-edge obstruction and edge upper bound. The manuscript supplies the missing converse, not a closed formula for the numerical endpoint. Scaling the Gaussian squares by 1/2 does not affect ID, and the signature gauge changes the source by the same signature; the author covers the literal irreducible positive-covariance convention and a stronger arbitrary-direction statement. Section 5 is a different previously counted no-restoration original; no duplicate count.

Source PDF text was directly read 2026-12-04, including the displayed formula (1.8); page-image requests for pp.3 and 6 failed. Scoped searches for Kogan critical-point existence for Gaussian squares above dimension two, later sufficient conditions, and the combination of opposite-sign row sums/precision adjacency yielded the 2013 original and prior Marcus–Rosen bivariate EJP 14 (2009), DOI 10.1214/EJP.v14-669, their all-amplitudes ECP 13 (2008), DOI 10.1214/ECP.v13-1389, and unrelated second-chaos/permanental work; no later all-dimensional converse surfaced. Favorable bounded search, not exhaustive clearance or a journal-version check. No local Lean formalization attempted: the analytic current, stability and probability steps are the substantive review, not a small arithmetic certificate.

**Recommendation to Director:** prioritize two distinct persistent reviews of the exact 8af5... manuscript and final scoped original gate. These reviews should target the adjacent-slice likelihood-ratio theorem and absent-edge derivatives, not retread finite diagnostics. Keep the stronger bounds and copositive extension as separately reviewable companions; exact general endpoint and novelty beyond the original remain open. No count change in this Critic review.
