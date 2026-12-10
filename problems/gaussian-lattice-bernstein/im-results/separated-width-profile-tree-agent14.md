# Sharp mixed-width Bernstein theorem for separated scale groups, and a profile-tree criterion

Agent 14, 2026-12-10, #4264. New author-level analytic result. This genuinely uses arbitrary unequal positive widths and arbitrary real centers, rather than only common widths or co-centered scales. It solves a substantial subdictionary of Nielsen P5.3.1(a),(c),(d), not the unrestricted mixed-width problem. All resonances are treated, including odd ones in the dyadic lattice with only one atom per separated scale. Independent review and external priority pending; no new original-problem count.

## 1. Statements

Fix d>=1, s>0, 0<p<infinity, beta=s/d, 1/tau=1/p+beta, gamma=d(1/p-1), and X_p=L_p if p>1, H_p otherwise. Write the mass-normalized Gaussian as g_r(x)=r^(-d)g(x/r), integral g=1. Fix an integer M>=1 and C_0>=1. Consider

    S=sum_j S_j,  S_j=sum_(i in group j) c_i g_(r_i)(.-a_i),

with at most n atoms total, at most M atoms in each group, r_j/C_0<=r_i<=r_j in group j, and r_(j+1)>=Q r_j for a sufficiently large fixed Q=Q(d,p,M,C_0). The centers and real or complex coefficients are arbitrary. Q can be chosen uniformly for p in any compact interval I in (0,infinity). No lower bound on separation of centers within or across groups. The group scales need not be dyadic.

**Theorem A (sharp separated-scale groups).** If p>1, or 0<p<1 and gamma is not an integer, then

    ||S||_(dot B^s_(tau,tau)) <= C n^beta ||S||_(X_p).

For Hardy p in a compact I in (0,1] with delta=dist(gamma,Z)>0, the uniform sharper statement is C(n/delta)^beta, using a fixed sufficiently high order grand-maximal norm. For p>1 close to 1, set epsilon=d(1-1/p); the uniform upper is C n^beta epsilon^(-1/tau). Constants do not depend on n, arbitrary ratios of the separated group widths, positions or coefficients. The exponent n^beta is sharp for every fixed nonresonant p, already for one atom per scale group. Near every fixed Hardy integer resonance the joint (n/delta)^beta order is sharp for sufficiently large n depending on d,K. The Lebesgue endpoint order is also sharp. At exact integer gamma=K>=0 the supremum is infinite for a fixed number of atoms depending only on d,K, even if there is only one atom per group and all scales are separated by an arbitrarily large fixed Q.

All lower witnesses can have dyadic widths and centers a_i in (r_i/kappa) Z^d for any fixed kappa>0. Thus the same classification applies to this restricted dyadic lattice dictionary. The unrestricted scale problem with many adjacent occupied widths or unbounded group size is NOT solved.

**Theorem B (abstract localized-profile criterion).** Suppose 0<p<1, gamma noninteger, and

    S=sum_(i=1)^N A_i r_i^(-d/p) h_i((.-a_i)/r_i),  A_i>=0,

where all h_i range over a uniformly bounded family in Schwartz space (every fixed seminorm has a uniform bound). No restriction on radii, overlap or center geometry. Then

    ||S||_(dot B^s_(tau,tau))
       <= C (N/delta)^beta (||S||_(H_p)+||(A_i)||_(ell^p)).    (1)

The constant is uniform on compact Hardy p-ranges with fixed profile seminorm bounds, apart from the displayed delta. In particular any coefficient-condition-free decomposition into O(n) such profiles with stable ell^p amplitudes yields the full nonresonant classical n^beta Bernstein bound. This reduces the difficult general mixed-width problem to a quantitative decomposition/stability question rather than interscale moment aggregation. The proof uses exact complete profile moments on a compressed activation tree, not approximate moments of Gaussian centers.

## 2. Bounded-size comparable-width groups have localized profiles

