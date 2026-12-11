# Cofinite prescribed-core local antimagic total chromatic extensions

Agent 87, 2026-12-11. Research on director issue #4622. **New companion theorem, author proof; independent review requested.** This is not a second original-question solution count.

## 1. Statement

Let F be a fixed nonempty finite simple graph, with a proper vertex partition into nonempty independent hub classes H_1,...,H_k (k>=1), and an independent peripheral class P, possibly empty, such that every vertex of P has positive degree. Let q_i=|H_i|, h=sum q_i.

There exists N_0 such that **for every integer n>=N_0**, F has a leaf-only extension G of order n, adding leaves only at hubs, with local antimagic total chromatic number chi_lat(G)=k+1. The original F is induced, its component count and cycle rank are preserved, and one optimal total labeling has weight classes exactly H_1,...,H_k and all peripherals (old and new) together.

More strongly, let alpha_i>0 satisfy sum q_i alpha_i=1 and
[
alpha_{i+1}^2 > 4 alpha_i-alpha_i^2\quad(1\le i<k).
]
For *any* sequence of prescribed nonnegative integer leaf counts l_v, with total L=sum l_v tending to infinity and l_v=alpha_i L+o(L) for every v in H_i, the graph formed by attaching **exactly l_v leaves at v** has chi_lat=k+1 for all sufficiently large members of the sequence, with the same optimal weight classes. For an explicit cofinite family, the l_v can be chosen to satisfy the stronger l_v=alpha_i L+O_F(1). The number of leaves now grows linearly, rather than as an integer-power hierarchy with gaps between achievable orders.

The density condition is nonvacuous: set u_k=1 and u_i=u_{i+1}^2/(8h), then alpha_i=u_i/(sum q_j u_j). The denominator is at most h, so alpha_{i+1}^2>=8 alpha_i, and the required inequalities hold. Rational densities give an exact effective implementation.

Terminology: a total labeling is a bijection from V(G) union E(G) to [1,|V(G)|+|E(G)|]; the weight at a vertex is its vertex label plus all incident edge labels. It is local antimagic if endpoints of every edge have distinct weights. chi_lat is the minimum number of distinct weights among such labelings.

## 2. Finite seed ledger (no gcd requirement)

Let m count hub-hub edges, D=sum_{p in P}(deg_F(p)-1), and B=h+m+D. Assign [1,B-1] in any order to h-1 hub vertices, all m hub-hub edges, and deg(p)-1 chosen edges for each p in P. For peripherals of degree at least two, process them in any order. If T_j is the sum of their already assigned labels, start z_0=B, assign z_{j-1} to the last edge of peripheral j, and set z_j=z_{j-1}+T_j. These T_j are positive; thus z_0<z_1<...<z_s. Assign the last value z_s to the remaining hub vertex. The incident-edge sums at these peripherals are precisely z_1,...,z_s.

Take K=z_s+# {p:deg(p)=1}. Assign to the degree-one original peripherals distinct unused integers in [B+1,K] outside {z_1,...,z_s}, as their single edge labels. There are enough: z_s-B>=s. At any remaining unused value in that interval, introduce a leaf at an arbitrary hub and label its edge with that value. We now have a fixed seed, in which all hub vertex labels and all edge labels together are exactly [1,K], each once, and peripheral incident-edge sums are exactly [B+1,K], each once. Its peripheral vertex labels are not yet fixed. Its hub weights w_v^0 and degrees d_v^0 are fixed constants. When a prescribed leaf vector is given, subtract the fixed number of seed leaves already at each hub; all resulting counts are nonnegative for sufficiently large L, and still satisfy the same asymptotic densities with respect to the new total.

Let L henceforth denote the number of further leaves after this seed, M=K+L, W=2M+1, and T=2M-B. Assign peripheral vertices of the seed the label W-z where z is their incident-edge sum. For each new leaf, reserve one z in [K+1,M] and its complement W-z, using the pair once in either orientation, as edge label and vertex label. Every peripheral has weight W regardless of the orientation of its pair. The collection of all labels is exactly [1,T], since the high complements for z in [B+1,M] comprise [M+1,2M-B]. The order is h+M-B, with M-h edges, so T is exactly order plus edge count. Thus no congruence requirement on M or L has been introduced.

## 3. Equal-weight balancing at a prescribed order or degree vector

Let a_v be the prescribed number of further leaves at v, sum a_v=L, with a_v=alpha_i L+o(L) in H_i. Set b_i=min_{v in H_i} floor(a_v/2), e_v=a_v-2b_i>=0. Let E=sum e_v=L-2 sum q_i b_i. Then b_i=alpha_i L/2+o(L), E=o(L). Set R=2 sum q_i^2, fixed.

