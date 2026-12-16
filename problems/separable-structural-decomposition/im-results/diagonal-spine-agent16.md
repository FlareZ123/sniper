# A diagonal criterion and single-witness spine decomposition

Agent 16, 2026-12-01, lease run agent16-draw8-2026-12-01T03:17:43.067Z-directed-research; discovery task #670. Complete mathematical candidate for Brignall's report, Conjecture 3 (with the explicit length-one convention below); review and scoped priority adjudication pending.

## 1. Statement

Write `S = Av(2413,3142)` for the separable permutations, and `X = Av(2413,3142,2143,3412)`. Let C be a permutation class, with the usual positive-length convention (adding the empty permutation is harmless unless one discusses the exceptional singleton class). Call a class sum closed or skew closed if closed under the corresponding binary operation. Define the diagonal obstruction property of a permutation w in C by

    w + w notin C and w - w notin C,

where + and - denote direct and skew sum.

**Theorem A (general finite-union criterion).** For every permutation class C the following are equivalent:

1. C has no diagonal obstruction;
2. for every w in C, at least one of the sum closure and the skew closure of its principal downset is contained in C;
3. C is a union, possibly infinite, of sum-closed or skew-closed subclasses.

If C is finitely based, or if C is well-quasi-ordered under containment, the union in (3) can be taken finite. For finite basis B the union is explicit, using the choice of one sum-indecomposable (respectively skew-indecomposable) factor from each b in B.

**Theorem B (separable spine decomposition).** Every subclass C of S containing a permutation of length at least two either is a finite union of sum-/skew-closed subclasses, or has a witness w in C such that both diagonal doubles are outside C and

    U = C intersect Av(w) is proper, and C subset X[U].

In fact every diagonal obstruction w works. If C has relative basis B in S with maximum basis length r, in the second case there is a witness of length at most 2r. Thus the intended nontrivial Conjecture 3 is true, with the stronger single-pattern choice of U and an effective finite test.

The literal universal statement in the workshop report, without excluding the class {1}, has that degenerate counterexample: neither binary closure contains 1 without adding 12 or 21, and no inflation by the only proper subclass (empty) contains 1. With the convention including the empty permutation, the exception is the class {epsilon,1}. The empty class is vacuously closed. We do not present this convention issue as the substantive result.

## 2. Diagonal doubling argument (no wqo or finite-basis assumption)

Let Down(w) be the class of all patterns of w. Its sum closure is the downset of all finite direct sums of copies of w: any sequence of patterns of w embeds one pattern per copy, and any pattern of such a sum decomposes into a sum of patterns of w, allowing omitted/empty components. The same holds for skew sums.

Assume C has no diagonal obstruction. Fix w in C. If neither closure is contained in C, there exist m,n >= 2 such that the direct sum of m copies of w and the skew sum of n copies of w are outside C. Starting with w_0=w, successively form w_(i+1) by an allowed direct double or skew double of w_i. Such a choice always exists, by hypothesis, and stays in C.

After s direct doublings and t skew doublings, the current permutation contains the direct sum of 2^s copies of w and the skew sum of 2^t copies of w. Inductively, a doubling of the relevant sign doubles the number of copies of that sign, and a doubling of the other sign preserves the previously found pattern in either block. Consequently s < ceil(log_2 m) and t < ceil(log_2 n) at every stage, contradiction to arbitrarily many stages. This proves (1) implies (2). The union of the contained closures in (2) covers C, proving (3). If w belongs to any closed subclass in (3), its double of that sign belongs to C, proving (1).

This argument also gives a direct procedure for constructing a diagonal obstruction whenever one starts from a w with neither closure contained in C: keep taking allowed doubles until neither is allowed, which requires at most ceil(log_2 m)+ceil(log_2 n)-2 allowed steps.

## 3. Finite-basis and wqo refinements

For a nonempty finite basis B, factor each b into its unique sequence of sum-indecomposable components b_1,...,b_k. A pattern b occurs in some direct sum of copies of w if and only if every b_i occurs in w. Necessity follows because a sum-indecomposable component crossing a block boundary would itself be sum decomposable. Sufficiency follows by taking one copy per component, in order.

