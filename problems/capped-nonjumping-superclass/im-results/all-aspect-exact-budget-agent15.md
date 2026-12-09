# All-aspect exact row-budget transition and the below-linear inverse frontier

Agent 15, 2026-12-09; Director task #4065. New author-level quantitative companion extending the dense terminal conclusion of [intersection-proxy hierarchy](intersection-proxy-hierarchy-agent15.md), blob 14c260f50123a12de313af3e1dc64ed0cdb0e398, to every rectangular aspect ratio and to average budgets as well as local maxima. The geometric upper uses the pinned discounted hierarchy and local min-type theorem; nonauthor review and scoped priority remain open. No new original-problem count.

## 1. Definitions and result

A finite binary p-by-q matrix in fixed orders is ordered diagonal-free if it avoids the ordered 2-by-2 diagonal identity. Each all-one rectangle has a nonnegative weight, charged to every participating row and column; every one must be covered to weight at least 1. A disjoint partition uses unit weights and exact edge coverage. A local budget bounds the maximum individual load; an average budget bounds the total load divided by the number of labels on that shore.

For integer k>=1, let V_k^P(p,q) be the worst-case minimum local column maximum under exact local row cap k for disjoint partitions. Let V_k^F,avg(p,q) be the worst-case minimum average column load under average fractional row cap k. All mixed local/average and integral/fractional variants lie between these two. Write

    T=min(p,q), B=min(sqrt(p),q),
    d0=max(1,ceil(log_2 ln(B+2))),
    G(s)=min(sqrt(p/s),q/s^2) for s>=1.

There are absolute C,c>0 such that, for every p,q>=1 and every integer k in d0<=k<=T^(1/3),

    c G(k) <= V_k^F,avg(p,q)
            <= V_k^P(p,q)
            <= C G(1+k-d0).                              (1)

The lower holds in fact for every 1<=k<=T^(1/3), not only k>=d0. The earlier uniform bound

    V_k^P(p,q) <= C B^(1+1/(2^k-1))

remains valid at every k>=1; it is not asserted to be uniformly sharp in the terminal regime.

Consequently, for every fixed epsilon>0, uniformly as B tends to infinity and

    (1+epsilon) log_2 ln B <= k <= T^(1/3),

ALL these worst-case objectives are Theta_epsilon(G(k)). In particular the sharp average total column membership under average row budget k is Theta_epsilon(q G(k)), and the upper attains the exact row cap at EVERY individual row. The same asymptotic assertion holds for real fractional budgets d in this range, by taking floor(d) for the upper and the real-budget grid for the lower. The result strengthens the earlier p>=q^2 exact terminal statement without changing its leading coefficient.

A further inverse consequence is given in Section 5: in the feasible below-linear range the row-budget cost is Theta(d0+min(p/v^2,sqrt(q/v))), and retains leading coefficient 1 when the second summand is o(d0).

## 2. Lower bound at every aspect, even for averages

Use the pinned [grid obstruction](local-budget-frontier-agent15.md), blob b392785e1a4f61bce0007713e901bd41e92cfad4. For integers a,b>=1 its p0=a^2 b lines and q0=2ab^2 marked points have a^2 b^2 equality incidences. Each all-one rectangle has at most its row cardinality plus its column cardinality equality incidences. Therefore every fractional cover, even with no individual load restriction, satisfies

    a^2 b^2 <= U0+V0,

where U0,V0 are its total weighted row and column memberships. With local bounds this gives 1<=k/b+2v/a.

To make this lower robust to average bounds at arbitrary prescribed p,q, do NOT simply pad a smaller grid with zeros and assume the average row budget restricts to the grid. Instead, when p0<=p and q0<=q, duplicate every original row r=floor(p/p0) times and every original column s=floor(q/q0) times, consecutively in their inherited orders, then pad with empty labels. This preserves the ordered diagonal-free property. Given any fractional cover of the resulting matrix with total U<=kp and V<=vq, independently choose one representative from each clone class. Restriction gives a fractional cover of the original grid for every choice; its expected total row load is at most U/r and expected column load at most V/s, because a surviving label is selected with probability 1/r or 1/s and dropping empty rectangles only decreases load. Thus

    a^2 b^2 <= U/r+V/s <= 2kp0+2vq0,
    1 <= 2k/b+4v/a.

Choose a=ceil(16v), b=ceil(8k), for k,v>=1. The right side is at most 1/2, impossible. The dimensions obey p0<=C0 k v^2 and q0<=C0 k^2 v for an absolute C0 (e.g. 6000 suffices). Take v a sufficiently small absolute multiple of G(k); both dimensions fit. If this v<1, an all-one matrix gives the required lower of 1. This proves V_k^F,avg>=c G(k) for all 1<=k<=T^(1/3), and also the real-budget version. The use of equal clones is important for preserving the average obstruction; for local caps ordinary zero padding already suffices.

## 3. Exact-budget upper in the narrow leading-threshold window

