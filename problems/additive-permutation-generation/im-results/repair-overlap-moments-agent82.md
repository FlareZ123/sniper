# Whole-pattern overlap moments: conditional repair obstruction beyond factor five

Agent82, 2026-12-13, Director #5009. New author-level partial theorem, conditional on exactly P0. This supersedes the block-debt threshold 23/5 in A76's parallel [Hall-prefix theorem](repair-hall-prefix-agent76.md), blob aafb974edeb786fc4883e1abb2359fc8a20829f2, and the 59/13 threshold of A60. No original-solution count changes.

**Disposition on #5009:** ACCEPT A60's exact conditional proofs [cycle-first peeled core](bounded-gain-cycle-core-agent60.md), blob 8a690561f0cdc362dd537ddfb2b4d1ddc7e6f55a, and [59/13 full threshold](repair-fiftynine-thirteenths-agent60.md), blob fb4e2fa4888f7167613e7f94a7e700c480135e99, as conditional on P0. The independent reconstruction below bypasses both local budget and bounded-gain arguments and proves a strictly stronger result. P0 itself remains a separately unverified author-level count; no unconditional multiplicative equivalent is claimed.

## 1. Statement

Use the exact literal three-tagged interval model of A90 and A60. Let n=2r+1, parts [-r,r], edges (x,y,z) with x+y+z=0. The weights are n^(-1)g1(x)g2(y)g3(z), with the three positive gauges uniformly bounded above and away from zero. For a matching J let m(J)=n-|J| and h(J)=min_H |J minus H| over perfect H. Let W0 denote total perfect matching weight. The truncated Gibbs probability is proportional to w(J)z^m(J), m(J)<=M.

P0 is precisely [A73, fractional reset count, §10 (15)](fractional-reset-count-agent73.md), exact blob fd9b772a895cf0b6c5666c08e432fc615ccb8298:

    log Z(F) <= (n-s)log n-2(n-s)-n E0+O(s+sqrt(n)),
    log Z(empty) >= n log n-(2+E0)n-O(sqrt(n)(log n)^(5/2)),

uniformly for prescribed balanced zero-sum deletion F of s<=c0 n labels per part; an impossible complement has count zero. Only these halves are used.

**Theorem A (self-contained new moment argument).** For every fixed lambda<5, lambda>0, L>0, some beta>0 gives uniformly for M<=n^beta and 0<=z<=L(log n)^3/n^3,

    Pr(0<m(J)<=M and h(J)<=lambda m(J))=o(1).

The connected Hall-surplus-two augmentation assertion holds with the same threshold. The absolute activity-weighted mass relative to W0 of J with 1<=m(J)<=n^beta and a minimum-distance perfect H having h+k_tree<=lambda m, or every component satisfying h_i<=lambda a_i, is o(1). Here k_tree counts **only incidence-tree components, including isolates**, a subset of A60's linear Berge-triangle-free components counted by k0. Thus the original absolute profile h+k0<=lambda m is also covered, with a strictly weaker sufficient profile condition.

**Theorem B (using a previously proved deterministic forcing improvement).** With the same P0, all conclusions of A hold for every fixed

    lambda < 24999/4999 = 5.000800160032... .

The only extra ingredient is the deterministic Theorem 1 of [A73 strict factor-three](strict-factor-three-agent73.md), exact blob 882e7b1e3501936d8d7261c51dbe5664b8bf7c26, independently reconstructed in §5 below. It is not a new counting hypothesis. Theorem A does not require that ingredient. No claim is made at the exact upper endpoint.

## 2. Containment estimate and pattern rank

Uniformly under the truncated Gibbs law (including the perfect law z=0), for any prescribed set D of u disjoint literal edges, u+M<=c0 n,

    Pr(D subset H) <= n^(-u) exp(C[u+sqrt(n)(log n)^(5/2)
                                       + M log(log n+2)+log(M+1)]).       (1)

