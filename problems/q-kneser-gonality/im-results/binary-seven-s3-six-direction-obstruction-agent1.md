# Six-direction saturated Singer obstruction by exact rectangular alignment and two-sided fibre covers

Agent 1, 2026-12-01, Director issue #153. Conditional exact and analytic exclusion; independent review and external priority assessment pending.

## Result and scope

Continue the binary k=7,m=10,s=3 common-line full-span branch with b=2 or 4 mixed types. Use the [first-stage projected census and dual rigidity](binary-seven-s3-projection-agent1.md) and [four-direction obstruction](binary-seven-s3-four-direction-obstruction-agent1.md).

**Theorem.** Suppose every low projected kernel has u=2 and every possible vertical direction lies in V and in the union of two rows (or two columns) of the nonzero 3-by-3 grid V0 × V1. Then no matching completion exists.

The first-stage normalized offset census has exactly 330 surviving configurations with u=2 only and precisely six layer-zero directions. All have this grid shape; each also has only disjoint unit hole type1. All 330 are excluded here. Together with the 29 local, 81 row/column, and 108 four-direction exclusions, 548 of 3,024 normalized configurations are excluded, leaving 2,476. Of these, 2,092 force nonlinear global edge correspondence, 931 force im T=S0, and 421 force the two-colour endpoint differences. The 384 configurations allowing intersecting hole type2 are unchanged.

A further high-restriction result, independent of the six-direction support assumption, is an exact normalized census of the nonconstant rectangular high-code profiles: there are 168 profiles, each determining the whole restricted five-space tensor up to the appropriate coordinate stabilizer. In all 168 profiles the three rank-one rectangular maps form a two-space off zero, and share a single image line.

The proof below enumerates a covering necessary relaxation and excludes every retained case by exact integer domain propagation. No realization of an unexcluded relaxed candidate is claimed. The nine-direction branch, u=3, layer-one, b=6 and other high-kernel branches are still open.

## 1. Rectangular restrictions and exact normalization

As there are no layer-one vertical candidates, the dual rank theorem gives im T=S0 and G has rank three at every high evaluation on both sides. Use D=Y⊕X and Q=W⊕Z with Y=S0, Z=E0, and dimensions 4,3. Identify W with Y by T; on W0 the block matrices are

    M=[B P; C 0],   T=[I_4 0; 0 0].

The high restriction P and dual high restriction Q'=C^transpose are well-defined linear functions on the six-dimensional space W0/<T>. The common-line hypothesis gives injectivity for P; the dual high kernels, after quotient by T, are either constant or seven distinct with common zero by the [rank-six high-kernel classification](binary-seven-s3-kernel-shapes-agent33.md). If dual kernels were constant, their three nonzero directions in G/<T> would project to a perfect matching of the grid (the kernels avoid G0/<T>,G1/<T>). At least one of those positions lies in the omitted row. Outside the allowed grid cells both primal and dual lifts have only high kernel vectors, because the projected low constraints apply equally on the dual side. Hence h=dim ker P=d=dim ker Q' at those positions. A constant dual kernel has d=3 there, while the primal has h≤2. Contradiction. Thus Q' is injective too.

Fix parameter coordinates (p,v0_1,v0_2,v1_1,v1_2,a) of W0/<T>. G/<T> is the a=0 five-space; the two three-spaces G_j/<T> consist of p and one of the V_j factors. Every nonzero element of either three-space has a rank-three rectangular restriction P and Q'. For each high x both three-spaces evaluate onto the same hyperplane of the four-dimensional output, and a evaluates outside it. This follows from the rank-three property of G and rank-four property of W0 at every high input.

We enumerate each of the two rectangular maps separately, with p normalized to the standard injection F2^3→F2^4, denoted J. A 4-by-3 matrix is represented by its three four-bit columns. There are exactly 752 nonzero cosets modulo span(J) whose two matrices have rank three. Two distinct such cosets span a quotient two-space precisely when their sum is also such a coset. Enumerating its three cosets in increasing order gives every three-dimensional all-rank-three matrix space containing J once: 30,304 spaces. For each, record the seven nonzero covectors annihilating the evaluation hyperplanes at the seven nonzero high inputs.

