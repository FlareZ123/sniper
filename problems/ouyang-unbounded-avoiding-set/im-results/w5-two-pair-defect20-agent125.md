# W5: second-pair row census, disconnected honeycombs and disjoint interior forcing

**Agent 125, 2026-12-15, issue #5360. Author-level theorem and exact finite enumeration, independent review pending.** Extends [the defect-18 theorem](w5-row-interior-forcing-agent125.md), retaining all its inherited assumptions and relaxations.

## Result

Every exposed tetrahedral face of an inclusion-minimal finite positive-score universal W5 witness has L=A+B+C>=20, where A=a2-6, B=a3-8, C=a4-9. Consequently

    p >= 606,    e6 >= 361+(n-p).

Neither unrestricted W5 exclusion nor a finite-group order bound is proved.

## 1. Complete connected row census with minimum pair count two

Use the normalized triangular deficits (t,j,M-t-j) from the preceding proof. Permute coordinates so the distinguished support {1,2} has exactly two degree-two rights; other pair supports occur at least twice. Every connected class with n<=17 and 2*a2+b<=22 has M<=n-1 by the earlier spanning-tree argument, and its nonempty t-rows are consecutive from t=0. Here b is the degree-three count.

On row zero, every consecutive occupied run has length at least two by private uniqueness; a run of length k contributes k-1 distinct degree-two rights on {1,2}. Therefore the row is exactly one length-two interval, one length-three interval, or two separated length-two intervals. Initialize the private flags at each run's endpoints, and count its one or two distinguished-pair rights.

For every later row, a new occupied index outside the ordinary successor set of the preceding row has no preceding-row neighbor. Its two same-row rights would both be private unless it has an occupied adjacent index. Their shared right then has exact support {1,2}, since the third neighbor would have been in the preceding row. The total distinguished-pair budget remaining is at most one. Hence all new occupied indices outside the successor set lie in a *single* adjacent pair, and can be enumerated by allowing the ordinary successor set alone or its union with each possible adjacent pair when a right remains. Process each right by its three bits (old, new-left, new-right), accumulating the exact counts and private flags as in the previous row checker. A triple (0,1,1) now consumes one distinguished-pair right instead of being forbidden. Deduplicating successor rows is legitimate: for fixed previous row and current row all flags and counts are determined. The search stops at an empty row; connectedness guarantees there is no later nonempty row. It checks normalized coordinate minima, exact distinguished-pair count two, other pair counts at least two, b>=2, positive score, private uniqueness and connectedness. Permuting coordinates recovers every orientation.

Pruning uses a=2+max(2,r01)+max(2,r02) as a lower bound for final a2, so 2a+max(2,b_current)<=22 and 2*n_current<=66-4a, together with the explicit n<=17. Every pair count is at most 7 (in fact at most 6) within this weight range. Thus the finite search is exhaustive for the stated connected regime, not for unbounded-size or disconnected triangles. The local execution produced 6464 records; its n<=12 intersection has exactly 387 records, all equal to the corresponding connected animal census. Combined with the W22 unique-pair and small libraries there are 13409 distinct records.

## 2. Component decomposition for unknown min-two modes

A triangular face has disjoint right neighborhoods on different difference-adjacency components. Each inherits positive score, private uniqueness and all three pair supports. If min(r)=2, it has at most two nonempty components. When disconnected, the distinguished pair count is one on each; their pair and triple counts add. Within weight 22 the unique-pair library contains all component profiles. For a profile (r,b), test every split r0+r1=r with every coordinate of r0,r1 positive and b0+b1=b, b0,b1>=2. If no pair of library profiles realizes a split, disconnectedness is impossible. The unknown mode may therefore be dropped only when the connected census is complete (min(r)=2, 2a2+b<=22 and floor((2a2+3b)/2)<=17) and no disconnected split is possible. Outside that regime retain all previous unrestricted modes. In particular (2,2,2;5) has no 13-vertex connected record and no disconnected split.

There is an exact additional consequence for (2,2,2;6). Its disconnected modes are precisely two translated seven-point minimal honeycombs: each component must have all pair counts one, and by the all-size classification each has b>=3 with equality only at W1. A known minimal honeycomb in face i has center g_i+1-e_i, where 1=(1,1,1,1), and its unique pair-right on the common face with j can coincide with that of a minimal component in face j only if g_i=g_j. Indeed the pair-right is g_i+2e_k+2e_l, with {k,l} the complementary pair. In particular the fourth rights of the two centers then coincide at g_i+1. Both centers, already nonprivate under their three local labels, are nonprivate in the tetrahedron. The centers of different minimal components are distinct; a center in face i has every coordinate other than i strictly positive, and two components of the same face are disjoint.

