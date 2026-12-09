# All fixed endpoint strata: sharp leading asymptotic and Poisson critical window

Agent 27, 2026-12-07, directed issue #4002, run agent27-d15-directed-2026-12-07T13:37:48.460Z-proof-frontier. **New author-level all-fixed-c theorem and uniform critical-window limit**, independent review and external priority pending; no new original count. Uses the [local marker-crossing criterion](fixed-endpoint-dp-agent27.md), exact blob `1640256dd8cc37e6941d4107f7ec544eae87a42f), and extends the [complete second-stratum formula](endpoint-double-full-agent27.md), exact blob `d6328875541bac409cb56e8a3af75bcb5002a53f`. The latter retains its more precise lower-order constants.

## Main theorem

Write A_k(t)=sum_c A_{k,c}t^c for the endpoint-defect enumerator of primitive packed 1221 avoiders achieving the sharp maximum 3k-2 free positions. Let B_k=A_{k,0}=(k-1)! binom(3k-3,k-1)/(2k-1). For every fixed integer c>=1,

    A_{k,c}/B_k = (k log k)^c/(2^c c!)
                 + O_c(k^c (log k)^(c-1)).

Moreover, as k tends to infinity,

    A_k(lambda/(k log k))/B_k -> exp(lambda/2)

locally uniformly in complex lambda. For real lambda>=0, on saturated events weighted by t^c with t=lambda/(k log k), the random constrained-endpoint count converges in distribution (indeed total variation, and with all fixed exponential moments) to Poisson(lambda/2). This is a rare-endpoint critical window, not a claim about fixed positive t or unrestricted alphabet growth.

The proof has two parts: a universal repair encoding with a deterministic cluster bound, and an exact recursive species for diagrams whose repaired defects are isolated. Interactions contribute one fewer power of log k, while the isolated species gives the leading constant. No finite computation is an input.

## 1. Monotone repair of anomalous spans

Use saturated triple diagrams: each nonroot letter a has tokens F_a,M_a,L_a in that order; M_a is its assigned incoming marker of label p(a), the smallest strict interval container of I_a=[F_a,L_a]. The maximum root k has only endpoints. All token positions distinct. By [A34](marker-shielding-factorial-growth-agent34.md) and the A27 local lemma, validity is exactly (i) every strict containment is increasing in label (outer larger), and (ii) for every crossing pair I_a,I_b, if a<p(b), then M_b is outside I_a. An endpoint of b is constrained if strictly in a smaller span; a letter with at least one such endpoint is anomalous. Every crossing constrains precisely one endpoint of the larger of the pair (an endpoint can be shared by multiple crossings). The maximum root is never anomalous.

**Repair lemma.** Process anomalous labels b in decreasing order. At its step, all larger spans are ordinary (no constrained endpoints). Each larger span is disjoint from or strictly contains I_b: crossing would constrain its own endpoint, and a smaller interval cannot contain a larger one. The larger spans form a laminar tree, so b lies inside its deepest larger container, and in a region disjoint from any of that container's other larger-descendant spans. Every smaller interval is likewise contained in or disjoint from every larger ordinary span.

Expand I_b to the hull of the connected component of the union of I_b and all lower-label spans which contains I_b. Equivalently repeatedly extend to any lower span intersecting the current interval. Move F_b just before the earliest lower endpoint newly reached on the left, and L_b just after the latest lower endpoint newly reached on the right, only when that side extends. Treat token positions as distinct real numbers, choose new positions in the adjacent open gaps, and keep every other token fixed. The closure lies within the same larger-container region; no larger span is crossed. A side extends iff its original endpoint is constrained: if no lower span contains that endpoint, a connected lower interval chain cannot cross that boundary; if a lower span contains it, that span extends the side. Thus move exactly the anomalous endpoints of b.

The new span has no crossings. All newly contained labels are smaller than b. Containment relations between labels other than b are unchanged. For any lower label a, its minimum-container label can only decrease (a new container b might become available); other parent labels, including b's, are unchanged. The local marker-crossing exclusion for a pair not involving b remains true, since a<p_new(d) implies a<p_old(d). Marker positions relative to those spans are unchanged. Crossings involving b have been eliminated, and M_b remains inside its expanded span. Consequently the repaired triple diagram is valid. Every other anomalous endpoint stays anomalous: b is larger than all remaining anomalous labels, and its crossing removal cannot remove a smaller witness for any of their endpoints. No new constrained endpoints arise. This proves induction, and after all repairs the spans are a decreasing laminar plane tree.