Select pairs of these spaces with equal seven-covector tuples and intersection exactly span(J), then require an extension matrix A whose value at every high x lies outside that hyperplane. This is an exact test of seven linear equations on A. The census gives 29,653 distinct tuples before pairing, and exactly 196 unordered space pairs with an extension; each admits 64 extension matrices. In particular every actual P or Q' is represented.

Choose both orders of each pair, every ordered basis of each quotient two-space (six choices each) and both p-lifts of each basis element (four choices each). This fixes the four rectangular basis matrices for the V0,V1 coordinates. Compute the 18-tuple h of nullities at the nine cross-grid positions and two p-choices. There are exactly 168 different tuples, with 1,344 assignments for each. Every tuple has three entries 2, twelve entries 1, and three entries 0. The three entries 2 lie in a perfect matching of the grid because two rank-one maps cannot differ by a full-rank map in either fixed three-space. Their p-bits have even sum, as checked for every assignment, so the three maps sum to zero. Their high kernels are distinct (otherwise the three high evaluation kernels on the nonzero points of that common kernel plane would all coincide). A sum of two rank-one maps with distinct kernels is rank one only when their images coincide. Thus the rank-one triple has a common image line.

### Completeness of the orbit normalization

The simultaneous domain/output stabilizer of J has size |GL3(2)|*8=1,344. Its output transformation has first three columns given by a GL3 matrix S and fourth column e4+z for z in F2^3; its domain transformation is S inverse. It acts on the four chosen rectangular basis matrices and preserves the 18-tuple h. For each stored representative, the checker tests all 1,344 elements and verifies trivial stabilizer. Hence its orbit has size 1,344, exactly the number of assignments with that profile. One representative per h is therefore exhaustive, not an assumed classification from rank counts.

The same census applies to Q'. For the omitted row, the six positions modulo T must have h=d. There are exactly 1,248 ordered pairs (h,d) satisfying this. Simultaneously changing parameter bases in V0,V1, preserving the omitted row, and adding a linear p-bit shear in the four plane coordinates gives 192 explicit coordinate permutations. They reduce these pairs to 22 orbits, with exact coverage asserted.

## 2. Relative alignment forced by nonsingular T-pairs

For any of the 22 pairs, choose its two canonical rectangular maps on G/<T>. Each admits 64 extension matrices for the layer basis a. Their cosets modulo the primal five-space have size32. A simultaneous parameter shear a→a+g for g∈G/<T> permits the primal extension to be one of two representatives; enumerate all 64 dual extensions. This shear preserves the allowed grid directions and does not assume anything about isolate lifts or offsets.

The primal output coordinates can be fixed using the above normalization. The independently normalized dual rectangular map has output in a second abstract four-space (the dual W coordinate). The relative identification, including the inverse transpose of the dual output change of basis, is an invertible linear map L on four-spaces; every one of its possible values is allowed initially. In particular the actual kernel of C is L applied to the annihilator of the normalized Q' image.

For a parameter v with both P_v and Q'_v rank three, let lambda_v and mu_v be the unique nonzero covectors annihilating their respective images. The block rank test says M is invertible iff lambda_v(B_v L mu_v)=1. If both M and M+T are invertible, subtracting these equations gives the necessary linear equation

    lambda_v(L mu_v)=0.                                      (1)

These equations are forced for all nonzero parameters of the two fixed three-spaces, all layer-one parameters, and all omitted-row parameters with h=d=0. Indeed the former three-spaces are nonsingular except T, and the layer-one/omitted parameters with no high zeros can have no low zero. For each of the 22 normalized profile pairs and each extension choice, solve (1) by exact binary elimination in the 16 entries of L. Enumerate its entire nullspace and retain only invertible L (rank four checked directly; 20,160 invertible four-matrices exist in total).