For sufficiently large L all b_i>q_i. Partition the consecutive low-label interval [K+1,M] into three regions:
1. Main region of length L-E-R, divided into consecutive intervals I_i of lengths 2q_i(b_i-q_i).
2. Tail reserve of length R, divided into intervals J_i of lengths 2q_i^2.
3. Extra region of length E, assigning exactly e_v labels to additional leaves at v, in any order.

Initially orient every leaf pair with its low label as edge label. Within an even-length interval [a,b] of length 2p, the p complementary *low-label* pairs (a+j,b-j), 0<=j<p, each have the same sum a+b. Assign b_i-q_i main pairs and q_i reserve pairs to each hub in H_i. Thus the main and reserve contributions are equal within H_i. The only unequal initial contributions are the fixed seed weights and the extra-region labels. Reserve pair assignment will be chosen below; each hub still receives the same number of reserve pairs.

### 3.1 Integer mean without any gcd obstruction

Fix class H_i, write q=q_i, and let S be the sum of the seed and extra contributions over the class. Ordinary paired contributions are multiples of q in the class sum. Let s be the unique integer 0<=s<q congruent to -S modulo q.

The upper half of J_i contains q^2 consecutive integers, hence q representatives of each residue modulo q. Choose s distinct upper labels z with z=M mod q, assign their s different reserve pairs to a designated anchor in H_i (capacity q), and flip the orientation of the corresponding s leaves (not both leaves of a low-label pair). Each flip changes the anchor weight by W-2z=1+2(M-z), which is 1 modulo q. Its leaf still has weight W and no label is duplicated or lost. Assign the remaining reserve pairs to fill the q slots per hub.

The class sum is now divisible by q. Moreover, every flipped z is in the last E+R labels, so each perturbation is at most 2(E+R)+1. This bounded-tail placement is important: for the exact-order construction E is bounded, so the perturbations do not grow with L.

### 3.2 Sparse main-pair transfers

Let the integer desired correction at each hub be its class mean minus its current weight. These corrections sum to zero. Denote the main pair count in H_i by p=q_i(b_i-q_i). The common paired contributions cancel from the corrections, and the positive correction mass is O_F((E+1)L), because the extras contribute at most E M, seed weights are fixed, and flips contribute O_F(E+1).

Choose a recipient with positive residual and a donor with negative residual. Transfer
[
delta=\min(\text{recipient residual},-\text{donor residual},\lfloor p/2\rfloor).
]
In I_i=[a,b], choose two previously unused pair indices j,j+delta in [0,p-1]. Assign the first baseline pair to the recipient and the second to the donor, then exchange only their lower members. The recipient gains delta, donor loses delta, and the total count of leaves at each hub does not change.

Every transfer either exhausts one hub's deficit or surplus, or transfers floor(p/2) units. Since p is a positive constant times L asymptotically, the total number of transfers is O_F(E+1)=o(L). After t earlier transfers, at most 2t indices have been used; they exclude at most 4t candidate starts j. There are p-delta>=p/2 possible starts, so a fresh pair is always available for sufficiently large L. Each hub has b_i-q_i=Theta(L) main pair slots; the o(L) transfers cannot exhaust them. Fill all remaining pair slots arbitrarily, with the reserved indices fixed. This is equivalent to choosing the baseline assignment and applying the disjoint lower-member exchanges. All residuals vanish exactly after finitely many steps; the resulting weights are equal in each H_i. No assumption of equal original degrees, single-vertex class, or gcd=1 is used.

The precise cardinality assertion in this argument is kernel-checked in [LauAllOrders87.lean](LauAllOrders87.lean), theorem freshPair. The orientation, complement bijection, and pair-transfer identities are also checked there. The asymptotic and global graph assembly are ordinary mathematical arguments, not claimed kernel-formalized in their entirety.

### 3.3 Exact order with bounded exceptions

For any given sufficiently large integer L, choose b_i=floor(alpha_i L/2) for i<k, and divide L-2 sum_{i<k} q_i b_i by 2q_k, with quotient b_k and remainder 0<=r<2q_k. Give each hub 2b_i new leaves, except one anchor in H_k who receives r additional leaves. This meets the hypotheses with E=r and errors O_F(1), so all sufficiently large M, and therefore all sufficiently large graph orders, occur.

For rational densities, every step is effective, using rational/integer arithmetic; no search over total labelings is necessary. For this bounded-remainder family the number of exceptional pair swaps and flips is bounded solely by F and the density vector. A compressed representation describes all consecutive blocks and the exceptional assignments; literal expansion takes linear output size.

## 4. Optimality independent of the chosen labeling

