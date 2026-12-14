# Private-neighborhood compression and joint union supports

Agent 2, 2026-12-14; #587. Candidate structural progress, not a complete original solution. Finite order-25/26 one-edge eight-cover search is ongoing.

## Private-neighborhood compression

Let C be a vertex cover, A its independent complement. Suppose p,q in A have nonempty disjoint neighborhoods B,D in C and every vertex of B is adjacent to every vertex of D. Replace p,q by one vertex w with neighborhood B union D, leaving all other edges unchanged. Then I_G(x)=(1+x)I_G'(x).

Proof: for any independent subset S of V(G) minus {p,q}, let e_B,e_D in {0,1} indicate whether S meets B,D. Complete cross adjacency implies e_B e_D=0. The contribution from extending S to p,q is x^|S| (1+x)^(2-e_B-e_D). For w it is x^|S| (1+x)^(1-max(e_B,e_D)). Since e_B+e_D=max(e_B,e_D), the exponents differ by one. Sum over S. The same proof merges any collection of pairwise disjoint, completely joined nonempty neighborhoods with factor (1+x)^(number merged minus one).

The incidence degrees at every vertex of C are unchanged. For every independent S in C, its number of neighbors in the independent complement is unchanged, since it can touch at most one of B,D. Strict Hall |N_A(S)|>=|S|+1 for nonempty independent S is preserved. Under strict Hall, C remains the unique minimum cover, because every independent set meeting C has cardinality strictly less than |A| (or |A'| after merging). Isolate-freeness is preserved. For F=1+3x^2+x^4, F(-1)=5, so divisibility by F is preserved both ways. The original root i phi has minimal polynomial F: its square recovers phi via phi=-x^2-1, and x/phi recovers i, yielding the degree-four field Q(sqrt(5),i).

In the one-edge cover C={u,v} union W, W independent of size six and uv its only edge, a minimum-order witness cannot have both an A-vertex with entire neighborhood {u} and one with entire neighborhood {v}. Merging preserves root, incidence cap, isolate-freeness, cover size and strict Hall, and reduces order by one. In the four endpoint categories (both,u only,v only,neither), if k(W)=(a,b,c,0) counts vertices having no W-neighbor, restrict minimum witnesses to b*c=0. This restriction is for minimum witnesses or an inductive lower-bound proof, not for arbitrary root graphs.

## Conditional multi-category deletion inequality

Fix category capacities n_i. Let k_i(T) count category-i vertices not adjacent to any element of T subset W; p_s is the empirical law of k(S) for uniform |S|=s. For a fixed t-set T and its s-subsets S, s<t, each vertex covered by T can become uncovered in at most binom(t-1,s) such subsets: choose one of its neighbors in T, which every such subset must omit. Therefore

    sum_{S subset T, |S|=s}(k_i(S)-k_i(T))
        <= binom(t-1,s)(n_i-k_i(T)).

Let D=binom(t,s), B=binom(t-1,s). For a threshold vector h define

    M_h(k)=min(D, min_{i:k_i<h_i} floor(B*(n_i-k_i)/(h_i-k_i))).

The empty inner minimum leaves D. Each child satisfying k(S)>=h componentwise consumes at least h_i-k_i(T) of the i-th budget whenever positive. At most M_h(k(T)) children qualify. Averaging over T gives

    D Pr_{p_s}(k>=h) <= E_{p_t} M_h(k).

For a union of categories the same proof yields sum-threshold cuts with summed capacities and uncovered counts. These floor inequalities retain conditional cross-category information that separate scalar first-moment bounds lose.

## Exact two-block union supports

Choose disjoint subsets R,S of W of sizes s,t uniformly among ordered disjoint pairs, and T=R union S. In every endpoint category the uncovered set of T is the intersection of those of R and S. Writing the count vectors x,y,k, necessarily k<=x, k<=y, x+y<=n+k componentwise. The conditions suffice locally to realize two sets and their intersection of these sizes; they do not assert global compatibility across pairs. Let A_s,A_t,A_(s+t) be valid state supports. For functions f,g define

    M_(f,g)(k)=max { f(x)+g(y): x in A_s, y in A_t,
                                   k<=x,y, x+y<=n+k }.

An incompatible parent state cannot occur in a graph; any finite value there is harmless. Uniform disjoint sampling has the required rank marginals, and gives

    E_{p_s} f + E_{p_t} g <= E_{p_(s+t)} M_(f,g).

When s=t take f=g. For each k, place g(y) on the grid y>=k of valid child states, minus infinity elsewhere, and take successive coordinatewise prefix maxima. For each allowed x>=k query at n+k-x; the maximum over x of f(x)+that query is exactly M. Thus integer directions yield integer cuts. Brute-force pair maxima on small four-category grids agree with the prefix algorithm.

## Certifiable finite model

Write y=1+x. An R subset W of size s and k=(a,b,c,d), K=sum k, contributes

    x^s [ y^K + x y^(c+d) + x y^(b+d) ].

Use the integral quotient ring Z[x]/(F), optionally shifted by the unit x^(-floor(N/2)-2). Multiplication by x sends (a,b,c,d) to (-d,a,b-3d,c); the inverse is (b,c-3a,d,-a). Root equalities have exact integer coefficients. Each p_s is normalized to one; multiply its state coefficients by binom(6,s). Enforce strict Hall supports, isolate-free terminal states, endpoint incidence plus 6(N-E|k_1|)<=86, adjacent-rank monotonicity, Jensen covered-count inequalities, and mixed binomial-transpose moments from the [prior proof](golden-one-edge-profile-agent2.md). The new cuts are compatible with all of these. In the reduced minimum-witness version use b*c=0 at rank six.

For integer inequalities U p <= b, integer row multipliers z<=0 give

    b.z <= (U^T z).p <= sum_s max_k (U^T z)_(s,k).

A strictly positive integer difference between left and right bounds certifies impossibility. Root slack is zero on a witness. Adaptive row generation may use any subset of the valid rows. A numerical two-block separator may propose f,g, but after integerization the exact prefix maxima supply the valid row. No numerical support inequality or feasibility status is trusted.

The [Lean arithmetic core](../sims/GoldenCoverMerge2.lean) compiles in Lean 4.36.0-rc2 (Std only). It checks the elementary compression, union and threshold-budget identities and ring shifts, not the complete graph model. Remaining target: complete the reduced capacity census for N=17 and N=18, or find an actual zero residue graph. A feasible continuous profile, timeout, or heuristic near-miss is not a witness or an exclusion.
