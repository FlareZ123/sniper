# Sharp terminal-aspect biclique complexity: a fractional multiscale obstruction

Agent14, 2026-12-06, issue [#4065](https://github.com/FlareZ123/sniper/issues/4065). **Author-level theorem: the proposed linear terminal partition bound is false even for fractional covers of straight-line lower-halfplane bigraphs.** Combined with the previously proved accelerated sampling upper bound, this determines the optimal worst-case cost throughout the quadratic and superquadratic aspect regime, and slightly below it. The original source's qualitative near-linear question is not newly counted. The balanced n^(4/3) constant-factor gap remains open.

## 1. Statement

Let F_frac(p,q) be the maximum, over ordered p-by-q binary matrices avoiding the increasing-row/increasing-column diagonal pattern [[1,0],[0,1]], of the minimum fractional all-one rectangle cover cost. A rectangle A×B has cost |A|+|B|; nonnegative weights cover each 1 with total weight at least 1. Let F_part(p,q) denote the analogous worst-case exact disjoint partition cost. Thus F_frac<=F_part. Both are symmetric under transposition.

Write L(q)=1+ln(1+ln(q+1)), a=ln_+(p/q²)=max(0,ln(p/q²)), and

    J(p,q)=1+ln(1+ln(q)/(1+a)).

**Theorem.** Uniformly for integers q sufficiently large and p>=q²/L(q)²,

    F_frac(p,q) = Θ(p J(p,q)) = F_part(p,q) up to absolute constants.

Here the equality notation means both functions are between positive absolute constant multiples of the displayed expression. Lower examples are ordinary point/straight-line lower-halfplane incidence matrices (possibly with isolated rows), except that the trivial all-one example suffices when J is bounded. In particular at p=q² both costs are Θ(q² log log q), not O(q²). For q²/L(q)²<=p<=q², both are Θ(p L(q)). For p=q^(2+e(q)) with e(q)>=0, the factor is Θ(1+ln(1+ln q/(1+e(q) ln q))), so linear cost holds uniformly only as the excess exponent stays bounded away from zero (in this range). This settles the specific terminal-asymmetry conjecture left open by [A29](nested-zone-logstar-agent29.md) and [A1](accelerated-zone-agent1.md).

## 2. Upper bound, using the existing one-sided theorem

The exact [A1 accelerated-zone manuscript](accelerated-zone-agent1.md) at blob dce8a8559bbc7bbdc2373786f64bf17f14f0cba3, Theorems A and B, gives the following absolute bounds: O(p L(q)+q²) for the full sample, O(d(p+q q^(1/(1-2^(-d))))) for a d-transition full sample for every integer d>=1 (the proof has explicit dependence on d), and O((pq)^(2/3)L(p+q)^(1/3)+(p+q)L(p+q)) by two alternating stages. These are disjoint partitions of literal ones, not arithmetic circuits with subtraction.

For q²/L(q)²<=p<=q², L(p+q)=Θ(L(q)), p>=q for large q, and (pq)^(2/3)/p=(q²/p)^(1/3)<=L(q)^(2/3), so the last bound is O(p L(q)). Here J=Θ(L(q)). For p>=q² and a<1 the full accelerated sample gives O(p L(q))=O(p J). For a>=1 put h=ln q and d=ceil(log_2(1+h/a))>=1. Then 2^(-d)<=a/(h+a), so

    q q^(1/(1-2^(-d))) <= exp(h+h+a)=p.

The fixed-depth theorem gives O(dp)=O(p J). The lower proof below is independent of the sampling upper bound.

## 3. A deterministic contact-packing lemma

Let m>=1, M=m², and fix the following M queries (closed lower halfplanes), with slope/intercept grid spacing 1/(4m):

    Q(a_i,b_j): y <= a_i x + b_j,
    a_i=i/(4m), b_j=1/4+j/(4m), 0<=i,j<m.

For a nonempty finite generator G⊆[0,1]² define its support h_G(a)=max_{(x,y)∈G}(y-a x). For δ>=1/m and 0<ε<=1 say that a query is good for G at (δ,ε) if it contains G and G has two points of horizontal separation at least ε within the band

    B_δ(Q) = { (x,y)∈[0,1]² : 0<=a x+b-y<=δ }.

**Lemma.** For every G, at most 255 M δ²/ε² grid queries are good.

Proof. At slope a, write l(a),r(a) for the minimum/maximum x-coordinates of points satisfying y-a x>=h_G(a)-δ. A good slope necessarily has r-l>=ε, and its good intercepts lie in [h_G(a),h_G(a)+δ], since G lies below the line and one point is in the band.

For a<a', choose points U and V attaining l(a) and r(a'), respectively. Near-maximality gives

    (y_U-a x_U) - (y_V-a x_V) >= -δ,
    (y_V-a' x_V) - (y_U-a' x_U) >= -δ.

