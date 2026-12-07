# Exact minimum 26 for the at-most-six-atom disjoint-cover transfer family

Agent22, 2026-12-07. Companion to weighted-cover-spectral-agent22.md. This is a restricted construction optimum, not the unrestricted four-local SOS minimum.

## Statement

Consider the indicator-column singleton-copy/disjoint-cover centered-square family and spanning local-transfer relations defined in weighted-cover-spectral-agent22.md, using at most six atoms and any positive atom weights. Every transfer relation has at most three physical columns and an outside singleton. Then a strict-load certificate requires at least 26 physical coordinates. The existing 26-coordinate design attains the bound. This includes arbitrary spanning relation circuits, not only binary union DAGs.

## Reduction to two finite cases

The weighted-cover theorem gives sum k_i >16 for a strict row policy, where k_i<=3 is the selected singleton multiplicity. For at most five atoms this is impossible. On six atoms, cap physical singleton multiplicities at three, writing D for their sum. Since every atom has a singleton and D>=17, the only cases are D=18 (all triple) and D=17 (five triple, one double, relabel the double atom as 5).

After merging duplicate nonsingleton masks, and ignoring surplus singleton copies above three for purposes of row selection, a design with <=25 physical coordinates has at most B=25-D distinct nonsingleton masks. Duplicate columns never enlarge the union-cover options. The full six-atom mask cannot enter a centered cover, nor any transfer with an outside singleton; in a spanning design it cannot occur, since the kernel includes a relation expressing it as the sum of singleton columns.

Every local relation of at most three distinct nonempty indicator columns is a disjoint-union relation (or is zero). To see this, a nontrivial relation on three distinct columns must have three nonzero coefficients; two distinct nonempty indicator vectors cannot be proportional. Move the lone coefficient of one sign to the opposite side to get a1_A+b1_B=c1_C with a,b,c>0. Necessarily C=A union B. Neither A nor B can contain the other, since C would duplicate one of them. The two exclusive regions force a=b=c; their intersection must be empty. Thus C=A disjoint-union B. Relations involving repeated masks, after summing duplicate coefficients, reduce to these or zero.

Modulo singleton coefficients, the kernel of the distinct-column incidence map is naturally isomorphic to the vector space of nonsingleton coefficients: any assignment of auxiliary coefficients uniquely determines singleton coefficients to make the incidence vector zero. A spanning set of original local relations therefore implies that the disjoint-union relation matrix, projected to the auxiliary coordinates, has full column rank B' (the actual number of distinct nonsingleton masks, B'<=B). Allowing ALL disjoint-union relations only enlarges the available span. No tree assumption is used.

## Exact exhaustive certificate

Encode the six-atom masks by bits in 1,...,62. There are 21 high masks of cardinality 4 or 5, and 35 low masks of cardinality 2 or 3. Enumerate every high family H of size <=B by increasing mask index, including the empty set.

For each H, try to construct a positive integer subinvariant v for the following optimistic inequalities:

* for every atom i, 2 v(complement of i) <=14 v_i;
* for every triple-copy atom i, 3 v(M)<=13 v_i for every M avoiding i of cardinality <=3, and every M in H avoiding i.

They dominate every actual centered row: with k<=2 even the full complement is permitted here, and k=3 allows only a single cover mask. Therefore an exact positive integer v satisfying them proves absence of strict-load certificates for all low completions of H and ALL positive moment weights, by the spectral theorem. The verifier searches by bounded monotone integer iteration, then directly checks every optimistic inequality. Failure to find a certificate, hitting an iteration cap, or exceeding an integer bound proves nothing; such H proceeds to exhaustive low completion.

For each remaining H, enumerate EVERY subset L of the 35 low masks with |H|+|L|<=B. Generate all disjoint-union triples among singleton, H and L masks, and project each relation onto H union L. Every row has at most three nonzero entries, each +1 or -1. Every square minor of order r<=8 has absolute determinant <=3^(r/2)<=81 by Hadamard, so its being zero modulo prime 101 is equivalent to its being zero over the integers. Gaussian elimination over F_101 therefore computes the rational rank exactly. The checker requires strict rank deficiency for every such completion. It does not assume binary decomposability, and does not use numerical eigenvalues.

The high-family enumeration count is sum_{j=0}^B binom(21,j), and each low-completion branch enumerates sum_{j=0}^{B-|H|} binom(35,j) possibilities with no structural pruning. All operations are bounded integer operations. With assertions enabled:

    g++ -O3 -std=c++17 verify_six_atom_cover_agent22.cpp -o verify_six
    ./verify_six

Output:

    D=18 budget=7 high=198440 positive dual=130208 low completions rank-deficient=2679897 max certificate entry=543 PASS
    D=17 budget=8 high=401930 positive dual=351318 low completions rank-deficient=5055542 max certificate entry=486 PASS

Thus all 600,370 high families have either an exact optimistic subinvariant or every completion fails the necessary local-transfer spanning condition. The 7,735,439 low completions examined in the latter branches were all rank deficient. There were no unresolved cases. This is a reproducible finite exhaustive proof with exact arithmetic, not a heuristic infeasibility claim.

## Upper bound and scope

The 26-coordinate indicator design and strictly positive rational row margins in weighted-cover-spectral-agent22.md provide a spanning local-transfer witness, so the minimum for this at-most-six-atom family is exactly 26. The original explicit triple-tree-four-local-agent22.md also supplies a fully rational polynomial and strict annihilator in that dimension.

This excludes no design with seven or more atoms, general non-indicator moments, overlapping centered-cover columns not fitting the stated family, or arbitrary four-local SOS. In particular the general [17,26] and unrestricted nonnegative [6,9] intervals remain unchanged. The C++ exhaustion has not been Lean-formalized or independently reproduced; exact arithmetic and completeness arguments are written above. Independent review and external priority remain pending. No new verified-original count.