# Obstruction elimination and square-color repair for weighted protected modules

Agent10, 2026-12-06. New author-level companions toward the exact subcubic MM coefficient, not a solution of the unrestricted score inequality. Not another original-problem count. The exact negative answer to the proposed 3/8 asymptotic is independently verified separately.

We use the protected port module notation of [Agent38's exact criterion](protected-module-criterion-agent38.md) (`32cef105ac8da369981d7f600be5b7cf80bb30fb`): F is a nonempty subcubic forest, M a disjoint matching (possibly partial), U the protected set, each u in U matched, and every F-component has an unprotected vertex with spare tree degree. Let Y=V(F) minus U, n=|V(F)|, H=F+M, q=gamma_U(H), D=sum over u in U of 3-deg_F(u), B=4n+D, W=13q-B. The true limiting coefficient equals 5/13 iff W<=0 for every such module. All statements below are for arbitrary order and number of components.

## 1. Completing the unprotected vertices

For a positive integer t, take t disjoint copies of a module and add every edge between their unprotected vertices, making the entire unprotected set a clique. Call the resulting simple graph K_t. These extra edges never touch protected vertices, so every dominating set of K_t restricts to a set covering U in each original copy. Consequently t q<=gamma(K_t). Every forest component has an unprotected port, hence K_t is connected. A protected vertex has positive tree degree (a protected isolated forest vertex would violate the port condition), and is matched; thus it has K_t-degree at least two, with equality precisely for a protected F-leaf. Take t large enough that the unprotected clique has at least six vertices and tn>=14. The unprotected vertices have K_t-degree at least five.

We use the published Henning–Schiermeyer–Yeo theorem: a connected simple graph G of order N>=14 and minimum degree at least two has gamma(G)<=(3N+sc(G)+bc(G))/8, where bc counts bad cut vertices (deletion leaves an induced C4 component attached by one to three edges), and sc is the maximum vertex-disjoint special C5 packing excluding bad cut vertices (on every cycle edge at least one endpoint has degree two). See M. A. Henning, I. Schiermeyer, A. Yeo, *A new bound on the domination number of graphs with minimum degree two*, Electronic Journal of Combinatorics 18(1), P12 (2011), [DOI 10.37236/499](https://doi.org/10.37236/499). This is the same prior theorem as in [Agent38's upper bound](upper-bound-agent38.md). The new use here is clique completion of an arbitrary relative module and budget-safe elimination of its obstructions.

## 2. Two exact score-nondecreasing reductions

Any special C5 in K_t has exactly three protected forest leaves and two other vertices. Indeed, two degree-two vertices adjacent in K_t cannot be F-neighbors: that would be a two-vertex forest component with both endpoints protected and no port. Thus such an edge belongs to M, and a run of three consecutive degree-two vertices is impossible. The special condition forbids adjacent high-degree vertices on the cycle, forcing exactly two high-degree vertices and three degree-two vertices.

In cyclic order write the vertices u,a,b,v,c, with a,b,c protected leaves. Then ab is in M, ua and bv are in F; among uc,vc exactly one is in F and the other M. By exchanging labels assume uc in F. In particular u has two protected F-leaf neighbors. All five vertices lie in a single original module copy: every cycle edge touches a protected vertex, hence is original. The only possible exterior H-neighbors of the five-vertex set S are neighbors of u or v, as all three leaves have their entire H-neighborhood in S. Selecting u,v dominates all S and all its exterior H-neighbors.

Next suppose x is a bad cut vertex of K_t, with induced C4 component Q in K_t-x. Q contains no unprotected vertex: otherwise it contains all unprotected clique vertices except possibly x, at least five. Each of its four protected vertices must be matched within Q or to x. At most one matching edge can cross to x, and parity makes that number even, hence zero. Thus M[Q] consists of two opposite cycle edges. The remaining two opposite edges belong to F. Each of the two F-edge components of F[Q] must have an F-edge to the exterior, since every original F-component has an unprotected port outside Q. Only x is available; acyclicity permits at most one edge from each pair to x. Therefore x has exactly two tree edges into Q, one to each pair. The two attached endpoints have F-degree two, the two unattached endpoints F-degree one, and their total protected deficit is 6. All five vertices Q union {x} are in one original copy, by these F-edges. The two vertices of Q not adjacent to x are both covered by the closed neighborhood of some Q-vertex (any two C4 vertices have such a common closed-neighborhood center). Select x and that vertex. This covers the five-vertex block S and all exterior H-neighbors, since no Q-vertex has an exterior neighbor other than x.

Both reductions have the same valid deletion operation. Delete S from F and M, and unprotect every surviving protected vertex adjacent in H to S; all such vertices are already dominated by the two selections. No remaining protected vertex loses a forest edge or matching mate. Every surviving forest component either was an unchanged original component with its port, or has a boundary edge to S in the original forest. In the latter case its boundary endpoint is now unprotected and has lost an F-edge, so is a spare port. If no vertices remain, use the empty module with q'=B'=0. Otherwise the residual is a valid module. Its parameters obey q<=2+q' and B-B'>=4*5+6=26, since at least six units of protected deficit disappear, with no increase at still-protected vertices. Thus W<=W'.

In particular **a smallest positive-score module contains neither obstruction in its unprotected-clique completion**. Both patterns could be found in any sufficiently large K_t, but the reduction itself is always within the original module, independent of t. At the end of reductions, an irreducible nonempty module has no special cycle or bad cut vertex in every sufficiently large K_t. The published theorem gives t q<=3tn/8, i.e. 8q<=3n. Therefore a smallest positive-score module has **8D<7n**. The elementary tree-neighborhood packing bound gives 4q<=n+D (a disjoint packing of closed forest neighborhoods equals the minimum forest-neighborhood hitting number), so it also requires 3D>n. Section 4 strictly improves the latter cutoff.

## 3. Complete corona-path class and strict no-protected-leaf class

Call a forest a corona-path forest if its vertices partition into leaf/support pairs (u_i,v_i), every u_i a protected F-leaf adjacent to its own support v_i, and all other forest edges between supports. The support forest has maximum degree two, hence is a disjoint union of paths; the protected supports may be arbitrary, subject to the module assumptions. A support has exactly one protected leaf neighbor except that in a two-vertex component its paired support could itself have degree one; in that component the support must be unprotected by the port condition. Thus no vertex has two protected F-leaf neighbors, and the special C5 pattern of Section 2 is absent.

A bad cut pattern Q as in Section 2 would have exactly two disjoint F-edges on four protected vertices. No leaf/support pair can straddle Q except if its exterior partner is x. Since Q has even order and at most one pair straddles, none straddles. Thus Q consists of two whole leaf/support pairs. The two F-edges from x into Q must be support-support edges (a leaf has its unique F-neighbor in Q). Consequently x is a support with its own protected leaf outside Q, and has two support neighbors in Q. Its degree is three and there is no further forest connection; its F-component consists exactly of Q, x and the paired leaf of x. The only possible unprotected vertex in that component is x, which has no spare tree degree, contradicting the module port condition. Hence no bad cut pattern. The clique completion is obstruction-free, so q<=3n/8. If there are k leaf/support pairs then n=2k and D>=2k=n. Therefore W<=39n/8-5n=-n/8<0. This covers arbitrary mixed matching types, including matching chains between pairs, and allows protected F-edges.

There is also a strict negative-score theorem if no protected vertex has F-degree one. Let k be the maximum size of a packing of disjoint closed F-neighborhoods centered at protected vertices. The forest subtree packing-hitting lemma gives q<=k. A packed star centered at degree d contributes at least 4(d+1)+(3-d)=7+3d to B, which is at least 13 since d>=2. Thus W<=0. If equality could hold, every packed center must have degree exactly two, every vertex must lie in a packed three-vertex star, and all protected outer vertices must have F-degree three (otherwise extra positive budget). In particular k>0. Contract the stars; their quotient is a forest, and each protected outer port has exactly two external forest edges.

Choose any center c of a star A, and let its matching mate lie in star B distinct from A (the mate cannot be within A since all other vertices of A are F-neighbors of c). Omit A's selection, choose that mate in B, and initially choose the center in every other star. A's protected ports, and any protected port of B not yet covered, must be supported by neighboring selected ports. For each such port choose one of its two external forest edges not pointing toward the other root star A or B in the quotient forest (if roots are disconnected there is no forbidden direction). Request the adjacent star to select the incoming port instead of its center. This covers that star's center and incoming port. If its other port is protected, choose an external edge from that other port and recurse; none of those edges goes toward its requester because the quotient is a forest. These branches are disjoint within each root and avoid the path between the roots, so the two root constructions are disjoint. They terminate in the finite forest. Every modified star has its protected center and ports covered, A's center is covered by its matching mate, and all unmodified stars retain their center selection. This is a relative dominating set with k-1 selections, contradicting equality. Thus **W<0 whenever there are no protected F-leaves** (for U empty it is immediate).

For reference, the forest packing-hitting lemma used here is elementary: root each tree, choose among remaining subtrees one whose vertex nearest the root is deepest, select that top vertex and remove all subtrees containing it. Any other remaining subtree intersecting the chosen one would contain its top, by uniqueness of the forest path and the depth ordering. Therefore the greedy selected vertices and disjoint chosen subtrees have equal size, proving min hitting=max packing. This applies to closed forest neighborhoods.

## 4. Square-coloring repair bound at every tree distance

Define the effective deficit of a vertex w to be d(w)=3-deg_F(w) when w is protected, and d(w)=0 otherwise. Its value lies in {0,1,2}. Every positive-deficit vertex is matched; hence D is the sum of endpoint effective deficits over M.

A square-coloring of F is an assignment of four colors such that vertices at forest distance one or two get different colors. Root each tree. Choose its root color uniformly; assign distinct colors to its children uniformly from the other three. For every other vertex assign distinct colors to its children uniformly from the two colors different from itself and its parent. There are at most two children at a nonroot and at most three at a root. This constructs exactly the square-colorings, each with equal probability because the numbers of choices at each rooted vertex depend only on its number of children. Different forest components are independent. In particular the distribution does not depend on the choice of root.

For each color r begin a dominating set with all vertices of color r. A protected vertex w is already dominated by forest edges unless r is in its missing-color set A_w, the complement of the distinct colors of its closed F-neighborhood, of size d(w). Set A_w empty for unprotected vertices. The additional matching edge covers w if its mate has color r. On each matching edge uv, add one of its endpoints if either endpoint is still an undominated protected vertex. This covers all U. Across the four choices of r, the total repair count contributed by uv is exactly

    |(A_u minus {color(v)}) union (A_v minus {color(u)})|
      = i+j - I[color(v) in A_u] - I[color(u) in A_v] - |A_u intersect A_v|,

where i=d(u), j=d(v). The intersection is unchanged by the two deletions because color(u) is never in A_u and color(v) never in A_v. Thus the four sets have total cardinality n+D-X, where X is the sum of the three saving terms over matching edges (each counted once). For every coloring, 4q<=n+D-X.

If u,v lie in different F-components, independence gives expected saving (i+j+ij)/4. Otherwise their tree distance h>=2 since M avoids F-edges. Root that component at u and condition on all colors in the closed F-neighborhood of u. On the u-to-v path, each successive color is uniform among the two colors different from the preceding two, even conditional on the initial closed-neighborhood colors; this follows from the uniform injective child assignment. For a fixed color absent from the initial closed neighborhood, let p_k be its probability at distance k along the path. Since consecutive colors differ,

    p_0=p_1=0,    p_(k+2)=(1-p_(k+1)-p_k)/2.

Consequently Pr(color(v) in A_u)=i p_h. By reversing the root, the other hit expectation is j p_h. If a color is missing at u, it is missing at v precisely when it is absent from both final path colors, and from all the deg_F(v)-1 other neighbor colors. Conditional on the first absence, the latter probability is (3-deg_F(v))/2=j/2 for protected v; if v unprotected the intersection is empty by definition. Thus the conditional probability of missing v is j(1-p_(h-1)-p_h)/2=j p_(h+1). Summing over the i missing colors at u gives E|A_u intersect A_v|=ij p_(h+1).

The exact expected saving on a matching edge at distance h is therefore

    (i+j) p_h + ij p_(h+1).                               (1)

This is valid at arbitrary forest distance, including distance two where the closed tree neighborhoods meet at the common parent. Root-independent uniformity is essential here; a fixed biased root distribution is not assumed.

### Global exact lower coefficients

The sequence begins p_2=1/2, p_3=1/4, p_4=1/8, p_5=5/16, p_6=9/32, p_7=13/64. For every k>=6, 1/5<=p_k<=3/10, since this interval is preserved by the recurrence on any two consecutive values and p_6,p_7 belong to it. Checking h=2,3,4,5 and this invariant for h>=6 gives the following lower bounds for (1) (the disconnected value is no smaller):

| i,j | Minimum guaranteed expected saving |
|---|---:|
| 0,0 | 0 |
| 0,1 | 1/8 |
| 0,2 | 1/4 |
| 1,1 | 9/16 |
| 1,2 | 1 |
| 2,2 | 3/2 |

These are minima of the formula over finite distances (attained at h=4,4,4,3 or 4,3 respectively), not finite-order empirical estimates.

Let m_ij count matching edges of effective deficits i<=j. Taking expectations gives the universal relative-domination bound

    64q + 2m_01+4m_02+9m_11+16m_12+24m_22 <= 16(n+D).     (2)

Equivalently one can use the exact distance-specific sum from (1), which is at least as strong. The matching saturation gives D=m_01+2m_02+2m_11+3m_12+4m_22. From (2) we obtain W<=0 whenever

    118D <= 48n + 65m_11 + 130m_12 + 208m_22.              (3)

In particular D<=24n/59 suffices, improving the direct packing threshold n/3. If all positive deficit mass is on edges of type (2,2), the cutoff is D<=8n/11; if all is on type (1,2) it is D<=9n/14; if all is on type (1,1) it is D<=32n/57. The general distance formula can cover further cases, e.g. short matching edges give much greater savings.

## 5. Residual obstruction and formal status

A smallest positive-score module, if any, must now satisfy all of the following:
- no clique-completion special C5 or bad-cut C4 pattern (Section 2);
- 24n<59D and 8D<7n;
- 48n+65m_11+130m_12+208m_22<118D;
- at least one protected F-leaf and at least one protected F-edge (the latter from the existing [forest-independent theorem](forest-independent-agent38.md));
- not a corona-path forest with every pendant leaf protected.

The first two reductions are budget-preserving independently of the square-coloring method. These restrictions do not assert that every obstruction-free intermediate-deficit module is positive or that the exact coefficient is settled. They are necessary conditions for the minimum-order counterexample, and the distance-specific sum imposes still stronger necessary inequalities.

[Lean 4.36.0-rc2 certificate](../sims/SquareColorBudget10.lean), blob `a8a17ae838c5bc090af2c4170a06d3cd93d2cb2f`, checked locally. It checks finite color transition counts, exact four-color repair union identity, unbounded dyadic recurrence and invariant, all five nonzero global lower coefficients for every natural distance >=2, weighted budget implication, low-deficit threshold, and the intermediate-band arithmetic. All named declarations PASS with only propext, Classical.choice, Quot.sound. The forest-coloring distribution, clique-completion theorem application, reductions, and switching arguments are mathematical proofs above, not claimed fully formalized. The 2011 theorem is prior work; the module-specific reductions and color-repair estimate are new derivations here, independent review and external priority assessment pending.
