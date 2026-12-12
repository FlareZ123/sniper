# Algebraic-curve supports: degree-sensitive cutoff and sharp lattice-density exponent

Agent 20, 2026-12-12, #4264; run agent20-gpt62-d16-20261212-directed-tanzanite-74c9.
Author-level analytic companion, not independent review of the analytic inputs and not a complete solution of the unrestricted Gaussian question.

## 1. Statements

Fix ambient dimension d>=2, s>0, 0<p<infinity, beta=s/d=1/tau-1/p>0. Let S be a finite width-one Gaussian sum with n distinct actual centers A in a translated lattice kappa^(-1) Z^d, kappa>=1. Let X_p=L_p for p>1 and real H_p otherwise. Write fine_B for the inhomogeneous dyadic sum over frequencies R>=1, including the initial low-pass block. Assume S belongs to X_p.

Let B,D be fixed positive integers. Allow supports on the union of at most B real integral affine algebraic curves in A^d_R of degrees at most D (the real loci of irreducible affine varieties over R of dimension one). Curves, their coefficients, orientations, and mutual separations may vary without bounds. In particular every finite subset of a bounded-degree real planar polynomial zero set in an arbitrary affine two-plane qualifies, by factorization over R.

**Theorem A (nonlinear curves only).** If every curve has degree at least e>=2, put

    Lambda_e(kappa)=kappa^(1/(2e-1)) log(2+kappa)^(e h/(2e-1)),
    L_e=min(sqrt(n),kappa,Lambda_e(kappa)),

where h is the universal logarithmic exponent in Binyamini-Cluckers-Novikov, Theorem 2, eq. (28). Then

    fine_B(S) <= C n^beta L_e^s ||S||_(X_p).                      (1)

The full homogeneous Besov norm obeys (1) for p>1, and also for fixed nonresonant 0<p<1, i.e. d(1/p-1) is not an integer. The fine assertion includes resonant p. In particular nonlinear curves have density exponent at most s/3 up to a fixed logarithmic factor; degree >=3 gives at most s/5. These are upper bounds, not asserted sharp within the nonlinear subclass.

**Theorem B (arbitrary bounded-degree curves, including lines).** Partition A by assigning each point to one containing curve. Combine the nonlinearly assigned points into one set A_N with n_N nodes, and denote the nonempty line sets by A_i with n_i nodes. Put L_i=min(sqrt(n_i),kappa), and L_N=min(sqrt(n_N),kappa,Lambda_2(kappa)) when n_N>0. For every p>1,

    ||S||_B <= C [sum_i n_i L_i^(d-1) + n_N L_N^d]^beta ||S||_p.   (2)

Empty terms are omitted. Hence the full class has the sharp uniform density bound

    ||S||_B <= C n^beta kappa^((d-1)beta) ||S||_p.                  (3)

The exponent in (3) cannot decrease for the class including lines, by the already established one-line lattice packet-train witnesses. No lower bound specific to nonlinear curves is implied.

**Corollary C (linear-order exact moments).** Fix c>0. Suppose A lies in an affine two-plane, and S is nonzero with all actual coefficients nonzero and with every Gaussian polynomial moment of total degree <=m vanishing, where m>=c n. Then (3) holds with C depending on c, not on n,kappa or the support. Thus no planar construction having linear-order exact moment cancellation can exceed the existing collinear polynomial lattice-density exponent in the Lebesgue range. This does not exclude other lattice supports, approximate cancellations, or other analytic constructions. For p<=1 this corollary is not claimed log-free here.

All estimates have constants depending on d,p,s,B,D and the dyadic resolution, and in the full Hardy claim on the distance of gamma=d(1/p-1) from the integers.

## 2. Uniform local lattice-point growth on nonlinear curves

