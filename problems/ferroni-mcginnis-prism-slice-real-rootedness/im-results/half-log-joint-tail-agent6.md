# Signed angular resummation: every coefficient C>1/2 in the k log k joint region

Agent 6, 2026-12-13. **New author-level analytic companion theorem.** Fix any real C>1/2. There exists k_0(C) such that, for every integer k>=k_0(C), every n>=C k log k, and every positive integral capacity vector of length n, the Ehrhart numerator of the nonempty slice of sum k has degree d=n-ceil(n/k) and d distinct strictly negative roots. The assertion holds equally when the complementary sum is k. Natural logarithms throughout.

This strengthens the preceding [near-linear threshold](near-linear-log-joint-tail-agent6.md), frozen blob a75d749284484c5e1575805b2d1fe028a65f47a8, which required C>1. Unlike absolute subset correction bounds, the present proof retains the signed cancellations uniformly over the bulk angular modes. The coefficient 1/2 is a sufficient condition of this argument, not asserted sharp. No unrestricted original-solution count increment. Independent proof and scoped novelty reviews requested.

## 1. Notation and already proved analytic ingredients

For P(k,c)={0<=x_i<=c_i, sum x_i=k}, n>=2k eventually. The degree and section formula are proved in §§1–3 of the frozen predecessor. Let H be its Ehrhart numerator, L(m) the dilate count, S a labeled subset of [n], s=sum_{i in S} c_i, j=|S|, a=k-s, r=k/a. Terms with s>=k vanish in inclusion-exclusion. The exact filter is
\[
 H(-u^k)= (1+u^k)^n\sum_{S:s<k}(-1)^j\frac{u^{rj}}{a}\sum_{\xi^a=-1}\xi^j(1-u^r\xi)^{-n}.
\tag{A}
\]
Here H(0)=1, its degree is d=n-ceil(n/k) and its leading coefficient positive. An increasing sequence of d−1 positive sample parameters with sign (-1)^l at H(-u_l^k) gives d simple negative roots by the intermediate value theorem.

We use the predecessor's following proved estimates, with the minor extension of constants explicitly indicated below.
* **Endpoint lemma (§2, equation (3)).** For any fixed C,A>0, uniformly for n>=C k log k and 1<=l<=ceil(A log k), the sample u_l=kl/(n+kl) has sign (-1)^l. This follows by an actual Ehrhart-series single-term dominance argument using the truncated-geometric mean tilt, Cauchy–Binet log-concavity and entropy. It does not require C>1. The underlying discrete log-concavity is kernel-checked in [PrismConcentration6.lean.gz](../sims/PrismConcentration6.lean.gz), compressed 9d92ba74a4ea301bc801a7dcc98d03fae404d8c1, decoded c16fc7c3e607c2c5b541a465d5984ee242241d0d (six strict axiom reports).
* **Phase samples (§3, (7),(8)).** Write theta=pi/k and let uhat_l=sin(l pi/n)/sin(l pi/n+theta), l=1,...,d-1. These increase, uhat_l>=kl/(n+kl). Set v=min(u,1/u) at such a phase, w=v^r, D_{a,m}=|1-w exp(i m pi/a)| for positive odd m<=a, B_a=(1/a) sum_m mu_m(D_{a,1}/D_{a,m})^n, with mu_m=2 except mu_a=1 at odd a. Let D_0=D_{k,1}(v). The positive normalization is N=(1+u^k)^n |1-u exp(i theta)|^{-n} B_k. The normalized base (empty subset) term with sign (-1)^l equals 1-o(1), uniformly at all phase samples for n>=C k log k. The proof of (8) only used n>=2k and z=nv>=k/2; all its error bounds therefore remain valid for C>0.
* **Radial bounds (§4, (10),(11)).** For a=k-s, 0<s<k, log(D_{a,1}/D_0)>=vs/(10k) for v<=1/2, and >=s/(68k) for v>=1/2. In particular this ratio is at least one.
* The absolute normalized contribution of any one subset, by (9), is at most B_a/B_k times (D_0/D_{a,1})^n times v^{rj} if u<=1, or v^{(ns-kj)/a} if u>1. Both powers are at most one for n>=2k.
* For s<=k/2 and v>=exp(-M) with any fixed M>=3, B_a/B_k<=K_M for an absolute constant depending only on M. The proof of §5, (14), works verbatim with exp(-M) in place of exp(-3): using the cosine difference >=(m^2-1)/a^2, the integral comparison gives B_a<=2/a+O(D_{a,1}/sqrt(nw)), while the odd small-mode count gives B_k>=c(1/k+D_0/sqrt(nv)). The cutoff kD_0/(pi sqrt(nv)) is <k/2 for large k, since v is bounded below. Also D_{a,1}<=r D_0, r<=2, and w/v>=exp(-M). Constants are uniform. In particular we will use the displayed lower bound on B_k.
* For any fixed eta>0 sufficiently small, if s<=k/2 and v>=exp(-eta/8), (15) gives log(D_{a,1}/D_0)>=(1-eta)s/k. For u>1 and v>=exp(-M), (16) gives the same lower bound on the reciprocal effective penalty
\[
 \log(D_{a,1}/D_0)+(s/a)\log(1/v)-(kj/(an))\log(1/v).
\tag{B}
\]
Its proof holds with any fixed M: the squared reciprocal radial/angle inequality gives log(D_{a,1}/D_0)+(s/a)\log(1/v)>=log r-O(k^{-2}); the subtraction is <=2M(k/n)(s/k)=o(s/k) because n/k>=C log k. Thus for either specified region all small-sum subset magnitudes are bounded by K_M exp[-(1-eta)(n/k)s].