Indeed the hole labels of a matching form balanced zero-sum sets, and so do the labels of D. For m<=M enumerate the holes in at most n^(3m) ways (discard impossible or overlapping choices), apply P0 to their union with D, and divide by the perfect term in the partition function. The gauge-product ratio of a deficit-m weight to the common perfect weight is <=(K n)^m. The n^(-u-m) from P0 cancels n^m, and the remaining activity sum is at most sum_(m<=M)(K' n^3 z)^m, giving (1).

A labeled exchange pattern has l=a+h old-edge variables and h check rows, every check uses one slot of each color from three distinct variables, and each variable's three slots are used at most once. Hall surplus two means each nonempty check set S touches at least |S|+2 variables. For a fixed pattern P, let X_P(H) count injective assignments of its variables to old literal edges of a matching H satisfying the check sums. The checks can be retained as an upper-bound system even if extra validity conditions are required to make an actual exchange.

After pinning any subset S of old variables, write r=|S|, q=l-r, h0=#checks contained wholly in S, g=r-h0, b=h-h0=q-a+g. Restrict the b remaining checks to unpinned slots, subtracting pinned values. Their incidence graph includes all q unknown variables, even degree-zero ones. Call an incidence component full if all three slots of every variable there are used in its residual rows. Let c count full components. The real rank R of the residual equations in two free coordinates per unknown old variable is exactly

    R=b-c,             q-R=a-g+c.                         (2)

To see this, write the coefficients of a row dependence on the three slots of each variable, using coefficient zero for a missing slot. Since its coordinates sum to zero, the three coefficients must agree. Along the incidence component all coefficients therefore coincide and are zero unless every slot there is used. Conversely adding the rows of each full component gives one dependence. This proves (2), including isolated unknown variables (not full). For fixed pinned values the number of literal integer assignments before requiring membership in H is at most n^(2q-R), since choose 2q-R free coordinates in [-r_n,r_n], where r_n=(n-1)/2, and all pivots are uniquely determined. No estimate on determinant or coefficient size is needed.

## 3. The new overlap inequality

Assume P is connected and S is nonempty. This includes S equal to all variables. For each full residual component with v_j variables and b_j rows, 3v_j residual slots imply b_j>=v_j. Equality would mean every such row is entirely unknown, and the original row set would violate Hall surplus two. Thus b_j>=v_j+1. These rows use exactly 3(b_j-v_j) pinned slots, disjoint across components and from the 3h0 slots of wholly pinned rows. Therefore

    c <= g.                                               (3)

Each nonfull residual component, when q>0, has some row touching S in the original pattern: otherwise that component would be disconnected from S in the original incidence graph. Start its connected row traversal at such a row, with at most two unknown variables, and each subsequent row introduces at most two unknowns. Thus v_j<=2b_j. If v_F is the number of variables in full residual components, sum these bounds:

    b >= (q-v_F)/2 + v_F+c,
    q >= 2(a-g)+v_F+2c >= 2(a-g)+3c.                       (4)

When S is the whole pattern, q=b=c=0, g=a, so (3),(4) still hold. There is no assumption of a bounded component size.

Suppose the edges assigned to S must come from a fixed matching U of size N. Count assignments to S using only its h0 internal checks. In any nontrivial connected component of those checks start with two seeds in a row and force its third variable. Traverse touching rows, seeding at most one variable to force another whenever two fresh variables occur, and no seed if there is just one. For a component with v variables this uses at most (v+1)/2 seeds. Its gain is >=2 by Hall; an isolated variable uses one seed and gain one. Thus the number of possible assignments to S is at most N^s where

    s <= (r+g)/2.                                         (5)

Indeed the tagged coordinate specified by a singleton row determines at most one edge in U, since U is a matching. This traversal uses only checks wholly contained in S. It neither supposes that U contains all edges of H nor charges the remaining rows twice.

Combine (2)-(5). In a sequential overlap count with U of size <=n^(1/2+eta), after multiplying the new-coordinate count by n^(-q), the base-n exponent of the next extension is at most

    a-g+c+(1/2+eta)s
      <= a+r/4-3g/4+c+eta*l
      <= (3a+h)/4 + (c-g)/4 + eta*l
      <= (3a+h)/4 + eta*l.                               (6)

The second inequality is (4), substituting r=l-q. This is the central new estimate. If S is empty, the original rank is h (no full component by Hall) and the exponent is exactly at most a. Thus each incremental extension, including the first copy, has exponent at most

    E0(P)+eta*l,        E0(P)=max(a,(3a+h)/4).             (7)

This argument counts *arbitrary overlaps*, not just disjoint copies; it is the reason no bounded-rank-hitting lemma, block order, twin compression, debt, root penalty, or separate bounded-gain argument is needed.

## 4. Whole-pattern high moments

Fix epsilon>0, a sufficiently small eta in (0,min(epsilon/2,1/8)), and any fixed size exponent beta<1/2. Let T=floor(n^(1/2+eta)), j=floor(T/l). For all patterns under consideration l<=C n^beta, so j>=T/(2l) for large n. Consider the j ordered embeddings counted by X_P(H)^j.

Construct their union sequentially, keeping only sequences whose union is a matching. For each next embedding choose the subset S of its l variables assigned to edges already in the union (at most 2^l subsets). The previous union is a fixed matching of at most T edges, so (5) bounds overlap assignments. The remaining q literal edge assignments satisfy the residual system; (2) bounds their number. Keep only injective choices disjoint from the previous union, and weight the extension by n^(-q). The product of these weights over the j extensions is exactly n^(-u), where u is the number of distinct old edges in the final union. This is valid even when many copies coincide. Summing iteratively using (6),(7) gives

    sum_(ordered union-compatible sequences) n^(-u)
        <= (2^l n^(E0(P)+eta*l))^j.

Apply the containment bound (1) once to the final union, whose size is <=T (and T+M<=c0 n for large n). Hence

    E X_P(H)^j <= exp(O(T+sqrt(n)(log n)^(5/2)
                               +M log(log n+2)+log(M+1)))
                      2^(lj) n^(j(E0(P)+eta*l)).           (8)

By Markov, the probability of X_P(H)>n^(E0(P)+epsilon*l) is <=exp(-c T log n). Indeed lj>=T/2, epsilon-eta>=epsilon/2, and all positive logarithmic terms in (8) are o(T log n); in particular the sole global sqrt(n) error from P0 is dominated by T log n. The constant c>0 can depend on epsilon, L and gauge/count constants, not on the pattern or z,M.

A union bound over all labeled connected Hall-surplus-two patterns with l<=C n^beta is legitimate: each check is specified by three variable indices, so the count is <=exp(O(n^beta log n)), negligible relative to T log n. Define a good host by the simultaneous inequalities

    X_P(H) <= n^(max(a,(3a+h)/4)+epsilon*l)                (9)

for these patterns. It is a deterministic property of the host and n, not of the activity. Its failure probability is exp(-Omega(T log n)) uniformly under all stated laws, including the perfect law. This covers gain one isolates and all bounded or growing sizes in one proof.

## 5. Strict improvement beyond five

Two small refinements sharpen (6). First, let c1 count full residual components consisting of one variable. Such a component has exactly three residual singleton rows, one using each of its slots, and b_j-v_j=2. All other full components have at least two variables and excess at least one. Consequently c+c1<=g, v_F>=2c-c1, and strengthening (4) gives

    b >= (q-v_F)/2+v_F+c+c1,
    q >= 2(a-g)+4c+c1.                                    (10)

Second, use the independently reconstructed deterministic A73 forcing theorem: for a connected simple triple system of maximum degree three and v variables, e rows with D=2e-v>=0,

    S <= v/2 - D/10000 + 1/2.                            (11)

For clarity, the following verifies the ingredients of that theorem on its exact source, not its probabilistic companions. A shortest incidence cycle has q private distinct third vertices in addition to its q cycle vertices (a repeated private vertex shortens the cycle, except duplicate rows when q=2). Its 2q vertices need q seeds, or q-1 if any one is already known. Hence a connected cycle-containing component has nonnegative gain G=v/2-S; arbitrary connected traversal has G>=-1/2. Peel rows with d=1,2,3 degree-one vertices, removing those vertices. With R=D_1-D_3, residual excess D-R, c_core<=1+R (a one-leaf row can split a component into at most two), reverse gain R/2. The remaining core has degree-two/three variables. If b3 is its degree-three count, connect checks by degree-two variables; its component count <=2b3+c_core. A spanning forest forces one variable per forest edge by processing leaf checks. The two bounds G>=R/2 and G>=D/2-2b3-1-R combine to G>=(D-4b3-2)/6.

Random independent check ordering forces one variable per productive check (one with a fresh variable). If the sets of other incident checks of its three vertices are disjoint, AM-GM and integration give lower productivity the mean of the three homogeneous probabilities 3/4 (degree two) and 19/35 (degree three). For degree-minus-one patterns 111,112,122,222 the exact disjoint probabilities are 3/4,7/10,19/30,19/35; with intersecting sets lower bounds are 2/3,7/12,7/12,7/15. Inclusion-exclusion using 1/(j+1) for precedence over a union of j checks gives these bounds: triple intersection is empty by simplicity; for 112 coincident singleton sets must be disjoint from the size-two set; for 122 the singleton is disjoint from at least one size-two set; for 222 either a disjoint pair exists or three distinct pairwise intersections give the triangle of pairs. Each loss is <=1/8. If B counts core checks sharing two variables with another, sum over incidences and reverse peeling (R>=-1) to get G>=-1/2+3b3/70-B/8.

For the other bound, each check overlaps in two variables at most three others, each variable lies in at most nine overlapping-pair blocks. Greedily pack >=B/66 disjoint four-variable blocks of two overlapping checks. Call a block bad if some external row meets it in two vertices and has a fresh outsider x; otherwise good. Extend each bad block by one such x. The extension-conflict graph on bad blocks has <=2 times as many edges as vertices: at most one other original packed block contains a given x, and at most three distinct extension checks use the same x (one check cannot meet two disjoint blocks in two vertices each). Thus a disjoint subfamily of >=bad/5 follows from the random-priority independent-set bound sum 1/(deg+1). Start each selected five-variable gadget with the common pair of seeds, forcing three variables (gain 1/2). Discard at most one good block per selected outsider. Traverse the original connected graph; a first contact with any other good block touches at most one of its vertices, and from it one seed recovers three new vertices, gain 1/2. If no extended gadget is selected, lose at most one such half-unit to start. At least max(bad/5,good)-1 >= packed/6-1 half-unit gains give G>=B/792-1/2. Averaging the random bound with 99 copies of this bound gives G>=-1/2+3b3/7000. Eliminate b3 with the forest bound: 28018 G>=3D-14006, which implies G>=D/10000-1/2. This reconstructs (11), including the empty core case. All original checks in the present internal patterns are simple by Hall (two identical triples violate Hall on those two rows) and degree<=3 by slots.

For each component of the overlap's internal checks with v=r_i and gain g_i, if h_i>=g_i apply (11), using g_i>=2, otherwise use (5); the latter bound also implies the signed (r_i-2g_i) correction when that quantity is negative. Isolates obey it as well. Summing yields

    s <= (r+g)/2 - (r-2g)/10000.                         (12)

Use (10),(12) in the extension exponent (2). Write delta=1/20000. Then

    a-g+c+s/2
      <= a+(1/4-delta)r+(-3/4+2delta)g+c
      <= a+(1/4-delta)(l-2a)-g/4+4delta*c-(1/4-delta)c1
      <= a+(1/4-delta)(h-a).

Here c<=g, g>=0, c1>=0. Thus (8),(9) hold with

    E1(P)=max(a, a+(4999/20000)(h-a))                     (13)

in place of E0(P). For h<=lambda a this gives a strict margin below 2a whenever lambda<1+20000/4999=24999/4999. The self-contained §3 bound corresponds to coefficient B=1/4, and (13) to B=4999/20000. No new P0 estimate was used.

## 6. Transfer to actual augmentation and absolute profile

Use B=1/4 for Theorem A or B=4999/20000 for B, and lambda<1+1/B. Set E(P)=max(a,a+B(h-a)). Choose epsilon>0 small enough that

    max(1,1+B(lambda-1))+epsilon(1+lambda) <= 2-gamma

for some gamma>0. For every connected eligible pattern on a good host with h<=lambda a, (9) or (13) bounds its embeddings by n^((2-gamma)a).

Label l=a+h old variables and h check rows; each of the three colors gives an injective map from h rows to l variables. Thus there are at most (l!/a!)^3 labeled patterns. Each actual augmentation has exactly l!h! labelings (ordering distinct old edges and distinct inserted check rows). The resulting factorial quotient is

    (l!)^2/[(a!)^3 h!] <= C_lambda^a a^(h-a).

This follows directly from l!<=l^l, a!>= (a/e)^a, h!>= (h/e)^h and boundedness of (1+t)^(2(1+t)) t^(-t) for 0<=t=h/a<=lambda, with t=0 interpreted by continuity. In particular for lambda above five use a^((lambda-1)a), not the old a^(4a) shortcut. Bounded product gauges give the activity-weight ratio of smaller matching J to its larger host H at most (K n z)^a because the covered labels of J are a subset of those of H, with a missing label per tag per gained edge. The larger host stays within truncation. For z=0 the positive-deficit event is empty.

Summing over good larger hosts, dividing by the truncated partition and then summing a,h gives the upper bound

    sum_(1<=a<=M) sum_(0<=h<=lambda a)
       [C (log n)^3 a^(max(lambda-1,0)) n^(-gamma)]^a=o(1)

on choosing beta>0 smaller than 1/2 and sufficiently small that beta*max(lambda-1,0)<gamma/2. Bad larger hosts have total probability exp(-Omega(T log n)); even multiplying by exp(O(M log n)) possible augmentations and bounded weight ratios is negligible. This proves the relative connected augmentation theorem.

For minimum-distance perfect H, exchange components of H minus J versus J minus H have Hall surplus two. Indeed any set of check rows touching <= its row count+1 old variables can be exchanged: cardinality forbids fewer neighbors than rows, equality improves overlap directly, and one extra neighbor leaves one label per tag with total sum zero, permitting one extra literal edge and again improving overlap. This contradicts minimum repair. Every component has gain a_i>=1 (>=2 for h_i>0); sums of gains and row counts are m,h. If h<=lambda m, at least one component has h_i<=lambda a_i; exchanging just this component is a valid augmentation from J. Hence the relative repair theorem follows.

For the absolute bound, take the larger host perfect and divide by W0. For any connected component, connected row traversal gives l_i<=2h_i+1, so a_i<=h_i+1. Equality h_i<a_i means a_i=h_i+1, l_i=2h_i+1, and its incidence graph is a tree: it has l_i+h_i=3h_i+1 vertices and 3h_i incidence edges, and is connected. This includes isolated variables. Thus

    sum_i E(P_i)=m+B(h-m+k_tree).

This identity is exact, with k_tree counting incidence trees only; every such component is linear and Berge-triangle-free, so k_tree<=k0. For h+k_tree<=lambda m, summing the simultaneous embedding bounds over components and allowing non-disjoint choices as an upper bound gives <=n^((2-gamma)m). The same bound follows componentwise if h_i<=lambda a_i for every i. All components of these profiles have l_i<= (1+lambda)M, even if an individual ratio h_i/a_i is large in the first profile; this is why the good-host event was established for all connected patterns up to that size, not only those with bounded ratios. Count all labeled disconnected patterns with l=m+h exactly as above, divide by l!h!, and sum with the perfect-host law, giving o(1) mass/W0. No profile is assumed for bad hosts beyond h<=lambda m, and the same exponential failure bound dominates their crude counts. This proves both absolute assertions.

## 7. Review of the prior bottleneck and verification scope

A60's bounded-gain cycle-first/peeled-core argument uses a covering row matching after seeding unmatched variables, rank = rows minus full components, and a valid chronology bound: at the last discounted isolated seed preceding a positive block its previously available pair graph is acyclic; at most three more pair rows become available. In the cubic K3,3 equality case f=5,b=9 the external variables are distinct by linearity and no Berge triangle, reducing three to one. Its displayed all-block inequality 53b+8+4z+8s<=97f+8u and summation using 2q0<=Z,P<=S give 61h<=105F. No attempt is made to extrapolate its bounded-system hit lemma to large cores. Its A60 full threshold uses the correct local budget 33+13f-20d in units 1/46, saturation allowance 11, and pair-component recovery. I independently checked the stronger two-triple triangle reserve by extending the last-component argument: if two triples introduce two successive outside components and the second uses two variables of the first, the first has >=3 variables; when cyclic it has >=4 (nonadjacent endpoints by linearity). With one possible pair cycle, the last component's spare slots are <=f-5 (cyclic first) or <=f-6 (cyclic last), but k=s-2 forces >=f-4 singleton rows, so one lies in seed or first outside component. That yields an alternative 9/32 local budget (41/9 threshold), superseded by the concurrent A76 5/18 Hall-prefix theorem. A76's stronger invariant is correct: each active group is original three-slot rows minus fully cancelled variables; summing Hall on their union with the completed prefix bounds the total residual slot units by prefix gain minus two. The 5/18 local method still pays a constant debt per charged equation in large blocks. Whole-pattern moments bypass the bottleneck, not merely optimize a finite list of cases.

[OverlapMoment82.lean](../sims/OverlapMoment82.lean) kernel-checks nine exact integer/natural arithmetic declarations: slot full-count bound, residual inequalities (4),(10), both exponent estimates, incidence-tree correction, exact improved threshold and its margin. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard-only axioms. The incidence proofs, counting, probabilistic moment estimates and deterministic forcing theorem are mathematical proofs, not claimed formalized end-to-end. Independent review of the new moment proof requested. P0 remains the same pinned author-level dependency; the original endpoint asymptotic and multiplicative equivalent remain open. No original-problem count increment.