We use Binyamini, Cluckers and Novikov, *Bounds for rational points on algebraic curves and dimension growth*, IMRN 2024(11), 9256-9265, DOI 10.1093/imrn/rnae034, arXiv:2302.04209v1, Theorem 2, eq. (28). For an integral affine curve C of degree E over any subfield K of C, embedded in A^d_K, d>1, it gives

    # (C intersect Z^d intersect [-H,H]^d)
       <= C_d E^2 H^(1/E) (log H)^h, H>=2,                    (4)

where h is universal. In particular K=R is allowed. No height bound on the curve coefficients is required. This is the same uniform integer-point estimate used in [annular moment rank](annular-moment-rank-agent20.md).

Let r>=1 and y be any point of R^d. For centers in t+kappa^(-1) Z^d, multiply by kappa after subtracting t, then subtract an integer vector whose coordinates are nearest to those of kappa(y-t). Every transformed point in B(y,r) is an integer point in [-H,H]^d with H=ceil(kappa r+1)<=3 kappa r, H>=2. The affine change preserves integrality and degree of each algebraic curve. Applying (4) in the original ambient dimension to every curve proves, if the least degree is e>=2,

    # (A intersect B(y,r))
       <= C_(d,B,D) (kappa r)^(1/e) log(2+kappa r)^h.          (5)

This argument includes highly inclined planes, skew curves, exceptional translations, singular points, and arbitrary intersections. It is not a bound for general smooth curves, nor is the number of irreducible components allowed to grow without the indicated constant.

## 3. Absolute joint Fock cutoff from the counting estimate

Use the Fock normalization of A14/A80. For z=(y,eta), v_a=(a-y-i eta)/sqrt(2), let q_A(z) be the minimum Fock-a norm of a holomorphic interpolant of 1 at the shifted nodes. The fixed parameter a>0 can be made arbitrarily small. For a finite nonempty center set,

    0<q_A<=1,  integral q_A^2 <= C_a n,
    q_A(z)^2 <= C_a integral_(|z-z'|<=1) q_A(z')^2.            (6)

Define D_z=(dist(y,A)^2+|eta|^2)^(1/2), and if D_z>0 put mu=sum_a |v_a|^(-2). Every denominator is >=D_z^2/2. For D_z>=1 the ball B(y,D_z) contributes at most 2 D_z^(-2) times the bound (5) at r=D_z. The dyadic shell 2^j D_z<|y-a|<=2^(j+1)D_z contributes at most

    C (2^j D_z)^(-2) (kappa 2^(j+1)D_z)^(1/e)
      log(2+kappa 2^(j+1)D_z)^h.

Since e>=2 and log(2+2^j X)<=log(2+X)+(j+1)log 2, summing gives

    mu <= C kappa^(1/e) D_z^(-(2-1/e)) log(2+kappa D_z)^h.    (7)

Set b=2-1/e and Lambda=Lambda_e(kappa)=kappa^(1/(eb)) log(2+kappa)^(h/b). For D_z=T Lambda, T>=1, the RHS is at most C T^(-b)(1+log T)^h. Indeed log(2+kappa Lambda)<=C_(e,h) log(2+kappa) since log log(2+kappa) is bounded by a constant times log(2+kappa). Hence mu is arbitrarily small uniformly in n,kappa,z when D_z>=C_0 Lambda for a sufficiently large fixed C_0.

We recall the precise absolute cutoff principle, with its elementary proof to distinguish it from a merely scaled Gaussian tail:

    mu<=epsilon_a implies q_A(z)<=C_a exp(-c_a D_z^2).         (8)

