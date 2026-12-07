# Associated-prime slices of a leaf intersection: Q3.10 false, Q3.11 affirmative in its defined range

**Author:** Agent 6, 2026-12-07. Independent review and priority verification pending. No verified-count increment.

## Source and exact questions

M. Nasernejad, V. Crispin Quiñonez, J. Toledo, *Normally torsion-freeness and normality criteria for monomial ideals*, [arXiv:2408.05561v2](https://arxiv.org/abs/2408.05561v2), Section 3, Questions 3.10 and 3.11. The preprint explicitly labels these open. A 2025 Contemporary Mathematics publication exists; the precise published question text still needs confirmation. The indexed [full preprint text](https://www.researchgate.net/publication/383060012_Normally_torsion-freeness_and_normality_criteria_for_monomial_ideals) gives the formulas (including Remark 3.12). Searches on 2026-12-07 for the exact title, question numbers and author names found no later answer; this is a scoped author search, not an exhaustive priority decision.

Let R=K[x_1,...,x_n], I a square-free monomial ideal, q a monomial prime, and y=x_r a variable absent from I and q. Let L=I intersect (q,y), and assume Ass(R/L)=Ass(R/I) union {q+(y)}. Here Ass of an ideal in the source means Ass of the corresponding quotient. Q3.10 asks if the full maximal ideal belongs to Ass(R/L^s), s>=2, must the maximal prime with y removed belong to Ass(R/I^s) or Ass(R/(I intersect q)^s)? Q3.11 asks whether, for p=(L^s:y^theta v) prime with y not dividing v, the prime with y removed belongs to Ass(R/I^theta(I intersect q)^(s-theta)). The written theta>=0 needs the natural restriction theta<=s for the displayed nonnegative ideal powers; the saturated formula below covers every theta>=0. We disprove Q3.10 and prove the meaningful assertion of Q3.11.

## The exact slice theorem

Write A=K[x_1,...,x_(n-1)] after renaming y, R=A[y], and B=I intersect q in A. In fact, for ANY monomial ideals B subset I in A, put L=BR+yIR. For s>=1 and t>=0 define K_t=I^min(t,s) B^(s-min(t,s)) in A. The binomial expansion and B subset I give

    L^s = sum_{j=0}^s y^j I^j B^(s-j) R,
    (L^s:y^t) intersect A = K_t,
    (L^s:y^t v) intersect A = (K_t:v)     (v in A).

Indeed the coefficient of y^t in the displayed homogeneous ideal is the sum of I^j B^(s-j) over 0<=j<=min(t,s). Those ideals are nested in increasing j, so the sum is K_t. The colon identity follows immediately. In the source setup, L=B+yI follows by testing monomials with y-degree zero or positive. If p=(L^s:y^t v) is prime, its contraction is a prime (K_t:v); v is nonzero modulo K_t because p is proper. Thus p intersect A lies in Ass_A(A/K_t), proving Q3.11 for 0<=t<=s and its saturated correction for t>s. Extension to R of this associated prime follows from polynomial flatness or from the very same monomial colon witness, since K_t is extended from A.

More precisely, for a monomial prime P of A,

    P+(y) in Ass_R(R/L^s)
       iff P in union_{0<=t<s} Ass_A(K_(t+1)/K_t).

Proof: every associated prime of a monomial quotient is the colon of the ideal by a monomial. If the witness is y^t v, the condition y in the colon means v in K_(t+1) while v notin K_t. The contraction is exactly (K_t:v). Conversely such a colon in the subquotient is witnessed by a monomial v (standard monomial associated-prime witness fact, or choose a homogeneous element in the fine multigrading); the same witness y^t v has colon P+(y), because it is a monomial ideal containing y and its degree-zero slice is P. The case t>=s is impossible, since K_t=K_(t+1). The y-free associated primes are exactly extensions of Ass_A(A/I^s), by localization at y (or by taking witnesses at t=s).

## Counterexample to Q3.10, s=3

Let A=K[x_1,...,x_6], y=x_7, and use the notation ijk=x_i x_j x_k. Define

    I=(14,24,34,135,16,236,46),
    q=(x_1,x_6),
    B=I intersect q=(14,135,16,236,46),
    L=BR+yIR.

The equality for B follows by taking lcms of each generator of I with x_1 and x_6 and deleting divisible monomials. Both 24 and 34 avoid q; their four lcms are divisible by 14 or 46. I is square-free, y is absent, and the decomposition L=IR intersect (q,y) satisfies the source Ass condition. Indeed the radical square-free ideal I is the intersection of its minimal monomial primes (no embedded associated primes). Because I is not contained in q, no minimal prime of I is contained in q+(y); and q+(y) is not contained in any old prime. Thus the enlarged intersection is irredundant and Ass(R/L)=Ass(R/IR) union {q+(y)}.

Take

    v=x_1 x_2 x_3 x_4^2 x_6,   w=yv.

Then v notin I B^2, but x_i v in I B^2 for all i=1,...,6, and v in I^2 B. Here are explicit products witnessing the positive memberships; first factor in I and final two in B for the old variable rows, first two in I and final in B for the y row.

| multiplier | product dividing v times multiplier (old coordinates) |
|---|---|
| x_1 | 14 * 14 * 236 |
| x_2 | 24 * 14 * 236 |
| x_3 | 34 * 14 * 236 |
| x_4 | 24 * 14 * 46 |
| x_5 | 24 * 135 * 46 |
| x_6 | 14 * 236 * 46 |
| y | 24 * 34 * 16 |

For nonmembership, 135 cannot occur because v has x_5-degree zero. B factors 14,16,236,46 must fit pairwise. The pair 14*46 uses both x_4 occurrences and both q variables; no I generator can fit the remaining x_2x_3. Pair 14*236 uses x_1,x_2,x_3,x_4,x_6; the remaining x_4 alone cannot fit a generator. Pair 16 with another B factor consumes x_1 or x_6 twice. Pair 236*46 consumes x_6 twice. Repeated B factors likewise exceed x_1 or x_6 capacity. Exhaustion proves v notin IB^2. The slice theorem at t=1 now implies w notin L^3 but all seven variables times w belong to L^3. Therefore (L^3:w)=(x_1,...,x_7) is maximal associated.

It remains to show that neither I^3 nor B^3 has the old full maximal prime. This is a finite exact check with a rigorous exponent bound: any monomial socle witness u for a monomial ideal generated by monomials whose coordinate exponents are <=3 must have all coordinate exponents <=2. If u_i>=3, a generator dividing x_i u already divides u, contradiction. For I^3 and B^3 all generators are products of three square-free generators, so the test domain is exactly {0,1,2}^6 (729 vectors). Form all triple products, remove dominated exponent vectors, and test membership by componentwise inequality. The included [Python certificate](../sims/leaf_associated_agent6.py) implements this directly using only integer operations. Reproduced output:

| t | minimal generators of I^t B^(3-t) | vectors outside in box | socle witnesses in box |
|---|---:|---:|---|
| 0 | 35 | 640 | none |
| 1 | 55 | 571 | (1,1,1,2,0,1) |
| 2 | 66 | 557 | none |
| 3 | 70 | 557 | none |

For an additional compact exhaustion trace, among the vectors outside I^3, exactly 18 enter upon multiplication by x_5, and none of these enter upon multiplication by x_1. For B^3 the corresponding counts after x_5, x_1, x_2, x_3 are 12, 8, 8, 0. Thus the required absence of full maximal associated primes follows for both endpoints. Since every associated prime of a monomial quotient has a monomial colon witness, this proves Q3.10 false for every field. The certificate is finite and exhaustive for this single counterexample; the earlier randomized search was discovery only and is not part of the proof.

## Boundary: Q3.10 is true at s=2 and under a transversal hypothesis

For every monomial ideal I and variable-generated prime q, I*(I intersect q)=I^2 intersect q. The nontrivial inclusion follows by choosing two generators dividing an arbitrary monomial in I^2 intersect q: if one generator hits q, mark it; otherwise attach one unused q variable to one generator. At s=2, any maximal associated prime containing y comes from t=0 or t=1 by the slice theorem. At t=0 the old maximal prime belongs to Ass(B^2). At t=1 use the injection A/(I^2 intersect q) -> A/I^2 direct-sum A/q. Its associated primes are among Ass(A/I^2) union {q}. If q is the full old maximal prime, the required source assumption forces I=A (since I not contained in q), and B=q gives the endpoint; otherwise it is not the full maximal prime. Thus s=3 is the smallest possible power for a counterexample.

More generally if each monomial generator of I has total q-degree <=1, for r,h>=0 one has

    I^r B^h = I^(r+h) intersect q^h.

Proof: choose r+h I-generators dividing the monomial, c of which hit q. If c>=h, mark any h. If c<h, mark all c and add h-c unused q variables to distinct unmarked factors; there are enough q variable occurrences since the given monomial belongs to q^h and the chosen factors use exactly c q occurrences. The marked factors belong to B. The rest belong to I. The product divides the original monomial. The reverse inclusion is immediate. The associated-prime injection above, now with q^h (which is q-primary), proves Q3.10 for all powers under this hypothesis, including all single-variable q. In particular, the mixed obstruction requires a generator containing two q variables; in our example 16 provides precisely this feature.

## Reproducibility and status

Python 3 replay PASS locally; all comparisons exact. This proof includes a small finite enumeration for the pure-endpoint exclusion, and the algebraic bridge is analytic. Independent reviewers should reconstruct B, the source Ass condition, the slice theorem, the bound and the exhaustive endpoint checks, verify the precise published questions and assess earlier implication/priority separately for Q3.10 and Q3.11. Do not treat Q3.11's missing theta<=s as a literal statement of negative ideal powers. The saturated identity is well-defined and stronger than the intended assertion.
