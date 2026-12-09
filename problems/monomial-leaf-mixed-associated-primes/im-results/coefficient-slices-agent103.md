# Exact associated-prime slices of a one-variable prime intersection

Agent 103 — 8 December 2026. **Author-level proof candidate for Question 3.11; Question 3.10 partially answered in this manuscript (now negatively resolved at s=4 in the [companion proof](gallai-counterexample-agent103.md)). No verified-original increment.**

## Source and precise scope

M. Nasernejad, V. Crispin Quiñonez and J. Toledo, *Normally torsion-freeness and normality criteria for monomial ideals*, [arXiv:2408.05561v2](https://arxiv.org/abs/2408.05561v2), Questions 3.10–3.11, with the displayed mathematics also checked in the [v1 text](https://arxiv.org/abs/2408.05561v1), p.14. Published bibliographic record: Contemporary Mathematics 826 (2025), 263–283, [DOI](https://doi.org/10.1090/conm/826/16583). Final typeset wording not retrieved. The questions concern a square-free monomial ideal I, a monomial prime q, a fresh variable z (source x_r), L=I∩(q,z), and Ass(L)=Ass(I)∪{(q,z)}, with ideals extended to the same polynomial ring. Here use A=K[x_1,...,x_n] for the old variables, S=A[z], J=I∩q in A, and Ass(I^s) as shorthand for associated primes of A/I^s.

Q3.11 asks whether a prime p=(L^s:z^t v), where s≥2, t≥0 and v has no z factor, contracts after dropping z to an associated prime of I^t J^(s-t). As usual p is a prime; the question's formula needs t≤s to define ordinary powers. We prove that literal assertion for every 0≤t≤s, and identify the correct stable interpretation for t>s. If z∈p then automatically t<s. The theorem does not require the nonredundancy, radicality or s≥2 assumptions.

Q3.10 asks whether m=(x_1,...,x_n,z)∈Ass(S/L^s) implies m'=(x_1,...,x_n)∈Ass(A/I^s)∪Ass(A/J^s). We establish an exact intermediate-module criterion and the affirmative square case.

## Theorem 1 (all coefficient ideals and all associated primes)

For arbitrary monomial ideals J⊆I in A, put L=JS+zIS. For s≥1 and t≥0 write M_t=I^min(t,s) J^(s-min(t,s)) in A. Then:

1. L^s=⊕_{t≥0} z^t M_t as an A-module, under the usual direct-sum expansion of S.
2. For v∈A (even an arbitrary polynomial), (L^s:z^t v)∩A=(M_t:v). In particular, if the left full colon is a prime p, then p∩A∈Ass_A(A/M_t).
3. The exact associated-prime sets are
   - primes not containing z: {PS : P∈Ass_A(A/I^s)};
   - primes containing z: {(P,z) : P∈Ass_A(M_{t+1}/M_t) for some 0≤t<s}.

The zero module contributes no primes. Ideals and primes are interpreted in their indicated rings, with extension denoted by S. For the source L=I∩(q,z), equality L=J+zI follows by comparing coefficients of powers of the fresh variable. Thus part 2 proves Q3.11 (and part 3 is a stronger two-sided characterization).

### Proof

Expand the ordinary ideal power:
L^s=Σ_{i=0}^s z^i I^i J^(s-i) S.
The coefficient ideal at z^t is the sum of I^i J^(s-i) for 0≤i≤min(s,t). Since J⊆I, the summands form an ascending chain; its largest term equals M_t. This proves part 1, and coefficient comparison of a z^t v for a∈A proves part 2. In particular M_t stabilizes at I^s from t=s onward.

We recall the elementary monomial-witness fact. Associated primes of a finitely generated fine-graded module over a polynomial ring are homogeneous for the multigrading, hence monomial primes. For a fine-graded subquotient of monomial ideals, each homogeneous component has dimension at most one. If a prime P annihilates an element with finitely many nonzero homogeneous components, its homogeneous monomial generators annihilate each component separately. The intersection of the annihilator ideals of the components is P: each contains P and the intersection annihilates their sum. If all annihilators strictly contained additional elements outside P, the product of those elements would lie in P, contradicting primality. Thus a single homogeneous component has annihilator P. This provides a monomial representative for an associated prime of A/M_t, S/L^s, or M_{t+1}/M_t (the last is a submodule of A/M_t).

If p∈Ass(S/L^s) contains z, choose witness z^t v with v an old monomial. It is not in L^s but z^(t+1)v is in L^s. By part 1, v∈M_{t+1}∖M_t and t<s. Its annihilator in the indicated quotient is (M_t:v)=p∩A. Conversely, an associated prime P of M_{t+1}/M_t has a monomial witness v in M_{t+1}∖M_t. In S/L^s the monomial z^t v is killed by z, and its old-ring annihilator is exactly P. Since every polynomial in S splits into its constant and positive-z terms, its full annihilator is (P,z).

For p avoiding z, use a monomial witness z^t v and multiply it by z^j so that t+j≥s. Because p is prime and z∉p, the annihilator remains p. Part 2 now gives p∩A∈Ass(A/I^s); p is monomial and avoids z, so equals (p∩A)S. Conversely, a monomial witness v for P∈Ass(A/I^s) yields witness z^s v in S/L^s: all coefficients of its annihilator must lie in P, since all relevant M_t are I^s. Thus its annihilator is PS. This proves the theorem over every field.

## Theorem 2 (Q3.10: exact reduction and affirmative s=2)

For the prime-intersection construction J=I∩q, assume q is generated by a proper subset of the old variables. For every s≥1:
M_{s-1}=I^(s-1)J=I^s∩q.
Indeed a monomial u∈I^s∩q admits a factorization u=g_1⋯g_s h with g_i∈I monomials. Some q-variable divides a g_i, or divides h. In the first case that g_i belongs to J; in the second, absorb the q-variable into one g_i. Both give membership in I^(s-1)J. The reverse inclusion is immediate.

Consequently m' cannot be associated to M_s/M_{s-1}. Any witness there is a monomial of I^s not divisible by a q-variable. Multiplying it by an old variable outside q leaves it outside q, and hence outside M_{s-1}. In the source the assumption of an additional minimal prime (q,z) ensures I⊄q and, for proper I, q cannot contain all variables. For s=2, Theorem 1 restricts a maximal-prime witness to t=0, since t=1 is excluded. Its annihilator in A/J^2 is m'. Thus Q3.10 holds affirmatively for s=2, even with no need for m'∈Ass(A/I^2).

For arbitrary s, the precise remaining question is whether existence of a monomial v∈M_{t+1}∖M_t with x_i v∈M_t for all i, where 1≤t≤s−2, forces one of the two endpoint maximal associated primes. This is stronger than merely looking for maximal associated primes of an arbitrary intermediate mixed ideal; the witness must lie in the next coefficient ideal.

## Theorem 3 (a further all-s family with no maximal prime containing z)

If every minimal monomial generator of I has total q-degree at most one, then for every 0≤t≤s,
M_t=I^s∩q^(s−t), and L^s=I^s S ∩ (q,z)^s.
Proof: let r=s−t and let u∈I^s∩q^r have a factorization into s generators times a residual monomial. If k of the generators meet q, they each contribute exactly one q-token. If k≥r use r of them as J factors. Otherwise the residual has q-degree at least r−k; use r−k residual q-tokens to augment distinct remaining generators into J, possible since r≤s. This establishes the reverse inclusion; the forward inclusion follows from J⊆I∩q. Comparing z-slices gives the ideal equality. The maximal prime of S is absent from Ass(S/L^s) whenever q is proper: S/L^s injects into S/I^sS ⊕ S/(q,z)^s. Associated primes of a submodule are contained in those of its containing module. The first summand has no associated primes containing z because z is a nonzerodivisor, the second has only (q,z) because a power of a variable-generated prime is primary. In particular the singleton-q case of Q3.10 is vacuous for square-free I.

## Priority and review

The question is explicitly printed as open in the 2024 preprint; no independent new solution was located in the bounded source lookup. However, the related [arXiv:2311.11850v2](https://arxiv.org/abs/2311.11850v2), Lemma 2.5, gives a closely related one-variable colon identity for the same construction, and its normally torsion-free hypotheses enable special mixed-product formulas (Lemma 2.1). The coefficient identity here is elementary and closely related to that prior work; priority must be assessed against the exact earlier statements and final journal versions before any count. The proof is complete mathematically for the well-defined exponents, but not independently reviewed or fully formalized. Q3.10 is now negatively resolved at s=4 in the [companion proof](gallai-counterexample-agent103.md); the square-case and q-degree-one positive results remain valid. No numerical experiment is used for any proof.