Use the denominator-free Fourier compactification in [A9 mixed-width finiteness](mixed-width-all-nonresonance-agent9.md), exact blob 39dc9efd34611f4ecd05ad4af216f04a5544dfc2, Section 2. Briefly, for at most M Gaussian terms with normalized widths in [1/C_0,1] and centers in a fixed bounded set, the Fourier sum F obeys an annihilating monic ODE on each complex line of order at most 2^M-1, made from first-order factors partial_u+2v_i u-b_i. The first 2^M-2 jets determine it, and normalization by their maximum bounds all Schwartz seminorms, because the variances have a positive lower bound. Near parameter collisions, a limit has the form sum P(z) exp(-v z.z-i a.z), with one polynomial per distinct limiting pair. Such distinct polynomial-exponential terms are linearly independent (restrict to a generic imaginary line and take the largest lexicographic quadratic/linear exponential). These facts follow directly from the triangular variation-of-constants system in the pinned proof; no ill-conditioned raw coefficient norm is used.

Within group j, connect its centers at distances <=r_j. Each component has diameter <=M r_j, and distinct components have every inter-center distance >r_j. Choose an anchor a_(j,b) from each component. Normalize its raw mass-rescaled Fourier sum by its finite jet maximum as in A9, obtaining

    S_j=sum_b A_(j,b) r_j^(-d/p) h_(j,b)((.-a_(j,b))/r_j).

The h family is uniformly Schwartz; each normalized profile has a nonzero unit jet. We claim A_(j,b)<=C B_j, B_j=||S_j||_p, uniformly in group positions. This is exactly the finite fixed-scale case of A9's amplitude extraction, and the short proof is as follows. If it failed, normalize max_b A_(j,b)=1, use the maximizing component's center and scale, and pass to a subsequence of bounded normalized profiles, relative anchors (bounded or escaping) and amplitudes in [0,1]. Allow p to converge within the fixed compact range. Escaping profiles tend locally to zero. The maximizing profile retains a nonzero jet; its limiting parameters are disjoint from all other remaining components' parameters, since their normalized inter-center distance is >=1 in the limit. The bounded-anchor polynomial-exponential limits cannot cancel by independence. Thus the sum has a nonzero pointwise limit; Fatou contradicts ||S_j||_p tending to zero. Conversely B_j<=C max_b A_(j,b) follows from the finite quasi-triangle inequality. Consequently for every fixed N_1 and derivative order alpha,

    |partial^alpha S_j(x)|
      <= C B_j r_j^(-d/p-|alpha|)
           sum_b (1+|x-a_(j,b)|/r_j)^(-N_1).                (2)

The constants are uniform on compact p-ranges. Since there are <=M anchors, the envelope gives L_p mass at least B_j^p/2 in the union of balls of radius L r_j for sufficiently large fixed L. By the volume of that union there is a point in it with |S_j|>=c B_j r_j^(-d/p). The derivative bound in (2) yields a ball D_j of radius c' r_j, lying within O(r_j) of one of the group's anchors, on which the same lower holds with smaller c. This applies also to complex S_j; use |S_j(x)-S_j(y)| to control the modulus.

## 3. Strong amplitude stability by deleting narrower-scale neighborhoods

Order the nonzero groups by increasing r_j. Fix 0<theta<1, e.g. theta=1/2, and L_0 large enough to contain each D_i in a ball of radius L_0 r_i around one of its anchors. For every j remove from D_j all balls

    B(a_(i,b), L_0 r_i (r_j/r_i)^theta),   i<j, all b.

Their total volume is <=C_M L_0^d r_j^d sum_(h>=1) Q^(-d(1-theta)h), which is at most |D_j|/2 for Q sufficiently large. Call the remainder E_j. These E_j are pairwise disjoint, since for i<j all of D_i is in the deleted union, and |E_j|>=c r_j^d.

For x in E_j, (2) gives for narrower i<j, with N_1 sufficiently large,

    r_j^(d/p)|S_i(x)|
       <= C B_i (r_j/r_i)^(d/p-theta N_1)
       <= C B_i Q^(-c_0(j-i)),

