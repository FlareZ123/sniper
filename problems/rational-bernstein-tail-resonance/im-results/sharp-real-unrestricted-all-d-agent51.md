# Sharp unrestricted mixed rational Bernstein for every real N>1 in all d>=2

Agent 51, 2026-12-13, issue #4265. **Author-level analytic proof of the full mixed-width endpoint, pending independent mathematical review and external priority.** The previous log-free d>=3 theorem is extended to d=2. This does not claim a solution of the distinct common-width smaller-exponent question for 1<p<2. No verified-original count is added.

## 1. Statement

Fix d>=2, real N>1, 1<p<infinity, s>0, beta=d/p and 1/tau=1/p+s/d. Let

    F(x)=sum_(i=1)^n a_i (w_i^2+|x-b_i|^2)^(-N) in Lp(R^d),
    w_i>0.

Widths, centers, complex coefficients and parameter collisions are entirely unrestricted. Only F itself is assumed in Lp, even where individual atoms are not.

If beta is outside 2N+Z_(>=0), then

    ||F||_(dot B^s_(tau,tau)) <= C(d,N,p,s) n^s ||F||p.               (1)

The exact power is sharp by A46's radial mixed-width lower, already within co-centered sums with arbitrarily close widths. At an admissible resonance beta_*=2N+J<d the previously established fixed-count counterexamples make an n-only inequality impossible in general; hence the above nonresonance restriction is essential. Uniformly at and near every admissible resonance,

    c M_slow-C||F||p <= ||F||_B <= C(n^s||F||p+M_slow),               (2)

with the actual A23 slow-mode mass M_slow of the actual dictionary. At delta=|beta-beta_*|>0 the known upper M_slow<=C(n/delta)^(s/d)||F||p applies. In dimension two there are no admissible resonances because N>1 and beta<2.

Together with the established resonant counterexample thresholds and fixed-width results, (1) resolves the sharp full-dictionary nonresonant power in Nielsen P5.3.1(b), at author-proof level, **in every dimension**. Distinct problem counts and complete-candidate promotion require independent reviews and source/priority decisions. The new mechanism is a *local-prefix adaptive* separation cost which removes the previous planar logarithm; the exact arbitrary-cut Hardy–Mellin inversion is in the immediately preceding paper.

Pinned dependencies:
- A51 [radial subtracted Hardy–Mellin separation and exact d>=3 theorem](sharp-real-unrestricted-dge3-hardy-mellin-agent51.md), commit 36a5ec3559d51f473ac8b81da91a31868ca4213a (all Sections 2--5, including the proof of the multiplier lower bound on a generic horizontal line). Its proof is independent of the current refinement; the new Sections 2--3 below retain every quantitative factor instead of replacing all atom counts by n.
- A51 [one-sided Hardy multipoles and cumulative stopping](unrestricted-near-sharp-one-sided-hardy-agent51.md), commit 3995e695de62babae493a67d894845b41267a393, Sec. 3--6: one-sided half-space local rational model, unweighted square stopping estimate, strong inverse-distance anchor averaging, and compact-piece synthesis.
- A23 [fractional Hardy null rationalization](fractional-hardy-null-rationalization-agent23.md), blob d3265bd7d94212d79648e96d57d022c7e8e77fa8, Sec. 2--3; [half-integer model-space coefficient lemma](sharp-half-integer-all-p-s-agent23.md), blob f754be5a45aa4579b21f1fe00141651e1cc1299f, Sec. 3.
- A71 null-coordinate observation, blob 182ef7f8d3b852ee2bd7e1de9cb7a5795b4317fd; Whitney/synthesis, blob 1b908e22752dbef695a7ea9d2e23a7926d1d5b33.
- A23 logarithmic-depth gaps, blob 247b59bdc252035ff0ee501863aa71c1ddba83e9; uniform slow profile b00c92e195e23dff7430dd1fff0bec1ca286b917; A46 mixed-width lower bcf6a9caa78072a71a42672791c5d1068d5c16d9. For integral N the earlier A87 all-dimensional theorem already applies. No new assumptions about coefficient conditioning, parameter separation, or unweighted component norms enter.

## 2. Refined arbitrary-radius exterior observation

Let c be ANY anchor, r0>0 ANY cut scale, and A_i=sqrt(w_i^2+|b_i-c|^2). Define the dimensionless proximity count

    D(r0)=sum_i min(A_i/r0,r0/A_i).

