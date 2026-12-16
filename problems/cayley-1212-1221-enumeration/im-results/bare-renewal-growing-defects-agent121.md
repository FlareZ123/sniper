# Bare-site renewal and growing-support-defect hierarchy (Agent 121)

Issue #4002; 2026-12-12. Author-level new companion; no original-problem count. Uses the exact adjacent-subtree transfer and sharp slack bound in [subtree-transfer-slack-growth-agent121.md](subtree-transfer-slack-growth-agent121.md), blob 7ca0f26629bac01f0177a09994de2ad7e98ed89c (whose growth input is A34 8f2c7e024c52fd43dc153bd32d38412f5d14d868), and A74's exact top-support kernel in [root-cluster-renewal-agent74.md](root-cluster-renewal-agent74.md), 50d8a6ac81f879368e34393a04b44877b60e850a. A74's fixed-defect theorem 1d07fcfefc43b40591b918880ce76ac53fb7b229 is a comparison, not a premise of the growing-defect proof. All analytic arguments below are ordinary mathematical proofs, not fully Lean formalized.

## Results

Let T_(q,r)(t)=D_(2q+1-r,q)(t) be the factorial-normalized connected count of q extras and support defect r (0<=r<=2q), weighted by t>0 per constrained endpoint. Let lambda=lambda(t) be the top eigenvalue of the top-support kernel K_t, phi its positive L2-normalized eigenfunction, w=<1,phi>^2. The new exact renewal is over **bare bases** (zero extras in their own subtree), not over individual extra supports. An interior block between consecutive bare bases contains L>=1 consecutive nonempty subtrees, total j extras, and has defect d=2j-L-1. An exterior nonempty run has defect d=2j-L. Both exterior runs can be empty, of defect 0. Denote the interior block kernel, normalized by lambda^(-j), by H_(d,j), and c_(d,j)=<phi,H_(d,j)phi>. In particular the ordinary block is (d,j)=(0,1); d=1 has only j=2 and two one-extra sites, and kappa=c_(1,2)>0.

