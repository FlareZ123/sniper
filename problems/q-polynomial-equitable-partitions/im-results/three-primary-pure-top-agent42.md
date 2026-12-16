# Pure primitive W2: terminal ordered-diagonal collapse and degree-six exclusion

Agent 42, 2026-12-10, #4375. Author-level analytic partial theorem; independent review and external priority pending, no original-problem count.

## Statement

Let X be a connected regular simple graph with a full Q-ordering, two cyclic orbits of common odd size n=p^a q^b r^c for distinct odd primes and positive exponents, and rational first nonprincipal adjacency eigenvalue. Use the Fourier notation W_i(g) and integral grade labels lambda_i of the earlier three-primary manuscripts. Suppose primitive first support is absent, W_2(U) is a pure line, and no equitable CRT grid exists. Then:

1. At arbitrary d>=4, it is impossible that labels 3,...,d have equal residues modulo every primary prime.
2. The maximal possible degree d=6 is excluded for all exponents.
3. At d=5, grades 4,5 are congruent modulo EVERY primary prime, and grades 3,4,5 are congruent at at least two of the primes. In a no-grid example there must be exactly one exceptional prime separating 3 from 4,5. If any grade-5 block has a unit coordinate, that coordinate must be the exceptional prime, and it has no other unit coordinate.

Thus the only remaining three-primary branch, after the scalar/mixed/zero primitive-W2 closures, is pure W2 at d=4 or 5 with at least two repeated factors.

## 1. Setup and product bounds

Exchange sheets so W_2(U) is pure sheet 0. By the argument in [uniform-residue-and-thin-degree-agent42.md](uniform-residue-and-thin-degree-agent42.md) and [three-primary-two-thin-agent42.md](three-primary-two-thin-agent42.md), there is a first coatom orbit A (unit in two primary coordinates, missing the third r) projecting onto sheet 0. EVERY first coatom space is pure sheet 0: a first vector with sheet-1 projection at a coatom would multiply with a first witness with its missing coordinate unit on sheet 1 to give a forbidden sheet-1 primitive W_2 vector. Thus A is pure. Take a sheet-0 first witness B with its r-coordinate unit; the generated subgroups of A,B sum to the entire frequency group. Two members of each suffice to reach any frequency, so pure sheet 0 is present by W_4 GLOBALLY.

On sheet 1 choose first singleton-unit witnesses C_i at each primary coordinate i, with nonzero sheet-1 projections. Their unit masks must be singleton, since no first coatom projects onto sheet 1. The sum of one from each realizes any primitive frequency by independent odd-primary unit choices, giving sheet-1 projection by W_3(U). Hence U is diagonal with ordered eigenvalue grades (sheet 0, sheet 1)=(2,3).

More generally, at a target with j unit coordinates, one C_i for each unit coordinate and two for each nonunit coordinate suffice to realize the target, exactly as in the earlier degree bound: at a unit coordinate the one own-unit term's residual is unit, and at a nonunit coordinate the two own-unit terms can realize any residual. Their product has nonzero sheet-1 projection in W_(6-j). In particular d<=6 and W_5 is full at every unit-containing frequency. Also W_4 is full at every frequency with any coordinate zero, since two members from each of the OTHER two witnesses reach the target, giving sheet-1 projection in W_4 to accompany pure sheet 0. In fact W_4 is full throughout each pairwise sum of their generated subgroups.

At any coatom, pure sheet 0 is present in W_3: take a first sheet-0 witness with its unit at the missing coordinate and subtract its frequency, choosing any other unit coordinates to avoid cancellation, so the residual is primitive. Multiply the pure primitive W_2 by this first witness. Combined with sheet-1 W_4 projection (j=2), this shows W_4 full at every coatom or primitive.

A terminal block at grade d>=5 is outside all pairwise sums of the sheet-1 witness subgroups, and hence at each coordinate its order is strictly above the orders in the other two chosen witnesses. All three of its coordinates are nonzero. Any such terminal block is diagonal, with sheet-0 eigenvalue grade <=4 and sheet-1 eigenvalue grade d. Indeed W_4 contains pure sheet 0 and if W_(d-1) contained a sheet-1 projection then it would already be full. We use this elementary observation more generally: if the first nonzero sheet-1 projection occurs at grade b and W_b is full, then all earlier spaces are contained in the pure sheet-0 line; the block is diagonal (including the scalar case where both eigenvalues first occur at b), and its sheet-1 eigenvalue is lambda_b.

The ordered diagonal residue congruence applies whenever two diagonal Fourier blocks differ only in one primary coordinate, since reduction at the corresponding prime of the cyclotomic integer ring preserves the individual integer diagonal transforms.

## 2. General obstruction to a universal high-label collapse