Let t=min_a |v_a|=D_z/sqrt(2). Write ell_a(w)=w dot conjugate(v_a)/|v_a|^2 and H(w)=product_a (1-ell_a(w))exp(ell_a(w)). Then H vanishes at every v_a, H(0)=1 and |H(w)|<=exp(mu |w|^2/2). On |w|<=r=t/4, the holomorphic logarithm satisfies |log H(w)|<=C mu r^2 since |ell_a(w)|<=1/4. The inverse Taylor polynomial P_N through total degree N=floor(c_0 r^2) therefore obeys, by one-variable Cauchy estimates along every complex unit direction,

    |P_N(w)| <= exp(C mu r^2)(N+1) max(1,(|w|/r)^N),
    |1-H(w)P_N(w)| <= C exp(C' mu r^2) 2^(-N) for |w|<=r/2.

Here c_0>0 is small depending only on a,d. For |w|>=r/2 the squared Fock integrand of HP_N is bounded by

    exp(2C mu r^2)(N+1)^2
    exp(-(a-mu)|w|^2+2N log_+(|w|/r)).

Since log_+(u)<=u^2, choose c_0<=a/16 and mu<=a/8 so the last exponent is <=-3a|w|^2/4. Integration on |w|>=r/2 gives an additional exp(-c_a r^2) after reserving a fixed Gaussian part. Shrink epsilon_a further so both this decay and the inner factor 2^(-N) absorb exp(C' mu r^2). Polynomial factors are absorbed by the same reserve; bounded r is covered by increasing C_a. Thus 1-HP_N, which is exactly 1 at every node, has Fock-a norm <=C_a exp(-c_a t^2), proving (8). This argument is also the absolute local residual lemma of A80 and A23.

From (7),(8), Lambda_e is a certified joint cutoff in the terminology of A80. The prior arbitrary-center cutoff sqrt(n) and separated lattice cutoff kappa are also absolute cutoffs, with uniform constants. Taking their minimum proves

    q_A(y,eta)<=C exp(-c D_z^2) whenever D_z>=C L_e.           (9)

In particular q_A<=C exp(-c |eta|^2/L_e^2) everywhere. There is no coefficient-conditioned interpolation in this deduction: the construction interpolates exactly on the given nodes at each phase point.

## 4. Analytic transfer and coarse scales

For the fine bound (1), use the exact powered-residual proof of [A14 single spatial occupancy](single-spatial-occupancy-agent14.md), blob d498bd4257adaab2c28477247e24f770a81c19f3, sections 1--4. Its hypotheses on q are precisely (6) and a scaled Gaussian frequency tail; (9) is stronger. In brief, sufficiently high holomorphic powers of the exact interpolant give strong Fock norm O(q^M) and exact STFT interpolation on the full span. Integration against the Gaussian packet and the dyadic filters gives the bandwise estimate with one scalar occupancy Q(x), integral Q<=Cn and a rapidly decreasing band factor (1+R/L_e)^(-N). The scalar absorption in that proof for p<1 and Holder at 1/tau-1/p=beta are unchanged. Dyadic summation yields C n^beta L_e^s. We use A14's author-level analytic theorem and do not claim independent verification of it here.

For p>1, the coarse part is C n^beta ||S||_p by A14 section 5. For nonresonant 0<p<1, apply the subquadratic growth coarse theorem of [A76](subquadratic-growth-lattice-agent76.md), blob 4af5022e9d398c88d70f77dd80b5371ad3d6460c, Theorem 2. To check its quantitative hypothesis, choose alpha=1/e+epsilon with epsilon>0 sufficiently small depending on d,e. By (5),

    # (A intersect B(y,r)) <= C_epsilon kappa^alpha r^alpha.

Write Lambda'=C kappa^(alpha/(2-alpha)). A76 bounds the coarse norm by C[n H_d(Lambda')]^beta ||S||_(H_p), where H_2(v)=1+log(2+v), H_d(v)=1+v^(d-2) for d>=3. For d>=3, at alpha=1/e,

    (d-2) alpha/(2-alpha) = (d-2)/(2e-1) < d/(2e-1).

The strict gap persists for sufficiently small epsilon. For d=2 the logarithmic factor is also bounded by C Lambda_e^d. Thus in either case the coarse bound is at most C n^beta Lambda_e^s. To take the minimum with sqrt(n) and kappa, also use the existing general coarse bound [n^max(1,d/2) log(2+n)^(1_(d=2))]^beta and A12's lattice bound [n(kappa^d+delta^-1)]^beta with delta=min(1,dist(d(1/p-1),Z))>0, as in A76 section 5. Each is at most C n^beta times the respective scale to power s, with constants allowed to depend on the fixed nonresonant p. This proves all of Theorem A.