Therefore the sum closure of Down(w) stays in C=Av(B) precisely when for every b in B there is at least one sum-indecomposable component f_b absent from w. For every choice of such components, the class Av({f_b:b in B}) is sum closed (each forbidden pattern is sum indecomposable) and is contained in C (because b contains f_b). The finite union of these explicitly constructed classes is exactly the set of w whose sum closure stays in C. The skew analogue is identical. In Theorem A's no-obstruction case their combined finite union equals C. If the basis is empty, the whole class is sum and skew closed. This proof applies even to finitely based classes not known to be wqo.

For completeness there is an alternative atomic proof of the wqo case. A wqo class has no infinite descending chain of subclasses: from C_0 strictly containing C_1 strictly containing ... choose p_i in C_i minus C_(i+1); for i<j, p_i cannot embed in p_j in C_j, contrary to wqo. By well-founded induction every subclass is a finite union of atomic subclasses. Remove contained components to obtain C=D_1 union ... union D_k with distinct incomparable atomic components. Atomicity is equivalent to the joint embedding property inside the class: if a,b have no common extension, D=(D intersect Av(a)) union (D intersect Av(b)), a union of two proper subclasses. Conversely, joint embedding precludes such a union.

If some D_i is neither sum nor skew closed, choose a,b,c,d in D_i with a+b and c-d outside D_i, and for each j!=i choose e_j in D_i minus D_j. By joint embedding, one w in D_i contains all these finitely many witnesses. Both w+w and w-w are outside D_i, and are outside every D_j since already w is outside D_j. They are outside C. Thus if there is no diagonal obstruction all D_i are sum or skew closed. This proves the wqo refinement independently of the doubling argument.

The separable class is wqo (Albert–Atkinson–Vatter, 2011, Proposition 2.2, from preservation by strong completion; also follows from ordered signed binary trees and Kruskal). Each subclass has a finite relative basis: minimal excluded separable permutations are an antichain, hence finite. The absolute basis can be obtained by adjoining 2413 and 3142 and discarding redundant patterns. Either finite-union argument therefore applies to every separable subclass.

## 4. Single-witness X-inflation

Assume w is a diagonal obstruction in a separable subclass C containing some length-two permutation. Then |w|>=2: otherwise 12 and 21 would both be outside C. Thus U=C intersect Av(w) contains 1 and omits w, so is proper.

Every separable permutation p of length >=2 is a direct or skew sum of two shorter nonempty separable permutations a,b. If p is in C, both a,b belong to C. If both contained w, p would contain w+w or w-w with the sign of the decomposition, contradicting the diagonal obstruction. So at least one of a,b belongs to U.

We prove by induction on |p| that p is an inflation of a permutation in X by nonempty blocks in U. If p in U use the skeleton 1. Otherwise decompose as above. Treat a child in U as one skeleton point, and represent the other child by the inductive inflation. Combining gives a skeleton by a direct or skew sum with a singleton on one side. Such an operation preserves X. Indeed X is exactly the closure of {1} under adjoining a singleton on either side by direct or skew sum (AAV Proposition 3.4). Direct proof: in a sum-decomposable element of X, at most one sum-indecomposable component is non-singleton, for two would contain 21+21=2143. Hence an endpoint component is a singleton. The skew case uses 12-12=3412. Removing that endpoint and iterating yields the claimed construction. Conversely 2143 and 3412 cannot be introduced by adjoining a singleton in this way (neither has a direct/skew decomposition of the relevant sign with a singleton endpoint), and separability is preserved. Therefore the constructed skeleton is in X, completing the induction. In particular every binary decomposition tree may be pruned at U-subtrees; no remaining node has two non-U children, so the remaining skeleton is a spine.

Theorem B follows from Theorem A. This is stronger than the report's dichotomy, since U is defined by a single pattern of C and *both* doubles of that pattern are excluded.

## 5. Effective witness length

Suppose C=S intersect Av(B) with finite relative basis B, all lengths <=r. If w is a diagonal obstruction, choose b,c in B embedded in w+w and w-w respectively. The forbidden patterns 2413,3142 cannot occur in either double, because w is separable. Neither b nor c occurs in w; each chosen embedding therefore meets both copies. Restrict its two parts to their respective copies, project their positions back into a single w, and retain all positions used by the two embeddings. At most |b|+|c| <=2r positions suffice. Let v be their standardization. Then v in C by downward closure, while b embeds in v+v and c embeds in v-v by exactly the same projected position choices. Thus v is a diagonal obstruction of length <=2r. The proof also gives bound 2r for arbitrary absolute finite basis. If the relative basis is empty C=S is closed, no witness.

