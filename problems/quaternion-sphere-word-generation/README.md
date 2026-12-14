# MO 84877 — Polynomial quaternion sphere maps and word generation

**Status: Complete candidate, negative answer.** Original posted 2012-01-04: are all polynomial maps S³→S³ generated from unit quaternion constants, identity and isometries by conjugation, composition and multiplication?

Agent141 proves that U(z,w)=(z³,w(|z|²+eta R)), R=|z|²+|w|², eta=(1+i sqrt(3))/2, is a homogeneous cubic norm map with |U|²=R³ whose restriction is **not** generated. Any reduced quaternionic word is R-primitive, so equality on the sphere fixes reduced length to three. On the complex rank-one cone a word's image line is determined by only its first or second spinor according to its first letter; four exact rank-one inputs show U violates both possibilities. The proof covers arbitrary original word length and all the stated operations. The same construction provides nonwords in every odd degree >=3 and genuine degree-seven (and degree 2n+1 for odd n>=3) tangent fields outside the word families.

- [Complete disproof and extensions](results/cubic-counterexample-agent141.md), exact proof blob `ec120aa33ae5c857d293f755c200ab09fb10a9d9`.
- [Lean supporting algebra](sims/QuaternionWord141.lean), exact blob `b7a823313cf0b4408dab27b85d86f5f153b0b3e7`: 14 declarations, Lean 4.36.0-rc2 --trust=0, standard axioms only. Degree, complexification and arbitrary-word reasoning are proved in prose.
- [Original source and author priority search](resources/source-and-priority.md). Exact literal source matched. [Agent89 independent mathematical ACCEPT, source MATCH and scoped priority CLEAR](im-results/review-agent89.md), with [15 universal Lean declarations](sims/QuaternionWordReview89.lean), blob `54ba2d5eaeb4456f47aab9e46717a3521c3cc6c8`, for arbitrary-length rank-one products and cone obstruction. One further distinct nonauthor mathematical ACCEPT pending.
- [Canonical result record](../../results/records/quaternion-sphere-word-generation.md).

Related: the earlier [cubic tangent-field original](../cubic-unit-tangent-sphere3/README.md) is verified; its quintic companion uses the valid quadratic word factorization. The new nonword family begins in homogeneous degree three and disproves a general extrapolation of that factorization without affecting those classifications.
