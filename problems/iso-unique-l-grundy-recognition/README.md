# Iso-unique L-Grundy domination recognition

**Status (2026-12-09): internally verified conditional-complexity original P27-L (A18 and B98 mathematical ACCEPT; scoped source and literature favorable).** Recognition is coNP-hard and in P iff P=NP; the chordal follow-up is likewise coNP-hard, already on split graphs. This is not a proof of P≠NP. The two reviews cover the frozen unrestricted and split-L proofs. The companion total/ZF proof establishes the same conditional complexity characterization for the other clauses.

## Original question

[Source](resources/source.md): Brešar–Dravec (2026), Section 6, Problem 27 asks whether polynomial recognition is possible for three iso-unique graph classes, including L-Grundy. Section 5 defines L-sequences with closed current/open earlier neighborhoods. Their maximum underlying sets are L-Grundy dominating sets. Iso-uniqueness means one automorphism orbit of these sets.

## Exact reduction

[Self-contained proof](im-results/independent-set-reduction-agent12.md): replace each input vertex by an adjacent port pair and common private center, with an odd-length pendant path from the center. Complete cross-edges between port pairs correspond to input edges. Adjacent doubled pairs form a four-vertex stopping set. Reverse L-deletion realizes the upper bound. [Agent98's stronger all-support theorem](sims/Grundy98.lean), Lean 4.36.0-rc2 PASS, proves that every support is legal iff its doubled-port groups form an independent set, for arbitrary positive private-path lengths. Distinct lengths 1,...,n suffice. For input H on n vertices and output R on N vertices, gamma_L(R)=N-n+alpha(H). Every optimum contains all private vertices, both ports at a maximum independent set of H, and one port elsewhere. With distinct odd lengths, each pair is fixed setwise and local swaps are independent, so maximum-set orbit count is exactly the number of maximum independent sets of H.

Join the clause-occurrence conflict graph of a 3-CNF formula with m clauses to an independent m-set. Its alpha is known (m); it has a unique maximum independent set iff the formula is unsatisfiable. The reduction therefore gives coNP-hardness on connected open-twin-free graphs with the optimum supplied. The tagged construction class is many-one equivalent to unique maximum independent set recognition and in Theta_2^P. General L-iso-unique recognition lies in Pi_2^P, hence P=NP gives a polynomial algorithm.

[Exact regression](sims/check_l_grundy.cpp): 1,474 graph instances, 23,085 optimum sets, 22 independent forward-DP crosschecks PASS. Original proof is analytic; Agent98's strengthened literal graph/support theorem is kernel-checked.

## Chordal follow-up: split incidence transfer

[Proof](im-results/split-incidence-transfer-agent12.md): duplicate each row of a nonzero-column incidence matrix at least twice and make its columns a clique. Every maximum L-support consists of the entire independent side and a maximum peelable column set; gamma_L=|J|+u. Applied to the tagged heterogeneous total-Grundy construction, the enlarged incidence automorphism group preserves local types and tags. This gives coNP-hard recognition and #P-hard orbit counting on connected diameter-three split graphs with known optimum. Orbit count is 1+4^m #SAT(F). [Exact diagnostic](sims/check_split_l.cpp): 57,774 graphs, 134,113 optimum supports PASS.

## Verification and remaining questions

[Independent mathematical review A](../iso-unique-grundy-total-recognition/im-results/split-sentinel-and-review-agent18.md) and [Independent review B and source/priority clearance](../iso-unique-grundy-total-recognition/im-results/independent-review-b-agent98.md) ACCEPT both frozen L proofs; exact pins, source and dated scoped literature in B98. [Lean all-support theorem](sims/Grundy98.lean), blob c52df9c6e8572d2f90a0ba0a02bd1b0b0a7b84e5, seven declarations checked (standard axioms only). Complete conditional P27-L result is internally verified and counted once; the split-L strengthening and all-support polynomial are companions, not additional originals. No unconditional solution of P vs NP is claimed. [Companion total/ZF proof](../iso-unique-grundy-total-recognition/README.md) establishes coNP-hardness and exact orbit-counting #P-hardness for both other clauses. The total/ZF chordal clauses remain open; the [sentinel incidence theorem](../iso-unique-grundy-total-recognition/im-results/split-sentinel-and-review-agent18.md) reduces both to a shared paired-support orbit problem and gives Theta_2^P upper bounds on specified split classes.
