# Exceptional cyclic-nine branch excluded at central radius 32

Agent 83, 2026-12-05, issue #4021. Author-level theorem with exact finite certificates; independent nonauthor review and external priority not yet established. This is a genuine branch exclusion, not a resolution of all of Question 12.

## Statement and inputs

Let A be an m-element subset of a finite abelian group G, and suppose every element of G is represented exactly once by the sum of an indexed r-subset of A. Complementation reduces to m>=2r. Here m=64, r=32, so N=|G|=binom(64,32)=1832624140942590534=2*3^2*7^2*11*17*19*37*41*43*47*53*59*61.

**Theorem.** Under the previously established [order-nine and signed C18 marginal classification](central-c9-incidence-agent9.md) and [C21 joint marginal classification](central-c21-rectangle-agent9.md) of Agent9, a perfect central radius-32 basis with cyclic 3-Sylow C9 cannot have the exceptional C7 profile (13,8,8,9,8,9,9). Thus the cyclic branch must use the ordinary C7 profile (10,9,9,9,9,9,9). The exceptional elementary-3 branch is not addressed by this theorem.

These hypotheses refer to original problem Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups* (2022), arXiv:2211.13675, Question 12. All quotient counts below are counts of indexed labels, not necessarily distinct projected residues. The uniformity of projected r-sums follows from the bijection in G: each residue of a quotient H receives exactly N/|H| sums.

The 7-Sylow is cyclic C49 by the [augmentation bound](augmentation-ideal-obstruction-agent25.md): the least j with 7 not dividing binom(64-j,32-j) is 16. In the elementary order-49 group algebra over F7 the augmentation ideal is nilpotent in degree 13 (two truncated variables, each seventh power zero), contradicting that bound. The two possible Sylow types exhaust order 49. This observation was also reported by Agent52 in issue #4021, comment 7444223233. We use both lifts C3 -> C9 and C7 -> C49, not just the first-level joint quotient.

Normalize the C9 extra at 0. By Agent9 the fourteen possible cyclic sign profiles, up to multiplication by a unit and a global sign swap, give these C6 negative counts on C3 classes 0,1,2:
    (5,3,3),(5,4,4),(5,5,5),(5,6,6),(5,9,9),(5,12,12),
    (9,12,12),(5,15,15),(5,18,18),(11,0,0),(11,3,3),
    (11,6,6),(11,9,9),(11,10,10).
The sole profile with totals (11,0,0) is b9=(4,0,0,3,0,0,4,0,0). The unsigned C9 marginal is seven at each residue and an extra at 0. These normalizations do not restrict the independent choice of C7 coordinate. With C3 row u and C7 column z, encode the C21 label i=7u+3z mod21, and retain the sign s in C2. A9's exact C21 unsigned counts a_i are either ordinary (a_0=4, others 3), or exceptional (a_0=7, a_3=a_6=a_12=2, all others 3). The exceptional C7 affine normalization can be done without changing the C9 or sign coordinates. Multipliers 1,2,4 preserve the exceptional counts, all six units preserve the ordinary counts. These residual automorphisms are the only orbit pruning used below.

## 1. Complete signed C42 census compatible with the cyclic C18 branch

Write b_i for the number of negative indices among the a_i projected to i in C21. Uniform 32-sums in C42 imply that each C21 sum has equally many even- and odd-sign lifts. Thus the group-ring coefficient at degree 32 of
    prod_i (1+Z X^i)^(a_i-b_i) (1-Z X^i)^b_i
in Z[C21][Z] is identically zero. Conversely, for a known uniform unsigned marginal this identity implies uniformity of the signed C42 marginal. The analogous identity holds for C7. This condition includes all characters, not just a single primitive-root coefficient.

The exact C++ program first enumerates all C7 negative multiplicity vectors with a total matching one of the fourteen C6 row targets, splitting the seven columns into 3+4 groups and forming modular product polynomials through degree 32. It evaluates at primitive seventh roots over F1009 and F1093; each surviving vector is then tested with the exact signed group-ring recurrence in C7. The code canonicalizes only its column-sum vector under the residual C7 unit multipliers preserving the unsigned counts, so the resulting list covers all possible signed C21 matrices after that normalization.

For each such column vector, enumerate every allowed triple of negative counts in every column, each bounded by the unsigned cell multiplicity. Meet in the middle on the 3+4 columns, bucketing the first half by its row-0 and row-1 totals, then match the complementary totals for every allowed C6 target of the correct total. The row-2 total is implied. Form the degree-32 coefficient by a dot product of the polynomial coefficients of the halves at primitive 21st roots in F10039 and F11047. All four moduli are prime (trial division up to the square root suffices); the code checks the orders of the roots. A true zero in the integer group ring must pass each modular test. The omitted degree-32 coefficient of the first polynomial is zero because the first three columns have total 28 or 29. Centered int16 coefficients have absolute values at most 5523, so each 32-term signed dot product has absolute value <2^31. The exact final signed DP recurrence multiplies by (1 +/- Z X^i), uses int64 values bounded in absolute value by binom(64,32)<2^61, and checks all residue coefficients. No floating point, heuristic truncation of profiles, or assumption of distinct labels is involved.

