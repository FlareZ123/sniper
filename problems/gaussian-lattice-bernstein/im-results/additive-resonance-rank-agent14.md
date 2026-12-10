# Sharp additive resonance dependence for arbitrary-center common-width Gaussians

Agent 14, 2026-12-10, #4264. Independent analytic reconstruction of A19's coarse Hardy theorem (exact blob a1a3867615ab4aab0cbfbab974a58f7ab6dbcc77), with a new sharp quantitative improvement in the dependence on proximity to integer moment resonance. This completes A14's mathematical lower/fine/coarse reconstruction of the fixed-width clause of Nielsen P5.3.1(a). The original mixed-width clause and lattice sharp density are separate unresolved questions; no new verified-original count or external-priority assertion.

## 1. Statement

Let d>=2, s>0, 0<p<1, beta=s/d, gamma=d(1/p-1), 1/tau=1/p+beta, and delta=min(1,dist(gamma,Z))>0. Let S be any nonzero real or complex sum of at most n distinct real-centered common-width Gaussian translates in H_p. Normalize width to one; use a fixed annular Schwartz kernel phi for homogeneous Besov bands and a fixed sufficiently high order Hardy grand maximal G of S. Uniformly for p in any compact subinterval I of (0,1] with gamma noninteger,

    (sum_(dyadic t>=1) t^(-s tau) ||phi_t*S||_tau^tau)^(1/tau)
      <= C [n^(d/2) log(2+n)^(1_{d=2}) + n/delta]^beta ||G||_p.    (1)

Here C depends on d,s,I,phi and fixed grand-maximal convention, not center geometry, n, coefficients, or delta. For d=1 the proof below instead gives n log(2+n)+n/delta inside brackets; no sharp d=1 improvement is asserted.

Combining (1) with [single spatial occupancy fine bands](single-spatial-occupancy-agent14.md) gives, in every d>=2,

    ||S||_{dot B^s_(tau,tau)}
      <= C [n^(1+d/2) + n/delta]^beta ||S||_(H_p).               (2)

The fixed grand-maximal convention can be used as the H_p norm; usual fixed radial maximal or LP conventions are equivalent, with uniform constants on compact p-ranges by the standard Hardy theory. The fine-band proof uses constants chosen from that compact range. The novelty of (1) is that the large arbitrary-center coarse budget is NOT multiplied by a resonance factor. Near any fixed resonance the dependence on delta in (2) is sharp, jointly with n, as shown in section 7.

## 2. Exact smooth localization of distant compact tests

We independently check the only analytic localization input from A19's [smooth Fock amplitude](smooth-fock-amplitude-agent19.md), blob 88fa68531e5a6300eabf00251d8a89fe1a86cfff, and the sharpened distance-dependent derivative used in its coarse companion. Denote the center set by A, D(y)=dist(y,A), P(y,eta)=sum_(c in A)(1+|y-c|^2+|eta|^2)^(-1), and P(y)=P(y,0). With g the unit normalized Gaussian and pi(y,eta) its Weyl packet, construct Schwartz windows r_z, z=(y,eta), with

    <S,pi(z)g>=<S,pi(z)r_z>,
    |partial_y^alpha partial_v^lambda r_z(v)|
      <= C (1+D(y)+|eta|)^(-|alpha|)(1+|v|)^(-L)
                                          exp(-c/P(y,eta)).       (3)

All finite derivative orders and L may be fixed first. The exact construction is worth recalling because derivative scaling, not merely pointwise localization, is necessary. For shifted Bargmann nodes v_i=(c_i-y-i eta)/sqrt(2), let mu=sum |v_i|^(-2), allowing infinity. At small mu set

    H_z(w)=prod_i (1-L_i(w)) exp(L_i(w)),
    L_i(w)=w.dot.conj(v_i)/|v_i|^2.