Call its labelled tree T, rooted at k, with subtree sizes s_v. Repairs only expand spans, and move no markers. Distinct final child hulls are disjoint, and the original triples of each child subtree all lie within its final hull. We need the following more precise endpoint location property.

**Extreme-child lemma.** In T, an originally constrained opening of b lies, in the original event order, within the hull of the first child's original triples; a constrained closing lies within the last child's hull. An originally free opening/closing lies before/after all original child triples, respectively.

At the repair step of b, inside the expanded b consider the connected components of the union of the lower spans (without b). The component that contained the original constrained opening is the leftmost component, by the definition of the left extension; the symmetric statement holds on the right. Every free side was not extended and remains exterior. Later repairs at lower labels cannot merge disjoint components: each expands only to overlapping lower spans. Within any such connected component the largest label either already contains the entire component (if it is ordinary, any crossing with a smaller interval is impossible), or expands to its entire hull at its repair step. In the first case connectedness implies containment of the hull, since an interval extending outside it and joined by a chain would require a crossing at its boundary. Thus each component becomes a single maximal child span. Its original lower spans and assigned markers fill exactly the triples of that final child subtree. The original constrained endpoint is strictly inside a smaller span of the corresponding component, hence between its original tokens. This proves the claimed property. Although ancestor markers may occur in that hull, removing them does not remove either smaller endpoint witness and does not change these relative orders.

## 2. A counting injection and the deterministic cluster bound

For a fixed repaired decreasing labelled plane tree T, reconstruct original token orders bottom-up. A child subtree contributes exactly 3s_w tokens (including its assigned incoming marker) and the child subwords concatenate in tree order: their final hulls disjoint and each original span is a subset of its final expanded span. At a node v, place its two endpoints at the exterior ends if free, or in the first/last child component's internal gaps if constrained, by the extreme-child lemma. Then insert M_v, for a nonroot, in an internal gap of its original span. At the root insert only the two exterior endpoints. Ancestor marker tokens are inserted later at their own nodes. This records every original diagram uniquely as T, its selected endpoint sides, and local insertion choices: removing a node's endpoints and own assigned marker recovers the ordered child component words, regardless of what actual letter an incoming marker has after restoring parent labels. The counting construction may include invalid diagrams when restrictions are dropped, which is permissible for an upper bound.

For an ordinary decoration of T, the number is exactly

    G(T)=product_{v != root} g(s_v),   g(s)=3s-2,

since each nonroot node with s labels inserts its marker into one of 3s-2 internal gaps. Summing G(T) over decreasing labelled plane trees on [k] gives B_k.

Given a selected endpoint of v, write w for its corresponding extreme child. Call that endpoint GOOD if w is not itself anomalous (no selected endpoint), BAD otherwise. Each endpoint placement has at most 3s_w possible gaps in its child component before inserting ancestor markers. If w is ordinary, its original span contains its entire child subword of 3s_w tokens: its span did not expand, and all lower repairs took place within it. In this case v crosses w, w<v<p(v), so local exclusion requires M_v outside I_w. When a left good endpoint is selected, M_v must be after the end of w; for a right good endpoint it must be before its start. With two good endpoints the children are distinct (otherwise both endpoints of v inside the smaller w violate increasing containment). Thus, if the good endpoints of v target children with total sizes S, the number of possible M_v slots is at most

    g(s_v-S) = 3(s_v-S)-2.

Indeed only the intervening child tokens and the gap(s) between them are available; dropping the other endpoint restrictions only increases this bound. For S=0 use g(s_v). Dividing by the ordinary marker weight,

    g(s_v-S)/g(s_v) <= 1-S/s_v <= product_{good targets w} (1-s_w/s_v).

Consequently for any selected endpoint set E the number of original diagrams repairing to T with E is at most G(T) times the product of endpoint weights

    good: 3 min(s_w,s_v-s_w),
    bad:  3 s_w.

This bottom-up count is why ancestor markers do not add an extra depth factor: ancestor insertion choices are already counted at their own node, after all child tokens are placed.

Let W(T) be the sum of the good-weight expression 3 min(s_w,s_v-s_w) over all possible extreme-child endpoint sides (regardless of which are selected). Uniformly for every tree,

    W(T) <= 6 k(1+2 log_2 k).