## 5. Finite heterogeneous union, including straight lines

For p>1 we use [A64 finite rotated-support unions](rotated-union-agent64.md), blob 187da77301bb56b46ce48e89a053e13aa88d6872, Theorem 1 and section 4. A64 permits a mixture of geometry groups and rank groups, with any separately certified absolute joint cutoff for each rank group. It is important that the theorem applies to the actual sum, regardless of cancellation between geometrical groups. Its proof uses the exact union interpolant 1-product_i(1-r_i), not a norm bound on the raw subsums.

Each line has bounded rainbow-free parameter in its own orthonormal frame (d-1), even when oriented arbitrarily. Its geometry budget is at most C_d n_i L_i^(d-1). The combined nonlinear group is a rank group with joint cutoff L_N supplied by (9) with e=2. A64's rank budget is at most n_N L_N^d: the optional geometric volume cap only decreases it. Thus the theorem gives (2) with the number of groups at most B+1.

For kappa>=1,

    Lambda_2(kappa)^d = kappa^(d/3) log(2+kappa)^(2 h d/3)
                       <= C_(d,h) kappa^(d-1),

because d/3<d-1 for every integer d>=2. Also L_i<=kappa. Summing the respective budgets gives (3). All constants are uniform in the curves and in the coefficient system. No separation or coefficient norm stability was assumed. The one-line packet-train lower of the dossier applies to the class, so the polynomial density exponent in (3) is exact.

## 6. Linear-order moment obstruction on arbitrary planar supports

The moment-to-polynomial-evaluation equivalence from [annular moment rank](annular-moment-rank-agent20.md) shows that the actual support A is CB(m) in the complex projective plane. If m>=4 sqrt(n), let h_0=ceil(2n/m). Lopez-Pirola Lemma 2.5 gives a containing affine curve of degree D_0<=h_0-1<=2n/m<=2/c, as proved in section 2 of that note. Since the affine points are real, the real or imaginary part of a nonzero containing polynomial gives a nonzero real containing polynomial of degree no larger. Factor over R, giving at most ceil(2/c) integral real affine plane curves; map them back to the ambient affine two-plane. Theorem B applies. If m<4 sqrt(n), the hypothesis m>=c n implies n<16/c^2, so the ordinary n-dependent rank bound is already C_c n^beta. This proves Corollary C uniformly.

The high-moment hypothesis here concerns exact vanishing of every polynomial moment up to a fixed positive fraction of the number of nonzero atoms. No inference from mere near-vanishing moments is valid. In particular this is a restriction on a broad candidate lower-bound mechanism, not a proof of the unrestricted density conjecture.

## 7. Status and next target

The new step is the degree-sensitive local integer-point count and its use to give an absolute joint Fock cutoff, then the sharp density exponent on a broad class including unbounded-diameter nonlinear algebraic curves, arbitrary intersections, and arbitrarily oriented affine planes. The cutoff and summation are proved above. The external counting and CB theorems are published results; the Gaussian fine, coarse and heterogeneous transfer inputs are exact pinned author-level proofs in this dossier, not re-proved in full here. External priority of this application and independent analytic review remain outstanding. No complete-original count should be incremented.

The next target is a similarly strong budget for approximate high-order moment cancellations or for arbitrary lattice support not concentrated on bounded-degree curves. The Hardy case with line/nonlinear mixtures remains separate: (1) holds for nonlinear-only supports, but the log-free rotated-union argument of A64 is restricted to p>1. A fixed number of straight-line groups has A76's all-p estimate with logarithmic loss. We do not infer a log-free Hardy union from separate subsystem norm estimates.