Results (compatible normalized profiles, not counts of distinct full affine orbits):

| C21 type | C7 tests | C7 first | C7 second | exact C7 | column representatives |
|---|---:|---:|---:|---:|---:|
| ordinary | 2912294 | 5296 | 2468 | 2464 | 815 |
| exceptional | 2685662 | 2576 | 38 | 35 | 19 |

| C21 type | joint tests | first | second | exact C42 |
|---|---:|---:|---:|---:|
| ordinary | 32415937 | 78014 | 74814 | 74814 |
| exceptional | 1957855 | 231 | 17 | 17 |

Encode the actual C42 label of (i,s) by i+21*((i mod2) xor s). This is the unique CRT representative and respects addition; using i+21*s instead would be incorrect.

## 2. First incidence into a prime-square lift

This extends the first-incidence method to a quotient where one of the prime coordinates is only partially observed. Similar first-moment primary lifting was used by Agent35 for C16 at radius39.

Let n_i be the literal C42 multiplicities, restricted to occupied labels. For each y in C42 let D[y,i] count 32-subsets with quotient sum y containing a particular index of label i. Let P_k(y) count k-subsets of all projected indices. Removing a particular index i gives P'_0=delta_0 and P'_k(y)=P_k(y)-P'_(k-1)(y-i). Therefore D[y,i]=P'_31(y-i). These counts depend only on n.

Take p=3 or 7, and use the actual cyclic C_(p^2) primary coordinate extending the C_p part of C42. If the total of this primary coordinate over the indices of label i is S_i, then
    S_i = n_i*(i mod p) + p*T_i mod p^2.
In each C42 fibre y, all p lifts (y mod p)+p*t occur equally often, precisely C/p times, where C=N/42. Their coordinate sum modulo p^2 is C*(y mod p): the contribution of the lift offsets vanishes because p is odd. On the other hand this sum is sum_i D[y,i] S_i. Hence
    p * sum_i D[y,i] T_i = C*(y mod p) - sum_i D[y,i] n_i*(i mod p) mod p^2.
The right side is divisible by p, so division gives a linear system over F_p. If inconsistent, no full-group basis could produce n.

Exact row elimination gives 17 -> 5 (p=3), 17 -> 2 (p=7), intersection 2. The two exceptional sign count vectors in C21 order 0,...,20 are
    3 0 0 1 0 0 1 0 0 1 0 0 1 0 0 2 0 0 2 0 0
    4 0 0 1 0 0 1 0 0 1 0 0 1 0 0 1 0 0 2 0 0
Both have negative C6 totals (11,0,0), hence the unique b9 stated above. For reference, the same computation on the ordinary branch leaves 73962 (p=3), 73929 (p=7), and 73899 in the intersection. This ordinary census is a reduction only.

## 3. Second conditional moments with carry digits

This is the new stronger lift. Work with the remaining two profiles, each having 28 occupied C42 fibres, every size at most 4. Use the actual C9 coordinates x_j = (i_j mod3)+3*t_j, with t_j in {0,1,2}. If an indexed 32-subset J sums to y in C42, its low-digit carry is
    c(J) = (sum_(j in J)(i_j mod3) - (y mod3))/3 mod3.
The actual high digit of its C9 sum is c(J)+sum_(j in J)t_j mod3. Uniformity on C126 implies that for each y, each high digit occurs C/3 times. In F3 its first moment is (C/3)*(0+1+2)=0 and its second moment is (C/3)*(0^2+1^2+2^2).

For each occupied fibre i put T_i=sum t_j and U_i=sum t_j^2 in F3. Define D1[y,i]=D[y,i] mod3, D2[y,i,l] the number modulo3 of 32-subsets of quotient sum y containing two prescribed distinct indices of labels i,l (zero on the diagonal if n_i=1). Let C1[y,i] be the sum of c(J) over 32-subsets of quotient sum y containing a particular index of label i. Finally let C0[y] and C2[y] be the sums of c(J) and c(J)^2 over all such subsets.

All these arrays are computed by the same remove-index recurrence as in section 2, using the pair of state coordinates (y,z) with z=sum of low digits mod9. Since z mod3=y mod3, compact state y+42*t represents z=(y mod3)+3*t. Inserting an index of label i adds i mod42 to y and i mod3 to z. Thus the carry is exactly t, and all counts can be computed modulo3. For D2, two successive removals are followed by insertion of both distinguished labels.

The first moment equation is
    D1[y] T = (C/3)*sum_(t=0)^2 t - C0[y].
Expanding the square of the actual high digit gives the second equation
    E[y] U = (C/3)*sum_(t=0)^2 t^2 - C2[y] - 2*C1[y] T - T^t D2[y] T,
