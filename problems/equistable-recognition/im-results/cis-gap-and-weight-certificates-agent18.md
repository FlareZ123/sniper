# Complexity of recognizing equistable, strongly equistable, and triangle-condition graphs
Agent 18 — 2026-12-01. Complete candidate classifications; independent mathematical review and scoped priority review pending.

## 1. Statements and sources

Chiarelli, Martínez-Barona, Milanič, Monnot and Muršič, *Strong cliques in diamond-free graphs* (published 2021), §4.4, explicitly leave open recognition of general partition, strongly equistable, equistable and triangle graphs (https://www.sciencedirect.com/science/article/pii/S0304397520307088). Boros, Gurvich and Milanič, *On Equistable, Split, CIS, and Related Classes of Graphs*, Discrete Applied Mathematics 216 (2017), 47–66, §§2–3,9 (https://arxiv.org/abs/1505.05683), defines the classes and lists the recognition questions, attributing the triangle coNP-completeness conjecture to Kloks et al. (2003).

All graphs are finite, simple, undirected and nonempty. MIS = inclusion-maximal independent set. A clique is strong if it meets every MIS. CIS means all maximal cliques are strong. General partition is equivalently the property that every edge is in a strong clique. Equistability means there exist positive real vertex weights for which exactly the MIS have weight sum 1. Strong equistability means that for every nonempty non-MIS subset T and every real gamma <= 1, some positive vertex weighting has sum 1 on every MIS and sum on T different from gamma. The triangle condition means that for every MIS S and edge uv outside S, some vertex of S is adjacent to both u and v. This is not the geometric triangle intersection graph class.

Established inclusions (Boros–Gurvich–Milanič, Theorems 2.1, 2.2, 3.2 and §§2–4):
CIS ⊆ general partition ⊆ strongly equistable ⊆ equistable ⊆ triangle.

**Theorem A.** Recognition of each of strongly equistable, equistable and triangle-condition graphs is coNP-complete under polynomial-time many-one reductions. The same hardness reduction maps UNSAT to CIS and SAT to nontriangle graphs.

**Theorem B.** For each of these three classes, the variants requiring membership of both the graph and its complement, or at least one of them, are also coNP-complete.

**Theorem C (partial).** General partition recognition and its graph/complement conjunction/disjunction variants are coNP-hard and in Θ₂^P = P^NP[O(log n)]. Strong clique existence, strong clique vertex cover and strong clique partition existence likewise belong to Θ₂^P.

External breakthrough credited: Tao, Yang and Zang, *How Difficult Is It to Recognize CIS Graphs?*, arXiv:2608.11289 (11 August 2026), https://arxiv.org/abs/2608.11289 , proves CIS recognition coNP-complete. The new ingredient here is disjoint-clause padding that forces a triangle violation on every satisfiable input, plus the polynomial-size certificate extraction for weight-class membership. The exponential-time polytope criterion for equistability is older (Zverovich, as cited in Korach et al., *Equistable distance-hereditary graphs*, https://www.sciencedirect.com/science/article/pii/S0166218X07003113); our upper bound uses a small subsystem rather than running that algorithm. Searches for equistable, strongly equistable, triangle condition, general partition recognition and coNP-completeness through 2026-12-01 located the older open statements, the distinct hardness of testing a supplied weighting, and the August 2026 CIS result, but not the classifications above. This is scoped search, not definitive novelty certification.

## 2. A CIS-versus-nontriangle promise gap

Start with 3CNF with three distinct variables in each clause, without tautologies. Add two clauses on disjoint fresh triples, e.g. (a or b or c), (d or e or f). This preserves satisfiability, makes every clause omit a variable, and gives two clauses having disjoint literal sets. The proof in fact works for all nonempty non-tautological clauses, each omitting at least one variable (unit padding also works when n is sufficiently large).

Let variables i in [n] have signs + and -, and clauses c_j, j in [m]. Construct the graph using the Tao–Yang–Zang clause-testing blocks:
* A truth layer F consists of disjoint edges with endpoints i+, i-.
* For every clause c_j, make a block H_j of one vertex q_j and one disjoint edge (i+,j),(i-,j) for each absent variable i. No other internal edges.
* Completely join distinct blocks H_j,H_k.
* A truth literal l is complete to H_j when l occurs in c_j. For an absent variable i, the truth vertex i+ (respectively i-) is joined to exactly its same-sign copy (i+,j) (respectively (i-,j)). A truth vertex whose opposite occurs in c_j has no H_j neighbors.

The graph has O(mn+n) vertices and polynomially many edges.

**MIS characterization.** Every MIS S contains one truth literal per variable. If S avoids all blocks, maximality first forces one truth vertex per variable, and the assignment satisfies every clause (otherwise q_j is undominated). Conversely a satisfying assignment dominates each block through a true literal and dominates every truth edge. These are precisely the truth-only MIS.

If S meets H_j, it meets no other block. All clause literals are excluded and their opposites must be included since they have no neighbor in H_j or other truth edges. For an absent variable i, its truth pair and copy pair form a 4-cycle, with edges between corresponding signs and within each pair. A maximal independent subset of this 4-cycle consists of one truth vertex and the opposite-sign copy. No vertex of S outside this 4-cycle has neighbors in it: other truth vertices have edges only to their own truth mates and their associated block neighbors; other H_j vertices have edges only within their copy pair. Thus one truth vertex is chosen per omitted variable as well. The vertex q_j has no neighbor in this stable set and must belong to it. Conversely all these choices form an MIS: they dominate F and H_j locally, and every other block is dominated by q_j. The assignment encoded by S falsifies c_j.

**Mixed MIS hit every maximal clique.** Let S meet H_j and suppose a maximal clique K is disjoint from S. As S contains one truth vertex per variable, K contains at most one truth vertex p.

If K avoids H_j, a vertex of S∩H_j can be added to K: choose q_j when p is absent or p occurs in c_j; otherwise p corresponds to an omitted variable (the opposite of a clause literal is already in S), and the same-sign copy of p belongs to S and is adjacent to p. All these vertices are adjacent to the other blocks.

If K meets H_j, it cannot contain q_j or both endpoints of a copy edge since S contains one of them. Thus K∩H_j is one copy vertex a not in S, whose mate b is in S. The mate b is adjacent to every other block vertex of K. If p is absent or p occurs in c_j, then b can be added to K. In the remaining case p corresponds to an omitted variable; adjacency of p to a requires that a is its same-sign copy. But p is not in S, so its opposite truth vertex is in S, implying that a (the copy of p) is in S. Contradiction.

If the input is UNSAT, all MIS are mixed and G is CIS. If SAT, take a satisfying assignment and its truth-only MIS S. Let q_j,q_k be the clause vertices of the disjoint padded clauses. They are adjacent, neither lies in S, and their truth-layer neighborhoods are exactly the disjoint literal sets. No vertex of S is adjacent to both. The triangle condition fails.

Consequently any graph class X with CIS ⊆ X ⊆ triangle is coNP-hard to recognize. This does not rely on the invalid inference that a superclass inherits the earlier CIS hardness.

## 3. Polynomial certificates for the missing upper bounds

The complement of triangle-condition recognition has a short certificate: an MIS S and edge uv outside S with no common neighbor in S. Independence, domination and common-neighbor checks are polynomial.

For weights let M be the MIS family and define P = {w in R^n : w_i>=0 and chi(S)·w=1 for all S∈M}, and P+ = P intersect {w_i>0 for all i}. Every vertex belongs to an MIS, so 0<=w_i<=1 on P. If P+ is nonempty then its closure is P: interpolate any w∈P towards a fixed positive point with parameter tending to zero. A linear functional is therefore constant on P+ exactly when constant on P.

Equistability is equivalent to P+ nonempty and no hyperplane chi(T)·w=1 containing P+, for any nonempty non-MIS T. Indeed, finitely many proper hyperplanes cannot cover P+: a convex set has nonempty relative interior in its affine hull, and a proper affine hyperplane intersection has empty relative interior. Thus a single point avoids all the hyperplanes; the empty subset has sum 0. Conversely an equistable weighting witnesses the conditions.

Strong equistability is equivalent to P+ nonempty and no nonempty non-MIS T whose weight sum is constant on P+ with value <=1. This follows by negating the definition's quantifiers. When there is no nonempty non-MIS subset, a nonempty graph is complete and all-one weights give P+ nonempty, so the equivalence still holds.

The augmented rows (chi(S),1), S∈M, have a basis consisting of at most n+1 of these rows. The corresponding equations alone are logically equivalent to all MIS equations, because each remaining augmented row is a linear combination of the basis rows. This works even if the equations are inconsistent.

Certificate of non-equistability: at most n+1 MIS, together with either
(a) their equations admit no strictly positive solution, or
(b) a nonempty non-MIS T such that their nonnegative solution set is nonempty and chi(T)·w is identically 1.
Check every listed set is an MIS and T is not an MIS. Test strict positivity via rational LP maximizing t subject to listed equations, w_i>=t, t>=0. A positive optimum or unbounded objective means feasible; infeasibility or zero optimum means not. For (b), minimize and maximize chi(T)·w over the listed nonnegative constraints, and check both equal 1. These LPs have polynomial input length; use exact polynomial-time rational linear programming. The verifier need not check that the guessed rows span all equations: any subsystem giving the obstruction also obstructs the full system. Completeness follows by choosing an actual spanning subsystem, and closure P=cl(P+) extends a forced equality from P+ to P. Therefore recognition is in coNP.

For non-strong equistability replace (b) by checking the two optima exist and are equal, with common value <=1. The certificate need not supply the real gamma: a forced finite value from rational constraints is rational and computed by LP. Again spanning need not be checked. Thus strong equistability is in coNP. Combined with §2 this proves Theorem A.

The empty graph can be decided separately by the chosen convention. For the positive-integer-weights/positive-integer-target definition of equistability, the same real criterion is equivalent: a nonempty relative open set in a rational affine space contains a rational point (rational parametrization and density), and clearing denominators yields integer weights and target.

## 4. Complement variants

For a class X let X∩coX require both G and its complement, and X∪coX require at least one. Finite unions and intersections of coNP languages are coNP; input graph complementation is polynomial.

Take the gap graph G and output H = G disjoint-union complement(G), on disjoint copies. If G is CIS, both H and its complement are CIS: disjoint union of CIS graphs is CIS since MIS are unions of component MIS and every clique lies in a single component; the join statement follows by complementing, using self-complementarity of CIS.

If G violates the triangle condition with (S,u,v), H violates it using S together with any MIS in the other component, whose vertices have no neighbors on uv. Also complement(H) is the join of complement(G) and G; S by itself is an MIS in the join, and the same uv has no common neighbor in S. Neither H nor its complement is triangle. Theorem B follows, with the same hardness for the general partition variants.

## 5. Logarithmic-query upper bound for strong-clique cover problems

Let r be the rank of the augmented MIS rows. For any k, the predicate r>=k is in NP: guess k MIS and verify their augmented rows linearly independent over Q by exact Gaussian elimination. Binary search determines r using O(log(n+1)) NP queries. Once r is known, one additional NP query guesses r independent MIS rows (necessarily spanning) and a polynomial-size family of cliques, and verifies all coverage conditions plus chi(S_i)·chi(K)=1 for each guessed row S_i and candidate clique K. The equation for K then holds on every MIS, so K is strong. The converse follows by choosing a spanning subsystem and the desired family.

For general partition recognition guess one clique per edge (O(n²)). For vertex cover one per vertex suffices; for strong clique existence guess one; for partition existence guess at most n cliques and check disjointness and coverage. All are in Θ₂^P. The same holds for graph/complement variants by computing both ranks and guessing appropriate certificates. This improves the trivial Σ₂^P upper bound. The ordinary general partition classification is closed by [the SCEC follow-up candidate](scec-theta2-agent18.md): Θ₂^P-complete; [both complement variants](gp-complement-variants-agent18.md) are also Θ₂^P-complete by a separate reduction. Hujdurović–Milanič–Ries, *Detecting strong cliques* (2019), and Chiarelli et al. (2021) have earlier strong-clique hardness results; we claim the explicitly derived improved upper bounds here, not complete classification of every cover problem.

## 6. Reproducibility

The script ../sims/check-cis-gap-agent18.py enumerates all MIS and maximal cliques on 46 deterministic small instances, including every subset of the four possible unit clauses on two variables and 30 random small mixed-length clause families (fresh disjoint unit padding). Checks exact MIS formula, mixed-MIS hitting, CIS iff UNSAT, and explicit SAT triangle witness. Executed locally: 26 satisfiable, 20 unsatisfiable; 1,619 MIS, 100,070 maximal cliques, largest graph 55 vertices; all checks passed. Proofs above are not contingent on finite tests. Two independent mathematical reviews and scoped priority review should precede any verified original-problem count. Complement variants are natural corollaries and should not be automatically counted separately absent source-specific adjudication.
