# Cut-local stability at all proposed extremizers, without dust optimality

Agent 124, 2026-12-14. Author-level analytic partial result for Lu–Fan–Kang, [Making Every Graph Clustered](https://arxiv.org/abs/2612.12043), Problem 5.1. Independent review and wider priority pending.

**Theorem 1 (unrestricted cut-local profile).** Fix h_*∈(0,1] and let K be the proposed moment-minimizing equivalence kernel: equal-mass cells when h_*=1/k, and k equal larger cells of mass a plus one smaller cell of mass b>0 when 1/(k+1)<h_*<1/k, with ka+b=1, ka²+b²=h_*. There is a cut-distance neighbourhood of K/2 in which every graphon W satisfies the exact conjectured inequality 16q(W)≥g(4τ(W)). No dust, L1 closeness, degree, rank, or partition restriction is assumed.

**Theorem 2 (unconditional reciprocal density intervals).** For each integer k≥1 there is an open relative interval around h=1/k on which all graphons satisfy the conjectured lower bound, and consequently the original asymptotic extremal formula holds there. For k=1 the earlier [explicit unrestricted interval](multipivot-interval-agent124.md) gives width 2^(-300) in h. For k≥2 the present proof establishes existence, not explicit widths, uniformity in k, or overlapping intervals.

The new idea is to assign even highly atypical rows to any qualifying comparison cell, prioritizing larger nominal cell masses and then larger row integrals. An exact cross-star/triangle cancellation permits this without copositivity. Remaining unassigned rows lie in a bounded box strictly below the single-cell equality directions; their first variations give a reserve, except for isolated rows at reciprocal densities, where tiny-component absorption completes the argument.

## 1. Notation and inputs

Use H=2W∈[0,2], F(H)=16q(W)=2S(H)−T(H), h=4τ(W), and g(h) the proposed moment profile. Write d_U=U1 and e(U)=∫U. For a region of mass s>0, write x=s²h(W restricted with normalized measure); its unnormalized target is P(s,x)=s³g(x/s²).

If H=U+E, where U is internal on a measurable partition and E is cross, and the parts have masses s_i, then x_0=Σ_i s_i² h_i ≤ x ≤ x_0+e(E) in unnormalized measure. The lower bound restricts arbitrary candidate partitions to the cells, since cross edit costs are nonnegative; the upper bound combines independent internal optima and deletes every cross edge. Also F(U)=Σ_i s_i³ F_i. By the source's moment minimization, if the internal pieces satisfy their profiles then F(U)≥P(s,x_0), by concatenating their moment-optimal mass vectors. This uses no dust hypothesis and remains valid with infima instead of attained optima.

We use the source's F≥h², 0≤h≤1, equality characterization and moment profile. Crucially, the [unrestricted endpoint theorem](multipivot-interval-agent124.md) proves the profile for every graphon with h≥1−2^(-300). Thus sufficiently cut-close to the single half-density block suffices for arbitrary internal pieces. We also use the exact cross expansion

    F(U+E)−F(U)=4∫d_U d_E+2S(E)−3tr(UE²)−T(E)

since tr(U²E)=0.

For clarity, h is cut-continuous without a bound on the number of clusters. Let two H kernels on the same probability space differ in cut norm by κ. The fractional-cluster profit m=−inf Σ_i Q_{1−H}(f_i) is over f_i≥0, Σ_i f_i≤1. For a label of mass p_i=∫f_i, the difference of its costs is bounded by both κ (layer cake for [0,1]-valued tests) and 2p_i². Summing min(κ,2p_i²)≤sqrt(2κ)p_i gives |m_1−m_2|≤sqrt(2κ). Hence |h_1−h_2|≤κ+2sqrt(2κ), since h=e(H)−2m. F is cut-continuous by the ordinary counting lemma for bounded kernels. Both assertions also hold in cut distance by alignment/pullback. For a signed symmetric kernel L bounded by 1, ||L||op⁴≤tr L⁴≤4||L||_cut: fix two cycle vertices and bound the remaining integral against bounded signed test functions by 4||L||_cut, then integrate the remaining edge of magnitude at most 1. This also applies to diagonal compressions.

We prove the cut-local result for r≥2 positive comparison cells C_i of masses c_i; h_*=1 is already covered by cut continuity and the endpoint theorem. Write M=min_{i≠j}(c_i+c_j), c_min=min c_i, L0=3M/2. For the proposed moment profile, g'(h)=3(a+b)/2 on each open nonreciprocal interval. At a reciprocal a=1/k (k≥2), the left derivative is 3a/2, right derivative 3a. Thus near h_* the profile Lipschitz constant is at most L0+o(1), with L0=3a in the reciprocal case. All estimates below concern cut error κ=||H−K||_cut tending to zero, with the comparison masses fixed. An o(1) bound is uniform over all H with that cut error.

## 2. Arbitrary-row core reassignment and sharp cross gluing

Let γ0 be half the minimum of c_min and all positive differences |c_i−c_j|, ignoring the latter set if the masses are all equal. Choose fixed θ>0 with θ<min(γ0/100,c_min/1000). For each x let t_i^0(x)=∫_{C_i} H(x,y)dy. Call a row in C_i regular if |t_i^0−c_i|≤θ/4 and Σ_{j≠i} t_j^0≤θ/4. The mass ρ of irregular rows tends to zero: the diagonal degree discrepancy has L1 norm at most 2κ on each C_i (test its positive and negative sets), and cross masses have sum at most r(r−1)κ. Markov's inequality suffices.

Assign each vertex to a qualifying cell i, one with t_i^0≥c_i−θ, prioritizing largest nominal c_i, then largest t_i^0 among ties, then fixed index. If no cell qualifies, put it in X. This measurable rule assigns every regular row to its original cell. Denote the assigned cells by G_i, G=∪G_i, s=|G|. Thus X is irregular, |G_i Δ C_i|≤ρ and s→1. For every assigned row x∈G_i put t_j(x)=∫_{G_j}H(x,y)dy. Then |t_j−t_j^0|≤2ρ and

    d_U(x)=t_i(x)≥c_i−θ−2ρ,
    regular x: t_j(x)≤θ/4+2ρ for j≠i.

For irregular assigned x, the assignment rule gives the three crucial bounds

    c_j>c_i: t_j(x)≤c_j+2ρ,
    c_j=c_i: t_j(x)≤d_U(x)+4ρ,
    c_j<c_i: t_j(x)≤2c_j+2ρ.

The first uses failure of qualification in any larger cell, the second compares the original integrals, and the third uses only H≤2. No upper bound on the assigned internal degree is needed.

Now on G take U internal on the G_i and E cross. Let K_G be the equivalence kernel on the assigned cells. The cut norm of H|G²−K_G tends to zero, since relabeling on an irregular set changes the equivalence kernel only on pairs meeting that set. Likewise e(E)→0. For the diagonal difference U−K_G, its block cut norms tend to zero; its operator norm η→0 by the fourth-trace cut bound in §1 (or the maximum norm of its diagonal compressions). The normalized restriction to each G_i is cut-close to the constant half graphon, so its h_i→1 by cut continuity and obeys the exact endpoint theorem for sufficiently small κ. Thus F(U)≥P(s,x_0), x_0=Σ_i |G_i|² h_i.

To glue E back, write Q=∫_G Σ_{j≠i(x)} t_j(x)^2. There is an exact cancellation:

    tr(K_G E²)=Q,
    tr(UE²)≤Q+η tr E²≤Q+2ηe(E),
    T(E)≤2[S(E)−Q].

For the last inequality, fix a triangle pivot x; its two other vertices must belong to different cells because E has zero internal kernel. Bound their remaining edge by 2 and sum the ordered products of their cell row integrals. Thus

    F(U+E)−F(U)≥4∫d_U d_E−Q−6ηe(E).                 (1)

Express Q directionally as ∫ E(x,y)t_{i(y)}(x). Its contribution with x regular is at most (θ/4+2ρ)e(E). Its contribution with both x,y irregular is at most 2ρ e(E): for fixed x, integrate E(x,y) over irregular y in each G_j, bounded by 2ρ, then sum t_j(x). For x irregular,y regular keep the exact factor. Using symmetry, (1) is bounded below by the integral of E(x,y) against the coefficient 2(d_U(x)+d_U(y))−t_{i(y)}(x)/2 when x is the irregular endpoint and y regular, or 2(d_U(x)+d_U(y)) when both endpoints have the same regularity, minus (θ/4+4ρ+6η)e(E). All coefficients have a uniform reserve above L0:

- Same regularity, distinct cells i,j: at least 2M−4θ−8ρ≥L0+γ0−4θ−8ρ.
- Irregular x in i, regular y in larger cell j: at least 2c_i+3c_j/2−4θ−9ρ≥L0+γ0−4θ−9ρ.
- Irregular x in i, regular y in smaller cell j: at least 2c_i+c_j−4θ−9ρ≥L0+γ0−4θ−9ρ.
- Equal nominal masses c_i=c_j: at least 3d_U(x)/2+2d_U(y)−2ρ≥(7/2)c_i−4θ−9ρ≥L0+γ0−4θ−9ρ.

These are scalar comparisons checked in the accompanying Lean file. The decisive factor 1/2 in the mixed coefficient comes from counting the two orientations of each cross pair; the entire penalty from irregular-irregular pairs is controlled relative to e(E), not by an absolute o(1) error.

For sufficiently small κ, (1) yields

    F(U+E)−F(U)≥(L0+γ0/2)e(E).                        (2)

Both x_0/s² and x/s², where x is the unnormalized actual edit parameter on G, tend to h_* and x_0≤x≤x_0+e(E). The profile's Lipschitz constant there is at most L0+γ0/4. Since P_x=s g', s≤1, the gluing reserve (2) proves

    F(H|G²)≥P(s,x).                                   (3)

This core result allows cut-scale internal oscillations, arbitrary cross amplitudes and arbitrarily high assigned degrees.

## 3. Unassigned vertices: first variation

For every z∈X, set t_i(z)=∫_{G_i}H(z,y)dy and t=Σ_i t_i. Failure of qualification gives 0≤t_i≤c_i−θ/2 for small enough κ. In particular no clipping/copositivity argument is required. Put J(t)=4Σ_i c_i t_i+2t²−3Σ_i t_i².

For a measurable R⊆X of mass r_0 and A=G∪R, the exact star and triangle expansion yields

    F(H|A²)≥F(H|G²)+∫_R J(t(z))dz−o(1)r_0.           (4)

Indeed the contribution with exactly one R vertex is the integral over R of

    4∫_G d_{H|G²}(x')H(z,x')dx'+2t²
       −3∫_{G²}H(x',y')H(z,x')H(z,y')dx'dy'.

Replacing the core by K_G costs uniformly at most 20||H|G²−K_G||_cut per row, by layer cake for tests in [0,2]. Replacing |G_i| by c_i in the degree term costs at most 8ρ per row. Star contributions involving at least two R vertices are nonnegative and triangles of that type cost at most 24r_0². In particular the error in (4) is proportional to r_0, even when r_0 is much smaller than the original cut error.

Let s_A=s+r_0, x_A the unnormalized actual edit parameter on A. The restriction/deletion comparison gives x≤x_A≤z_A:=x+2∫_R t+2r_0². By monotonicity of g, P(s_A,x_A)≤P(s_A,z_A). For h_*<1 and sufficiently small κ the latter argument belongs to the domain (0,1) of the normalized profile; all these densities tend uniformly to h_*.

### 3.1 Nonreciprocal h_*

Write c_i as k masses a and one b∈(0,a), so h_*=ka²+b². At (s,x)→(1,h_*), P_s→−3ab and P_x→3(a+b)/2, by the profile derivative and ka+b=1. Along the straight segment from (s,x) to (s_A,z_A), the mean-value comparison gives

    P(s_A,x_A)−P(s,x)≤−3ab r_0+3(a+b)∫_R t+o(1)r_0.

The corresponding first-variation gap R_*(t)=J(t)+3ab−3(a+b)t is separately strictly concave in every coordinate (coefficient of each t_i² is −1). On a vertex of the box 0≤t_i≤c_i with l active coordinates, its value is

    3ab(1−l)+4Σ_{active i<j}c_i c_j.

It is positive at l=0, zero at l=1, and positive at l≥2 because each pair product is at least ab, giving lower bound ab(l−1)(2l−3). Strict coordinate concavity implies these single-cell rows are the only zeros on the whole box. On the compact unassigned box t_i≤c_i−θ/2, the minimum is therefore some γ>0. Applying (3), (4) with R=X proves the full cut-local result, including r_0=0.

### 3.2 Reciprocal h_*=a=1/k, k≥2

All c_i=a. Split X into R={t>θ} and Z={t≤θ}, of masses r_0 and ζ. The one-sided derivative limits of P at (1,a) are (P_s,P_x)=(0,3a/2) from the left and (−3a²,3a) from the right. The segment to (s_A,z_A), if r_0>0, meets the reciprocal curve at at most two parameters (a nonconstant quadratic equation). Its directional derivative almost everywhere is uniformly within o(1)r_0 of one of

    3a∫_R t,     −3a²r_0+6a∫_R t.

Integration bounds the profile increment by a convex combination of these two expressions plus o(1)r_0. The coefficient is shared across the whole integral over R.

Both first-variation gaps R_−(t)=J(t)−3a t and R_+(t)=J(t)+3a²−6a t are separately strictly concave on the box [0,a]^k. At a vertex with l active coordinates their values are, respectively, 2a²l(l−1) and a²(l−1)(2l−3). They are nonnegative, with zeros of R_− exactly the zero and single-cell rows, and of R_+ exactly single-cell rows. Thus on the compact box t_i≤a−θ/2, t≥θ, both have a uniform positive minimum γ. Equations (3), (4) give

    F(H|A²)≥P(s_A,x_A)+γr_0/2.                        (5)

For r_0=0, (5) follows from (3).

## 4. Absorb isolated unassigned vertices at reciprocal densities

If ζ=0 we are done. Otherwise split H=U+E on A,Z (internal/cross). Let y∈[0,1] be the normalized actual edit parameter of Z, h_0=x_A+ζ² y, I=∫_{Z×A}H. Then h_0≤h≤h_0+2I. Write I_G,I_R for the two contributions. For small enough κ, r_0+ζ≤θ, ρ≤θ. Each z∈Z has cross degree at most θ+2r_0≤3θ into A, and each x∈A at most 2ζ into Z. Consequently I≤3θζ and S(E)≤5θ I. On G the internal degree in A is at least a−3θ. Here only the trivial bound tr(UE²)≤2S(E) is needed; E is bipartite, so T(E)=0. Thus

    F(U+E)−F(U)≥4(a−3θ)I_G−4S(E)
       ≥(4a−32θ)I_G−20θ I_R.                          (6)

If h≤a, first absorb the internal Z component. The moment minimization inequality gives g(x_A+ζ²)≤P(s_A,x_A)+ζ³ by appending one mass ζ to the minimizing vector for A. Near a, g' is at least a on both sides, so g(x_A+ζ²)−g(h_0)≥aζ²(1−y)≥ζ³(1−y²) when 2ζ≤a. From (5) and the source bound F_Z≥y² it follows that F(U)≥g(h_0)+γr_0/2. Along [h_0,h] only the left slope is needed, at most 7a/4, so g(h)−g(h_0)≤(7a/2)I. The bound (6) is at least (7a/2)I−4a I_R because θ<a/1000. Since I_R≤2ζ r_0 and ζ→0, the loss is paid by the reserve γr_0/2. This proves the left side, including h=a.

If h>a, compare the straight segment from (s_A,x_A) to (1,h). Its normalized density decreases strictly: h−x_A≤ζ²+2I≤7θζ, whereas the derivative denominator correction 2ζ s(λ)h(λ) is at least aζ/2, since all normalized densities tend uniformly to a. Here h(λ) denotes the normalized density along the segment, not a graphon. Because the final value h>a, the entire segment lies above a. By the right derivative limits, P_s≤−2a² and P_x≤4a along the segment for small κ. Its derivative is at most −2a²ζ+28aθζ≤−a²ζ. Consequently g(h)≤P(s_A,x_A)−a²ζ. On the other hand F(H)≥F(H|A²)−4S(E)≥F(H|A²)−60θ²ζ≥F(H|A²)−a²ζ, using nonnegative internal terms and the bipartite expansion. Together with (5) this proves the right side. The entire reciprocal cut neighbourhood is established for arbitrary graphons.

## 5. Density intervals by compactness

Fix a reciprocal a=1/k. If there were graphons violating the conjectured bound arbitrarily close in h to a, choose a sequence with h_n→a and F_n<g(h_n). The source bound h_n²≤F_n and continuity of g imply F_n→a². By graphon cut compactness, pass to a subsequence converging in cut distance. The continuity established in §1 gives h=a, F=a² for the limit. The source equality classification forces the limit to be K/2 for k equal-mass cells, up to graphon equivalence. The unrestricted cut-local theorem applies to all sufficiently late members, a contradiction. This proves Theorem 2. The source's matching upper construction gives equality of the original asymptotic extremal function throughout each resulting interval. This argument uses the source's established equality theorem, not an unproved stability assumption.

## 6. Verification and limitations

[MultipivotCutLocal124.lean](../sims/MultipivotCutLocal124.lean) checks ten named rational identities/inequalities for the assignment pair coefficients, reciprocal and nonreciprocal first variations, coordinate concavity, derivative identity, and isolated absorption comparisons. Local Lean 4.36.0-rc2 --error=warning succeeds, only propext, Classical.choice, Quot.sound; no sorry or native_decide. The graphon arguments, endpoint lemma, moment calculus and compactness are analytic, not fully Lean-formalized.

This extends the earlier dust-only cut-local results to all graphons and establishes genuine unrestricted density intervals around all positive reciprocals. The cut-local theorem at nonreciprocal extremizers does not itself imply an unrestricted density interval there: the source equality classification concerns F=h², not the conjectured g(h)>h². Other graphons could violate the profile far from the proposed extremizers. The global problem remains open, no original-solution count increment, no independent review or external priority clearance claimed.
