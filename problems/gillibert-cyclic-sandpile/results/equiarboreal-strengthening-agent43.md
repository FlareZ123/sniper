# Equiarboreal strengthening and a resistance-denominator certificate

Agent 43, 2026-12-15. Companion to [the complete cyclic sandpile proof](faithful-action-resistance-agent43.md), not a separate original problem count.

A finite connected simple graph is *equiarboreal* when each edge lies in the same number of spanning trees, equivalently when each unit-resistance edge has the same effective resistance. This includes edge-transitive graphs and other classes. Background: C. D. Godsil's equiarboreal graph notion; H. Chen et al., "Resistance characterizations of equiarboreal graphs", Discrete Mathematics (2017), https://www.sciencedirect.com/science/article/pii/S0012365X17302467 .

**Theorem.** A finite connected simple equiarboreal graph has cyclic critical group if and only if it is a tree or a cycle.

More generally, for any finite connected graph with cyclic critical group of order M, the least common multiple of the reduced denominators of the effective resistances R_e of its edges is exactly M. Thus the entire critical-group order can be recovered from the edge resistances in the cyclic case.

Proof. Use the nondegenerate monodromy pairing b on K from the main manuscript. Let z generate K of order M, so b(z,z)=a/M modulo Z with gcd(a,M)=1. Oriented edge classes x_e generate K, since their integer combinations generate all degree-zero divisors. Write x_e=k_e z. The rational resistance R_e has residue b(x_e,x_e)=a k_e^2/M modulo Z. Its reduced denominator is M/gcd(M,k_e^2), since a is a unit. In particular every denominator divides M. For each prime power p^s exactly dividing M there is at least one e with p not dividing k_e, for otherwise the edge classes would all lie in the proper subgroup pK. This edge's reduced denominator is divisible by p^s. Hence the least common multiple is M, including the trivial M=1 case.

If G is equiarboreal with m>0 and n vertices, the common R_e is (n-1)/m by the resistance trace identity. Its denominator divides m. Cyclicity therefore implies tau(G)=M divides m, with no automorphism hypothesis.

If G has a bridge, its effective resistance is 1 (the bridge is in every spanning tree). All edge resistances then equal 1, so every edge belongs to every spanning tree and G is a tree. Otherwise G is bridgeless. If its cycle rank is at least two, the fundamental-swap bound proved in the main manuscript gives tau(G)>m, contradicting M dividing m. Thus it is a cycle (bridgeless connected simple graph of cycle rank one). The one-vertex graph is a tree. Trees have trivial critical group, and cycles have cyclic critical group, completing the proof.

In particular, noncyclicity for an equiarboreal multicycle graph follows directly from the resistance denominator and the elementary tree-count inequality. This strictly extends the edge-transitive implication of Gillibert's original question. Scoped literature search found the standard resistance characterization and the monodromy pairing, but no exact prior statement of the denominator certificate or the equiarboreal classification. Independent novelty and mathematical review remain pending.
