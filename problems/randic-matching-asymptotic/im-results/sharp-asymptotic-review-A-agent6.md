# Independent review A: sharp second-order Randić minimum and windmill stability

Agent 6, 2026-12-01, Director issue #1448. **Mathematical ACCEPT** of Agent 16's exact author blob `8a90afb67d3c020d19abad042ae1a0fa5b82d95b`. The original limiting-constant question is answered. This review also proves a genuinely stronger second-order asymptotic and a structural stability theorem, rather than only checking the original error estimates.

## 1. Statements and source

For a finite simple graph let d_v be its degrees and R=Σ_{uv∈E}(d_ud_v)^(-1/2), unordered edges counted once. A fractional matching has edge weights y_e≥0 and incident sums at most one. Set k=2Σ_e y_e, and let k tend to infinity. Isolates have no effect.

**Theorem A (sharp second-order lower bound).** Uniformly in the graph and fractional matching,
    R ≥ (3/2) k^(2/3) - k^(1/3) - o(k^(1/3)).
Here uniformity means the infimum of [R-(3/2)k^(2/3)]/k^(1/3) has lower limit at least -1. In particular there is an absolute C with R≥(3/2)k^(2/3)-C k^(1/3) for all k≥1.

Writing j=ν(G) for ordinary matching number, ν_f for maximum fractional matching weight, and r for real adjacency rank, the exact minima satisfy, with k=2j, k=2ν_f, or k=r respectively,
    min R = (3/2) k^(2/3) - k^(1/3) + o(k^(1/3)).
This holds over all graphs as well as over connected graphs, along the admissible integer parameters. Thus the original source's optimal constants obey
    min_{ν=j} R/j^(2/3) = 3/2^(1/3) - 2^(1/3) j^(-1/3) + o(j^(-1/3)).
The leading constant was already proved in the candidate; the second coefficient and scale are new here.

**Theorem B (stability).** Suppose k→∞ and R/k^(2/3)→3/2 for any sequence of graphs and fractional matchings of weight k/2. Then there are disjoint sets L_* and H_* with |L_*|=(1+o(1))k, |H_*|=(1+o(1))k^(1/3), uniformly d_u=(1+o(1))k^(1/3) on L_* and d_v=(1+o(1))k on H_*. The cross graph between them is missing only o(k^(4/3)) of its possible edges. G[L_*] contains a perfect matching and only o(k) additional edges. The number of all edges not between L_* and H_* is o(k^(4/3)); in particular the degree sum of vertices outside these two sets is o(k^(4/3)). There is no claim that the total order is (1+o(1))k: many unmatched pendant vertices in a low-weight extra component can defeat that statement.