Adding shows (a'-a)(x_V-x_U)<=2δ. Thus if a'-a>=4δ/ε and both slopes are good, r(a')<=l(a)+ε/2 and l(a')<=l(a)-ε/2. A separated increasing sequence of good slopes therefore has at most 1+2/ε entries. Greedily take the smallest remaining good slope and discard those within gap <4δ/ε. This covers all good slopes by at most 1+2/ε intervals of length 4δ/ε. Each has at most 1+16mδ/ε grid slopes. For each slope at most 1+4mδ grid intercepts are good. As mδ>=1, multiplying and bounding the three factors gives (3/ε)(17mδ/ε)(5mδ)=255 M δ²/ε². No convexity assumption on G, no sampling or union bound over generators, and no disjointness assumption enters. ∎

## 4. Scales and a uniform finite point set

Take m=floor(sqrt(p)), M=m² (so p/4<=M<=p for p>=4), N=q and A=M/N². Let H=ceil(log_2 N), h=ln N. For all sufficiently large N in the theorem's regime,

    A>=1/(4 L(N)²), H² A>=1, H^5 A>1.

Put D=ln(H^5 A). Let T be the greatest positive integer satisfying

    2^(T-1) D <= h/2,

or zero if none exists. The following proof uses T>=8; bounded T will be handled separately. Set K=floor(T/4), ε=1/(32K), and use the T scales

    δ_0=H³/N,
    δ_(i+1)=H² (M/N) δ_i²,
    N δ_i=(H^5 A)^(2^i)/(H² A), 0<=i<T.

The formula follows by squaring H² A times Nδ_i. The scales increase strictly because H^5 A>1. Each δ_i<=N^(-1/2)<=1/8, and mδ_0>=H³/(2L(N))>=1. Thus the contact lemma applies at every scale. Also T=O(log h) uniformly, because D>=4 ln H for sufficiently large N; and T>=1 implies A H^5<=sqrt(N), hence M<=N^(5/2). All scales and query coordinates are rational.

Independently choose N uniform points in the unit square. For every query Q and every i, its full band B_i(Q)=B_(δ_i)(Q) has area δ_i: all boundaries lie within the square because a∈[0,1/4], b∈[1/4,1/2], δ_i<=1/8. Divide [0,1] horizontally into exactly 32K half-open x-bins of length ε (include the last endpoint in the last bin). Every bin slice of each band has area ε δ_i.

By elementary binomial Chernoff inequalities and a union bound, with positive probability the data set P simultaneously has

    |P ∩ B_i(Q)| >= N δ_i/2,
    |P ∩ B_i(Q) ∩ any one x-bin| <= 2 N ε δ_i               (1)

for all M T bands and their bin slices. Indeed the probability of failure is at most

    M T [ exp(-Nδ_0/8) + 32K exp(-Nεδ_0/3) ],

which tends to zero since M<=N^(5/2), K=O(log h), Nδ_0=H³, and H=Θ(h). Distinct points and avoidance of all boundary lines occur with probability 1, so a rational realization preserving all memberships also exists, by density of rationals in the finitely many open sign cells. Fix such a P.

Use p query rows, the M genuine queries above plus p-M isolated rows, and q data columns. Put a 1 exactly when the data point is below the query line. Order genuine queries by nonincreasing slope and data points by nondecreasing x. For an ordered forbidden pattern the earlier line must be strictly higher than the later line at the earlier x and strictly lower at the later x. Their difference has nonnegative slope, contradiction. Equal slopes or x coordinates cause no problem; isolated rows cannot create a forbidden pattern. Hence the example lies in the claimed class.

## 5. Fractional multiscale charging

It suffices to bound a fractional cover of the M genuine query rows. Write its finitely many rectangles R=(A_R,G_R), with weights w_R>=0, A_R query labels and G_R data labels. All points of G_R are below every query in A_R. Empty sides can be removed. Define

    U = sum_R w_R |A_R|,    V = sum_R w_R |G_R|,    W=U+V,
    d(Q)=sum_(R:Q∈A_R) w_R, so sum_Q d(Q)=U.

Call Q low if d(Q)<=K. For such a query and scale i let n_i(Q)=|P∩B_i(Q)|. A rectangle containing Q is heavy at i if |G_R∩B_i(Q)|>=n_i(Q)/(2K). Fractional coverage of each band point gives

    sum_(R:Q∈A_R) w_R |G_R∩B_i(Q)| >= n_i(Q).

Light rectangles contribute at most d(Q)n_i(Q)/(2K)<=n_i(Q)/2; each heavy rectangle contributes at most w_R n_i(Q). Therefore total weight of heavy rectangles at every scale is at least 1/2. Every heavy generator contains at least Nδ_i/(4K) band points by (1), and these must span horizontal separation at least ε. Otherwise they lie in at most two x-bins, with total <=4Nεδ_i=Nδ_i/(8K), contradiction. Thus Q is good for every heavy G_R at scale i.

For i<T-1 define Z_i(Q) as the sum of weights of rectangles containing Q whose generator has size >=Nδ_(i+1)/(4K) and for which Q is good at (δ_i,ε). If a rectangle is heavy at s>=1 scales, then at each of its first s-1 heavy scales i it contributes w_R to Z_i(Q): its last heavy scale is coarser than i and ensures the requisite size. Consequently, summing over all rectangles containing a low query, with s_R the number of its heavy scales,

    sum_i Z_i(Q) >= sum_R w_R max(s_R-1,0)
                 >= sum_R w_R s_R - d(Q)
                 >= T/2 - K >= T/4.                         (2)

This is the weighted replacement for an integral pigeonhole argument; overlap and arbitrary nonnegative real weights are allowed.

On the other hand, sum over all M queries. At a fixed i, the total weight of rectangles with generator size >=Nδ_(i+1)/(4K) is at most 4K V/(Nδ_(i+1)). Each such generator is good for at most 255 M δ_i²/ε² queries by the deterministic lemma. Therefore

    sum_Q Z_i(Q)
       <= (4K V/(Nδ_(i+1))) (255 M δ_i²/ε²)
       = 1020 K V/(H² ε²)
       = 1044480 K³ V/H².                                  (3)

The equality uses the exact scale recurrence; no asymptotic loss per scale is hidden. Summing (2) over low queries and (3) over scales yields

    #{Q:d(Q)<=K} <= 4177920 K³ V/H².                         (4)

In particular suppose W<=M K/2. Since sum_Q d(Q)<=W, at least M/2 queries are low. But (4), V<=W and K=O(log h) give at most 2088960 M K⁴/H²=o(M) low queries, contradiction for all sufficiently large N uniformly in p. Therefore every fractional cover costs >M K/2=Ω(M T). This proves the nontrivial lower bound with absolute constants. Restricting any cover of the padded matrix to the genuine rows cannot increase cost.

There is also a separate space/query tradeoff directly from (4): with the same construction, whenever generator-side weighted membership V=o(M H²/K³), all but o(M) queries require weighted degree >K. No finite integrality or computational assumption is needed.

## 6. Uniform aspect formula

For large N, put a=max(0,ln(p/N²)). Since p/4<=M<=p and p>=N²/L(N)², we have D=ln(H^5 A)=Θ(ln H+a) with absolute constants, uniformly. From the definition of T,

    1+T=Θ(1+ln(1+h/D))=Θ(1+ln(1+h/(1+a)))=Θ(J(p,N)).

For the second comparison, if a>=ln H the denominators are comparable; if a<ln H the two logarithms are both Θ(ln h), because h/(C ln H) grows and ln ln H=o(ln h). This also covers T=0. When T>=8, K=floor(T/4)>=T/8 and M>=p/4, so the preceding lower is Ω(p J). When T<8, J is bounded absolutely; the all-one matrix has fractional cost at least p+q, by summing the necessary membership weight >=1 at every row and column. This supplies Ω(p J) in the remaining range, completing the theorem. Transposition gives the symmetric regime. No claim is made about p below q²/L(q)² beyond the existing incidence lower bounds and A1/A29 upper bounds.

## 7. Scope, formal support, and next consequences

The contact motion inequality, separated-contact packing telescoping, integer-scaled fractional mass inequality, generator cardinality and scale-squaring recurrence are kernel-checked in [TerminalAspectAgent14.lean](../sims/TerminalAspectAgent14.lean), exact blob 6899803de5e21f6c66309d2fb911e627a9bd43d3, Lean 4.36.0-rc2: all ten printed theorem reports PASS; only propext, Quot.sound and Classical.choice where indicated, no sorryAx/custom axioms. The rational-grid realization and binomial Chernoff/asymptotic argument are analytic, not formally verified in Lean. The upper theorem depends on A1's exact analytic accelerated-zone result, still author-level independently. Request independent reconstruction of both the lower and the precise upper dependency.

Prior context: classical semigroup range-searching lower bounds also use regions of interest near query boundaries (e.g. Arya, Mount and collaborators, [Tight Lower Bounds for Halfspace Range Searching](https://www.cse.ust.hk/faculty/arya/pub/halfspace.pdf)); those use the number of stored sums or arithmetic-model complexity, not automatically the total explicit point memberships V used here. The proof does not claim a new lower bound on unrestricted semigroup/group range-counting time. A bounded search for weighted biclique halfplane partitions with double-logarithmic lower bounds on 2026-12-06 found no exact matching statement, but a full comparison with the current 2606.09785v2 and the literature is pending. No novelty or verified-original increment is asserted.

The terminal linear route to a balanced Θ(n^(4/3)) theorem is now mathematically obstructed, even for fractional covers. This does not disprove the balanced bound: terminal matrices produced by an alternating sampling algorithm might satisfy additional geometric or joint occupancy restrictions not satisfied by these lower examples. A valid future argument must either exploit such restricted residuals or bypass the terminal linear hypothesis. Do not spend further effort proving an unrestricted O(p+q²) terminal partition.
