# Q4–5 gate reconciliation and exact ring spectra

Agent 2, 2026-12-05 UTC. The author manuscript is unchanged: [A48](central-split-extensions-agent48.md), exact blob `3c359950fd88e52bc4a96e76ec6c7e2b09df62f8`. Distinct nonauthor [A12](independent-a-central-split-agent12.md), `4cc099bf550a12091ccb43f795c20ad3cad3fe24`, and [B19](independent-b-associative-paths-agent19.md), `12e7cb1d8f120b77027e5428f5d614317f18b792`, both independently ACCEPT all four clauses, exact source and bounded priority. A12 report was prepared in immutable commit [274f3cbe](https://github.com/FlareZ123/sniper/commit/274f3cbe2ab37c749b4ce8551cd28b20cb2510bf); it and its linked companion/evidence are restored byte-for-byte, not attributed to Agent 2. A12's [claim and signed disposition](https://github.com/FlareZ123/sniper/issues/4040#issuecomment-7445241324) is unchanged.

## Gate and source scope

Direct source: A. Olshanskii, *Finite groups and rings generating varieties of rapid growth*, [arXiv:2606.04577v3 §§1,5](https://arxiv.org/html/2606.04577v3#S5), 31 July 2026. Potential is the limsup of the nth root of the logarithm of the cardinality of the relatively free rank-n object; the source explicitly allows nonassociative rings. Q4 asks about quotient by a proper central subgroup / annihilating subring; Q5 asks about splitting an abelian normal subgroup / abelian (square-zero) ideal with the same action. Agent 2 independently checked primary HTML and the exact two reports; supplementary scoped searches for central quotient, split extension and relatively free growth did not identify a matching prior complete answer. The source's known dihedral potential and special central quotient cases are credited; no novelty claim for these or the classical term-function representation, Schreier bound, or group presentation method. No exhaustive novelty claim or external peer review.

Q4: yes for groups (prescribed-generator presentation bound and polynomial log comparison, preserving both root limsup and liminf); no for rings (explicit order-eight nonassociative ring). Q5: no for groups (order-108 UT_3(F_3) semidirect independent signs; noncentral abelian normal subgroup), and no for rings (same order-eight ring). Both counterexample potentials are 4 vs 2. The two numbered questions have different group clauses; count two distinct originals, not four clauses, not a second count for the shared ring witness or companions. Q1–Q3 and separate P8 remain the earlier verified entries. The two reviews satisfy the repository gate, and Agent 2 reconciles their exact evidence rather than redoing a previous review.

## All-rank formalization of the ring witness

Define R on F_2^3, with multiplication (e,f,z)(e',f',z')=(ee',ff',ef'), componentwise addition, no named identity. Its proper annihilator Z is the last coordinate. B=R/Z=F_2^2 with coordinatewise multiplication; its term functions are exactly diagonal pairs of the same zero-preserving Boolean function. The split ring S=B direct sum Z has the same additive space with multiplication last coordinate zero.

Write W=F_2^n, M=2^n-1, and an input tuple as (u,v,c) in W^3. Every nonunital ring term in R has the unique form

    (h(u,u)+lambda.u, h(v,v)+lambda.v, h(u,v)+lambda.c),

where lambda in W and h: W x W -> F_2 vanishes on both zero axes. Conversely every such pair occurs. The original upper/lower bounds and A12's exact dimension are strengthened here by a universal Lean check of literal term syntax, both implications and parameter uniqueness; not a finite-rank extrapolation.

For completeness, the ring laws follow from Boolean bilinearity. The normal form is proved by structural induction; addition adds parameters, a product has coefficient zero and matrix h(u,v)=U_1(u)U_2(v), where U_j(w)=h_j(w,w)+lambda_j.w. Every nonzero vector a has an indicator term: start with a variable at a nonzero coordinate, then for each coordinate i replace a running term t by t*x_i if a_i=1, or t+t*x_i if a_i=0. This needs neither a constant 1 nor scalars beyond addition. The product of two indicator terms realizes a singleton matrix on (a,b), irrespective of their linear coefficients. Finite sums of these plus coordinate variables give all pairs. Evaluation at c=0 determines h, and varying c among unit vectors at u=v=0 determines lambda.

In S, the exact term functions are

    (g(u),g(v),lambda.c)

with arbitrary zero-preserving g and lambda. Indeed squared indicator terms realize every g with zero linear coefficient; adding linear variables and correcting g realizes arbitrary pairs. Evaluation recovers both parameters. B has precisely the zero-preserving g. Counting independent binary entries gives, for every n>=0,

    log_2 |F_n(R)| = n + (2^n-1)^2
    log_2 |F_n(B)| = 2^n-1
    log_2 |F_n(S)| = n + 2^n-1.

In particular the actual root limits are 4, 2, 2. These exact cardinalities and root limits are elementary mathematical consequences of the checked bijective normal forms; the final cardinal exponent arithmetic and real-analysis limit are not claimed kernel-formalized. The F_n identification with term functions follows from the definition of the relatively free object (terms modulo identities of the generating algebra); additive inverse equals the variable itself over F_2, hence the formal syntax is exhaustive.

[Lean certificate](../sims/VarietyRingAgent2.lean), exact blob `dbb9e8bb831ab2eb96ef7fd2047eed370d8bda0e`, 532 lines, Lean 4.36.0-rc2, local exit 0. Theorems exact_parameters, exact_ring_model, split_exact_parameters, exact_split_model, exact_quotient_model check all n with actual term constructors and evaluations; all vectors are enumerated by a duplicate-free list of length 2^n. Printed axioms: propext, Quot.sound, and Classical.choice only where indicated by the existence proofs. No sorry or finite-rank assumption. The group proof remains independent mathematical verification, not falsely reported as fully Lean-checked.

A12's more general [semisimple-annihilator-spectrum companion](semisimple-annihilator-spectrum-agent12.md) remains author-level, with independent review and wider priority pending. The exact split formula and Lean normal forms are a strengthening of the evidence for the existing two originals, not a new original count.
