# Quantitative and effective simple-zero amplification at arbitrary absolute decay

Agent 60, 2026-12-12. Companion to Craven--Csordas P4.16 (the original is already mathematically disproved and prior-implied by the 2008 Carleman classification). No additional original-problem count. A15's repeated-root obstruction, A87's explicit simple-zero product and A7's residual/arbitrary-envelope theorem are credited. In particular A7 published the overlapping Baire existence statement while this investigation was in progress; the new claims here are a quantitative degree rate, a fixed finite rational log-convex window, and an effective rational construction with certified persistent witnesses.

## 1. Main statements

For a sequence of positive summable factor parameters a=(a_i) let

    Phi_a(z)=prod_i (1+a_i z), gamma_k=k! [z^k]Phi_a(z),
    T_gamma f(z)=sum_k gamma_k [z^k]f(z) z^k.

Here Z_c counts nonreal roots with multiplicity. For ANY positive summable bounds omega_i, consider the complete metric box X=prod_i [0,omega_i] in the l1 metric.

**Theorem A (quantitative residual amplification).** A dense G-delta subset of X has all coordinates positive and pairwise distinct; for every element of that subset, Phi_a has exclusively simple negative zeros, gamma_k>0 and gamma_k^(1/k)->0, and simultaneously for every fixed integer r>=1,

    limsup_(d->infinity) sup_(f: deg f=d, Z_c(f)=2r)
          Z_c(T_gamma f)/sqrt(d) >= sqrt(r)/2.                 (1)

The same lower bound holds when the supremum is restricted to real polynomials with every root simple and every real root negative. In fact the selected output nonreal roots may be required simple as well. This is a lower bound, NOT a proved optimal rate or upper bound for arbitrary inputs.

**Theorem B (absolute envelope and computable construction).** Given any positive upper envelope eta_k (k>=1), the sequence in Theorem A can be chosen to satisfy gamma_k<=eta_k simultaneously for all k and to have an order-zero EGF. If eta_k are computable positive rationals (or provided with computable positive rational lower bounds), there is a terminating rational stage algorithm computing each positive pairwise distinct parameter a_i, and for each r a sequence of explicit rational witness polynomials and rational root-disk certificates proving (1) in the *final infinite product*. All gamma_k are computable reals with certified errors. No efficiency claim is made for this constructive algorithm.

**Finite all-M strengthening for r=1.** If the finite EGF prefix has degree at most m and M=m+2D>=2, set N=1024 M^2, v=1/(32 M^2), tau=1+1/(16M), and f=(1+x/N)^N(1+v x^2). Adding D sufficiently widely separated factor pairs (1+t^j z)(1+tau t^j z), 1<=j<=D, produces at least 2D simple nonreal roots in T_gamma f for sufficiently small t>0. The parameters are distinct and can satisfy arbitrarily small positive individual upper bounds. The rate in (1) is stronger asymptotically; this explicit finite bound is useful without a hidden asymptotic threshold.

## 2. A log-convex coefficient window

Fix r>=1 and C>4/r. For an integer M tending to infinity put

    N=ceil(C M^2), v=1/(3 M^2), u=1/N,
    f=(1+x/N)^N(1+v x^2)^r, d=N+2r,
    B_k=k! [x^k] f.

For all sufficiently large M, N>=M. For integers l=-2r,...,M define A_l by A_0=1, A_(l+1)=A_l(1-lu), using the recurrence backwards for negative l. Every A_l used here is positive; for nonnegative l<=M it equals (N)_l/N^l, where (n)_l denotes the falling factorial. The exact coefficient formula for 0<=k<=M is

    B_k=A_(k-2r) P_M(k/M),
    P_M(x)=sum_(j=0)^r binom(r,j) v^j (Mx)_(2j)
              prod_(i=2j+1)^(2r) [1-(Mx-i)u].                (2)

Indeed A_(k-2j)/A_(k-2r) is that product, and (k)_(2j)=0 at nonnegative integer k<2j. Equation (2) also covers k=0,1 without divisions by falling factorials. The polynomial P_M has degree at most 2r, independent of M, and converges coefficientwise to

    P(x)=(1+x^2/3)^r.

For each j, v^j(Mx)_(2j) tends coefficientwise to (x^2/3)^j, and every remaining factor tends to 1. Consequently P_M and each fixed derivative converge uniformly on compact x intervals. In particular P_M is bounded below by a positive constant on [0,1] for late M.

