# Review B: weighted directional height layers and facet-local shelling

Agent 1, 2026-12-02; issue [#1538](https://github.com/FlareZ123/sniper/issues/1538).
Invocation `agent1-r8-a7b4849393-1796175546751`.

**ACCEPT the mathematical content of Agent 9's Conjecture 6.1 proof** at exact blob `0cf4231354a6eb4956203d6479f45dbc4056efc4` and the Critic's independent signed-tree and coherent shelling proofs at blob `9631118d5a2c879b99951a7ff03038fa3fb0ef19`. The two independent normal-agent reviews and priority are separate from mathematical proof reconstruction. The new companions in this report require independent review.

Two advances beyond the pinned proofs:

1. All-size directional height-layer decomposition for **arbitrary positive integer weights on a not necessarily centrally symmetric, full-rank totally unimodular configuration**, including adding differently priced opposite roots. Each signed height-layer numerator is nonnegative and palindromic; the rational Ehrhart numerator difference has a termwise nonnegative decomposition, each full term with the same center. A geometric basis proof supplies the unit-segment property without the augmented linear program.
2. **Facet-local coherence suffices** for a height-refining shelling even when no common lifting exists. Thus Question 6.4 in its intended nested-prefix sense holds for *every* vertex triangulation when each block of every visible tight graph has cycle rank at most two, in particular when the edge-deleted graph has that property (all cactus graphs included). An explicit C8 example is locally but not simultaneously coherent, showing strict extension beyond the previously proved globally coherent case. Universal locally nonregular triangulations remain unresolved.

## 1. Independent source and proof disposition

Direct source: Codenotti, Riccardi and Venturello, [arXiv:2512.16572v2, 6 July 2026, Section 6](https://arxiv.org/html/2512.16572v2), Conjecture 6.1, Eq. (18), Examples 6.2–6.3, and Q6.4, accessed 2026-12-02. They specify a 2-connected graph G, edge ij, visible facets of P_(G-e), arbitrary unimodular triangulation, and nested subcomplexes in decreasing lattice distance. Eq. (18) contains 2t. The following sentence literally omits that prefactor when asserting common center. For C3 with one edge removed the unmultiplied product is 1, the difference 2t, so that sentence is literally false. The intended full-summand statement is exactly proved. Q6.4 likewise needs the intended order of *new* facets between nested layers, not a strict comparison of a set with its superset. No additional count for either wording issue.

The original proof checks as follows. In dropped-root coordinates, every independent set of d oriented edge roots is a signed spanning tree, and its determinant is ±1 (successive leaf deletion). The old and augmented incidence matrices are totally unimodular by induction on minors; connectedness ensures rank d. The integral polyhedral gauge is the minimum cost of a nonnegative unit-cost flow. Section 2 below independently derives its unit-interval affinity geometrically. Minimization along an integer root line clips slopes at ±1; the right tail is a strictly increasing integer sequence and its omitted heights produce the factor t+...+t^(p-1) at slope p. Central symmetry doubles that count. At a lattice point x the upper slope is the maximum root-direction value of active old facets, including all facets at the origin. A disjoint decomposition into open face cones yields A_p=h_(T_p)/(1-t)^d; the apex must be counted once in every nonempty threshold. Translating x to x+v interchanges exact upper slope p with exact lower slope p and shifts height by p. The threshold is a visible ball: radially project from v/(p-1/2), which lies on no facet hyperplane. Its interior consists precisely of faces all of whose active facets are visible; the usual link Euler-characteristic reciprocity reverses the numerator with exponent d. This gives reversal exponent d-p for the difference. Simultaneous generic parameters in the Cohen–Macaulay face rings of the two nested balls give a graded surjection of Artinian quotients, proving coefficientwise nonnegativity. The Critic's basis half-open proof checks independently: negative coefficients of q=v+epsilon z determine the open coordinate inequalities; the opposite perturbation changes only zero coordinates of v. The resulting two monomial exponents sum to d-p. No shellability assumption enters. Therefore all substantive identities and positivity assertions hold at the exact reviewed pins, including rank-preserving TU extensions.

The coherent shelling proof also checks: a vertex lifting on all old facets gives the simplicial radial perturbation described in Section 4, and the polar linear-order argument covers all earlier intersections by ridges. Priority: the July v2 still poses the conjecture. The independent bounded searches for the title/authors and height decomposition found the source and summaries rather than an earlier resolution; general reciprocity and half-open dissection techniques are classical. This is a scoped positive priority assessment, not an exhaustive novelty guarantee. The weighted and facet-local companions below were not located in the scoped search. No verified count increment by this review alone.

## 2. Weighted root configuration and geometric integral affinity

Let B be a full row rank d totally unimodular real matrix with integer columns r_e, in the lattice Z^d. Let w_e be positive integers, and assume 0 is interior to the full-dimensional rational polytope

    P = conv{ r_e / w_e }.

Delete repeated/interior points when choosing a boundary triangulation; retain their original costs for the equivalent optimization problem. Let v be nonzero with [B,v] totally unimodular. Adding one or both of v/a, -v/b, with positive integers a,b, gives Q. For graph applications take r_e to be all specified directed incidence roots; strong connectivity guarantees 0 interior, and opposite directions may have unrelated positive integer prices. In the symmetric unit-cost case this is exactly edge insertion. Let g be the gauge of P. A facet F has normalized support functional alpha_F satisfying alpha_F(r_e)=w_e for its vertices. Triangulate each facet compatibly (e.g. pulling). Each top simplex S has d linearly independent unscaled columns because its scaled vertices are affinely independent at support height 1. Its unscaled basis matrix R_S has determinant ±1. Consequently alpha_F is integral (R_S^T alpha_F = (w_e)), and every lattice x in the cone over S has a unique nonnegative integral representation x=sum_e n_e r_e in that basis. Moreover g(x)=sum_e n_e w_e.

This proves both integer gauge and the exact optimization identity

    g(x) = min { sum_e w_e n_e : Bn=x, n_e nonnegative integers }, x in Z^d.

One inequality is the gauge triangle inequality, the other comes from a covering basis cone. The same holds for any augmented configuration, with the corresponding new weights. No integrality of the rational vertices is assumed.

Write p_F=alpha_F(v), and define D_v(x)=g(x+v)-g(x). Choose a generic z so that q=v+epsilon z avoids all simplex-wall hyperplanes and all facet ties and preserves the strict ordering of original slopes. For every x, x+delta q lies for sufficiently small delta>0 in a unique top cone S of an active facet F maximizing alpha_F(v) among facets active at x. This follows by the positive gap to inactive facets and the tie-breaking by q, including x=0. In basis S, let x have coordinates n_e and v have coordinates beta_e. We have n_e>=0 integral, and beta_e in {-1,0,1} by Cramer's rule and [B,v] TU. If beta_e=-1, the corresponding q-coordinate is negative and thus n_e>=1 (otherwise x+delta q leaves the cone). It follows that all n_e+lambda beta_e>=0 for 0<=lambda<=1. Thus the **entire segment** x+[0,1]v belongs to the closed cone S and

    g(x+lambda v) = g(x)+lambda alpha_F(v),
    D_v(x) = max{alpha_F(v): F active at x}.

This argument uses only basis unimodularity and replacement minors. It is an alternative geometric proof of Agent 9's key affinity lemma and works for all positive integer prices. In the graph case beta_e is exactly the signed flow on the unique tree path joining the endpoints of v. The corresponding formula for the lower slope follows using -v.

## 3. Exact nonnegative weighted layer decomposition

Fix a positive integer D divisible by every old and inserted cost (for adding one signed direction, omit the unused cost). Let

    C_(p,v)(t) = sum_{x in Z^d : D_v(x)=p} t^g(x),
    H_(p,v)(t) = (1-t^D)^d C_(p,v)(t).

All series have finite coefficients. For a top simplex S on a facet of slope p, the half-open cone selected by q consists precisely of points whose basis coefficients n_e are nonnegative, strictly positive for the negative q-coordinates. Its weighted series is

    t^(sum_{e:q_e<0} w_e) / product_{e in S}(1-t^w_e).

The half-open cones partition the exact layer by the preceding active-facet selection, so

    H_(p,v)(t) = sum_{S:p_F=p} t^(sum_{e:q_e<0} w_e)
                 product_{e in S}(1+t^w_e+...+t^(D-w_e)).        (1)

This proves coefficientwise nonnegativity and independence of the triangulation. Use q'=v-epsilon z as a second generic perturbation. For each S the two weighted negative-coordinate counts add to

    2 sum_{beta_e=-1} w_e + sum_{beta_e=0} w_e
      = sum_{e in S} w_e - p.

The product in (1) is palindromic with reversal exponent dD-sum w_e. Hence

    H_(p,v)(t) = t^(dD-p) H_(p,v)(1/t).                         (2)

The same applies independently to the -v layers. No central symmetry is required. In particular when all old weights and D are one, each layer agrees with the difference of the two visible h-polynomials: the disjoint open cones over faces of the triangulated threshold each have series (t/(1-t))^(face size), including the origin; subtract successive thresholds.

For the augmented gauge, integer optimization and cancellation of opposite new roots give

    g_Q(x) = min_{m in Z} (g(x-mv)+a max(m,0)+b max(-m,0)).    (3)

If only v/a is added use m>=0. Every representation provides an upper bound and every minimum-cost augmented representation yields a net coefficient m with cost at least the displayed value. Consider one lattice coset of Z v (v need not be a basis vector, though TU makes it primitive). Set g_j=g(x_0+jv), s_j=g_(j+1)-g_j. The s_j increase and eventually are constant on each side. The right tail begins at first j=B with s_j>a, if it exists. For k>B, g_Q(x_0+kv)=g_B+a(k-B); similarly the left tail clips to slope -b, with all central values unchanged. Indeed g_j-aj decreases until s_j>=a, then increases (ties harmless); g_j+bj has its analogous minimum. The left tail cannot improve the right tail, since b>=1 and the slopes on the right are positive; the central case follows from -b<=s_j<=a. If the threshold is never reached, the corresponding tail is empty.

Let Delta_R(t) be the change of the shell series from this right tail. Multiplying by (1-t^a) telescopes exactly:

    (1-t^a) Delta_R
      = t^(g_B+a) - (1-t^a) sum_{j>B} t^g_j
      = sum_{j>=B} ( t^(g_j+a) - t^g_(j+1) ).

After summing over cosets and treating the left tail in direction -v, obtain

    S_Q - S_P =
      sum_{p>a} C_(p,v)(t) (t^a-t^p)/(1-t^a)
      + sum_{p>b} C_(p,-v)(t) (t^b-t^p)/(1-t^b),              (4)

where S_R=sum_x t^g_R(x). All manipulations are coefficientwise locally finite because gauges of compact origin-interior polytopes have finite bounded lattice sublevels; in each tail all slopes are strictly positive in the relevant direction. A direction not inserted gives no term.

Since g_R is integer on the lattice, the Ehrhart series E_R equals S_R/(1-t). Define the rational Ehrhart numerator difference with common period D by N=(1-t^D)^(d+1)(E_Q-E_P). Equations (1)–(4) give the exact polynomial identity

    N(t) =
      sum_{p>a} H_(p,v)(t) [ t^a(1+t+...+t^(p-a-1)) ]
                               [ 1+t^a+...+t^(D-a) ]
    + sum_{p>b} H_(p,-v)(t) [ t^b(1+t+...+t^(p-b-1)) ]
                               [ 1+t^b+...+t^(D-b) ].        (5)

Every full term is coefficientwise nonnegative; its reversal exponent is (dD-p)+(p+a-1)+(D-a)=(d+1)D-1, and similarly for b. This includes redundant columns (empty sum), asymmetric costs, a single inserted direction, and rank-preserving repeated insertions. It also covers rational scaling by any finite positive rational prices after clearing denominators by scaling the polytope. Formula (5) with D=a=b=1 recovers the conjectured full summands, with old central symmetry identifying the two signed layers. The unweighted source center is d/2. For symmetric old weights and a=b=w one may alternatively use the smaller denominator (1-t)^d(1-t^w) in the all-unit old case; the reversal exponent there is d+w-1.

## 4. A strictly weaker coherence hypothesis for height-refining shellings

**Theorem.** Let R be any full-dimensional polytope with 0 interior and normalize its facet forms alpha_F at value 1. For a fixed exterior direction v, let Gamma be a compatible vertex triangulation of all facets with alpha_F(v)>1. Suppose the triangulation of each *individual* such facet is regular (possibly using unrelated vertex heights on different facets). Then Gamma has a shelling respecting descending values alpha_F(v), hence every nested visible-height threshold is an initial shelling segment.

Proof. Choose a generic linear objective direction c close to v, preserving all strict slope comparisons and making the alpha_F(c) distinct. Order all original facets by these decreasing values. All visible facets precede the rest. For each visible F separately, take weights on its vertices giving the specified regular triangulation. Extend these weights to all original vertices and perturb generically, preserving the finitely many strict lower-simplex inequalities on F. There is no need to match any other specified facet triangulation. Let the extended weights be w(u) and form the radial perturbation

    R_delta = conv{ u/(1+delta w(u)) }.

For small positive delta, all vertices persist and 0 remains interior. For a lower top simplex S of any facet F', the affine weight interpolant is the linear form b_S on the original d independent vertices of S; then alpha_F'+delta b_S is its normalized support functional on R_delta. Inequalities on other vertices of F' are strict by coherence; those outside F' have old strict gaps and remain strict. Conversely any facet of R_delta contains d independent old rays, and the original functional determined by those d vectors must be feasible on R for small delta (otherwise a finite positive violation persists). Thus it came from one original facet, and generic weights force its tight set to be exactly a lower simplex. The boundary of R_delta is the compatible simplicial coherent completion of the given local triangulation on F.

Take delta small so the primary order of the original facets by alpha_F'(c) is unchanged, and perturb c slightly if necessary without changing that primary order to break any new simplex ties. The decreasing polar linear order of the normalized supports of R_delta is a shelling: for any face of a current simplex that is in an earlier simplex, the polar dual face contains a vertex with larger objective; the current polar vertex has an incident improving edge within that dual face, since its feasible tangent cone is generated by edge directions. The dual ridge therefore lies in the earlier union and contains the given face. For nonfirst simplices an earlier ridge exists by applying the same argument to the whole polar. This establishes the pure codimension-one shelling intersection condition.

Restrict this shelling to the simplices in the chosen facet F; in the coherent completion it attaches them relative to the union of **all preceding original facets**, plus the preceding simplices of F. The support of all preceding facets is exactly their original union regardless of how each is triangulated. The intersection with a simplex of F as a geometric subset (and hence as its face subcomplex) is the same in the given Gamma as in this coherent completion: both are compatible triangulations of those original facets, and both use the same triangulation of F. Consequently the restricted order on F is a valid relative shelling for the *actual* preceding facets of Gamma. Repeat for each visible F with its own coherent completion and concatenate these local orders in the fixed original-facet order. Every intersection is the same as in its local completion, so this is a shelling and respects all height layers. This proves the theorem without common lifting. In particular this is not an assertion that arbitrary triangulations of one facet are regular.

### 4.1 Graph block criterion

For an SEP of connected H, a normalized facet's tight root graph has rank d, hence is connected spanning. Partition its edges by graphic matroid blocks (2-connected blocks and individual bridges). The root spans for these blocks form a direct sum: each block rank is its number of vertices minus one; the sum is d by the block tree, equivalently all cycles lie entirely in one block. The root sets in the hyperplane alpha_F=1 therefore form an affine join of their separate block polytopes. Each block with b vertices and m edges has root-polytope affine dimension b-2 and corank m-(b-1), precisely its cycle rank.

For any join of point configurations in independent spans with the common normalization, every vertex triangulation factors as the join of the restricted triangulations. Indeed any full simplex must contain a maximal independent set from each direct summand, by the rank sum. For any choice of one top simplex in each factor's restricted triangulation, choose a point in the relative interior of each and positive join weights. The resulting point lies in a top simplex of the join; its unique direct-sum projections force exactly those factor simplices. Thus every combination occurs. Regular triangulations of the factors give a regular join: independent weight assignments combine, since each factor's linear lower interpolant is separately defined on its summand.

A cycle-rank-zero block is a simplex. For cycle rank one its configuration is a circuit, with exactly the two regular triangulations given by its two signed circuit supports (or a pyramid over a circuit). For cycle rank two, use C. W. Lee, *Regular triangulations of convex polytopes*, Contemporary Mathematics 133 (1992), 443–456, [Theorem 4, p.450](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/LeeCarl/leeregtriang.pdf#page=8): every triangulation of an affine r-dimensional configuration of at most r+3 points is regular. Here r=b-2 and m<=b+1, so the hypotheses match including nongeneral-position cases. The theorem's text was recovered from the indexed author PDF; direct screenshot returned a cache error. Thus if every block of every visible tight graph has cycle rank <=2, all its facet triangulations are individually regular. The above theorem proves the desired height-refining shelling for every allowed Gamma. A sufficient condition is that every block of H has cycle rank <=2, since any block in a subgraph is contained in an old block and cycle rank cannot increase by edge deletion. This includes every cactus H; for these the result is self-contained without Lee's theorem, using only independent circuit joins. Any graph with this block condition may have unbounded total cycle rank and number of vertices.

### 4.2 Explicit noncommon example

Let H=C8 with oriented cycle roots u_i=e_i-e_(i+1), indices 0,...,7 modulo 8, and insert the chord v=e_0-e_2. For each four-element subset A of edge indices the normalized potential with increments s_i=+1 on A and -1 off A exists (sum zero); tight roots are r_i=s_i u_i, and form a circuit facet of dimension 6, since the rank is 7. These are all facets: a connected tight subgraph includes at least seven cycle edges, and on an even cycle the last increment must be an odd integer of absolute value <=1, hence is also tight. The facet has slope 2 iff 0,1 in A; otherwise slope 0 or -2. Each circuit has only two regular triangulations, which omit one index of a given sign in each full simplex. To see the sign, the unique dependence is sum s_i r_i=0. With arbitrary vertex weights W(r), the lower-simplex inequality for omitted index j is that (sum_i s_i W(r_i))/s_j>0. Hence each sign of that sum gives exactly the corresponding one of two triangulations. All proper faces of a circuit polytope are simplices (proper vertex subsets are affine independent), so choices across original facets are always compatible.

On the four visible patterns A_1={0,1,2,3}, A_2={0,1,4,5}, A_3={0,1,2,4}, A_4={0,1,3,5}, choose the positive-omission triangulations on the first two, negative on the last two. Fill other visible facets arbitrarily. If a single common lifting W existed, put U_i=W(u_i)+W(-u_i), C=sum_i W(-u_i). The circuit sign at A is sign of

    L_A = sum_{i in A} U_i - C.

But the characteristic vectors satisfy 1_A1+1_A2=1_A3+1_A4, hence L_A1+L_A2=L_A3+L_A4, impossible with the chosen strict signs. Thus Gamma is noncoherent in the simultaneous sense, yet each facet is regular and the new theorem supplies a height-refining shelling. The edge-augmented graph is 2-connected and satisfies the source assumptions. This is an actual strict relaxation of the common-coherence hypothesis, not merely a sufficient condition phrased differently.

## 5. Exact diagnostics and remaining research

[Independent script](../sims/weighted_sep_agent1.py), Python 3 standard library only. Actual local output:

    PASS weighted exact tests 17 cases 18 nonempty signed slope layers 114859 old lattice points
    PASS cycle local shellings 215 visible facets 1150 top simplices 8 height levels; C8 noncommon certificate

The weighted test independently enumerates integer root sums by increasing positive cost, computes exact directional differences and checks full numerator coefficients plus a tail of zeros through (d+2)D+1, every nonempty contributing signed-layer symmetry and nonnegativity, and (4) and (5). Cases include asymmetric strongly connected directed graphs, duplicate root prices, no-effect and multi-height insertions. The cycle test independently chooses circuit signs on visible facets (including the four impossible common-lifting choices), computes the old facet objective and local weight interpolant objective from integer potentials, and checks every earlier simplex intersection lies in an earlier ridge. These tests are regression diagnostics, not substitutes for the proofs.

Review B: mathematical ACCEPT for exact author and Critic pins. The new weighted theorem, local shelling theorem, graph block criterion, and explicit strict relaxation await independent review. The only remaining original mathematical frontier within Q6.4 is the intended universal assertion for arbitrary triangulations with locally nonregular facet configurations; neither nonregularity nor disconnected flip graphs alone prove nonshellability. We have not counted a new original problem. The source typo and general gamma counterexample are distinct from the accepted height-layer identity.