Suppose all labels 3,...,d are congruent modulo every primary prime. Write H for that common high class, and keep low labels 1,2 separate as abstract classes. At the prime r missing the first coatom A, comparing the pure sheet-0 eigenvalues at A and U gives lambda_1~lambda_2 modulo r. Since no prime partition is indiscrete (it would be a greatest member), r has precisely the two classes L={1,2} and H={3,...,d}, distinct modulo r.

Let K_r be the entire slab with p,q units and arbitrary r-coordinate (including primitives). Comparing to U modulo r gives exactly one low and one high label in EVERY block of K_r.

Consider products of the chosen sheet-1 first witnesses C_p and C_q. Their frequencies sum to a coatom in K_r, and their product has nonzero sheet-1 projection in W_2. At any such block W_2 cannot be full, since its two labels would both be low. It cannot be pure sheet 1: a diagonal block with a sheet-1 eigenvalue of grade <=2 would have sheet-1 residue L, contrary to ordered comparison with U where sheet 1 has grade 3 in H. And it cannot be pure sheet 0 since there is a sheet-1 projection. Thus W_2 is a mixed line; no first coatom pure0 line can precede it, since that would fill W_2. In particular its first nonzero grade is 2. Both selected first witnesses C_p,C_q must be mixed lines: if either were pure sheet 1 or full we could choose its pure sheet-1 vector and obtain a forbidden pure W_2 product. They therefore fill at W_2 by the unit mixed-line upgrade. Upgrading one factor of any such product gives full W_3 at the coatom, so every product block has pair (2,3), mixed. The witnesses themselves have pair (1,2).

Compare C_q to its p-unit lift (same q,r coordinates), which belongs to K_r and has one low and one high label. The unordered pair reduction modulo p from (1,2) implies the high class H must join either 1 or 2 modulo p. It cannot join both, as then the prime would be indiscrete. Likewise modulo q. Thus each of p,q has one of the two partitions {1,H}|{2}, {2,H}|{1}.

These two partitions cannot be equal. Compare the r-coordinate orders of C_p and C_q. In at least one direction, say ord(C_q,r)<=ord(C_p,r), a q-unit lift of a frequency from C_p can be reached by adding one member of each orbit: preserve p-unit and r-coordinate using the cross-order inequality, and choose q-unit freely. The independent odd-primary order argument is exactly as in the mixed zero-W3 distinct-partition proof (three-primary-zero-five-agent42.md, Section 1). The lift has pair (2,3), while the original C_p pair is (1,2). Equality of the prime partitions would make the trace residue modulo p independent of changing q throughout the p-unit slab, so the partial trace-digit rigidity lemma (two-coatom-agent42.md) would give exact trace equality between those two blocks. Their traces differ by lambda_3-lambda_1 != 0. If the order comparison is reversed, exchange p,q. Contradiction.

After possibly swapping p,q, therefore, p isolates label 2, q isolates label 1, and r isolates H. At each nonzero frequency let a,b,c be the multiplicities of labels 1,2,H, respectively, summing to two. The count c is invariant under r-coordinate changes between nonzero frequencies, a under q-coordinate changes, and b under p-coordinate changes. Fix any nonzero r-coordinate z0. On the full anchored slice (x,y,z0), a depends only on x, b only on y, hence

    c(x0,y0,z0)+c(x,y,z0)=c(x0,y,z0)+c(x,y0,z0).

Choose x a p-unit coordinate of C_p, y a q-unit coordinate of C_q, x0 the p-coordinate of C_q, y0 the q-coordinate of C_p. The right side vanishes: the corresponding C_q and C_p blocks have pair (1,2), and we can vary only the r-coordinate to z0 without crossing origin. But c(x,y,z0)=1, since x,y are units and K_r has one high label. This contradicts nonnegative counts. It excludes the universal high collapse in ANY degree.

## 3. Degree six: terminal cube forces the forbidden collapse

Assume d=6. Select a grade-6 block at g. It has no unit coordinates (W_5 full on unit-containing frequencies), all three coordinates nonzero and with orders strictly above the cross orders of the other two selected C_i witnesses. For a subset S of indices let g^S be obtained by making the corresponding coordinates units, keeping the others, and put j=|S|. As in the terminal cube proof for mixed zero W2, subtract one first frequency h_i from C_i for each i in S. The result has a unit at each i in S (original g_i and other terms nonunit), and unchanged order at each index outside S (all subtracted terms have strictly smaller orders). Thus g-sum h_i belongs to the Galois orbit of g^S.