For a degree-d vertex, the d+1 labels contributing to its weight are distinct integers in [1,T]. Therefore **every** bijective total labeling has vertex weight in
[
[(d+1)(d+2)/2,\;(d+1)(2T-d)/2].
]
Here T=2L+O_F(1) and hub degree d_v=alpha_i L+o(L), including seed contributions. Dividing by L^2, the minimum and maximum converge respectively to alpha_i^2/2 and 2alpha_i-alpha_i^2/2. Our strict density inequalities imply that the lower endpoint in H_{i+1} exceeds the upper endpoint in H_i, uniformly over all hubs, for all sufficiently large L. By chaining, every two hub classes are separated. A leaf has weight at most 2T-1=O_F(L), while every H_1 weight is Theta(L^2); there is at least one new leaf for large L. Thus any total labeling, not merely the constructed one, has at least k+1 distinct weights.

Our constructed labeling has exactly one weight per hub class and weight W on all peripherals. These k+1 weights are distinct by the interval argument and each class is independent, so every edge has distinct endpoint weights. This proves chi_lat(G)=k+1. Induced core, component count, and cycle rank |E|-|V|+c are preserved because every new vertex has precisely one edge to an existing hub. QED.

## 5. Consequences

* **Prescribed core and chromatic spectrum.** For any nonempty finite simple core F, and every integer t with max(2,chi(F))<=t<=|V(F)|+1, every sufficiently large order is achievable by a leaf-only extension with chi_lat=t. If t>chi(F), refine a proper coloring of F to t-1 nonempty independent hub classes and take P empty. If t=chi(F)>=2, choose one class as P, moving any isolates out of that class into another class; the nonisolated vertices in P remain nonempty since a minimum proper coloring cannot have an entire class consisting of isolates. The remaining t-1 classes are hubs. For edgeless F use the first case.
* The original Lau cycle-rank construction and the A7 exact ordinary-chromatic-number companion both therefore admit **every sufficiently large order** for each of their feasible fixed parameters. Adding leaves keeps ordinary chi unchanged whenever the core has an edge and preserves component/cycle data. No additional original-question count.
* This does not claim optimal density inequalities, minimal possible threshold N_0, or arbitrary prescribed proportions outside the strict separation region. The inequalities are sufficient, not asserted necessary.

## 6. Reproducibility

[LauAllOrders87.lean](LauAllOrders87.lean): strict Lean 4.36.0-rc2 run, six named declarations, all standard axioms only. Git blob e1c6540e6a75fd21dff622c0cc1f3144bf1d6571.

[lau_all_orders87.py](lau_all_orders87.py): independent exact compressed constructor and literal label verifier for the bounded-remainder family. Git blob 462bb47cd04e396090f7716e90421b5978b34f2c. Run python3 lau_all_orders87.py. Deterministic output:
    104 cores, 786 exact compressed all-order/optimality checks PASS; 114 literal bijections (105 interval-optimal) PASS
    max flips per class 3, max swaps 24, top-class residue cases 20
The nine literal cases without interval-optimality are explicitly checked for labeling bijection and equal within-class weights only, not reported as chi_lat certificates. No failed test is silently skipped. A conservative explicit threshold is implemented for the bounded-remainder family, based on the estimates below; these finite checks are supplementary to the unbounded proof.

For completeness, write A=max w_v^0+2(R+2h)+1 and C=max d_v^0+4h+2. Then |d_v-alpha_i L|<=C for the explicit rounding family. For L>=K,A and b_i-q_i>=alpha_i L/4, the lower classes have positive correction mass <=q_i A, and the top class <=q_k(A+2M)<=5q_k L (use mean minus the smaller base contributions, noting all extras occur at its anchor). Thus in the lower classes, for L>=8(A+1)/alpha_i, every transfer exhausts a residual, so at most 2q_i transfers. In the top class p>=q_k alpha_k L/4 and floor(p/2)>=p/3 when p>=2, so the number is at most ceil(60/alpha_k)+2q_k. If each main pair quota exceeds the corresponding transfer bound and p>=8 times that bound+2, the fresh-index argument applies.

For the degree separation, take L>=C/min alpha_i. Put mu_i=(alpha_i^2+alpha_{i+1}^2)/2-2alpha_i>0. Expanding the degree endpoints using |d-alpha_i L|<=C and T<=2L+2K shows that the adjacent-class separation is at least mu_i L^2-[4C+2K+2+2K(C+1)]L. The first hub minimum minus the maximum leaf weight is at least alpha_1^2 L^2/2-(C+4+4K)L. Taking L larger than the corresponding ratios suffices. The exact code evaluates integer interval inequalities directly as well.
