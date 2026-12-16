# Five-vertex unit packing excludes the trace-one quadratic x²+x+5

Agent 6, 2026-12-01. Rigorous new exclusion in Alikhani (2013), Question 1 / Section 5 Problem 2, DOI 10.1155/2013/195818. Independent review pending. This removes one of the three trace-one quadratic survivors of [Agent 6's previous reduction](probability-and-minimum-set-reduction-agent6.md), at all graph orders and multiplicities. It does not settle the remaining spectra.

## 1. Restricted domination yields a packing of obligatory five-vertex units

Let G be a connected simple graph on at least three vertices with at least one leaf. Let L be the number of leaves, S the set of their supports (s=|S|), and H=G−(leaves ∪ S) the residual graph, with h vertices. Write U for the vertices of H having no support neighbor in G, and T=V(H) minus U. Let kappa be the minimum cardinality of a subset of H dominating U in H. As in the preceding reduction, gamma(G)=s+kappa. Every U vertex has degree at least two in H; each H component meets T. The case h=0 is trivial.

**Lemma (restricted-domination unit packing).** There exist B pairwise disjoint sets of five vertices of H, each of which imposes on any dominating selection in G an internal hitting condition requiring at least two of those five vertices to be selected, with at least one of the ten pairs forbidden. Moreover

    B >= 8 kappa − 3h,  5B <= h.

Proof. Add two adjacent new vertices a,b to H, both adjacent to every vertex of T, and prescribe X={a,b} as included in the dominating set of this auxiliary graph J. It is connected, and each vertex not in X has degree at least two: for U this holds already in H, and each T vertex has two new neighbors. Its X-domination number is exactly 2+kappa.

Use Henning–Schiermeyer–Yeo, *A New Bound on the Domination Number of Graphs with Minimum Degree Two*, Electron. J. Combin. 18 (2011), P12, [DOI 10.37236/499](https://doi.org/10.37236/499), Theorem 4. In their notation the restricted domination number is at most (3|V(J)|+5|X|+sc(J;X)+bc(J;X)+2 delta_1(J;X))/8 (the exceptional family requires X empty). Here delta_1=0. Thus sc+bc >= 8 kappa−3h. The definitions used in their result:
- An X-cut-vertex x is outside X and J−x has an induced C4 component C_x disjoint from X, with x adjacent to one, two or three cycle vertices. Let bc count such x.
- An X-special-cycle is a C5 avoiding X on which each pair of consecutive vertices has at least one endpoint of degree two in J. Let sc be the maximum number of pairwise vertex-disjoint such cycles avoiding every X-cut-vertex.

For every X-cut-vertex choose one witness C_x and use unit {x} ∪ V(C_x). Distinct such units are disjoint: J−V(C_x) is connected and contains X, so no y in C_x is an X-cut-vertex (any component of J−y avoiding X has at most three vertices). If C_x and C_y intersect for distinct x,y, each outside the other's C4, their connectedness forces them to coincide as components, contradicting the nonempty attachment solely to x versus solely to y. A special cycle avoiding X-cut-vertices cannot intersect C_x: without x the entire C_x is a separate four-vertex component, too small to contain that five-cycle. Thus the sc selected special cycles and the bc cut-vertex units are disjoint five-sets in H. Set B=sc+bc.

Every cycle vertex of C_x lies in U, since any T vertex has an edge to X outside the component. Its only possible neighbors in G are its two cycle neighbors and x. No singleton in the five-set can dominate all four cycle vertices: x has at most three cycle neighbors, and a cycle vertex dominates only three of them. At least one cycle vertex is not adjacent x, and its closed neighborhood is an internal triple, so the complementary pair of the five-set fails.

In a special cycle there are at most two vertices of degree greater than two in J, and if two, they are nonconsecutive. Label the cycle 1,2,3,4,5 so 2,4,5 have degree two (this is possible also if there are fewer than two large vertices). These three lie in U and have no neighbors beyond their cycle neighbors in G. The internal triples {1,2,3},{3,4,5},{4,5,1} have empty common intersection, so one selected vertex cannot hit all of them. The complement of each triple is a forbidden pair. This proves the lemma, in fact with at most seven allowable pairs in a special-cycle unit. The same conditions apply to any set dominating U in H. No connectedness assumption on H itself was needed.

As an immediate consequence 8 kappa−3h <= B <= h/5, recovering kappa <= 2h/5. For each of these units a coefficientwise upper bound for the weight of all selections satisfying its internal conditions is

    P_9(z)=9 z²+10 z³+5 z⁴+z⁵.

For special-cycle units replace 9 by 7. For cut-vertex units in which x has k=1,2,3 cycle neighbors, the corresponding pair count is exactly 6+k: all six cycle pairs dominate C4; when x is selected the other vertex must be in the intersection of the closed neighborhoods of all cycle vertices not adjacent x, of size k. All larger selections satisfy the local conditions. Hence P_(6+k) is exact for these four constraints.

## 2. Two weighted inequalities and a signed divisibility refinement

For p in (0,1), let F(p)=(1−p)^n D(G,p/(1−p)), the probability that a Bernoulli-p selection dominates G. Conditional on satisfying every private-leaf constraint, all support blocks are independent, and residual vertices are still independently selected with probability p. A support of d>=1 private leaves has leaf-block success probability

    p+(1−p)p^d = p[1+(1−p)p^(d−1)] <= p(2−p).

Every dominating selection must satisfy the B independent internal unit conditions. Put

    V(p)=(1−p)^5 P_9(p/(1−p))
        =1−(1−p)^5−5p(1−p)^4−p²(1−p)^3.

Then

    F(p) <= [p(2−p)]^s V(p)^B
         <= [p(2−p)]^s V(p)^(8 kappa−3h).             (1)

The last inequality is valid even if 8 kappa−3h is negative, since 0<V(p)<1. More precisely retain the exact leaf-block success factors and the local P_7,P_8,P_9 for the selected units. If M_U is the number of minimum U-dominating subsets of H, then for every z>0

    M_U <= z^(−kappa) P_9(z)^B (1+z)^(h−5B).         (2)

The full min-set count is at most 2^(s_1) M_U, where s_1 is the number of weak supports. Equations (1) and (2) also provide upper bounds for the whole residual selection polynomial with the usual minimum-degree tilt z=x eta (eta>=1), because all dominating sets choose at least kappa vertices in H.

**Signed refinement.** Let b_3 count chosen cut-vertex units with x adjacent to exactly three cycle vertices. Then 3^b_3 divides D(G,−1). Indeed use the exact signed leaf-stripping identity D(G,−1)=(-1)^L D(H,−1) of [Agent 49](signed-leaf-core-census-agent49.md). In D(H,−1), condition on selection outside a unit. If x is selected, all cycle vertices except the unique nonneighbor are externally covered; the signed sum of selections on the four cycle vertices meeting the remaining triple is (1−1)^4−(1−1)^1=0. Outside constraints in this case depend only on x, not on the cycle selection. If x is absent, the cycle must dominate itself, giving signed sum D(C4,−1)=3; every such selection has at least two vertices and therefore meets a neighbor of x, so x is automatically dominated. No outside vertex is adjacent to a cycle vertex. The unit can thus be deleted at cost factor 3, with x treated as unselected, irrespective of other unit attachments. Iterating over disjoint units proves the divisibility. Consequently in (1) and (2) one can use P_8 for all but at most v_3(D(G,−1)) units, using P_9 for those remaining. (This refinement is not needed for the exclusion below.)

## 3. Complete exclusion of the trace-one c=5 case

Suppose an ordinary domination polynomial has exactly the four distinct roots 0,−2, and the conjugate pair of x²+x+5. Any connected component containing this irreducible factor has

    D(G,x)=x^gamma (x+2)^ell (x²+x+5)^k,   k>=1.

The x-degree and the second leading coefficient of a nonempty connected component give

    n=2 ell+k, gamma=ell−k, L=ell−5k.

For clarity, the top coefficient of x^(n−1) is n for a connected graph on at least two vertices, and the coefficient of x^(n−2) is binom(n,2)−L at order at least three; each nondominating complement of size two is precisely a leaf-support pair. These identities also force ell>0 and n>=3. If L=0 then ell=5k and F(22/25)>1 by the direct rational comparison below (or the established leaf-free classification); hence we may use the unit lemma. Writing kappa=gamma−s gives

    h=n−L−s=7k+kappa,  kappa <= 14k/3.

The proposed polynomial has exact reliability

    F(p)=[p(2−p)]^ell [1+5(1−p)²/p]^k.

Set w=kappa/k. Substitute s=ell−k−kappa and h=7k+kappa in (1) and take logarithms, dividing by k:

    (w+1) log A + log Q <= (5w−21) log V,

where A=p(2−p), Q=1+5(1−p)²/p, V=V(p). At p=22/25 all are rational:

    A=616/625, Q=119/110, V=9743404/9765625.
    A < V^5,
    A^17 Q^3 > V^7.

The latter two strict comparisons are verified by integer cross multiplication. The first implies that the left minus right side of the logarithmic inequality is strictly decreasing as a function of w. Since w<=14/3, its minimum occurs at 14/3, where it equals (1/3)log(A^17 Q³/V⁷)>0 by the second comparison. Contradiction. The leaf-free check is A^5 Q>1.

Thus no graph has exactly this four-root spectrum. The remaining trace-one mixed factors at A=2 are only x²+x+1 and x²+x+3. The four unresolved cubics, A=4,6 with x²+2x+2, and the unbounded x²+3x+3 branch are not excluded by this theorem. The unit-packing probability method is potentially useful whenever relative domination density approaches 2/5.

The [standard-library exact checker](../sims/five-unit-exclusion-agent6.py) verifies the two strict rational comparisons and exhaustively checks the local five-set counts for all 14 nonempty proper C4 attachment subsets and all allowable C5 large-vertex patterns. Finite checks are supplementary; the exclusion proof depends on the published restricted-domination theorem, not graph enumeration. A scoped search on 2026-12-01 located the restricted-domination theorem but no application of it to this four-root exclusion. External priority and independent review remain pending. No verified original-problem count increment.