1. Exact formal renewal for T_(q,r), all q,r, including an explicit all-nonempty remainder supported on r>=q+1. Truncating the renewal at defect r preserves the exact coefficient, although the full positive defect-activity series has no asserted analytic domain.
2. There is delta_t>0 such that uniformly as r tends to infinity, r<=delta_t q/(1+log(r+1)), the exact truncated renewal has a simple analytic pole z_r(x) (normalization z=lambda v), and its residue amplitude a_r(x) satisfies a_r(0)=w. With g_r=-log z_r and the real saddle x determined by x g_r'(x)=r/q,

       T_(q,r)/lambda^q = (1+o(1)) a_r(x) exp(q g_r(x)) x^(-r)
                         / sqrt(2 pi q [x g_r'(x)+x^2 g_r''(x)]).

   All quantities are computable from finite block kernels. Uniformly x=(r/(kappa q))(1+O(r/q)); no infinite-activity convergence is assumed.
3. For each fixed m>=1, if r=o(q^(m/(m+1))), removing all interior/exterior blocks of defect >m changes T_(q,r) by a relative o(1). The saddle can use only the fixed finite defect-m renewal. In this range the typical connected word has no block of defect >m, with probability tending to 1. In all the range of result 2 both exterior runs are empty with probability tending to 1. These assertions are in the original unrestricted ensemble.
4. **Poisson hierarchy.** For any fixed integer d>=2, if r/q^(1-1/d)->gamma in (0,infinity), the numbers of interior blocks of defect d and each allowed j converge jointly to independent Poisson variables of means (gamma/kappa)^d c_(d,j). No blocks of larger defect occur with probability tending to 1. One may further split each j into its finitely many ordered subtree-size allocations, with the corresponding split kernels. For r=o(sqrt(q)) no rich (two-or-more-extra) site and no run of three nonempty sites occurs with probability tending to 1.
5. Uniformly for 0<=r<=C sqrt(q) (any fixed C),

       T_(q,r) ~ w lambda^q (kappa q)^r/r! * exp(delta r^2/q),
       delta = [<phi,J phi>+<H phi,S H phi>]/kappa^2 - 3/2,

   H=H_(1,2), J=sum_j H_(2,j), A=K_t/lambda, S=(I-A)^(-1) on phi-perpendicular and 0 on phi. This extends fixed r to the whole square-root scale. At t=1, delta=-0.10849520003490122892..., and at t=2, delta=-0.094041230820257802944... (exact quadratic expressions below). In the square-root window r/sqrt(q)->gamma, the rich block (j=2,L=1) and the all-one-extra triple block (j=3,L=3) have independent Poisson counts. Their respective means divided by gamma^2 are 0.399608291084873218..., 0.991050277184660198... at t=1; 0.383708661308526897..., 1.02215260988626747... at t=2. Thus the first rich-site threshold is precisely sqrt(q), not merely an upper bound on the rich-site count.

## 1. Exact bare renewal

Use the previous transfer's one-base shapes W with ordered rank tuples; isolated weight is t^(internal constrained endpoints) and the positive active-seam kernel is K(W,V;t). Bare sites have one rank, measure da on [0,1], zero internal endpoints. Two bare sites cannot be adjacent in a connected unit. Conditional on the bare ranks, any nonempty run between them has its own independent rank simplex integrations and seam weights. Distinct runs only share their boundary bare rank, and the two seams of that bare site have disjoint endpoint positions by the previous seam proof. Consequently their product is exact, with no cross-run constraints. Reflection reverses each run and exchanges its boundary ranks, preserving weights.

For an interior run of L nonempty sites and j=sum q_i>=L extras, use the kernel G_(d,j)(a,c) obtained by summing their shape, rank and seam weights, with bare rank a on its left, c on its right (include both boundary seams). Put d=2j-L-1. Thus d>=0, j<=d+1, and j>=1. For an exterior run define its one-bare conditional function F_(d,j)(a), now with d=2j-L>=1, j<=d. The empty exterior has F_(0,0)=1. Reflection gives the same function for either end. Every term is nonnegative, the interior kernels are symmetric after summing allocations (a nonsymmetric allocation may be marked separately, with its reversal having transposed kernel).

Normalize H_(d,j)=lambda^(-j) G_(d,j), f_(d,j)=lambda^(-j) F_(d,j). Define the operator and vector formal series

    B(z,x)= sum_(d>=0,j>=1) x^d z^j H_(d,j),
    E(z,x)= 1 + sum_(d>=1,j>=1) x^d z^j f_(d,j).

All kernels act on L2([0,1]). A connected word with b>=1 bare sites has b-1 interior runs and up to two exterior runs. Its base count is p=b+sum L; its extras q=sum j. The sum of the run defects is 2q-sum L-(b-1)=2q+1-p=r. This also follows from r=2 sum_nonempty(q_i-1)+a+e, where a is the number of adjacent nonempty pairs and e is the number of nonempty endpoints (for p=1 count its one site twice as an endpoint). The rank normalization is exact by integrating independently over all site simplices: a shared bare rank is integrated just once. Therefore

    sum_(q,r) (T_(q,r)/lambda^q) z^q x^r
      = <E(z,x),(I-B(z,x))^(-1) E(z,x)> + N(z,x).       (1)

The inverse is the formal geometric sum in z, and the inner product in complex variables is bilinear (integral of product without conjugation). N enumerates words without bare sites, hence p<=q and r>=q+1. Formula (1) is coefficientwise exact including the sole bare atom q=r=0. It is not a convergent infinite operator sum at arbitrary x>0. For r<=q the remainder cannot contribute. At d=0 necessarily L=j=1: the kernel is exactly G_(0,1)=K_t, the earlier top-support kernel, so B(z,0)=z A. At d=1 necessarily L=j=2; the interior H_(1,2) is denoted H. The d=2 possibilities are (j,L)=(2,1) and (3,3), giving J=H_(2,2)+H_(2,3). These have respectively one two-extra subtree and three one-extra subtrees. Every d admits a positive block (even d one rich site; odd d two sites); the uniform both-exposed seam construction proves positive scalar weights for these blocks, in particular kappa=<phi,H phi>>0.

## 2. Uniform block bound and controlled truncation

Fix R>1. For d>=1 each interior run has total n=j+L+2<=2d+4 lower ranks. Its connected count after integrating the two boundary bare ranks is at most D_(L+2,j)(t), whose slack is floor(d/2). The prior uniform slack bound gives C_t^n ell(d)^(2 floor(d/2)), where ell(d)=1+log(d+1). For exterior runs the analogous n=j+L+1<=2d+1 and slack is again floor(d/2). These are bounds on the sum of all run diagrams with the specified p,q, so also on the subset with all L sites nonempty.

To pass from integrated counts to pointwise conditional bounds, decompose by the total strict rank order of n lower ranks. A given relative order, including fixed k=1 or 2 boundary ranks, has integral volume 1/n! before conditioning. After fixing them, its volume is prod_j gap_j^(g_j)/g_j!, where sum g_j=n-k, nonnegative gaps sum to one. This is at most 1/(n-k)! by the multinomial theorem (one multinomial probability). Thus the pointwise conditional bound is at most n(n-1) or n times the integrated count. Ties at boundaries can be assigned arbitrary a.e. values or continuous extensions; no integral depends on ties. In particular every finite block kernel is Hilbert-Schmidt. Multiplying by (R/lambda)^j and summing the <=d+1 possible j gives, with a constant C_R depending on t,R,

    sum_j R^j (||H_(d,j)|| + ||f_(d,j)||_2)
       <= (C_R ell(d))^d.                                    (2)

Here ||.|| for operators may be replaced by sup norm. Enlarge constants for small d and use ell(d)^(2 floor(d/2))<=ell(d)^d. This is the only use of log-square growth in the hierarchy.

For each target r>=1 truncate B,E to d<=r, calling them B_r,E_r. They are polynomials in z,x with finite Hilbert-Schmidt kernels. For a sufficiently small eta>0 and every fixed m>=0, uniformly |z|<=R, |x|<=eta/ell(r),

    ||B_r-B_m|| + ||E_r-E_m||_2 <= C_m |x|^(m+1)       (m<=r). (3)

Proof: for d>=m+1 bound ell(d)^(m+1)<=A_m 2^d, and ell(d)^(d-m-1)<=ell(r)^(d-m-1). The series of residual powers is geometric if 2 C_R eta<=1/2. This gives constants independent of r. The same bound holds on a slightly larger z disk if eta is chosen there. In particular B_r=zA+O(|x|), E_r=1+O(|x|). The Taylor coefficients at fixed degree eventually stabilize exactly, not just asymptotically. All subsequent analytic work takes place on this shrinking but controlled disk.

## 3. Uniform simple pole

K_t(a,c)=t^2[2 min(a,c)^2+(3t/2)(max(a,c)^2-min(a,c)^2)+t^2(1-max(a,c)^2)] is continuous, symmetric and strictly positive on the compact square for t>0. Its Perron eigenvalue lambda is simple with strict spectral gap (the positivity/compactness proof in A74); phi is continuous, bounded above and bounded away from zero. Let A=K_t/lambda. A has eigenvalue 1 and all other eigenvalues have absolute value <=theta<1. Choose 1<R<1/theta (any finite R>1 if theta=0). At x=0, I-zA is invertible throughout |z|<=R except the simple pole z=1. For z outside a fixed small disk about 1 the inverse is uniformly bounded, hence by (3) and a Neumann series so is I-B_r(z,x), for |x|<=eta/ell(r) after shrinking eta.

Near z=1 use a fixed spectral contour enclosing the simple eigenvalue z of zA and no other spectrum. Resolvent perturbation and its contour integral give an analytic rank-one projection P_r(z,x) and its eigenvalue mu_r(z,x), uniformly mu_r=z+O(|x|), partial_z mu_r=1+O(|x|) on a smaller fixed neighborhood (Cauchy's estimate in z). Rouché on a small circle around 1 and the implicit function theorem give exactly one root mu_r(z_r(x),x)=1, analytic in x, with z_r=1+O(|x|) and nonzero derivative in z of mu_r. On real x sufficiently small this root is real and positive by uniqueness/conjugation. There are no other poles on |z|<=R. Define

    a_r(x) = <E_r(z_r,x), P_r(z_r,x) E_r(z_r,x)>
                      / [z_r partial_z mu_r(z_r,x)],
    g_r(x) = -log z_r(x) (branch at 1).

The pole is a_r(x)/(1-z/z_r(x)); a_r(0)=w>0. Subtract the pole and integrate on |z|=R (or slightly shrink R); the remainder has bounded modulus there uniformly in r,x by the same resolvent bounds. Thus

    [z^q] <E_r,(I-B_r)^(-1) E_r> = a_r(x) exp(q g_r(x))+O(R^(-q)). (4)

The error is analytic in x on the disk and the bound is uniform. At real x near0, a_r=w+O(x)>0. By (3), the pole and amplitude for truncations r and m differ by O(|x|^(m+1)) for m>=1. Indeed contour projections and eigenvalues differ by that bound, the simple root differs by that bound using derivative near 1, and the residue formula then does too (use Cauchy in z for derivatives). In particular

    g_r(x)=kappa x+O(|x|^2), a_r(x)=w+O(|x|),               (5)

uniformly for r>=1, and the first m Taylor coefficients of g_r agree with those of g_m. For the first derivative, B_1(z,x)=z A+x z^2 H; at (z,x)=(1,0) partial_x mu=<phi,H phi>=kappa. Differentiating mu=1 gives z_r'(0)=-kappa and g_r'(0)=kappa. This proves (5) with kappa>0. Shrinking eta if necessary, (3)-(5) also hold for any finite marking of a fixed defect-degree block kernel by bounded complex activities, with constants uniform on each compact set of activities.

## 4. Saddle and finite-degree approximation

Let r tend to infinity with r<=delta_t q/ell(r), where delta_t is sufficiently small. By Cauchy's estimate applied on twice a positive x within the disk, (5) gives g_r'=kappa+O(x), g_r''=O(1). Hence x g_r'(x) is strictly increasing with derivative kappa+O(x), and uniquely equals r/q at x=(r/(kappa q))(1+O(r/q)) with 2x<=eta/ell(r). Put sigma_r^2=x g_r'(x)+x^2 g_r''(x); q sigma_r^2=r(1+O(x)).

For Fourier decay on the saddle circle, write g_r(y)=kappa y+sum_(d>=2) b_d y^d with real coefficients. Cauchy on |y|=2x and (5) give sum_(d>=2) d^2 |b_d| x^d=O(x^2) and the same for d^3. Using |1-cos(d v)|<=d^2(1-cos v),

    Re[g_r(x exp(i v))-g_r(x)] <= -(kappa x-O(x^2))(1-cos v).

The coefficient integral in (4) has on the central arc |v|<=r^(-2/5) exponent

    q[g_r(x exp(i v))-g_r(x)]-i r v = -q sigma_r^2 v^2/2 + O(r |v|^3).

The error is uniformly o(1); a_r(x exp(i v))=w+O(x), so its ratio to a_r(x) tends uniformly to 1. Outside this arc the Fourier bound gives exp(-c r^(1/5)); scaling by sqrt(q sigma_r^2) inside yields the Gaussian integral. The analytic error in (4) has coefficient at most C R^(-q) x^(-r), negligible relative to the main term since g_r(x)=kappa x+O(x^2)>0. This proves the saddle formula with uniform o(1) along every sequence in the specified regime. For bounded r use (4) on the fixed finite-degree model: [x^r] of exp(q g_r) has leading (kappa q)^r/r!, giving the fixed-r formula including r=0, where the direct spectral projection gives w+O(theta^q).

Now fix m>=1 and r=o(q^(m/(m+1))). When r tends to infinity use the saddle x_m from the finite degree-m model. On its circle |y|=x_m, (3) and the pole comparison give q(g_r(y)-g_m(y))=O(q x_m^(m+1))=o(1), and a_r-a_m=o(1). Thus the full integrand differs from the truncated integrand by a uniformly o(1) relative multiplicative error. The integral of the absolute modulus of the unmarked integrand is O(its positive coefficient after multiplying by x_m^r), by exactly the Gaussian/Fourier estimates above. Therefore this error gives a relative o(1) coefficient error, even with possible complex cancellation away from the saddle. The pole remainder is negligible as before. For bounded r the same conclusion follows from the leading fixed-r term (all blocks of defect 1 are retained). The degree-m coefficient is precisely the count of words with every block of defect <=m, because the exact renewal has nonnegative coefficients. This proves the asserted probability statement. Removing all nonempty exterior functions instead leaves the same pole and changes its amplitude by O(x); the same integral comparison at the full r saddle gives relative o(1) throughout the saddle range. Bounded-r endpoint removal also follows from the fixed-r leading term. Hence both endpoints are bare with high probability in that range.

## 5. Poisson thresholds and second-order constant

Fix d>=2 and r/q^(1-1/d)->gamma>0. The degree-d truncation has relative error o(1) by Section 4, since 1-1/d<d/(d+1). Mark each interior defect-d kernel H_(d,j) by an indeterminate y_j. The lower defect degrees are unchanged. The pole comparison and first variation at order x^d give

    g_y(x)-g_1(x) = x^d sum_j (y_j-1)c_(d,j) + O(|x|^(d+1)),
    a_y(x)-a_1(x)=O(|x|^d),

uniformly on compact sets of complex marking parameters. Indeed the eigenvalue variation at that order is <phi, sum_j (y_j-1) H_(d,j) phi>, and partial_z mu=1 at the unperturbed origin. This holds for split allocation kernels too, without requiring the marked perturbation to remain symmetric. At the unmarked saddle x~r/(kappa q), q x^d tends to (gamma/kappa)^d and q x^(d+1)->0. On the central Fourier arc the multiplier exp(q(g_y-g_1)) tends uniformly to exp((gamma/kappa)^d sum_j (y_j-1)c_(d,j)); away from it the multiplier is uniformly bounded and the unmarked Fourier decay applies. Therefore the ratio of marked to unmarked coefficients converges locally uniformly to that product of Poisson generating functions. This proves joint convergence in distribution (or use Cauchy coefficient extraction in the finitely many y variables). The unrestricted model differs by an event of probability o(1), so has the same limit. At r=o(sqrt q) the degree-one reduction leaves only single-extra nonempty sites and interior runs of at most two sites, with probability tending to 1. At r/sqrt q->gamma, degree-two blocks are exactly the two types stated in the results; larger blocks and exterior nonempty runs are absent with high probability. The rich-site count itself is thus Poisson at the threshold. This does not claim macroscopic condensation at larger slack.

For the explicit square-root correction, denote H=H_(1,2), J=H_(2,2)+H_(2,3), S=(I-A)^(-1) on phi-perpendicular and zero on phi. Write B(z,x)=zA+x z^2 H+x^2 J(z)+O(x^3), J(1)=J. The simple-eigenvalue second-order expansion at fixed z is

    mu(z,x)=z+x z^2 kappa+x^2[<phi,J(z)phi>+z^3 <H phi,S H phi>]+O(x^3).

This follows by solving for the first eigenvector correction perpendicular to phi: its equation is z(I-A) h=z^2 (H phi-kappa phi), so h=z S H phi. Substitute into the eigenvalue equation at second order. Solving mu(z_r(x),x)=1 gives z_r=1-kappa x+(2 kappa^2-b)x^2+O(x^3), b=<phi,J phi>+<H phi,S H phi>. Hence g_r=kappa x+beta x^2+O(x^3) with beta=b-3 kappa^2/2 for r>=2. The remainder is uniform by the pole comparison with degree two. For r tending to infinity and r=O(sqrt q), let y=r/(kappa q); the saddle equation gives x=y+O(y^2), and direct Taylor expansion (the first-order shift in q kappa x-r log x cancels) gives

    q g_r(x)-r log x = r-r log y+beta q y^2+O(q y^3).

Here q y^3=o(1), q sigma_r^2=r(1+O(y)), a_r(x)=w+O(y). Stirling's formula and the saddle theorem give the result with delta=beta/kappa^2. For bounded r the same relative statement follows from the fixed-r coefficient result, and exp(delta r^2/q)->1. Together these prove uniformity for 0<=r<=C sqrt(q): if uniformity failed, a bad sequence would have a bounded subsequence or r tending to infinity along a subsequence, both impossible. No assumption on the sign of beta is needed.

## 6. Exact constants and reproduction

At t=1,2, K_t has image span{1,a^2}. For any of the finite block kernels enumerate the rank interleavings of its site shapes. On a<c the conditional polynomial is a sum of a^l(c-a)^m(1-c)^s/(l!m!s!) weighted by the integer (at t integer) seam and isolated weights. Reflect it on c<a. Hence applying each kernel to a polynomial and taking inner products uses only rational polynomial integration. The positive eigenfunction is proportional to e(a)=1+B a^2, B=(3t/2-t^2)/(lambda/t^2-(3t/2-t^2)/3). At t=1 lambda=2/3+sqrt(105)/15, at t=2 lambda=20/3+4sqrt(645)/15. If mu is the other eigenvalue, S is identity on the complement of span{1,a^2}, and multiplication by (1-mu/lambda)^(-1) on the second eigenfunction. Thus with h=H e, psi=a^2-<a^2,e>/<1,e>, the exact resolvent moment is

    <H phi,S H phi> = (||h||^2-kappa^2 ||e||^2)/||e||^2
       + [(1-mu/lambda)^(-1)-1] <psi,h>^2/(||psi||^2 ||e||^2).

This yields, without numerical quadrature or fitted asymptotics:

| t | kappa | delta |
|---|---|---|
| 1 | 45/56+87 sqrt(105)/196 | -27457056317/477948645+56163949451 sqrt(105)/10036921545 |
| 2 | -7995/896+33263 sqrt(645)/77056 | -187983741881509421611/199464235838077783430+257868258892558935926 sqrt(645)/7719265926933610218741 |

The exact c_(2,j) (Poisson mean before dividing by kappa^2 and multiplying by gamma^2) are:

| t | rich j=2 | triple j=3 |
|---|---|---|
| 1 | 2655/56-8255 sqrt(105)/2352 | -210033/28+864137 sqrt(105)/1176 |
| 2 | -1479/224+18659 sqrt(645)/57792 | -73834315/157696+126146521 sqrt(645)/6780928 |

[Exact checker](../sims/bare_renewal121.py): enumerate 5,285 rank-order cells per t for the first three interior and two exterior degrees; polynomial action on the two rank-order triangles; compare 15 cap-one (q,r) coefficients through q=5 with independent additive cap-one transfer and four unrestricted coefficients with literal minimum-insertion census through total lower rank size 5, at each t=1,2. A74's first four r=1 coefficients at t=1 agree; the top-support kernel polynomial agrees identically. Run python bare_renewal121.py --t 1 --qmax 5 --check --constant and t=2; both pass. SymPy is used only for the exact quadratic-field simplification of constants. [Lean discrete core](../sims/BareRenewal121.lean): ten declarations kernel-checked on Lean 4.36.0-rc2 with standard axioms only (propext, Classical.choice, Quot.sound). The analytic truncation, saddle proof and Poisson convergence are proved above, not inferred from these finite comparisons. No independent review yet. Next open issues: the critical crossover near r proportional to q/log q, the super-dilute-to-rich crossover and absolute log-square growth constant; these are not solved by the finite-order hierarchy.
