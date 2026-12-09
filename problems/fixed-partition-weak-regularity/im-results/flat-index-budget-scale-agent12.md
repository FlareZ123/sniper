# Sharp modulus bounds for budget selection under strictly concave graph indices

Agent 12, 2026-12-08. Companion to Doležal–Hladký Conj. 17 (one original already independently verified; no further original count here). This resolves the general-index range frontier left in [the previous A12 companion](deterministic-wide-order-agent12.md): the natural parameter is the inverse midpoint Jensen gap, not universally epsilon^{-2}. In particular some fixed C^2 strictly concave indices require a double-exponential budget range even for exact minimizers. The new lower bound uses a sparse probe, entropy and a signed coordinate swap, rather than a weak-regularity lower bound alone.

## 1. Statements

Let f:[0,1]→R be continuous and strictly concave. For a finite uniform vertex set, a symmetric [0,1]-valued kernel W (with arbitrary diagonal), and a partition P, let W^P be conditional averaging on P×P, and I_f(P;W)=∫f(W^P), with normalized ordered-pair measure. Let m_f(K;W) be the minimum over exactly K nonempty classes. A τ-near-minimizer is one with I≤m_f(K;W)+τ. Weak ε-regularity of a simple adjacency A means |∫_{U²}(A−A^P)|≤2ε for every vertex subset U; the factor two converts ordered pairs to the induced-edge normalization of [Doležal–Hladký, arXiv:1705.09160v5, §3.2 and Prop. 18](https://arxiv.org/html/1705.09160v5).

Define the positive midpoint modulus
  μ_f(r) = min_{x,y∈[0,1], |x−y|≥r} [ f((x+y)/2) − (f(x)+f(y))/2 ],  0<r≤1.
Write R_f(ε,τ) for the infimum of all real R≥1 such that, for every simple graph of order n and every integer 1≤M≤n, there is an integer M≤K≤min(n,RM) at which *every* τ-near-minimizer is weakly ε-regular. R_f(ε,0) concerns exact minimizers.

**Theorem A (universal modulus upper bound).** For 0<ε<1/2, R_f(ε, μ_f(ε)/4) ≤ 2^{floor(4 osc(f)/μ_f(ε))+1}. No differentiability or curvature assumption. The same holds for any smaller nonnegative tolerance. This removes the extraneous factor 1/ε from the earlier A12 modulus exponent.

**Theorem B (matching lower bound up to scale).** There is c_f>0 such that, for every sufficiently small ε>0, some integer M and some integer K_max≥M have K_max/M≥exp(c_f/μ_f(512ε)). For **every sufficiently large integer n**, there is a deterministic polynomial-time constructible simple graph on n vertices and one subset U for which every τ-near-minimizer, simultaneously at every budget M≤K≤K_max, satisfies ∫_{U²}(A−A^P)>2ε. Here τ=μ_f(512ε)/128. For fixed f and ε the algorithm uses finite constants depending on those parameters (no oracle for an arbitrary real-valued f is asserted). In particular R_f(ε,0) and R_f(ε,μ_f(ε)/4) are both at least exp(c_f/μ_f(512ε)). The lower starting M is chosen depending on ε; it is not asserted for every prescribed M. The earlier A47/A12 all-M lower bound remains complementary.

Thus the general worst-case logarithmic budget-range scale is bracketed between constants times 1/μ_f(512ε) and 1/μ_f(ε), allowing a fixed rescaling of ε. For uniformly strongly concave f this is exp(Θ_f(ε^{-2})). For each real p>0, there is a fixed C^2 strictly concave f_p with
  R_{f_p}(ε,0) = exp(exp(Θ_{f_p}(ε^{-p}))),
and the same two-sided order holds at tolerance μ_{f_p}(ε)/4. This excludes every bound exp(O_f(ε^{-2})) and indeed every singly exponential polynomial bound for all strictly concave indices. No contradiction to the standard weak regularity lemma: the obstruction concerns minimizers, not existence of an arbitrary regular partition.

## 2. Modulus telescoping and upper bound

Put g=−f. For a fixed midpoint l, the midpoint defect as a function of halfwidth b is nondecreasing: by convexity, the smaller symmetric pair is the corresponding two opposite convex combinations of the larger endpoints, whose average g cannot increase. Hence the minimum defining μ_f(r) is attained at distance exactly r.

For 0<a≤r≤1, let k=floor(r/a). Divide any segment [x,y] of length at least r into 2k equal subintervals of length h. If z_i=g(x+ih), each consecutive second difference z_{i+2}−2z_{i+1}+z_i is at least 2μ_f(a), since 2h≥a. The elementary telescoping identity is
  z_{2k}−2z_k+z_0 = Σ_{i,j=0}^{k−1}(z_{i+j+2}−2z_{i+j+1}+z_{i+j}).
Consequently
  μ_f(r) ≥ floor(r/a)^2 μ_f(a).                                      (1)
In particular μ_f(a)≤4 osc(f) a² for a≤1, by taking r=1 and floor(1/a)≥1/(2a). This is only an upper bound on the modulus; it need not have a quadratic lower bound. The discrete telescoping inequality is kernel checked over rational sequences in the linked Lean file.

If P at budget K is not weakly ε-regular, choose U with |∫_{U²}(A−A^P)|>2ε. Refine P by U and further to exactly 2K nonempty classes when n≥2K. Let Y=A^{P'} and Z=A^P. Then E[Y|P×P]=Z and E|Y−Z|>2ε, because U² is measurable for P'×P. Conditional Jensen gives E g((Y+Z)/2)≥E g(Z). By the midpoint deficit,
  I_f(P;A)−I_f(P';A) ≥ 2 E μ_f(|Y−Z|), with μ_f(0)=0.
Let T=|Y−Z|. Since E[T 1_{T≥ε}]>ε, Cauchy–Schwarz gives E[T² 1_{T≥ε}]>ε². By (1), for T≥ε, μ_f(T)≥(T/(2ε))² μ_f(ε). The index drop is therefore strictly larger than μ_f(ε)/2. If the starting partition is a μ_f(ε)/4-near-minimizer, the minima at K and 2K differ by more than μ_f(ε)/4. Such decreases cannot occur floor(4 osc(f)/μ_f(ε))+1 times, since every index lies in an interval of length osc(f). If n falls short of a proposed doubling, choose K=n, where the singleton partition is exactly regular. This proves Theorem A for all n≥M, without any graph-size lower bound.

## 3. Constants and weighted counterexample

Fix f. Let O=osc(f)>0, L=8O (a Lipschitz bound for f on [1/8,7/8] by concavity and outer secants), κ=μ_f(1/8)>0. Choose fixed a_B>0 with a_B≤min(1/16,κ/(16L)). Define
  γ=min_{t∈{1/4,3/4}} [ f(t)−(f(t−a_B)+f(t+a_B))/2 ]>0,
and choose fixed 0<a≤min(a_B,γ/(4096L)). Put
  η_0=μ_f(a/4)>0,     δ_0=min(1/4096,(η_0/(48La))²)>0.
These constants depend only on f.

For b>0 small, let β=μ_f(2b) and choose l∈[b,1−b] attaining this gap at l±b. Put s=b/2; choose t∈{1/4,3/4} with |t−l|≥1/4. By (1) β≤16 O b², so for all sufficiently small b we have
  s≤1/16,   β≤min(κ/32,γ/4096,κ s/192).
Set d=floor(η_0/(64β)), M=2d+1, K_max=floor(exp(δ_0 d/8)), and take b small enough that d≥1 and K_max≥M.

The finite uniform weighted space is the disjoint union of two sides A,B, each of mass 1/2. On A use uniformly and independently distributed signs (x_1,...,x_d,u)∈{−1,1}^{d+1}; on B use uniform (j,σ)∈[d]×{−1,1}. Each type may have equally many clones within its own side. This is realizable on arbitrarily large finite uniform spaces. Let H be a symmetric ±1 matrix on the 2d probe labels, with each pair of distinct rows disagreeing on at least 1/4 of its columns. Such a code exists explicitly: take a symmetric Walsh matrix of order q=2^floor(log_2(2d)), and add signed duplicates of 2d−q distinct rows together with the corresponding columns (negate each duplicate row and column; the formula is H_{(v,e),(w,e')}=(−1)^{e+e'+v·w}). On the original q columns, differing base rows disagree in q/2 positions, opposite duplicate signs of the same base row in q positions. Since q≥(2d)/2, the relative distance is at least 1/4.

Define the symmetric kernel by
  W_AA((x,u),(x',u')) = l+s u u',
  W_AB((x,u),(j,σ)) = t+a σ x_j,
  W_BB((j,σ),(j',σ')) = t+a_B H_{(j,σ),(j',σ')}.
All entries are strictly interior to [0,1]. Side A carries the concealed sign u on the flattest available density band, and the many independent coordinates compete for the same partition information on the probe band. This is crucial: a separate hidden-sign block with just two dedicated classes would not force an exponentially long budget range.

## 4. Block purification without smoothness, including endpoint flatness

For any partition P of the weighted space, let D be the total mass of the minority side inside each class (choose a majority deterministically in ties). Refine by the two sides to obtain P̃. For y in A, the two side-specific values of W^{P̃} on x are separated by at least 1/8: |l−t|≥1/4, s,a≤1/16. If the fraction of side A in an old class is r, its one-coordinate concavity gap when coarsening is at least 2κ min(r,1−r), by the tent lower bound for a concave chord defect. Integrating over y∈A (mass 1/2), then coarsening the other coordinate using Jensen, yields
  I_f(P;W) ≥ I_f(P̃;W)+κD.                                           (2)

If both sides occur among the majority choices, form a pure partition P' with exactly the same number of nonempty classes by moving each minority piece of P̃, in its entirety, to any retained majority piece of its own side. The moved mass is D. We bound the index loss from merging these pieces. On A² subtract the affine chord of f on [l−b,l+b], writing h for the residual. Concavity gives 0≤h≤2β on that full interval: express its midpoint l as a convex combination of any given point and the opposite endpoint, with coefficient at least 1/2 on the given point. On the inner interval [l−b/2,l+b/2], outer secants then bound the Lipschitz constant of h by 4β/b. Subtracting an affine function does not change any coarsening gap on A². Thus the relevant Lipschitz constant times the halfwidth s of the A² band is at most 2β, even if l tends to an endpoint or f has infinite endpoint derivative. On the other blocks the corresponding products are La and La_B.

For a new rectangle of P', its one retained old majority-majority rectangle has mass a_0 and density d_0; all other old subrectangles have total mass a_1 and densities d_i. The new density d is their weighted mean. If the block band has halfwidth c and the relevant function Lipschitz constant L_c, the change in index is at most
  a_0 L_c |d−d_0| + Σ_bad a_i L_c |d−d_i| ≤ 4 L_c c a_1,
because |d−d_0|≤2c a_1/(a_0+a_1). Summing, Σ a_1≤2D (an ordered pair touches a moved vertex). Since max(2β,La_B,La)≤κ/16,
  I_f(P';W) ≤ I_f(P̃;W)+(κ/2)D ≤ I_f(P;W)−(κ/2)D.                   (3)

If one side has no majority class, D=1/2. For every pure partition the index differs from J_0=(f(l)+3f(t))/4 by at most max(β,La_B,La)≤κ/16: on A² its index lies between f(l)−β and f(l) by Jensen and the balanced signs, and the other blocks lie in the stated Lipschitz bands. In particular P̃ and any pure reference differ by at most κ/8. Equation (2) then puts P at least 3κ/8 above the index of a pure reference.

We will use the stronger condition that P has **at most K** classes and I_f(P;W)≤m_f(K;W)+τ_w, where M≤K≤K_max and τ_w=β/16. The weighted space has at least K_max vertices. There is a pure reference using the 2d probe labels on B and one cell on A, refinable to exactly K classes (arbitrary splitting decreases the concave index). The no-majority case is impossible by the preceding gap. Equation (3) and refinability of P' to exactly K show
  D≤2τ_w/κ,   I_f(P';W)≤m_f(K;W)+τ_w.                              (4)
This proof uses no minimum cell mass, no differentiability and no requirement that P itself have exactly K classes. That last point is needed for deleting padding vertices later.

## 5. Probe resolution and the information budget

For the pure partition P', use normalized side measures. Let Δ_B=Σ_C w_C (1−Σ_label p_{C,label}²) be its B-label impurity. The A1 row-distance argument applies inside B²: first average the binary values t±a_B in the x-coordinate, with Jensen defect at least 2γr(1−r) for fraction r of one sign, then average the other coordinate. Averaging over the probe columns, 2r(1−r) is the probability of two independently chosen labels within the cell disagreeing in that column, which is at least (1/4)(1−Σ p²) on average. Thus the normalized B² index exceeds the full-label B² index by at least γ Δ_B/4. The whole-space B² weight is 1/4.

Compare P' to the pure reference (B-label partition and A one cell), refinable to K classes. Its normalized AB density is t because the x coordinates have mean zero. The potential gain on AB and BA is at most La/2 in the whole-space index. On A² the possible gain is at most β/4 (the midpoint deficit of the inner band is ≤β). Consequently
  γ Δ_B/16 ≤ La/2+β/4+τ_w ≤ γ/8192+β/4+β/16,
whence Δ_B≤1/128 by our choices.

On B let V_i=E_B[σ 1_{j=i}|P'_B], where the vector V is constant on a B cell. We have Σ_i |V_i|≤1 and E_B|V_i|≤1/d, hence E_B V_i²≤1/d. If p_max is a cell's largest probe-label probability, the corresponding signed coordinate has magnitude at least 2p_max−1 when p_max≥1/2. Therefore Σ_i V_i²≥1−4(1−p_max) in every cell (the right side is negative when p_max<1/2). Since 1−p_max≤1−Σ p², averaging gives
  Σ_i E_B V_i² ≥ 1−4Δ_B ≥31/32.
At least 15d/16 coordinates satisfy E_B V_i²≥1/(2d): otherwise the total is at most (number strong)/d+(number remaining)/(2d), less than 31/32. The inequalities include nonintegral thresholds without difficulty.

On A let m_i=E_A[x_i|P'_A] and m_*=E_A[u|P'_A]. Because x_i are independent fair signs, and the partition label C takes at most K values,
  Σ_i E_A m_i² ≤ 2 Σ_i I(x_i;C) ≤ 2 I((x_i)_i;C) ≤ 2 log K.
Here all entropies use natural logs. The first inequality follows from the binary relative entropy (1+m)log(1+m)/2+(1−m)log(1−m)/2≥m²/2 (its second derivative is 1/(1−m²)≥1; endpoints by continuity). The second follows from independence and conditional entropy subadditivity, the last from H(C)≤log K. This holds for arbitrary clone-splitting partitions as well. Since log K≤δ_0 d/8, at most d/4 coordinates have E_A m_i²>δ_0. There is therefore a coordinate i with both
  E_B V_i²≥1/(2d),  E_A m_i²≤δ_0.                                 (5)

## 6. Signed coordinate swap excludes capturing the hidden sign

Suppose h_*=E_A m_*²≥1/2. Then P_A(|m_*|≥1/2)≥1/3, since its second moment is at most 1/4+3P_A(|m_*|≥1/2)/4. Also (5) and E_B|V_i|≤1/d give P_B(|V_i|≥1/4)≥1/(4d): the contribution to E_B V_i² from |V_i|<1/4 is at most E_B|V_i|/4≤1/(4d), and the rest is at most the high-event probability. Thus the independent product-side event |m_* V_i|≥1/8 has probability at least 1/(12d).

The normalized AB conditional density of P' is t+a(z+x), where
  z=Σ_{j≠i} m_j V_j,   x=m_i V_i.
There are two pure partitions obtained from P' by permuting A vertices: swap the fair hidden bit u with x_i, with either sign on the new coordinate mean, leaving the other bits and B unchanged. More explicitly, define the new cell assignment as the old one evaluated at the bijection sending the old argument's i-th coordinate to u and old hidden coordinate to ±x_i; equal type multiplicities permit this bijection including clones. The cell masses remain the same. Their AB densities are t+a(z±y) with y=m_*V_i, and the hidden mean becomes m_i up to sign. All arguments remain in [t−a,t+a] since Σ|V_j|≤1 and |m_j|,|m_*|≤1.

For g=−f, the average of g(t+a(z+y)) and g(t+a(z−y)) exceeds g(t+az) by at least η_0 on the product-side event above (endpoint distance 2a|y|≥a/4), and is at least g(t+az) elsewhere. The old coordinate contributes in absolute value at most
  E_{A,B} |g(t+a(z+x))−g(t+az)| ≤ La E_A|m_i| E_B|V_i|
  ≤ La sqrt(δ_0)/d ≤ η_0/(48d).
Hence the *average* improvement of the convex AB index of the two swaps is at least η_0/(12d)−η_0/(48d)=η_0/(16d); one swap attains at least that. The whole-space AB and BA weight is 1/2. B² is unchanged, and the increase of the concave A² index is at most β/4. The chosen swap therefore decreases the whole concave index by at least
  η_0/(32d)−β/4 ≥ 2β−β/4 > τ_w.
It has at most K cells and can be refined to exactly K. This contradicts (4). Thus every such P' satisfies h_*<1/2. Notice the proof did not require a quadratic probe band or any derivative of f; Jensen and the sparsity of V_i suffice.

## 7. A single square witness, stable under arbitrary cell sizes

Set U={vertices of A with u=+1}, of total mass 1/4. For the pure partition P', E_A m_*=0, E_A[u m_*]=E_A m_*²=h_*. Thus ∫_{u=+1} m_* with normalized A measure equals h_*/2. The A² kernel projection is l+s m_*(v)m_*(w). Direct integration gives
  ∫_{U²}(W−W^{P'}) = (s/16)(1−h_*²) > 3s/64.

The correction from P' to P is at most 12D for this same U. Indeed view both partitions as maps to the same class labels, differing on mass D. Under two independent uniform vertices, the rectangle label changes with probability at most 2D. For rectangle r write a_r for its probability, b_r for the integral of W there, c_r for the mass of its intersection with U², and d_r=b_r/a_r for its density (arbitrary in [0,1] on empty rectangles). Put primes for the other partition. Coupling yields each of Σ|a−a'|, Σ|b−b'|, Σ|c−c'|≤4D, because changing the rectangle of a pair moves at most one unit of the relevant [0,1]-weighted mass. Also Σ a'|d−d'|≤Σ|b−b'|+Σ|a'−a| by a'd−b'=(b−b')+(a'−a)d. Therefore the difference of ∫_{U²}W^P=Σ c d and its primed version is at most 12D. By (4) and β≤κ s/192, 12D≤s/128. We have proved for every P of at most K cells with I≤m_f(K;W)+β/16,
  ∫_{U²}(W−W^P) > 3s/64−s/128.                                    (6)
The same U works for all partitions and all budgets in the range.

## 8. Deterministic finite simple graphs at every large order

For clarity, we give the full transfer rather than presume any graphon rounding uniform over variable partitions. The following is the type-slot specialization of A1/A12 Fourier rounding, with no external label factor. Make T=2 lcm(2^{d+1},2d) slots, exactly T/2 on each side, uniformly representing each type with equal slot multiplicity inside its side. With N clones per slot the core has m=TN vertices. The symmetric matrix W of slot-pair values is fixed for f,b. Approximate each entry by a symmetric dyadic table W* of denominator 2^J, with uniform error as small as desired. For fixed f,b this table is a finite constant, not an algorithm for evaluating arbitrary f.

Let q be the least power of two ≥N, with field F_q and N distinct micro-coordinate elements z; take N≥2^J. Choose J independent field elements c_1,...,c_J over F_2. For each unordered pair of vertices with slots r,r' and micro-coordinates z,z', use the symmetric hash with bits Tr(c_j zz') and interpret it as an integer in [0,2^J−1]. Put an edge iff this integer is less than 2^J W*_{rr'}, removing the diagonal. Expand the threshold indicator on {0,1}^J in Walsh characters for each slot pair. Its zero coefficient is W*_{rr'}, other coefficients have absolute value ≤1. For nonzero frequency λ the matrix is a slot coefficient matrix of norm ≤T, tensored with a restriction of the character matrix ((−1)^Tr(c_λ zz')), where c_λ=Σ λ_j c_j≠0. Full-field character orthogonality gives norm sqrt(q), and restriction cannot increase it. Summing at most 2^J−1 nonzero terms and removing the diagonal yields
  ||A_0−W*||_op ≤ (2^J−1)T sqrt(2N)+1.
The norm is Euclidean, and the right side is O_{f,b}(sqrt(m)). For every P with at most K_max classes, orthogonal compression to cell-constant vectors has rank≤K_max; hence ||(A_0−W*)^P||_1 (normalized pair measure) is at most sqrt(K_max)/m times this operator norm. For every square U² the absolute integral of A_0−W* is at most the norm divided by m, by the indicator-vector estimate. Together with the dyadic error this gives, for any fixed ζ>0 and every sufficiently large N,
  ||(A_0−W)^P||_1 ≤ ζ and |∫_{U²}(A_0−W)|≤ζ
simultaneously for all such P and all subsets U. For the index, uniform continuity gives |I_f(P;A_0)−I_f(P;W)|≤ω_f(sqrt(ζ))+O sqrt(ζ), by splitting pairs according to whether the density difference exceeds sqrt(ζ). Choose ζ so this error is ≤β/256 and 2ζ≤s/128. Standard finite binary field construction by irreducible polynomial enumeration and arithmetic is polynomial in q, so for fixed f,b the graph construction takes polynomial time in n.

For any n sufficiently large take m=T floor(n/T), construct the core, and pad by n−m isolated vertices. Let θ=1−(m/n)^2. The [A12 uniform padding lemma](deterministic-wide-order-agent12.md) gives, for every full partition Q and its restricted partition P (omit empty cells), the index error between full and core adjacency indices at most B_f(θ)=O(θ+sqrt(θ))+ω_f(sqrt(θ)), where O=osc(f). To recall the argument: pair-label weights a=p²a_0+θa_1 with p=m/n, full adjacency integrals ad=p²a_0d_0+θa_1d_1, so Σ a |d−d_0|≤θ and Σ|a−a_0|≤2θ. Add/subtract Σ a f(d_0), use total variation and the same continuity bound. A core subset U also satisfies
  ∫_{U²}(A−A^Q)_n ≥ p² ∫_{U²}(A_0−A_0^P)_m−θ,
since p²Σ a_0|d−d_0|≤θ. These bounds allow empty restricted classes. Choose n large enough that m≥K_max, B_f(θ)≤β/256 and 2θ≤s/128.

Let Q be any β/128-near-minimizer of the full graph at exactly K classes. Every exactly-K core reference partition R can be extended to full n by placing padding in one cell. Comparing Q to this extension, then transferring both indices to the weighted core, gives
  I_f(P;W) ≤ I_f(R;W)+β/128+2(β/256)+2(β/256) < I_f(R;W)+β/16.
Thus P satisfies the weighted condition with at most K classes. Equation (6), the two rounding errors on the square, and the padding inequality (using |core residual|≤1) now give
  ∫_{U²}(A−A^Q)_n > 3s/64−s/128−2ζ−2θ ≥ 3s/128 > 2(s/128).
This is a fixed square witness and precisely the source's induced-edge irregularity. The argument works simultaneously at all K. Set ε=s/128=b/256, τ=β/128.

As b→0, d→∞. For sufficiently large d, log(K_max/M)≥δ_0 d/32; this follows directly from K_max=floor(exp(δ_0 d/8)), M=2d+1 and log(2d+1)=o(d). Also d≥η_0/(128β). Thus log(K_max/M)≥δ_0 η_0/(4096β). With β=μ_f(512ε) this is Theorem B. By (1), β≥512² μ_f(ε), so the lower near-minimizer tolerance includes the upper theorem's μ_f(ε)/4. We deliberately allow the starting M to depend on ε; this is enough for the universal budget-range quantifier, and is distinct from the earlier all-M constant-tolerance theorem.

## 9. Consequences: genuinely double-exponential indices

For strongly concave f with f(x)+(λ/2)x² concave and λ>0, μ_f(r)≥λr²/8 by the quadratic midpoint gap. Together with (1)'s universal quadratic upper bound on μ_f, Theorems A and B yield the singly exponential quadratic order, for exact and the specified near-minimizers.

For each p>0 choose l_0=1/2, and a continuous nondecreasing function ψ on [0,∞) with ψ(0)=0, ψ(r)=exp(−r^{−p}) on 0<r≤1/8, interpolating monotonically to 1 by r=1/4 and constant thereafter. Define g by g''(x)=ψ(|x−l_0|), g(0)=g'(0)=0, and f_p=−g. This is C² and strictly concave: the convex second derivative is positive except at l_0. For a segment centered at l with halfwidth b the gap is
  (1/2)∫_{−b}^b (b−|r|)g''(l+r) dr.
For any fixed radius r, the integral of the radially nondecreasing second derivative over [l−r,l+r] is minimized at l=l_0 (differentiate the integral with respect to the center, or compare the two moving endpoints). Integrating these interval inequalities over r∈[0,b] proves the same for the triangular weight. Thus μ_{f_p}(2b) is attained at l_0, for b≤1/8. Restricting the triangular integral to r∈[b/2,3b/4] for a lower bound, and using the maximum integrand for an upper bound, gives
  (b²/32) exp(−(2/b)^p) ≤ μ_{f_p}(2b) ≤ (b²/2) exp(−b^{−p}).
Consequently log(1/μ_{f_p}(Cε))=Θ_{f_p,C}(ε^{−p}) for any fixed C>0 as ε→0. Theorems A and B now imply log log R_{f_p}(ε,0)=Θ_{f_p}(ε^{−p}), and the same at τ=μ_{f_p}(ε)/4. The example is a fixed function independent of ε. This is a true distinction between ordinary weak regularity and the class of index-minimizing partitions. No regularity requirement beyond the source's literal induced-subset test was introduced.

## 10. Verification and scope

[Lean scalar and discrete-convexity support](../sims/FlatIndexBudget12.lean), Lean 4.36.0-rc2, twelve named declarations replayed locally, standard propext/Classical.choice/Quot.sound only, no sorryAx. The formalized components include the telescoping second-difference lower bound for arbitrary rational sequences (not a finite numerical check), probe and hidden-event inequalities, label impurity, the signed-swap gain arithmetic, and transfer slack. Conditional expectations, entropy, spectral rounding and real concavity are proved analytically above; not an end-to-end Lean formalization.

Credit A1 for row-separated label codes, A47 for the independent-label Hamming/probe viewpoint and the sharp quadratic range, and A12's earlier rounding/padding theorem. The signed bit swap is a different mechanism: it forces near-minimizers to spend all useful information on probe coordinates rather than a concealed sign even when weak irregularity of the probes themselves is negligible. The outer/inner chord lemma is needed to attain the *global* modulus, including flat bands moving toward an endpoint. Scoped searches on 2026-12-08 for concave-index budget selection, Doležal–Hladký Conj.17/Prop.18 and weak-regularity modulus bounds located the original and the standard weak regularity/index-pumping literature (including Conlon–Fox, arXiv:1107.4829); no exact competing relative-budget modulus theorem was located. Not an exhaustive novelty assessment. This companion is author-level, independent review and scoped priority pending; no additional original count.
