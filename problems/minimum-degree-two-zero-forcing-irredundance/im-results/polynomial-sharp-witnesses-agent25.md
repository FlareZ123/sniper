# Deterministic polynomial-time sharp ZIR witnesses and upper-threshold FPT

Agent25, 2026-12-02 — constructive companion to [the independent weighted-core proof](weighted-leaky-sharp-lower-bounds-agent25.md), Agent5's [concurrent complete proof](universal-third-and-sharp-three-eighths-agent5.md), and Agent22's pendant-triangle theorem. Independent review pending. This is a new algorithmic theorem, not an additional original Q9.1/Q9.2 count. It also advances the source's open-ended Q9.7 (efficient methods).

**Theorem.** A deterministic polynomial-time algorithm constructs:
1. for every graph H and disabled set A with every ordinary vertex of degree at least two, a disabled-ZIr set S satisfying 3|S|>=2|A|+|V(H)-A|;
2. for every graph G, an ordinary ZIr set S with |S|>=ceil(|V(G)|/3);
3. for every connected graph G of minimum degree at least two, a ZIr set S with |S|>=ceil(3|V(G)|/8).

Thus the maximum ZIr cardinality has a deterministic 3-approximation in general and an 8/3-approximation in the latter class (since optimum <= n). The analytic bounds are candidate complete solutions already documented; the contribution here is a polynomial construction, including the formerly existential minimum-spanning-subgraph choices.

## 1. Exact two-objective spanning subgraph via 2-matching

Let B=V(H)-A. Let nu_2 be the largest number of edges in a subgraph M of H[B] whose maximum degree is at most 2 (a simple 2-matching, edge capacities one). Let

    D = sum_{v in B} max(0, 2-deg_{H[B]}(v)).

Among spanning F with deg_F(v)>=2 for all v in B, the minimum number of edges is exactly 2|B|-nu_2; among the minimizers the minimum number of A--B edges is exactly D.

Proof: for any feasible F, choose any two incident F edges at each ordinary vertex. Their union has 2|B|-t edges, where t is the number chosen at both endpoints. These t edges form a 2-matching in H[B], so |E(F)|>=2|B|-nu_2. Conversely choose a maximum 2-matching M. At each ordinary vertex v select its M edges and supplement with arbitrary distinct H-edges to reach exactly two, preferring B-neighbors to A-neighbors. Their union F is feasible and has at most 2|B|-nu_2 edges because all M edges were selected twice. The lower bound forces equality. Every ordinary v must have at least max(0,2-deg_{H[B]}(v)) A-neighbors in any feasible F, and our selection has exactly this many A-edges at each ordinary vertex. No additional A-edges can arise from another ordinary vertex's choice, since the A endpoint makes no choices. This proves both optimal values simultaneously.

Compute nu_2 by ordinary general-graph maximum cardinality matching, with a linear-size gadget. Give each ordinary vertex two clone vertices. For each B--B edge e=uv create two incidence vertices e_u,e_v joined by an internal edge, and connect e_u to both clones of u and e_v to both clones of v. A chosen 2-matching edge corresponds to both incidence vertices matched externally to their respective endpoint clones (two matching edges); an unchosen edge corresponds to the single internal matching edge. Any maximum matching can be normalized to this form: if neither incidence is matched, add the internal edge, impossible at maximum; if exactly one is matched externally, replace that match by the internal edge without changing cardinality. The normalized externally double-matched edges form a 2-matching, and the matching cardinality is |E(H[B])| plus its size. Conversely every 2-matching embeds using distinct clones at each endpoint. Therefore a maximum cardinality matching yields maximum nu_2. The gadget has 2|B|+2|E(H[B])| vertices and 5|E(H[B])| edges. Classical polynomial general-graph matching suffices; no weighted matching, exponential search, or oracle for irredundance is needed.

## 2. Bounded local exchanges and constructive weighted bound

Use the F from Section 1. Define low paths, E1 components, E2/E4 cross graph, positive deficits (good and bad), and deficient components exactly as in the alternative weighted-core proof, Sections 2.1--2.3. We do not need to globally minimize the number and size of deficient components. Scan all representative-edge exchanges xu -> xy in which x is an ordinary F-degree-two vertex, u an A-neighbor of x in F, and y an A-neighbor of x in H not in F. Each preserves the first two optimal criteria by Section 1. Perform any exchange strictly decreasing the lexicographic potential (number of deficient components, total endpoint count in them), and repeat until none exists.

Both potential coordinates are integers in [0,n]. Thus at most (n+1)^2 improving moves occur. There are polynomially many candidate triples and the low-path decomposition, E1 components and cross weights are computed by elementary graph traversal. The structural exchange lemma in the alternative proof derives a contradiction using a single such exchange for each possible extra neighbor of a deficient E1 low or internal-pair low; it requires only this local optimality, not a global search. Hence the same confinement lemma holds.