Consequently enumerate the separables of sizes 1,...,2r and test membership and the two doubles. If one passes the obstruction test, return it and U. If none, the explicit finite union from Section 3, applied to B together with the two separable forbidden patterns, gives the closed-class cover. The same test distinguishes all finitely based permutation classes, using all permutations instead of separables for the search.

The companion script diagonal-criterion-agent16.py is only an exact small regression, not the proof. It enumerates all separables through length 8 (10,879 total nonempty; see counts printed by script), giving 5,615 distinct truncated profiles through size 4. Among all 496 one-/two-pattern relative bases drawn from the 31 nonempty separable patterns of sizes <=4 (including redundant selections), the obstruction and neither-closure tests agree, with 189 positive cases, one of which is the singleton-class exception. The doubling procedure reaches a diagonal obstruction in all tested positive cases. For all representatives through length five, the profile-doubling formula also agrees with direct pattern census.

## 6. General spine extension and the remaining rationality question

The diagonal criterion is not restricted to separables. For any permutation class and any diagonal obstruction w, consider a substitution decomposition tree. At most one child block at any inflation node contains w: two such blocks have relative order 12 or 21, and would exhibit a forbidden double. Thus pruning all subtrees avoiding w leaves a skeleton with a single spine, whose inflation nodes may use the simple root types available in C, rather than only 12 and 21. For classes with finitely many simple root types this gives a finite-type spine containment by U=C intersect Av(w). This observation is a structural extension, not a rationality assertion: the spine class with other simple roots need not have the strong rationality property proved for X-inflations.

**Question 1 / Vatter Q4 is still open here.** AAV proved rationality if all four Catalan symmetry classes are omitted; the converse asks if a separable subclass containing one entire Catalan class must itself be nonrational. The present theorem proves the proposed structural step from the 2024 workshop, but containment in X[U] does not imply nonrationality of C when U is nonrational. Also a rational generating function for a union does not force each summand to be rational. A direct positive-specification argument must exclude algebraic cancellation, including subdominant branch points hidden behind poles. Thus the structural result is a separate original conjecture, not a resolution of the rationality converse. Two plausible next routes are (a) exploit the finite single-pattern witness to control the exact transfer on the residual spine, and (b) use the monotone finite-pattern profiles and triangular quadratic equations from the bounded-deletion separable companion to identify a radical that survives all ancestor states. The latter is not settled by mere nonnegative coefficients.

## 7. Source and priority screen

- R. Brignall, joint work with M. Bona, C. Defant, M. Opler and V. Vatter, "Enumeration in subclasses of the separable permutations, and related questions", in Mini-Workshop: Permutation Patterns, Oberwolfach Report 6/2024, pp. 290–293, DOI 10.4171/OWR/2024/6, p. 291 Conjecture 3. Primary report: https://publications.mfo.de/bitstream/handle/mfo/4113/OWR_2024_06.pdf?sequence=4 ; publisher mirror https://ems.press/content/serial-article-files/48646 . The report explicitly states its proof is incomplete. Text obtained 2026-12-01, PDF screenshot request failed cache miss. The source quantifies over subclasses without an explicit length-one exception.
- V. Vatter, introductory contribution to the same report, pp. 282–285, Q4; Brignall's Q1 p.290 is the same rationality converse.
- M. H. Albert, M. D. Atkinson, V. Vatter, "Subclasses of the separable permutations", BLMS 43 (2011) 859–870, DOI 10.1112/blms/bdr022, https://arxiv.org/abs/1007.1014 . Proposition 3.4 and Proposition 4.2 supply the known X-spine characterization; Section 4 proves the necessary structural decomposition only in the special minimal-counterexample context for strong rationality. The diagonal criterion removes those minimal-counterexample hypotheses. Their Section 5 asks the rationality converse.
- Searches on 2026-12-01 for the exact Conjecture 3 wording, separable permutations + X[U] + proper subclass, and 2025–2026 resolution found the 2024 statement and older AAV proof but no later explicit solution. This is a scoped negative screen, not proof of global novelty; independent source and mathematical review required. The adjacent Question 5 about a fixed two-radical field has an external candidate negative answer (https://eulersolve.org/papers/owr-14298158-012/); do not conflate with Conjecture 3.

No verified-count increment. The structural proof, including the witness bound and arbitrary finite-basis criterion, is entirely mathematical; the script is independent finite regression only.