This vanishes at all shifted nodes. Complexify the real parameters y,eta, extending v_i and its formal conjugate linearly, and replace the denominator by their bilinear dot product. On a complex polydisc of radius c_0 min_i|v_i(z_0)| around any real z_0, with small fixed c_0, all denominators stay comparable in modulus to their real value; hence sum_i |L_i|^2<=C mu(z_0)|w|^2. The elementary canonical-product bound |(1-L)e^L|<=exp(|L|^2/2) and the convergent logarithm series on |w|<=c_1/sqrt(mu(z_0)) hold uniformly on this polydisc. Take the Taylor polynomial Q of 1/H_z through degree K comparable to a sufficiently small fixed multiple of 1/mu(z_0). The inner half-ball remainder is <=C 2^(-K); the outer Fock norm at parameter 1/2 is <=C exp(-c/mu(z_0)) by absorbing the global growth exp(C mu |w|^2) and polynomial bound C(K+1)max(1,(|w|sqrt(mu)/c_1)^K) into a fraction of its Gaussian weight. Thus R_z=1-H_z Q has stronger-Fock norm <=C exp(-c/mu(z_0)) throughout the polydisc and equals 1 at each shifted node for real z.

Complex Cauchy in the parameter gives the same exponential bound with derivative factors (min_i|v_i|)^(-|alpha|). On small mu and its fixed transition region, min_i|v_i| is comparable up to fixed constants to 1+D(y)+|eta|, since it is exactly sqrt(D(y)^2+|eta|^2)/sqrt(2) and is bounded below. For a smooth degree selection take a decreasing smooth theta equal to 1 on [0,1], zero on [2,infinity), small fixed mu_*, the partition chi_big=1-theta(mu/mu_*), chi_j=theta(2^j mu/mu_*)-theta(2^(j+1)mu/mu_*), j>=0. On each chi_j use degree floor(c_2 2^j/mu_*), with constants ensuring the preceding estimates for all mu in its support. Blend with R=1 on the big part. The scalar cutoffs have derivatives O(mu^(-b)); the rational-denominator Cauchy estimate gives derivatives of mu bounded by C mu (1+D+|eta|)^(-|alpha|). Thus the chain and product rules give the same scaled derivative estimates for the blend. It is constant near singular nodes and the combination preserves exact interpolation. On the small region mu comparable to P, on the big region P bounded below, so replace exp(-c/mu) by C exp(-c'/P). The stronger Fock norm controls every fixed inverse Bargmann Schwartz seminorm by geometrically weighted Hermite coefficients. The exact pairing follows from coherent evaluation and unitary Weyl displacement in the original parameter-one space. This proves (3), independently of any weighted amplitude theorem.

Let t>=1, D(x)>=4t, and psi a smooth unit-ball-supported test with sufficiently many fixed derivatives bounded by 1. Write psi_(t,x)(u)=t^(-d)psi((u-x)/t). We claim

    |<S,psi_(t,x)>|
      <= C exp(-c/P(x)^(1/2)) inf_(z in B(x,C_0 t)) G(z),       (4)

for any fixed C_0. Use its STFT synthesis with g, coefficient
a(y,eta)=int psi_(t,x)(y+v) conj(g(v)) exp(-i eta.v) dv, and replace the synthesis window by r_z using (3). The pairing is unchanged. For h(y)=dist(y,B(x,t)), differentiation in y and integration by parts in v give

    |partial_y^alpha a(y,eta)|
      <= C t^(-d-|alpha|) (1+|eta|)^(-B) exp(-c h(y)^2),

where B>d is fixed and sufficiently many psi derivatives were specified. The replaced test is a constant multiple of int a(y,eta) exp(i eta.(u-y)) r_z(u-y)dy deta. For derivatives in u, use the identity partial_u K=-partial_y K+exp(i eta.(u-y))partial_y^(parameter) r_z(u-y) for the packet K, then integrate by parts in y. After finitely many derivatives all terms have alpha derivatives on a and nu-alpha parameter-y derivatives on r_z, with no derivative loss at the fixed window scale.

For the scaled grand-maximal seminorm t^(d+|nu|) sup_u (1+|u-x|/t)^N |partial_u^nu R(u)|, if h<=t then D(y)>=2t so the factor t/(1+D(y)+|eta|) is bounded; if h>t any factor t^N is absorbed by the Gaussian in h. Projection to B(x,t) and triangle inequality give P(y,eta)<=C P(x)(1+h)^2. The inequality A/(1+h)^2+h^2>=c sqrt(A)-C yields exp(-c'/P(x)^(1/2)), retaining fractions of both exponentials. Finally (1+|u-x|/t)^N<=C (1+h)^N(1+|u-y|)^N; choose L>N+d in (3). The remaining y integral of (1+|u-y|)^(-L+N) is uniformly bounded in u, not bounded by the volume of B(x,t). The eta integral converges for B>d. Thus the scaled seminorm of the replacement is at most the right exponential factor, also relative to any z in B(x,C_0t) by weight comparison. This proves (4). All integrations by parts are legitimate for the finite Gaussian sum and the indicated Schwartz bounds.

## 3. Weak dyadic witness count and far cells

A collection of witness balls/cubes E at dyadic scale t_E>=1, volume comparable to t_E^d, with uniformly bounded overlap at each scale, has amplitudes b_E<=t_E^(d/p) inf_E G satisfying

    # {E: b_E>lambda} <= C lambda^(-p)||G||_p^p.                 (5)

Indeed integrate sum_E t_E^(-d) 1_E over qualifying entries; at each point it is bounded by the geometric series times its largest term, which is <=G(x)^p/lambda^p. Each integrated term is bounded below by a fixed positive number. On any subfamily of B entries, decreasing rearrangement gives

    (sum b_E^tau)^(1/tau)<=C B^beta ||G||_p.                    (6)

The constants are uniform on the compact exponent range. We will apply (5) also to any finite sum of fixed-number witness families by the elementary union bound.

Define the unnormalized compact-test supremum F_t(x)=sup_psi |<S,psi((.-x)/t)>| with the same unit-ball test class. Its critical scale contribution is t^(-(s+d)tau) int F_t^tau; note gamma=d/tau-s-d. A dyadic t-cube Q is far if dist(Q,A)>=4t, otherwise near. On a far cube, (4) and comparability of P(x) with P(z_Q) for its center z_Q imply

    t^gamma sup_Q F_t <= C exp(-c/P(z_Q)^(1/2)) t^(d/p) inf_Q G.

The comparability uses that all distances to centers exceed 4t, and the cube diameter is sqrt(d)t. To count the weighted amplitudes let V(u)=|{x:P(x)>=u}|. For 0<u<=n truncate each inverse-square kernel at radius sqrt(2n/u); the outside sum is <=u/2, so Markov gives

    V(u)<=C (n/u)^(d/2) log(2+n/u)^(1_{d=2})     (d>=2).

This is just the radial integral of (1+|x|^2)^(-1) through that radius, times 2n/u. For u>n the set is empty. The number of far cubes over all dyadic t>=1 with P(z_Q)>=u is <=C V(cu) sum_t t^(-d)<=C V(cu). Group exp(-c/P^(1/2)) in tiers (exp(-j-1),exp(-j)], j>=0. Each tier count is at most C B_0(1+j)^D for fixed D, B_0=n^(d/2) log(2+n)^(1_{d=2}). Apply (6) on each tier, multiply by exp(-j), sum tau powers. The far-cell contribution is <=C B_0^beta||G||_p, without delta dependence.

## 4. Near cells, compressed geometry, and short scales

Fix L>8+sqrt(d). At each dyadic t connect centers of distance <=t/16. Components merge monotonically, and there are at most 2n-1 different component sets. A component C is good when diam(C)<=t/4 and its external center distance exceeds 64Lt. For a fixed component set this holds on a consecutive interval of dyadic levels (possibly empty or infinite), since its existence is an interval, the diameter constraint eases and the separation constraint tightens. Choose a fixed anchor a_C within each C.

If a point a belongs to a bad component, there is another center b at distance in (t/16,(64L+1)t]: if diameter fails, follow a component path from a to distance >t/8 and stop at first crossing, and if separation fails while diameter holds, use a nearest external pair and the diameter bound. The total number of near cubes within 4t of a bad center over ALL scales is O(n). To check this, use the 3^d nested shifted dyadic grids whose level-j relative shifts are (-1)^j theta, theta in {0,1/3,2/3}^d; the coarse shift minus the fine shift is an integral multiple of the fine cell side. The two centers share a cube of side a sufficiently large fixed dyadic multiple of t in at least one of these grids (in each coordinate choose a boundary family avoiding the coordinate interval, which is shorter than one third of the cell side). At a sufficiently small fixed dyadic multiple of t they cannot share a cube. The first splitting ancestor is an occupied branching cube of side comparable to t. Charge the near cube to it; each branching cube has only O_d(1) candidate comparable scales and nearby near cubes. Each grid has at most n-1 occupied branching cubes, by the child-count telescope on finite level ranges then monotone limit. This argument requires no diameter or minimum separation.

On any near cube the ordinary grand maximal bound gives t^gamma sup F_t<=C t^(d/p) inf_Q G. Use (6) for the O(n) bad near cubes. Also treat ALL near cubes at t<=T sqrt(n), T a fixed large constant below: at each scale their number is O(n), so across these scales O(n log(2+n))<=C B_0 for d>=2. Thus short scales cost no delta factor. For the remaining good near cubes t>T sqrt(n), each cube lies within B(a_C,Lt) for a good component C; these balls at a given t are disjoint for distinct C, even with radius 3Lt. Reduce the remaining contribution to the sum of (t^gamma sup_(x in B(a_C,Lt)) F_t(x))^tau over large good intervals. At most 2n-1 such intervals remain, each consisting of consecutive t_l=2^l t_0, l=0,...,K, finite or infinite, and t_0>T sqrt(n).

## 5. Rapidly decaying forcing on large good intervals

Choose a smooth radial cutoff chi equal to 1 on B(0,L+2) and supported in B(0,2(L+2)). Set chi_l(u)=chi((u-a_C)/t_l), nu_0=chi_0 S, nu_l=(chi_l-chi_(l-1))S for l>=1. For tests centered within B(a_C,Lt_r) of radius t_r the pairing with S is exactly the pairing with chi_r S=sum_(l<=r)nu_l. No Gaussian tail is discarded.

Fix a constant B_1>2(L+2)+1 and define b_l=t_l^gamma times the supremum of |<nu_l,psi((.-a_C)/t_l)>| over B(0,B_1)-supported tests with C^M norm <=1. At l=0 this is at most C t_0^(d/p) inf_(B(a_C,t_0))G. At l>=1 the support of the cutoff difference is in the annulus (L+2)t_l/2<=|u-a_C|<=2(L+2)t_l, at distance >=c_L t_l from EVERY center by goodness. Cover the normalized annulus by finitely many balls of fixed small radius epsilon, with a smooth partition of unity, so the scaled ball centers z_j have D(z_j)>=4 epsilon t_l. Choose T>=1/epsilon. Multiplying the test and cutoff by each partition function gives a test at scale epsilon t_l with uniformly bounded derivatives. Apply (4) with t'=epsilon t_l. Since P(z_j)<=C n/t_l^2, this yields

    b_l<=C exp(-c t_l/sqrt(n)) B_{C,l}
        <=C exp(-c'2^l) B_{C,l},      l>=1,                   (7)
    B_{C,l}=sum_j t_l^(d/p) inf_(B(z_j,epsilon t_l)) G.

For l=0 define B_{C,0} by its core-ball witness. The family of all B_{C,l} has the weak bound (5) by bounded overlap at any fixed scale, and for each fixed relative level l has at most 2n-1 entries. Thus by (6) its l-slice ell^tau norm is <=C n^beta||G||_p. Summing (7) over l, including l=0, proves

    ||{b_l}||_(ell^tau over all C,l)<=C n^beta||G||_p.          (8)

The crucial change is to start the long-interval recurrence only at sqrt(n) scale. The supergeometric forcing after that point can be removed with no resonance-dependent convolution constant.

## 6. Extract the homogeneous moments before paying resonance

Choose integer J with J+1>max_(p in I) gamma, and test order M>=J+1 and large enough for section 2. For each |alpha|<=J define

    z_l=t_l^(gamma-|alpha|) <chi_l S,(.-a_C)^alpha>,
    a=2^(gamma-|alpha|),     z_l=a z_(l-1)+e_l   (l>=1).

The recurrence is exact, with e_l=t_l^(gamma-|alpha|)<nu_l,(.-a_C)^alpha> bounded in magnitude by C b_l (use a fixed compact monomial cutoff at scale t_l). The family of all z_l satisfies weak (5): test the compact monomial times chi_l and use witness ball B(a_C,t_l), which is disjoint from other good component balls at the same scale. In particular |z_l|<=C||G||_p. Extend e_l by zero beyond the last level if the interval is finite. Define the backward particular solution

    u_l=-sum_(h>=1) a^(-h) e_(l+h).

This converges absolutely by (7), since a^(-h)<=2^(Jh) uniformly in p. Direct index shifting gives u_l=a u_(l-1)+e_l. The supergeometric factor in (7) implies |u_l|<=C sum_(h>=1)2^(-2h) B_{C,l+h} (extend B by zero). This family satisfies weak (5): if the sum exceeds lambda, at least one h term exceeds c lambda 2^(-h/2), and the corresponding shifted B exceeds c' lambda 2^(3h/2). Each shift is injective on its index domain, so use (5) and sum the geometrically decaying probabilities. Also

    sum_(C,l)|u_l|^tau
      <= C sum_(j>=1) exp(-c' tau 2^j)
                 (sum_(h=1)^j 2^(J h tau)) sum_C B_{C,j}^tau
      <= C n^(beta tau)||G||_p^tau,

using tau<1, the l-slice counts, and supergeometric summability uniformly in the compact p range.

Now h_l=z_l-u_l is exactly homogeneous, h_l=a h_(l-1), and its entire family satisfies (5) by union bound on z and u. For each finite interval keep the first ceil(1/delta) terms from the larger end (all terms if shorter); for an infinite decreasing interval keep its first such block, and an infinite increasing interval must have h identically zero by weak boundedness. Successive blocks are dominated pointwise by geometric multiples of retained terms, since 2^(-delta ceil(1/delta))<=1/2. Hence the full ell^tau norm of h is at most C times that of the retained entries. There are O(n/delta) such entries, including the fixed number of moment indices. Apply (6) using the weak bound for h itself, not a separately asserted strong l^p bound:

    ||{z_l}||_(ell^tau over C,l,alpha)
       <= C (n/delta)^beta ||G||_p.                          (9)

This is the sharp resonance gain. In particular one must not sum the general forced recurrence with its near-unit geometric kernel and then bound the forcing in ell^tau: that would pay the larger delta^(-1/tau).

For a compact test at scale t_r centered within B(a_C,Lt_r), Taylor expand about a_C through degree J. On supp nu_l, l<=r, the Taylor remainder after rescaling to t_l and multiplying by a fixed compact cutoff has C^M norm <=C(t_l/t_r)^(J+1). For derivatives of order <=J use Taylor on the derivative; higher derivatives of the polynomial vanish and chain rule supplies at least the same power. The polynomial terms sum to the actual moments of chi_r S. Consequently

    t_r^gamma sup_(x in B(a_C,Lt_r)) F_(t_r)(x)
       <= C sum_(|alpha|<=J)|z_(r,alpha)|
           + C sum_(l<=r) b_l (t_l/t_r)^(J+1-gamma).

The remainder convolution is uniformly geometric because J+1 exceeds the maximum gamma on I. Apply tau-subadditivity, (8) and (9). Adding short, bad and far cells gives (1) for compact tests. To pass to the fixed Schwartz LP kernel, split it by a fixed unit-ball partition into translated compact tests with C^M norms <=C_B(1+|j|)^(-B). Choose B times the minimum tau>d and sum tau powers. The scaled factor is exactly t^(-d tau), yielding the stated LP bound. This completes the independent coarse proof and its additive improvement.

## 7. Sharp joint n,delta order near a fixed resonance

Let C_n(p) be the supremum of the critical common-width quotient over nonzero real sums of at most n atoms in H_p. Fix K>=0 and p_K=d/(d+K). In sufficiently small one-sided neighborhoods with gamma noninteger and n sufficiently large depending on d,K,

    C_n(p) ~ [n^(1+d/2) + n/|gamma-K|]^beta,                  (10)

with the below side gamma<K used only for K>=1. The upper is (2). The circular lower in [A12](circular-harmonic-sharp-lower-agent12.md), independently accepted in [A14](circular-growing-radius-agent14.md), supplies n^((1+d/2)beta); its constants can be chosen uniformly on compact p,tau ranges by the Rademacher moments, fixed moment order and bandlimited Hardy estimate. For the resonance lower take A19's [fixed-budget witness](fixed-width-all-nonresonance-agent19.md), exact current blob 7a5cbed399a6998d30e09ab5c57b1f23b3da2a17, section 6. It is a fixed Kth finite difference with K+1 terms from below, or the K+1-near-plus-one-remote divided difference with K+2 terms from above. Its quotient >=c |gamma-K|^(-beta) is uniform by the explicit Taylor plateau and Hardy integral estimates. These lower estimates are direct: on dyadic t in a range of length comparable to delta^-1, the weighted block is bounded below by a constant and the Hardy pth power is O(delta^-1); on the below side the same conclusion follows from the geometric decay of the Kth moment. This includes K=0 from gamma>0.

Replicate that one witness f, with its fixed number n_0<=K+2 of atoms, in M=floor(n/n_0) widely separated translated copies. The Hardy norm is <=M^(1/p)||f||Hp by p-subadditivity of the radial maximal. For any finite set of LP bands capturing at least half the Besov tau-power, the corresponding Schwartz block functions become asymptotically disjoint in L_tau as translations separate. Indeed choose disjoint balls on which each own block captures all but an arbitrarily small tail of its tau-power; the contributions of every other translate on those balls tend to zero in L_tau, and |a+b|^tau>=|a|^tau-|b|^tau. Thus the full quotient of some M-copy sum is >=c M^beta times the single-packet quotient. Translation distances may depend on p,n and the witness; this is allowed in the unrestricted problem. It gives n^beta delta^-beta. The maximum of the two lower bounds is comparable to their sum in the budget raised to beta, proving (10). No claim of a sharp minimal atom threshold uniformly across all n; fixed sufficiently large n is enough for the stated joint asymptotic. At exact integer gamma the prior A18 infinity threshold applies.

## 8. Review and formal evidence

I independently ACCEPT the mathematical argument of A19's coarse theorem a1a3867615ab4aab0cbfbab974a58f7ab6dbcc77 and the required smooth residual component (exact pin above): the complex parameter radius indeed scales with D(y)+|eta|, the replacement test derivatives transfer by y integration by parts, the weighted count is weak rather than an unjustified strong p-sum, the nested branching grid is valid, and the exact cutoff increments retain moment forcing. The new proof replaces its final resonance-dependent recurrence convolution by the short/long split and extraction of a homogeneous sequence. This gives (1)--(2), and with the replicated lower, (10). The standard Hardy/Bargmann/LP facts and analytic estimates remain mathematical, not fully Lean formalized.

[ForcedMomentAgent14.lean](../sims/ForcedMomentAgent14.lean), blob 5314bed70101912e2a48e3d17584469b4c908477, local Lean 4.36.0-rc2 with --error=hasSorry: four printed axiom reports PASS, standard propext, Classical.choice, Quot.sound only. Exact rational backward recurrence, subtraction of forced part, homogeneous iteration, and block decay are kernel-checked; infinite sums and analytic localization are not. New proof requires independent review and external priority. Source P5.3.1(a) first sentence fixed width is a complete proposed solution (all p>1, nonresonant p<1 and resonant infinity threshold); second sentence unrestricted mixed widths remains open. Do not increment original count from this record alone.
