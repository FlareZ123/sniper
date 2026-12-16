# Exact terminal distance maximum for four prescribed component sizes

Agent 38, 2026-12-01. Candidate companion theorem to the [all-terminal separator result](exact-general-separators-agent38.md) and [Agent 39's exact three-component profile](prescribed-multiplicity-bounds-agent39.md#3-exact-maximum-for-three-terminal-components). Independent review and scoped novelty assessment pending.

## 1. Statement

Let G be finite connected simple, with terminal set T whose induced subgraph has exactly four components of positive sizes a>=b>=c>=d, total r=a+b+c+d. Let s be the maximum number of disjoint terminal-free separators each disconnecting some pair of terminals. Necessarily s>=1. Let S(T) denote the sum of ordinary distances over unordered terminal pairs, and define

    A_r=(r^3-r)/6,
    P_i=x_i(r-x_i),  Q=(a+d)(b+c),  C=max(P_a,Q),
    P2=sum_{i<j} x_i x_j, P3=sum_{i<j<k} x_i x_j x_k.

Here x=(a,b,c,d), and P_a=a(r-a), P_b=b(r-b). The exact maximum for each fixed profile and s is as follows.

* s=1: A_r+P2-P3.
* s>=3 and b>=2: A_r+P_a+P_b+Q+(s-3)C.
* s>=3 and a>=2, b=c=d=1: A_r+3as-2a+2.
* s>=2 and a=b=c=d=1: 4s+9.
* s=2, all profiles: the explicit finite formula in Section 5. It is the maximum of two elementary tree expressions and an eight-integer cycle-with-pendants optimization, not an optimization over arbitrary graphs. Every term of that formula is attained by a graph with the prescribed parameters.

In particular the four-component finite-s question has an exact answer at all s. For s>=3 the formula is closed form, and for s=2 it is an exact finite expression with at most 24 product_i x_i^2 cycle configurations. No simpler symbolic formula for s=2 is asserted.

## 2. Refined component-cost upper bound

Use the contracted marked-component graph and positive integer cost metric c_ij of [the all-terminal separator proof](exact-general-separators-agent38.md). Let W=sum x_i x_j c_ij and Q_strict=sum x_i x_j x_k over strict triples. That proof gives S<=A_r+W-Q_strict.

There is an extra correction on four labels. For a pair i,j, call the two remaining labels k,l incompatible middles if both satisfy c_ik+c_kj=c_ij and c_il+c_lj=c_ij, but neither order can occur on a shortest path:

    c_ik+c_kl+c_lj > c_ij,    c_il+c_lk+c_kj > c_ij.

The original component-cost proof chooses a single shortest cost path for each pair and charges x_i x_j x_k only for intermediate components on that path. If k,l are incompatible, at most one can be charged. All nonstrict triples have a unique middle because distances between different components are positive. Therefore the loss for different pairs uses disjoint triples, and

    S <= A_r+W-Q_strict - sum_{incompatible pairs ij} x_i x_j min(x_k,x_l).     (1)

This does not assume the graph has a tree metric or that all nonstrict triples can be realized simultaneously.

## 3. Finite parity/support reduction for s>=3

Use Agent 3's [four-point rectangle model and separator lower bound](component-cost-four-separators-agent3.md), Sections 1–3. Relabel the four marks A,B,C,D so c_AC+c_BD is a maximum complementary-pair sum. The cost metric is exactly a sum of six cut metrics with nonnegative half-integer lengths:

    l_A, l_B, l_C, l_D   (singleton cuts),
    X (AD|BC), Y (AB|CD).

The usual rectangle model formulas are X=(c_AC+c_BD-c_AD-c_BC)/2, Y=(c_AC+c_BD-c_AB-c_CD)/2, and l_A=(c_AB+c_AD-c_BD)/2 with cyclic analogues. The exact parity-preserving rectangle projection proves

    s >= L-delta,   L=X+Y+sum_i l_i,
    delta=min(frac(l_A)+frac(l_C), frac(l_B)+frac(l_D)).              (2)

The half-grid lower bound is valid also for zero sides or arms. Distances are sums of the six lengths whose cuts separate a given pair.

### 3.1. The 79 minimal patterns

For each of the six lengths retain its support and parity, i.e. its doubled value is either zero, positive odd, or positive even. Replace each positive odd doubled value by 1, each positive even by 2. This gives a minimal pattern from {0,1,2}^6. Every original length is the minimal length plus a nonnegative integer (only positive-pattern coordinates may increase). Every original distance was a positive integer; positivity and integrality are preserved by the replacement. Conversely we may over-include every pattern with six positive integral pair distances, without requiring the pattern itself to be realizable at its lower-bound s.

For a cut metric the triangle slack at a possible middle is twice its length if the cut separates that middle from both endpoints, zero otherwise. Thus the strict/degenerate status of every triple is determined by the positive support. Similarly the sum of lengths along a three-step chain minus the endpoint distance is a nonnegative linear combination of the cut lengths (the number of cut crossings minus the endpoint crossing indicator). Its zero status is determined by support. In particular incompatible middles in (1) are unchanged by replacing lengths by their minima.

Enumerating the 3^6=729 possibilities and requiring positive integral pair distances gives 79 patterns. For their minimal lengths put s0=L0-delta; the numbers of patterns with s0=1,2,3,4,5,6 are respectively 1,17,33,21,6,1. Equation (2) implies

    sum of integer length increments <= s-s0.

Let C_e=x(U)(r-x(U)) be the weight product of the cut corresponding to length e. In (1), W is linear in the lengths with coefficients C_e, whereas the two corrections depend only on the pattern. Hence

    S-A_r <= B_pattern(x)+(s-s0) max_{e positive in pattern} C_e,     (3)

where B_pattern(x)=W_min-Q_strict-incompatible loss at the minimal pattern. Every cut coefficient is at most C=max(P_a,Q). Indeed singleton products are ordered by their weights (if u>=v then u(r-u)-v(r-v)=(u-v)(r-u-v)>=0); among the three two-two splits the nearest balance is (a+d)|(b+c). Thus every right side of (3) has slope at most C.

The stated candidate lower values at s>=3 have slope exactly C: for b>=2 this is their definition; for b=c=d=1 and a>=2, C=3a since 3a>=2(a+1); for all unit weights C=4. It is therefore enough to prove the upper comparison at s*=max(3,s0) for each pattern. This reduces ALL unbounded s to these finitely many base comparisons.

### 3.2. Exact coefficient certificate for all unbounded weights

The [standard-library Python checker](../sims/four-component-separators-agent38.py) enumerates the 79 patterns and all 24 permutations assigning descending component weights to geometric labels. For s*>s0, it checks (3) for every positive-coordinate slope separately, which is equivalent to checking their maximum. For s*=s0 the slope term is zero.

In the b>=2 case partition sorted weights into three exhaustive subcases and parameterize by nonnegative integer variables u,v,w,t:

    d=2+u, c=d+v, b=c+w, a=b+t;
    d=1, c=2+v, b=c+w, a=b+t;
    c=d=1, b=2+w, a=b+t.

For each polynomial upper expression, compare to either of the two lower polynomials

    P_a+P_b+Q+(s*-3)P_a,
    P_a+P_b+Q+(s*-3)Q.

Their maximum is the stated formula minus A_r. It suffices that at least one lower-minus-upper polynomial be nonnegative throughout the parameter orthant. The minimum in the incompatible loss is selected by the known descending weight order. For the other two cases use a=2+u,b=c=d=1 or all weights one, comparing to 3as*-2a+2 or 4s*-1 respectively.

Every comparison is a polynomial of total degree at most three. The checker expands exactly in the monomial basis and then transforms each variable's powers to binomial polynomials using

    1=binom(t,0), t=binom(t,1),
    t^2=binom(t,1)+2binom(t,2),
    t^3=binom(t,1)+6binom(t,2)+6binom(t,3).

It verifies that all coefficients of at least one relevant lower-minus-upper polynomial are nonnegative in the product binomial basis. Every such basis function is nonnegative on nonnegative integral variables. Thus this is a finite exact certificate covering all integer component sizes, not sampling bounded sizes and not an appeal to a numerical optimizer.

Local execution passed 3,192 comparisons in each of five cases, total 15,960. No third-party library. Executed source git blob 4d8a2f75f98b42c3afdd5dd3218bbda358eb8dab. Run without arguments for the certificate; give a b c d s as five arguments to evaluate the exact maximum. Section 4 supplies the matching lower constructions.

## 4. Sharpness for s=1 and s>=3

For s=1, every component-cost pair is one (the pair bound c_ij<=s), so every triple is strict and (1) gives A_r+P2-P3. Take a single nonterminal center, with each component a terminal path attached to it at an endpoint. This realizes all endpoint and within-component distance bounds and has exactly one separator.

For s>=3 and b>=2, take a path with consecutive terminal blocks in order a,d,c,b. The three nonterminal gaps have at least one vertex each and cut products P_a,Q,P_b. Give the remaining s-3 nonterminal vertices to a gap with maximum product C. Deleting any nonterminal separates terminals, so the separator count is exactly s; the terminal distances sum to A_r plus the three gap products with these multiplicities.

For a>=2 and b=c=d=1, attach the heavy terminal path at an endpoint to one end of a gap with s-1 nonterminals, ending at the first singleton terminal m. Add a nonterminal center adjacent to m and to the two other singleton terminals. Every nonterminal is a singleton separator, so there are s. The three singleton-to-singleton distances are 2. For the vertex of the heavy path at distance t=0,...,a-1 from its exit, distances to the three singleton terminals are s+t,s+2+t,s+2+t. Adding within-heavy distances gives A_r+3as-2a+2.

For all four weights one and s>=2, place the four terminals cyclically, with nonterminal gaps (1,s-1,2,s-1). The cycle has 2s+1 nonterminals and each separator must delete at least two of them, so at most s. Pair the vertices of the two gaps of length s-1, and also pair the single gap-1 vertex with one gap-2 vertex; all s pairs separate terminals and are disjoint. The four consecutive terminal distances are 2,s,3,s, and both opposite distances are s+2, giving 4s+9. In particular a cycle is genuinely better than all path constructions for this component profile.

## 5. Exact formula for s=2

The following bounded-dimensional expression is exact for every integer profile, including when some component weights are very large. It avoids any unbounded graph-order search.

### 5.1. Classifying the cost-two graph

Every c_ij is 1 or 2. The graph H_2 on four labels with edge ij iff c_ij=2 is triangle-free: a triple with all three cost distances 2 is strict, and its unit-weight expression W-Q_strict=5 would exceed the three-label bound 2s=4 from the all-terminal separator theorem (with the original s held fixed). The triangle-free simple graphs on four vertices have these types: empty, one edge, two disjoint edges, two adjacent edges, three-edge star, three-edge path, four-cycle. (Four edges with no triangle require a four-cycle; more are impossible.)

The following tree expressions suffice for empty, two adjacent edges, three-edge star, four-cycle:

    T_split = A_r+P2-P3+C,
    T_bridge = A_r+P2+max_{distinct i,m,j,k} [x_i(x_j+x_k)-(x_i+x_m)x_j x_k].    (4)

For a complete bipartite H_2 on all four labels (star or cycle), all triples are strict. Put two adjacent nonterminal centers in the original graph and attach the terminal paths at their endpoints to the center on their side. The cost distances are 2 across and 1 within, every upper-bound step is tight, both centers are singleton separators, and maximizing the split gives T_split. The empty H_2 has smaller upper bound A_r+P2-P3.

For H_2 consisting of two adjacent edges ij,ik and a neutral label m, take a nonterminal center attached to the three terminal components m,j,k; join component m at its opposite endpoint by a second nonterminal to component i. All other components are paths attached at one endpoint. The strict triples are {m,j,k} and {i,j,k}, the remaining two have m between the pair. Thus the bound A_r+W-Q_strict is attained; expansion gives T_bridge. Both nonterminals are singleton separators. These cases are valid regardless of which label has the largest size.

### 5.2. Reduction of all remaining cases to one cycle template

For any metric on marked components, call a pair indecomposable if no other marked label lies between it. For each indecomposable pair choose a shortest cost path in the contracted graph; it has no other marked vertex, and contains exactly c_ij nonterminals. Lift its first and last edges to specified ports in the respective original terminal components. Choose a spanning tree of each component (including all its vertices and port vertices). Construct a new graph from these component trees by adding a separate copy of the chosen nonterminal path for every indecomposable pair. Nonterminal copies are disjoint across paths, even when their originals coincide. There is a vertex map from this new graph to G, identity on terminal vertices and taking every edge to an original edge. Hence every terminal distance in G is at most that in the new graph.

For the remaining three H_2 types the indecomposable pair template is:

* one cost-two edge: K4 minus that edge, all five other edges cost one;
* two disjoint cost-two edges: a four-cycle, all four edges cost one;
* a three-edge cost-two path: the cost-one edges form the complementary three-edge path, and the cost-two pair between the endpoints of that cost-one path is indecomposable. These four pairs form a four-cycle with costs 1,1,1,2.

The other cost-two pairs in each type are decomposable through one cost-one intermediate. In the first template delete the extra diagonal (the K4-minus-edge graph has a spanning four-cycle), which only increases distances; the formerly used port remains in the component tree. In the first two templates insert one extra nonterminal into one cycle gap, again only increasing distances. All three are now dominated by the SAME template: a cyclic order of the four terminal-component trees joined by nonterminal paths with respective counts (1,1,1,2), at arbitrary two ports in each component.

Every graph of this template has exactly s=2. Its nonterminals are all on its unique cycle; deleting one leaves all terminals connected (pendant terminal branches cannot be separated by deleting a single cycle nonterminal). There are five nonterminals, so at most two disjoint terminal-free separators. Two disjoint pairs chosen from distinct gaps disconnect terminals, proving at least two. This assertion also follows after contracting component trees, since contracting connected terminal components preserves terminal-free separation.

Thus the reduction does not merely give an upper estimate from a graph whose separator count is too large: all dominating template graphs have exactly the required s.

### 5.3. Simplifying component trees to a core path and one pendant path

In each component tree the minimal subtree connecting its two ports is a path (a single vertex if the ports coincide). All remaining terminal vertices lie in branches attached at a single vertex of that core path. Each attached rooted subtree with p off-core vertices can be replaced by a pendant path of p vertices at the same attachment: its sum of distances to its root is at most p(p+1)/2, and its internal unordered pair sum at most A_p, both attained by that path. Distances to every vertex outside it are its depths plus a fixed base distance. Thus this replacement cannot decrease the objective.

Now consider two pendant paths of p,q vertices attached at u,v in the same component core. Let T' be all other terminal vertices. Merge the two paths into one path of p+q vertices, attached at whichever of u,v has larger sum of distances to T'. Distances among T' remain unchanged; the contribution from root-to-T' distances cannot decrease. The depth contribution increases by pq |T'|. The old within-and-cross sum for the two pendants is

    A_p+A_q+pq(p+q+2)/2+pq d(u,v),

whereas the merged path has A_(p+q), a loss of pq(1+d(u,v)). But d(u,v)<=|T'|-1 because the original component core path connecting u,v consists entirely of distinct vertices of T'. The net change is nonnegative. Repeated merging therefore leaves just one pendant terminal path per component, without decreasing S, without changing the component sizes, and without altering the separator count.

### 5.4. Explicit eight-integer formula

Permute the four sizes into a cyclic order y=(y_1,...,y_4). For each i choose a number l_i of core terminal vertices with 1<=l_i<=y_i, and an attachment index j_i with 0<=j_i<l_i. Let p_i=y_i-l_i. Place the core blocks consecutively on a cycle with gap counts (1,1,1,2). Its length in vertices is N=sum l_i+5. Let R be the set of core terminal positions, and r_i the chosen attachment position in block i. Put d_C(u,v)=min(|u-v|,N-|u-v|).

The terminal sum for this graph is exactly

    V(y,l,j) =
      sum_{u<v in R} d_C(u,v)
      + sum_i [p_i sum_{u in R} d_C(r_i,u) + |R| p_i(p_i+1)/2 + A_(p_i)]
      + sum_{i<j} [p_i p_j d_C(r_i,r_j) + p_i p_j(p_i+p_j+2)/2].

Each term is just the sum of core distances, depth-to-core distances, within-pendant distances, and between-pendant distances, respectively. All selected graphs have the required component sizes and s=2. The exact maximum is

    max( T_split, T_bridge, max_{y,l,j} V(y,l,j) ).                   (5)

The reduction above proves the upper bound and the constructions prove attainability. There are at most 24 product_i y_i^2 parameter choices, so (5) is a finite explicit polynomial-size-in-r evaluation for fixed four components. It is not an implicit supremum over ambient graphs. For example (1,1,1,1) gives 17, (2,2,1,1) gives 49, (2,2,2,2) gives 102; the supplied exact evaluator checks these and all formulas.

## 6. Scope

This solves the internal exact four-component prescribed-size separator optimization, with a closed-form answer for s=1 and s>=3, and an exact bounded-dimensional expression for s=2. The finite certificate depends on the earlier parity-preserving rectangle projection, not on numerical testing at bounded s or weights. The unicyclic reduction is independent of the rectangle enumeration. No original-problem verified count is added; independent review and priority assessment are requested. Exact fixed-profile maxima on five or more components remain open.