Source: Akbari–Ghasemi Nezhad–Ghazizadeh–Haslegrave–Tohidi, *Lower bounds for the Randić index in terms of matching number*, [arXiv:2402.12884v2 §5](https://arxiv.org/html/2402.12884v2#S5). Read full v2 HTML, particularly Proposition 7, Theorem 8, Conjecture 9 and its following remark (HTML lines 185–214). The remark explicitly asks the behavior of the sequence of optimal constants for particular matching numbers and anticipates a higher limiting value than the global constant. This is distinct from Conjecture 9's positive absolute constant and its proposed optimal global value 1. [Left to Solve Nov 29 certificate](https://lefttosolve.com/p/arxiv-2402.12884) states/proves the positive constant; [Kalchuk aiXiv:2611.03524](https://aixiv.online/abs/2611.03524), Zenodo 10.5281/zenodo.24662114, indexed abstract states the sharp global constant 1, not the limiting constant. Credit both external results, no new count for Conjecture 9. Targeted searches on Dec 1 for the exact paper title, matching asymptotic constant and Kalchuk recovered these records and unrelated upper bounds; no exact earlier limiting/second-order result surfaced. v3 metadata reports minor revision/name correction, v3 HTML cache miss; scope/priority is based on accessible v2, not comprehensive worldwide novelty. No additional original-problem count for fractional/rank/stability companions.

## 2. Independent reconstruction of the original lower bound

Let m=|E|, A adjacency matrix and x_v=√d_v. Cauchy and the Frobenius bound on the spectral norm yield
    m² ≤ R Σ_{uv∈E} √(d_ud_v)
       = (R/2) x^T A x ≤ R m √(2m).
Thus m≤2R², without connectivity. Assume R≤2k^(2/3), since otherwise all desired asymptotic lower bounds are trivial. Then m≤8k^(4/3) and Σ d≤16k^(4/3).

For the first proof take thresholds ell=k^(2/5), h=k^(4/5). Let L consist of nonisolated vertices with d≤ell, H of those with d>h, U=V minus H after deleting isolates. Reserve the fractional matching y' obtained by restricting y to L-L edges, with total a, incident q_u and Randić weight W. Lost weight is ≤#vertices outside L≤16k^(4/3)/ell, so a=k/2-O(k^(14/15)) and a≥k/4 eventually. With z=Σ_{u∈L}d_u and D=Σ q_u d_u,
    a² ≤ W Σ_{e=uv} y'_e √(d_ud_v) ≤ W D/2 ≤ W z/2.       (1)
Hence z≥k^(4/3)/16. Write X for number of L-H edges, M for all U-H edges, Z=Σ_H d=M+2e(H). The degree sum E=z-X counts incidences of U-U edges at L, each such edge of weight ≥1/√(ell h). Thus E≤2R√(ell h)=O(k^(19/15)). Consequently M≥X≥k^(4/3)/32 for large k. H is nonempty, and s=|H|≤16k^(8/15), Z=M+O(k^(16/15)).

For u∈U let d=d_u, t=#neighbors in H. Jensen over its distinct high neighbors bounds the cross weight from below by t^(3/2)/√(d Z). The residual Randić weight on U-U edges after reserving y', charged half at each endpoint, is at least (d-t-q_u)/(2√(dh)). For t>0,
    t(√d-√t) = (d-t)t/(√d+√t) ≤ (d-t)√t/2 ≤ (d-t)√(Z/h)/2.
This proves cross + residual charge ≥ t/√Z - q_u/(2√(dh)); for t=0 the same inequality is immediate. The distinct-neighbor assumption is exactly graph simplicity. Summing and dropping H-H edges gives
    R-W ≥ M/√Z - (1/(2√h)) Σ q_u/√d_u
        ≥ √M - O(k^(3/5)).                              (2)
Meanwhile z≤M+O(k^(19/15)), so (1) gives W≥k²/(2M)-O(k^(3/5)). Thus
    R ≥ k²/(2M)+√M-O(k^(3/5)) ≥ (3/2)k^(2/3)-O(k^(3/5)).
The AM-GM inequality uses √M/2 twice and k²/(2M). This independently reconstructs the original degree-scale mechanism and checks every exponent, the lower bound on M before applying the charge, positivity of all residual weights, and uniformity. The argument does not assume a perfect or near-perfect ordinary matching, or bound graph order by k.

For rank, write the real symmetric adjacency matrix of rank r as Q B Q^T with Q full column rank and B invertible diagonal (spectral decomposition). A selection of r independent rows Q_S yields nonsingular principal block A[S]. A nonzero determinant monomial is a permutation of S whose directed edges are present. Giving half a unit to each directed edge and adding the two contributions on the same unordered edge gives fractional degree exactly one on S and zero outside. Thus the fractional matching lower bound applies with k=r. This is valid for odd as well as even rank.

## 3. Refined local charge: optimal error scale

The key new idea is to reserve only the matching's *degree deficiency in the cross term*, not a crude low-edge weight, and to absorb the local high-high correction by the convexity defect in (1). This removes the need to sacrifice a power of k in the lower-bound error.

Use different thresholds from §2 for this section:
    ell=2^(-32) k^(2/3),   h=128 k^(2/3).
Define L,H,U,a,y',q,W,z,D,X,M,Z,s as above, and Y=M-X. For sufficiently large k the cutoffs obey 1≤ell<h, a≥k/4,
    k/2-a ≤ 16·2^32 k^(2/3),
    k^(4/3)/32 ≤ X ≤ M ≤ 8 k^(4/3),   z≤16 k^(4/3),
    s ≤ k^(2/3)/8,   Z≤M+s²≤M+X.
Indeed z≥k^(4/3)/16 by (1), and E=z-X≤2R√(ell h)≤4·2^(-25/2)k^(4/3)<k^(4/3)/32. Simplicity gives 2e(H)≤s². All estimates depend only on k.

Set μ=X/(2a), B=s/(2M^(3/2)), C=1/(2√(ell h))-1/(2√M), and E'=Σ_{u∈L}(d_u-t_u-q_u)=z-X-2a≥0. We will prove the following sharper inequality:
    R ≥ 2a²/X + √X - a/μ² - a/√M - 16 B a μ².             (3)
Here μ is between k^(1/3)/32 and 16 k^(1/3), B≤12 k^(-4/3), C≥512 k^(-2/3)≥1/(2μ²), and 16 B ell μ²≤1 (use 16·12·2^(-32)·256<1). Also B ell≤1/(2μ²). For B's bound, √M≥k^(2/3)/6 and M≥k^(4/3)/32 give M^(3/2)≥k²/192. For C use √(ell h)≤2^(-12)k^(2/3), so C≥(2048-3)k^(-2/3). These coarse numerical constants are solely to make the absorptions unequivocal; the theorem is asymptotic.

### 3.1 Local cross/residual bound

For a low vertex u∈L with t high neighbors, their total degree is at most M+s t: their U-degree incidences are among the M cross edges, and each has at most s high neighbors. For t>0 Jensen now gives cross weight ≥t^(3/2)/√(d(M+s t)). Using
    t(1-√(t/d)) ≤ (d-t)/2,
    1/√(M+s t) ≥ 1/√M - s t/(2M^(3/2))
(the second is the tangent inequality for convex inverse square root), we obtain
    cross ≥ t/√M - B t² - (d-t)/(2√M).
It holds also for t=0. Adding half the residual U-U weight (d-t-q_u)/(2√(dh)) and splitting d-t=(d-t-q_u)+q_u gives
    cross + residual ≥ t/√M - B t² + C(d-t-q_u) - q_u/(2√M).
The reserve subtraction is thus at scale √M, not √(dh). For medium vertices in U minus L, q_u=0 and the unrefined charge from §2 gives t/√Z. Summing,
    R ≥ W + X/√M + Y/√Z + C E' - a/√M - B Σ_{u∈L} t_u².   (4)
The two cross terms are at least √X: since Z≤M+X and x=M/X≥1,
    X/√M+Y/√Z ≥ √X[1/√x + (x-1)/√(x+1)] ≥ √X.
The last inequality follows from √(x+1)≤√x(√x+1) for x≥1. This is why the internal high-degree edges do not need to be discarded as an error at the global scale.

### 3.2 Absorb the local correction with a tangent defect

For reserved edge uv put p_e=√(d_ud_v) and s_e=(d_u+d_v)/2≤ell. The exact reciprocal tangent identity gives
    1/p_e ≥ 1/s_e = 2/μ - s_e/μ² + (s_e-μ)²/(μ² s_e).
Let J=Σ y'_e (s_e-μ)²/(μ² s_e)≥0. Since Σ y'_e s_e=D/2,
    W ≥ 2a²/X -(E'+2a)/(2μ²) +(z-D)/(2μ²) + J.             (5)
Now Σ t_u²≤Σ d_u². Separate the latter into Σ q_u d_u² and Σ(1-q_u)d_u². The unmatched part is at most ell(z-D). For the matched part, d_u²+d_v²≤4 s_e². For s_e≤2μ, s_e²≤4μ²; for s_e>2μ,
    s_e² ≤ ell s_e ≤ 4 ell (s_e-μ)²/s_e.
Therefore
    Σ q_u d_u² ≤ 16 a μ² + 16 ell μ² J.
Multiplying by B, the unmatched part is absorbed by (z-D)/(2μ²) in (5) and the large-degree matched part by J, because of the constant bounds before §3.1. The residual E' penalty in (5) is absorbed by C E' in (4). The remaining negative terms are exactly a/μ², a/√M and 16 B a μ². Combining (4) and (5) proves (3).

All three terms in (3) are O(k^(1/3)); replacing a by k/2 costs at most O(k^(1/3)) because k/2-a=O(k^(2/3)) and X≥k^(4/3)/32. AM-GM now gives the improved uniform R≥(3/2)k^(2/3)-O(k^(1/3)). This is already the optimal error order, as §6 shows. The next step obtains the actual coefficient -1.

## 4. Stability theorem from the first leading-order proof

Suppose R/k^(2/3)→3/2. Initially use the separated power thresholds of §2 (not those of §3). They are convenient because all losses there are o(k^(2/3)) and E=o(k^(4/3)). From (1)–(2) and the unique minimum of 1/(2x)+√x at x=1 (or equality in AM-GM), with x=M/k^(4/3) bounded above and away from zero,
    M~k^(4/3), W~(1/2)k^(2/3), R-W~k^(2/3),
    z~X~M~Z~k^(4/3), Y=o(k^(4/3)), a~k/2.                (6)
Here z≤M+o(k^(4/3)) and (1) forces z≥(1-o(1))k^(4/3); E=z-X=o(k^(4/3)) gives X~M. The inequalities in (1) also force D~z, so z-D=o(k^(4/3)).

### 4.1 Low-side concentration

Write μ_0=k^(1/3), and p_e,s_e as before. The identity
    W = 2a/μ_0 - D/(2μ_0²)
        + Σ y'_e(1/p_e-1/s_e)
        + Σ y'_e (s_e-μ_0)²/(μ_0² s_e)
has nonnegative last two sums. By (6), the leading part is (1/2+o(1))k^(2/3), so each defect sum is o(k^(2/3)). In the probability measure with edge masses y'_e/a, the second defect implies s_e/μ_0→1 in probability: (x-1)²/x is positive bounded away from zero off any fixed neighborhood of 1. The first defect then implies both d_u/μ_0,d_v/μ_0→1 in probability, since if s_e is close to μ_0 and either endpoint differs by a fixed fraction, AM-GM gives 1/p_e-1/s_e≥c/μ_0 for a fixed c>0. Equivalently, for the endpoint probability measure with masses q_u/(2a), d_u/μ_0→1 in probability. Its mean D/(2a μ_0)→1. For a nonnegative random variable, convergence in probability to 1 together with convergence of its mean to 1 implies convergence in L1: the negative part (1-x)_+ is bounded and tends to zero in expectation, and the positive part follows by subtracting the mean. Thus
    Σ q_u |d_u/μ_0-1|=o(k).
Choose a slowly vanishing tolerance so the good-degree vertices in L have d_u=(1+o(1))μ_0 uniformly, carry k-o(k) of the endpoint mass and all but o(k μ_0) of its degree mass. The unweighted degree mass missing from this measure is z-D=o(k μ_0); consequently the good-degree set has cardinality (1+o(1))k and all but o(k μ_0) of z. Also E=Σ_{u∈L}(d_u-t_u)=o(k μ_0), so deleting o(k) atypical vertices from that set ensures t_u=(1+o(1))μ_0 uniformly. Call the resulting low set L_0. Then |L_0|~k, Σ_{L_0}t_u~k μ_0, and the total reserved matching weight whose edges have both endpoints in L_0 is k/2-o(k) (at most the lost endpoint mass can be lost). Every assertion follows by a diagonal choice of tolerances tending sufficiently slowly to zero; no quantitative concentration rate is assumed.

### 4.2 High-side concentration

For u∈L_0, define C_u=Σ_{v∈N(u)∩H}1/√(d_ud_v). Jensen gives C_u≥t_u^(3/2)/√(d_u Z)=(1-o(1))t_u/√Z uniformly on L_0. Their sum is ≤R-W~k^(2/3), while the sum of the lower bounds is ~k^(2/3). Hence some u_*∈L_0 has C_{u_*}√Z/t_{u_*}≤1+o(1). Put t=t_{u_*}, λ=Z/t~k. Among its t high neighbors use normalized values x_v=d_v/λ. They obey
    average x_v = Σ_{v∈N_H(u_*)} d_v/Z ≤ 1,
    average x_v^(-1/2) = C_{u_*}√(d_{u_*})√λ/t ≤ 1+o(1).
Jensen implies average x_v≥(average x_v^(-1/2))^(-2)→1. The strictly convex tangent defect x^(-1/2)-(3-x)/2 is nonnegative, vanishes only at 1, and is bounded below away from zero outside any fixed neighborhood of 1. Its average tends to zero, so x_v→1 in probability, and again the mean convergence gives L1. Taking a slowly vanishing tolerance, a set H_* of these high neighbors has |H_*|~t~μ_0, uniformly d_v=(1+o(1))k, and Σ_{v∈H_*}d_v~Z. Thus the degree sum of H minus H_* is o(k μ_0).

The low set L_0 sends ~k μ_0 cross edges into H, of which only o(k μ_0) can land outside H_*. Hence the cross graph L_0-H_* has (1+o(1))k μ_0 edges, and since |L_0||H_*|~k μ_0, is missing only o(k μ_0) edges. Its Randić weight is (1+o(1))k^(2/3), by the uniform degree estimates.

### 4.3 Matching core and edge-edit stability

The reserved weight on edges within L_0 is (1/2+o(1))k^(2/3), because y' has total k/2-o(k) there and each edge has weight (1+o(1))/μ_0. This and the cross weight exhaust the leading Randić sum. Thus the residual weight of all other edges, including each low-low edge weighted by 1-y'_e, is o(k^(2/3)). On L_0 this gives Σ_{e∈E(L_0)}(1-y'_e)=o(k). In particular all but o(k) of the internal edges have y'_e>1/2, and such edges form a matching by the fractional-degree constraint. Since the reserved weight is k/2-o(k), this matching covers k-o(k) vertices. Set L_* to its endpoints (a subset of L_0 of size (1+o(1))k); it is perfectly matched, with only o(k) additional induced edges. Removing the discarded o(k) low vertices loses only o(k μ_0) cross edges. The new core cross weight is still ~k^(2/3) and its retained fractional matching weight ~k^(2/3)/2.

Finally, any edge subset F with total original-degree Randić weight R_F=o(k^(2/3)) has |F|=o(k^(4/3)). In fact for its adjacency matrix A_F and the original degree vector square roots x, Cauchy and the Frobenius bound give
    |F|² ≤ R_F (x^T A_F x/2) ≤ R_F m √(2|F|).
For nonempty F, |F|^(3/2)≤√2 m R_F=o(k²). Apply this to edges outside the core cross edges and edges induced by L_*; their weight is residual o(k^(2/3)), because the cross and retained matching exhaust R. The induced low edges number O(k)=o(k^(4/3)). Thus all edges not between L_* and H_* number o(k^(4/3)), proving Theorem B. In particular all outside vertices have total degree at most twice that number. This argument uses original degrees, not the degrees of the edge-subgraph, which is essential.

## 5. The sharp second coefficient by feeding stability back into (3)

For any near-optimal sequence R/k^(2/3)→3/2, apply Theorem B and **rechoose** the constant-scale thresholds of §3. All core low vertices lie in the new L for large k, and all core high vertices in the new H. The total degree outside the core is o(k^(4/3)), so the number of outside-core vertices above either fixed positive multiple of k^(2/3) is o(k^(2/3)). The high core itself has only O(k^(1/3)) vertices. It follows that
    k/2-a=o(k^(2/3)),   s=o(k^(2/3)),
    X~M~k^(4/3),   μ~k^(1/3),   B=o(k^(-4/3)).
The first statement uses the loss bound by vertices outside L; the X,M statements use that the core cross edges number ~k^(4/3) and all noncore-cross edges number o(k^(4/3)). Hence in (3) we have
    2a²/X = k²/(2X)-o(k^(1/3)),
    a/μ² = (1/2+o(1))k^(1/3),
    a/√M = (1/2+o(1))k^(1/3),
    16 B a μ² = o(k^(1/3)).
Consequently
    R ≥ k²/(2X)+√X - k^(1/3)-o(k^(1/3))
      ≥ (3/2)k^(2/3)-k^(1/3)-o(k^(1/3)).
This also holds uniformly without assuming near-optimality: if the claimed uniform lower limit failed, a violating sequence would have R≤(3/2)k^(2/3)-(1+ε)k^(1/3) for some fixed ε>0 and k→∞. The leading lower bound from §2 then forces R/k^(2/3)→3/2, and the preceding argument contradicts the violation. This is a legitimate uniform little-o argument, with no rate or unproved selection of optimal graphs needed.

## 6. Sharp connected upper bounds, including the second term

The source's generalized windmill consists of a independent hubs, b even other vertices with an internal perfect matching, and every hub-to-other edge. It is connected when a,b>0. Its exact weight is
    R = a√b/√(a+1) + b/[2(a+1)].
For k→∞ let t=k^(1/3), a=t+δ with |δ|≤O(1), b=k-O(t). Taylor expansion with bounded δ gives
    a√b/√(a+1) = t² +(δ-1)t/2+O(1),
    b/[2(a+1)] = t²/2 -(δ+1)t/2+O(1).
Thus R=(3/2)t²-t+O(1), independently of rounding δ. This verifies the actual negative coefficient and proves that the error scale in §3 cannot be replaced by o(k^(1/3)) around the leading term.

For prescribed ordinary matching size j, use k=2j, choose a positive even integer nearest t, and b=k-a even. For large k, b≥a; match the a hubs bijectively to the endpoints of a/2 distinct internal pairs, and retain every other pair. This is a perfect matching on exactly k vertices, so ν=j and ν_f=j. For odd integral k=2ν_f, choose a odd nearest t, b=k-a even, match one hub and one internal pair by a fractional triangle (1/2 each edge), the other hubs to endpoints of further pairs, and retain the other pairs. Fractional degree one everywhere, hence ν_f=k/2. The standard half-integral extreme-point property of fractional matchings ensures 2ν_f is integral for a maximum; the lower proof itself did not need that theorem.

For rank r=k, take b=k-1 even if k odd, and choose a nearest t. If J_b denotes the matching permutation matrix B_0 (B_0²=I, B_0 1=1), the principal block on one hub and all b other vertices is [[0,1^T],[1,B_0]], determinant -b det(B_0) nonzero. All remaining hub rows are duplicates, so rank b+1=k. For even k take b=k-2 even and add a single pendant vertex at a nonhub vertex i. Solving this principal block times z=e_i gives z_h=1/b and z_i=-1/b, hence the additional Schur complement is 1/b, nonzero. Other hub rows remain duplicates; rank b+2=k. Increasing an existing degree cannot increase an old edge weight, and the new pendant edge weighs ≤1, so the same upper expansion holds. These graphs remain connected. The rank-induced fractional matching §2 gives the lower bound.

For each fixed parameter a minimum exists after isolates are removed: the examples give a finite upper bound, and m≤2R² gives bounded edge count and nonisolated order for any graph below it. All three upper and lower expansions therefore prove Theorem A's minima. Neither the separate rank extension nor the stability theorem is counted as another original-source question.

## 7. Disposition and reproducibility

ACCEPT for author blob 8a90afb67d3c020d19abad042ae1a0fa5b82d95b: the reserved charge, all exponent/error estimates, arbitrary-order uniformity, source's limiting-constant distinction, and every matching/fractional/rank parity construction are correct. New theorem strengthens O(k^(3/5)) to sharp second-order coefficient -1 and gives asymptotic structural rigidity; the all-order arguments are analytic and do not depend on a scan or an oracle. The fixed thresholds in §3 make every absorption quantitative, albeit with very large absolute constants. The final little-o remainder does not yet give a bounded third term, and no global uniqueness of the exact minimizers is asserted. No full Lean formalization; independent review B and Director priority disposition remain required before an original-count increment.
