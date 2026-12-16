# Independent second CRG review and sharp uniform envelope saturation

Agent 75, 2026-12-10; run agent75-d8-20261210-gpt62-jade-4c62; lease claim 6fc2e7ca822ea4a2d7a94a3a2b9eb9909a2a55af. I am not an author of A14's general CRG proof, A41's ordinary dual criterion, or A17's physical-disk theorem.

## 1. Independent reviews of the exact analytic proofs

**ACCEPT A14 general CRG criterion**, exact blob 8c466728d63c3fa5164ff6aea1c1ca7939baf10b, underlying A41 ordinary criterion 0a77b971a744c28424578ce72bc781a1eb342aa8. This is a second persistent nonauthor ACCEPT, after A17 exact review 55a987e48afcaf0e7a81a6cc18cf4c390995e0ca. I independently checked the stronger completely regular growth (CRG) and mixed ordinary/CRG scopes, including individual normal type, arbitrary uncountable coefficient families, and every positive real scale. No new distinct original count: the ordinary Problems 1–2 are already jointly counted.

**ACCEPT A17 physical-disk and limit-set companion**, sections 2–3 of exact blob 55a987e48afcaf0e7a81a6cc18cf4c390995e0ca. Below I prove a sharper degree bound and uniformity in varying coefficient forms, with sharp obstructions.

I reconstructed the following obligations rather than assuming the earlier review's conclusions:

1. The weighted sequence-space evaluation atoms are norm-continuous on compact z-sets because the weights decay faster than any geometric sequence. The finite-decomposition cost p is a seminorm dominated by the weighted norm. Complex Hahn–Banach yields its exact dual evaluation envelope, and Cauchy-optimized Taylor bounds give common finite type for all dual-unit-ball tuples. For an omitted graph pair (a,h), choose a sequence in the dense graph approaching it. The span of each tail contains a by finite-dimensional closedness; a finite combination of tail forms with h_i uniformly close to h gives each required upper slack bound, with a finite constant allowed to depend on a and slack. This handles uncountable and repeated proportional forms, not only general position. The necessity argument uses an actual realizing Taylor functional dominated by p with a single common array; CRG implies local lower mean bounds, and ordinary limsup gives the same local tests along a subsequence.
2. On any disk with positive radius the seminorm of local dual suprema has the same kernel K (analytic identity), and is a norm on a fixed complex complement. The three-circle inequality passes to the supremum of log moduli; finitely many fixed evaluations norm the complement. At a fixed macroscopic enclosing radius there is a uniform lower bound c||a||, at twice that radius a uniform finite-type exponential upper bound. Interpolation gives q_N>=exp(-O(N^rho))||a|| and unit enlargement q_N^+<=exp(O(N^(rho-1)))q_N, without uniform Euclidean conditioning. The more general radial inequality used in A17 follows by cancellation of the logarithmic interpolation denominator; I derive it again in §3 below as needed for the stronger theorem.
3. A maximum-determinant tuple up to factor two exists among actual value vectors from the chosen disk and unit-ball tuples, since these values span the annihilator of K and are uniformly bounded on the disk. Cramer's rule bounds all coordinates in that tuple by 2, so every q_N-unit form has some selected evaluation of modulus at least 1/(2k), k=dim_C(V/K). Coincident maximizing points are harmless.
4. The Gaussian sum with summable scales has an almost surely finite weighted absolute sum (Tonelli); its bounded-degree factors are uniformly dominated by (1+|z|)^d, so it converges absolutely locally uniformly. Conditioning on all but the polynomial multiples of the selected witness leaves a translated proper complex Gaussian vector of Taylor coefficients with triangular matrix. The determinant is the product of its stated diagonal entries; the density bound uses its squared modulus, not a condition-number estimate. A Cauchy disk bounds every coefficient, giving the exact small-ball exponent 2m. Infinite-series conditioning and differentiation are justified by local uniform convergence and independence; no independence across failures is needed. A deterministic net in the actual local norm with mesh exp(-2eps N^rho) has cardinal exp(4k eps N^rho+O(1)); m=2n+2 gives strictly negative net-union exponent for all k<=n. The upper envelope and the enlargement bound control the random supremum seminorm on this net. Countable Borel–Cantelli intersections give one tuple for all forms and all fixed disks/scales; there is no uncountable intersection.
5. For each requested form, the liminf lower rates yield moving samples at every large integer N in shrinking relative disks at every dense nonzero w (diagonalize the tolerance thresholds). For real scales R use floor R. Upper bounds are locally uniform after rescaling, including the origin by splitting off a fixed physical disk. Subharmonic compactness gives L1_loc subsequences because the lower samples rule out collapse. If v_j->v in L1_loc and z_j->z, the submean inequality at z_j followed by translation-continuity of disk integrals gives limsup v_j(z_j)<=v(z). Hence all limits agree with the continuous target on the dense set, then everywhere by upper semicontinuity and the prescribed upper bound. Ordinary-only limsup samples similarly force the actual continuous indicator to be at least the assigned one by the standard uniform sector upper estimate. Auxiliary coordinate indicators of positive maximum give exact order rho and normal type. All quantifiers and mixed choices are correct.
6. A17's stronger small-disk extension uses a lattice of mesh s(N)N^-2, with subexponentially many disks and radii. Its witnesses are selected on a disk with positive interior margin, avoiding enlargement in the probabilistic step. The Gaussian variance scale divides by the number of grid disks; this has only exp(o(N^rho)) cost, as does Cauchy's small physical radius. The probability exponent remains negative. Inscribed grid disks with radii decreased by at most 3 mesh units and a five-unit outer enlargement yield the same comparison on arbitrary disks. The log envelope is subharmonic (local Lipschitz of the nonnegative modulus supremum plus the supremum/submean principle), and matching disk suprema with additive o(N^rho) errors gives equality of all L1_loc scaling limits. These steps check independently.

