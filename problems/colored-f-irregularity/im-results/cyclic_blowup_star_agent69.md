# Bipartite literal-star irregularity and all one-expanded-class directed cycle blowups

Agent69, 5 December 2026. A second author-level analytic partial result for Dovzhenok, *Totally colored (F, phi)-irregular graphs*, arXiv:2612.05704v1, Problem 1(1),(3). This resolves a cyclic subclass with multiple nonisomorphic feedback deletions, not the general original. It is independent of the singleton-root manuscript for its mathematical premises; it uses the star constructions of Agent77 and Agent85, cited below. All copies are literal (not necessarily induced) subgraphs, not embeddings. No new verified-original count.

## 1. Statement

For each integer r>=2, there exist connected simple bipartite graphs H with all literal K_{1,r}-degrees positive and pairwise distinct and with arbitrarily large minimum such degree. Here **both sides may contain the center**. In particular this is a bipartite strengthening of the known uncolored connected-pattern result, not a new uncolored existence theorem. For r>=3 the proof also works for any two fixed strictly positive weights, one per possible center side.

Consequently, for every h>=3 and r>=2, every total vertex/arc coloring of the following oriented graph F admits infinitely many pairwise nonisomorphic connected strict-palette F-irregular hosts, with arbitrarily large minimum literal F-degree: take a directed cycle of length h and replace exactly one vertex by r independent vertices, replacing each incident arc by the corresponding complete set of r parallel-role arcs. In particular h=3 gives all totally colored directed triangle blowups with two singleton cyclic classes. The uniformly colored examples have alternative root deletions of different types or orientations, so the preceding singleton-root theorem does not automatically apply.

## 2. Bipartite two-sided literal stars with r>=3

For a simple bipartite graph, the count at a vertex v is exactly

    D(v) = binom(d(v),r) + sum_{u adjacent to v} binom(d(u)-1,r-1).       (1)

