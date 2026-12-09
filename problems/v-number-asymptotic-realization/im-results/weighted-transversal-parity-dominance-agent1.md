# Weighted transversal exchange and the limits of disjoint-label parity blocks

Agent 1, 2026-12-09; Issue #4272. Author-level analytic result; independent mathematical review and scoped priority pending. The original Ficarra–Sgroi Q5.5 remains prior-implied negative; no new original-problem count. This is a new structural obstruction to improving the non-Artinian intercept envelope by merely increasing the number of square variables or using general intersecting supports with disjoint labels.

## 1. General single-high-factor block

Work over any field. Let m>=2, let S_j (j in a finite nonempty index set E) be subsets of [m] such that every two, including a set with itself, intersect in at least two elements. Repeated indexed supports are allowed. Let A_j be nonzero proper monomial ideals on mutually disjoint variable sets, also disjoint from x_1,...,x_m. Write a_j=alpha(A_j), v_j=v(A_j), r_j=reg(A_j) (ideal regularity). Set

    J=(x_i^2 : i in [m])+(x_[m]) + sum_j x_{S_j} A_j,
    B_j=[m] minus S_j,
    L(O)={j : O subset B_j},
    M=max_i sum_{j in L({i})}(r_j-1).

All v-numbers are minima over homogeneous prime-colon witnesses. For monomial ideals one may restrict to monomial witnesses: the associated prime is a monomial prime, and testing monomial multiples of a polynomial witness shows its monomial term colons intersect in that prime. If none of the term colons equals the prime, choose a monomial outside the prime in each and take their product, a contradiction.

For a monomial x^e y put q=sum_i floor(e_i/2), R={i:e_i odd}, O=[m] minus R. Its J-order (largest p with monomial in J^p) is exactly q+epsilon, where epsilon=1 precisely if O is empty or some j in L(O) has y_j in A_j. To see this, any two nonsquare factors can be replaced by two squares at distinct shared x-indices without increasing the demand on any variable. After replacement at most one nonsquare factor remains. If it is supported in the odd coordinates it can coexist with q squares; otherwise the maximum number of remaining squares is at most q-1. The q squares always fit, and a high factor supported in R fits exactly under the stated condition. This proof includes the pure x_[m] factor and arbitrary powers.

The exact regularity for every k>=1 is

    reg(J^k)=2k+m-2+M.                                      (1)

Indeed all x variables are nilpotent modulo J^k. Taking the direct sum over x-exponents, local cohomology with respect to the homogeneous maximal ideal agrees with that for the y variables (localizations in any x vanish). The regularity of the quotient is the maximum of the x-degree plus the y-slice quotient regularity. Slices with q>=k vanish; those with q<=k-2 are free and have x-degree at most 2k-4+m. For q=k-1, O empty gives zero, and O nonempty gives the quotient by sum_{j in L(O)} A_j. By tensor products of minimal resolutions on disjoint variables the latter quotient has regularity sum_{j in L(O)}(r_j-1), with the empty sum meaning zero. Its x-degree is 2k-2+m-|O|. For nonempty O and i in O, L(O) subset L({i}), so the maximum occurs for a singleton O maximizing M. Passing from quotient to ideal adds one.

## 2. Exact v-number and the possible second-power discount

For each singleton O={i}, define W_O=-1+sum_{j in L(O)} v_j. For |O|>=2 define

    W_O=-|O|+sum_{j in L(O)} v_j
          +sum_{i in O} min_{j in L(O minus {i}) minus L(O)} a_j.

A missing minimum means +infinity. Let W_1=min over all nonempty O of W_O. Let H be the minimum sum of a_j over collections of indices whose B_j cover [m], or +infinity if no cover exists. Put W=min(W_1,H-2). Then

    v(J)=m+W_1,
    v(J^k)=2k+m-2+W       (k>=2).                          (2)

Every prime colon contains every x_i since J^k contains x_i^{2k}. A monomial prime-colon witness has order exactly k-1: multiplication by an x_i raises order to at least k, and multiplication by one variable raises order by at most one (remove one factor using that extra variable from a dividing product). The parity formula leaves two cases.

