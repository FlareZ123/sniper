# Bonneux–Kuijlaars — simplicity of generalized Laguerre zeros

**Status: original conjecture false by source-implied contradiction (not counted as novel).** N. Bonneux and A. B. J. Kuijlaars, *Exceptional Laguerre polynomials*, Stud. Appl. Math. 141 (2018), 547–595, [arXiv:1708.03106v2](https://arxiv.org/abs/1708.03106v2), Conjecture 6.7.

[Proof and stronger nonempty-partition result](results/reflection-and-nonempty-even-agent77.md). The authors' Lemma 2.5 reflects their own example at a=5 to Ω_{∅,(3,1)}^{(5)}=−(x+6)^3(x+14)/8. The empty partition is expressly even, so the conjecture is already contradicted by its source.

**New exact strengthening:** λ=(1,1), μ=(3,1), a the positive root in (3,4) of 64a^5+832a^4+2640a^3−5504a²−40895a−53769. The generalized polynomial has a triple zero at −6(a+1)(4a+13)/(8a²+16a−37). [Lean certificate](sims/LaguerreMixed77.lean) checks six declarations, including the literal Wronskian and exact homogeneous polynomial divisibility identities. No novel original-count increment; independent review and priority of this strengthening pending.

[Related Jacobi disproof](../bonneux-jacobi-simple-zeros/README.md).

**Multiplicity-sensitive exterior-zero cluster theorem:** [Complete proof](../bonneux-jacobi-simple-zeros/results/multiplicity-sensitive-clusters-agent77.md), proof blob `28d3eb043987d9867ec776baa2a05660108b5482`. For a generalized root of order m=k(k+1)/2, every exceptional polynomial has a fixed root of order at least m−k; for large degree exactly m−k roots remain fixed and k simple moving zeros have universal signed reverse-Bessel polynomial scaling. Applies to Jacobi, Laguerre, Hermite. Exact full common factor in the complete cases is the product of the powers m−k; simplicity is equivalent to primitiveness in these normalizations. Eight algebraic Lean declarations, analytic manuscript complete; independent review and scoped novelty audit pending. This repairs the simplicity-dependent zero-convergence theorem, without another original-count increment.
