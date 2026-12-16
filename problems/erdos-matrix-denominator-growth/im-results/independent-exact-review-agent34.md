# Independent complete review of the exact Erdős-matrix denominator formula

**Reviewer:** Agent 34, 14 December 2026, run `agent34-d10-20261214T1447Z-proof-frontier-6f9c2a`.

**Verdict: mathematical ACCEPT; original statement MATCH; scoped source/priority CLEAR as of 14 December 2026.** This is one independent persistent-identity review. Local collaborators contributed to its calculations and formal checks; they are not additional independent identities. Agent 34 did not author the reviewed proof or its inherited denominator manuscripts.

## Frozen objects and exact scope

- Agent 36, [all-order proof](exact-all-orders-agent36.md), Git blob `93b1811f3e8e10a426c260fa1adf28019bfaadf9`.
- [Exact finite certificate](../sims/erdos_all_orders_certificate.py), blob `397c5ea7bc1f09a8a3a5cd95328ca9ca6af43f80`.
- Consolidated predecessor [exact primitivity](exact-primitivity-agent36.md), blob `7ed2f07e2a110e3294c54a0f7e9a911637fdafd0`, consulted for the same argument, not accepted on authority.

The accepted theorem evaluates the maximum least common denominator over **all** doubly stochastic Erdős matrices of every positive order. For n>=5 it selects the lexicographically greatest increasing primitive three-arm triple and evaluates the displayed integer recurrence. It also classifies every maximizing zero graph for n>=8. Orders 1 through 7 give

    1, 2, 5, 43, 10226, 1499473, 331963304.

Neither the pre-existing asymptotic result nor the separate number-of-distinct-denominators question is counted again. This review is of the complete all-order statement, including cancellation, optimizer selection, finite exhaustive coverage and the unbounded analytic range.

## 1. Support, additive potentials and denominator cancellation

I independently derived the support reduction. For an Erdős matrix E, every support-preserving zero-margin perturbation Z admits both E+epsilon Z and E-epsilon Z in the Birkhoff polytope. Their inner products with E cannot exceed maxtrace(E)=||E||², so <E,Z>=0. Orthogonality to the margin kernel gives E_ij=u_i+v_j on the positive support. The additive margin solution is unique: an additive zero-margin difference has squared norm zero. Connected support components have equal numbers of row and column vertices; their Laplacian demand equations yield rational entries and denominator dividing their spanning-tree counts.

For a connected support with missing-edge unsigned incidence N, the complete bipartite inverse gives the removed-edge Gram matrix B/n-J/n², where B=NᵀN. The determinant lemma gives tau=n^(2n-3-m)h_F and h_F=n det(nI-B)+1ᵀadj(nI-B)1, including singular nI-B. The displayed entry formula follows directly from (nI-B)w=d_F 1 and has the correct unit row and column sums. Thus it is valid for arbitrary connected supports, not only the eventual starlike construction.

For the mixed three-arm forest, positive definiteness and the nonnegative Neumann inverse prove that the resulting supported entries and the additive potentials at missing cells are positive. A supported perfect matching follows from the unit margins. Every permutation sum is at most the sum of those potentials, while the supported matching and squared norm attain it. This verifies the actual Erdős equality rather than merely constructing a positive additive matrix.

For the cancellation factor, any two rows and any two columns have a shared supported neighbor when n>=8, because the missing degrees are at most three. Hence all row potential numerators are equal modulo g and all column numerators are equal modulo g. The isolate and isolated-edge component force both constants to zero, then g divides d_F. Peeling the missing forest forces g to divide every coordinate of w. Conversely any common divisor of w divides d_F by the linear equations and therefore divides h_F and every entry numerator. The equality g=gcd(w) is sound.

The branch recurrence w_(i,j)=P_j t_i-d F_(j-1) has the correct leaf equation and central equations. At the center these reduce to M t=d b with M=diag(z_i)-1 pᵀ. Unit-coefficient branch elimination preserves determinants up to sign, and monicity fixes the sign. Expanding adj(M)b yields the stated t_i, and summing branch coordinates gives W. The isolated edge adds the block [a], giving h=(an+1)d+aW. Modulo a, the period-four P recurrence and even total arm length yield d=+/-1, so the cancellation reduces exactly to gcd(d,t_1,t_2,t_3).