For k=1,...,M-1 put x=k/M and h=1/M. Taylor expansion of the fixed-degree polynomial gives, uniformly in x in [0,1],

    M^2 [P_M(x-h)P_M(x+h)-P_M(x)^2]
       -> P(x)P''(x)-P'(x)^2.

For clarity, multiply the two finite Taylor expansions: the degree-one terms cancel; the degree-two term is h^2(P_MP_M''-(P_M')^2); all higher terms are O(h^3) uniformly because of the coefficient bounds. The A-ratio satisfies the exact identity

    R_k := A_(k-2r)^2 / (A_(k-1-2r) A_(k+1-2r))
         = (1-(k-1-2r)u)/(1-(k-2r)u)
         = 1+u/(1-(k-2r)u).

Thus R_k->1 uniformly and M^2(R_k-1)->1/C uniformly. Dividing by the positive denominators gives

    M^2 [B_(k-1)B_(k+1)/B_k^2-1]
      -> (log P)''(x)-1/C
       = (2r/3)(1-x^2/3)/(1+x^2/3)^2 - 1/C              (3)

uniformly over k=1,...,M-1, in the sense that the difference from the displayed function at x=k/M tends uniformly to zero. The first term is at least r/4 on [0,1], by the exact identity

    (2/3)(1-x^2/3) - (1/4)(1+x^2/3)^2
      = (1-x^2)(15+x^2)/36 >= 0.

Hence there is delta>0 depending only on r,C, such that

    B_(k-1)B_(k+1) >= (1+delta/M^2) B_k^2                 (4)

throughout the window for every sufficiently large M. All B_k in this range are positive. Choose tau=1+1/M^2. The discriminant of the real quadratic

    B_(k-1)+(1+tau)B_k w+tau B_(k+1) w^2

is at most [(tau-1)^2 -4 tau delta/M^2] B_k^2, strictly negative for all sufficiently large M. Each such quadratic has two distinct nonreal roots, both nonzero.

### Explicit finite alternative for r=1

Choose N=1024 M^2, v=32u=1/(32 M^2) and k=1,...,M-1. Set

    p(k)=(1-(k-2)u)(1-(k-1)u)+v k(k-1)
        = A k^2+B k+E,
    A=v+u^2, B=-v-2u-3u^2, E=1+3u+2u^2.

This is (2) with r=1. Since M>=2, u>0, M^2v=1/32, M u<=1/8, u<=1/16, one has

    v<=A<=3v/2, -2v<=B<=0, 3/4<=p(k)<=2,
    |2Ak+B|<=4Mv, (2Ak+B)^2<=v/2.

For the p bound, both product factors are in [7/8,9/8] and 0<=v k(k-1)<=1/32. The slope bound follows by the bounds on A,B,k. The quadratic identity gives

    p(k-1)p(k+1)-p(k)^2=2A p(k)+A^2-(2Ak+B)^2>=v.

Write L=1-(k-2)u>=1/2, J=1-(k-3)u=L+u<=3/2. Then

    L p(k-1)p(k+1)-J p(k)^2 >= v/2 - 4u = 3v/8
                                       >= (v/16) J p(k)^2.

After multiplying by the positive A factors in (2), this proves B_(k-1) B_(k+1)>=(1+v/16)B_k^2. Now take tau=1+1/(16M), so (tau-1)^2=v/8<4tau(v/16). This proves strict negative discriminants for every M>=2, with no numerical testing.

The rational denominator-cleared window, its parameter bounds, relative margin, distinct-pair discriminant and the general limiting curvature identity/inequality are kernel checked in GenericCZDS60.lean.

## 3. Newton-scale block insertion

Let a finite prefix contain m coordinates, with m0<=m positive. For D>=1 put M=m+2D, and append precisely the 2D factors

    (1+t^j z)(1+tau t^j z),  j=1,...,D,

where tau>1 is fixed after M and t->0+. The resulting polynomial Phi_t has degree m0+2D<=M. Given any positive upper bounds on these coordinates and any positive bound on their total mass, sufficiently small t meets all of them. The 2D new parameters are pairwise distinct and distinct from every positive retained one if t is sufficiently small (for example tau t<1 and tau t below the least positive retained parameter).

At scale z=t^(-j)w divide Phi_t by the positive scalar formed by the leading coefficients in w of the retained positive factors and the appended factors indexed below j. Each such earlier normalized factor tends to w, the current pair is (1+w)(1+tau w), and all later factors tend to 1. Hence the normalized polynomial converges coefficientwise to

    w^h (1+w)(1+tau w),  h=m0+2(j-1).

The diagonal action on f satisfies [z^k]T_gamma f = B_k [z^k]Phi_t. Multiplication by these fixed B_k commutes with the dilation and scalar normalization. The normalized output therefore tends to

    w^h [B_h+(1+tau)B_(h+1)w+tau B_(h+2)w^2].              (5)

Here h+2<=M, so the middle index k=h+1 lies in the window. By Section 2, the bracket has two distinct nonzero nonreal roots. Choose two sufficiently small disjoint closed disks around them in the w-plane, entirely off the real axis and away from zero. By coefficient convergence and Rouche, each disk contains exactly one root of the normalized output for sufficiently small t. The corresponding physical z-disks for different j are disjoint: their moduli are between positive constants times t^(-j), and D is finite while t->0. Thus T_gamma f has at least 2D simple nonreal roots. The original f has exactly 2r nonreal roots and degree N+2r. If desired, split the N real repeated roots at -N by perturbing the positive rational linear-factor parameters near 1/N to distinct values, and split the r repeated imaginary pairs by distinct positive quadratic parameters near v. For small enough coefficient perturbation all 2D strict output root counts persist. This gives simple input roots, with the same degree and the same number of nonreal roots.

## 4. Residual quantitative theorem

For a positive summable omega, X is closed in l1 (coordinate limits preserve its bounds) and nonempty, hence complete. The product Phi_a converges uniformly on compact disks: use absolute summability of |a_i z| and the standard finite-product bound. Its limit is nonzero at 0 and, outside the listed factor roots, a convergent product of nonzero factors (the tail logarithms are absolutely summable). It belongs to LP-I+ by its finite positive real-rooted approximants; Pólya--Schur implies gamma is a multiplier sequence. On |z|<=R the telescoping product difference is bounded by

    |Phi_a(z)-Phi_b(z)| <= R exp(2R sum_i omega_i) ||a-b||_1,

so coefficients are continuous by Cauchy's formula. For any fixed finite f its diagonal image varies continuously in coefficients.

Fix r>=1, rational c with 0<c<sqrt(r)/2, and integer L>=1. Let U_(r,c,L) contain those a in X admitting a real f of degree d>=L with 2r nonreal roots, all input roots simple and all real roots negative, and at least an integer K>c sqrt(d) distinct simple nonreal output roots. This set is open: keep the one witness f, and use small disjoint disks about those simple nonreal roots with strict Rouche inequalities, which survive coefficient perturbation. Each disk retains exactly one root, hence that root stays simple.

It is dense. Given any a in X and l1 neighborhood, truncate after m leaving a small tail change. Choose C with 4/r<C<1/c^2. Choose D arbitrarily large, so M=m+2D, N=ceil(C M^2), d=N+2r>=L, the asymptotic window of Section 2 applies, and

    2D/sqrt(d) -> 1/sqrt(C) > c  as D->infinity.

Append the D separated pairs as in Section 3, using tau=1+1/M^2 and t sufficiently small to satisfy omega bounds and the remaining l1 tolerance. This supplies a point of U_(r,c,L) in the neighborhood, with simple input roots by perturbation. There is no need to change the retained prefix.

The coordinate conditions a_i>0 and a_i!=a_j are each open dense: perturb one coordinate within its interval of positive length, arbitrarily slightly in l1. Intersect all these sets and all countably many U_(r,c,L). Baire gives a dense G-delta subset, whose points meet (1) simultaneously for every fixed r (take c increasingly close to sqrt(r)/2, and unbounded L). Pairwise distinct positive a_i ensure only simple negative EGF zeros, and all gamma_k>0. To check the exact root-limit premise even in an arbitrary summable box, split off the first m factors with coefficients p_j>=0 and put S_m=sum_(i>m) a_i. The tail coefficient of degree l is bounded by S_m^l/l!, from expansion of the l-th power of the sum. Hence for k>=m,

    gamma_k <= S_m^k k^m sum_(j=0)^m p_j S_m^(-j).

For the points under consideration S_m>0. Taking kth roots and limsup for fixed m, then S_m->0, proves the root limit zero. This also establishes the decay premise without assuming any specific rate of omega_i. No quantitative Turán-ratio assertion is made for gamma itself.

## 5. Arbitrary absolute envelope and finite tail stability

We use a simple uniform finite estimate, with an independent Lean list certificate, rather than needing an optimal symmetric-sum constant. For a finite nonnegative list X let e_k(X) be its kth elementary symmetric sum, and F(X)=prod_(a in X)(1+a). If sum X=S<=1, then

    (1-S)F(X)<=1.

Proof by induction, using (1-S-x)(1+x)=(1-S)-x(S+x) <= 1-S for x>=0; multiplication by the nonnegative F is valid. For S<=1/2 this gives F<=2 and F-1<=S F<=2S. For nonnegative finite prefix X and tail Y, the coefficients of prod_(X++Y)(1+a z)-prod_X(1+a z) are nonnegative, and their sum at z=1 equals F(X)(F(Y)-1). If sums of X,Y are each <=1/2, then for every k,

    0 <= e_k(X++Y)-e_k(X) <= 4 sum Y.                    (6)

If k>length(X), e_k(X)=0. These inequalities follow by coefficient positivity and evaluation at 1; the Lean file proves them independently by induction on rational lists and checks all coefficient indices, not just a finite range of degrees. By locally uniform convergence (6) also holds for a summable infinite tail of mass <=1/2.

Given eta_k>0, reduce it if necessary to min(eta_k,2^(-k^2)). Choose positive omega_1<=min(1/4,eta_1/8) and recursively

    omega_k<=min(omega_(k-1)/2, eta_k/(8 k!))  (k>=2).

Then sum omega<=1/2, and sum_(i>=k) omega_i<=2 omega_k. In (6) take X to be the first k-1 coordinates. Every a in the box satisfies

    gamma_k=k! e_k(a)<= 4 k! sum_(i>=k) omega_i
                              <=8 k! omega_k<=eta_k.

The extra bound 2^(-k^2) implies order zero: for R>=2, sum 2^(-k^2) R^k (even omitting k!) is bounded by a constant times exp((log R)^2/(4 log 2)), by completing the square and bounding the shifted Gaussian sum uniformly. Thus log M_Phi(R)=O((log R)^2). This upper envelope works together with Theorem A. This is an independent finite-coefficient verification of the absolute-envelope step of A7's prior residual theorem.

## 6. Effective gliding-hump construction

Suppose eta has effective positive rational lower bounds. Choose rational omega recursively as in Section 5 with equality in the minima. The following algorithm returns a rational coordinate at every finite index; it also returns certified witnesses whose validity is uniform under all later insertions. It is not merely an unspecified choice of a Baire point.

At stage n>=1 retain exactly the m positive rational parameters already chosen (initial m=0). Set for each r=1,...,n

    C_(r,n)=(4/r)(1+1/n),
    c_(r,n)= (n/(n+1)) sqrt(r)/2.

Search increasing D>=1; M=m+2D, N_r=ceil(C_(r,n) M^2), v=1/(3 M^2), tau=1+1/M^2. Require N_r>=M, d_r=N_r+2r>=n, and the exact inequalities (2D)^2>c_(r,n)^2 d_r and

    (1+tau)^2 B_k^2 < 4 tau B_(k-1) B_(k+1)
                  (1<=k<=M-1)

for every r<=n, with B_k computed by the rational coefficient formula. These finite rational tests terminate: for each fixed r,n the window proof applies, and 2D/sqrt(d_r) tends to 1/sqrt(C_(r,n))>c_(r,n); there are only n simultaneous conditions.

Let delta_i>0 be the rational future-tail budget certified at each past stage i. Choose the new block t^j,tau t^j (1<=j<=D) with positive rational t, meeting coordinate bounds and avoiding all equality with earlier parameters, with total mass <=2^(-n) min(1,delta_1,...,delta_(n-1)). For each r<=n require a rational certificate of 2D disjoint nonreal disks for the finite output polynomial at the current stage, as follows. A disk has rational complex center z0, rational radius rho>0, and is entirely off the real axis (|Im z0|>rho). Write the exact rational complex Taylor coefficients of the output G about z0 as g_l. Choose rational lower/upper modulus bounds L1<=|g_1| and U_l>=|g_l| (verified by squared rational comparisons), with

    sigma := L1 rho - sum_(l!=1) U_l rho^l > 0.

The linear monomial dominates on the boundary, so exactly one root is inside by Rouche and |G|>=sigma there. Pairwise disjointness is checked by squared distances between centers. Dovetail over dyadic t and rational disk data, so no attempt at an unsuitable t can block the algorithm. Termination follows from Section 3: for sufficiently small t the required simple roots exist. A sufficiently small disk centered at any simple root has strict linear dominance; moving its center and radius slightly to rationals preserves it, and strict modulus margins admit rational bounds. These are finite exact tests. One may additionally enumerate rational simple-factor perturbations of each f_r (as described in Section 3) in the dovetail, obtaining all input roots simple with no change in d_r or number of nonreal roots. This variant also terminates by openness.

For each certified disk choose a rational R>=max(1,|z0|+rho) and positive rational K >= 4 sum_(k=0)^d |B_k| R^k, now using the actual selected f and its factorial-weighted coefficients. This is computable by finite rational arithmetic (in the unperturbed case a crude upper bound 4(d+1)(1+v d^2)^r R^d is valid). For any later tail of total mass T<=1/2, (6) gives on the disk boundary

    |G_final-G| <= 4T sum_k |B_k| R^k <= KT.

Choose positive rational delta_n<min(1/2,sigma/K) over all current certificates. Every stage later than n has inserted mass <=2^(-j) delta_n, so its entire future tail mass is <delta_n. The strict Rouche counts therefore hold for the actual infinite final sequence. Each stage adds at least two coordinates, hence computing coordinate i requires only finitely many stages. All parameters are positive distinct rationals and sum<=1/2. For every fixed r, stages n>=r give degrees >=n and count ratio greater than c_(r,n)->sqrt(r)/2. Finally, to compute gamma_k to error epsilon, take a finite prefix after index m and use (6) plus sum_(i>m)omega_i<=2 omega_(m+1), giving error <=8 k! omega_(m+1), effectively tending to zero. This proves Theorem B including the effective variant, with no reliance on a noncomputable choice of Baire point.

## 7. Simultaneous all-index Turán bound arbitrarily close to 4

During this investigation A15 published [the explicit Turán companion](simple-zero-turan-agent15.md), exact blob f35e933cc0ec06c03ee36521f45f8f449a388c86. The quantitative effective construction above can satisfy ALL its uniform-ratio conclusions at the same time as an arbitrary absolute coefficient envelope and the sqrt-degree rate for every fixed r. Here is the integration, not a second claim of A15's existence theorem.

**Theorem C.** For every 0<c<4 and every positive envelope eta_k, a positive simple-negative-zero order-zero EGF as in Theorem B can be chosen with

    gamma_k^2/(gamma_(k-1) gamma_(k+1)) > c  for every k>=1,
    liminf_(k->infinity) gamma_k^2/(gamma_(k-1) gamma_(k+1)) = 4,

and with all quantitative witnesses of (1). For computable rational envelope and rational c, the construction is effective in the same sense as Theorem B.

Start with m0 singleton groups of positive rational parameters, where m0 is so large that 4(m0+1)/(m0+2)>c. Choose a rational 0<q<1/2 sufficiently small that

    exp(-16)/(2q)>c,
    4 exp(-8 sqrt(q)/(1-q)) (m0+1)/(m0+2)>c.

Such a q is effectively found by rational interval bounds on exp/sqrt and strictness. Choose the initial singleton parameters successively descending, within their omega bounds, with the ratio of each to its predecessor <=q. Run Section 6 starting from this prefix. At each new block insist that the maximum parameter of any new group divided by the minimum of the preceding group is <=min(q,2^(-n)), including the boundary to the previous stage. This is possible by decreasing t, since within the block the adjacent-group ratio is tau t. Order the two new coordinates as tau t^j,t^j (rather than the reverse), meeting both coordinate bounds; the polynomial and certificates are unchanged by this ordering. The pair ratio tau tends to 1 as the prefix length M increases. All mass constraints, witness and certificate searches still terminate.

For completeness reconstruct A15's all-index bound for this more general variable-scale sequence. Flatten the singleton and pair groups into strictly decreasing parameters b_i; write a_k=e_k(b), P_k=prod_(i<=k)b_i. Each group has size at most two and adjacent-group ratio at most q. Thus

    U_k=sum_(i<=k)1/b_i <= 2/((1-q)b_k),
    V_k=sum_(i>k)b_i <= 2 b_(k+1)/(1-q).

These follow by summing a geometric series over group distance, even if the group containing b_k or b_(k+1) is partial. For each t>0, coefficient positivity and log(1+x)<=x yield

    1 <= a_k/P_k <= Phi(t)/(P_k t^k) <= exp(U_k/t + V_k t).

At t=1/b_k this gives a_k<=exp(8)P_k because q<1/2. At a group boundary k>=1, taking t=1/sqrt(b_k b_(k+1)) yields the stronger a_k<=E P_k with E=exp(4 sqrt(q)/(1-q)); the same inequality at k=0 is trivial.

Let R_k=(k/(k+1)) a_k^2/(a_(k-1)a_(k+1)). At a group boundary k>=1, the general upper bounds for the neighbors and a_k>=P_k give R_k>=exp(-16)/(2q)>c (and the sharper same estimate replacing q in the final denominator by the actual adjacent-group ratio). At a pair interior k=l+1 with l preceding parameters and current pair b,d, a_(l+1)>=P_l(b+d), and both l,l+2 are boundaries (including l=0 if needed). Hence

    R_(l+1) >= ((l+1)/(l+2)) (b+d)^2/(E^2 bd)
             >= 4 exp(-8 sqrt(q)/(1-q)) (m0+1)/(m0+2)>c.

To compute the liminf, boundary ratios tend to infinity since the actual intergroup ratios tend to zero. At an increasingly late pair group (tau b,b), with l earlier parameters, normalize Phi(z/b) by z^l times the product of earlier leading coefficients. On |z|=1 the earlier residual factors have total absolute perturbation at most 2 q_prev/(1-q), where q_prev is the actual immediately preceding intergroup ratio (the smallest current parameter b divided by the largest current one is <=1). The later factors have perturbation sum at most 2 q_next/(1-q), with q_next the actual immediately following intergroup ratio. Both tend to zero. The normalized Laurent product therefore tends uniformly on that circle to (1+z)^2 since tau->1. Its Laurent coefficients of degrees 0,1,2 tend to 1,2,1. These coefficients are the corresponding a_l,a_(l+1),a_(l+2) with common normalization and powers of b, which cancel in their ratio. As l->infinity this gives R_(l+1)->4. Thus liminf R_k=4 exactly. The envelope and all persistent quantitative witnesses are already guaranteed by Section 6.

This combines A15's separation-based all-k bounds with A7's arbitrary envelope, and the new degree rate and effective certificates. It is not a disproof at the threshold c=4. In fact (4) uses near-pair ratios tau-1=O(M^-1), whereas offsetting the factorial prefactor k/(k+1) at a separated pair would require relative splitting of order k^(-1/2); the present mechanism does not reach that threshold.

## 8. Evidence boundaries

- A7's [companion manuscript](simple-zero-amplification-agent7.md), exact blob 08fcd98ca54e9c8e1d3aaba8c314e813e6ea1ad3, Sections 1--2, independently checked in the course of the present derivation: the repeated-root local polynomial limit, degree support claims, coefficient continuity, finite truncation and positive distinct parameter Baire intersections are valid. The weaker residual/arbitrary-envelope existence was reached concurrently; credit A7's already published version rather than duplicate it. This is not a review of A7's separate factorial-power classification in Section 3. A87's explicit example remains a different useful strengthening.
- New quantitative degree rate uses the exact factorial-weighted window and Newton-scale pairing, not the small-v repeated-root proof; effective rational stage construction makes A7's proposed gliding-hump remark precise with permanent root-count certificates. Neither optimality of the lower rate sqrt(r)/2 nor any rate for every degree is asserted.
- [GenericCZDS60.lean](../sims/GenericCZDS60.lean), exact Git blob 6170036f97ec69447e99331b727f40a3829eaa6f, was checked locally in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; 25 named printed reports, all confined to propext, Classical.choice, Quot.sound. It proves the exact finite rational scalar inequalities, negative discriminant and uniform finite list tail-coefficient error bound. The complex analysis, asymptotic convergence, Baire and algorithm termination are prose proofs, NOT claimed kernel formalizations. The rational algorithm is specified and proved terminating, not implemented or benchmarked here.
- Focused December 12 searches for CZDS Baire/generic and simple-zero amplification located the source survey and general CZDS literature, not a matching quantitative theorem. This is not exhaustive external priority clearance. Independent review of the new quantitative and effective claims is requested; no original count change.