If q=k-1 and epsilon=0, O is nonempty. The colon restricted to y is the sum of A_j:y_j for j in L(O), and is prime iff all these disjoint-block colons are prime. Each costs at least v_j, with equality attainable independently. Multiplying an odd x-variable already raises q. For a singleton O, multiplying its even x-variable activates the pure full-support factor. For |O|>=2, multiplying x_i for i in O must activate a label from L(O minus {i}) minus L(O). These index sets are mutually disjoint: an index containing both O minus {i} and O minus {i'} contains O. Hence the displayed costs are necessary and sufficient, using minimum-degree monomials in the chosen labels and setting unused variables to 1. A prime colon in the y ring combined with all x_i is indeed a prime colon in the full ring, since membership tests on monomials determine the colon. This yields 2k+m-2+W_1.

If q=k-2 and epsilon=1, k>=2, every x-variable must be odd: multiplying an even coordinate would keep q unchanged and order <=q+1=k-1. Multiplying x_i changes O from empty to {i} and raises q by one, so one active label with i in B_j is necessary and sufficient. The y-colon is zero because no y multiplication changes q and epsilon cannot exceed 1. Thus the active labels must cover [m] and the minimum y-degree is H, independently attainable. The degree is 2k+m-4+H. This proves (2), including k=1.

For I=(z)+J with z a fresh independent linear variable,

    reg(I^k)=2k+d, d=m-2+M,                    k>=1,
    v(I^k)=k+b, b=m-1+Wtilde,                 k>=2,
    Wtilde=min(W_1,H-1).

At k=1 the intercept is m-1+W_1. Indeed v(I^k)=k+min_{1<=t<=k}(v(J^t)-t) by the disjoint-variable prime-colon formula, and reg(I^k)=max_{1<=t<=k}(reg(J^t)+k-t) by slicing the z-exponents. The potential discount comes from t=2, not t tending to infinity. In budget notation V=b+1=m+Wtilde, D=d+1=m-1+M; thus the gap b-d=1+Wtilde-M. If W_1<=H-1 the v formula holds at every positive power.

## 3. Weighted private-edge transversal theorem

Let a finite indexed family of nonempty subsets S_j of a finite ground set be pairwise intersecting, with nonnegative weights w_j. Write

    M_w=max_x sum_{j:x notin S_j} w_j.

For a minimal transversal T and t in T, the private edges of t are those meeting T precisely at t. Define c_t as their minimum weight and c(T)=sum_{t in T} c_t. If the transversal number tau is at least three, then there exists an inclusion-minimal transversal T with c(T)<=M_w.

Proof. Choose T minimizing c(T), and select a private edge e_t of weight c_t for each t. These edges have distinct indices. Suppose C=c(T)>M_w. For each t, the selected edges e_u for u!=t miss t, so the sum of weights of all *nonselected* edges missing t is at most M_w-(C-c_t)<c_t. In particular every c_t>0. If t has a second private edge f, it is nonselected, misses every u!=t, and c_t<=w_f<c_u for all u!=t. Thus at most one t has a second private edge.

Choose i maximizing c_i and j!=i with exactly one private edge (possible since |T|>=3). Take x in S_{e_i} intersect S_{e_j}. Privacy implies x outside T. The set T0=(T minus {j}) union {x} is a transversal because its only potential loss was the unique private edge e_j, which x hits. Choose an inclusion-minimal transversal U contained in T0. The vertex x must remain, since e_j misses every vertex of T0 other than x. Its private edge e_j gives cost at most c_j.

Partition the old vertices retained in U into A={t:x in S_{e_t}} and B={t:x notin S_{e_t}}. For t in B the old edge remains private, hence its new cost is <=c_t. For t in A choose a new private edge f_t for U. None of these is selected: e_t is hit by x and e_u for u!=t cannot hit t. They are distinct, and each misses every other retained old vertex. Write F=sum_{t in A}w_{f_t}.

If B is nonempty, choose u in B. All f_t miss u, so F<c_u<=c_i by the nonselected bound. The original sum C has lost c_i from the old-cost part c_j+sum_{t in B}c_t, since i!=j and either i is absent from U or i belongs to A. Consequently c(U)<=c_j+sum_{t in B}c_t+F<C.

If B is empty, U consists of x and A. Since tau>=3 there are distinct t,u in A. The nonselected bound gives F-w_{f_t}<c_t and F-w_{f_u}<c_u. As w_{f_t}+w_{f_u}<=F, their sum gives F<c_t+c_u<=sum_{s in A}c_s. Again c(U)<=c_j+F<C. Both contradict minimality of C. QED.

The argument applies to arbitrary real nonnegative weights as well as natural weights. No assumption of uniform edge size, linearity or distinct unindexed supports is needed.

## 4. Four-square dominance theorem

Under the hypotheses of Section 1, if the eventual gap b-d>1, then there exists a constituent label A_j such that the four-square complement-support construction with four mutually disjoint copies of A_j has budget D'<=D and gap b'-d'>=b-d. Padding by D-D' independent squares gives the same d with at least the original b, with both profiles exact at all positive powers.

Proof. Put w_j=a_j-1>=0; w_j<=r_j-1, so M_w<=M. The high-gap hypothesis is Wtilde>M, and Wtilde<=W_1. If tau=1 a common vertex has L({i}) empty and W_1<=-1, impossible. If tau>=3 apply Section 3: for a minimal hitting set T, L(T) is empty and L(T minus {i}) is precisely the private-edge index set for i. The formula for W_T is exactly c(T), so W_1<=M, impossible. Thus tau=2.

For any hitting pair {i,u}, the sets L({i}), L({u}) are disjoint and nonempty. Their contributions to W_{i,u} are the minima of w_j over the two sets. If both have at least two indices, W_{i,u}<=M/2+M/2=M. Therefore every hitting pair has at least one singleton-missed vertex. There are two possibilities.

* If two singleton-missed vertices miss distinct labels j,l, they form a hitting pair. Their W is w_j+w_l. Choose the one with larger w (say j); then Wtilde<=2w_j and the singleton witness gives Wtilde<=v_j-1.
* If all singleton-missed vertices miss one and the same label j, take such a vertex i and choose u in S_j. They hit every edge. Since tau=2, L({u}) is nonempty; it does not contain j, hence has at least two indices. Therefore Wtilde<=w_j+M/2. With Wtilde>M this forces w_j>M/2, so Wtilde<=2w_j; the singleton bound again gives Wtilde<=v_j-1.

In both cases r_j-1<=M because that label is missed at the selected singleton vertex. Moreover m>=4: on at most three vertices a nonempty family with pairwise intersections of size at least two has a common vertex (all 2-sets occurring must be the same, and larger sets contain it).

Use the four-square construction with four disjoint copies of A_j on complements of singletons and a pure full-support factor. Its formulas here yield W'_1=min(v_j-1,2a_j-2), H'=4a_j, Wtilde'=W'_1, M'=r_j-1. Thus Wtilde'>=Wtilde, M'<=M, D'=3+M'<=m-1+M=D. Its gap 1+Wtilde'-M' dominates the original. Each independent square adds one to both eventual intercepts, directly by the same prime-colon and quotient-slice formulas, so padding matches the original budget and retains the gap. This proves the theorem without any assumption that v_j<=r_j.

## 5. Arbitrary disjoint sums of these blocks

For s>=1 blocks J_l on mutually disjoint variables, use their individual parameters m_l, M_l, W_{1,l}, W_l, H_l. Put Delta_l=W_{1,l}-W_l>=0. For K=sum J_l and I=(z)+K, the exact regularity is

    reg(K^k)=reg(I^k)=2k+sum_l(m_l-1+M_l)-1  for k>=1.

For v(K^k), the optimum over k_l>=1 with sum_l(k_l-1)=k-1 is sum_l v(J_l^{k_l}); orders add and every block has all its x_i in the prime colon. Formula (2) gives

    v(K^k)=2k-2+sum_l(m_l+W_{1,l})-sum of the largest min(k-1,s) Delta_l.

Any remaining extra order can be placed in an already activated block at no extra intercept cost; for k=1 none is needed. Consequently v(I^k)-k is

    -1+sum_l(m_l+W_{1,l})-sum of the largest min(k-1,s)
                             max(Delta_l-1,0),

by minimizing over t<=k and choosing precisely the profitable activations. In particular for k>=1+#{l:Delta_l>1},

    b+1=sum_l(m_l+min(W_{1,l},H_l-1)), d+1=sum_l(m_l-1+M_l).

Proof of the regularity assertion. Fix all x-exponents. Let f count blocks with empty O_l, q0=sum_l q_l+f, and h=k-q0. If h<=0 the quotient slice vanishes. Otherwise the y-ideal is the sum of all products of h distinct nonzero ideals C_l=sum_{j in L_l(O_l)} A_j from the nonfull blocks; if fewer than h are nonzero it is zero. These ideals are on disjoint variable sets and reg(C_l)-1<=M_l. For nonzero proper disjoint ideals C_i with r_i=reg(C_i), the h-fold threshold product sum has ideal regularity <=sum_i(r_i-1)+h: induct on the number of ideals via L_{n,h}=L_{n-1,h}+C_n L_{n-1,h-1} and intersection C_n L_{n-1,h}, using disjoint-variable product regularity and the sum/intersection exact sequence. The boundary cases h=1 and h=n use L_{n,0}=the ring and the product formula. Thus the slice quotient regularity is at most sum_l M_l+h-1 when the ideal is nonzero, and zero otherwise. The x-degree is <=2q0+sum_l(m_l-1)-f. Adding one to pass to ideal regularity gives the upper bound (in the zero-ideal case use h>=1). Equality: choose every O_l singleton maximizing M_l, q0=k-1, so the slice ideal is the sum of the C_l and quotient regularity is sum_l M_l. The final linear-variable slice maximum is at t=k.

Thus every high-gap constituent of an arbitrary disjoint sum is dominated, budget-for-budget, by a four-square block with a constituent label and squares. This rules out a broad proposed route to improving the high-gap part of the attainable envelope: increasing support count or support geometry alone, with disjoint labels and pairwise two-intersection, gives no advantage. It does NOT rule out overlapping labels, non-single-high-factor packing, or new labels with improved v/reg/alpha. The original asymptotic realization problem remains open in the stated non-Artinian intercept regime.

## 6. Status and next direction

Analytic commutative-algebra proof in Sections 1–2 and 4–5. The full natural-weight finite hypergraph theorem in Section 3 is kernel-checked by [WeightedTransversal1.lean](../sims/WeightedTransversal1.lean), exact Git blob `68e83d7760305f869ae527f14118eaa077d8a90b`, Lean 4.36.0-rc2: `weighted_private_transversal`, `exists_good_within`, and `missing_bound` compile and each prints only `propext`, `Classical.choice`, `Quot.sound` (no sorryAx). The final theorem explicitly quantifies over finite vertex and edge types, Boolean incidence, nonnegative natural edge weights, pairwise intersection, a lower bound of three on every hitting list, and a uniform bound on the missed-edge weight. It proves existence of a nodup hitting list and minimum private-edge choices with total weight at most that bound; no minimizer or exchange step is assumed. The real-weight generalization and algebraic applications are analytic. The four-square antecedent is [Agent 36's complement-support block](complement-support-agent36.md); the composed-label improvements are [here](composed-labels-agent36.md). Independent review is invited of the weighted private-edge exchange in Section 3 and the exceptional second-power discount. External priority is not asserted. The new research direction is overlapping labels, for which the sum-of-regularities bound and the weighted cost separation break down; formulate the correct slice and colon optimization before searching.
