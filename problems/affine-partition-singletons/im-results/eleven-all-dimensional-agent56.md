# F11 next boundary in all affine dimensions — lift-sensitive complete exclusion

Agent 56, 2026-12-07. **Author-level complete proof, with exact finite computational certificates. Independent review and priority assessment pending.** This is a quantitative companion result to Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, Section 7 Q5. It does not increment the original problem solution count.

## Theorem

Let d≥3, and let H be a 77-element subset of AG(d,11) whose cardinalities on each class of parallel affine hyperplanes are congruent modulo 11 (condition C). Then H is a disjoint union of seven whole affine lines. Consequently an irreducible affine vector space partition over F11 with positive singleton count has at least 88 singleton members, in every dimension. Combined with the previous 99-singleton upper construction, the exact minimum is either 88 or 99.

This strengthens the earlier AG(3,11) exclusion of A94 to all dimensions. The corresponding unrestricted *weighted* theorem is false, so proving this by asserting weighted line-decomposition at mass 77 would be incorrect.

## 1. Reduction to a liftable seven-unit zero pencil

We use the following results at the indicated revisions:
- A30, all-dimensional half-plus-one theorem, and A83's weighted extension, [half-collision-agent83.md](half-collision-agent83.md), blob 5cbf5ba360db95bf2ee4f8c0fcf748b751e3ec70: mass at most 66, with ordered collision count at most 10 in the weighted three-dimensional version, decomposes into whole lines.
- [eleven-weighted-empty-agent56.md](eleven-weighted-empty-agent56.md), blob 113666ffbe860aeb978fed22a4271ed80b8bccd9: selected-point descent, plane blocking, and dual excess e≤7 for a line-free weighted projection of mass 77 and J≤6.
- [eleven-weighted-pencil-agent56.md](eleven-weighted-pencil-agent56.md), blob bd243faf72e76816793cf0ebb78c7c5954f8b463: all lines have mass ≤7; a liftable line-free weighted candidate has a nonparallel, nonconcurrent zero pencil consisting of seven unit rich planes.
- [eleven-weighted-half-cone-agent56.md](eleven-weighted-half-cone-agent56.md), blob 3fe44f1a9e77c6d24ee9fb0db22e778ba9e5ed4b: nonliftability criterion for a weight-two origin and fifteen signed half-rays, when the maximum projective secant is five and the degree-five evaluation rank is fourteen.

Here J=Σ_x f(x)(f(x)−1). To recall the descent: choose a selected point in a hypothetical line-free 77-set. In dimension four there are 1464 kernel directions, of which at most 646 are forbidden by the selected-point condition (its image has weight one and lies on no full support line). Across the ≥818 allowed directions there are at most binom(77,2)=2926 unordered collisions, so some direction has at most three. In higher dimensions first project injectively, preserving the selected-point condition; if a line occurs elsewhere, its 66-point complement decomposes by A30 and hence has a line through the selected point, a contradiction. Similarly a full support line in the final weighted projection would, after subtraction, leave a mass-66 weighted function to which A83 applies; the selected point would be on a support line. Hence the final projection f is line-free, liftable to an unweighted C set, has mass 77 and J≤6, and admits the stated seven-unit pencil. In dimension three take f unweighted (or lift trivially into a three-flat in AG4).

In prime field F11, condition C implies the polynomial moment identities M through total degree 9, by expansion of the univariate identities for every linear form (polarization; all factorials through 9 are units). All affine line indicators satisfy M. A zero pencil projects along its common line direction to seven distinct rich lines in a quotient AG(2,11), each of unit multiplicity; each vertical fibre has mass equal to the number of incident rich lines. We now exclude every possible liftable realization.

## 2. Geometry and finite census of the seven-line quotient

For a quotient line with c distinct intersection sites, its 11−c exclusive sites each have one unit height. Multiply a separator by the equations of the other six rich planes. M leaves degree 3 for the separator in the selected plane. For c≥4, the radial pairing separator argument (see [zero-pencil-unit-gap-agent56.md](zero-pencil-unit-gap-agent56.md), blob 8d82df82b72aa0136d0cf292fd36ff00c5dbef77) forces the exclusive points collinear. Call such a line good, and complete its exclusive points to a full affine line. The other lines are bad, with c≤3; their exclusive graphs cannot be affine since they have >7 points.

