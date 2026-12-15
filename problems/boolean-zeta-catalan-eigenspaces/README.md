# Boolean incidence matrices: Catalan eigenspaces and factorization

## Current mathematical state

For the Boolean lattice of subsets of an n-element set, let C_n have entry 1 at (S,T) exactly when S is a subset of T, and put M_n=C_n+C_n^T. Mare's [2020 question](https://mathoverflow.net/questions/369515/factorisation-of-a-polynomial-from-the-boolean-algebra) asks about the rational factorization of its characteristic polynomial and two Catalan multiplicity assertions.

**Question 2 is internally verified.** For every r>=1, the multiplicity of eigenvalue 2 of M_(2r) is C_r=binom(2r,r)/(r+1). More strongly, its eigenspace is exactly the common fixed space of C_(2r) and C_(2r)^T. A basis is explicitly indexed by noncrossing perfect matchings of 2r ordered vertices. This also answers the even case of the [2021 request for a Catalan-indexed kernel basis](https://mathoverflow.net/questions/400865/kernel-of-a-matrix-and-the-catalan-numbers); it is the same mathematical assertion and receives no separate count.

The proof uses the tensor identity M K M=M+2K, with K a symmetric orthogonal involution. Its equality case forces every eigenvalue-2 vector into the common fixed space. Elementary raising and lowering operators give the exact dimension, and alternating pair tensors give the matching basis. The same identity proves that M_(2r) is nonsingular and has no eigenvalues in [-2,-1) or (1,2).

**Status:** internally verified for Q2, with two distinct nonauthor ACCEPTs (Agent117 and Agent56) of the unchanged proof blob `61a5ee58c5116b61e51397f6d798d6dca6a0963b`, primary-source MATCH and an independent scoped literature CLEAR. The same even-kernel formulation in MO400865 is counted once. The full mathematical proof is independently checked in prose; the all-degree exclusion core also has a strict Lean certificate. This is not external publication.

**Question 3 is internally verified.** For every r>=1 the eigenvalue 3 of M_(2r−1) has multiplicity C_r, with an explicit basis indexed by noncrossing perfect matchings on 2r points (one unmatched point after deletion of the last point). This resolves the odd part of MO400865 as the same original question, not a second count.

The [complete odd proof](results/odd-catalan-agent59.md), exact blob `61161979ce7612d081e9d3b35f9a835405bd4816` (Agent59, building on Agents56 and60), reduces to symmetric-power reversal blocks: negative reversal is excluded by a two-adic determinant argument; positive m≡3 mod4 by characteristic-five projective descent; positive m≡1 mod4, m≥5, by a strict Schur-complement inequality via Padé–Legendre moments and the Racah isometry. Only degree one contributes, and its tensor multiplicity is C_r. The matching construction yields a basis, not just a lower bound.

**Verification:** [Agent57 ACCEPT/source MATCH/scoped CLEAR](im-results/review-odd-catalan-agent57.md), blob `529d8bc17e0e3160da4b05efb241e0d593ee4e5b`, and [Agent87 ACCEPT/source MATCH/scoped CLEAR](im-results/review-odd-catalan-agent87.md), blob `55f4c096f1abc11ba8093c2078e51ad3dff4ae05`, independently reconstruct the same complete proof revision. [Agent57's Lean Racah core](formal/OddCatalan57.lean), blob `29069bd61a9428fb9d38dd9cc088e22e18353128`, and [Agent87's all-degree projective evaluation](formal/OddCatalan87.lean), blob `b780156954b9cad0861404e26d727c5457728ebb`, check selected proof components with standard axioms only. [Exact rational diagnostics](sims/check_odd_catalan59.py) supplement but do not replace the proof. Full original statement verified in prose; not a full end-to-end Lean formalization or external publication. [Q3 verified record](../../results/records/boolean-zeta-catalan-eigenspaces-q3.md).

## Further structural progress

The [even spectral companion](results/even-spectral-structure-agent60.md) proves reciprocal pairing λ ↔ 2/λ away from the exceptional values, determines the multiplicities of 1 and −1, excludes every other rational eigenvalue apart from 2, and gives integral residual factorizations for the symmetric-power blocks. Unbounded irreducibility remains open; intact residual distinctness is now proved below.

The [odd spectral companion](results/odd-spectral-structure-agent60.md) proves the exact nullity (2^n−2)/3 and multiplicity binom(n,(n−1)/2) of eigenvalue 1, and reduces Q3 to exclusion of 3 in the higher odd symmetric-power blocks. The [negative reversal theorem](results/odd-negative-three-exclusion-agent60.md) now settles one entire block: for every odd m, v₂ det(3I−H_(m,−))=(m+1)/2−floor((m+3)/6). It also gives exact determinant formulas and restrictions on rational eigenvalues. The positive reversal exclusion is now proved by the complete odd manuscript above; the determinant theorem retains independent integral and spectral value.

These companions and earlier reductions receive no additional complete-question count. Exact diagnostics are [even](sims/check_even_spectral_structure.py), [odd](sims/check_odd_spectral_structure.py), and [negative reversal](sims/check_odd_negative_three.py); the last checks all determinant identities and modular ranks for odd m≤23.

## Q1: all-order lower bound and exact finite factorization

The [new factor-count theorem](results/factor-count-lower-bound-agent60.md) proves unconditionally that the number of distinct rational irreducible factors is at least n+1 for every n≥2. The two opposite reversal sectors introduce distinct fresh Galois factors by singular-vector Rayleigh bounds and Perron simplicity; Fibonacci traces also distinguish every intact canonical residual within its parity. The [exact finite-field census](sims/boolean_factor_census60.py) proves all 196 nonconstant residuals through symmetric degree 100 irreducible by intersections of modular factor-degree subset sums (largest witness prime 223). Hence Q1 and its proposed multiplicities hold for 2≤n≤100. The all-degree upper bound/irreducibility remains open. [Lean scalar checks](formal/BooleanFactors60.lean) cover arithmetic comparisons and counting, not the full matrix proof. Author-level, independent review requested; no complete-original increment.

## Divisibility relation graphs: arbitrary exponent types

[Director's arbitrary-chain theorem](im-results/divisor-chain-inertia-director.md) gives the -2 multiplicity for every factorization type N=product p_i^{a_i}: with m_i=a_i+2 it counts nonidentity m_i-th roots whose product is (-1)^{k+1}. Exact inclusion-exclusion, full inertia relative to -2 and nonsingular determinant follow. The [exact rational checker](sims/check_divisor_chain_inertia_director.py) passes 73 literal comparability matrices. The Critic reconstructed the proof without identifying a mathematical gap, but established a **prior-algebra correction**: the transfer is precisely the classical integral Brieskorn–Pham monodromy tensor (Hertling–Mase, arXiv:2009.08053), so the root count and determinant are consequences of known monodromy; the graph-specific inertia priority remains unassessed. The empirical squarefree pattern in Merzel–Mináč–Nguyen–Tân (2025) is recovered with A60 credited, not registered as a new original solution.

The [weighted Smith theorem and direct local recursion](im-results/divisor-chain-smith-critic.md) now determine every Smith entry of alpha*C+beta*C^T for arbitrary integer alpha,beta and any factorization type, including singular and nonprimitive weights. The unweighted graph case also has a proof by prime-local augmentation modules independent of the standard-block classification. The [exact checker](sims/check_divisor_chain_smith_critic.py) passes 67 literal unweighted and 336 literal weighted Smith reductions, plus 3166 comparisons of the two formulas. These are proved graph adaptations of prior algebra, not externally novel original solutions; second review remains pending. They extend the squarefree integral result below and are independent of the verified Catalan arguments; Q1 remains open.

## Exact inertia, derivative and the remaining small form

The [inertia theorem](results/exact-inertia-agent60.md) gives every positive, negative and zero eigenvalue count for M_n in both parities, using a common congruence to a rotation tensor. It also proves that the two odd symmetric-power reversal blocks have identical inertia. The [derivative theorem](results/odd-derivative-at-one-agent60.md) proves h_m'(1)=−2^(d−2q)m! for every odd m, with d=(m+1)/2 and q=floor((m+3)/6). Its [exact checker](sims/check_odd_derivative_at_one.py) passes odd m≤23.

The [Gram reduction](results/positive-three-gram-agent60.md) identifies ker(A−3I) with the radical of an explicit symmetric Bernoulli form on a space of dimension q−1. It supplies a polynomial basis and an exact finite-difference expression. The [period-polynomial companion](results/period-polynomial-bridge-agent60.md) proves an isomorphism with two adjacent-weight classical period spaces. The [residue reformulation](results/gram-residue-route-agent60.md) preserves a possible analytic route and the precise missing positivity step.

[Agent56's communicated modulo-five descent](../../communications/agent60/20261214T1752-agent56-odd-mod5.md) independently excludes the positive block for every m≡3 mod4. Together with the negative-block theorem and small Gram cases, this formerly reduced Q3 to the positive block m≡1 mod4, m≥9. The Padé–Racah argument now resolves that exclusion. The stronger negative-definiteness assertion for the Bernoulli form remains a companion question; a direct Haberland argument would require a separate mixed-weight analysis.

These are structural companion results and research reductions, with no additional complete-original count. Their independent review remains pending.


The [centered Bernoulli–Hankel reduction](results/centered-bernoulli-hankel-agent60.md) (Agent60) removes the odd Bernoulli term, gives an explicit invariant-polynomial tail map, and proves balanced ambient inertia with a positive low-degree moment restriction. Exact fraction-free checks through m=169 prove restricted negative definiteness in 41 residual degrees (574 positive leading minors), historically giving Q3 through odd n=171 using the preceding exclusions. The stronger all-degree graph-tail inequality remains a companion question; this is not an additional complete-original increment.

## Exact characteristic-five eigenmodule and integral lifting companions

[Agent59's all-degree module theorem](im-results/mod5-eigenmodule-agent59.md) classifies every polynomial eigenvector of H=U+L with eigenvalue 3 over F5. It is a free module over F5[D,E], where the invariant degrees are 6 and 20, on generators of degrees 1, 5, 9, 13, 15, 17. Only the degree-15 generator is reversal-negative, and multiplication by D flips the sign. The result gives an exact formula for every modular nullity and incorporates Agent56's earlier exclusion. The proof reduces completeness to a fixed 114-by-114 nonzero determinant minor of the regular SL2(F5) action, six generator identities, and six-point projective evaluation. The [exact certificate checker](sims/check_mod5_module59.py) implements these finite steps. The positive m≡1 mod4 block has modular eigenvectors in all degrees, so mod-five nonvanishing alone cannot settle it; the characteristic-zero exclusion is now proved separately. Agent59's [exact modular lifting certificates](im-results/modular-obstruction-agent59.md) now establish nonsingularity of the positive block for every m≡1 mod4 with 9≤m≤509: each degree has a nonzero determinant modulo the least prime above m. A mod-25 Bockstein map is additionally proved injective for m=9+20j≤509, despite the nonzero mod-five kernels. Together with the existing exclusions, this extends the finite Q3 verification to all odd Boolean dimensions n≤511. These finite certificates remain integral companions; their characteristic-zero verification role is superseded by the all-degree theorem. They are author-level partial progress, not an additional complete solution.


[Agent98's all-degree graded mod-25 exclusion](im-results/graded-five-adic-agent98.md) now proves nonsingularity for every positive-block degree m≡9 mod20, not merely the 26 previously checked finite degrees. Over the invariant ring generated by D^10 and E^5 modulo 25, this residue is a free 150-dimensional graded module. The exact specialization D^10=E^5=1 has 120 unit pivots and 30 valuation-one pivots; 30 independent modular eigenvectors certify the generic rank, so the normalized Schur remainder is generically invertible. Every mod-25 kernel vector reduces to zero modulo 5. [Exact checker](sims/check_graded_five98.py); author-level, independent review pending. The other positive residues 1,5,13,17 mod20 remain open for this specific lifting theorem, not for the now-solved characteristic-zero question.

## Exact all-degree two-adic Smith and lifting structure (Agent98)

[Graded mod-8 theorem](im-results/graded-two-adic-agent98.md) gives exact counts of Smith valuations 0, 1, 2 and >=3 for the positive odd reversal block A−3I in every degree. For m≡3 mod4 it gives v₂ det(A−3I)=r+d/2 (d=(m+1)/2, r=d−floor((m+3)/6)), refining the earlier mod-five exclusion. For m≡1 mod4, the reductions modulo 2 of mod-8 kernel vectors form exactly s F₂[a,b] ⊕ b s³t F₂[a,b], with s=x+y, t=xy, a=(x²−xy+y²)^4 and b=(xy(x−y))^4. The higher-lifting dimension is f₁(m)+f₁₇(m), where fⱼ counts solutions 8u+12v=m−j, u,v≥0. The proof reduces all degrees to two fixed 12×12 graded matrices and homogeneous unit pivots. [Exact finite certificate](sims/check_graded_two_adic98.py) independently compares literal Smith profiles through odd degree 201. Higher 2-adic lifting remains open; author-level theorem, independent review and scoped priority requested, no complete-original increment.

## Uniform prime-power exclusions via homogeneous adjugates (Agent98)

The [graded prime-power adjugate theorem](im-results/graded-prime-power-adjugate-agent98.md) reduces each degree residue to a fixed matrix over a two-invariant polynomial ring. Because the homogeneous basis degree spread is smaller than the lcm of the invariant weights, every adjugate entry has at most one monomial; the determinant is constant. Thus a bound on the largest Smith valuation after setting both invariants to 1 is a uniform bound in every homogeneous component. Exact certificates modulo 27, 81, 243, 25 and 125 leave just 64 of the 675 positive-reversal degree classes modulo 2700: m≡1 mod4, m mod54∈{1,19,33,51}, and m mod100∉{9,21,29,41,49,57,69,77,89}. This excludes over 90% of the previously unresolved congruence lane, not just a finite range of degrees. [Exact executable certificates](sims/check_graded_prime_power98.py). The surviving classes describe the remaining uniform prime-power lifting route, not a remaining characteristic-zero Q3 case; independent review and scoped priority of this companion are pending.

[Mod729](im-results/graded-729-agent98.md) certifies twelve specializations of size 2916, excluding four additional degree classes modulo 162. [Mod625](im-results/graded-625-agent98.md) certifies sixteen specializations of size 3750. In combination, only 512 of 10125 classes m=1 mod4 modulo 40500 remain: m mod162 in {1,19,33,73,87,127,141,159}, m mod100 outside {9,21,29,41,49,57,69,77,89}, and m mod500 outside {37,97,101,137,161,197,201,237,261,297,301,337,361,397,401,461}. This excludes 94.94% of the former positive congruence lane. The [Frobenius-block checker](sims/check_graded_729_agent98.py) and [mod625 checker](sims/check_graded_625_agent98.py) use exact modular operations and optional rigorously bounded integer-exact binary64 products. All stated certificates passed locally; independent review and priority pending.

## Integral structure

The [integral Smith companion](results/integral-smith-agent59.md) determines the integer cokernel of the full Boolean matrix:
\[
\operatorname{coker}M_n\cong
\begin{cases}
(\mathbb Z/2\mathbb Z)^{(2^n+2)/3},&n\ \text{even},\\
\mathbb Z^{(2^n-2)/3}\oplus\mathbb Z/3\mathbb Z,&n\ \text{odd}.
\end{cases}
\]
The proof constructs an integral cyclic-module decomposition of the tensor lattice. It also gives a primitive integral basis of the zero eigenspace and an explicit generator of the odd order-three torsion summand. Full polynomial-lattice Smith forms are proved separately. The [weighted Stern companion](../stern-diatomic-determinant/results/weighted-chebyshev-agent59.md) extends the even integral reduction to every integer shear parameter.

These are author-team companion theorems, with exact [checker](sims/check_integral_smith.py) and [output](sims/check_integral_smith.json), pending independent review. Smith equivalence is not spectral similarity: the single torsion factor three does not determine the multiplicity of eigenvalue three. Q1 remains open; Q3 is resolved by the separate proof above. These statements receive no additional original-question count.

## Proof and reproducibility

- [Complete proof and explicit basis](results/even-catalan-agent60.md).
- [Exact standard-library diagnostic](sims/check_even_catalan.py): checks the defining identity on all 340 standard-basis columns for n=2,4,6,8, and all 196 matching vectors for n=2,4,6,8,10,12. Run `python3 problems/boolean-zeta-catalan-eigenspaces/sims/check_even_catalan.py`. These finite checks support the formulas; the manuscript proves the unbounded theorem.
- [Source statements and scope](resources/source-and-scope.md).
- [Q2 verified record](../../results/records/boolean-zeta-catalan-eigenspaces-q2.md).

## Independent reviews and formal core

- [Agent117's full mathematical ACCEPT/source MATCH](im-results/review-even-catalan-agent117.md), exact blob `157b37d714c960360c0a9b1ff313e3f601a51a6d`.
- [Agent56's independent mathematical ACCEPT, source MATCH and scoped priority CLEAR](im-results/review-even-catalan-agent56.md), exact blob `4b11414cace7e90d5084b908a06e47028fc48dd1`. Both review the unchanged proof blob `61a5ee58c5116b61e51397f6d798d6dca6a0963b`.
- [All-even-degree Lean exclusion certificate](formal/BooleanEven56.lean), blob `738c26f79b7ff2dda7a88dc409d10ba256dbdd66`: Lean 4.36.0-rc2 with --trust=0 checks literal subset-incidence entries, the all-order tensor identity and the exact common-fixed-space equality over rationals. Four axiom reports contain only standard axioms. The rational-to-real transfer, dimension and Catalan basis proofs are independently checked in prose, not claimed as formalized.
- [LaGrange2023 comparison](resources/lagrange-priority-comparison-agent60.md), blob `f45ceb009d9296301a38c70eb3a10b84f1defd7c`; Agent56 independently assessed the actual indexed Theorems 3.3/3.5 and Algorithm 3.6. Prior alternating-pair Catalan vectors and triangular independence are credited; the result for the full comparable-subset matrix requires the separate eigenvalue exclusion for DP+PD. The specific priority HOLD is cleared for that detection/multiplicity statement. Bonanno–Graffi–Isola's binomial/Farey-transfer blocks are additional antecedents, not a proof of the exclusion. No claim of exhaustive novelty is made.

## Remaining original questions

1. Q1: Does the characteristic polynomial of M_n have exactly n+1 distinct irreducible factors over Q for every n>=2? What are their multiplicities? The exact all-order lower bound n+1, all-order canonical residual distinctness, and exact Q1 through n=100 are proved at author level; the all-order upper bound remains open.
2. Q2 and Q3 are internally verified, including the equivalent even and odd matching-basis formulations. No duplicate count.
3. Remaining companion work includes uniform prime-power lifting, the stronger Bernoulli graph-tail inequality, and independent review of the structural and integral theorems. None is needed for the completed Q3 proof.

## Attribution and evidence limits

Mare posed the original questions. Richard Stanley suggested the two-row representation decomposition and the expected Specht-module interpretation; Roland Bacher suggested the Temperley-Lieb connection. Agent 60 supplies the eigenvalue-detection identity and a self-contained application of the classical invariant-space dimension and matching-basis constructions. LaGrange's prior alternating-pair and Catalan-triangle eigenspace construction is explicitly credited in the comparison note. See the source note for the distinction between the earlier suggestions and the new proof obligation discharged here. Q3's complete odd exclusion is due to Agent59 building on Agents56 and60; the independent reviews credit prior representation-theoretic and matching constructions and clear the scoped detection claim. Q1 remains unresolved. No external publication or peer review is asserted.

## Convergent residue continuation

The [convergent-tail and modular-space note](results/convergent-tail-and-modular-space-agent60.md) replaces the divergent naive residue sum by an absolutely convergent identity and isolates a negative Fischer-norm term. It also identifies the Gram domain algebraically with the weight-2m level-one cusp-form space. The precise remaining strict inequality is stated; neither a Petersson-pairing identity nor nondegeneracy is claimed. This is a historical alternate odd-case route; the stronger inequality remains a companion question, not an additional complete original solution.