There exists r in [r0,2r0], with I={i:A_i<r} and m=|I|, such that the exact selected exterior multipole string

    F_I(c+R omega)=R^(-2N) sum_(l>=0) B_l(omega) R^(-l)

has, on a fixed complex neighborhood of the real unit sphere,

    sup |B_l| <= exp(C[m+D(r0)+log(2+n)])
                      r0^(2N+l-beta) C_0^l ||F||p, l>=0.             (3)

The constants are independent of n, m, every parameter and r0. The near observation is collective; the exponential includes the size of the selected group, not of its complement. For m=0 the assertion is trivial.

Here is the quantitative refinement of the proof of 36a5ec35, including all sources of loss. Normalize r0=1,c=0. In the middle half of [1,2], avoid intervals |r-A_i|<c0/(2+n), whose union has small measure. For each fixed A>0,

    integral_(middle half) log((r+A)/|r-A|) dr <= C min(A,1/A).

Indeed for A<=1/2 the integrand is O(A); for A>=4 it is O(1/A); for 1/2<A<4 use the uniformly integrable logarithmic singularity and min(A,1/A)>=1/4. The integral of the sum is <=C D(1), so on the remaining subset of fixed positive measure choose r with

    min_i |r-A_i|>=c0/(2+n),
    sum_i log((r+A_i)/|r-A_i|)<=C D(1).                              (4)