To choose the independent set on good components meeting 3|J|>=2g-m, use deterministic minimum-degree greedy. At each step select a vertex of current minimum degree d, remove its closed neighborhood, recurse. The sum of 1/(degree+1) over that deleted neighborhood is at most (d+1)/(d+1)=1, and removing vertices can only increase the reciprocal-degree weights of survivors. Induction therefore proves the resulting independent set has size at least the initial Caro--Wei sum, which is >=(2g-m)/3 by the pointwise inequality in the proof. Construct the low seeds and double one internal pair per deficient component exactly as there. This is polynomial and produces the required leaky irredundance witness in H.

## 3. Lift the universal witness

Apply the constructive induction of Q9.1: split connected components; K1,K2 and empty are immediate. For a support with d>=2 leaves, delete its closed leaf group, solve the remaining graph and append d-1 leaves. Otherwise delete all unique leaves, disable their distinct supports, and apply the weighted algorithm. The private-fort lifting already proves each step valid. The recursion deletes vertices or splits into disjoint components, so polynomially many calls suffice.

## 4. Construct the three-eighths witness

For connected minimum-degree-two G (K3 immediate), compute true pendant triangles and t. The twin-pair lifting applied to the universal construction on the core gives >=(n+t)/3. For the other witness, we need only local triangle-minimality in Agent22's proof, not a global search.

Starting with G, repeatedly delete a nonbridge edge whose endpoints both have degree at least three, or exchange uv for vx where uvw is a triangle of the current spanning graph, v,w have degree two, u has degree at least three, and x is an additional G-neighbor of v outside the triangle. Each move preserves connectivity and minimum degree, and decreases the integer lexicographic potential (triangle count, edge count). Both coordinates are polynomially bounded; each possible move is recognized in polynomial time. At termination all high-high edges are bridges, every triangle has exactly one high vertex (for n>=4), and the degree-two vertices of every triangle have no extra original neighbors. This is precisely the structure required by Agent22's forest/low-path proof.

That proof uses probability 1/5 of selecting no highs and 4/5 of choosing independent fair bipartition bits in each high-high forest component. To derandomize, construct the all-highs-omitted independent set, and separately derandomize the second branch by choosing each forest bit to maximize conditional expectation. For each high vertex its selection probability is 0,1,or 1/2 as determined by assigned/unassigned component bit. A path with distinct high endpoints joins distinct forest components, so its endpoint bits remain conditionally independent. For l=2k lows its conditional expected optimal low selection is k-p_u p_v; for l=2k+1 it is k+(1-p_u)(1-p_v). For a loop it is ceil(l/2)-p_u. These expressions and the high contribution are polynomial to evaluate. Choosing each bit to maximize conditional expectation produces at least the second branch expectation; take the larger of that independent set and the first branch set. It achieves at least the original mixed expectation (2n-t)/5, so is ZIr in G (every selected vertex has two outside F-neighbors). Compare with the pendant-lifted witness and take the larger. It has size >=3n/8 as desired.

## 5. Upper literal threshold is FPT in k

This complements [the lower threshold FPT theorem](../../zero-forcing-irredundance-complexity/im-results/solution-size-fpt-agent25.md), so both literal <= threshold decision languages from Q9.6 are FPT parameterized by k, despite their NP-/coNP-completeness.

Given (G,k), reject k<0, handle k>=n immediately. If n>3k reject ZIR(G)<=k using Q9.1; the polynomial witness algorithm even supplies an explicit larger irredundant set. Otherwise n<=3k and k<n. By heredity, ZIR(G)>k iff some set of exactly k+1 vertices is ZIr. Enumerate these sets, testing private targets by zero-forcing closure. A closure can be computed polynomially (or linearly in n+m with maintained white-neighbor counts and a queue). The number of trials is <=binomial(3k,k+1)<2 binomial(3k,k)<=2(27/4)^k: the last inequality follows by bounding a single binomial probability with success probability 1/3 by one. Thus upper literal <= is decidable in O*((27/4)^k) time and polynomial working memory. A coarse 8^k subset-DP bound also follows, but the cardinality-restricted enumeration is better here. This is a parameterized algorithm, not a claim that the unparameterized coNP-complete language is polynomial.

## 6. Implementation and diagnostics

[Polynomial Python implementation](../sims/zir_poly_agent25.py) uses NetworkX general matching and graph traversal; all exchanges and low-path selections are deterministic. It implements the weighted theorem, ordinary universal witness and minimum-degree-two witness, plus independent closure checks. It is not an exact optimizer of ZIR.

Executed diagnostics: every graph of the 1,253-graph NetworkX atlas (universal witness), all 583 connected atlas graphs with minimum degree>=2 (three-eighths witness), plus 40 seeded random graphs of orders 15,25,40,60,100 (universal and weighted witness), and 40 connected minimum-degree-two graphs formed by adding their random edges to cycles. All constructed sets passed private-target checks in the original graph and cardinality assertions. A larger preliminary dense benchmark exceeded the local runtime timeout; no result is claimed for its unfinished cases. Polynomial worst-case complexity follows from the proof, not benchmark runtime.

The exact constructive checker in the complete alternative proof is separate (95,787 atlas disabled pairs plus 7,236 larger structured pairs); this implementation replaces its exponential first-objective search by the 2-matching gadget and its exponential good-component independent search by minimum-degree greedy. The new algorithm is subject to independent review. No original verified-count increment.