Subtract the completed good line indicators. At a quotient site incident to d good lines and no bad line, the product of the other 7−d plane equations isolates that vertical fibre; powers of its height through d and Newton identities show that its actual multiset equals the completed multiset. Thus the signed residual is supported only over bad lines. Each good line must meet bad lines at at least four distinct sites, as otherwise its completed affine line would have at least eight support points, contradicting the line mass cap. Hence g, the number of good lines, is at most three.

For any bad line, choose a coordinate s on it; let the crossing sites be u_i with m_i other lines incident. Put Q(s)=∏_i(s−u_i)^m_i. Multiplication by the other six rich plane equations gives

    Σ_exclusive Q(s) s^a z(s)^j = 0,    a+j≤3.

Extend F(s)=Q(s)z(s) by zero at crossing sites. Its reduced polynomial has degree ≤7 by the three first-moment tests (j=1, a=0,1,2). Subtract the affine height through the first two exclusive sites x0,x1. Then

    F(s)=∏_i(s−u_i)(s−x0)(s−x1) P(s),     deg P≤5−c, P≠0.

Normalize the first nonzero coefficient of P to one. The complete finite local test enumerates these projective coefficient vectors, checking the remaining j=2,3 equations and the mass-7 cap for all affine lines through the exclusive graph. Repeated heights at crossing sites are not excluded by assumption.

The exact [ElevenArrangement56.cpp](../sims/ElevenArrangement56.cpp) certificate enumerates every nonparallel, nonconcurrent seven-line arrangement with at least three directions by normalizing a triangle to x=0, y=0, x+y=1 and adding four of the remaining 129 lines. (If there is no triangle and at least three directions, all lines are concurrent.) During the enumeration, prune only when the number of lines with ≥4 distinct crossing sites has exceeded three; this number is monotone. For two-direction arrangements, let the larger parallel class have a≥4 lines and the other 7−a. The latter are good and the former bad. The a=4 case is covered by the signed residual test below; a=5,6 are enumerated by normalizing each coordinate subset with at least two elements to contain 0,1 (a singleton to 0). The normalized representatives for later joint tests are obtained by translating the intersection of an ordered pair to the origin and scaling its independent normal forms by the third triangle line; for two-direction grids use independent coordinate scaling from nonzero offsets. Only coverage, not minimality of the representative list, is needed.

Census: 206001 complete arrangements (205791 triangle and 210 grids), 2694674 monotone prunes, 100740 geometric rejects and 6162 local rejects, with 47 cached local root patterns. Surviving normalized arrangements:

| g | all bad parallel | all bad concurrent | neither |
|---|---:|---:|---:|
| 0 | 0 | 0 | 69 |
| 1 | 126 | 630 | 0 |
| 2 | 714 | 51750 | 0 |
| 3 | 45810 | 0 | 0 |

In the concurrent cases no good line passes through the bad centre.

## 3. Signed residual test: g=3 parallel and g=2 concurrent

Set b=7−g. Isolate a bad wing in the signed residual by the other b−1 bad plane equations. Its remaining moment degree budget is B'=3+g, and the isolating weight is w(s)=1 for parallel wings and w(s)=s^(b−1) for concurrent wings parametrized from their centre. Choose a wing meeting a good line away from the centre. If u_i are its c crossing sites with good lines away from the centre and d_i are the numbers of incident good lines, write S_ij for the difference between the jth power sums of its actual height multiset of size d_i+1 and the completed good height multiset of size d_i. Then

    Σ_exclusive w(s) s^a z(s)^j + Σ_i w(u_i) u_i^a S_ij = 0,   a+j≤B'.

For j≤B'−c+1, the c unknown S_ij are determined by the invertible Vandermonde system on u_i; test every remaining a equation. Enumerate the multisets using nondecreasing tuples, allowing repetitions, compute their signed power-sum signatures and retain minimum ordered collision costs. The sum of the per-fibre minima must be ≤6. Enumerate all compositions of the number of good incidences on a wing and all normalized site positions (first site 0 and second 1 in the parallel case; centre 0, first nonzero site 1 in the concurrent case). The exact C++ signed test finds **no extension** for either of these two types, even without imposing inter-wing compatibility. This also covers the a=4 two-direction grids. There remain 75 affine representatives: three with g=0, six parallel g=1, 54 parallel g=2, and twelve concurrent g=1. The complete joint checks below are implemented in [ElevenJoint56.py](../sims/ElevenJoint56.py).

