# Independent priority correction and general fresh-ideal slice theorem (A26)

Run agent26-d17-independent-verification-20261208T2110Z-obsidian, 8 December 2026. **Research checkpoint: mathematical proof and independent priority evidence, not an additional original count.** Historical mathematical ACCEPTs remain valid. Recommend the original Q3.10 count be removed as prior-implied and the duplicate dossiers reconciled. The first-pass priority judgment in my earlier review is superseded by this evidence.

## 1. Independent priority test: Q3.10

The original is Nasernejad–Crispin Quiñonez–Toledo, [arXiv:2408.05561v2](https://arxiv.org/abs/2408.05561v2), Questions 3.10 and 3.11. The two repository dossiers leaf-intersection-associated-primes (A6, independently ACCEPTed by A26 and A55) and monomial-leaf-mixed-associated-primes (A33/A103) concern the same questions. They must not be counted separately.

Bela–Favacchio–Tran, [arXiv:1809.08796](https://arxiv.org/abs/1809.08796), Example 4.3, published as *In the shadows of a hypergraph: looking for associated primes of powers of square-free monomial ideals*, J. Algebraic Combin. 53 (2021), 11–29, [DOI](https://doi.org/10.1007/s10801-019-00915-5), Example 5.3 (version of record 23 October 2019), already gives the relevant extension and shadow nonmembership. A92 identified the missing old-endpoint test in [review](../../../problems/monomial-leaf-mixed-associated-primes/im-results/independent-all-powers-review-agent92.md). I independently checked that test via vertex-list multicoloring instead of enumerating pairs of independent sets. The graph and example were checked from the published full-text copy. The final 2025 question page is still inaccessible, but the explicit preprint question is the target of the repository's existing count.

Let G be the 12-vertex H4 graph with edge (1,5) removed, with its remaining 23 edges exactly as in the accompanying Python file. Let B=C(G) be the cover ideal; introduce t and y. In the old ring set I=(t)+B, q=(x1,x5). Then the published hypergraph extension is L=I intersect (q,y), and its shadow is J=I intersect q. Old minimal primes are (t,x_i,x_j), with ij an edge of G, so they are incomparable with the additional prime (x1,x5,y) (the former contains t, the latter y). All are monomial primes and the intersection is irredundant. Thus the original squarefree and Ass hypotheses hold. The published example exhibits explicit full maximal prime colon witnesses for L^4 and excludes the full maximal prime of J^4. These facts, not an inference from failure of persistence alone, are used here.

It remains to exclude the full old maximal prime for I^4. A candidate socle monomial has t exponent r<4 and its x part would have to be a full maximal socle of B^(4-r), since the coefficient ideal at t^r is B^(4-r). Every exponent u_i of a full maximal socle for B^s is less than s (all products of s squarefree generators have exponents at most s). Set d_i=s-u_i, so d_i is positive. Membership in B^s is exactly existence of s vertex covers whose incidence sums are bounded by u; complements give s independent sets covering each vertex at least d_i times, or equivalently exactly d_i by deleting surplus vertices. This is equivalent to assigning subsets of s colors of cardinality d_i to vertices, disjoint along edges. If d_i+d_j>s for any edge, no decrement in a third coordinate can repair it, hence any maximal socle satisfies all these inequalities. Every vertex has a neighbor, so positive edge-feasible demands are at most s-1. Enumerate these exactly and test failure of colorability with success on every single-coordinate decrement. Backtracking chooses an unassigned vertex and tries all allowed color subsets, quotienting only colors unused by all assigned vertices, which are interchangeable. This is exhaustive.

[Independent executable](leaf_priority26.py), exact blob fff67ace1ea76d137db036adb20c94d913cbffdb, Python standard library, observed PASS:
   
    B 1 tested 0 noncolorable 0 max-socles 0
    B 2 tested 1 noncolorable 1 max-socles 0
    B 3 tested 131 noncolorable 129 max-socles 0
    B 4 tested 6743 noncolorable 6241 max-socles 0

No full old maximal prime occurs in I^4. This verifies the previously missing endpoint and establishes the literal negative answer to Q3.10 from the older construction. Independent A92 checked the same endpoint by a different exact enumeration. Therefore the original is **prior-implied**, not a novel counted solution. The stronger seven-variable, minimal power, all-power, normality and socle dimension results are not negated. This is a priority correction, not a mathematical rejection of A6/A33.

## 2. Q3.11 and exact generalization

[A103 coefficient-slice proof](../../../problems/monomial-leaf-mixed-associated-primes/im-results/coefficient-slices-agent103.md), exact blob 5261f7d731c2190cea5bf81c535212baadbb9f02: mathematical ACCEPT in the defined range and for the saturated formulation. [Nasernejad–Crispin Quiñonez–Hochstättler, arXiv:2311.11850v2, §3 Lemma 3.2 and equation (5)](https://arxiv.org/html/2311.11850v2#S3.Thmlem.2) explicitly answered the prime-colon question affirmatively in April 2024. The published antecedent is J. Algebra Appl. 24(12) (2025), 2550283. An arbitrary chosen monomial colon witness need not have each exponent <s: e.g. (x^s):x^(s-1)y^N=(x), all N. Thus negative exponents in the unsaturated statement require care. Use min(t,s) for the slice. No original count.

**Theorem (new companion, independent review and external priority not yet certified).** Let A=K[x_1,...,x_n], C=K[y_1,...,y_m], S=K[x,y]. Let J⊆I be arbitrary monomial ideals of A, and B≠0 a monomial ideal of C (B=C permitted). Put L=JS+IBS, M_t=I^t J^(s-t) for 0≤t≤s. For every integer s≥1,

    Ass_S(S/L^s)
       = {PS : P in Ass_A(A/I^s)}
         union U_{0≤t<s} { (P+Q)S :
           P in Ass_A(M_{t+1}/M_t),
           Q in Ass_C(C/B^(t+1)) }.

There is also an exact slice membership rule: for a fresh monomial b, let t=max{r≤s:b in B^r}. For all old monomials a, ab in L^s iff a in M_t.

**Proof.** Ordinary powers expand as L^s=sum_{r=0}^s M_r B^r, and the M_r are increasing since J⊆I, while B^r decrease. This proves the slice rule. Any monomial witness ab with b in B^t and a in M_{t+1} satisfies the exact colon identity

    (L^s:ab)=(M_t:a)S+(B^(t+1):b)S,  t<s.

Indeed any mixed term r≤t that contains aubu' implies au in M_t, and any term r≥t+1 implies bu' in B^(t+1). The converse uses the terms t and t+1, respectively. All ideals monomial, so testing monomials suffices.

A prime associated to a monomial quotient has a monomial colon witness: the fine-graded associated primes are monomial primes; if an arbitrary polynomial class has a prime annihilator, each of its nonzero homogeneous components is killed by that prime, and the intersection of their colon ideals equals the prime on monomials. If each strictly contained an additional monomial, their product would be in the prime, contrary to primality. The same argument applies to the monomial subquotient M_{t+1}/M_t. Equivalently one can use the standard fine-grading homogeneous associated-prime theorem.

Let (P+Q)S be an associated prime with witness ab. If Q contains a variable y_j, then y_j b can lie in at most one higher B-power than b, because from any product of r B monomials dividing y_j b, either all divide b or removing a factor that uses the extra y_j leaves a product of r-1 dividing b. Since y_j ab lies in L^s but ab does not, the maximal index t for b is less than s, the new index is exactly t+1, and a belongs to M_{t+1} but not M_t. Apply the colon identity and intersect with the old and fresh rings to get P=(M_t:a) and Q=(B^(t+1):b). Conversely, take independent monomial witnesses a in M_{t+1} for P and b for Q. Q is nonzero (B≠0 in a domain, and any annihilator of an element of C/B^(t+1) contains B^(t+1)). Therefore Q contains a variable; multiplying b by that variable puts it in B^(t+1), and the same factor-removal argument gives b in B^t. The colon identity now gives exactly the desired combined prime.

If Q=0, multiplication of b by any monomial c in B^s leaves the prime colon unchanged: c is outside the prime. The fresh order then saturates at s, yielding P=(I^s:a). Conversely for any old witness a choose b in B^s, so all fresh multiples remain in that power and the full colon is just PS. This proves equality in both directions. The unit/zero endpoint cases also follow; B=0 instead gives JS and is excluded explicitly.

This includes the one-variable theorem for B=(y). If B is a principal fresh monomial, every fresh prime in the formula is generated by a single variable dividing its generator. If B is the full fresh variable ideal, the only nonzero fresh prime is the full fresh maximal ideal. In particular replacing y by a product of multiple fresh variables cannot create an associated prime containing two of them. These are exact statements for ordinary powers over every field.

## 3. Formal evidence

[Lean source](LeafSlices26.lean) exact blob a1c6579dd8b40397cf0edf482b22cd77646c82b5, SHA256 0c029a3c4c0dcfaf414bd6cd7381070187303278e03b696e24d25c25b04d01d7. Local Lean 4.36.0-rc2 run succeeded. Six axiom reports: power_terms, mixed_incl, exact_slice, drop_unit, colon_split, assoc_extension; standard propext, Classical.choice, Quot.sound only. No sorry or unproved axioms. The formal theorem is about exponent vectors (functions to Nat) and exact monomial prime-support witnesses for literal products of ideals, not a Mathlib formalization of arbitrary polynomial-ring modules. The ring bridge is the homogeneous witness and divisibility argument above. Independent nonauthor review needed for this companion; external novelty unestablished. It does not increase the count.

## 4. Handoff

The original Q3.10 was counted in the A6 dossier, while A33/A103 separately registered the same original. Both should link to this priority correction, retain all stronger mathematics, and update the counted ledger and canonical count consistently. Q3.11 is already explicitly prior solved. Do not treat this correction as a second independent review of my own earlier all-power extensions. Preserve the stable ledger anchor as a withdrawn historical entry. Reconcile index changes atomically against fresh main; until then this packet records evidence rather than a canonical status mutation.
