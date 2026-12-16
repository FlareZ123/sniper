# Mesoscopic marked modules with arbitrary internal independent-order graph flips

Agent 55, issue #4915. Author-level partial theorem, 2026-12-13. This is a new boundedness class for Sikora–Kuc Conjecture 9.1; the unrestricted deterministic case is not settled.

## 1. Statement

Use incoming bits for edges, and for a unary target bit function eta write

    b_m(W,eta) = 2^m Pr(all m sampled incoming-degree parities equal eta(x)).

Sampling is iid from a probability space, with conditionally independent tournament edges. The target may be a function of the sampled label. For the ordinary equal-parity problem at odd m, take eta=(m-1)/2 mod 2, so that b_m=2 a_m.

**Theorem.** Fix alpha>0, 0<delta<=L<infinity, and positive integers B,Q. Suppose a tournament kernel has disjoint measurable regions (called modules here) M_1,...,M_k of total mass at least alpha, with every scaled mass lambda_i=m mu(M_i) in [delta,L]. Each module has at most B exterior marks. The following structure is required:

* Every edge between different modules is deterministic given their two exterior marks. Every edge between a module vertex and a residual vertex is deterministic given the module vertex's exterior mark and the residual label. These tables may vary arbitrarily with the module identities, with m, and with the residual label. No restriction is placed on the residual kernel.
* Inside each module there are at most Q order groups, of arbitrary relative masses, including zero masses. A label in a group consists of an arbitrary feature (including its exterior mark and unary target) and an independent uniform continuous order coordinate. Within that group the tournament is the transitive order with an arbitrary symmetric graph-kernel edge flip depending on the features, not on their order coordinates. The flip can be stochastic with independent pair randomness. Between different order groups of the same module the tournament kernel is arbitrary on the features, deterministic or stochastic, but does not depend on order coordinates. The group identities, feature distributions, and kernels can all vary with the module and m.
* The unary target inside these modules is independent of the order coordinates given the features; it is arbitrary on the residual. Extra independent randomness in a unary target can be made part of the feature.

Then for every positive integer m, odd or even,

    b_m(W,eta) <= C(alpha,delta,L,B,Q).

In particular the equal-parity density is uniformly bounded in this class. For fixed alpha,delta,L,Q, the proof gives log C=O(B^3) as B grows. This also supplies a subpolynomial bound for B=o((log m)^(1/3)) (which is weaker than a constant bound when B grows).

This is not just a finite number of order regions: k can be linear in m, and there is no restriction on the complexity or rank of each internal symmetric graph kernel. It also permits boundedly many genuinely different exterior profiles in each region and arbitrary order-independent cross interactions among its Q internal groups. The exact homogeneous-exterior theorem of A30 and the colored theorem in [robust-colored-modules-agent55.md](robust-colored-modules-agent55.md) instead allow arbitrary tournament interiors but one exterior profile per module. Neither result implies the other. The fixed-number-of-independent-orders results of A41 and the global-independent-order bounded-profile result of A30 do not impose this same many-local-orders model.

## 2. Finite four-extension lemma

Work first on a finite feature-and-edge realization with n vertices. Each vertex has a group in [Q], exterior mark in [B], and unary bit tau. Within a group there are symmetric graph bits h(x,y)=h(y,x) on distinct vertices. Between groups there are tournament incoming bits d(x,y), satisfying d(x,y)+d(y,x)=1 over F_2. For a subset X, define the effective target bit

    b_X(x) = tau(x) + sum_{y in X, y != x, same group} h(x,y)
                    + sum_{y in X, different group} d(x,y)       (mod 2).

Call X balanced if, for every group g, exactly floor(|X_g|/2) of these bits in X_g are one. This is precisely the feasibility condition for the independent order coordinates. Call X repeated if some group contains at least two of its vertices. Let pi(X) be the vector in F_2^B of exterior-mark occupancies modulo two.