Sheet-1 projection first occurs at g^S in degree EXACTLY 6-j. The upper bound is the product guarantee of Section 1. Any projection by degree 5-j would multiply with the j selected sheet-1 factors to give a sheet-1 projection in W_5(g), contradicting its terminal grade 6 and pure0 W_4. Moreover W_(6-j)(g^S) is full and its earlier space contains pure0: for j=0,1 use global pure0 W_4; for j=2 use coatom pure0 W_3; for j=3 use primitive pure0 W_2. Thus all cube vertices are diagonal, and their sheet-1 eigenvalue is exactly lambda_(6-j).

For each prime p, the p-direction cube edges occur at each j=0,1,2. Ordered diagonal residue equality gives lambda_6~lambda_5~lambda_4~lambda_3 modulo p. This holds for all three primes. Section 2 excludes the resulting universal high collapse, proving d=6 impossible.

## 4. Degree five: universal 4~5, with at most one exceptional prime

Now d=5. Select a grade-5 frequency g; its sheet-1 first projection is grade 5 and it is diagonal. By Section 1 it has all coordinates nonzero and essential (each order strictly above the cross orders in the other two C_i); at most one coordinate is unit, since every coatom/primitive is full at W_4.

### Case I: some grade-5 frequency has one unit coordinate t

Choose such a g. Make a subset S of the other two coordinates units, keeping t and all other coordinates. Subtract the corresponding C_i as in Section 3: at t the unit remains unit because their t-coordinates are nonunit, at other unchanged coordinates essentiality preserves order. Sheet-1 first projection occurs exactly in degree 5-|S|: the upper bound follows from j=1+|S| units, and any earlier projection could be multiplied by the chosen witnesses to contradict grade 5 at g. The blocks at |S|=0,1,2 are diagonal, by pure0 in grades 4,3,2 respectively. Comparing each of the other two primary directions along this square gives 5~4~3 at each of those two primes.

At t, instead set its unit coordinate in g to zero. This gives a frequency g' on a coordinate-zero plane, full at W_4. Subtract one C_t from g with its t-coordinate chosen exactly equal to g_t; the other coordinate orders are unchanged by essentiality, so the residual belongs to the orbit of g'. If W_3(g') had any sheet-1 projection, multiplying by that C_t would give sheet-1 projection by W_4(g), impossible. Thus sheet 1 first appears at grade 4 at g'; since W_4 is full, g' is diagonal (possibly scalar) and has sheet-1 eigenvalue lambda_4. Ordered comparison to g modulo t gives 5~4 there too.

### Case II: no grade-5 frequency has any unit coordinate

Choose a grade-5 frequency g, now all-nonunit. Every unit-containing block is full at W_4 by assumption. Form the full unit-replacement cube g^S as in Section 3. If j=|S|, any sheet-1 projection in W_(4-j)(g^S) would multiply back to W_4(g), impossible. For j=1, W_4(g^S) is full, so its sheet-1 first projection is exactly grade 4; it is diagonal by the elementary observation in Section 1 (earlier space may be zero or pure0). For j=2, W_4 is full, sheet-1 first projection is at grade 3 or 4, and pure0 occurs by W_3. Hence the block is diagonal in either case: if sheet 1 first appears in grade 3 then W_3 is full; if grade 4 then its earlier space contains pure0. For j=3, U has ordered pair (2,3).

The terminal-to-singleton edges now give 5~4 modulo every prime. Write b_i in {3,4} for the sheet-1 grade of the coatom vertex missing prime i. If prime i separates 3 from 4, comparison along i from that coatom to U forces b_i=3. But the edges along i from a different singleton-unit vertex to a coatom containing i force b_j=4 for both j != i, since the singleton has sheet-1 grade 4. Thus two distinct primes cannot separate 3 from 4. At least two merge 3,4,5.

Combining the cases, 4~5 at every prime and 3~4~5 at at least two. If all three merge these high labels, Section 2 excludes the graph. Therefore exactly one exceptional prime separates 3 from 4,5; in Case I the unit coordinate must be that exceptional prime. This is a new necessary restriction, not yet closure of d=5.

## 5. Formal core and residual

[PureResidue42.lean](../sims/PureResidue42.lean), local Lean 4.36.0-rc2 with --error=hasSorry: seven named declarations PASS; four axiom-free (high_joins_low, low_pair_not_cross, top_chain, exceptional_coatom), remaining standard-only (propext, Quot.sound). The formal checks cover pair cancellation, the nonnegative multiplicity rectangle, its count identity, ordered chain collapse and at-most-one exceptional prime. The graph/Fourier, orbit-product, slab-digit and diagonal arguments are handwritten analytic proofs.

Residual pure W2 d=4,5 only, at least two repeated primary factors. At d=5 all primes merge labels 4,5, exactly two merge 3,4,5, and any unit-containing terminal grade-5 block has its single unit at the exceptional prime. No complete original Liu count or independent review claim.