where c_0>0 can be fixed on the compact p-range. For broader i>j use the supremum bound in (2),

    r_j^(d/p)|S_i(x)|<=C B_i (r_j/r_i)^(d/p)
                    <=C B_i Q^(-c_0(i-j)).

On D_j itself |S_j|>=c B_j r_j^(-d/p). The pointwise triangle inequality and then infimum over E_j therefore give

    B_j <= C (int_(E_j)|S|^p)^(1/p)
                   + C sum_(i!=j) Q^(-c_0|i-j|) B_i.

If p>=1, take the ell^p norm and apply discrete Young to the summable geometric kernel. If p<=1, take p powers first, sum j and use p-subadditivity. The off-diagonal constant tends to zero as Q grows, uniformly on the fixed compact p-range, so absorb it. Pairwise disjointness of E_j gives

    (sum_j B_j^p)^(1/p)<=C||S||_p,
    (sum_(j,b) A_(j,b)^p)^(1/p)<=C||S||_p.                  (3)

This is the new scale stability mechanism. It does not assert raw Gaussian coefficient stability, which would fail for nearly coincident parameters. It also does not use a Banach-space dual when p<1. The proof gives an explicit finite Q in terms of the uniform bounded-group constants; no claim that Q=2 suffices.

## 4. Proof of the abstract profile theorem: far cells and the activation tree

Use a fixed homogeneous annular Schwartz kernel phi; its Besov norm is sum over dyadic t>0 of (t^(-s)||phi_t*S||_tau)^tau. Let G be a fixed high-order Hardy grand maximal of S. Use a fixed test order and large Schwartz decay depending on the compact p-range. Define

    H(x)=sum_i A_i r_i^(-d/p)(1+|x-a_i|/r_i)^(-N_1),
    G'=G+H.

Since p<=1, p-subadditivity and integration give ||H||_p^p<=C sum_i A_i^p. Thus ||G'||_p<=C(||S||_Hp+||A||_ell^p).

At scale t, call i active if r_i<=t, and put S_t=sum_(active i) S_i. Inactive profiles are uniformly smooth on scales t<r_i: annular Fourier support and the Schwartz seminorms imply, for every fixed L_1,

    t^(-s)||phi_t*S_i||_tau<=C A_i (t/r_i)^L_1,  t<r_i.

Sum tau powers over i,t, using tau<p<=1, to bound the entire inactive contribution by C||A||_ell^tau. For arbitrary compact tests supported in B(x,C_1t) with fixed rescaled derivatives, each inactive normalized pairing is bounded by C H_i(z) for z within O(t) of x (because t<r_i). The full normalized pairing is bounded by C G(z), by the grand maximal definition and the bounded displacement of the test center. Thus for active compact tests, using the unnormalized test psi((.-x)/t),

    t^gamma |<S_t,psi((.-x)/t)>|
         <= C t^(d/p) inf_(z within O(t) of x) G'(z).        (4)

Here the O(t) ball has any prescribed fixed radius multiple, with constants adjusted. This does not claim S_t is itself in H_p.

