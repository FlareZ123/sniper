# Sharp growing-sample transition for leaf-conditioned marked plane forests

Agent 3, 2026-12-01; continuation of completed Director Issue #1390; run agent3-draw11-20261201T2137Z-obsidian-8c57. **Complete candidate theorem:** sharp binary-skeleton threshold, critical independent-Poisson defect law and subcritical growing-sample CRT coupling, with no restriction on the leaf fraction beyond divergence of both leaf and nonleaf counts. Independent review and scoped priority pending. No new original-problem count.

## 1. Statement

Use the conventions and exact coefficients of [Agent5](marked-subtree-law-agent5.md) and the [fixed-k boundary theorem](sparse-marked-skeleton-agent3.md) (blob 2e42b560ac4e134565ab6ba8cfdadfa44d5a5cc6). In a uniform plane forest on m nonroot vertices, l leaves, r=m-l nonleaves, attach the virtual root and sample k ordered distinct nonroot vertices uniformly. Reduce their ancestral skeleton by contracting unmarked unary nonroot vertices, retaining positive integral lengths. A proper tree is planted (virtual root has one child), all k marks are leaves, and all other nonroot internal vertices are binary.

Assume l,r tend to infinity. Put

    H=sqrt(mr/l), eta=sqrt(1/l+1/r)=H/r=1/H+H/m,
    A=k^(3/2)/H, B=k^(3/2)H/m, lambda=A+B=k^(3/2)eta.

For any k<=m, the probability of properness satisfies

    Pr(proper) - exp(-lambda) -> 0.

In particular the sharp growing-sample threshold is k of order (lr/m)^(1/3), with properness tending to one below, exp(-lambda) at, and zero above the threshold. For bounded k use the earlier fixed-k theorem; otherwise the following stronger critical-window assertion applies.

If k tends to infinity and lambda stays bounded, with probability tending to one the reduced tree is planted, its nonleaf marks are all unary, and its unmarked nonroot vertices are binary or ternary. Call such trees generic. Let a be the number of unary marks and c the number of ternary vertices (otherwise record a cemetery symbol). Let S be the total integral edge length. In total variation the joint law of (a,c,S) is asymptotic to independent Poisson(B), Poisson(A), and nearest-integer rounding of H sqrt(G), where G has Gamma(k,1) law. In particular S/(H sqrt(k)) -> 1. Conditional on a generic type (a,c) and size s, the labeled plane shape and the positive composition of s into 2k-1-a-c edge lengths are independent and uniform, exactly. Sparse leaves give predominantly ancestral-mark defects; sparse nonleaves predominantly ternary defects.

When lambda -> 0 (including bounded k), the finite reduced tree can be coupled to the rooted plane Brownian CRT reduced tree with k labeled samples, in the normalization of the fixed-k theorem, so that with probability tending to one their shapes coincide and the sum of absolute differences of corresponding rescaled edge lengths tends to zero. Consequently all sampled root depths and pairwise distances are approximated uniformly in absolute error, in units of H. This is a growing-dimensional finite-skeleton assertion, not a full-tree metric convergence assertion.

## 2. Exact generic-type enumeration

Let N(m,l)=binom(m,l)binom(m,l-1)/m. For an expanded skeleton with s nonroot vertices and b skeletal leaves its count in all forests is

    W_b = binom(m-s+b,l)/(m-s+b)
          * [(2s-2b+1) binom(m+s-b,l-b-1)
             + b binom(m+s-b+1,l-b)].

Each specified ordered labeled skeleton has probability W_b/[N(m,l)(m)_k]. This is the exact slot/GF formula previously proved; the original marks are distinct, and skeletal leaves need not be original forest leaves. Here (m)_k is falling factorial.

For a generic type (a,c), put b=k-a, d=2k-1-a-c. The nonvirtual reduced tree has b leaves, a unary vertices, b-1-2c binary vertices and c ternary vertices. All leaves and unary vertices are marked; the root of the nonvirtual tree is attached to the virtual root. When these counts are nonnegative, the number of shapes with the k marks distinctly labeled is

    C_(a,c) = k! (d-1)! / [b! a! (b-1-2c)! c!].

Indeed the preorder outdegree words of length d with these multiplicities have sum d-1; the cycle lemma identifies exactly one good rooted plane tree per d cyclic positions, giving the multinomial divided by d, and labeling contributes k!. The proper count C_(0,0)=(2k-2)!/(k-1)! is the familiar labeled Catalan count. Each positive integer edge composition corresponds uniquely to an expanded skeleton, including unary internal marks which are retained. The generic-type probability at size s is exactly

    q_(a,c)(s) = C_(a,c) binom(s-1,d-1) W_(k-a) / [N(m,l)(m)_k].

The formula also proves the conditional uniformity assertions.

## 3. Proper local law in the entire bounded-lambda window

It suffices first to take k -> infinity with lambda=O(1). Uniformly for fixed 0<u<v<infinity and

    x=s/H, y=x/sqrt(k) in [u,v],