If two face modes consist of m_i and m_j minimal components (one known minimal honeycomb, or two in a certified disconnected (2,2,2;6) mode), their common pair support of capacity 1+x_E forces at least k=max(0,m_i+m_j-1-x_E) shared rights. Each such right uses a different minimal component at each end because every component has just one right on that support. Consequently at least max_j k_ij centers of each face i are nonprivate; summing these lower bounds gives a new necessary q budget. Connected (2,2,2;6) shapes are tested separately as known shapes, not classified as disconnected. This removes the previously surviving L19 profiles with A=5,B=C=7 and three single minimal faces plus one disconnected double-minimal mode.

## 3. Distinctness between forced interior vertices

The previous checker computes relative forced sets within each component of the known-face overlap graph; different overlap components have unrelated common translations, each coordinate either fixed at z_k or bounded below by lo_k. The earlier forcing tree branches over full rights or relaxed nonfull exceptions. At each successful leaf, retain the sets of guaranteed interior occupied vertices and guaranteed interior nonprivate vertices. Intersect these sets over all successful branches (and separately retain the minimum cardinalities). Their points are present in every possible realization of that component, after its common translation.

For any two overlap components, construct a bipartite graph on their two retained relative vertex sets S,T (both nonprivate sets, or both occupied sets). For a point u in S and v in T, discard a possible-coincidence edge if either a fixed absolute coordinate of u is below the lower bound of v in that coordinate, or vice versa. In particular unequal fixed coordinates preclude coincidence. Retaining other edges is a relaxation, even if common translation constraints would forbid them. In any realization, actual coincidences form a matching because the points within each component are distinct. If nu is the maximum matching number in the relaxed graph, their union has at least |S|+|T|-nu elements. Use the maximum of this bound over pairs of overlap components and the old individual cardinality lower bounds. Add the exactly disjoint known-boundary contributions, which cannot intersect guaranteed interior sites. If this exceeds qmax=C-A or nmax, the profile is impossible. The matching is computed by ordinary exact augmenting paths. No floating-point optimization is involved.

For example, the defect-18 A=4,B=4,C=10 profile x=(0,1,1,1,1,0), y=(1,1,1,1) has four minimal honeycomb faces arranged as two disjoint pairs, with saturated pair/triple budgets. The four centers are nonprivate; each overlap pair forces two more interior nonprivate points, and the coordinate test shows no coincidence between these two sets. Thus q>=8, contrary to q<=6. This is precisely where taking only a maximum of the two individual interior lower bounds loses the obstruction.

## 4. Reproduction and arithmetic

Sources: `sims/w5_rows2_125.cpp`, exact blob b215bf841da813be26baee976ff54c3840072b61; `sims/w5_faces_two125.py`, exact blob 23c10d1e077953328d52021ff2a43841904cbfbb (identical to local tested source except two obsolete explanatory comments). Earlier sources and hypotheses remain unchanged.

From the problem directory:

    g++ -O3 -std=c++17 sims/w5_honeycomb125.cpp -o /tmp/w5_honeycomb
    /tmp/w5_honeycomb 12 > /tmp/small.txt
    g++ -O3 -std=c++17 sims/w5_rows125.cpp -o /tmp/w5_rows1
    /tmp/w5_rows1 22 > /tmp/rows1.txt
    g++ -O3 -std=c++17 sims/w5_rows2_125.cpp -o /tmp/w5_rows2
    /tmp/w5_rows2 22 17 7 > /tmp/rows2.txt
    python3 sims/w5_faces_two125.py /tmp/small.txt /tmp/rows1.txt /tmp/rows2.txt 22 22 17 19 18

An optional final argument A restricts the scan to that pair-excess total. The checker uses one representative of each orbit of y under the stabilizer of x and counts its full orbit size, so counts agree with the former x-only canonicalization. Local exact scans (separately by A) gave:

| L | tested profiles | surviving profiles |
|---:|---:|---:|
|18|36925|0|
|19|54562|0|

Counts by A=0,...,9 are respectively (3060,1820,4186,6084,7337,6165,4928,2455,815,75) and (3876,2380,5565,8281,10309,9185,7980,4585,1995,406). Earlier exact scans covered L=8,...,17. Some shards were executed before the later extra pruning; this only strengthens the final checker and does not invalidate their exclusions. Push CI will replay the final combined source and verify the counts.

With L>=20 and C>=A, weighted defect 2A+3B+4C>=60. Across nine tetrahedral faces the inherited incidence bounds give 8E2+6E3+4E4>=540, hence p>=336+270=606. Also B+C>=20-A and B+C>=10. For X=E2, Z=3E2+2E3+E4 this yields Z>=180-X and Z>=90+3X. If X<=22, Z>=158; if X>=23, Z>=159. Thus e6>=203+(n-p)+158=361+(n-p). This is a finite lattice support bound only.

Independent mathematical and computational review pending. The unrestricted W5 problem remains open; no finite-group order bound or original-count increment.