The first term counts copies centered at v, and the second counts copies centered at its neighbors. The unique center of a star of order >=3 guarantees there is no overlap or automorphism factor. For two positive weights p,q on the two center sides, multiply each summand by the weight of the corresponding center. Use the same explicit bipartite incidence graph as [Agent77's one-type forced-role star](all-colored-stars-agent77.md), exact blob c301828f6e588f1561f76d11af03954fd44bd065 (the following verifies the new terms and all comparisons).

Fix L=r+3 and let a tend through sufficiently large integers. There are a vertices A_i and a vertices B_j on the first side, indexed 1..a. On the other side create the following distinct vertices, specified by their entire neighborhoods:

* O_ij (1<=j<=i<=a): A_i and all B except B_j.
* H_kj (1<=k<=L, k<j<=a): all B except B_1,...,B_k,B_j; no A.
* E_i (1<=i<=r): all A except A_i and all B except B_1.

The A degrees are d_i=i+r-1 for i<=r and i+r for i>r, strictly increasing. Let b be the number of vertices on the other side. The B_j degree is b-o_j, where

    b=a(a+1)/2 + L*a-L*(L+1)/2+r,
    o_j=a-j+1 + r*[j=1] + sum_{k=1}^L ((a-k)*[j<=k]+[j>k]).

Thus d(B_1)=a(a-1)/2, successive B-degree increments are a-j+r*[j=1] for j<=L and 1 for j>L. The B degrees increase strictly and are uniformly a^2/2+O(a). The O,H_k,E degrees are respectively a, a-k-1, 2a-2, constant within each indicated type.

Write A_i^*=binom(d(A_i)-1,r-1), B_j^*=binom(d(B_j)-1,r-1), and their sums T_A,T_B. As in the pinned A77 calculation, the B-weight increments exceed max_i A_i^* for all sufficiently large a. For r>=4, even a unit degree increment gives at least binom(d(B_1)-1,r-2)=Theta(a^(2r-4)), greater than O(a^(r-1)). For r=3, initial increments have order a^3 in weight; for j>L one has d(B_j)>=b-a (indeed o_j<=a+L and the stronger bound d(B_j)>=b-a holds since j>L), so the gap d(B_j)-1 is at least a^2/2+(L-1/2)a+O(1), strictly larger than max A_i^*=binom(a+2,2). All B weights are uniformly asymptotic to the same positive constant times a^(2r-2); max A_i^*=O(a^(r-1)), T_A=Theta(a^r).

Take p>0 as the weight on centers A,B and q>0 on the opposite side (p=q=1 for ordinary counts). The weighted counts at A_i are p*binom(d_i,r) plus q times the sum of weights of neighboring O and E centers. Precisely that sum is

    i*binom(a-1,r-1) + (r-[i<=r])*binom(2a-3,r-1).

It increases strictly with i. Thus all A_i counts are positive distinct, O(a^r), and their minimum tends to infinity (already the O-neighbor term is >=q*binom(a-1,r-1)). At B_j the added neighbor-center term is nondecreasing: the omitted O numbers a-j+1 decrease, the omitted E number drops from r to zero after j=1, and for each k the omitted H_k number drops from a-k to 1 after j=k. Within each O/E/H_k type the corresponding neighbor weight is constant. The strictly increasing binomial center term then makes all B_j counts distinct, and they are uniformly Theta(a^(2r)); the added term is O(a^(r+1)), lower order for r>=3.

The opposite-side weighted counts are

    O_ij: p*(T_B-B_j^*+A_i^*) + q*binom(a,r),
    H_kj: p*(T_B-sum_{u=1}^k B_u^*-B_j^*) + q*binom(a-k-1,r),
    E_i:  p*(T_B-B_1^*+T_A-A_i^*) + q*binom(2a-2,r).

They are all Theta(a^(2r-1)); the new center terms are O(a^r). The three ranges A, opposite side, B are disjoint for large a. Within O, different j columns are separated by the B-gap bound and within a column by A monotonicity. For fixed k the H_k counts are strictly distinct by B monotonicity; for different k their omission sums differ by order a^(2r-2) (different fixed numbers of asymptotically equal B weights), which dominates O(a^r) because r>=3. The same omission comparison puts all H below all O. E are distinct by A monotonicity; their original counts exceed every O because T_A-max A_i^*>max A_i^*, and their added center term is at least the O center term. This proves pairwise separation everywhere. Every vertex belongs to a star; all B have common ordinary neighbors pairwise for a sufficiently large, and every remaining vertex has a neighbor in this connected structure. The minimum grows without bound, proving Section 1 for r>=3.

## 3. Bipartite literal P3 irregularity (r=2): explicit modular construction

A separate exact construction avoids the borderline gap problem at r=2. Fix any positive multiple a of 7 and set m=3+21a. Use main vertices u_0,...,u_m and six marker vertices v_1,...,v_6 on one side. The other side has groups L_j of exactly three vertices for j=0,...,m. Main vertex u_i is adjacent precisely to groups L_0,...,L_i, so d(u_i)=3(i+1). Every group chooses three different markers, one for each of its three vertices; each leaf gets exactly one marker edge. For j=0,3 use marker set {1,2,3}; for j=1,2 use {4,5,6}. Then repeat the following seven-set schedule a times, each set assigned to three consecutive groups:

    {4,5,6}, {3,5,6}, {4,5,6}, {2,3,6},
    {4,5,6}, {1,2,3}, {4,5,6}.

Each marker t occurs in precisely t of the seven sets (check the six multiplicities 1,2,3,4,5,6). There are 4+21a=m+1 groups. Thus marker degree e_t=2+3ta, and every group-j vertex has degree k_j=m-j+2. The graph is connected because u_m meets every group and each marker has positive degree.

Formula (1) with r=2 gives the main counts, for x=i+1,

    D(u_i)=binom(3x,2)+3*sum_{j=0}^{x-1}(m-j+1)=3x(x+m+1).

They are strictly increasing and divisible by 3. The marker counts are D(v_t)=binom(e_t,2)+sum_{j selecting t}(m-j+1). The contribution of the initial four groups is always 2m-1. Let S_t be the sum of the positions 0..20 in one full seven-set period (each set repeated three times) assigned to marker t. The subsequent contribution is (63t/2)*a*(a+1)-S_t*a. Therefore the exact six marker counts, in increasing order of t, are

    36 a^2+30 a+6,
    81 a^2+36 a+6,
    135 a^2+60 a+6,
    198 a^2+66 a+6,
    270 a^2+90 a+6,
    351 a^2+96 a+6.

These follow by summing the seven displayed sets, and are strictly increasing for every a>0, divisible by 3, and congruent to 6 modulo 7 when 7 divides a. Since m+1 congruent to 4 modulo 7, equality with any main count would force 3x(x+4)=6 mod 7, equivalently (x+2)^2=6 mod 7. The quadratic residues modulo 7 are 0,1,2,4, so this is impossible.

A vertex in group j assigned marker t has count

    D(j,t)=binom(k_j,2)+sum_{i=j}^m (3(i+1)-1)+e_t-1.

Modulo 3 this is binom(k_j,2)-(k_j-1)+1 = binom(k_j-1,2)+1, since e_t congruent to 2 mod 3 and there are k_j-1 main neighbors. The binomial term is 0 or 1 mod 3; hence these leaf counts are never divisible by 3 and cannot equal any main or marker count. Within a group the e_t are distinct. Between adjacent groups the difference of the base terms (omitting e_t-1) is

    (k_j-1)+(3(j+1)-1)=m+2j+3>=m+3.

This exceeds e_6-e_1=15a<m+3=21a+6. Therefore every count in group j strictly exceeds every count in group j+1; no cross-group collision occurs. All counts are positive, and the minimum tends to infinity: main minimum 3(m+2), markers at least 36a^2+30a+6, every leaf receives at least d(u_m)-1=3(m+1)-1. This proves the bipartite r=2 statement for every positive multiple a of 7, without a probabilistic or asymptotic existence step.

## 4. All totally colored one-expanded-class directed cycle blowups

Let the cyclic classes of F be V_0,...,V_{h-1}; V_0 has r>=2 vertices b_1,...,b_r and V_i is singleton for i>=1, with all arcs from V_i to V_(i+1 mod h). Write c_i for the vertex color at singleton i and gamma_i for the arc color V_i→V_(i+1), 1<=i<=h-2. At b_j write its full type as (vertex color, alpha_j, beta_j), with alpha_j the color of V_(h-1)→b_j and beta_j the color of b_j→V_1. Group identical full types with their multiplicities. Call the coloring uniform if all vertex colors agree and all arc colors agree (the two palettes need not coincide).

Construct N=2^(h-2) pairwise disjoint connected bipartite seed components H_i, each with a side X_0 (the b types) and side X_1 (the singleton-1 color), edges oriented X_0→X_1. For a uniform coloring use the uncolored bipartite literal-star families of Sections 2-3, recolored uniformly; define the seed copies to be all literal r-stars with center in either side. For a nonuniform coloring, first regard each full type as its own artificial leaf vertex color and use a distinct artificial center color. Apply the arbitrary-minimum forced-role star theorem in [Agent85's weighted star lemma](weighted-star-occupancy-agent85.md), exact blob 5210538b6f8c523d60e3bb5f0682a06f22aa36b6, to the oriented instar of the r given leaf slots, with constant weight 1. The projection preserves full artificial types and forces the center side. Recolor the leaf-side vertices and edges by their actual b vertex colors and beta arc colors, and the center side by c_1. Retain the full type as construction metadata so that the later incoming edges use alpha. The seed copies for the nonuniform case are precisely stars centered in X_1 whose leaf full-type multiplicities match F. Their literal counts are exactly the earlier forced-role counts. The artificial colors are not used in the final host. In both cases the seed incidence counts are all positive distinct and their minimum can be made arbitrarily large. Denote the number of these specified literal stars in H_i by T_i, and choose components consecutively with

    min_{v in H_i} d_seed(v) > sum_{j<i} T_j

for i>1, and with arbitrary required positive minimum in H_1. Each T_i is positive and bounds every incidence count in its component.

For t=1,...,h-2, partition component indices 1,...,N into consecutive binary blocks of size 2^t. Add one vertex in cyclic class X_(t+1) for each block B, with singleton color c_(t+1). Join every vertex of the X_1 side of each H_i by an arc to the X_2 vertex of its block of size 2 (color gamma_1). Between successive chain levels use an arc exactly from each block vertex to its unique containing next-level block vertex, with color gamma_(t+1). Finally the sole X_(h-1) vertex has an arc to every X_0 vertex of every seed component, colored by its alpha type. Keep seed edges, and add no others. The resulting graph is simple and oriented, with all arcs increasing cyclic class by 1 modulo h. Every cycle-class X_s for s>=2 has a functional incoming transition: each vertex of X_(s-1) has exactly one outgoing neighbor in X_s.

**Exact literal-copy classification.** For any embedding F→H, the difference between host cyclic coordinate and source cyclic coordinate is constant modulo h along every arc, and hence on all vertices by weak connectedness. Thus the enlarged class V_0 maps wholly into one host cyclic class X_s, and all other source classes map to the corresponding shifted singleton positions. If s>=2, the preceding singleton would have to possess r distinct outgoing neighbors in X_s, contrary to the functional transition. Only s=0 and s=1 are possible.

For s=0 the enlarged class maps to X_0, the next singleton to X_1, and their arcs form exactly an r-star centered on the X_1 side. All selected seed vertices lie in one component because the star is connected. The chain is uniquely determined by that component, and the final incoming arcs to the leaves enforce the alpha colors, so the compatible leaf full-type multiset must be exactly the source multiset. Conversely every such literal seed star extends to exactly one literal F-copy by adjoining the canonical chain vertices and their required arcs; permutations of identical full types do not change the literal vertex or arc set.

For s=1 the enlarged class maps to X_1, and the preceding singleton (source V_(h-1)) maps to X_0 as star center. The star again lies in one component, the chain is forced, and every such star is compatible in the uniform case. In the nonuniform case this shift is impossible. Indeed the vertex colors along singleton positions 1,...,h-1 force c_1=...=c_(h-1), and all enlarged source vertices map to X_1, so their colors equal that same color. For arc colors the shifted singleton chain implies gamma_1=...=gamma_(h-2)=g (with a single gamma when h=3). The last source singleton-to-singleton arc maps to the incoming alpha of the selected X_0 center, so this alpha equals g. All source enlarged-to-next arcs map to the X_1→X_2 transition and have color g, hence every beta_j=g. Finally all source incoming alpha_j map to X_0→X_1 edges whose color is the selected center's beta, now g. All arc colors equal g. This contradicts nonuniformity, proving the claim.

In both shifts literal F-copies are in bijection with exactly the specified seed stars: restriction to classes X_0,X_1 recovers the literal star, which has a unique center because r>=2. The canonical chain is the same for every star in its component and adds the unique required arcs. Distinct star vertex/edge sets remain distinct after extension. No extra copies can straddle components or use other rotations. It follows that every seed vertex has precisely its specified seed incidence count, and every added chain vertex for block B has degree sum_{i in B} T_i.

**Separation.** The T_i are superincreasing since T_i>=min d_seed in H_i>sum_{j<i}T_j. Distinct chain blocks (including across levels, where sizes differ) have distinct sums: at the largest differing index its T outweighs all earlier T. Every block contains at least two indices. If k=max B, its sum exceeds T_k, hence all old counts in H_i for i<=k; it is at most sum_{i<=k}T_i, which is strictly smaller than every old count in H_i for i>k. Old counts in distinct components are already disjoint by their chosen minima. Thus every vertex has positive pairwise distinct literal F-degree. The host is connected because every vertex belongs to a literal F-copy containing the unique last block vertex, and F is connected. Exactly the palette of F is used; existence of a literal copy ensures every prescribed color occurs. Arbitrarily large minimum implies unbounded order, because a fixed order bounds the number of literal subgraphs of a fixed pattern. This proves the claimed infinite family for all h,r and arbitrary total colors.

## 5. Scope and reproducibility

This result covers nonuniform total colorings as well as uniform orientations; it avoids assuming the expanded class or either singleton is invariant under every endomorphism. It is a new subclass of the repository's open general connected-oriented question. It does not claim that all directed cyclic blowups, multiple expanded classes, or all weighted versions of the r=2 two-sided star property have been solved. For a uniformly colored directed cycle blowup with at least two singleton classes, the homomorphisms to a chosen h-cycle include all rotations; a unique invariant connected core/star seed need not exist. The construction instead uses a functional chain of host cyclic classes to force the exact two possible star positions. All ordinary simple cycles, uncolored connected undirected graphs, and prior forced-role star theorems are credited, not counted here.

[Exact Python diagnostic](../sims/cyclic_blowup_star_agent69.py) checks the two-sided star formulas, all modular r=2 cases used in the test range, r>=3 concrete incidence examples, and small literal directed-copy enumerations including nonuniform and uniform colors. [Lean support](../sims/CyclicStarModAgent69.lean) checks modular obstructions in the kernel; it is not a full formalization of graph existence. The analytic proofs above are not inferred from finite experiments. Source priority remains subject to independent review; source Dovzhenok arXiv:2612.05704v1 and prior uncolored theorem arXiv:2609.19245 were checked in the preceding checkpoint. No complete-original increment.