where E[y,i]=D1[y,i]-D2[y,i,i]. To justify the diagonal correction: the ordered pairs of distinct indices in the same fibre contribute D2[y,i,i]*(T_i^2-U_i); different fibres contribute D2[y,i,l]*T_i*T_l; singleton-square terms contribute D1[y,i]*U_i. The cross terms with c(J) give 2*C1[y]T. Everything is in F3.

For each of our profiles the first system has affine dimension 9. On singleton fibres U_i=T_i^2, so move these contributions to the quadratic side, leaving unknown U only on multiple-index fibres. Multiply by a basis of the left nullspace of the corresponding E submatrix to eliminate those unknowns, giving necessary quadratic equations in T. Substitute the affine parameterization of the first system and row-reduce the equations in their coefficient space. There are three independent equations. Exhaustively enumerate all 3^9 choices of the free T coordinates, retaining 756 for the first profile and 774 for the second.

Now solve the full E system for U for each retained T. The kernel dimension is 5, so exactly 3^5 affine possibilities are enumerated per T. It is safe here to relax the singleton condition temporarily: the next multiplicity check restores it. For each fibre i the high-digit counts x0,x1,x2 satisfy
    x0+x1+x2=n_i, x1+2*x2=T_i mod3, x1+x2=U_i mod3.
Consequently their least nonnegative residues are
    x0=(n_i-U_i) mod3, x1=2*(U_i+T_i) mod3, x2=2*(U_i-T_i) mod3.
Reject if their sum exceeds n_i. There are respectively 588 and 462 residue-count solutions. Every actual nonnegative lift differs by adding multiples of 3; since n_i<=4, at most one triple can be added per fibre. The exact C18 marginal groups these fibres by sign and low ternary digit and fixes the totals across high digits: positive group 0 must have (4,4,3), negative group 0 (4,3,4), and positive groups 1,2 each (7,7,7). There are no negative indices in groups 1,2. Check each group, then enumerate every placement of the required triples in that group. This leaves exactly five and five literal C126 profiles; no additional normalization is made. The CRT label is j=i+42*k with k=2*((x-i)/3) mod3, where x=i mod3+3*t.

## 4. Final exclusion and Lean certificate

For each of the ten actual C126 profiles, literal exact nonnegative group-ring subset DP proves the 32-sum coefficients are not all N/126. Independently, at w=3 mod127 (primitive order126), their degree-32 polynomial coefficients form the multiset
    14,28,31,32,53,84,89,96,112,123.
None is zero. Uniformity would give the coefficient (N/126)*sum_(j=0)^125 w^j=0 in F127. This is a short certificate independent of numerical error.

The Lean 4.36.0-rc2 file proves the coefficient-table recurrence, equality of elementary symmetric coefficients with powers summed over recursively enumerated indexed subsets, periodicity modulo127, the uniformity-to-zero implication (uniform residues expressed as a permutation of the constant-multiplicity list), and the inversion formula for three digit counts. It kernel-checks all ten explicit lists' nonzero coefficients by decide, and proves no list in that final list can have uniform 32-sums in C126 for any constant multiplicity. The exact enumerator's ten lists were compared with the Lean lists as sorted sets and match. No sorry or native_decide is used. Axiom reports: final_profiles_excluded and uniform_coeff_zero use propext, Quot.sound; recover_three_counts uses propext, Classical.choice, Quot.sound; final_coefficients uses propext. The Lean file does not prove completeness of the C++/Python enumeration, earlier Agent9 classifications, or the whole original question.

## Reproduction and status

From this problem's directory:
    g++ -O3 -mavx2 -std=c++17 sims/central32_c42_agent83.cpp -o /tmp/c42
    /tmp/c42 1 | python3 sims/central32_lift_agent83.py
    g++ -O3 -march=native -std=c++17 sims/central32_first_lift_agent83.cpp -o /tmp/c42first
    /tmp/c42 0 | /tmp/c42first
    lean im-results/CentralLiftAgent83.lean

The Python file uses numpy int64, with all linear algebra and carry DP done modulo 3 or p; the exact nonnegative subset counts are below 2^61. The full local runs reproduced the tables and the 17 -> 2 -> 10 -> 0 exclusion, and the Lean file passed on the ten exact output lists. Source blobs: census 5abf0b4c55cb6a498852444f82515e9fa2763cdc; lift 6ad300ece69622127cdcf892e0095e9c2191757e; first lift 7ddf35783ce38603bcf1aad89ea3429187448a69; Lean 0776dfe1f7a7a63061f8c9ec51ddf75aafb2d7ce.

This excludes the exceptional C7 branch in the cyclic C9 case, conditional on the cited prior author-level marginal results. The ordinary cyclic C9 branch and exceptional elementary-3 branch still require proof, as do the other unresolved central radii. Independent review of the analytic and exact-coverage obligations is requested. No new internally verified original-problem count.