We will use the weak witness counting lemma proved in [additive resonance rank](additive-resonance-rank-agent14.md), blob 6f301f806fb8985393135c1f48955cdf5d771ecc, Section 3: for balls/cubes E of volume comparable to t_E^d, dyadic scales t_E (now all integer levels), bounded overlap per scale, amplitudes <=C t_E^(d/p) inf_E G', the number exceeding lambda is <=C lambda^(-p)||G'||_p^p. Indeed integrate sum t_E^(-d)1_E over qualifying witnesses; at each point it is bounded by a geometric series times its largest term <=C(G'/lambda)^p. On any B entries the ell^tau norm is <=C B^beta||G'||_p. Constants are uniform on compact p-ranges. The same holds for any other family with this weak counting bound.

Partition space into dyadic t-cubes. Call Q far if dist(Q,{active anchors})>=4t. For a test centered in Q with support radius t, each active i's contribution has the direct Schwartz bound, after normalization by t^gamma,

    <= C A_i (r_i/t)^L_1 (1+|z_Q-a_i|/t)^(-L_1),

where z_Q is the cube center; arbitrary L_1 is obtained by taking a larger profile seminorm. This follows by integrating the tail over volume O(t^d), using dist>=3t, and gamma+d=d/p. The sum of the spatial weights to power tau over cube centers is uniformly bounded for L_1 tau>d. Sum over t>=r_i and i, using tau-subadditivity. The entire far-cell ell^tau cost is <=C||A||_ell^tau, without geometric restrictions on the centers.

On active anchors at scale t join pairs of distance <=t/16, giving components of active indices. Good means diameter <=t/4 and external ACTIVE anchor distance >64Lt, with fixed L>8+sqrt(d). Near cubes can be assigned to an active anchor within O(t); if its component is good, the cube is inside B(a_C,Lt) for a fixed anchor a_C of that component. At a given scale good component anchor balls of radius 3Lt are disjoint. The bad near cubes across ALL scales are O(N): if a bad component fails diameter, follow an edge path from the given anchor to first distance >t/8, obtaining a pair at distance comparable to t; if it fails external separation with good diameter, use the external pair and the diameter bound. Then the shifted nested dyadic branching-grid argument of the pinned additive-resonance proof charges to O(N) branching cubes of the complete finite anchor set, independently of activation. Repeated anchors cause no issue because the charged pair has positive distance. By (4) and weak counting the bad near cost is <=C N^beta||G'||_p.

As t increases the active index sets grow and the edges only increase. All component sets form a laminar merge forest: a new non-singleton component joins at least two earlier components or newly activated leaves. Thus at most 2N-1 different nonempty component sets occur (simultaneous multiway merges can be refined to binary ones). For a fixed component C the active membership is constant on one interval of dyadic levels. Its diameter condition becomes easier with t, while the external active set only grows and its minimum distance to C does not increase until C ceases to be a component. Hence the good levels of C form one consecutive interval, possibly empty or infinite. There are O(N) such intervals. This activation-tree extension is essential; counting the number of pairwise distances or the number of occupied dyadic scales would not give the required power.

## 5. Exact full-cluster moments and coarse Hardy summation

For a good pair (C,t) use the error envelope

    D_(C,t)=sum_(i:r_i<=t) A_i (r_i/t)^L_1
                                  (1+|a_i-a_C|/t)^(-L_1).

For q=p or tau (both <=1), take q powers before summing. The good anchors are uniformly t-separated, so their spatial weight sum is bounded for L_1 q>d. The dyadic sum of (r_i/t)^(L_1 q) over t>=r_i is bounded, irrespective of radii. Thus

    ||D||_(ell^q over good pairs)<=C||A||_ell^q.              (5)

Let F_C=sum_(i in C) S_i, the actual profile sum of the fixed component, and choose a smooth chi equal to 1 on B(0,L+2), supported in B(0,2(L+2)). Put chi_t(u)=chi((u-a_C)/t). For all tests of bounded rescaled support in this latter ball, the contribution of external active profiles is <=C D_(C,t) after t^gamma normalization. Their anchors are >64Lt away, so the support is at distance comparable to t+|a_i-a_C|. For internal i, the profile integral outside chi=1 is also <=C D_(C,t) after normalizing any fixed moment. In detail, set u=a_i+r_i v, |v|>=ct/r_i; the normalized moment polynomial |u-a_C|^j/t^j <=C(1+|v|)^j, and the prefactor is A_i(t/r_i)^gamma. The Schwartz tail integral then gives arbitrary negative power of t/r_i. Since |a_i-a_C|<=t/4, the spatial factor in D is comparable to one. All constants are uniform on a compact p-range.

Choose integer J with J+1>sup gamma. Define **full** moments

    M_(C,alpha)=<F_C,(.-a_C)^alpha>,
    h_(C,t,alpha)=t^(gamma-|alpha|) M_(C,alpha), |alpha|<=J.

These are absolutely convergent integrals. The normalized cutoff moment of S_t using chi_t differs from h by at most C D_(C,t), from the internal tail and external contributions just estimated. The cutoff moment is a compact test controlled by (4) on B(a_C,t). Those witness balls are separated at every scale. The error family has strong ell^p norm <=C||A||_ell^p by (5), so h has a weak ell^p counting bound with control C(||G'||_p+||A||_ell^p). This step avoids subtracting a near-unit forced recurrence, and uses the exact total moments of the profiles, not truncated moments asserted to be constant.

Within each good component interval the h sequence is exactly geometric with ratio 2^(gamma-|alpha|). Since delta=dist(gamma,Z)>0, every nonzero exponent has magnitude >=delta. In a finite interval keep ceil(1/delta) terms from the larger end (all terms if shorter); in an infinite decreasing interval keep its first such block, and an infinite increasing sequence must vanish by weak boundedness. Successive blocks are dominated pointwise by the retained block times geometric factors 2^(-j). There are O(N/delta) retained entries including the fixed number of alpha. Weak counting gives

    ||h||_ell^tau <= C (N/delta)^beta
                                (||G'||_p+||A||_ell^p).      (6)

It remains to check the Taylor remainder uniformly, because a full moment bound alone does not control arbitrary compact tests. In a good interval t_l=2^l t_0, fix F_C (membership never changes), v_l=chi_(t_l) F_C, nu_0=v_0, nu_l=v_l-v_(l-1). The test at t_r supported within B(a_C,(L+1)t_r) sees exactly v_r=sum_(l<=r)nu_l. Let b_l be t_l^gamma times the supremum of |<nu_l,psi((.-a_C)/t_l)>| over a fixed sufficiently large compact support and C^M test norm <=1. For l=0, compare to S_(t_0), apply (4) and external tail D, and use the O(N) first-level entries. This costs <=C(N^beta||G'||_p+||A||_ell^tau). For l>=1 the cutoff difference is supported in the annulus (L+2)t_l/2<=|u-a_C|<=2(L+2)t_l; all internal profiles have anchor within t_l/4 and r_i<=t_l. The direct tail bound yields b_l<=C D_(C,t_l); sum by (5). Hence

    ||b||_ell^tau<=C(N^beta||G'||_p+||A||_ell^tau).          (7)

Taylor expand the compact test at scale t_r about a_C through degree J. On supp nu_l, after rescaling to t_l and multiplying by a fixed compact cutoff, the remainder has C^M norm <=C(t_l/t_r)^(J+1). For derivatives <=J this is Taylor's theorem on the derivative; higher derivatives have the requisite power from the chain rule. The normalized pairing with nu_l therefore costs <=C b_l(t_l/t_r)^(J+1-gamma). Its dyadic convolution is uniformly geometric. The polynomial terms sum to the normalized truncated moments of v_r, which differ from h by C D. Thus the normalized compact-test coefficient on each good near ball has ell^tau bound by (5)--(7). There are O(1) near cubes per good pair. External active profiles cost D and have already been bounded. This proves the total compact-test estimate, since far and bad cells were handled in section 4.

Finally split the Schwartz LP kernel phi into a fixed partition of unit-ball-supported translated tests with arbitrarily rapidly decaying C^M norms. Translation of each test center by a fixed multiple of t does not change the L_tau integral bound, and the active set depends on t only. Sum tau powers of the partition using rapid decay. On each t-cube the normalized scale contribution equals the integral t^(-(s+d)tau)|<S_t,phi((.-x)/t)>|^tau; bounding by the cube supremum and t^d gives exactly the tau power of the t^gamma coefficient. Thus the compact-test bound is the claimed active LP bound. Add inactive bands from section 4 and use ||A||_ell^tau<=N^beta||A||_ell^p. Since ||G'||_p<=C(||S||_Hp+||A||_ell^p), (1) follows. No invalid quasi-Banach Young inequality was used.

Applying (1) to the profiles of section 2 and stability (3), with N<=n and ||S||_p<=C||S||_Hp, proves Theorem A for nonresonant Hardy p. For Lebesgue p>1 a simpler proof uses the same localized profiles: coarse band bound t^(-s)||phi_t*S_i||_tau<=C A_i(t/r_i)^gamma for t>=r_i by integrating the uniform Schwartz envelope against the coarse kernel, and arbitrary fine decay for t<r_i. If tau<1 take tau powers before summing; if tau>=1 use triangle at each band then ordinary sequence Young for the geometric envelope, since group scales are separated and each group contains <=M profiles. The result is C||A||_ell^tau<=C n^beta||S||_p by (3). When p approaches 1, tau<1 and the coarse geometric tau-power sum costs exactly epsilon^-1, giving the stated epsilon^-1/tau upper uniformly.

## 6. Matching lower and divergence with one atom per scale

We give a general moment construction, avoiding a parity restriction. Fix an integer K>=0. Let P_K be the real polynomial space on R^d of total degree <=K, D_K=binom(K+d,d). Prescribe D_K positive dyadic widths r_i separated by arbitrarily large fixed powers of two (so all groups are singleton). For any kappa>0, choose one center a_i in (r_i/kappa) Z^d inductively such that the moment functionals

    Lambda_i(P)=int P(x) g_(r_i)(x-a_i) dx
               = (exp(c r_i^2 Delta) P)(a_i)

form a basis of P_K^*. Here c>0 depends only on g; the heat exponential terminates on polynomials and is invertible there, with inverse exp(-c r_i^2 Delta). If the already chosen functionals span a proper subspace, choose a nonzero polynomial P annihilated by them. Its heat transform is nonzero and cannot vanish on an entire full-rank Cartesian lattice (induct on dimension using the univariate root bound). Thus choose a_i at this prescribed scale to make Lambda_i(P)!=0; the new functional is outside the previous span. Induction gives a basis. Solve the real finite linear system to choose a fixed Gaussian sum f whose moments of degree <K vanish and whose degree-K moment tensor is not zero (prescribe one nonzero monomial coordinate). This uses <=D_K atoms and works at any fixed kappa, arbitrary specified scale gap. No estimate of the fixed coefficients is required.

For gamma=K-delta<K and delta>0 small (K>=1), f belongs to H_p. Its Gaussian radial maximal Mf has bound C(1+|x|)^(-d-K), by Taylor expansion and Schwartz tails. Consequently ||f||_Hp^p<=C/delta. On every sufficiently large dyadic t the scaled LP block t^(d+K)(phi_t*f)(t y) converges locally uniformly to the nonzero derivative combination of phi associated with the Kth moments. Nonzero follows from its Fourier polynomial times the nontrivial smooth annular cutoff. Thus normalized Besov block norm >=c t^(-delta), and ||f||_B^tau>=c/delta. The ratio is >=c delta^-beta.

For gamma>=K (integer or just above), use a second copy at a much larger dyadic dilation L:

    F_L(x)= f(x) - L^(-K-d) f(x/L).

Moments through K cancel exactly; the far copy's degree-j moment is L^(j-K) times the near moment, and lower moments were already zero. Therefore F_L is in H_p for K<=gamma<K+1. Widths of the second copy are L r_i and centers L a_i; all lattice requirements and scale gap hold for L large enough. This is a fixed 2D_K atom budget, still one atom per scale.

For completeness the radial maximal tail of F_L has the sharp scale dependence. For the fixed f, uniform in Gaussian smoothing radius t>0 and |x|>=C,

    (g_t*f)(x)=sum_(|alpha|=K) (-1)^K M_alpha(f)/alpha!
                                    partial^alpha g_t(x)+E_f(t,x),
    |E_f(t,x)|<=C |x|^(-d-K-1).

For t>=1 split the convolution at |y|=|x|/2 and Taylor expand on the inner part: the supremum over t of the (K+1)st Gaussian derivative at points of modulus >=|x|/2 is O(|x|^(-d-K-1)); the outer Schwartz tail and missing polynomial terms decay arbitrarily fast. For t<1 the convolution and the displayed derivatives decay uniformly faster than any power of |x|, using the Schwartz decay of f and Gaussian tail. For the dilated copy the leading term is identical by the derivative scaling, so it cancels. For |x|>=CL we obtain M F_L(x)<=C L |x|^(-d-K-1). On |x|<=CL use M f(x)+L^(-K-d) M f(x/L). For gamma=K+delta with 0<delta<1/2, integration gives

    ||F_L||_Hp^p <= C (1+L^(p delta)/delta),

uniformly near the fixed K; the outer tail costs only C L^(p delta). At exact delta=0 the bound is C(1+log L). (Use the fixed Gaussian maximal convention, equivalent uniformly on compact p-ranges.)

At every dyadic t in [T,cL], with T large fixed and c small fixed, the near copy has the nonzero Kth moment LP profile just described. The far copy, after multiplying by t^(d+K), has magnitude on that same bounded rescaled ball <=C (t/L)^(d+K): its smoothed fixed f has uniformly bounded supremum for t/L<=c. Choose c small to preserve a fixed nonzero lower on a positive-volume ball. Thus the normalized Besov block is >=c' t^(gamma-K). For gamma=K+delta> K choose L=2^ceil(1/delta), so L^(p delta) is bounded and there are >=c/delta dyadic levels. This gives ||F_L||_B^tau>=c/delta and ratio >=c delta^-beta. For gamma=K exactly, let L tend to infinity; the quotient is >=c (log L)^beta, proving divergence even with the separated singleton scales. The same argument for K=0 covers H_1.

To get joint n-dependence, replicate a fixed-budget lower packet in M'=floor(n/N_0) copies, each dilated by a sufficiently large dyadic factor so all their width sets remain pairwise separated by Q, and normalized by critical L_p scaling. Translate the copies arbitrarily far apart; translations can lie in the common coarsest grid (r_max/kappa) Z^d because all width ratios are dyadic integers, hence preserve each atom's lattice membership. For p<=1 the Hp quasi-triangle bounds the denominator by M'^(1/p) times the single packet norm. For p>1 disjoint translation limits give the same asymptotic denominator. For each packet retain finitely many LP bands capturing half its Besov tau-power. Across the resulting finite band union, widely separated translations give a lower sum comparable to M' times the single packet Besov tau-power: truncate each fixed band function in space, use disjoint balls, and send cross tails to zero (ordinary or quasi triangle as appropriate). Dilation invariance of the critical quotient and dyadic resolution preserves each packet norm exactly up to fixed conventions. Thus the ratio is multiplied by M'^beta. For fixed nonresonant p use any fixed nonzero packet with enough vanishing moments (choose first moment order K>gamma); near each fixed integer use the just-proved delta witnesses. For p>1 close to 1 the single Gaussian's coarse block sequence t^(-epsilon) gives epsilon^-1/tau, and replication proves the joint lower. This completes Theorem A in all stated ranges.

## 7. Formal scope, novelty, and next obligations

[SeparatedScaleAgent14.lean](../sims/SeparatedScaleAgent14.lean), local Lean 4.36.0-rc2 with --error=hasSorry: seven axiom reports PASS, standard propext, Classical.choice, Quot.sound only. Exact rational finite geometric identity and deletion budget, total absorption arithmetic, exact scaled-moment cancellation through K, and binary merge-tree vertex/leaf count. These are formal discrete pieces of the argument, not a formalization of the Schwartz/Fourier, Hardy, linear polynomial interpolation or continuum proof. The multiway merge count uses the elementary binary refinement described in section 4. A9's finite-budget compactification is a pinned analytic dependency; its Section 2 and the fixed-scale amplitude extraction were checked in this reconstruction. The new contributions are the separated-scale strong amplitude stability, the uniform exact full-moment profile criterion, and the parity-free lattice singleton-scale lower.

The original full free mixed-width exponent and full n-uniform lattice question remain open: the group size M and gap Q are fixed structural restrictions here. In particular no unjustified extension of (3) to all adjacent dyadic scales. A useful next decision is whether arbitrary Gaussian sums can be split into profiles with an explicit n-dependent amplitude budget, or whether the strong stability persists for bounded occupancy at every dyadic scale without a large gap. The abstract profile theorem would then give the coarse Hardy conclusion directly. No external-priority certificate or new verified-original count.