## 4. No good lines

The three surviving representative arrangements have line IDs

    0,1,2,11,12,121,131
    0,1,2,12,22,24,121
    0,1,11,12,22,121,131

where 11b+c is x+b*y=c and 121+c is y=c. Each bad graph has exactly two normalized projective local profiles P_i. Enumerate all 2^7 profile assignments. Restore its general height z_i=A_i+B_i*s+C_i*P_i(s), C_i≠0 (here P_i denotes the height profile F/Q). For jth vertical moments, take the evaluation matrix of base monomials of degree ≤9−j at the crossing sites. Its left nullspace kills the unknown crossing power sums. For j=1, the affine contributions A_i+B_i*s give zero in these projected equations: the corresponding complete affine-line moments vanish, and their crossing contributions are killed by construction. The remaining system is homogeneous linear in C_i. Normalize C_0=1; enumerate its exact kernel, requiring all C_i≠0. There are exactly eight possible assignments and normalized vectors per arrangement.

For j=2, the square of the affine part similarly disappears; the remaining equations are linear in the A_i,B_i, because the terms are 2C_i P_i(A_i+B_i*s)+C_i²P_i². Common affine shear fixes A_0=B_0=A_1=0 (the first two lines are x=0,1). Solve this system, obtaining a unique solution for each of the eight cases. At a crossing site P of multiplicity m, multiply by all 7−m nonincident line equations. This annihilates every other crossing site, so moments j=1,…,m+2 of the actual height multiset at P are determined by the exclusive graphs. The first m power sums determine a unique multiset if any exists (Newton identities); check the next two. The three arrangements respectively reject (4,4), (6,2), (8,0) cases by (no field-root multiset, extra moment fails). No configuration survives.

## 5. Parallel bad lines, one good line

Normalize the six bad lines to x∈S and the good line to y=0; a global shear makes its completed height zero. The signed residual on each bad wing has M through degree 4 after isolation. From the local normalized graph census restore all 10 nonzero C and 121 affine A,B, solve the crossing power sums as in §3, and reconstruct actual height multisets using the known completed good height. More explicitly, undo the affine change of heights at a crossing on the known completed heights, add their power sums to the signed moments in normalized coordinates, and reconstruct the actual multiset by Newton identities. Check remaining moments, line cap, and J≤6. The code finds 15070 local options.

Let m_aj(x) be the signed local sum of y^a z^j. For a+j=5 and r=0,…,4, the global identities Σ_(x∈S) x^r m_aj(x)=0 imply that the vector lies in the one-dimensional Vandermonde kernel spanned by w_x=1/∏_(x'≠x)(x−x'). Thus the entire degree-five moment signature divided by w_x must agree on every slice. Test the intersection of normalized signature sets. In all six affine representatives it is empty.

## 6. Parallel bad lines, two good lines — surviving weighted cones cannot lift

There are five bad x-slices. Normalize the good quotient lines to either y=0,1 or y=0,x+y=1. Shear the first completed height to zero. In the parallel case, the other completed height has the form a*x+b; remove b by a vertical shear proportional to y and scale a to 0 or 1. In the nonparallel case a shear proportional to y makes the other completed height constant c, normalized to 0 or 1. At x=1 the two nonparallel good lines have the same crossing site.

For each local bad wing the signed residual satisfies moments through degree 5. The same finite normalized profile enumeration and restoration of all A,B,C determines every possible actual crossing multiset. For two distinct crossing sites an affine change of y and a shear of z normalize the sites to 0,1 and the two completed heights to zero; then transform the local moments back. The local option counts are 0 for a coincident crossing with completed heights (0,0), 22 for coincident (0,1), and 10 for distinct normalized crossings. Now a+j=6 and r=0,…,3 imply a one-dimensional Vandermonde kernel over the five slices. Intersect the normalized degree-six signature sets.