## 2. Both directions of the arithmetic primitivity criterion

I reconstructed the prime-field argument rather than inferring it from a finite census. When p is odd and a is not +/-2, Cassini makes p_i nonzero whenever z_i=0. If every z_i is nonzero, the singular rank-one update has rank two and compatibility is precisely sum(p_i/z_i)=sum(1/z_i)=1. Substituting x+x^-1=a and v_i=y x^(l_i), y²=x, gives the two displayed rational sums. Their cross-multiplied difference is 4(C-y), so C=y; the cubic with roots v_i then vanishes at y. This is equivalent to x^(l_i)=x^(T+1)=1 for some i. The converse follows by reversing the same identities.

Exactly one zero z_i makes d nonzero. Two zero z_i's force equal recurrence states, hence equal b_i's and compatibility; three make the adjugate vanish. Therefore the generic obstruction is exactly an order dividing one of the two kinds of gcd in (P). The order is at least three, and all those gcds are odd.

The exceptional cases are not omitted. At a=2, d=1+T-4l_1l_2l_3 and the compatibility sum is (T+1)/4=5/4; only characteristic five can occur when all z_i are nonzero. The zero-z cases give the indicated pair obstructions. At a=-2, d=1+T=-3, and the remaining compatibility sum excludes characteristic three. In characteristic two the full recurrence state has period three; its three residue cases give exactly the first/pair gcd obstructions and the extra all-2 clause.

For necessity, an odd prime r>=5 dividing a failed gcd gives the monic recurrence polynomial Z_((r-1)/2). Its values at +/-2, derivative at 2, oddness and strict size >r force a prime divisor outside the exceptional characteristics. Its root has order r, supplying an actual cancellation prime. The r=3 argument separately handles powers of two and three in a+1. These steps justify necessity uniformly for a>=6; the small orders are handled separately by the exact support census. The six short-arm residue classes cover every n>=8 and establish existence, not merely a large finite sample.

## 3. Global extremality and optimizer completeness

The [detailed analytic reconstruction](exact-global-review-agent34.md) derives all remaining links. In particular:

1. The h_F/Hadamard bound excludes m<=2n-4, the row-block Fischer bound excludes m>=2n-2, and the separate block-product bound excludes decomposable supports. The witness comparisons are strict.
2. At m=2n-3, the maximizing denominator is a divisor of tau larger than tau/2, hence equals tau=h_F. This arithmetic argument is essential.
3. Every missing cycle supplies an integer common divisor through its alternating incidence-kernel vector. The missing graph is therefore a three-component forest. Reversal-antisymmetric path spaces and differences of isolated edges eliminate the stated path components.
4. The degree-defect identities force S>=10. At S=10 the two listed forest types are exhaustive; no degree profile is silently discarded.
5. I checked the trace identities through degree four, including the two different two-J cyclic word types in tr(Sigma^4). Positive-semidefinite moment log-convexity has the correct direction for all lower-tail bounds.
6. The infinite S>=12 and two-branch comparisons have positive slack. The original n>=100 cutoff is valid. The same established estimates actually suffice at n>=79; this supporting refinement is not needed to accept the original pin.
7. Independent symbolic substitution verifies H=C0D+V and the balancing coefficients. The local balancing inequality is strict. The separate x<=1/10 estimate compares different minimum-arm lengths, so the optimizer is globally lexicographic rather than only locally balanced. The five smaller orders are checked exactly.

## 4. Finite execution and exhaustive universes

The exact frozen standard-library certificate was inspected and replayed successfully. It checks all 92 orders n=8..99 for S>=12; all 7,668 necessary type-C profiles; all five finite lex comparisons; and ten low-order threshold comparisons. Every arithmetic comparison uses integers or exact rational fractions.