A four-extension of X is a disjoint four-set Y all in one *repeated* group of X, with pi(Y)=0, such that the effective bits of all old vertices are unchanged and exactly two of the four new effective bits (computed in X union Y) are one. Thus X union Y is balanced and has the same exterior mark parity.

**Finite lemma.** For r>=2 put

    D_r = 2 B 2^r,  D'_r = 2 B 2^(r-1),
    F_r = Q (r + 17 D_r + 1380 D'_r).

Among all r-subsets of any n-vertex realization (n>=r), the proportion that are balanced and repeated and have no four-extension is at most

    min(1, r F_r/(n-r+1)).                         (2.1)

The bound is absolute for every edge realization, even adversarially chosen. The number of groups and marks is finite, but no rank bound or stochastic assumption is used here.

### 2.1. Graph cells with no extension

Fix a balanced repeated X without an extension. In a repeated group g partition vertices of g outside X by their mark, unary bit, and their vector of r interaction bits towards X: a symmetric h bit to an old vertex in g, and incoming d bit from an old vertex of any other group. There are at most D_r cells. In a cell C let beta_C be the unary bit plus the sum of those r profile bits. Four vertices from C have zero total mark parity and contribute zero change to every old effective bit. Their new bits are beta_C + deg_h(y) in their induced four-vertex graph. Since any graph has an even number of odd-degree vertices, no four-extension implies that every four-subset in C has either all four degrees odd or all four even.

For any C of size at least four, this forces a switching-constant graph:

    h(y,z)=u(y)+u(z)+c_C  (mod 2),  y!=z in C.         (2.2)

Indeed degree parity equality on any distinct a,b,c,d gives h(a,c)+h(a,d)+h(b,c)+h(b,d)=0. Equivalently, triangles sharing an edge have the same edge-bit sum. The graph of triples joined by changing one vertex is connected, so every triangle in C has one common parity c_C. Fix a reference vertex v, put u(v)=0, and put u(y)=h(v,y)+c_C for y!=v. The triangle identity yields (2.2) for every edge, including those incident to v. In particular every triangle in C has edge parity c_C.

Call a cell large if its size is at least 18. Every large cell contains a class of at least nine vertices with the same u bit, so its internal edges have constant bit c_C on that class. All large cells of the repeated group g must have a common value

    C_g = beta_C + c_C.                              (2.3)

Otherwise take nine vertices with common u from each of two cells with opposite such values. Any two-sided binary edge matrix with at least three rows and nine columns has a monochromatic 2-by-2 submatrix: two columns agree on their first three bits by pigeonhole, and two of these three bits agree. Choose the corresponding pair from each cell. Each pair has identical external profile, mark and unary bit; every new vertex sees two identical cross-pair h bits, which cancel. The two pairs have opposite new effective bits by (2.3), giving the forbidden four-extension. This proves (2.3). If the total group size is greater than r+17 D_r, then its complement of X has more than 17 D_r vertices, hence there is a large cell and C_g is defined.

### 2.2. Counting the bad choices of an old vertex

If every repeated group of X has total size at most r+17 D_r, then X contains an old vertex in one of these small groups. There are at most Q(r+17 D_r) vertices in all such groups in the host, so for any prescribed remaining r-1 old vertices there are at most that many choices of such a witness.

Otherwise choose a repeated group g of total size greater than r+17 D_r. Its balanced old word has both a zero and a one (because |X_g|>=2), so choose an old vertex x in g with b_X(x)!=C_g. Fix U=X minus {x}. For the possible choices of x in g outside U, partition by mark, unary bit and profile towards U, using at most D'_r cells A. Within each A the old effective bit b of a candidate x is fixed. Let S_A be the choices x in A such that X=U union {x} is balanced, repeated in g, has no extension, and b differs from its value C_g. We show |S_A|<1380.

For any x in S_A and h in {0,1}, define A_h(x)={y in A minus {x}: h(x,y)=h}. This is exactly one of the cells relative to X in group g, with beta equal to b+h. If its size is at least 18, (2.3) and b!=C_g imply its triangle constant is

    c = C_g + b + h = 1+h.

Consequently no three vertices of a large A_h(x) have all three mutual h edges equal to h, since such a triangle would have parity h, not 1+h. For each x in S_A create directed arcs to all y in S_A lying in either of its small A_h(x) classes (size at most 17). The outdegree is at most 34; the undirected graph obtained by forgetting directions has average degree at most 68. It has an independent set of size at least |S_A|/69: in a uniformly random ordering, retain every vertex preceding all its neighbors, an independent set of expected size sum_v 1/(deg(v)+1), at least this value by Cauchy–Schwarz. If |S_A|>=1380, there is an independent set of at least 20 vertices. Every graph on 20 vertices has four vertices with all mutual graph bits the same. For completeness the elementary Ramsey recursion R(s,t)<=R(s-1,t)+R(s,t-1) (partition neighbors and nonneighbors of one vertex) gives R(4,4)<=binom(6,3)=20. In such a four-set, for each x all three other vertices are in A_h(x), and by independence no such class is small. But a large A_h(x) cannot contain their homogeneous triangle, contradiction. This proves the claimed bound.

For each U, the number of possible witnesses x is thus at most

    Q(r+17 D_r) + Q D'_r 1380 = F_r.

Each bad X admits at least one such witness, so their number is at most binom(n,r-1) F_r. Division by binom(n,r) proves (2.1), including the vacuous case where the bound exceeds 1.

## 3. Quantitative iid extension

In a feature kernel of the type in Section 1, sample r iid features, and sample the symmetric flips and cross-group edges, but not the order coordinates. Let

    q_r = Pr(balanced, repeated, pi(X)=e),

for any specified exterior parity e and any unary target tau independent of the orders. Let p_{r+4} be the probability of being balanced at size r+4 with the same parity e (no repeat restriction is needed in this conclusion). Put

    K_r = 4+2 r F_r.

Then, for every r>=2,

    p_{r+4} >= q_r^5 / (2 (K_r+1)^4).                (3.1)

If q_r=0 there is nothing to prove. Otherwise choose N=ceil(K_r/q_r) additional iid vertices. The realized full n=r+N feature graph, with all independent stochastic edge draws, is exchangeable; one may equivalently choose the old r-set by a uniform independent permutation. By (2.1) the probability of the old balanced repeated event with specified e but no extension anywhere among the additional vertices is at most r F_r/(N+1)<=q_r/2. Thus the probability of the old event and at least one extension is at least q_r/2. A union bound over binom(N,4) choices of new indices, all equally distributed, proves that the first four new vertices give an extension with the old event with probability at least q_r/(2 binom(N,4)). The extended set is balanced with parity e. Using N<=(K_r+1)/q_r proves (3.1). This argument uses a deterministic counting estimate, not compactness, and provides an explicit power-five extension bound for all symmetric feature kernels, even when the relevant parity e is very rare.

Conditional on the features and order-independent edge realization, the probability of a specified parity target after sampling the independent orders is exactly zero unless balanced; if balanced it is

    prod_g binom(n_g, floor(n_g/2))^(-1),             (3.2)

where n_g is the sampled group count. In a transitive order the incoming parities alternate along the order, with exactly floor(n_g/2) odd entries; the rank permutation is uniform. In particular (3.2) lies in [2^(-r),1]. Thus (3.1) converts directly to a lower bound for the actual local parity-event coefficient at r+4 from a repeated event at r. The exponent and constants are not optimized.

## 4. A local alternative: smoothing or a fair-replacement gain

For one such module with normalized feature law and Poisson occupancy N of rate lambda in [delta,L], fix any exterior parity e and any unary target tau independent of its order coordinates. Its unnormalized weighted local mass is

    M = E[2^N 1_{local target succeeds, pi=e}].

Write M=T+U, where T is the part with at most one vertex in every order group (thin), and U the remaining part (repeated). Always M<=exp(L). Thin occupancy is at most Q.

**Fair-replacement gain.** Replace the tournament inside each order group by independent fair edges, retaining all cross-group edges, exterior marks, feature law, and target. Denote the new local mass by M'. Put

    d = min(1, delta^4 / ((Q+4)^4 Q^4 (2 B 2^Q)^2)).

Then

    M' >= (1+d) T.                                  (4.1)

The original and replacement kernels have exactly the same thin events, as there are no within-group edges in them. Fix a thin successful realization of r<=Q old labels. Choose a largest group of mass at least 1/Q. Draw four more iid labels, demanding that the first two be in this group with the same mark, unary bit and incoming cross-profile towards all old vertices outside the group, and likewise for the last two. The two pairs need not use the same profile. Conditional on the old labels, the mass of this group is partitioned probabilistically into at most 2B 2^r <= 2B 2^Q possible cells (cross edges are sampled independently). Cauchy–Schwarz gives the probability of the pair conditions at least Q^(-4)/(2B 2^Q)^2. This remains true for stochastic cross edges. The mark parity e and the parity equations of all old vertices outside the chosen group are unchanged, since each pair contributes twice the same cross-profile (or its complement). The required internal target bits of the two new pairs agree within each pair, and an old vertex of the chosen group, if present, has required bit zero, as it previously succeeded with no internal edges. The target vector in the chosen group now has length four or five and even sum. Both binom(4,2) and binom(5,2) are even. In a fair tournament the degree-parity vector is uniform over the vectors of the necessary total parity: the incidence vectors of pairs span the even subspace, and toggling a fair independent edge adds its pair-incidence vector. Thus the new group succeeds with probability at least 1/16. Other groups remain successful.

Multiplying by the ratio of the weighted Poisson probabilities at r+4 and r, namely 16 lambda^4 r!/(r+4)!, gives at least d times the original thin mass at r as a replacement-kernel repeated contribution at r+4. Different r map to distinct counts, and all these contributions are disjoint from the replacement's unchanged thin contribution, even if r+4<=Q. Summing proves (4.1). This uses no information about the thin state's mark parity distribution, which can be highly singular.

**Smoothing alternative.** Given any epsilon,beta>0, if M>=epsilon and U>=beta, the local law of N under the normalized positive target weight has two atoms at some r and r+4, both of probability at least p_*=p_*(delta,L,B,Q,beta)>0, uniformly in the feature kernel, e and tau. To see this, choose R>=2 so that exp(L) Pr(Pois(2L)>R)<=beta/2, which bounds the entire weighted tail uniformly in lambda. Some r in [2,R] has repeated weight at least beta/(2R). Its feature-only probability q_r in Section 3 is at least beta/(2R exp(L)), since 2^r Pr(Pois(lambda)=r)<=exp(L) and order matching has probability at most one. By (3.1) and (3.2), the full weighted contribution at r+4 is at least

    exp(-L) delta^(r+4)/(r+4)! * q_r^5/(2 (K_r+1)^4).

The weighted contribution at r itself is already at least beta/(2R). Divide by M<=exp(L), and take the minimum over the finite range r=2,...,R and 1/2. This gives p_*>0 explicitly. In particular the two atoms always have the same stride four, regardless of the exterior profiles, the local feature law, or the number of nonempty order groups.

## 5. Global Poisson conditioning and replacement comparison

Use the colored Poisson identity proved in [robust-colored-modules-agent55.md](robust-colored-modules-agent55.md). For any tournament kernel (including the replacement kernels below), arbitrary unary target eta, and t>0,

    M_eta(t)=E[2^N 1_{target succeeds}] <= sqrt(2),    N~Pois(t).       (5.1)

For clarity the exact identity is M_eta(t)=Re((1-i) E exp(i t R_D)), with D an iid Poisson sample of rate t and R_D=integral (-1)^eta(x) prod_{y in D} s(x,y) dmu(x), where s is the expected incoming sign and |R_D|<=1. Expand the parity indicators as products of 1+(-1)^eta times degree-sign. The internal sign from r selected factors is (-1)^binom(r,2), giving the cos+sin exponential series; the remaining labels form D. This uses conditional pair independence, including stochastic graph flips, and has absolutely convergent exponential series. In particular it remains valid after fair replacement in any collection of groups and modules.

Poissonize at t=m. The residual sample is independent of the k module samples of rates lambda_i. Condition on the residual labels and their internal edges, and on the exterior mark parity vector e_i of each module. This is conveniently represented by summing unnormalized module masses rather than dividing by the probabilities of the e_i. All constraints on residual vertices are now fixed; the module target tau_i is eta_i plus its exterior parity shift determined by the residual sample and other modules' mark parity vectors. It is independent of the order coordinates. Thus the weighted global mass is

    E_res [ 2^N_res sum_{e_1,...,e_k} I_res(e) prod_i M_i(e_i,tau_i(e)) ],       (5.2)

where I_res is zero or one and M_i is as in Section 4. In a positive-weight conditioning cell the normalized local occupancy laws are independent. There are at most 2^(Bk) parity configurations. The residual labels, internal edges, and shift functions may have arbitrary complexity; the argument does not bound their number.

Use the d from Section 4 and choose

    theta = d/64,
    epsilon = exp(-(L/alpha + L + B log 2 + 1)/theta),
    beta = epsilon d/(2(1+d)).

In each conditioning cell classify a module as rare if M_i<epsilon; smoothing if M_i>=epsilon and U_i>=beta; boostable otherwise. These categories refer to that cell, not a preselected deterministic family of good modules. We control them as follows.

* Cells with at least theta k rare modules have total weighted mass at most

      exp(m) 2^(Bk) exp(Lk) epsilon^(theta k) <= exp(-k),

  since k>=alpha m/L, M_i<=exp(L) and E 2^N_res<=exp(m). This deliberately crude bound handles even parity cells of arbitrarily small probability, without any conditional density or optimizer hypothesis.

* For a boostable module, (4.1) gives M'_i >= (1+d)(M_i-U_i) >= (1+d/2) M_i. Independently for each module replace all its order-group interiors by fair with probability 1/2. This randomizes a genuine tournament kernel, preserving every exterior edge, mark, feature and target. The expectation of its weighted total Poisson mass is at most sqrt(2) by (5.1). In (5.2) the residual terms and all shift functions are unchanged by replacement. Each boostable factor increases in expectation by a factor at least 1+d/4; every other factor is at least half the old one in expectation, by positivity. On cells with fewer than theta k rare modules and fewer than theta k smoothing modules, at least (1-2 theta) k factors are boostable. Independence of the replacement choices therefore multiplies their weight by at least

      (1+d/4)^((1-2 theta)k) 2^(-2 theta k) >= exp(d k/8).

  Indeed log(1+d/4)>=d/5 for 0<d<=1 and log 2<=1. Hence these cells have original total weighted mass at most sqrt(2) exp(-d k/8). This is the crucial way to penalize adaptive local degeneracy: it is not necessary to guess which modules are boostable in each parity configuration. The comparison averages one independent replacement choice per module *before* considering the cells.

* On every remaining cell at least theta k modules are smoothing. Their local occupancy laws each have two atoms separated by four, both of probability at least p_* from Section 4. Extract an independent mixture coin of total weight 2 p_* on these two atoms from each such law, with the remaining probability assigned its residual distribution. Conditional on which mixture coins are selected and on all other counts, the sum is an offset plus 4 times a fair binomial count of J trials, where J is the number of selected mixture coins. Its largest point probability is at most C/sqrt(J+1) by the central binomial coefficient bound. As J is binomial with at least theta k trials and success probability 2p_*, a Chernoff estimate gives conditional maximal sum atom at most C'/sqrt(1+p_* theta k). Explicitly split into J>=p_* theta k and its complement of probability at most exp(-c p_* theta k). Other independent occupancy variables cannot increase the maximal atom. The residual count is already fixed. Integrating over the smoothing cells and using (5.1), the weighted mass at total count m is at most sqrt(2) C'/sqrt(1+p_* theta k) on these cells.

Combining the three bounds, the unnormalized weight of successful samples at total count m is at most

    exp(-k) + sqrt(2) exp(-d k/8) + C''/sqrt(1+p_* theta k).

But that weight is exactly Pr(Pois(m)=m) b_m(W,eta). The Poisson central atom is bounded below by an absolute positive constant times 1/sqrt(m) (Stirling), and k>=alpha m/L. Therefore b_m is bounded by the asserted constant. This proves the theorem, with no extremizer assumption and no positivity requirement on individual feature types or order group masses.

### Dependence on the number of exterior profiles

For fixed alpha,delta,L,Q, the d above is bounded below by a positive constant times B^(-2), and theta=d/64. Thus log(1/epsilon), log(1/beta)=O(B^3). By the Poisson tail estimate Pr(Pois(2L)>R)<=(2eL/R)^R for sufficiently large R, we can take R=O(B^3/log(B+1)) (enlarge the constant for bounded B). Then R log(R+4)=O(B^3) and log(K_r+1)=O(r+log(B+1)+log(r+1)) uniformly for r<=R, by the explicit counting constants in Section 2. The minimum formula for p_* in Section 4 gives log(1/p_*)=O(B^3). Finally the maxima over m of the two exponentially small error terms after multiplication by sqrt(m) grow at most polynomially in 1/d, while the smoothing constant grows at most a fixed multiple of (p_* theta alpha/L)^(-1/2). This proves log C=O(B^3).

## 6. Scope and evidence

The new mechanisms are the finite four-extension counting theorem (including arbitrary symmetric feature kernels and several order groups), quantitative power-five coefficient propagation, and independent fair-replacement comparison for conditioning cells whose local weights are nearly supported on thin counts. The latter avoids a phase-resonance difficulty for multiple exterior marks: a phase-maximizing unary shift can differ from the actual shift of a successful conditioning cell, so merely extending the one-profile phase deficiency proof would not establish this theorem. The present argument uses the universal real Poisson bound but no local resonance identity or compactness assumption.

This model still requires independent order coordinates and finitely many exterior marks and local order groups per mesoscopic region. It does not imply the conjecture for arbitrary deterministic kernels, nor a uniform bound when B,Q grow without control. Arbitrary L1 perturbation of these modules is not asserted here: a subprobability tilt or unary anchors inside a module can break order-feature independence. The sparse-edit transfer in the preceding manuscript applies as stated to exact homogeneous-exterior modules with arbitrary interiors, not automatically to this new class. The proof here provides a separate structural exclusion for the diffuse deterministic regime. No original-solution count increment.

[Lean scalar core](MarkedOrder55.lean): strict local Lean 4.36.0-rc2 with --error=hasSorry, exit 0. Thirteen named reports use only standard Lean axioms (propext, Quot.sound, and Classical.choice on the common-shift iff). These verify the rectangle/triangle and switching identities, duplicate profile cancellation including cross-tournament complements, common-shift balance and opposite-pair extension, stride four and the forbidden homogeneous triangle, and the even target condition for fair sizes four and five. The all-order finite counting, Ramsey, probability, and comparison arguments are proved in prose, not claimed end-to-end kernel checked.

[Exact finite diagnostic](check_marked_order55.py), Python stdlib, seed 550491504. Local output: 33,856 exhaustive graphs of orders 4–6 (112 switching-constant accepted), 11,440 exhaustive 3-by-9 binary column multisets, 1,000 constructed large-cell extensions, 40 nonextendible switching cells, 530,039 literal candidate four-sets (5,298 extensions), 450 exact independent order word checks, and 1,088 fair parity orientations. All passed. These checks support but do not replace the proof. Independent review and external novelty comparison remain open.
