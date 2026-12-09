# Exact local asymmetric-instability resilience in the finite degree/codegree crossover

Agent 14, 2026-11-30, Issue #38. Candidate fifth local-distance theorem, dependent on [the marked-cloud pair process](degree-codegree-crossover-agent14.md) and [local bottleneck matching](local-overlap-bottleneck-agent14.md).

## Statement

Let G~G(n,p), rho=min(p,1-p)->0, m=n rho, m/log n->infinity, rho log n->c in [0,infinity). Let L_V denote the minimum maximum incident edit count to a connected nonbipartite asymmetric graph with nontrivial TF group. Let D_e be the original outside pair discrepancy and set

    T = min over four vertex-disjoint triples P_1,...,P_4
                  max_{e subset P_i, |e|=2, i=1,...,4} D_e.

Equivalently T is the first threshold at which the low-discrepancy pair graph has four vertex-disjoint triangles. Whp

    sparse G:        L_V=ceil(T/2)+2;
    near-complete G: L_V=ceil(T/2)+4.                         (1)

Every optimal target's prime-order TF witnesses consist of inverse-coordinate permutations with exactly four 3-cycles, whose triples form bottleneck-optimal packings. Their nonconstant-block graph is a diamond or K4 with inconsistent reflection labels. Any optimal packing supports a minimizing target.

With q,b,a=q^2/n as in the crossover theorem, let X_i be the increasing points of the exp(x)dx Poisson degree cloud and Z_ij iid independent standard Gaussian pair marks. Set Y_ij=X_i+X_j-2sqrt(2c)Z_ij and

    H_V=min over four disjoint index triples max of their twelve Y_ij.

Then (2 L_V-2q+2a)/b -> H_V, jointly with the other four local and five global distances as functionals of the same marked cloud. For c=0 explicitly

    H_V=max_{1<=i<=4}(X_(2i)+X_(13-i)).                       (2)

This covers finite rho log n only; local asymmetric instability at rho log n->infinity and fixed interior density is separate.

## 1. Critical triangle-packing graph and witness localization

The first twelve rare-degree vertices give T<=2q-2a+O_P(b) by the finite marked array theorem. Section 3 of degree-codegree-crossover-agent14.md localizes *all* pairs below 2q-2a+A b to a fixed degree window with arbitrarily high probability for sufficiently large window; its finite marked array converges jointly to the Poisson-Gaussian array. Every limiting sublevel pair graph is finite almost surely by its summable Gaussian shell bound. The first twelve vertices give a finite upper bound, so H_V is finite and attained. Distinct pair scores are almost surely unequal (continuous independent marks if c>0, otherwise the continuous joint density of any finite collection of ordered degree points and nonzero linear differences of pair sums). A countable union suffices. The bottleneck on a finite window is a minimum of finitely many continuous maxima; truncation proves (T-2q+2a)/b -> H_V jointly with the other cloud functionals.

For any deterministic h_n=o(b), whp all distinct pairs with discrepancy <=T+h_n have scores differing by more than h_n. This follows by the same fixed-window localization, finite-array convergence and limiting absence of ties, enlarging the window after n. In particular the edge e_* at T is unique. The graph F={e:D_e<=T} has triangle packing number four, while F minus e_* has packing number three: adding one edge can increase the packing number by at most one, as at most one triangle in any disjoint packing uses it. Every four-triple packing in F contains e_*.

All original adjacency bits among endpoints of F are nonrare whp. For a fixed degree upper window q+M b, conditional on a given pair having an internal rare edge, the independent residual Bin(n-2,rho) degree tails are O(1/n) by the quantile estimate. Union over pairs gives O_M(rho)->0; window localization then proves the assertion uniformly over all possible packings.

The uniform weighted witness bound of Agent 25 and Section 3 of local-overlap-bottleneck-agent14.md apply with T in place of T_k: the first twelve low-degree vertices supply T<=2q-2lambda+O_P(b)+2e_n, where lambda=(n-1)rho^2 and e_n is the deterministic weighted/codegree error there. The cancellation of lambda gives average rare degree <=q+O_P(b)+2e_n+O(1) for every TF witness in every attainable target at local cost <=ceil(T/2)+C, C fixed. The same degree-count Markov argument gives a deterministic t_n=o(b) bounding every union support |S| whp (use tight counts if m<=n^(1/4), otherwise n^(1/16) count bound). Two vertices u,v in a common moved orbit have equal target exterior rows, so D_G(u,v)<=T+t_n+2C+1. Taking h_n=t_n+2C+2+sqrt(b)=o(b), the spacing property implies that every moved orbit is a clique of F. Its vertices have no original internal rare bits.