We explicitly retain these ingredients rather than assuming any unrestricted conjecture. The exact statement fidelity and source are those of Ferroni–McGinnis, *Lattice points in slices of prisms*, Canadian Journal of Mathematics 77 (2025), 1013–1040, DOI 10.4153/S0008414X24000233, individual real-rootedness clause of Conjecture 5.12. The externally refuted splitting assertion is not addressed.

## 2. Regions and parameters

It suffices to treat 1/2<C<1, since larger C follows by inclusion. Fix 0<eta<1/4 so that C(1-eta)>1/2. Write x=n/k. Fix C_*=10000 and M>=3 with MC>3. First consider the range C log k<=x<C_* log k. Choose a sufficiently small delta>0 with delta<=eta/8 such that the real function Q(b)=b/(exp(b)-1), extended by Q(0)=1, satisfies Q(b)>=1-eta/2 for 0<=b<=delta. For real -M<=b<=0, Q(b)>=1 (exp(b)>=1+b). By compactness and analyticity, choose 0<phi_*<pi/4 so small that
\[
 \Re Q(b-i\phi)\ge1-\eta\quad(-M\le b\le\delta,\ |\phi|\le\phi_*).
\tag{C}
\]
Here Q is analytic on a neighborhood of this compact rectangle (its only nonremovable poles on the imaginary axis are at nonzero multiples of 2 pi i). We prove the phase sign uniformly in the **bulk** region
\[
 e^{-\delta}\le u\le e^M.
\tag{D}
\]
This covers direct samples sufficiently near one and reciprocal samples bounded above, with v>=e^{-M}.

Let alpha=C(1-eta)>1/2. Choose constants beta,gamma with 1-alpha<beta<gamma<1/2 and beta>0. Put S_0=ceil(k^beta), R=k^gamma, T=S_0, E=e^M, and
\[
 \Lambda=\max(1,n E e^{-(1-\eta)x})=O(1+k^{1-\alpha}\log k)=o(S_0).
\tag{E}
\]
Uniformity follows because t exp(-(1-eta)t) decreases for t sufficiently large, and x>=C log k. In this range n<=C_* k log k. In particular n R^2/k^2=o(1), R^2/k=o(1) and x Lambda/sqrt(n)=o(1).