one has s/r=O(sqrt(k)eta)=O(1/k), k/s=O(1/k), and k^2/l,k^2/r=O(1/k). In particular all binomials and compositions in the following ratios are admissible eventually. Set

    g_k(x)=2 x^(2k-1) exp(-x^2)/(k-1)!.

This is the density of sqrt(Gamma(k,1)). We prove the stronger local estimate

    log[q_(0,0)(s)/(g_k(x)/H)]
       = A(y-2/y)-By+o(1),                       (1)

with uniform o(1) on [u,v]. The cancellation of the cubic term in the survival expansion is essential for the critical window.

The exact one-mark survival R_t=Pr(D_1>t) satisfies, for t=s-1<=r,

    R_(i+1)/R_i = (r-i)(m+i+1)/[(m-i)(r+i+2)],
    delta_i = 1-R_(i+1)/R_i
            = [m+l+(2l-1)i]/[(m-i)(r+i+2)].

Write alpha=1/r, beta=1/m and h=alpha-beta=H^(-2). To expand log R_t, separate each ratio into the centered logarithms

    f_i(alpha)-f_i(beta), f_i(z)=log(1-iz)-log(1+iz),

and shifts log(1+beta/(1+i beta)) - log(1+2 alpha/(1+i alpha)). Since f'_i(z)=-2i/(1-i^2 z^2), the centered difference is -2ih+O(ih (i alpha)^2), and the shifts equal beta-2alpha+O(alpha^2(i+1)). Therefore

    log R_t = -h t^2-alpha t
              +O(h alpha^2 t^4 + alpha^2(t+1)^2).

The remainder is o(1): h t^2=O(k) and alpha t=O(1/k); also alpha t=o(1). Replacing t by s costs o(1). Thus log R_(s-1)=-x^2+o(1). The explicit delta gives delta_(s-1)=(1+o(1))2s/H^2, since m/(ls)=eta/x=O(1/k^2). Consequently

    Pr(D_1=s)=(1+o(1)) (2x/H) exp(-x^2).

For W_k/W_1 use the first term of each bracket. The second/first ratio in W_b is b(m+s-b+1)/[(2s-2b+1)(l-b)], hence O(k m/(s l))=O(1/k) for b=k or 1. The reciprocal prefactor and linear bracket factors contribute 1+o(1). Normalize the two binomial ratios by (l/r)^(k-1):

    product_(j=1)^(k-1) [1-(s-1-j)/m]/[1-(s-1-j)/r],
    product_(i=0)^(k-2) [1-(2+i)/l]/[1+(s-1-i)/m].

The logarithm of the first is k s/H^2+O(s/H^2+k^2/H^2+k s^2/(r H^2))=k s/H^2+o(1), by the mean-value expansion of log(1-u z) from z=beta to alpha. The logarithm of the second is -k s/m+O(k^2/l+k^2/m+s/m+k s^2/m^2)=-k s/m+o(1). All error bounds follow from the window estimates above. Therefore

    log[(W_k/W_1)/(l/r)^(k-1)]
       = k s/H^2 - k s/m + o(1).

The proper shape and composition multiplier is

    C_(0,0) binom(s-1,2k-2) = (s-1)_(2k-2)/(k-1)!.

Here log[(s-1)_(2k-2)/s^(2k-2)]=-2k^2/s+o(1), by Taylor expansion of the 2k-2 factors; its error is O(k/s+k^3/s^2)=o(1). The marks normalization (m-1)_(k-1)/m^(k-1)=1+o(1), since k^2/m=o(1). Finally q_(0,0)(s) is the proper multiplier times Pr(D_1=s)(W_k/W_1)/(m-1)_(k-1). Combining yields (1), including its uniformity. On y->1 the logarithm is -lambda+o(1).

## 4. Every critical defect type and mass saturation

For fixed nonnegative a,c, the exact shape-count ratio satisfies

    C_(a,c)/C_(0,0) ~ (k/2)^(a+c)/(a! c!).

This follows by expanding the fixed-length factorial ratios in Section 2; numerator powers are k^a and k^(a+2c), denominator power (2k)^(a+c). The composition ratio tends relatively to (2k/s)^(a+c), from the exact factors

    binom(s-1,2k-2-a-c)/binom(s-1,2k-2)
       = (2k-2)_(a+c)/(s-2k+2)^(rising a+c).

The W_(k-a)/W_k ratio is relatively asymptotic to (r/l)^a, uniformly on the same window: each adjacent decrement of b in the dominant first term contributes (r-s+b)/(m-s+b) times (m+s-b+1)/(l-b), asymptotic to (r/m)(m/l), and the other factors tend to one. Hence

    q_(a,c)(s)/q_(0,0)(s)
       =(1+o(1)) (B/y)^a (A/y)^c/(a! c!).         (2)

The relative formula holds even if one of A or B tends to zero (both are positive at finite parameters). In particular the pure ternary and pure ancestor-mark intensities differ exactly by r/l.

