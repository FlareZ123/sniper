# Strong arboricity: sharp prescribed-part refinement, exact rank three, and paving extremals

Director, 7 December 2026. Author-level companion to A61's complete simple-matroid theorem, not an additional original-problem count. The source is Bartnicki–Czerwiński–Grytczuk–Miechowicz, [Strong Arboricity of Graphs](https://doi.org/10.1007/s00373-025-02934-5), final paragraph of §3. The version of record explicitly asks about arbitrary matroids; literal parallel pairs refute that reading, while the natural finite simple interpretation has A61's affirmative bound. Both are interpretations of one original. Independent persistent A/B review still required.

Let k=arb(M), the minimum number of independent sets partitioning a finite matroid M. Strong colors are precisely independent flats, as in [A61's manuscript](../proof.md). This family is hereditary: if F is an independent flat and S⊆F, then cl(S)⊆F and independence forces cl(S)=S. Throughout the new positive results M is simple.

## 1. Sharpness of the fixed-part argument over the rationals

A61 proves that every prescribed k-part independent partition can be refined using at most 2k−1 shades per part. **That per-part bound is exactly sharp for every k≥1, even over Q, even when the prescribed partition consists entirely of bases.** This does not claim that the global bound k(2k−1) is sharp.

Set b=2k−1 and index standard unit vectors e_i by i∈Z/b. Take the vector matroid on the b unit vectors and all binom(b,2) pair sums e_i+e_j, i≠j (one per unordered pair). All are nonzero and no two are proportional. The unit vectors form a basis B. For each d=1,...,k−1 the b vectors e_i+e_(i+d), i∈Z/b, form another basis. Indeed the unordered pairs are uniquely partitioned by cyclic difference up to sign, since b is odd; and a relation in the d-th set has coefficients a_i satisfying a_i+a_(i−d)=0. Following any cycle of translation by d, whose length divides odd b, gives a_i=−a_i, hence a_i=0. Thus the ground set is the disjoint union of k bases, has kb elements and rank b, so its ordinary arboricity is exactly k. (For k=1 the pair-sum family is empty.)

For distinct i,j the circuit {e_i,e_j,e_i+e_j} has deleted circuit {e_i,e_j}. Any strong refinement of the prescribed partition must therefore give all b elements of B different shades. This is the required sharpness. It also shows why the graphic complete-graph star argument would be insufficient: removing a star from K_(2k) leaves K_(2k−1), which cannot be covered by k−1 forests.

### Exact support-system realization

A broader useful converse to A61's rank-sparsity constraint holds. Fix a finite basis index set V and a finite indexed multihypergraph (S_j)_(j∈J) on V, all supports of size at least two. There is a simple Q-representable matroid on V⊔J, with V a basis and a prescribed partition into k independent parts including V, realizing exactly these fundamental supports, if and only if

    |A| ≤ (k−1) |union_(j∈A) S_j|     for every A⊆J.

Necessity is A61's rank argument. For sufficiency, Hall on k−1 copies of each vertex chooses a representative (v_j,c_j) with v_j∈S_j and c_j∈{1,...,k−1}, all pairs distinct. Form vectors w_j=∑_(v∈S_j) t_(j,v)e_v with independent indeterminates. In each class c, the square minor on columns j and rows v_j has the representative monomial ∏_j t_(j,v_j) with coefficient ±1, and no other permutation gives that monomial. It is a nonzero polynomial. Require all t nonzero, and for each pair of equal supports S_j=S_l choose two different vertices u,v in that support and require t_(j,u)t_(l,v)−t_(j,v)t_(l,u)≠0. These finitely many nonzero polynomial conditions can simultaneously be met by rational choices: their product is a nonzero polynomial over the infinite field Q (induction on the number of variables proves existence of a nonzero evaluation). Then each class of w_j is independent, no pair is parallel, and each fundamental circuit at w_j has precisely support S_j plus w_j by its unique nonzero coordinate expansion. No other external elements exist. This realizes repetitions too. If k=1 the inequality requires J empty.

Consequently any universal improvement that only weakly colors these support hypergraphs for an arbitrary *fixed* independent partition would have to improve an already sharp general hypergraph problem. Improving the global quadratic bound needs freedom to change the partition or to share shades across parts.

## 2. Exact rank-three extremal function

For every k≥1, let f_3(k) be the maximum strong arboricity of a finite simple rank-three matroid of ordinary arboricity k. Then

    f_3(1)=1,   f_3(2)=4,   f_3(k)=3k for k≥3.

For comparison rank two has maximum 2k for k≥2, attained by U_(2,2k), and rank one simple has only k=1.

### Upper bound and construction for k≥3

The density of the whole ground set gives n≤3k, so singleton colors prove the upper bound. Construct a rank-three linear space on three disjoint groups A,B,C of size k: each group is a line, and for a,b∈Z/k include the triple {A_a,B_b,C_(a+b)}. Every pair of points is on exactly one line, because the group lines handle within-group pairs and the equation c=a+b uniquely handles every cross-group pair. Distinct lines meet in at most one point. All lines have at least three points for k≥3.

Define bases as the noncollinear triples. This gives a simple rank-three matroid: each pair extends to a noncollinear triple, and for bases X,Y and x∈X\Y, failure of all exchanges would put all of Y on the unique line through X\{x}, a contradiction. Noncollinear triples exist by taking two points in A and one in B. Rank-two subsets lie on a line, hence have at most k points; rank-one subsets have size at most one; rank-three subsets have at most 3k. Edmonds' matroid partition criterion |T|≤k rank(T) for every subset T therefore gives ordinary arboricity at most k, and n=3k forces equality. Every pair extends to a 3-circuit (a third point on its line), so every strong color class is a singleton. This proves equality for all k≥3, without an existence theorem for designs.

### The boundary k=2

Here n≤6 and every line has at most four points by the density criterion. If n≤4, singleton colors suffice. Call a pair ordinary if its line has exactly two points. It is an independent flat and can share one color.

For n=5 at least one ordinary pair exists. Otherwise take a line L of at least three points and a point p outside L (rank three). For every x∈L, the line through p,x has a third point outside L and distinct from p. These third points must be distinct, since two such lines through p cannot meet again without coinciding. Hence n≥2|L|+1≥7, contradiction. One ordinary pair and three singleton colors suffice.

For n=6 the graph H of ordinary pairs has a matching of size at least two. Here is a purely analytic proof. At an isolated vertex x of H, the other five points partition into line groups of size 2 or 3 (the line contains x and at most three others), so there is a unique 4-point line L through x and a 3-point line containing x and the two points outside L. Two 4-point lines on six points cannot be distinct, since their intersection has size at most one. Moreover at most one vertex on L can be isolated: the two points outside L lie on a unique line, which can meet L in at most one point. Thus H has at most one isolated vertex. If H has no two disjoint edges, its nonempty edge set is either a star or a triangle: choose two incident edges, and any edge missing the common center must be their other endpoints, forcing the triangle. A triangle leaves three isolated vertices. A star must have at least four leaves. With four leaves the center has exactly one nonordinary neighbor, impossible because a nonordinary line contributes at least two neighbors. With five leaves the center is on no nonordinary line; each leaf's four other leaves must be partitioned into two groups of size two (a 5-point line is forbidden). The ten pairs among the five leaves would then be partitioned into triples of pairs, impossible modulo three. This proves the matching claim. Two disjoint ordinary pairs plus the remaining two singleton colors give ζ≤4.

The matroid U_(2,4)⊕U_(1,1) has rank three, arb=2 and ζ≥4 since its four collinear points are pairwise forbidden to share a color. The upper bound is attained. If k=1, the whole ground set is independent and hence a flat, so ζ=1.

## 3. Sharp paving-matroid bound, infinitely often at every fixed rank

For a finite simple paving matroid of rank r≥3 on n points (every circuit has size at least r),

    ζ ≤ ceil(n/(r−2)) ≤ ceil(kr/(r−2)).

Indeed every set of size at most r−2 is an independent flat: dependence requires a circuit of size at most r−2, and a point in its closure but outside it requires a circuit of size at most r−1, both impossible. Partition arbitrarily into chunks of capacity r−2. The second inequality follows from n≤kr.

For every fixed r≥3 there are infinitely many k for which the second bound is attained, in fact for all sufficiently large n=kr with n≡r mod r!. Use a Steiner system S(r−1,r,n), whose existence for all sufficiently large admissible n is Keevash's [existence of designs theorem](https://arxiv.org/abs/1401.3665) (Theorem 1.4 and its complete-hypergraph consequence). The required divisibility conditions are (r−i) divides binom(n−i,r−1−i) for 0≤i≤r−2. They hold when n≡r mod r!: the numerator products in the binomial formula are congruent modulo (r−i)!, and after division by (r−1−i)! we obtain the same residue as binom(r−i,r−1−i)=r−i modulo r−i. These n are multiples of r and grow unboundedly.

Declare all r-subsets except the Steiner blocks to be bases. Distinct blocks intersect in at most r−2 points. If a basis exchange has at least two possible incoming elements, at most one candidate exchange can be a block, since the candidate sets share r−1 points; if there is only one possible incoming element the result is the second basis. Thus basis exchange holds, giving a matroid of rank r. Every (r−1)-subset extends to a basis (choose the extra point outside its unique block, possible since n>r); hence this is simple paving. Every (r−1)-subset has its unique Steiner block as its rank-(r−1) closure: its last point lies in the closure, while any other extra point produces a basis. Consequently rank-(r−1) subsets have size at most r. Rank s≤r−2 subsets have at most s points (otherwise they contain a dependent set of size ≤r−1), while rank-r subsets have size at most n=kr. For k≥2 all these sizes are ≤k times the respective rank, so Edmonds gives arb=k.

No independent flat has size r−1 or greater, since every (r−1)-subset is not closed and independent-flatness is hereditary. Therefore each strong color class has size ≤r−2, proving ζ=ceil(n/(r−2))=ceil(kr/(r−2)). This construction uses the established design theorem and does not claim novelty for the Steiner sparse-paving construction itself. For rank three the elementary Latin-square construction above covers every k≥3, not merely an arithmetic progression.

## 4. Formal and priority status

[Lean file](../sims/RankPavingDirector.lean) checks the finite rank-three boundary independently of the analytic matching proof: enumerate every 3- or 4-point block on five or six vertices, represented by its pair mask; recursively include or exclude each block, accepting inclusion iff no pair is shared. Every rank-three line family with maximum line size four corresponds to such a packing of its nonordinary lines. Uncovered pairs are precisely ordinary. There are exactly 31 accepted families for n=5 and 346 for n=6 (counting distinct inclusion branches, even if unions coincide). The kernel verifies at least one ordinary pair in every five-point case and two disjoint ordinary pairs in every six-point case; it also proves general recursive inclusion completeness and the scalar odd-cancellation and subtraction steps. Seven printed axiom reports, Lean 4.36.0-rc2 Std, all subsets of propext, Classical.choice, Quot.sound; no sorryAx, native_decide or external oracle. The general matroid/design arguments and the correspondence of matroid line families to masks are analytic, not end-to-end formalized.

Scoped searches on 7 December 2026 for strong arboricity of matroids, independent-flat partitions, and paving matroids returned the original final question and related ordinary matroid colorings (not the same condition). No prior direct statements of the sharp fixed-part or rank-three formulas were located in this bounded search. Keevash and Edmonds are explicit established dependencies. These are author-level companion results pending independent mathematical and wider priority review. The unrestricted simple-matroid asymptotic remains between Ω(k log k) and O(k²); no new distinct original counted. The correct next global direction is to change the independent partition, share palettes across parts, or exploit special structure beyond the arbitrary support-system sparsity.