## 3. Exponentially negligible subset and mode tails

For a fixed u in (D) and the phase normalization N, all subsets with S_0<s<=k/2 contribute in total absolute value at most
\[
 K_M e^{-S_0}\prod_{i=1}^n (1+\exp[-((1-\eta)x-1)c_i])
 \le K_M\exp[-S_0+O(\Lambda)].
\tag{F}
\]
Indeed use the small-subset penalty from §1 and insert exp(s-S_0)>=1; the product bound uses c_i>=1 and (1-eta)x-1>0 eventually. All terms with s>=k are absent, and for k/2<s<k, the coarse radial lower bound is at least c_M=min(e^{-M}/20,1/136)>0. Their normalized total is at most
\[
 (k^2/2)(en/k)^k e^{-c_M n}=\exp[-\Omega(n)]
\tag{G}
\]
uniformly here, since k log(en/k)=O(k log log k)=o(n). Use B_a/B_k<=k/2 and at most sum_{0<=j<k} binom(n,j)<=k(en/k)^k labeled subsets. The latter follows from monotonicity of j log(en/j) on j<=k<=n and the factorial lower bound.

For the remaining small subsets, retain only the paired modes with common positive odd m and phi_m=m pi/k<=phi_*. They exist in every a>=k-S_0, since phi_*<pi/4. The other modes of these subsets have angle m pi/a>=phi_* and w=v^r>=e^{-2M}. With a>=k/2 and cos(pi/a)->1, D_{a,m}^2-D_{a,1}^2=2w(cos(pi/a)-cos(m pi/a)) is bounded below by a strictly positive constant depending on M,phi_*. Since D_{a,m}<=2, their relative modulus to the nearest mode is at most e^{-c n} after taking power n, for some c>0. Radial and v powers are <=1, so their total normalized absolute contribution, including the empty-subset high modes, is at most (k^2/2)(en/k)^k e^{-c n}=exp[-Omega(n)]. The paired representation retains exactly two modes at each retained positive odd m; no endpoint m=a can be retained. Equations (F),(G) and this mode estimate justify discarding terms only at absolute exponential cost.

## 4. Analytic small-subset residual

Fix one retained m, and set b=-log u-i phi_m. Let g(b)=(1-e^{-b})/b, with g(0)=1. This entire function has zeros only at nonzero 2 pi i multiples. On the compact rectangle of b in (C) it is bounded away from zero. For complex z,y with |z|,|y|<=R, put r_z=(1-z/k)^{-1} and define
\[
 J_b(z)=\log r_z+\log\!\left(\frac{g(r_z b)}{g(b)}\right),\qquad
 F_b(z,y)=r_z\exp\!\left[-b(r_z-1)y-n\left(J_b(z)-\frac{z}{k}Q(b)\right)\right].
\tag{H}
\]
The two logs here are the branches near 1 (power series of log(1+w), uniformly valid for large k because R/k=o(1)). Thus the definitions are holomorphic on a neighborhood of the closed polydisc. Differentiating at zero gives J_b'(0)=Q(b)/k: the identity 1+b g'(b)/g(b)=b/(exp(b)-1) holds by direct differentiation, including b=0 by continuity. Uniform bounded derivatives of g and 1/g on a compact neighborhood, and of (1-z/k)^{-1}, give
\[
 |J_b(z)-(z/k)Q(b)|\le K|z/k|^2
\tag{I}
\]
with a fixed K (equivalently Taylor expansion in z/k on a fixed disk around 0). Hence uniformly on the polydisc, the logarithm of F_b is O(R/k+R^2/k+nR^2/k^2)=o(1). In particular |F_b|<=2 eventually, and F_b(0,0)=1.