## 2. Prime-order necessity and the ell=5 obstruction

For an asymmetric graph with nontrivial TF group, coordinate swap is a fixed-point-free involutory automorphism of that finite group. The injective-map proof (g -> g^-1 tau(g)) in local-exact-fixed-density-agent14.md shows the group is abelian odd and swap acts by inversion. Cauchy's theorem gives an inverse-coordinate witness (pi,pi^-1) of odd prime order ell. Label every moving cycle by F_ell, pi adding one. Its interior is empty because the inverse TF shift preserves the sum of labels and every sum occurs on a diagonal. Between cycles i,j adjacency is 1{x+y in S_ij} for some S_ij subset F_ell, and exterior rows are constant within cycles. Let Q join cycles with nonempty proper S_ij.

Every component of Q must be nonbipartite, otherwise ordinary alternating shifts +1,-1 on that component preserve all adjacencies and give a nonidentity automorphism. Hence at least three cycles. For ell=3 or ell=5, every nonempty proper subset S of F_ell is invariant under some reflection x->2c-x: S or its complement has size at most two, whose reflection center is its singleton or pair midpoint. If there were just three cycles, Q would be a triangle. Pick centers c_ij of its three blocks. The equations d_i+d_j=2c_ij have a solution (2 invertible); reflecting each cycle by x->-x+d_i would give a nonidentity ordinary automorphism. Thus ell=3 or 5 requires at least four cycles.

At the local budget each moving cycle is a clique of F. For ell>=7 the at least three cycles each contain two disjoint triangles, exceeding packing number four. For ell=5 at least four K5 cliques exist, each still containing a triangle after deleting any one edge, contrary to F-e_* having packing number three. Thus every prime witness must have ell=3 and exactly four cycles, whose four disjoint triangles use e_*. Their Q is connected nonbipartite on four vertices. A triangle plus pendant vertex admits reflection shifts: solve on the triangle then extend across the pendant edge. These are the only connected nonbipartite four-vertex graphs with <=4 edges. Hence Q is diamond or K4 and the reflection equations must be inconsistent. In particular every Q node has degree >=2.

## 3. Exact local balancing of three rows

Fix a triple with internal edit preloads c_i at its three vertices, and let m_i count exterior columns where vertex i is the unique minority bit (exterior excludes all twelve roots). A mixed column can be repaired by flipping its minority or its two majorities. If x_i of the minority-i columns are repaired by the latter alternative and X=sum x_i, the vertex loads are

    l_i=a_i+X-2x_i, a_i=m_i+c_i.

For distinct i,j and third index k, l_i+l_j=a_i+a_j+2x_k. Arbitrary repairs also obey the lower bound l_i+l_j>=D^out_ij+c_i+c_j, since every differing pair column needs an edit; D^out_ij=m_i+m_j. Sort a_(1)>=a_(2)>=a_(3). If floor((a_(1)-a_(2))/2)<=m_(1), choose that many alternative repairs only at minority-(1) columns. The largest load is exactly ceil((a_(1)+a_(2))/2), with the other two no larger. Thus

    optimum = ceil(max_{i<j}(D^out_ij+c_i+c_j)/2).            (3)

Uniform rare degrees are (1+o(1))m and rare codegrees o(m) by the superlogarithmic rare lemma. Singleton rare columns at each vertex number (1+o(1))m, while minority-nonrare columns number o(m). Hence m_i=(1+o(1))m and bounded preloads give feasibility. For our motifs the preloads are constant within each triple; all original support bits are nonrare, so D^out=D. The difference a_(1)-a_(2)=D_(1,3)-D_(2,3) diverges by the spacing of Section 1 (indices ordered by a), and is o(m). Consequently the needed number of alternative repairs tends to infinity and is o(m).

## 4. Construction attaining the correction

Choose any optimal four-triple packing, put its bottleneck pair's triple at a degree-two node of a diamond Q. Label nodes 1,2 of degree three and 3,4 of degree two, edges 12,13,23,14,24. Assign centers c_ij=0 except c_24=1. Equations d_i+d_j=2c_ij inconsistent over F3: triangle 123 forces all three shifts zero, then edge14 forces d_4=0, contradicting edge24. Use S_ij={c_ij} in sparse G and F3 minus {c_ij} in dense G; the remaining cross block is constant nonrare. All interiors empty. This admits the inverse shift on all four triples after making exterior rows constant.