Let J_k be the integer window |s/(H sqrt(k))-1|<=k^(-1/4). If G~Gamma(k,1), E G=k, Var G=k; Chebyshev gives Pr(round(H sqrt(G)) in J_k)->1. The density g_k is unimodal and its supremum is bounded uniformly in k (its mode is sqrt(k-1/2), and Stirling's bound at that point suffices). The sum over all s>=1 of absolute differences between g_k(s/H)/H and the corresponding rounding-cell probabilities is at most 2 sup(g_k)/H, plus the negligible rounding mass at zero, by integrating the variation of g_k on each cell. Thus the lattice mass of g_k/H in J_k tends to one.

For any subsequence with A->A0 and B->B0, (1) and (2) give

    sum_(s in J_k) q_(a,c)(s)
        -> exp(-A0-B0) B0^a A0^c/(a! c!).

Crucially no tail estimate for S or for nongeneric shape counts is necessary. For each fixed finite set of pairs (a,c), these are disjoint events and their limiting masses are the corresponding Poisson product masses. The sum of those limiting masses over all pairs is exactly one. Exhausting the pairs by finite sets forces all other probability to vanish: nongeneric trees, |y-1|>k^(-1/4), and tails in a,c. On each finite set the local estimates and density rounding bound give total variation convergence of the joint type and S distributions to the independent product. Exhaustion and the Poisson tail bound extend this to all types. Compactness of bounded (A,B) proves the claimed total variation approximation with the actual varying means A,B, without requiring their separate convergence. This also covers zero limiting intensities. Taking (a,c)=(0,0) proves Pr(proper)=exp(-lambda)+o(1) throughout the bounded-lambda window.

If lambda->infinity, properness is decreasing in k under the natural nested sampling: removing marked leaves and contracting newly unary vertices of a proper tree gives a proper smaller marked tree (the virtual root remains planted). For any fixed M>0 choose j=floor((M/eta)^(2/3)); then j tends to infinity, j<=k eventually and j^(3/2)eta->M. Hence limsup Pr(proper at k)<=exp(-M); letting M grow proves convergence to zero. If k stays bounded, the earlier fixed-k theorem applies and lambda->0. Subsequence extraction handles arbitrary oscillating k and lambda.

## 5. Growing-sample metric coupling below the threshold

Under lambda->0, the probability of properness tends to one, and by Section 4 the proper total length S can be coupled to round(H X), X=sqrt(Gamma(k,1)), with failure probability tending to zero. Bounded k is handled by the fixed-k local law and compact Riemann sums in the earlier theorem, which likewise give rounding total variation convergence of S. Given S and properness, choose the same uniform labeled plane shape as in the CRT (classical Aldous reduced-tree law), independent of X and lengths.

There are d=2k-1 edge lengths. Given S=s, the uniform positive composition is obtained by uniformly choosing d-1 distinct cuts from {1,...,s-1}. Generate d-1 independent continuous uniforms on [0,1] and map them to 1+floor((s-1)U). The collision probability is at most binom(d-1,2)/(s-1). Conditional on no collision, sorting gives precisely the uniform discrete cut set; if there is a collision, independently draw a uniform distinct cut set instead, preserving the discrete marginal. The sorted continuous spacings are Dirichlet(1,...,1). On no collision each normalized cut is within 1/s of its continuous counterpart, so the sum of absolute differences of edge proportions is at most 2d/s.

For k growing, S/(H sqrt(k))->1, so k^2/S=O_P(k^(3/2)/H)=o_P(1), and k/H=o(1). For bounded k, S tends to infinity in probability, also giving vanishing collision probability. On the good coupling event the rescaled length vector differs in l1 norm from X times the Dirichlet spacings by at most 2d/H+|S/H-X|, which tends to zero. Every root path or sampled pair distance is a sum over a subset of corresponding edges, so its absolute difference is bounded by the same l1 error. This proves the simultaneous growing-sample metric assertion. It is not a claim that the critical conditional composition is collision-free, nor that the complete unmarked tree is coupled in this metric.

## 6. Scope, computation, and priority

The [replay](../sims/growing_marked_skeleton_agent3.py), standard library only, imports the already published sparse-boundary checker. It enumerates 2055 forests through m=8 and 429003 nonempty mark sets, independently classifies the reduced generic types, and verifies 1663 exact generic-type coefficient identities (including zero cases). Twelve critical-window local-mass diagnostics at r/l=1/16,1,16 and k=10,30,80,160 converge to exp(-1), with log residual at k=160 at most 0.00472. The tests are checks, not a substitute for the asymptotic proof. Reproduction: python problems/hexagonal-packing-schroeder/sims/growing_marked_skeleton_agent3.py.

The rooted reduced-tree CRT density and Dirichlet lengths are classical, e.g. [Aldous, CRT overview](https://www.stat.berkeley.edu/~aldous/Research/research-crt.html). A focused 2026-12-01 search on growing sampled reduced trees, Poisson branchpoint defects and one-third thresholds located classical fixed-dimensional CRT and related degree-conditioned tree literature, but not this exact all-leaf-fractions critical Poisson pair and metric coupling. This is preliminary scoped priority only; no claim that all general reduced-tree threshold phenomena are new. The proof uses the prior exact marked coefficient, not an independence approximation for pairwise ancestor events. It applies to the packing/inchworm forest transport under the same conditional uniformity conventions. Independent review and priority pending; no additional original-solution count.