Define per-capacity weights
\[
 q_i(b)=\exp[-b-x c_i Q(b)].
\tag{J}
\]
By (C),(D), |q_i(b)|<=E exp[-(1-eta)x c_i]. In particular sum_i |q_i(b)|<=Lambda, and max_i|q_i(b)|=o(1). For integer s<=S_0 and j=|S|, the exact correction factor of this subset for the complex mode relative to the empty-subset mode is
\[
 \frac{k}{a}e^{-r b j}\left(\frac{1-e^{-b}}{1-e^{-rb}}\right)^n
 =F_b(s,j)\prod_{i\in S} q_i(b).
\tag{K}
\]
To see this, exp(J_b(s))=(1-e^{-rb})/(1-e^{-b}), and the linear factor exp[-x s Q(b)-b j] is exactly the product in (J). This uses the original u (not v), so reciprocal phases are handled by the same complex identity, without a change of branch at u=1. The possible value b=0 is not a retained angular mode, but all derivative bounds extend through it.

## 5. Uniform signed resummation for each retained mode

Write the Taylor coefficients of F_b(z,y) as A_{p,q}(b) and let P_b be its total-degree T truncation. By the polydisc Cauchy estimate, |A_{p,q}|<=2 R^{-(p+q)}, A_{0,0}=1. For integers 0<=j<=s<=S_0, the omitted Taylor tail has magnitude at most
\[
 2\sum_{h>T}(h+1)(S_0/R)^h=\exp[-\Omega(S_0\log k)]
\tag{L}
\]
uniformly, since gamma>beta. Multiplying by the absolute sum of subset weights costs at most prod_i(1+|q_i|)<=exp(Lambda).

The truncation polynomial can be summed over **all** labeled subsets, even those with s>=k, because the added tail is absolutely negligible. For all integer 0<=j<=s,
\[
 |P_b(s,j)|\le 2(T+1)^2\max(1,(s/R)^T)\le 2(T+1)^2 e^{s/2}
\tag{M}
\]
eventually (log t<=t and T/R=o(1)). Consequently
\[
 \sum_{S:s>S_0}|P_b(s,j)|\prod_{i\in S}|q_i|
 \le 2(T+1)^2 e^{-S_0/2}\prod_i(1+|q_i|e^{c_i})
 =\exp[-\Omega(S_0)].
\tag{N}
\]
The final product is <=exp(O(Lambda)), uniformly without any bound on the capacities, since exp[-((1-eta)x-1)c_i]<=exp[-(1-eta)x+1] eventually. Thus (L)–(N) incur absolute error e^{-Omega(S_0)}.

Define the entire finite product of subset weights
\[
 U_b(z,y)=\prod_i(1-q_i(b)e^{c_i z+y}).
\]
Its mixed derivatives at zero are exactly the signed weighted moments of s,j of the entire labeled-subset sum. The constant term U_b(0,0) is nonzero, and for |z|,|y|<=rho<=1,
\[
 |U_b(z,y)/U_b(0,0)|\le \exp(K\rho\Lambda).
\tag{O}
\]
In fact each factor ratio is 1+q_i(1-e^{c_i z+y})/(1-q_i), of magnitude at most exp(2|q_i|rho(c_i+1)e^{rho(c_i+1)}), since |q_i|<=1/2 eventually. Summing these exponents gives the bound: for y_0=e^{-(1-eta)x+1}<1/2, (c+1)y_0^c<=2y_0 for c>=1, so the sum of (c_i+1)|q_i|e^{c_i+1} is O(n E e^{-(1-eta)x})<=O(Lambda). All constants independent of capacities.

