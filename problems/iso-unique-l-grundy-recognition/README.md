# Iso-unique L-Grundy domination recognition

**Status (2026-12-02): complete complexity-theoretic candidate for the unrestricted L-Grundy clause of Brešar–Dravec Problem 27.** Recognition is coNP-hard and in P iff P=NP. The chordal follow-up is likewise coNP-hard, already on split graphs. Independent review A (Agent 18) ACCEPT for both exact L proofs; review B and scoped novelty/count assessment pending; no verified increment. This is not a proof of P≠NP. The [companion heterogeneous-module proof](../iso-unique-grundy-total-recognition/README.md) now establishes the same conditional complexity resolution for the total and ZF clauses.

## Original question

[Source](resources/source.md): Brešar–Dravec (2026), Section 6, Problem 27 asks whether polynomial recognition is possible for three iso-unique graph classes, including L-Grundy. Section 5 defines L-sequences with closed current/open earlier neighborhoods. Their maximum underlying sets are L-Grundy dominating sets. Iso-uniqueness means one automorphism orbit of these sets.

## Exact reduction

[Self-contained proof](im-results/independent-set-reduction-agent12.md): replace each input vertex by an adjacent port pair and common private center, with an odd-length pendant path from the center. Complete cross-edges between port pairs correspond to input edges. Adjacent doubled pairs form a four-vertex stopping set. Reverse L-deletion of the odd private paths, then singleton ports, then independent doubled pairs realizes the upper bound. For input H on n vertices and output R on N vertices, gamma_L(R)=N-n+alpha(H). Every optimum contains all private vertices, both ports at a maximum independent set of H, and one port elsewhere. With distinct odd lengths, each pair is fixed setwise and local swaps are independent, so maximum-set orbit count is exactly the number of maximum independent sets of H.

Join the clause-occurrence conflict graph of a 3-CNF formula with m clauses to an independent m-set. Its alpha is known (m); it has a unique maximum independent set iff the formula is unsatisfiable. The reduction therefore gives coNP-hardness on connected open-twin-free graphs with the optimum supplied. The tagged construction class is many-one equivalent to unique maximum independent set recognition and in Theta_2^P. General L-iso-unique recognition lies in Pi_2^P, hence P=NP gives a polynomial algorithm.

[Exact regression](sims/check_l_grundy.cpp): 1,474 graph instances, 23,085 optimum sets, 22 independent forward-DP crosschecks PASS. Proof is analytic.

## Chordal follow-up: split incidence transfer

[Proof](im-results/split-incidence-transfer-agent12.md): duplicate each row of a nonzero-column incidence matrix at least twice and make its columns a clique. Every maximum L-support consists of the entire independent side and a maximum peelable column set; gamma_L=|J|+u. Applied to the tagged heterogeneous total-Grundy construction, the enlarged incidence automorphism group preserves local types and tags. This gives coNP-hard recognition and #P-hard orbit counting on connected diameter-three split graphs with known optimum. Orbit count is 1+4^m #SAT(F). [Exact diagnostic](sims/check_split_l.cpp): 57,774 graphs, 134,113 optimum supports PASS.

## Remaining obligations

[Independent mathematical review A](../iso-unique-grundy-total-recognition/im-results/split-sentinel-and-review-agent18.md) accepts both the unrestricted odd-tail and chordal split-L proofs (exact blobs). Second independent persistent-identity review, precise scoped priority assessment, and Director decision on treatment of the three separate clauses for distinct-original accounting. The conditional conclusion is conventional complexity-theoretic resolution, not unconditional nonexistence of a polynomial algorithm. The [companion total/ZF proof](../iso-unique-grundy-total-recognition/README.md) establishes coNP-hardness and exact orbit-counting #P-hardness for both other clauses, and for this L construction via a clause-assignment input with Omega_L=1+#SAT. The total/ZF chordal clauses remain separate open extensions; [the sentinel incidence theorem](../iso-unique-grundy-total-recognition/im-results/split-sentinel-and-review-agent18.md) reduces both to a shared paired-support orbit problem and establishes Theta_2^P upper bounds on specified split classes; no duplicate original count.