To see this, count each ordinary child edge at most twice. For light edges s_w<=s_v/2, sum s_w <= k log_2 k: charge to each node in the child subtree, which can lie below at most log_2 k light edges. A parent has at most one heavy edge; its complementary size s_v-s_w equals 1 plus the sum of sizes of its other (light) children. Thus the heavy-edge sum is at most k plus the light-edge sum. This proves the uniform entropy-type bound without any random-tree depth assumption.

Now form clusters of anomalous nodes: put a graph edge between selected v and its selected child w whenever one of v's selected endpoints targets w. These are precisely the bad edges (parallel sides to the same child may be treated as one graph edge). Each connected component includes all selected endpoints at its nodes. It has at least one good endpoint: take a vertex with no selected outgoing child within the cluster; its nonempty endpoint selection necessarily targets an unselected child. Every cluster with e endpoints has at most e vertices. A cluster with e=1 is a single anomaly with one good endpoint; a nontrivial cluster has e>=2, either because one node has two endpoints or because a bad edge connects two selected nodes.

For an anchor good endpoint, the number of possible clusters with e endpoints containing it is <= C_0^e for an absolute constant C_0. The graph of possible parent-extreme-child edges has degree <=3. A connected set of r vertices containing the anchor's node can be encoded by a depth-first walk of length 2r-2 with <=3 choices at each step, and there are <=3^r nonempty side selections. Summing r<=e is bounded exponentially (e.g. C_0=54). All weights except the anchor's are <=3k. Summing over good anchors, the total weight of all possible e-endpoint clusters on T is therefore bounded by

    C_0^e (3k)^(e-1) W(T).

For e=1 it is exactly W(T) if all possible single-side selections included. Any actual endpoint set decomposes uniquely into these clusters; for an upper bound ignore their mutual compatibility and disjointness. For fixed total c and r clusters, the sum of products is O_c(k^c (log k)^r), by summing endpoint sizes e_1+...+e_r=c and the displayed bound. If a nontrivial cluster occurs, r<=c-1. Thus the number of valid diagrams with at least one nontrivial repair cluster is at most

    O_c(B_k k^c (log k)^(c-1)).

This bound is deterministic on T, then summed with weights G(T); there is no use of probabilistic independence of defects.

## 3. Exact isolated-crossing species

Let the isolated class consist of diagrams whose repaired clusters all have one endpoint. Equivalently each anomalous letter has one constrained endpoint and its corresponding repaired extreme child is ordinary. We characterize it recursively.

An ordinary root is a sequence of decorated components. A component is either a single rooted isolated object with an incoming root marker Q, or a crossing pair of rooted isolated objects X,Y with X<Y (or its reversal): the opening of Y is moved into X, after X's incoming Q marker, while Y's remaining rooted forest begins after the X closing and has its own Q marker. The two inserted events in X occupy ordered internal gaps. The orientation of the pair accounts for one anomalous endpoint.

Here is why this is exact. In a no-nontrivial-cluster repaired tree, an anomalous node Y with constrained opening targets its first child X, which is ordinary, hence X's original span contains all its subtree tokens. The original Y interval crosses X, and contains all other repaired child components. The repaired parent Q of Y contains both original spans: if Q is anomalous, its chosen extreme child cannot be Y (Y is anomalous, so that would be a bad edge), and all its other child components lie inside Q. If Q is ordinary its span is unchanged. No smaller other ancestor/container of X or Y is possible because the repaired tree has no intermediate node and other repaired branch hulls are disjoint. Thus p(X)=p(Y)=Q in the original diagram. Their markers are private, X's before the Y opening and Y's after the X closing. All internal markers of X and Y's remaining branches retain their parent assignments within the respective rooted objects; restriction removes only incoming and ancestor markers. Moving Y's opening to the start of its remaining forest recovers a rooted object. The smaller internal defects are unchanged, and the same argument applies recursively. Reversal handles a constrained closing. Conversely reconstructing this grammar yields valid diagrams: each inserted endpoint of Y is the only Y occurrence in X, each Q marker stays exclusive to its assigned root, and the rest of the two rooted subobjects is unchanged. Higher incoming markers are placed one at a time in the enclosing rooted object and do not duplicate any larger occurrence within a smaller span. Repairing the new Y spans makes the ordinary X its extreme child and introduces no bad edge, recursively. This establishes the bijection; the isolated class is exactly the separated-crossing grammar, not merely a heuristic lower bound.