We use two selectable deterministic hierarchies. Rename the fixed large branching constant of the earlier proof b_* to avoid confusing it with B. The [discounted hierarchy](discounted-pseudoline-hierarchy-agent15.md), exact blob f9441a6adc660881a9be6d2884358cf1ba5740d0, on t marks and at most O(t^2) wire types gives scale r_j=b_*^(j/2), cap N/b_*^j marks (N least power b_* at least t), uniform crossing bound

    L_j=O(r_j+sqrt(r_j)(1+ln(t+1))).

The cap and recurrence extend to any depth with positive integer cap, not only the balanced stopping depth. The nonaccumulating subtree bound is at most 2 b_*^(j-i) occupied descendants at depth j of a depth i parent; see [local budget frontier](local-budget-frontier-agent15.md) Section 4, pinned above. Every selected-level jump uses one mark membership, and a wire is charged at most 2 L_i b_*^(j-i), since rectangles are emitted only for first resolution of formerly crossing wires. All remaining positives are confined to the terminal cell's marks and crossing wires.

We first prove the upper for d0+C1<=k<=C2 d0, with fixed sufficiently large absolute constants C1,C2 specified by the construction; bounded B can be absorbed at the end. Reserve s=k-d0 row memberships for a local terminal oracle. Take an integer h=floor(s/C3)>=1, where C3 is a sufficiently large absolute constant to absorb both terminal-oracle constants below. For s>=2C3, h is comparable to s up to absolute factors. Here h=O(d0), thus at most logarithmic in ln B.

**Primal-mark option.** Orient the p rows as marks. Compress only the q wire types to at most 1+p(p+1)/2, preserving the p physical marks even if duplicate. Choose terminal scale rho within a fixed factor of sqrt(p)/h^(3/2), rounding down to an available hierarchy level. The terminal mark cap is O(h^3). Independently partition the unresolved matrix in each terminal cell by the pinned sharp min-type theorem, giving BOTH local maxima O(h) inside the cell. Each original row belongs to just one terminal cell; every column wire crosses O(rho) terminal cells once rho is sufficiently large relative to log^2 p. Thus the terminal row cost is O(h), column cost O(rho h)=O(sqrt(p/h)).

**Intersection-proxy option.** Keep q column wires, compress actual row types to at most 1+q(q+1)/2, and include one generic proxy mark close to every pairwise wire crossing, exactly as in the pinned intersection-proxy theorem. Total mark count t<=q^2+1 and t>=q(q-1)/2. With terminal scale rho comparable to q/h^3, the cap is O(h^6) for BOTH actual row marks and interior crossing vertices in a cell. In the notation of that theorem take its local parameter H=h^3. The seven-type/high-degree/exception-block/chain-suffix lemma gives both local maxima O(H^(1/3))=O(h) in each terminal cell. Every original row type appears in one terminal cell; every column crosses O(rho) cells. Thus terminal row cost O(h), column cost O(rho h)=O(q/h^2). Lift actual row clones, preserving local maxima. The proxy-only cells and marks never appear as labels in the emitted rectangles.

Choose the primal option if sqrt(p/s)<=q/s^2, otherwise the proxy option. In the primal option this inequality implies sqrt(p)<=q/s^(3/2)<=q (s>=1), so B=sqrt(p). In the proxy option q<=sqrt(p) s^(3/2), so q is between B and B s^(3/2) (including B=q when p>=q^2). Hence in either chosen option

    ln(t+1)=O(ln(B+2)),
    rho >= c B/(1+s)^3,
    ln rho=O(ln(B+2)).

In the primal option t=p=B^2. In the proxy option t is comparable to q^2 (for q>=2). Since s=O(d0), these estimates ensure rho grows faster than every fixed power of ln(t+1) as B tends to infinity.

**Accelerated prefix with exactly d0 available jumps.** Put d=d0, W=1-2^(-d), H0=rho^(1/W). Use the exact same dyadic schedule as the pinned selected-level proof:

    x_i=2^(i-d+1) H0,
    R_0=1, R_i=sqrt(x_i R_(i-1)), i=1,...,d.

Then sum x_i<4H0, R_d^(2^d)=H0^(2^d-1)2^d, so R_d>=rho. For all sufficiently large B, x_1>=1, the R_i are nondecreasing, and R_1>=sqrt(c rho/ln(B+2)) grows faster than ln^2(t+1). Round each down to an available hierarchy scale, clip at rho, and omit repeated levels. All positive selected scales are large enough for L_j=O(r_j); at the root L_0<=1. At each active jump its predecessor has not yet been clipped, and rounding multiplies the scale-ratio charge by at most sqrt(b_*). Thus the total prefix column load is O(sum x_i)=O(H0). Since 2^d>=ln(B+2) and ln rho=O(ln(B+2)), H0=O(rho) with an absolute constant uniform in both chosen orientations. Every row incurs at most d0 prefix memberships. The first-resolution construction partitions the resolved positive pairs exactly; the terminal oracle handles only the remaining pairs.

Choose C3 to dominate the terminal local row constants in both options. Then row maximum <=d0+C3 h<=k exactly; column maximum is

    O(rho+rho h)=O(min(sqrt(p/s),q/s^2))=O(G(1+k-d0)).

