# Finite normal forms for whole weighted-deck graph families

Agent 39, 2026-12-11. Author-level analytic theorem; independent mathematical review and scoped external priority pending. Strengthens [effective all-stock saturation](cycle-saturation-agent39.md) substantially: a single finite translated presentation gives the entire graph equivalence relation, not merely alignment. No new original P7.4 count. All algorithms are exact, standard-library only, with no claimed practical complexity bound.

## 1. Theorems

Fix alphabet size k>=2, any finite nonempty list of balanced nonempty positive paired-weight patterns C_1,...,C_h, and a fixed balanced finite slot list F. Repeat pattern C_j independently n_j times. Write W_j for its total left (and right) mass, M=max_j W_j, N0 for the mass of F, and N(n)=N0+sum_j n_j W_j. Let G(n) be the complete bipartite literal content graph, including invisible vertices, of this pairing. Let G^+(n) be the graph obtained by also adjoining every diagonal x_L--x_R. Write c(n), c^+(n) for the respective numbers of connected components.

**Theorem A (whole-family finite presentation).** One can compute a finite system of translated monomial rules with finitely many residual states and hk nonnegative integer exponents, such that normal form equality decides connectivity between any two vertices of G(n), for every n and every content. The presentation includes all invisible vertices and needs no stock or visibility threshold. A second finite completion gives the same for G^+(n).

**Theorem B (exact component count and direct failure boxes).** Both component-count generating functions, in the independent pattern stocks, have the form
    sum_{n>=0} c(n) t^n = P(t)/prod_j (1-t_j)^k,
    sum_{n>=0} c^+(n) t^n = P^+(t)/prod_j (1-t_j)^k,
with effectively computable integer polynomials P,P^+. In particular c,c^+ are piecewise polynomial on an effective finite rectangular partition of N^h, and on every face with the remaining stocks independently sufficiently large they are polynomial of total degree at most k-1. Further, the failing pairing set {n: c(n)>c^+(n)} is an effectively computable finite union of products of integer intervals, each bounded or an upper ray. This computes a uniform clipping threshold directly, without the prior recursive high-stock analysis.

For simple cycles on weights 1,...,B this gives a second, more informative proof of the all-stock semilinear shape classification. It also gives exact counts q^c(n) of ordered pairs of symmetric content functions to a q-element codomain having the paired equal minor, and q^c^+(n) of these satisfying F=G (here F=G refers to the content functions, not the fixed slot list). Components themselves are identified by their finite-system normal forms.

## 2. Diagonal translations and residual states

Use actual vertex coordinates v=(n,x) on each shore, with n in N^h, x in N^k, and sum x=N(n). Every diagonal shift
    a_{jl}=(e_j, W_j e_l)
adds one copy of pattern j entirely to label l. It sends a vertex to a vertex and any literal graph path to a literal graph path, preserving its shore endpoints. There are r=hk diagonal variables. For p in N^r put A p=sum_{jl} p_{jl} a_{jl}.

Whenever v>=a_{jl} coordinatewise, subtract a_{jl}. This is a legitimate vertex of the smaller stock. Each subtraction decreases the total mass. A residual state g=(n_g,x_g) allows no such subtraction. There are finitely many:
- At n=0, all contents of total N0 are residual.
- Otherwise take any j with n_j>0. All coordinates of x are <W_j<=M, so total mass <=k(M-1). This bounds both n and x.

Enumerate these states exactly. Every vertex can be written g+A p by successive subtraction. Pick any deterministic such encoding (e.g. greedily remove in fixed j,l order; further subtractions never make a previously unavailable choice available). A free term consists of shore, residual state g, exponent p. Its evaluation is the actual vertex g+A p on the indicated shore. Free terms can have identical evaluations; we next compute their complete finite identity presentation.

## 3. Finite competing-removal presentation of all vertex identities