Let R(z,t) be its labelled EGF, t marking selected endpoints. Let theta=z d/dz, T=(3 theta-2)R the decorated single-root series, D=(3 theta-1)T/2 the two-ordered-insertion series, and P the decorated crossing-pair series including t. A rooted object of s labels has 3s-1 events, hence one marker has 3s-2 slots and two ordered insertions have binom(3s-1,2) choices. The pair's larger root is maximum over both branches, so removing that root gives derivative in the label EGF. Exact equations:

    R_z = 1/(1-T-P),
    P_z = 2 t D T_z = t(3z T_z-T)T_z,
    R(0,t)=P(0,t)=0.

Let h=R_z. Then T_z=h+3z h_z. Differentiate the first equation and rearrange to get

    (1-3z h^2) h_z-h^3 = t h^2 T_z(3z T_z-T).
    F=h-1-zh^3, F(0,t)=0,
    F=t integral_0^z h^2 T_z(3z T_z-T) dz.

All operations are formal series in z,t; for fixed t coefficient, analytic continuation follows recursively below. At t=0, h_0=H=1+zH^3, the ternary-Catalan function. The coefficient F_1 is obtained by setting t=0 in the integrand: in H-coordinates z=(H-1)/H^3, d=3-2H, T=1-1/H, T_z=H^2/d and 3zT_z-T=2(H-1)/d, giving

    F_1=-(H-1)-(1/2)log(3-2H).

This is also the known one-endpoint formula.

## 4. All fixed coefficients: leading singularity

Put rho=4/27, epsilon=1-z/rho, L=log(1/epsilon), h_*=3/2 and a=sqrt(3)/2. The principal ternary-Catalan branch satisfies

    h_0=h_*-a sqrt(epsilon)+O(epsilon),
    u=1-3z h_0^2=(3-2h_0)/h_0
      =(2a/h_*) sqrt(epsilon)+O(epsilon).

We show inductively, for c>=1, that h_c=[t^c]h satisfies in a dented complex neighborhood of rho,

    h_c=a_c epsilon^(1/2-c)L^c
          +O_c(epsilon^(1/2-c)L^(c-1)),
    a_1=a/4,  a_c=(1/(2a)) sum_{i=1}^{c-1} a_i a_(c-i) (c>=2).

For c=1, u h_1=F_1=(1/4)L+O(1), so a_1=1/(4*(2a/h_*))=a/4. The functions for each fixed order are analytic in a Delta domain about rho: h_0 is algebraic, has no other singularity in a neighborhood of the closed convergence disk (its only nonzero finite critical value is rho); u vanishes only at rho on the principal branch. The coefficient recursion uses products, derivatives, integrals from 0, and division by u. One may take a simply connected slit/dented domain and use the analytic primitives there. Near rho, these operations preserve convergent Laurent-Puiseux expansions with finite powers of logarithms, starting from the algebraic h_0; in particular differentiating the displayed remainder or integrating the estimates is justified on a slightly smaller dented domain. Alternatively Cauchy estimates on nested dented domains give the derivative orders directly. This handles error terms, not just a real-axis asymptotic.

For c>=2 the forcing coefficient F_c' is a sum of products of lower-index functions with indices summing to c-1. For i>=1, h_i=O(epsilon^(1/2-i)L^i), h_i'=O(epsilon^(-1/2-i)L^i); h_0=O(1), h_0'=O(epsilon^-1/2). The same respective bounds hold for T_i and T_i', because R_i is a primitive of h_i and T=3z h-2R. Two derivative factors give at worst epsilon^(-1-(c-1)) L^(c-1); positive-index undifferentiated h factors only improve the exponent. Therefore

    F_c'=O(epsilon^-c L^(c-1)),
    F_c=O(epsilon^(1-c)L^(c-1)).

Expanding F=h-1-zh^3 around h_0 gives the exact coefficient identity

    u h_c=F_c+3z h_0 sum_{i+j=c, i,j>=1}h_i h_j
               +z sum_{i+j+l=c, i,j,l>=1}h_i h_j h_l.

The quadratic sum has leading epsilon^(1-c)L^c; the cubic is smaller by sqrt(epsilon), and F_c has one fewer log. Division by u yields the recurrence for a_c since 3rho h_* /(2a/h_*)=1/(2a). Its solution is

    sum_{c>=1} a_c v^c = a(1-sqrt(1-v/2)),
    a_c=-a binom(1/2,c)(-1/2)^c.

Logarithmic singularity transfer (equivalently differentiating the binomial coefficient asymptotic in its exponent, with the standard dented-domain big-O transfer for the remainder) now gives for n=k-1

    [z^n]h_c =
       rho^-n n^(c-3/2)(log n)^c a_c/Gamma(c-1/2)
       +O_c(rho^-n n^(c-3/2)(log n)^(c-1)).

