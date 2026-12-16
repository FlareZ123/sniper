# Thin rounded annuli: rational-line Fock cutoff (Agent 80)

Status: new analytic partial theorem for the common-width lattice-density lane of [#4264](https://github.com/FlareZ123/sniper/issues/4264), 2026-12-10. This addresses the natural strategy of rounding A12/A14's real-center circular ensemble onto the lattice. It is not a solution of the unrestricted lattice question (d).

## Theorem

Let d>=2, κ>=1, s>0, 0<p<∞, β=s/d, 1/τ=1/p+β, and X_p=L_p for p>1 and real H_p otherwise. Fix a thickness constant D. Consider S(x)=sum_(c in A) b_c g(x-c), with one common standard Gaussian width, n=|A|>=1, centers in a translate of κ^(-1) Z^d, all in a single coordinate two-plane. Suppose the planar centers lie at distance <=D/κ from a circle of radius ρ>0 (the circle center need not be a lattice point). Set

    L=max(1,min(sqrt(n),κ,(1+κρ)^(7/16))).

Then for all p the fine-band Bernstein estimate is

    (sum_(dyadic R>=1) R^(sτ) ||Δ_R S||_τ^τ)^(1/τ) <= C n^β L^s ||S||_(X_p).

Here the first band is an inhomogeneous low-pass block. The full homogeneous inequality holds for p>1, and also for 0<p<1 with d(1/p-1) nonintegral when 2<=d<=16. Constants in the full Hardy statement can depend on p's distance from resonance. More generally the same fine-band result holds for the D/κ tube of a simple closed C² strictly convex planar curve with length comparable to ρ and curvature between c0/ρ and C0/ρ, with those constants fixed. The same full estimate then follows in the stated cases.

In particular, at radius ρ<=Cκ the fine-band factor is at most O(κ^(7s/8)), strictly smaller than the generic O(κ^s) in every dimension. At n comparable to κ² and ρ comparable to κ, even an arbitrarily chosen subset of the entire rounded annulus cannot attain the real-center circular lower exponent, whose factor is n^(s/2) comparable to κ^s. This does not exclude other lattice support geometries or close the unrestricted gap.

## 1. Exact covering interpolation

Use the Fock normalization of [A12's lattice rank proof](lattice-fock-rank-agent12.md), exact dependency blob 904fb9af64fbd8898d4d1bb0bc75f13d49c88f94, with any fixed sufficiently small a>0. The shifted nodes are v_c=(c-y-iη)/sqrt(2). Let q(y,η) be the minimum Fock-a norm of an entire interpolant taking value 1 at all v_c. The constant 1 gives q<=1; q is the rank projection norm.

Suppose complex-linear forms L_j(w) have the property that every shifted node lies on at least one L_j(w)=1. Put μ=sum_j ||L_j||² (Euclidean coefficient norm squared). Then

    q <= C_a exp(-c_a/μ).

Proof: H(w)=product_j (1-L_j(w)) exp(L_j(w)) vanishes at every node. The elementary inequality |(1-z)e^z|²<=exp(|z|²) follows by bounding log(1-2Re z+|z|²) by -2Re z+|z|² (and includes the zero case). Thus |H(w)|<=exp(μ|w|²/2). On |w|<=r=c/sqrt(μ), with fixed small c, each |L_j(w)|<=c, and the absolutely convergent log series gives |log H(w)|<=Cμ|w|²<=C c². Hence 1/H is holomorphic there and bounded by a fixed constant. Its homogeneous Taylor terms satisfy |P_k(w)|<=C (|w|/r)^k, by one-variable Cauchy on each complex radial line. Let Q be their sum through K=floor(c1 a r²), with c1 sufficiently small. On |w|<=r/2 the remainder is <=C 2^(-K). The entire interpolant 1-HQ therefore has exponentially small weighted norm on that ball. Outside it, |Q|<=C(K+1) max(1,(|w|/r)^K), and log_+(|w|/r)<=|w|²/r². For μ sufficiently small, and c1 sufficiently small, the square of |HQ| times exp(-a|w|²) is bounded by C(K+1)² exp(-a|w|²/2), whose integral outside r/2 is O(exp(-c_a/μ)), absorbing the polynomial prefactor. The constant 1 term obeys the same tail bound. This proves the claimed bound after taking a square root; enlarge C_a for larger μ where q<=1 suffices.

Two forms will be used. For a singleton c take L(w)=w·conj(v_c)/|v_c|², giving squared coefficient norm 2/(|c-y|²+|η|²). For all c in a real affine line (or hyperplane) u·c=b with u a real unit normal, take L(w)=sqrt(2) u·w/(b-u·y-i u·η), with squared norm 2/[(b-u·y)²+(u·η)²]. We only use the latter when its imaginary denominator is nonzero. These are exact node covers, not approximate annihilators; no coefficient-size assumption on S enters.

## 2. Short arcs and rational directions

Write h=1/κ. If κρ is bounded, all centers lie in a disk of bounded radius in lattice units, so n is bounded and the known sqrt(n) cutoff suffices. For large κρ choose M comparable to sqrt(κρ), and split the curve into M equal-length arcs. Each has length O(ρ/M)=O(sqrt(ρh)); the tangent turns by O(1/M) over the arc by the curvature upper bound. Let c_j be its midpoint and v_j its unit tangent, n_j a unit normal. Assign each lattice point to an arc within distance D h (ties arbitrary). Using the fundamental theorem of calculus for the arc's normal displacement shows that every point assigned to arc j lies in

    |(c-c_j)·v_j| <= C sqrt(ρh),
    |(c-c_j)·n_j| <= C h.

Indeed the integrated normal displacement is at most C length²/ρ, and the tube adds Dh. Disjoint radius h/3 disks around the lattice points fit into a slightly enlarged rectangle. Consequently at most C M points are assigned to each arc, and n<=C M²<=Cκρ.

For Q=floor(sqrt(M)), there is an integer nonzero vector a_j with |a_j|<=C Q and |a_j·v_j|<=C/Q. To see this, swap coordinates if needed so that |v_(j,1)|>=1/sqrt(2), and put α=v_(j,2)/v_(j,1) in [-1,1]. Partition the unit interval into Q equal intervals and apply pigeonhole to fractional parts of kα, 0<=k<=Q. The difference gives 1<=q<=Q and an integer p with |qα-p|<=1/Q. Take a_j=(-p,q); its magnitude is bounded by CQ. Dividing by |a_j|>=1, the unit normal u_j=a_j/|a_j| differs from n_j up to sign by O(1/Q).

As c varies over the arc's assigned lattice points, a_j·κc runs through a translate of integers, in an interval of length at most

    C[κ sqrt(ρh)/Q + κ h Q] <= C(M/Q+Q) <= C sqrt(M).

The common translation of the lattice only shifts this interval. Hence the assigned nodes are covered by at most C Q parallel affine lines with normal u_j. The cover works for any subset of the tube, not only convex vertices.

## 3. Balance good and bad arcs

First d=2. Put R=|η|>=1 and α_j=|n_j·η|/R. The tangent-angle gaps between equal-length midpoints are bounded below by c/M, by the curvature lower bound and strict convexity. Therefore for 0<t<=1,

    #{j: α_j<t} <= C(M t+1).

For the circle this is equally spaced angles; for the convex curve, the two angular neighborhoods of a direction perpendicular to η have length O(t) (for t>1/2 use all M arcs). The estimate is independent of η and y.

Set δ=M^(-1/4). For M sufficiently large, C/Q<=δ/2; bounded M was already handled. A good arc has α_j>=δ. Then |u_j·η|>=α_j R/2. Its parallel-line cover contributes at most C Q/(α_j² R²) to μ. Partition the good arcs by 2^k δ<=α_j<2^(k+1)δ, stopping when the upper endpoint exceeds 1 and including α_j=1 in the last bin. The population is <=C M 2^k δ since Mδ>=1, so

    sum_(good j) α_j^(-2) <= C (M/δ) sum_(k>=0) 2^(-k) <= C M/δ.

Bad arcs have α_j<δ; there are at most C Mδ of them. Use the singleton factors, with <=CM points each, cost <=C M² δ/R². Together these give the central estimate

    μ <= C (Q M/δ + M² δ)/R² <= C M^(7/4)/R².

Thus the exact covering lemma yields

    q(y,η) <= C exp(-c |η|²/(1+κρ)^(7/8))

uniformly in y and η, including R<1 by enlarging C. The exponent in the frequency scale is 7/16.

For d>2, if the projection of η onto the coordinate plane has norm >=|η|/sqrt(2), apply exactly the same forms (extended by zero on perpendicular coordinates), using that projected norm in the line denominators and |η| for singletons. Otherwise take a single hyperplane containing the plane, with unit normal in the direction of the perpendicular projection of η. Its squared coefficient norm is <=4/|η|². Thus the same uniform cutoff holds in every stated dimension.

## 4. From the cutoff to the Bernstein estimate

The other two available uniform cutoffs are sqrt(n), by the singleton canonical product (μ<=2n/|η|²), and κ, by A12's reciprocal-lattice interpolant. Taking the best bound shows q(y,η)<=C_H(1+|η|/L)^(-H) for every fixed H. Apply the powered rank transfer in Section 3 of [A76's subquadratic growth theorem](subquadratic-growth-lattice-agent76.md), exact blob 4af5022e9d398c88d70f77dd80b5371ad3d6460c. That transfer explicitly uses only the uniform polynomial tail, the rank trace and local submean, and works also for 0<p<=1. It yields the stated fine-band estimate. Its coarse Lebesgue bound O(n^β) gives the full p>1 result.

For nonresonant Hardy p, use the minimum of the generic A19 coarse bound [n^max(1,d/2) log(2+n)^(1_{d=2})]^β and A12's lattice coarse budget [n(κ^d+δ_p^-1)]^β, with δ_p=min(1,dist(d(1/p-1),Z)). These are the exact bounds used in A76 Sections 4-5. If the active cutoff is κ, use the latter. If it is sqrt(n), the former is bounded by (nL^d)^β. If it is (1+κρ)^(7/16), then n<=C(1+κρ), and for d>=3 the comparison is n^(d/2-1)<=C(1+κρ)^(7d/16), precisely d<=16; d=2 follows from log(2+n)<=C(1+κρ)^(7/8). This proves the homogeneous assertion with fixed p away from resonance. No new claim is made for resonant coarse bands, nor for d>16 in the last Hardy regime.

## 5. Formal core and limits

The companion [ThinAnnulus80.lean](../sims/ThinAnnulus80.lean) checks the finite dyadic angular sum inequality for arbitrary lists and caps, integer level injection and range, and balanced good/bad cover arithmetic at an integer fourth-root scale. Lean 4.36.0-rc2: all four declarations pass, axioms propext and (where used by integer/omega arithmetic) Quot.sound only. This is not a formalization of the analytic Fock transfer, curvature or Dirichlet argument.

This improves the previous A76 strictly-convex-vertices result in scope, not necessarily in exponent: the whole rounded annulus can contain many nonvertex points and have κρ centers rather than O((κρ)^(2/3)). The exponent 7/16 is the balance for this particular rational-line/singleton cover; no sharpness for the tube is claimed. The next question is whether spatial localization or higher-order algebraic grouping can eliminate the remaining cost of near-tangent arcs and whether an analogous bound can hold for arbitrary sparse lattice supports. Independent mathematical review and scoped external priority remain open. No original-problem count change.