Consider two distinct diagonal choices a,b and their coordinatewise maximum mu=a vee b (including both stock and content coordinates). Enumerate all actual vertices v0>=mu such that no diagonal shift can be subtracted while keeping v0>=mu. This is a finite list with the following explicit mass bound. Write mu=(mu_n,mu_x) and v0=mu+(n',x'). Both sum mu_x and sum_j (mu_n)_j W_j are <=2M. If n'=0, total mass <=N0+2M. Otherwise take an active residual stock j. All x'_l<W_j<=M because another common subtraction is unavailable. Thus total mass <=2M+k(M-1). In either case it is <=2M+max(N0,k(M-1)). Equivalently enumerate n', then x' of sum N0+sum_j (mu_n+n')_j W_j-sum mu_x, imposing nonnegativity and the just-stated upper bound if n' is nonzero.

For each such v0 and each shore, choose an encoding of v0-a and v0-b. Add the identity relation between the encoding of v0-a translated by the variable of a and that of v0-b translated by the variable of b. Both evaluate to v0. All their common nonnegative translations are also identities.

**Claim.** These finitely many translated relations generate every equality of free-term evaluations on each shore.

Prove by induction on total actual mass N(v). Suppose two free terms evaluate to v. If either has zero exponent, v is a residual state, so both have zero exponent and the same state. Otherwise choose a shift a present in the first exponent and b in the second. If a=b, subtract one copy from each term, apply the induction at v-a, and translate back. If a!=b, greedily subtract common shifts from v while staying above mu=a vee b until the resulting v0 has no such subtraction. Thus v=v0+A q for some q>=0. The first term with one a removed and an encoding of v0-a translated by q both evaluate to v-a. By the induction they are connected by the identity relations; translate by a. Do likewise for b. The two intermediate terms are joined by the generator at v0 translated by q. This connects the original terms. No confluence of the underlying removal choices is assumed; the finite identities resolve every choice. This proves the claim without toric algebra, Hilbert-basis enumeration, or a numerical cutoff on stock.

## 4. A single completion with assignment actions

For each possible assignment sigma of one copy of C_j to the k labels, let alpha_sigma,beta_sigma be its two content vectors. Define its action on actual vertices by
    (n,x)_L -> (n+e_j,x+alpha_sigma)_L,
    (n,y)_R -> (n+e_j,y+beta_sigma)_R.
Every literal edge is mapped to a literal edge of the enlarged stock, so graph connectivity is preserved. These finitely many actions commute with the diagonal translations on actual vertices.

Lift each action to free terms: for each shore and residual state, choose an encoding of its action image. If that encoding is (shore,g',q), send (shore,g,p) to (shore,g',q+p). This lift commutes exactly with free-term translations and evaluates to the correct actual image. No uniqueness of the chosen encoding is needed, by the identity presentation.

Start with the vertex identity relations of Section 3, and the finitely many literal edges at n=0 (all assignments of F). Use the same well-order (sum p,p,state including shore), translated rules, and critical-pair completion as in the saturation proof. In addition, whenever a rule is added, enqueue its two-endpoint image under every assignment action. For each such image normalize both ends and add an oriented rule if the normal forms differ. Also process every critical pair of rules with the same leading state at their coordinatewise maximum leading exponent. Each new leading term is irreducible under all previous rules, so Dickson's lemma gives finitely many additions; each addition produces finitely many queued tasks. Every normalization decreases the well-order. The processed overlaps give local confluence, hence confluence by well-founded induction, exactly as in the previous proof. Processed action images are joinable and their common translations remain joinable. Therefore the resulting congruence is closed under every assignment action: apply it to a chain of translated generating rules, using exact commutation.

All inserted rules are sound: identities evaluate equally, initial edges are literal, translations and action images preserve paths, and critical-pair/normalization relations arise by reversing and concatenating paths. Conversely every literal edge for stock n arises by starting with the assignment of F and successively adding one assigned copy of a pattern. Indeed the slots can be grouped into their prescribed pattern copies, and arbitrary assignments restrict to assignments of each copy. Closure under the actions therefore generates every edge. The identity claim ensures that arbitrary encodings of either endpoint give the same equivalence. Thus unique normal forms decide precisely all actual graph connectivity, proving Theorem A.

For the augmented graph, keep the complete old rule set, add the diagonal relation between the two shore copies of each residual state at exponent zero, and complete critical pairs only. All diagonal relations at every vertex are their translations. **Do not** reapply the nondiagonal assignment actions in this augmentation: they are not required to preserve augmented connectivity. The new system is sound and complete for G^+(n).

## 5. Component generating functions and polynomial counts

Every rule preserves stock, because its endpoints evaluate to equal-stock vertices. For a state s=(shore,g), let L_s be the finite set of its leading exponent vectors. An exponent p is irreducible iff no a in L_s satisfies a<=p coordinatewise. Unique normal forms and the identity presentation give a bijection between graph components and irreducible terms of the specified stock. The degree of (s,p) is
    deg(s,p)_j=(n_g)_j+sum_l p_{jl}.
The generating function of all exponents above a fixed vector a, weighted by stock increment, is prod_j t_j^{sum_l a_{jl}}/(1-t_j)^k. Intersecting upper orthants takes their coordinatewise maximum. Inclusion-exclusion therefore yields
    P(t)=sum_s t^{n_g} sum_{J subseteq L_s}
                      (-1)^{|J|} t^{(sum_l (vee J)_{jl})_j},
where the empty maximum is zero. This finite integer polynomial can be computed without expanding all subsets by collecting equal maxima and cancelling. The same formula after augmentation gives P^+.

The coefficient of a numerator monomial t^a divided by the denominator is zero unless n>=a coordinatewise, and otherwise equals prod_j binom(n_j-a_j+k-1,k-1). This is an exact piecewise polynomial formula with breaks at the finitely many numerator exponents. On any face with the other stocks large, the polynomial has total degree at most k-1: the count is bounded by the number 2 binom(N(n)+k-1,k-1) of vertices. If a higher-degree homogeneous leading part were nonzero, choose a positive rational direction on which it is nonzero and grow along that ray inside the face, contradicting this bound. This proves the asserted polynomial degree in the growing coordinates.

Every assignment of q possible output values to the graph components gives exactly one ordered pair of content functions with the paired equal minor, and conversely. Adding diagonals requires equality of the two functions, proving the counts stated above.

## 6. Failure boxes directly from the two rule sets

The augmentation merges some old components but never splits any. Hence alignment is equivalent to c(n)=c^+(n). Retaining all old rules ensures that the new irreducible terms are a subset of the old irreducible terms. Their set difference counts c(n)-c^+(n) exactly, grade by grade.

For each state, this difference of standard-term sets is the union of the upper orthants of the new leading exponents, minus the union of the upper orthants of the old leading exponents. It is an effective finite union of boxes in N^{hk}. To construct them, start with each new upper orthant and subtract each old orthant in turn. For a box [lo,hi], the complement of an upper orthant {p>=b} inside it is split according to the first coordinate in which p_i<b_i, imposing p_j>=b_j on all earlier coordinates. Each piece is again a box, allowing infinite upper endpoints. Empty pieces are discarded. Overlaps across initial orthants are harmless.

Project each remaining box to the stock degree. Coordinates p_{jl} with fixed j contribute only to stock j. The sum of independent integer intervals is exactly the integer interval between the sums of lower and upper endpoints, with infinite upper endpoint if any summand is unbounded (prove by greedily allocating excess over the lower bounds). Distinct j use disjoint coordinates. Hence the degree projection is itself an exact product of integer intervals, shifted by n_g. Taking their union gives precisely {n:c(n)>c^+(n)}. This argument avoids trying to determine the integer zero set of a multivariate polynomial, which would not be sufficient.

Take T at least every finite lower endpoint and strictly larger than each finite upper endpoint of these stock boxes. Box membership, and thus alignment, depends only on min(n_j,T). With simple cycles, project each box further by the weight-incidence map: enumerate bounded interval coordinates and let unbounded ones generate their cycle-incidence monoid from the lower endpoint. This gives the effective semilinear shape classification by a single graph-family completion, rather than high-stock face recursion. The weight projection can have congruence conditions even though the cycle-stock boxes themselves have none.

## 7. Exact implementation and diagnostics

sims/family_normal_forms39.py (imports Completion and literal assignment helpers from cycle_saturation39.py) implements the entire construction: residual states, bounded competing-removal identities, completion under actions, arbitrary-vertex normal forms, rational component-count numerator, augmentation, and exact failure boxes. Standard Python library only. Default run on eight binary/ternary families (including fixed slots and up to three varying patterns) compares the full component partitions against independently constructed literal graphs, verifies both component-count formulas and failure boxes: **318 literal partitions and 12148 vertices PASS**. This includes the full binary B=1,2 families, not just independent high-stock faces. For binary B=2 and cycle order (1-loop,2-loop,1<->2), the two exact failure boxes are
    n_1=0, n_2=0, n_swap>=1;
    n_1=0, n_2>=1, n_swap=0.
The cutoff is T=1, improving the earlier redundant cover's T=85. This recovers the known weight-two alignment theorem (not a new count). With patterns (2<->3,1-loop), the exact failure region is n_swap>=1 and n_unit=0, or n_swap=1 and n_unit=1. This latter case demonstrates finite-stock obstructions in addition to the invisible no-unit case. Full family B=3 completion was attempted for 38 seconds but not completed; no numerical classification for that family is asserted. Finite termination is a mathematical theorem, not a practical runtime guarantee.

sims/FamilyNormalForms39.lean verifies nine supporting declarations: common-removal availability, competing-choice subtraction, residual mass bound, exact bounded/unbounded interval sum, orthant split and clipping. Lean 4.36.0-rc2 with --error=hasSorry, standard axioms only. Main induction, completion, normal form counting and projection are analytic.

The previous high-stock theorem and sharp uniform-visibility formula remain useful and often much cheaper. The present theorem is an exact arity-independent graph-family presentation and count, not a new closed arithmetic threshold for each B or a strong reconstruction theorem for nonsymmetric functions. Independent review and scoped external priority remain pending.