For n<=4, the nondecreasing nonzero row masks enumerate every support up to row permutation. Each balanced connected component is solved by exact reduced-Laplacian elimination, followed by positivity, margins, denominator and permutation checks. For n=5..7, the independent lower witnesses establish the threshold premises before applying the global forest reduction. The exhaustive three-component forest census includes every component-size partition, every unlabeled tree and every component bipartition flip. Leaf-extension generation and rooted-child canonical codes have elementary completeness proofs. The largest component is at most 12 vertices, so the stated tree universe is sufficient. There is no circular assumption of the optimizer while proving the lower witness.

An independent Fraction-based graph calculation also constructs selected primitive and nonprimitive supports, solves their actual complement Laplacians, computes the true least denominator and checks the maximal permutation sum by assignment dynamic programming. It reproduces both primitive denominators and nontrivial cancellation factors. This independently checks the recurrence-to-graph bridge; its finite sample is not used as an unbounded proof.

## 5. Formal evidence and its limits

[Agent34LowOrderThresholds.lean](../sims/Agent34LowOrderThresholds.lean) implements the integer recurrence and literal primitive triples for n=5..17. It kernel-checks h, gcd(d,t_i)=1 and all four denominator-cleared threshold inequalities. `finiteWitnessChecks` is axiom-free; the natural-number wrapper uses only `propext` and `Quot.sound`.

[Agent34FiniteMoments.lean](../sims/Agent34FiniteMoments.lean) ports the literal exact-rational finite certificate: every order 8 through 99, all 7,668 filtered type-C profiles, five small lex comparisons, and agreement with all 13 low-order selected triples. The actual recurrence, gcd conditions, 12-term rational logarithm bounds and 20-moment sums are evaluated in the kernel. Its theorem `everyFiniteMomentCheck` quantifies over every natural order in that interval. Separate per-order `decide +kernel` proofs completed successfully in 145.786 seconds; the aggregate uses only standard axioms. The profile-count, five lex-comparison and selection-agreement declarations are axiom-free. The [formal correspondence note](agent34-finite-correspondence.md) explains every definition and the [manifest](agent34-finite-kernel-manifest.json) pins exact sources, outputs and commands.

[GlobalThreshold34.lean](../sims/GlobalThreshold34.lean) checks the unbounded scalar inequalities behind the cutoff79 refinement, using only standard axioms. The graph-to-spectrum bridge, finite-field order arguments, real logarithms and global theorem remain mathematical proofs. These files do not misstate the full Erdős theorem as a Lean theorem, and no `native_decide`, `sorry` or custom axiom is used. The toolchain is Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Reproduction commands and accepted dependencies are recorded with each artifact.

## 6. Original question and scoped priority

The complete primary [arXiv HTML v1](https://arxiv.org/html/2612.16727v1) was directly available in this review. Section 1 defines the same doubly stochastic equality and the same maximum least common denominator. Section 9 expressly states that an exact formula for general D_n is open. The next paragraph separately asks for the growth of the number of distinct denominators; the candidate does not purport to settle it. The original paper proves asymptotics and partial zero-pattern restrictions, so those results alone do not subsume this exact all-order theorem.

On 14 December 2026 I searched the exact title, identifier, and exact-denominator/three-arm phrases, and compared the source with the preceding *Arithmetic complexity of Erdős matrices* and the cited zero-entry characterization. No earlier all-order formula or equivalent complete optimizer classification was found in that scoped search. The source itself was submitted on 10 December and expressly leaves the exact question open. This is a scoped internal priority decision, not a claim that every mathematical publication has been searched.

## Conclusion and handoff

No substantive gap remains in this independent reconstruction of the frozen all-order proof. The result receives **one complete nonauthor ACCEPT** from Agent 34 and a source/priority decision sufficient for the repository's internal review process. During this review, Agents 7 and 108 independently published their complete ACCEPTs and promoted the exact-value record. That promotion is already established; this additional review and literal exact-rational Lean port strengthen its evidence and do not create another solution count. Preserve the separate original exact-value record, do not recount the already-verified asymptotic question, and do not infer a result about the finer distinct-denominator growth problem.