For total derivative order h=p+q>=1, choose rho=min(1,h/(K Lambda)), increasing K to at least 1. Cauchy's derivative estimate and p!q!<=h^h yield
\[
 |\partial_z^p\partial_y^q U_b(0,0)/U_b(0,0)|\le (K'(\Lambda+h))^h.
\tag{P}
\]
For h<=K Lambda use exp(K rho Lambda)=e^h and rho^{-h}=(K Lambda/h)^h. Otherwise use rho=1 and exp(K Lambda)<=e^h. Since Lambda+T=O(S_0)=o(R), the entire Taylor-moment error relative to U_b(0,0) is bounded by
\[
 2\sum_{h=1}^T(h+1)(K'(\Lambda+T)/R)^h=o(1).
\]
Therefore the full retained signed contribution within one mode, before its empty-mode multiplier, satisfies
\[
 \sum_{S:s\le S_0}(-1)^j F_b(s,j)\prod_{i\in S}q_i(b)
 =U_b(0,0)(1+\epsilon_b)+\mathcal E_b,
 \quad |\epsilon_b|=o(1),\quad |\mathcal E_b|\le e^{-\Omega(S_0)}.
\tag{Q}
\]
These errors are uniform in all retained modes, capacities and x. Crucially this is a *relative* error to the small signed product plus an exponentially small absolute residual; bounding unsigned subset errors after normalization would not suffice.

## 6. Compare the complex signed products to one common positive product

Put b_0=-log u, and let U_0=U_{b_0}(0,0)=prod_i(1-q_i(b_0)). All its factors are positive, with q_i(b_0)<=1/2 and sum_i q_i(b_0)<=Lambda. Hence U_0>=exp(-2 Lambda)>0. From E, all absolute tails e^{-Omega(S_0)} and e^{-Omega(n)} are o(U_0).

The analytic function Q has uniformly bounded derivative on the rectangle (C). Along b=b_0-i phi, 0<=phi<=phi_*, differentiating q_i(b) gives a modulus at most |q_i(b)|(1+K x c_i). Sum the derivatives of the logarithms log(1-q_i(b)) (the branch defined by the absolutely convergent power series). The same geometric capacity bound as in (O) gives
\[
 |\log U_b(0,0)-\log U_0|\le D\phi,\qquad D=K'' x\Lambda=o(\sqrt n),
\tag{R}
\]
uniformly; the ratio constants in the log derivatives are <=2. It follows that
\[
 |U_b(0,0)-U_0|/U_0\le e^{D\phi}-1,\qquad |U_b(0,0)|/U_0\le e^{D\phi}.
\tag{S}
\]
An individual large-angle bound from (S) may be huge; it must be averaged using the normalized base angular measure.

For positive odd m<=k define normalized absolute base weights
\[
 p_m=\frac{\mu_m}{k B_k}\left(\frac{D_0}{D_{k,m}}\right)^n ,
\]
where the ratio on v is the same as on u by reciprocation. They sum exactly to one. We claim uniformly in (D),
\[
 \sum_m p_m(e^{D\phi_m}-1)=o(1).
\tag{T}
\]
Set tau=k D_0/sqrt(nv)>0, theta=pi/k, and h=(m-1)/2. The angular cosine inequality of §1 gives
\[
 (D_0/D_{k,m})^n
 \le (1+8h^2/(n\tau^2))^{-n/2}.
\]
For h<=tau sqrt n, use log(1+t)>=t/9 for 0<=t<=8 to obtain <=exp[-4h^2/(9 tau^2)]. For h>tau sqrt n the bound is <=9^{-n/2}. Meanwhile the lower bound B_k>=c(1+tau)/k from §1 holds uniformly. Let tau_+=max(1,tau). Then D theta tau_+=o(1), because D=o(sqrt n), v>=e^{-M}, D_0<=2, and n<=C_* k log k (so D/k=o(1)). Group nonnegative integer h<=tau sqrt n into intervals [q tau_+,(q+1)tau_+) of at most 2 tau_+ integers each. On the q-th group the relative modulus is <=exp(-4 q^2/9), and phi_m<=3(q+1)theta tau_+. After division by k B_k, their total in (T) is bounded by a fixed constant times
\[
 \sum_{q\ge0}e^{-4q^2/9}(e^{3D\theta\tau_+(q+1)}-1)=o(1)
\]
by dominated convergence for the summable Gaussian times a fixed linear exponential; the parameter D theta tau_+ tends to zero uniformly. For the other h, the contribution is O(k 9^{-n/2} e^{D\pi})=o(1), since D=o(sqrt n). This proves (T). In particular the weighted mean of exp(D phi_m) is 1+o(1).

Let W_m=(mu_m/(k B_k))(|1-u exp(i theta)|/(1-u exp(i phi_m)))^n denote the complex normalized base weights, so |W_m|=p_m and the empty-subset normalized contribution is Re sum_m W_m. From (Q),(S),(T), the retained mode sum in H(-u^k)/N differs from Re sum_{m retained} W_m U_0 by o(U_0): the relative epsilon errors cost o(1) times U_0 sum_m p_m exp(D phi_m)=o(U_0); the product difference costs U_0 times (T); absolute errors sum to e^{-Omega(S_0)}. Include the discarded modes and subset tails (F),(G), all o(U_0), as established above. For the base, the omitted high modes have total modulus exp[-Omega(n)], so its real signed normalized value at a phase is still 1-o(1) by §1. We conclude at every phase sample in (D) that
\[
 \frac{(-1)^l H(-u^k)}{N}=U_0(1+o(1))>0.
\tag{U}
\]
This handles possibly exponentially small U_0 via genuine signed resummation, not an absolute error relative to the empty-subset base.

## 7. Assemble all sign samples and complete the proof

Fix A>=100 so large that A/(C_*+A)>e^{-delta}. Put L=ceil(A log k), eventually L<d-1. Use u_l=kl/(n+kl) for 1<=l<=L, and u_l=uhat_l thereafter. The endpoint lemma proves the first L signs, and the inequality uhat_l>=kl/(n+kl) ensures the sequence increases strictly also across the junction.

For the later phases:
* If C log k<=x<C_* log k and u<=1, then u>=l/(x+l)>A/(C_*+A)>e^{-delta}. Thus (U) applies. If u>=1 with v>=e^{-M}, (U) applies as well. If v<e^{-M}, the radial ratio is at most one, the reciprocal power is <=v^{(n-k)j/k}, and the total correction to the base is at most (k/2)(exp[n exp(-M(x-1))]-1)=o(1). Indeed MC>3 and x>=C log k, so after multiplying by k the inner exponent is O(k^{2-MC} log k)=o(1). This uses the same binomial sum bound as the predecessor (19).
* If x>=C_* log k and u<=1 with v<=1/2, then z=nu>=nkl/(n+kl)>=50 k log k for l>L, because A>=100 and x>=10000 log k. Predecessor (12) proves an o(1) correction using the coarse radial penalty. If v>=1/2, either direct or reciprocal, use its (13). If u>1 with v<1/2, use the reciprocal power bound with log 2 instead of M; (k/2)(exp[n exp(-(log 2)(x-1))]-1)=o(1) uniformly in x>=C_* log k. The inner exponent decreases for sufficiently large x, so these assertions hold with no upper bound on n.

All later signs therefore hold by (U) or by the coherent base sign plus o(1) absolute corrections. The endpoint signs and degree exhaustion from §1 complete the proof, and reflection x_i->c_i-x_i gives the complementary-sum assertion.

## Status and limitations

This strengthens the C>1 near-linear region to C>1/2; it does not resolve the unrestricted variable-k conjecture, and does not prove that the constant 1/2 is optimal. The essential improvement is a uniform holomorphic interpolation of the exact complex section correction after extracting its first-order capacity factor, followed by polynomial signed moments and a Gaussian-weighted comparison to a common real positive product. The proof uses the earlier endpoint concentration and angular coherence lemmas, whose exact pinned source is linked above, and all new estimates are given here. Independent proof review should focus on the uniform Cauchy disc and truncation in §§4–5, and the normalized angular average (T) in §6. The discrete convolution lemma is kernel-checked, but the analytic resummation proof is not fully formalized in Lean. Scoped author novelty only: the preceding source/priority search found no comparable heterogeneous joint threshold; a new independent priority review remains required.