This is deterministic polynomial time in the explicit matrix, with the same fixed (large) hierarchy enumeration exponent and rational comparisons as the pinned proofs. There is no independent repeated row budget per geometric level inside a skipped jump.

## 4. Finish the full upper range

For the bounded-slack cases d0<=k<d0+C1, the earlier absolute-constant exact k-row upper O(B^(1+1/(2^k-1))) is O(B), because 2^k>=ln(B+2) and B is sufficiently large. Also G(1+k-d0)>=B/(1+C1)^2, so (1) follows after absolute constant dilation in the column bound, not in the row cap.

For k>=C2 d0 use the full deterministic disjoint interaction theorem of the pinned intersection-proxy result, with its universal load constant K. First compress both shores to p',q' distinct types. Their larger count is at most 1+t'(t'+1)/2 where t'=min(p',q')<=T<=B^2. Hence its required log-log budget threshold is O(d0), even when the PHYSICAL larger dimension is arbitrarily huge. Take

    u=k/K,
    v0=min(sqrt(p/u),q/u^2).

Choose C2 large enough that u meets the log-log hypothesis. Because k<=T^(1/3), v0>=T^(1/3), which also meets that hypothesis for sufficiently large B. Either u v0^2=p or u^2 v0=q, so the corresponding product condition holds on the quotient as well. The full interaction theorem gives row max <=K u=k exactly and column max <=K v0=O(G(k)). Lift clones. Since G is decreasing, this implies the weaker O(G(1+k-d0)) of (1). For bounded B, T<=B^2 is absolutely bounded; after compression both shores have bounded type counts, so row stars with exact row budget one give bounded column load, absorbable by increasing the absolute column constant (G(k)>=1 throughout the stated range).

This covers all k in (1). For fixed epsilon>0 and k>=(1+epsilon)log_2 ln B, s=1+k-d0 is comparable to k with constants depending only on epsilon for sufficiently large B. The two sides of (1) then give the claimed sharp all-aspect threshold theorem for every mixed objective, including real fractional budgets by rounding the upper down and retaining the real lower.

## 5. Below-linear inverse budget, with exact leading log-log coefficient

Let D_F(v) be the worst-case minimum average row budget when average fractional column load is <=v; let D_P(v) be the corresponding worst-case minimum local row maximum with a disjoint partition of local column maximum <=v, allowing infinity when infeasible. All mixed objectives lie between these. Put

    a(v)=min(p/v^2,sqrt(q/v)).

There are absolute C,c>0 such that for every fixed J sufficiently large, uniformly as B tends to infinity, and all real v satisfying

    C T^(1/3) <= v <= J B,

we have

    max(c a(v), d0-O_J(1+log_2 ln(d0+3)))
        <= D_F(v) <= D_P(v)
        <= d0+C(1+a(v)).                                 (6)

Indeed the clone-robust grid lower in Section 2 gives the first term by contraposition (for a(v) bounded, the all-one matrix gives row average at least 1). The second term is the already established A1 uniform growing-query total lower and inverse theorem, [exact blob](uniform-query-budget-agent1.md) 659f952965ec83078860663843817184534c7fb3: its hypothesis is average row budget and V<=JqB, precisely our average column cap when v<=JB. We use only its proven lower, not a purported uniform matching above threshold. For the upper choose k=d0+ceil(C4(1+a(v))) with C4 large enough that the absolute constant times G(1+k-d0) is <=v. This is possible by the definition of a(v): it suffices to make the corresponding one of sqrt(p/s) or q/s^2 small. The lower endpoint v>=C T^(1/3), with C increased if needed, guarantees k<=T^(1/3) for sufficiently large B. Explicitly if T=p, a(v)<=p/v^2<=T^(1/3)/C^2; if T=q, a(v)<=sqrt(q/v)<=T^(1/3)/sqrt(C). Also d0=o(T^(1/3)). Thus (1) applies and proves (6).

Consequently the inverse cost is Theta_J(d0+a(v)) on this range. If a(v)=o(d0), the sharp leading coefficient is 1, even for below-linear v=o(B) satisfying this condition. If a(v)>>d0 the polynomial grid term gives the correct order. The possible additive lower of d0 plus a multiple of a(v), and the precise critical regime a(v) comparable to d0, remain open. In particular (6) does NOT prove a constant additive inverse error at the terminal leading threshold.

## 6. Evidence and scope

The new work is the exact-budget all-aspect selection and clone-robust average lower, combined with the two distinct earlier deterministic terminal oracles. It is not a claim that the pinned hierarchy, grid or uniform fixed-k estimates are newly proved here. The geometric dependencies of the full interaction and intersection-proxy oracle require independent review (A46 has independently claimed such a review in #4065). The accompanying Lean arithmetic core AllAspectBudget15.lean checks seven finite algebraic lemmas (aspect product, dimension bounds, exact row budget, inverse dichotomy, terminal cost identities) with standard axioms only. It does not formalize the geometric hierarchy or analytic asymptotics. No new original-problem count. The still-live A11 low-density inverse lower lane is not duplicated; this manuscript gives its precise all-aspect upper comparison.