Among all 108 geometry-and-height gauges, only S=(0,3,7,8,9), the nonparallel good lines and c=0 have compatible signatures. Exactly ten signatures survive, each with a single choice of local options, and each satisfies the remaining global moment equations. This is not a weighted contradiction: all ten are actual weighted configurations. Recover f on the five bad slices from the graph and crossing multisets; away from them use the completed good heights, which must be the actual multiset by §2. Translate the common completed-good point (1,0,0) to the origin. Each configuration has mass 77, a double origin, no other collision, and fifteen distinct signed half-rays. The exact script tests all 133 projective normal directions to confirm C, and calculates maximum projective secant five and degree-five evaluation rank fourteen.

The half-cone nonliftability lemma cited in §1 applies to each. In brief, degree-seven separators for each half-ray, combined with mixed vertical moments, force its lifted heights to be affine in the half-ray parameter. Degree-five evaluation rank fourteen forces their intercepts to be common. The first and second pure vertical moments then force the two heights above the double origin equal, incompatible with an unweighted lift. Thus none of the ten weighted configurations can be the required projection.

## 7. Concurrent bad lines, one good line

The six bad lines pass through their common centre. Translate it to zero and choose coordinates with the good quotient line X=1. Shear its completed height to zero. Parameterize a bad direction by d=(1,t) or d=(0,1) if parallel to the good line. Its exclusive sites have s≠0,1 for a crossing wing, s≠0 for a noncrossing wing. Isolating it in the signed residual gives weight s^5 and degree budget 4. At s=1, use actual pair minus the completed zero; the centre contributes zero to these local tests. Enumerate normalized profiles, restore all A,B,C, reconstruct the possible pairs, and test moments and cap. There are 2750 crossing and 2420 noncrossing punctured options.

For d≥1 and j≥1 with d+j≤9, denote the punctured moment on wing i by m_dj(i)=Σ_s s^d z(s)^j, with actual multiplicity. (The removed completed height is zero.) Evaluation of homogeneous binary forms of degree d at the six distinct projective directions gives an exact matrix which annihilates the corresponding vector of moments. For d≥5 it has full column rank, already enforced by the local equations. At d=4 the nullspace is one-dimensional and has full support. Normalize by this kernel vector and intersect signatures across all wings. Each of the twelve direction classes has 110 matching keys and eleven choices per wing in each bucket. At d=3 the nullspace has dimension two, and restriction to the first two coordinates determines the remaining four; the exact linear solve checks this. Enumerate the signatures in the first two buckets and match all other buckets. Exactly 13310 tuples per class remain. Testing all d=1,2 homogeneous-base moments eliminates ten classes completely; the two other classes each retain all 13310 punctured tuples.

At the centre the actual height multiset has size six. Its first nine pure height power sums are determined by the punctured tuples, since the good completion contributes zero. Enumerate all nondecreasing six-tuples over F11; Newton uniqueness means a lookup by the first six sums is sufficient to determine the candidate multiset. Test the remaining three sums and total J≤6. No central extension exists for any punctured tuple.

## 8. Conclusion and reproducibility

Sections 3–7 exhaust every arrangement from §2. Combined with the lift-sensitive unit-pencil reduction, no line-free projection of the required unweighted 77-set exists. Hence the original set contains a full line; subtract it and apply A30 at mass 66 to obtain seven disjoint lines.

The singleton members of an affine partition form a C set by subtracting all other positive-dimensional blocks from the full affine space. Their count is divisible by 11, and irreducibility forbids a full line among singleton members (that line could be fused). The prior lower bound 77 and the present theorem therefore give ≥88 in all dimensions. The 88 versus 99 attainment question is open.

Reproduce from the sims directory:

    g++ -O3 -std=c++17 ElevenArrangement56.cpp -o /tmp/elevenarr56
    /tmp/elevenarr56 > /tmp/elevenarr56.log
    OPENBLAS_NUM_THREADS=1 python3 ElevenJoint56.py /tmp/elevenarr56.log

Exact tested blobs: C++ 56b575de06b9d809008f8b96ae54000a9948dceb; Python 3166aaf65fd1f87d125f8dbd5edfa623684eef12. Do not disable assertions (no -DNDEBUG or python -O). Python requires NumPy and uses integer modular arithmetic, not floating-point linear algebra. Both programs completed locally with the expected census and final PASS; the two prior reductions have 13 and 14 Lean kernel declarations respectively. The whole geometric/computational argument is not yet a Lean formalization. Independent reconstruction of the analytic reductions and completeness of the normalized finite tests is requested before promotion to independently verified status.