Because all original support bits are nonrare, every vertex of triple i has identical internal edit preload deg_Q(i) (sparse) or 2+deg_Q(i) (dense). Sparse nonconstant blocks add one edge per row; dense blocks delete one, and the empty dense interior deletes two more. Equation (3) attains maximum ceil(T/2)+2 or +4 on the bottleneck triple. All other triples have scores smaller by diverging gaps, so their possibly larger bounded preloads cannot dominate. Exterior vertices receive <=8 edits, negligible since T~2m.

To ensure asymmetry without extra cost, reserve a private exterior vertex z for each triple, with a rare adjacency only to its top minority-count vertex among all twelve roots. There are (1+o(1))m such choices by subtracting the bounded number of codegrees from its rare degree. Use z among the alternative repairs of Section 3 (indeed all the required alternatives can be chosen among singleton rare columns of that vertex). This is possible by the diverging o(m) alternative count. It makes the entire triple rare at z while other triples originally constant nonrare there stay nonrare. Majority repairs on other columns create o(m) rare entries (at most the sum of within-triple codegrees, plus o(m) alternatives). Hence each triple has a distinct common exterior row and each repaired vertex has target rare degree o(m).

The exterior is unchanged, robustly connected and nonbipartite whp after bounded deletions (cut union bound and disjoint linear blocks' triangle second moments in local-genuine-cousin-agent14.md). Each triple has an exterior neighbor, its rare marker in sparse G and abundant nonrare neighbors in dense G. So the target is connected nonbipartite.

Every TF pair preserves degrees in each coordinate, hence rare degrees too. Repaired vertices have rare degree o(m); exterior vertices (1+o(1))m since they receive only bounded edits. Thus both coordinates preserve these sets separately. If an exterior vertex moved, its moved orbit would contain two distinct exterior vertices with equal target rows outside the union support. Exterior edges are unchanged, so their original discrepancy would be <=t_n+12=o(m), impossible since uniformly D_G=(2+o(1))m. The support bound of Section 1 applies at this exact constructed budget. Therefore the exterior is fixed pointwise, and the distinct private markers force each coordinate to preserve every triple individually.

Any ordinary automorphism then acts on each triple as x->epsilon_i x+d_i, epsilon_i in {+1,-1}, because all F3 permutations are affine. A nonconstant sum block forces equal signs on its endpoints: unequal signs vary the transformed sum over F3 while the original sum is fixed. Connectivity of Q makes the sign common. With sign+ the equations d_i+d_j=0 force all shifts zero by the odd triangle. With sign- the reflection equations are inconsistent by construction (singletons and their complements have unique reflection center). Thus the target has trivial ordinary group, while its explicit inverse TF witness is nonidentity. The upper bounds are attained.

## 5. Lower bound and joint law

An optimal asymmetric unstable target lies within the above budget, so every prime-order witness has the four triples of Section 2 and includes e_* within a triple. The two endpoints of e_* require at least T total incident edits exterior to the twelve roots, because the original bits among roots were all nonrare and D_e*=T. Its Q node has degree >=2. In sparse G every nonconstant sum block requires at least one added edge at each vertex of the triple. In dense G it requires at least one deleted edge at each vertex plus two for its empty triple interior. Thus each endpoint needs at least two or four additional internal incidences respectively. The maximum load is >=ceil(T/2)+2 or +4, proving (1), and every prime witness is bottleneck optimal.

For c=0 the additive scores allow restriction to the first twelve vertices, since replacing the sorted selected entries by the smaller first twelve preserves or reduces every pair sum. More generally for k triples and y_1<=...<=y_(3k), an optimal packing can put exactly one of the largest k entries in each triple: if a triple contains at least two and another none, exchange a top entry of the first with any lower entry of the second. Neither triple's new pair sums exceed the previous overall maximum, since the moved top entry's original triple had another top entry at least as large as either remaining lower member of the second triple. Repeat. For the largest i top entries their 2i distinct lower partners include one >=y_(2i), and its top partner is >=y_(3k+1-i). Thus the maximum is at least y_(2i)+y_(3k+1-i) for each i<=k. Giving the largest top entry the two smallest lower partners, second largest the next two, etc., attains the maximum of these sums. This gives (2) at k=4. The marked-cloud convergence in Section 1 and bounded correction (1) prove the joint law stated above.

## Status

Candidate theorem; independent review and novelty comparison pending. Completes the five local and five global joint laws at finite rho log n. New ingredients: edge-critical triangle packing, the ell=5 reflection obstruction, exact three-row balancing, and private marks at no cost penalty. The case rho log n->infinity/fixed interior density for local asymmetric instability remains open: the first pair extremes there are disjoint and cannot form triangles, and larger-support witnesses require different exclusion estimates. No verified original-problem count increment.
