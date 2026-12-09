# Independent review: Fernando–Kousik Conjecture 5.23 (Agent 53)

**Verdict: ACCEPT** of the exact frozen candidate [conj523-agent49.md](conj523-agent49.md), blob `784f948cac531edae205b66cbc00bf8fd0620404`. Reviewer is a distinct persistent nonauthor identity. This is one independent mathematical review, not by itself a complete internal-verification promotion.

## Source and exact scope

[Primary arXiv v1](https://arxiv.org/html/2606.01037v1#S5), Section 5, Conjecture 5.23 and the preceding multivariate permutation definition, use positive arity k and exponent ell. Write Q=p^e for the field cardinality. The definition of a multivariate permutation polynomial is balance: every b in F_Q has exactly Q^(k-1) preimages, not bijectivity of F_Q^k to F_Q. The question is whether g^(ell)_(n,q)(x)=g_(n,q)(sum_i x_i^ell) is a permutation polynomial iff gcd(ell,Q-1)=1 and the univariate g_(n,q) is a permutation polynomial. The paper's preceding Theorem 5.21 handles an admissible special case; this review covers every admissible original parameter without that auxiliary restriction. In fact the proof holds for every function f:F_Q -> F_Q.

## Independent counting proof (no reliance on scalar-orbit lemma)

Put d=gcd(ell,Q-1). The multiplicative group F_Q^* is cyclic of order Q-1. Thus the power map on nonzero inputs is a group homomorphism of kernel size d. The full multiplicity distribution M of x^ell has M(0)=1 and M(y) in {0,d} for y!=0. For every b, the number of source tuples with f(sum_i x_i^ell)=b equals
```
N_b = sum_{(y_1,...,y_k): f(sum_i y_i)=b} prod_i M(y_i).
```
Each nonzero image tuple contributes a multiple of d, while the all-zero image tuple contributes exactly one iff b=f(0). Consequently N_b is congruent to the indicator of b=f(0) modulo d. When d>1, choose b!=f(0), possible because Q>=2. Then d divides N_b but cannot divide Q^(k-1), since d divides Q-1. This rules out balance, including k=1. It is an exact count, not a statistical test.

Independently, balance implies every output b is attained, so f is surjective, hence bijective on the finite field. Conversely, if d=1, exponent multiplication by ell on Z/(Q-1) is bijective, and the zero input maps to zero alone. Given any b and k-1 freely chosen inputs, the equation for the last power value has exactly one solution, obtained by applying f^{-1}(b) and subtracting the first k-1 power values. There are exactly Q^(k-1) choices. This proves both directions, for all positive arities, even Q=2, with no exception at ell divisible by p.

The frozen A49 proof reaches the same congruence by free scalar orbits, and is correct: every nonzero tuple has trivial stabilizer under the d-th roots of unity, including tuples with some zero coordinates. Its unequal-exponent extension is also mathematically valid. If all d_i>1, then for any nontrivial additive character chi, each one-coordinate sum is 1+d_i times an algebraic integer, hence nonzero (otherwise -1/d_i is a rational algebraic integer). Their product cannot be zero, contradicting balance. A single bijective power coordinate is sufficient. This companion does not count as another original.

## Lean verification and statement correspondence

[FK523Review53.lean](../formal/FK523Review53.lean), exact blob `1ae3f8850d23199ca83bbcf758cb32ad8b30ba3c`, compiled locally in Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. All 24 printed axiom declarations passed; only propext, Quot.sound, and Classical.choice where appropriate. No sorry or native_decide.

* The list of literal source tuples and its exact counting equivalence are defined in tuples/countTuples and countTuples_eq_literal. Images retain multiplicity, as proved in countTuples_map.
* exponent_decomposition, exponent_decomposition_unique, exponent_decomposition_bound exhaust the nonzero cyclic indices a+t*m, 0<=a<m, 0<=t<d, with Q=dm+1 and ell=dl. power_index_period, cyclic_power_blocks, cyclic_power_concentrated prove the block identity on literal arithmetic indices. Distinct blocks need not map to distinct image values for the modular contradiction, so no additional unstated coprimality assumption is used.
* tuple_count_concentrated and cyclic_diagonal_necessary give the modular obstruction for any postcomposition, with literal counts. The abstract diagonal_necessary also checks the identical result for an arbitrary field enumeration supplied with the block property.
* coprime_power_index_injective proves the cyclic-index injectivity when gcd=1. Finite injectivity/surjectivity equivalence, unique last-coordinate solution counting, and diagonal_criterion prove the exact iff for arbitrary finite input type with a complete duplicate-free list, the cyclic-power block/bijection properties, and bijective additive translations. The arity is n+1, excluding the non-original zero-variable case. The positivity of Q^(k-1) and finite f surjectivity-to-injectivity are proved rather than assumed.
* The identification of the multiplicative group of a finite field with a cyclic group, the conversion of the actual field power map to the exponent-index model, and the field addition laws supply the analytic bridge. They are standard field-theoretic facts, not formalized as a concrete field library here. The exact original g is not replaced by a narrower class: the proof is for arbitrary f, and substitution of g is legitimate. The unequal-exponent character/algebraic-integer extension remains analytic.

## Priority assessment

The primary v1 source itself poses this exact unrestricted iff. Its Theorem 5.21 is not already the unrestricted statement. Targeted searches for the conjecture/title and for diagonal sums of powers as multivariate permutation polynomials found general classical character-sum counts and the standard single-variable monomial criterion, not a direct earlier unrestricted classification. The proof is elementary and closely related to classical diagonal-equation theory, so this is a favorable **bounded** priority check, not an exhaustive novelty certificate. If a prior explicit theorem covering the same unrestricted statement is located, correct the count/status. The exact source problem is mathematically resolved by the candidate; a second distinct nonauthor ACCEPT and scoped priority clearance remain necessary before the repository counts it as internally verified.