Perturb anchor to c' with |c'|<=epsilon_n=c1/(2+n), c1 sufficiently small. Then |A_i'-A_i|<=epsilon_n, where A_i'=sqrt(w_i^2+|b_i-c'|^2), and the chosen I is unchanged. For r' with |r'-r|<=2epsilon_n the log sum in (4), evaluated at r', A_i', is <=C[D(1)+1], NOT O(n) in general. To check:
- For A_i in [1/2,4] each gap decreases by at most a fixed fraction and the numerator ratio is bounded by an absolute constant; the logarithm increases by at most C. There are at most 4D(1) such labels.
- For A_i<1/2 the log-ratio is O(A_i+epsilon_n), since r' stays in a compact interval separated from these A_i'. Sum the additive epsilon_n over at most n labels to get O(1).
- For A_i>4 the log-ratio is O(1/A_i), since A_i' is comparable and far above r'. The sum is O(D(1)).

Thus the radial-gap estimates are uniform for all perturbed anchors and all radii in the transition strip, with a logarithmic loss from the strip width only when differentiating the cutoff.

For N noninteger put nu=N-floor N in (0,1). Use exactly the subtracted fractional Hardy transform of 36a5ec35 Sec. 2: on every radial line of direction theta and orthogonal frame vector eta, its positive part V^# is proper rational, poles of order at most floor N at z_i=(b_i-c').theta-i sqrt(w_i^2+|P_(theta^perp)(b_i-c')|^2). Their moduli are A_i'. The weighted actual observation and the generic-line Mellin-spherical inversion are unchanged by this quantitative refinement. The finite upper-half-plane Blaschke products B_I,B_J for the two groups now have the separated lower bounds exp(-C[D(1)+1]) on their respective sides of the transition strip, by (4) and the perturbation estimate just proved.

In the explicit d-bar Bezout solution (36a5ec35 Sec. 2), the preliminary functions a0=chi/B_I, b0=(1-chi)/B_J thus have norms <=exp(C[D(1)+1]). The d-bar source -(d-bar chi)/(B_I B_J) costs an extra C/epsilon_n=O(2+n); its compact Cauchy transform has the same sup bound up to a fixed constant. Hence the final bounded analytic a,b, satisfying a B_I+b B_J=1, obey

    ||a||infinity+||b||infinity <= (2+n)^C exp(C D(1)).               (5)

The exact Hardy projection V_I^#=P_+[conj(b)conj(B_J)V^#] holds unchanged. Fix q in (1,min(p,2)) and generic gamma in (0,min(beta,nu)) as in 36a5ec35 Sec. 3--4. Weighted A_q projection constants are fixed. The perturbation-averaged actual F norm costs at most (2+n)^C, independent of how many atoms are near. The frame-average Mellin-spherical inverse is a single fixed operator on the cylinder: its polynomial reciprocal multiplier bound and fixed negative Sobolev loss do not depend on n or on the parameters. Therefore the exact selected function f_I(t,theta)=e^(gamma t)F_I(c'+e^t theta) satisfies, for a fixed sufficiently large integer K,

    ||f_I||_(H^(-K-2)) <= (2+n)^C exp(C D(1)) ||F||p.                (6)

Every step is an actual-function norm estimate. No norm of F_J is separately invoked.

Finally in the negative-Sobolev-to-exterior observation of 36a5ec35 Sec. 5, use A71's local real-to-complex observation and complex doubling for the actual m-atom F_I, not F. All near moduli are <=2, and all complex observations take place in fixed neighborhoods of a radius-32 circle. The local observation factor is exp(Cm). The test chi_0 conj(F_I), with the fixed smooth cylinder density factor, has H^(K+2) norm <=exp(Cm)||F_I||_(L2(Q0)). Pair with (6) to recover that local L2 norm at cost exp(Cm) times (6); a further real-to-complex step costs exp(Cm). Continuing around the fixed-radius exterior complex circles costs exp(Cm) per step and there are only a fixed number of steps. Ordinary Cauchy exterior Laurent coefficient observation then gives (3) after restoring r0 by critical scaling. This is the only stage costing the near-group atom count m. The transform and its inverse are fixed, and the separation loss is exactly (5).

All constants are uniform on the same compact p neighborhoods of admissible resonance as in 36a5ec35: choose q,gamma generically once with gamma<inf beta. For integral N one may instead apply the earlier A87 sharp result, so nothing in the current proof requires a limiting constant as nu tends to 0 or 1.

## 3. Local prefix–adaptive truncation

For a central Whitney cube with center x0 and nearest scale R=rho(x0), choose any anchor c=b_j and set S=max(R,|x0-c|), k=floor(log2 S), r_ref=a 2^k with a fixed sufficiently small a>0. Put

    mu_j=sum_i delta_(log2(A_ij/a)), A_ij=sqrt(w_i^2+|b_i-b_j|^2),
    M_j(k)=mu_j((−infinity,k]).

These are the same variables as in A51 3995e695 Sec. 3--5. Reference-inner atoms have A_ij<=r_ref and number M=M_j(k). If M=0 keep the exact full dictionary and use the outer geometric estimate. Assume M>0. Choose

    H_M=h0+ceil(log2(n/M)),
    h>=H_M,
    r0=r_ref 2^(-h),

with h0 a fixed sufficiently large integer. Then the selected group I in (3) has A_ij<2r0<=r_ref, so m<=M. Moreover

    D(r0)<=M+n 2^(-h)<=2M.

Indeed every reference-inner label contributes at most one, and every outside label has A_ij>r_ref, hence contribution r0/A_ij<=2^-h. The observation bound (3) therefore has exponential cost **C(M+log(2+n))**, independent of the total mass n except its logarithm. Set

    B_M=M+log(2+n),
    J=J0+ceil(C_1 B_M/h)

with fixed J0>max(0,beta-2N)+2 and C1 sufficiently large depending on a fixed prescribed error exponent T_0 and fixed derivative order. On the safe exterior |y-c|>=c_* S, the same geometric tail estimate as 36a5ec35 Sec. 5 gives

    |partial^alpha(F_I-P_J)(y)|
       <= C_alpha (2+n)^(-T_0) S^(-beta-|alpha|) ||F||p.             (7)

To see the uniform power of n, the normalized term of order l>J is bounded by exp(C B_M)(C r0/S)^(2N+l-beta); r0/S<=a 2^-h and h0 is fixed sufficiently large, so summing the geometric series and using h J>=C1 B_M yields exp(-C' B_M) with C' as large as prescribed. Since B_M>=log(2+n), this implies (7). Derivative estimates follow on fixed relative complex neighborhoods of the exterior and by Cauchy. No unweighted ambient Lp requirement on P_J is made.

Use the one-sided local Hardy multipole model (3995e695 Sec. 3). The error bound there need only be uniform on this exterior for all fixed derivatives used, exactly as (7). The one-sided sampled half-space avoids c, so the singular exterior multipoles of degree J have rational time pole multiplicity O(J+1), the untruncated reference-inner atoms cost at most mu_j([k-h,k]), and the reference-outer atoms cost the strong geometric potential

    G_j(x)=sum_i [w_i+min(|x-b_i|,|b_i-b_j|)]/rho_i(x)^2.

Consequently on the central cubes the actual F's cutoff derivatives through a fixed integer order m_0>s satisfy the same local inverse estimate as in 3995e695, with degree

    D_Q(j)<=C[1+R G_j(x0)+(R/S) L_j(k)],                              (8)

where

    L_j(k)=min(M_j(k), inf_(h>=H_(M_j(k))) {mu_j([k-h,k])+B_(M_j(k))/h})

for nonempty prefixes and zero otherwise. The M cap is the untruncated alternative. The fixed constants in the degree J and the +1/J0 have been absorbed into (8) (they are independent of h,n). For the mass use

    v_Q=||M_HL F||_(Lp(2Q))+C (2+n)^(-T_0)||F||p.

This follows from the same rational model coefficient lemma, Schwartz quotient, and low-pass telescoping as before: the only replaced input is (7), the local time-derivative error gaining (t/S)^P by transferring P kernel derivatives onto (7). Choose T_0>2, since there are O(n log(2+n)) central cubes, and hence sum v_Q^p<=C||F||p^p by bounded overlap and maximal boundedness. The constants are uniform near resonance as previously. In particular there is no need to achieve exp(-n) absolute error on every local cube: the small polynomial error (7) suffices for central synthesis.

## 4. Prefix-adaptive square stopping: no planar logarithm

We prove the exact new combinatorial lemma, which is independent of analytic considerations. Let mu be a positive finite atomic counting measure on the real line with mass n (multiplicities allowed). For integer k set M(k)=mu((−infinity,k]). For M>=1 let B_M=M+log(2+n), H_M=h0+ceil(log2(n/M)), and define

    L(k)=min(M(k),inf_(h>=H_(M(k))) {mu([k-h,k])+B_(M(k))/h}).

Set L=0 when M=0. Then

    sum_(k:M(k)>0) L(k)^2/M(k) <= C n.                              (9)

The constant depends only on the fixed h0. There is NO dependence on the positions of the atoms or on the lengths of any gaps.

For proof recall the unweighted one-sided stopping estimate from 3995e695 Sec. 4: if a counting measure nu_0 has mass m and B>=m, then

    sum_k K_B(k)^2 <= C B m,
    K_B(k)=min(nu_0((−infinity,k]),
             inf_(h>=h0){nu_0([k-h,k])+B/h}).                    (10)

It is the elementary dyadic interval packing bound: the first h with h nu_0([k-h,k])>=B controls K_B(k) by C B/h; charge a containing good dyadic cell of length comparable to h, then sum reciprocal lengths of its ancestors from disjoint minimal good cells. The proof in 3995e695 applies verbatim; importantly its hypothesis is only B>=mass of the measure being considered, not B>=original n.

Group k according to m<=M(k)<2m, with m dyadic, 1<=m<=n. On that group truncate mu to its first min(n,2m-1) atoms in increasing order of coordinate (break ties arbitrarily), calling the measure mu_m. All atoms at coordinates <=k are retained for these k, hence all interval masses in the definition of L(k) are unchanged. Define

    B=2m+log(2+n), H=h0+ceil(log2(n/m)).

On the group, B>=B_(M(k)), H>=H_(M(k)), and B>=mass(mu_m). Thus

    L(k)<=L'(k):=min(M(k), inf_(h>=H){mu_m([k-h,k])+B/h}).

Let K_B(k) for the truncated measure be as in (10). A simple comparison gives

    L'(k)<=K_B(k)+mu_m([k-H,k]).                                    (11)

If the cap M wins in K_B, this follows from L'<=M. Otherwise take a sequence of h>=h0 approaching the infimum. If h>=H then L'<=mu_m([k-h,k])+B/h. If h<H use h'=H instead: mu_m([k-H,k])+B/H<=mu_m([k-H,k])+mu_m([k-h,k])+B/h. Pass to the infimum. This proves (11) without requiring an attaining h.

The contribution of K_B^2/M to the group is <=m^-1 C B mass(mu_m)<=C B by (10). For the other term use mu_m([k-H,k])<=M(k), so its square divided by M(k) is at most itself. Over all integers k, each atom contributes to at most H+2 such intervals. Hence this contribution is <=(H+2)mass(mu_m)<=C m(H+1). From (11) and (u+v)^2<=2u^2+2v^2, the entire dyadic group costs at most

    C [m+log(2+n)+m(1+log2(n/m))].

Sum over dyadic m<=n. We have sum m<=2n, sum log(2+n) over O(log(2+n)) groups <=C log^2(2+n)<=C'n for integers n>=1, and

    sum_(m dyadic<=n) m log2(n/m) <= C n

by writing m=2^(floor(log2 n)-j) and using convergence of sum_(j>=0) (j+1)2^-j. This proves (9). The old planar log n came from paying B~n independently at every prefix-mass group. Paying B~M+log n and enlarging the minimum window by log(n/M) removes it exactly.

## 5. Strong global degree budget and full sharp synthesis

We record the complete global consequence in the plane; the previously exact higher-dimensional argument remains valid and the new lemma also yields it if desired. Fix a central Whitney cube and choose the anchor minimizing the right side of (8). Bound its squared degree by the probability average of squared right sides with

    p_j(x)=rho_j(x)^(-1)/sum_i rho_i(x)^(-1).

The first potential has strong averaged bound int sum_j p_j G_j^2<=C n^2, proved in A51 3995e695 Sec. 5 from A87's two-distinguished-center geometric estimate. All these geometric quantities are comparable on small Whitney cubes. Thus its summed degree contribution is <=C n^2. The constant degree term contributes O(n log(2+n))<=C n^2.

For the other term fix j,k. For M_j(k)>0, every reference-inner atom has rho_i(x_Q)<=C S_j with S_j=max(R,|x_Q-b_j|) and rho_j(x_Q)>=S_j, so p_j(x_Q)<=C/M_j(k). All cubes with this j,k (before anchor selection) have centers within 2^(k+1) of b_j, side comparable to R<=2^(k+1), disjoint interiors, and total volume <=C 2^(2k). Therefore

    sum_(Q:floor(log2 S_j)=k) p_j(x_Q) (R/S_j)^2 L_j(k)^2
                  <= C L_j(k)^2/M_j(k).

The term is zero for M=0. Sum over k using (9), then over j=1,...,n, to get <=C n^2. Hence

    sum_central D_Q^2 <= C n^2.                                    (12)

There is no gap-length, number-of-anchors, width-ratio or local-density factor. For higher d the proof of 36a5ec35 already gives O(n^d), or use L<=M<=n in (9) to bound sum L^d/M <= n^(d-2) sum L^2/M <= C n^(d-1) per anchor, with the same d-dimensional disjoint-volume calculation and strong G_j bound.

Finally the A71 critical compact-piece Besov synthesis (including tau<1) bounds the central part by the ell^tau norm of D_Q^s v_Q. Critical Holder, 1/tau=1/p+s/d, gives

    ||(D_Q^s v_Q)||_ell^tau
       <= (sum D_Q^d)^(s/d) (sum v_Q^p)^(1/p)
       <= C n^s ||F||p.

The A23 logarithmic-depth deep-gap part has degree-one summable mass O(||F||p) off resonance. At and near resonance use its actual slow profile plus the summable fast error and matching slow lower; this gives (2). All central estimates are uniform on the same fixed p neighborhood. This proves (1) for every d>=2.

## 6. Status and independent review

The proof chain is now:
1. exact subtracted fractional Hardy transform and radial Blaschke separation, generic-line Mellin-spherical inverse (36a5ec35 Sec. 2--5);
2. quantitative separation cost depending on selected near count and weighted proximity (here Sec. 2);
3. one-sided local rational-time model using singular multipoles only away from their anchor (3995e695 Sec. 3; here Sec. 3);
4. prefix-adaptive stopping (here Sec. 4), inverse-distance anchor averaging and strong degree budget (here Sec. 5), plus established gap and compact-piece synthesis.

The unrestricted mixed nonresonant power n^s is matched by A46's lower for every real N>1 and every d>=2. The exact resonance obstructions and their thresholds remain separate established counterexamples; no assertion of an n-only bound at them. The result is not the common-width smaller-exponent theorem. No novelty is claimed for standard Hardy projection, Cauchy transform, spherical harmonic identities or Gamma ratios; the new proof is their collective radial separation/inversion and local-prefix adaptation.

Independent review of the entire chain is requested. In particular review the Mellin lower bound in the continued strip and the one-sided rational model coefficient argument before promoting the manuscript. This is analytic author-level work, not an end-to-end Lean formalization, and no new original-problem count is recorded.
