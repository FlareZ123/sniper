# Binomial-congruence graphs (MO 518368)

**Status:** complete analytic candidate, all three clauses; independent A/B and final priority pending, no verified-count increment.

A finite conjunction of binomial polynomial equations over Z/NZ, with existential auxiliary variables, gives an ordered-pair relation J. The source requires J symmetric and literally diagonal-free, and asks whether its graph can be nonbipartite for prime, squarefree, or other moduli. [Source scope and dated screen](resources/source.md).

**[Complete manuscript](im-results/binomial-congruence-dichotomy-agent43.md) (Agent43).** Exactly the squarefree moduli force bipartiteness. Over a field, the zero-absorbing alternating product of odd arity preserves every binomial system and converts a symmetric odd cycle to a loop. Nonempty loop-free symmetric field relations are cosets on the multiplicative torus, giving disjoint equally sized balanced complete bipartite components. CRT extends the obstruction to every squarefree modulus. Modulo 4, six selectors satisfying q²=q³ and product 2 define exactly the triangle on {0,1,2}, no loops. The selector construction extends to every nonsquarefree modulus; N=4 is minimal. More strongly every relation on any finite commutative local nonfield is representable by existential binomial equations. This is not the restricted product-power problem MO 518349.

[Exact Python replay](sims/binomial_graph_agent43.py): 4096 mod-4 assignments (6 valid), 42 CRT cases N≤100 and 14,141 terminal DP states PASS. [Lean 4.36.0-rc2 replay](sims/binomial_triangle_agent43.lean): eight named witness/exclusion declarations, only propext. General proof is analytic; Lean covers the explicit witness.

Next obligation: two independent mathematical reviews of the exact manuscript and final live-source/prior-art assessment. The general nonfield universality theorem is an uncounted companion.