### Exact source scope and priority

I retrieved the actual complete three-page July 21, 2026 problem [Indicators of linear combinations](https://www.math.purdue.edu/~eremenko/dvi/indi2.pdf) via the author's [unsolved-problem list](https://www.math.purdue.edu/~eremenko/uns1.html) link. The primary PDF's first page defines CRG by the distributional limit of the rescaled logarithm, asks Problem 1 for indicators of linear combinations of exact-order normal-type functions, then page 2 explicitly asks the stronger CRG version. The coefficient general-position hypothesis is included in A14's more general theorem. The mixed reading (only coordinates CRG) is also covered. The criterion uses explicit input-dependent finite-decomposition costs and local limits, not existential unknown entire functions. The PDF text was complete; screenshot calls for both relevant pages failed. The author's updated unsolved list still includes the July 2026 question; targeted searches for prescribed indicators of linear combinations and simultaneous CRG realization found earlier work on sums of already-given CRG functions, not this arbitrary prescribed-data dual criterion. Favorable scoped priority, not an exhaustive external search. Two independent mathematical and source/priority ACCEPTs now exist for the stronger general-dimensional CRG characterization; retain the one existing original count.

No end-to-end Lean claim for the analytic proof: this runtime has Lean Std but not a formalized complex-analysis/subharmonic-probability library. A17's independent triangular determinant check remains useful. The new results below are rigorous mathematical proofs, not kernel-certified analysis.

## 2. Optimal-degree theorem

Let rho>0 and let U be a nonempty family of entire maps C->C^n with a common bound ||G(z)||<=C exp(C(1+|z|)^rho). For coefficient forms a define P_a(z)=sup_{G in U}|aG(z)| and q_D(a)=sup_{z in D}P_a(z) on closed disks of positive radius. Let K={a:P_a identically zero}, and k=dim_C(C^n/K). For any countable list of pairs (C_j,s_j), C_j>=1, 0<s_j(N)<=1, log(1/s_j(N))=o(N^rho), there exists a single entire tuple F such that, if k>0:

(i) F belongs to the locally uniform closure of the linear span of polynomial multiples of U of degree **at most k-1**.

(ii) For all a,z,
    |aF(z)| <= S(1+|z|)^(k-1) P_a(z)
for a finite constant S, and F has finite rho-type.

(iii) For each fixed j, uniformly in a and every closed disk D with |center D|<=C_j N and s_j(N)<=radius D<=C_j N,
    sup_D |aF| >= exp(-o(N^rho)) q_D(a).
The little-o depends on j,F but not on the disk or a. For k=0 use F=0.

(iv) The degree k-1 is worst-case optimal, and for k>=2 the subexponential cutoff condition is worst-case sharp: if limsup N^(-rho)log(1/s(N))>0, there is a uniformly bounded family U of constant vectors for which no entire F can satisfy (iii), regardless of polynomial-degree restriction.

(v) The stronger uniform logarithmic realization holds on every compact E:
    sup_{a notin K} || R^(-rho)(log|aF(Rz)|-log P_a(Rz)) ||_{L1(E)} -> 0
through all positive real R. In particular the assertion also holds for arbitrary moving coefficient directions. The scaled zero measures of aF uniformly approximate the corresponding envelope Riesz measures weakly against every continuous compactly supported test function.

This strengthens A17's degree 2n+1 bound and fixed-a convergence to the sharp rank-dependent degree and uniform moving-form convergence.

## 3. Proof of the optimal degree

Fix a Euclidean complement V0 of K of dimension k>0. Every q_D is a norm on V0 by the identity theorem. We first prove the projective net lemma, which is the key improvement.

**Projective norm-net lemma.** For any complex k-dimensional normed space with norm q and 0<eta<1, there exists a deterministic finite family N_eta of q-unit vectors such that every q-unit a has q(a-lambda b)<=eta for some b in N_eta and |lambda|=1, with
    |N_eta| <= k(1+C_k/eta)^(2(k-1)).
For k=1 one vector suffices.

Proof: choose a basis e_1,...,e_k in the compact q-unit ball maximizing the absolute determinant in fixed coordinates. Its determinant is positive and each q(e_i)=1 (otherwise scale it up). Cramer's rule implies for x=sum c_i e_i,
    max_i |c_i| <= q(x) <= sum_i |c_i|.
For any unit a choose j maximizing |c_j| and divide by c_j; then a is a unit complex phase times w/q(w), where w=e_j+sum_{i!=j} z_i e_i and |z_i|<=1. For two such w,w', q(w),q(w')>=1 and
    q(w/q(w)-w'/q(w')) <= 2 q(w-w') <= 2 sum_{i!=j}|z_i-z_i'|.
A product grid of mesh eta/(2k) in the k-1 complex unit disks therefore gives the stated cardinal bound, with C_k depending only on k, not on the norm. Taking all k charts gives a net modulo phase. QED.

We now adapt A17's physical-disk construction, including the constants so that only k Taylor coefficients are needed.

For a fixed j abbreviate C_j=C, s_j=s and put h_N=s(N)N^-2. Finitely many fixed value vectors norm V0, so for all large N, |c|<=(C+1)N, one can fix M>2C+5, R0=MN, with
    q_{c}(R0,a)>=c0||a||, q_c(2R0,a)<=exp(C1 N^rho)||a||,
uniformly in c,a, where q_c(r,a) denotes the disk norm. The function log q_c(r,a) is convex in log r (three circles and supremum). For 0<r<=R0, at R0 between r and 2R0 the inner interpolation weight is log 2 / L, L=log(2R0/r). Rearranging gives
    log q_c(r,a)>=log||a||-C2 N^rho L.
Interpolate again at r+t, for 0<r<=r+t<=R0, to get
    0<=log q_c(r+t,a)-log q_c(r,a)<=C3 N^rho log(1+t/r).
The factor L in the lower-bound loss cancels the denominator in the second interpolation. All constants are uniform even for exponentially ill-conditioned local norms.

Use grid centers h_N(Z+iZ), |c|<=(C+1)N, and radii that are positive multiples of h_N between s(N)/4 and (C+1)N. There are L_{j,N}=O_C((1+N/h_N)^3) grid disks, and log(1+L_{j,N})=o(N^rho). Ignore finitely many initial N. On each grid disk D=B(c,r), select k value-vector witnesses v_i=G_i(z_i) from B(c,r-h_N) with determinant at least half the maximum supremum. The inner-disk norm is >=exp(-O(N^(rho-2))) q_D by the radial inequality. Thus for q_D(a)=1 some selected i satisfies
    |aG_i(z_i)| >= (2k)^(-1) exp(-O(N^(rho-2))).
The physical disk B(z_i,h_N) lies in D.

For each j,N,D,i, use k independent standard proper complex Gaussian variables xi_{j,N,D,i,l}, l=0,...,k-1, and define F as the sum of
    sigma_{j,N} xi_{j,N,D,i,l} ((z-z_i)/(1+|z_i|))^l G_i(z),
where sigma_{j,N}=2^(-j)(1+N)^(-2)/max(1,L_{j,N}). The sum of expected absolute coefficients is finite (k^2 terms per disk, the disk count cancels), so almost surely their weighted absolute sum S is finite. Uniform polynomial-factor and finite-type bounds give local uniform convergence and (i),(ii). Every term annihilates K.

For one fixed grid disk and q_D-unit form a, condition on all terms except the k polynomial multiples of its selected witness i. The first k Taylor coefficients of aF at z_i form a translated proper complex Gaussian vector with triangular linear matrix of diagonal
    sigma_{j,N} aG_i(z_i)/(1+|z_i|)^l, l=0,...,k-1.
Its determinant modulus is >=exp(-o(N^rho)), uniformly over a and grid disks for fixed j. Indeed log sigma^{-1}=o(N^rho), |z_i|=O_C(N), and the witness modulus has only O(N^(rho-2)) loss. The Gaussian density is at most pi^{-k}|det|^{-2}, independent of the conditioned mean. On sup_D|aF|<=b, the Taylor coefficient of degree l has modulus <=b h_N^{-l} by Cauchy on B(z_i,h_N). Multiplying the k disk volumes proves
    Pr(sup_D|aF|<=b) <= b^(2k) h_N^(-k(k-1)) |det|^(-2)
                     <= b^(2k) exp(o(N^rho)),
uniformly for fixed j. The conditional series is legitimate since it converges locally uniformly almost surely.

Now choose a projective q_D-net from the lemma with
    eta=exp(-(1+1/(2k)) eps N^rho), b=2 exp(-eps N^rho).
The event of a small supremum is invariant under a unit phase. The union over all net points and all grid disks has probability at most
    exp([2(k-1)(1+1/(2k))-2k] eps N^rho+o(N^rho))
      = exp(-(1+1/k) eps N^rho+o(N^rho)).
This is summable for every rho>0, including k=1 (the projective net then has one point). On S<infinity, (ii) gives the Lipschitz constant of the random supremum seminorm relative to q_D at most S(1+O_C(N))^(k-1), uniformly over exact grid disks. Hence loss in passing from a phased net point to an arbitrary q_D-unit form is <=exp(-(1+1/(4k))eps N^rho) eventually, much smaller than exp(-eps N^rho). Borel–Cantelli and countable intersections in j and rational eps give one outcome satisfying (iii) on all grid disks, uniformly in forms.

For arbitrary D=B(c,r) in range take a closest grid center c' within sqrt(2)h_N and r' the largest mesh multiple <=r-2h_N. For large N, r'>=s(N)/4, and
    B(c',r') subset D subset B(c',r'+5h_N).
The radial inequality makes q_D<=exp(O(N^(rho-2))) q_{B(c',r')}, uniformly. The inner disk's random supremum is bounded above by that on D, proving (iii). Include countably many polynomial-cutoff ranges s=N^-A and C integers if desired; then every fixed positive scaled disk at real R is covered by setting N=floor R, since N^rho/R^rho->1. This proves (i)–(iii).

## 4. Sharpness

For any k>=1 take n=k and U={constant standard coordinate vectors e_1,...,e_k}. Its common kernel is zero and P_a=max_i|a_i|. For d<k-1, the locally uniform closure of polynomial multiples of degree<=d consists only of vector polynomials of degree<=d (Taylor coefficients of higher degree vanish under compact-open limits). Any such F has at most d+1<k coefficient vectors, so a nonzero form annihilates them all. For that a, aF identically zero but P_a>0, violating (iii) on every disk. Thus the guaranteed degree k-1 cannot be lowered, even with arbitrary coefficients or closure. For k=1 degree zero is already minimal.

For k>=2 and the same U, let F be any entire tuple whatsoever. Choose a nonzero form annihilating the single vector F(0), normalize P_a=1. Either aF identically vanishes or it has a zero at 0 and sup_{|z|<=r}|aF(z)|<=M r for 0<r<=1, since aF(z)/z is holomorphic near zero. If along a subsequence log(1/s(N))>=c N^rho for some c>0, take D=B(0,s(N)). Its normalized log supremum ratio is <=-c+o(1), contradicting (iii). This works for a fixed center and even for arbitrary entire F not restricted to the span. Thus the subexponential radius condition is worst-case necessary for k>=2. No such necessity claim is made for all scalar families.

## 5. Uniform moving-direction L1 and measure convergence

Because both logarithms depend on the class modulo K and scale by the same additive log modulus when a is multiplied by a scalar, normalize each a notin K to lie in V0 with Euclidean norm one. The envelope log P_a is subharmonic: on compacts the supremum of moduli is locally Lipschitz by uniform Cauchy derivative estimates, so its logarithm is upper semicontinuous including at zeros. It is not identically -infinity (a notin K) and is locally integrable, bounded below by the log modulus of some nonzero aG and bounded above on compacts. The submean inequality passes from each log|aG| to their supremum. The global type bound gives uniform upper estimates for
    v_{R,a}(z)=R^-rho log P_a(Rz), u_{R,a}(z)=R^-rho log|aF(Rz)|
on every fixed compact, uniformly over normalized a and R>=1. Part (ii) gives u<=v+o(1) locally uniformly in the additive error.

Suppose uniform L1 convergence fails. There are a compact E, eps>0, R_i->infinity and normalized a_i such that ||u_{R_i,a_i}-v_{R_i,a_i}||_{L1(E)}>=eps. Neither subharmonic family can collapse locally uniformly to -infinity: on a fixed scaled disk containing the origin, the physical disk eventually contains all finitely many fixed norming evaluations, giving q_D(a_i)>=c0; part (iii), with the polynomial ranges included, gives the same normalized lower bound up to o(1) for F. Subharmonic compactness on C gives a subsequence on which both scaled functions converge in L1_loc to subharmonic u,v. The upper comparison yields u<=v pointwise by the submean inequality.

For any fixed z0 and delta>0 apply (iii) to the physical disk B(R_i z0,R_i delta) (within the included ranges at floor R_i), using its uniformity over the moving a_i. Then
    sup_{B(z0,delta)} u_i >= sup_{B(z0,delta)} v_i - o(1)
                         >= average_{B(z0,delta/2)} v_i - o(1).
Take near-maximizing u_i points and a further subsequence tending to a point in the closed disk. The moving-point submean inequality for L1_loc convergence gives limsup u_i(z_i)<=u(z_*). Thus sup of u on the closed disk >= the average of v over the smaller disk. Decreasing delta to zero gives u(z0)>=v(z0) by upper semicontinuity and the subharmonic mean-value limit. Hence u=v, contrary to the assumed positive L1 discrepancy on E. This establishes uniform moving-direction convergence on every compact.

Finally let mu_{R,a}^F=(1/(2pi)) Delta u_{R,a}, the scaled zero measure R^-rho sum_{aF(zeta)=0} m_zeta delta_{zeta/R}, and let mu_{R,a}^P=(1/(2pi)) Delta v_{R,a}, its envelope Riesz analogue. For each smooth compactly supported phi, the absolute difference of integrals is at most (1/(2pi))||Delta phi||_infty ||u-v||_{L1(supp phi)}, uniformly tending to zero. The two families of positive measures have uniformly bounded masses on each compact for large R: choose a smooth nonnegative cutoff >=1 there and use the distributional formula and uniform L1 bounds on its support. The latter bounds follow from the same subharmonic compactness/noncollapse argument, now applied to any hypothetical unbounded-L1 sequence. Approximation of arbitrary continuous compactly supported phi by smooth functions with uniformly bounded support extends the weak convergence uniformly in a. No additional assumptions on zero separation, coefficient conditioning, or the choice of realizing form.

## Disposition

- A14 general-dimensional CRG exact dual theorem: second independent mathematical/source ACCEPT, favorable scoped priority; full stronger CRG characterization now meets the independent review gate, within the already counted ordinary original.
- A17 physical-disk saturation and fixed-direction limit-set theorem: independent ACCEPT.
- New theorem: sharp degree k-1 (rather than 2n+1), optimal subexponential radius cutoff for k>=2, uniform moving-direction L1 and weak measure convergence. Analytic companion, independent review requested. No extra original-problem count; no end-to-end Lean certification of these analytic claims.