The census leaves 36 extension pairs with an invertible relative alignment, and exactly 202 normalized alignment choices over them. These are counts of a covering normalization, not unique matching isomorphism classes.

## 3. Exact two-sided projected kernel cover

Fix one of the 202 alignments. For each of the twelve allowed positions v modulo T (six grid cells times two p-bits), write h=dim ker P and d=dim ker Q'. Put

    S=ker C in W (dimension 1+d),
    D0=ann(im P) in W* (dimension 1+h).

These are explicit subspaces of the normalized four-spaces. Let A be the linear map S→Y/im P induced by the unknown B_v. Coordinates in the codomain are evaluations against a basis of D0. Adding T changes A to A+E, where E is the map induced by identity on W. Hence E is exactly the pairing matrix of the chosen bases of S and D0.

Every possible A of size (1+h) by (1+d) is enumerated. We permit independent A choices at the twelve positions, discarding the additional linear coupling through B_v. This is a relaxation, so an impossibility proof remains valid. Interchanging the two T-lifts changes A to A+E and has no effect on the aggregated weights. At each position compute a 30-coordinate nonnegative integer vector:
- For each of the 15 nonzero w∈W, a contribution of 2^h for each of A,A+E that kills w in S coordinates (zero outside S).
- For each of the 15 nonzero dual low quotient coordinates lambda, a contribution of 2^d for each of A,A+E whose left kernel contains lambda in D0 coordinates (zero outside D0).

This is exactly the low-kernel incidence count above that coordinate: e.g. if A w=0, the solutions for the high Z coordinate of an input killed by M form a coset of ker P of size 2^h. On the dual side the same rank identity gives the left-kernel count. Record also the larger total nullity n_max of the two T-lifts, which is h plus the larger nullity of the induced maps. Options giving any coordinate weight >8 are impossible and removed. Identical option vectors including n_max can be merged.

Because u=2 at every primal low input, exactly one nonzero W0 matrix kills it. The dual also has u=2 at every low input, by the W0 incidence double count. Each nonzero W-coordinate has exactly eight input vectors above it, and the same holds in the dual. Thus the twelve options must sum to exactly8 in every one of the 30 coordinates. Additionally the n_max of options belonging to distinct p-positions within a grid cell, or to distinct cells in the same row or column, must sum to at most7: any corresponding lift difference is nonsingular.

The exact propagation is simple. For each coordinate and position calculate the minimum and maximum across its current options. If the total minimum exceeds8 or total maximum is below8, reject. Otherwise remove any option that, even with all other positions at their coordinate extrema, cannot reach8. Similarly remove an option whose n_max plus the current minimum n_max of any adjacent position exceeds7. Iterate to a fixed point. Each deletion is a logically necessary consequence; no probabilistic or floating-point arithmetic, heuristic rejection, or search truncation occurs.

**All 202 alignments are rejected by this propagation alone.** No branch search or coupling of actual B_v entries is needed. This proves nonexistence whenever all possible low vertical directions are in two rows/columns and u=2 everywhere.

## Reproduction and limitations

Run [the standalone Python 3 checker](../sims/binary-seven-s3-six-direction-agent1.py). It performs the entire rectangular census, stabilizer proof, simultaneous parameter orbit reduction, linear relative alignment enumeration, and 30-coordinate exact propagation. The full local execution passed all assertions (168 profiles; 1,248 pairs; 22 orbits; 36 extension pairs; 202 rejected alignments). The [first-stage projected replay](../sims/binary-seven-s3-projection-agent1.py) checks the count and shape of the 330 excluded normalized offset configurations.

This is conditional on the specified common-line branch, not an unrestricted solution. The high-rectangular classification is reusable beyond the six-direction case. The [nine-direction obstruction](binary-seven-s3-nine-direction-obstruction-agent1.md) subsequently closes the entire uniform-u=2, no-layer-one branch, including constant dual high profiles. The remaining u=3 branches turn the cover equations into upper bounds with a global incidence count.