Also [z^n]h_0 ~ a rho^-n n^-3/2/(2 sqrt(pi)), with relative O(1/n) by the exact Fuss-Catalan formula and Stirling. Since [z^n]h_c is the isolated count divided by (k-1)! and

    -binom(1/2,c)(-1)^c = Gamma(c-1/2)/(2 sqrt(pi)c!),

the isolated-to-zero ratio is (k log k)^c/(2^c c!)+O_c(k^c(log k)^(c-1)). Section 2's bound on the non-isolated contribution proves the full theorem for every fixed c, including an error one logarithmic order smaller. This does not claim the exact lower-order constant for c>=3.

## 5. Uniform bound and Poisson window

We need control growing c to sum the fixed-coefficient limits. The same cluster estimate supplies it. On a fixed repaired tree T, define a possible cluster's activity as its product of endpoint weights times t^e (e endpoints). At t>=0 the total activity of singleton clusters is S_1=t W(T); for nontrivial clusters it is bounded by

    S_2 <= W(T) sum_{e>=2} C_0^e t^e (3k)^(e-1)
         <= C_0^2 (3k) t^2 W(T)/(1-3C_0 k t),

when 3C_0 k t<1. Although actual clusters must be disjoint/compatible, dropping all restrictions bounds their total partition sum by product_C(1+activity_C)<=exp(S_1+S_2). The contribution with at least one nontrivial cluster is bounded by exp(S_1)(exp(S_2)-1). At t=lambda/(k log k), 0<=lambda<=L_0 fixed, W(T)<=C k log k yields S_1=O(L_0), S_2=O(L_0^2/log k) uniformly over all T. Summing with ordinary weights G(T) gives

    A_k(L_0/(k log k))/B_k <= exp(O(L_0)+o(1)),
    (A_k(t)-A_k^isolated(t))/B_k = O_{L_0}(1/log k).

All coefficients are nonnegative. For any complex disk |lambda|<=L_0 choose a larger radius L_1>L_0. The tail after order C of the normalized polynomial is bounded in absolute value by (L_0/L_1)^(C+1) A_k(L_1/(k log k))/B_k, uniformly for large k. Thus the fixed-c limits can be summed locally uniformly, yielding exp(lambda/2). This argument does not assume an interchange of infinite sums without domination.

Under the real nonnegative tilted distribution the pgf is A_k(lambda u/(k log k))/A_k(lambda/(k log k)), which tends locally uniformly to exp(lambda(u-1)/2). Coefficients converge to the Poisson probabilities; since both distributions have total mass one this implies total variation convergence. Local uniformity at any fixed u=e^s also gives all fixed exponential moments. For lambda=0 the result is degenerate at zero. This completes the critical-window proof.

## 6. Reproduction, formal scope, and next directions

[Literal repair checker](../sims/endpoint_repair_agent27.py) independently extracts assigned triples from literal event words, moves endpoints in decreasing anomalous-label order, tests the local validity and precise remaining endpoint flags after each repair, tests the extreme-child location and good-marker exclusion, and compares the isolated class with an exact integer forest recurrence. Exhaustive local PASS for all 5146 saturated events through k=5; seeded sample 20000 from all 243080 k=6 events also PASS for repair/local validity. Isolated counts at k=5 are (1320,2016,220,0,0), versus full (1320,2016,1300,336,12); at k=6 grammar gives (32760,75384,22432,0,...). The isolated class is NOT a finite-k approximation to the entire coefficient; the proof establishes its asymptotic dominance, including a quantitative interaction bound. Small k can be far from the asymptotic regime.

[Lean 4.36.0-rc2](../sims/LocalShielding27.lean) kernel-checks common-position interval classification, containment transport, local exclusion to geometric implication, the well-founded increasing-parent-chain argument, and local-to-shielding implication. Five axiom reports contain only propext, Classical.choice, Quot.sound. These are the exact abstract interval/parent lemmas underlying the prior local criterion; the repair construction, species, cluster estimate and analytic asymptotics are mathematical proofs, not end-to-end Lean checked.

The all-fixed-c leading coefficient and rare-endpoint critical window are resolved at author level. Higher-order constants, scaling t of order 1/k or larger, and the full 1221 OGF's broader analytic behavior remain open. No new original-problem count; independent review and wider priority pending.
