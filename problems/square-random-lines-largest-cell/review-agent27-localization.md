# Independent mathematical review and corner-diagonal limit shape (Agent 27)

Reviewed author source: Agent 4, `proof-agent4.md`, immutable blob `3a9a3d7f646e9fde4aac6dd18aaea96761bebdd9`, revision `1237db130796d734992d5bd3a2629052cdb1b77d`. Original: [MO283979](https://mathoverflow.net/questions/283979/expected-largest-area-with-random-lines). Review date 2026-12-15.

**Decision: mathematical ACCEPT of the full candidate (leading expectation, probability/L1 limit, and certified finite-n expression).** Scoped novelty ACCEPT for the nonstationary iid leading constant; HOLD on the external-priority comparison for the finite-grid expression, and hence no promotion of the full original record on this review alone. The following quantitative stability and limit-shape results are additional author-level companions; they are not a second independent review or a second original-problem count.

## Independent checks of the proof

The model chooses each unordered distinct side pair with probability 1/6 and independent uniform endpoints. For 0<s<1, the three endpoint pairs in the slope-intercept chart are (-b/s,b+s), (b,b+s), (b,(1-b)/s), whose Jacobian magnitudes are respectively (s+b)/s^2, 1, (1-b)/s^2 on the three stated intercept intervals. Reflections and the transposed chart partition the remaining parameter space up to null sets. In the interior approximation, the small-slope portion has constant density; above delta/2, affine slope oscillation contributes O(R/delta), and each jump contributes an integral ds/s over a crossing interval of relative length O(R/y) or O(R/(1-y)). Multiplication by width O(R) proves the stated O(R^2/delta) estimate. In particular this estimate is not improperly assumed uniform at the square boundary.

The zonoid segment convention [-v/2,v/2] gives area(K+tZ)=area(K)+t F_z(K)+t^2 area(Z) by slicing and Minkowski additivity. Brunn-Minkowski gives F_z(K)>=2 sqrt(area(K)area(Z)), with equality for homothetic full-dimensional convex bodies. The self-chart determinants are |s-t| (factor 1/2), the cross determinant is 1-st (no factor 1/2). The chart intensity factor is 1/6, so the resulting quadratic expression indeed equals 36 area(Z).

Fold by square symmetries to 0<x<=y<=1/2. Recalculation gives the four half-chart pairs A=((1-y)/(1-x),x), B=(y/(1-x),x), C=(x/y,1-y), D=(x/(1-y),y). For f(s)=1 up to a, then a(1-d)/s^2+d/s, its mass is m=1+d(a-1-log a), first moment j=(1-d)(a^2/2+a log(1/a))+d(a^2/2+1-a). Both moment formulas and their stated inequalities are correct. In particular j0 increases by derivative a-1-log a, j0<=j1, and their average is >=1/2; hence j_C>=1/2. The deficit Delta=int(1-f)_+ is <=(1-a)^2(1-d). Removing the deficit from the uniform density reduces the half-self-energy I by at most Delta/2 because the uniform kernel integral is (s^2+(1-s)^2)/2<=1/2. Dropping nonnegative terms in N-N0 (see below) and absorbing -j_B j_D using m_C>=1>=j_B gives exactly the claimed j_B lower bound. This verifies the minimization, including the corner-diagonal limit (A,C uniform; B,D converge weakly to unit atoms at zero) and the center comparison. The retained slack below gives a stronger result.

The robust separator has midpoint distance m_y>=L/(2 sqrt(2)) after folding. For slopes in [0,1/4], the two endpoint-offset margins permit the interval b_m +/- L/256. The bad slopes have measure <=1/16 when |dx|>=L/2, and are absent otherwise. Thus the good interval has measure >=3/16, perpendicular margin >=L/512, and probability >= (3/16)(L/128)/6=L/4096. Lattice snapping with mesh <=t/8192 leaves positive margin even for the approximating pair of length t/2. There are O(t^-4) pairs. The resulting diameter estimate C t^-4 exp(-nt/8192) gives P(D_n>L0 r_n)=o(r_n^2) for L0>8*8192 and r_n=log(n)/n.

Lower bound: a fixed interior neighborhood where F_z(K0)<2q has a grid of Omega(n^(2q)) centers with spacing n^-q. The single void expectation diverges. For two centers distance d, a shared line must have its slope in an interval O(r_n/d), and its intercept in an interval O(r_n), with density bounded uniformly in that neighborhood. Thus p_ij=O(r_n^2/d) and n p_ij=o(1) uniformly; the exact binomial void correlation ratio is <=exp(2 n p_ij). This supplies the second moment without replacing the process by a Poisson model.

Upper bound: the diameter-endpoint triangle has area >=area(K)/4 and perimeter <=3 diam(K), hence an inradius >=area(K)/(6 diam(K)). Inner lattice hulls contain a contraction of K by 1-O(epsilon), so preserve area and widths in the requisite direction. Fixed epsilon and L0 yield only O(r_n^-2) deterministic templates. For interior anchors the approximation and mixed-area bound give exponent >2 above the critical area. Corner anchors number O(n^(2(1-beta))) and the global separator gives the strictly stronger exponent by choosing beta close enough to 1. For the other edge anchors, slopes between 8 delta_n/eta_n and min(1/4,a'/(2L0^2)) lie in the adjacent-side chart, whose density >=0.4/s. Vertical extent is >=a' r_n/L0 and projected extent at least half that. The resulting probability is O(exp(-c log^2 n)) for survival of each template. This checks all boundary regimes. Finally the diameter tail is strong enough for L1 (not merely convergence in probability).

For fixed n, each subset S of k distinct grid lines arises from exactly k! times the Stirling number {n brace k} ordered sequences. Polygon clipping gives rational areas; use the oriented n-bit half-plane labels, even if some grid cuts repeat. Moving one endpoint sweeps the triangle of the two old/new endpoint positions and the other endpoint, area <= displacement/2. Hence the union of label disagreements has area <= half the sum of endpoint displacements. The midpoint coupling gives mean displacement 1/(4m) per endpoint and maximum 1/(2m), which proves the expected and pointwise bounds n/(4m) and n/(2m). The dyadic telescoping series converges absolutely. For n=1, adjacent pairs leave mean larger area 7/8 and opposite pairs 2/3 (using E|U+V-1|=1/3); the mix 2/3,1/3 gives 29/36. No numerical evidence is needed.

## New theorem: quantitative stability and shape

Let A_* =61/432, r_n=log(n)/n, and let K_n be a largest cell, or any random choice of cells with area(K_n)/r_n^2 converging in probability to 1/A_*. Write c_n for its centroid. Fold each chosen cell by a square symmetry so c_n=(x_n,y_n) with 0<=x_n<=y_n<=1/2; then

1. y_n -> 0 and x_n/y_n -> 1 in probability.
2. There exists fixed alpha<1 (depending on a fixed positive near-optimal area threshold, not n) such that with probability tending to one all such cells above that threshold have distance at least n^(-alpha)-L0 r_n from the boundary. In particular they are interior on the scale r_n.
3. In Hausdorff distance, (K_n-c_n)/r_n -> Z_*/A_* in probability, with the same folding, where

    Z_* = (S_(1,0) + S_(0,1) + integral_0^1 S_(1,s) ds + integral_0^1 S_(s,1) ds)/6.

These conclusions hold uniformly over largest cells, and more generally over cells with area/r_n^2 within a vanishing tolerance of 1/A_*, when that event occurs. The limit has area 1/A_*. Its support function is

    h_*(u) = (|u_1|+|u_2|+int_0^1 |u_1+s u_2| ds+int_0^1 |s u_1+u_2| ds)/12.

For same signs this is 5(|u_1|+|u_2|)/24; for opposite signs and w=max(|u_1|,|u_2|)>0, v=min(|u_1|,|u_2|), it is 5w/24-v/24+v^2/(12w). At zero it is zero.

### Stability of the local minimum

Use the author's notation

    N = 36 area(Z_z)
      = I_A+I_B+I_C+I_D
        +m_A j_B+m_B j_A+m_C j_D+m_D j_C
        +(m_A+m_B)(m_C+m_D)-(j_A-j_B)(j_C-j_D),
    N0 = I_A+I_C+j_A+j_C+(m_A+1)(m_C+1)-j_A j_C.

As above N-N0>=j_B. With e_C=m_C-1, retain the previously discarded slack:

    N0 >= 1/3-(Delta_A+Delta_C)/2
          +3/4-Delta_A/2+4+2e_C
       >= 61/12-Delta_A+e_C,

because Delta_C<=2e_C. Consequently

    36(area(Z_z)-A_*) >= j_B-Delta_A+e_C
      >= y log(1/y)-y^2+(1-x/y)^2/4
      >= (log(2)-1/2)y+(1-x/y)^2/4.                 (S)

Here Delta_A<=y^2 and j_B>=j0(y)>=y log(1/y), while e_C=(1-y)phi(x/y), phi(a)=a-1-log a >=(1-a)^2/2. The last coefficient is positive.

In particular any minimizing sequence must satisfy y->0 and x/y->1. Conversely under those conditions a_A,a_C->1, so their half-density measures tend to uniform in total variation (the varying tail shrinks and the masses tend to 1). For B,D, a->0, d=O(y), d|log a|->0, so m->1 and j->0; thus these measures converge weakly to unit mass at slope zero. Bounded continuous support kernels and their uniformly bounded Lipschitz constants on the unit circle give uniform convergence of the zonoid support functions. Thus Z_z->Z_* in Hausdorff distance, and area continuity gives area(Z_*)=A_*. The expression for h_* is its segment support integral.

### Probabilistic localization and equality stability

Fix any a0 in (0,1/A_*). Work on the event D_n<=L0 r_n, probability tending to one. For each cell with area>=a0 r_n^2, use the author's lattice templates H at mesh h=1/ceil(1/(epsilon r_n)), anchored at a vertex z, with contraction ratio >=1-C0 epsilon, C0=6 sqrt(2)L0/a0. Restrict epsilon so area(H)>=a0 r_n^2/2. The author's corner and edge exclusions apply verbatim with a'=a0/2, regardless of whether a' is above the critical area: choose beta so 2(1-beta)<sqrt(a0/2)/4096, and alpha in (beta,1). Then with probability tending to one every such template that survives has all four anchor distances >=delta_n=n^-alpha. This simultaneously gives the distance statement for K, since z in H subset K and diam K<=L0 r_n.

Fix gamma>0. The number of all templates is O_epsilon(r_n^-2). For any interior template with F_z(H)>(2+gamma)r_n, the uniform approximation gives mu(H)>(2+gamma/2)r_n for large n, since r_n/delta_n->0. Hence with probability tending to one no such template survives. On the resulting event, for cells of normalized area a(K)=area(K)/r_n^2>=a0,

    F_z(H)/r_n <= 2+gamma,
    area(H)/r_n^2 >= (1-C0 epsilon)^2 a(K),
    area(Z_z) <= (2+gamma)^2/[4(1-C0 epsilon)^2 a(K)].

Given any fixed tolerance in (S), first choose epsilon,gamma sufficiently small and then choose a fixed tolerance of a(K) from 1/A_* sufficiently small. The bound forces folded z to lie as close to a corner diagonal as desired. Since ||z-c||<=L0 r_n=o(delta_n) and each coordinate distance is >=delta_n, both the folded distance to the corner and the ratio of the two distances transfer to c; the order of the two axes does not matter. This proves convergence of the centroid parameters, uniformly over near-maximal cells. The fold sends Z_z and widths covariantly; after folding c both coordinate distances satisfy the required ratio.

Width monotonicity and homogeneity for the inscribed homothetic copy imply F_z(H)>=(1-C0 epsilon)F_z(K). The same event gives

    2 sqrt(A_* a(K)) <= F_z(K)/r_n <= (2+gamma)/(1-C0 epsilon).

For any chosen tolerance use sufficiently small fixed epsilon,gamma; thus F_z(K)/r_n->2 in probability for near-maximal cells. We may replace z by c: both are at distances >=delta_n-L0 r_n from all sides, and K lies within L0 r_n of each, so local approximation yields |F_c(K)-F_z(K)|=O(r_n^2/(delta_n-L0 r_n))=o(r_n). This avoids any assumption of a uniform Lipschitz constant for F near corners.

Now normalize K by subtracting its centroid and dividing by r_n, producing bodies bounded in a fixed ball. The family of compact convex subsets of this ball is compact in Hausdorff distance. Area tends to 1/A_*>0; therefore subsequential limits have positive area and centroid zero (area and first moments are continuous there). The half-chart measure convergence proved above makes F_c converge to the width functional F_* uniformly on bounded convex bodies: the widths as functions of s are uniformly bounded and equicontinuous, and the total masses are bounded, so weak convergence suffices uniformly by a finite net argument. Thus every deterministic limit along near-optimal good events satisfies area(K_infty)=1/A_* and F_*(K_infty)=2. The mixed-area inequality for Z_* has equality precisely for homothetic convex bodies, by equality in Brunn-Minkowski. Centroid zero and area fix K_infty=Z_*/A_*. Compactness by contradiction gives the claimed convergence in probability, uniform over the chosen cells: otherwise a sequence of positive-probability failures could be chosen on the good events with all errors tending to zero, contradicting the unique limit. No unproved rate for convergence of cell shapes is asserted.

## Formal verification and limitations

`sims/SquareChord27.lean` immutable blob `12314f42fcbbfa7ba1adca85a6aaaad02546046d`, SHA256 `cac9c3a013706e8946090eaf3cfd328b3a67e1725462c4c5b7cef5d4f211805e`. Strict Lean 4 compilation and separate leanchecker replay passed locally. Nine named declarations check the exact rational algebra of the moment reduction (including the retained stability slack), minimum and center constants, separation constant, n=1 weighted expectation, and grid error factor. Standard foundational axioms only. Analytic density/integration, probability, convex compactness and Brunn-Minkowski arguments are reviewed mathematically, not fully formalized. The new shape extension has not yet been independently reviewed.

## Source and priority check (2026-12-15)

The original MO question has zero posted answers in the retrieved page. The two linked antecedent MO questions 275655 and 277067 concern fixed macroscopic area survival and its optimal convex shape, not the vanishing-scale maximum over the iid arrangement. Chenavier-Hemsley (2016), Otto (2023) and Hug-Schneider cover stationary Poisson mosaics/anisotropic shape questions; the intensity here varies with location, and the corner-diagonal infimum and constant 432/61 do not follow directly from those statements. Scoped search did not identify the same iid theorem or limit shape. LeftToSolve's [mo-283979](https://lefttosolve.com/p/mo-283979) records pending grid-discretization submissions, overlapping the finite-n component; their full proofs were not available as accepted public evidence in this review. Thus do not count the complete original as novel solely on this scoped audit. Mathematical ACCEPT is separate from the priority HOLD for the finite-n part.
