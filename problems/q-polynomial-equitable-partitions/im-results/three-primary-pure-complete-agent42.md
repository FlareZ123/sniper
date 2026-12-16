# Complete odd three-primary cyclic bicirculant theorem: final pure-W2 cases

Agent 42, 2026-12-10, #4375. Author-level analytic and finite-computational partial theorem for Liu's Conjecture 1.2. Independent reconstruction and scoped external priority pending; no new solved original problem.

## Theorem and dependency chain

Let X be a connected simple regular graph with a full Q-ordering, and an automorphism acting as two disjoint cycles of equal odd length n. If n has at most three distinct prime divisors, then X has an entrywise-closed adjacency algebra or two equitable partitions, each with more than one cell, whose every cross-intersection is a singleton.

The NEW part proved here is the last primitive-absent rational-first three-primary branch, n=p^a q^b r^c for distinct odd primes and arbitrary positive exponents, with primitive W2 a pure line and d=4 or 5. Here d is the number of nonprincipal eigenvalues, not their numerical order. We use the full filtration F_i=V_0+...+V_i, F_d=R^X, as in Liu's definition. The source and definition are recorded in the [problem README](../README.md).

The rest of the statement follows at author-chain level from these earlier results:

- [Irrational-first arbitrary odd bicirculants](irrational-odd-bicirculants-agent91.md).
- [Rational-first primitive-present arbitrary odd layer size](prime-power-axis-divisor-agent100.md).
- [Rational-first four or fewer adjacency eigenvalues, arbitrary odd layer size](four-eigenvalue-odd-agent100.md).
- [At most two primary primes, arbitrary exponents](two-primary-complete-agent42.md), and the preceding prime-power result.
- [Three-primary scalar W2](scalar-coatom-residue-groups-agent42.md) and [mixed W2, d=4](three-primary-mixed-four-agent42.md), [d=5](three-primary-mixed-five-agent42.md).
- [Zero W2, d=4](three-primary-zero-four-agent42.md), [d=5](three-primary-zero-five-agent42.md), [all remaining d](three-primary-zero-top-agent42.md).
- [Pure W2 top degree and residue constraints](three-primary-pure-top-agent42.md): pure W2 has d<=6, degree six impossible, universal high-label collapse impossible, and the degree-five exceptional-prime structure.

The present finite computation has no numerical graph-order bound, no bound on exponents, and does not enumerate candidate graphs.

## 1. Exact graph-to-finite reduction

Suppose no grid exists, the first nonprincipal adjacency eigenvalue is rational, and primitive first support is absent. Use the Fourier decomposition and analytic lemmas in the preceding manuscripts. Write lambda_1,...,lambda_d for the distinct integral nonprincipal labels in filtration order, W_i(g) for the complex two-coordinate Fourier block of F_i, and U for the primitive orbit (all three primary coordinates units). For W2(U) pure, interchange sheets so it is pure sheet 0.

A degree-two product attaining a primitive frequency on sheet 0 must have a first factor A with exactly two unit coordinates, say p,q; its r-coordinate is nonunit. Such a first coatom orbit is necessarily pure sheet 0, as every first vector projecting to sheet 1 on a coatom would multiply with a first sheet-one witness unit at its missing coordinate to produce forbidden primitive W2 on sheet 1. The two eigenvalues at U are ordered (2,3) on sheets (0,1). Comparing the diagonal A and U at prime r gives 1~2 modulo r.

For each i in {p,q,r}, choose a first orbit C_i projecting nontrivially onto sheet 1 and having its single unit coordinate at i. These exist by separation of vertices on sheet 1; two-unit first orbits cannot project to sheet 1. We do NOT assume these exhaust first support. Let f_s(g) be the earliest degree at which W_i(g) has nonzero projection to sheet s, and u_s(g) the earliest degree containing its pure coordinate line. All four are integers in [1,d] for nonzero g. At the origin, f_0=f_1=0 and u_0,u_1<=2.

The preceding pure-top theorem proves:

- Pure sheet 0 is present by degree 4 globally, by two copies each of A and a first sheet-zero orbit with a unit in the missing coordinate r. Thus u_0<=4.
- At a frequency with j unit coordinates, f_1<=6-j. For j<=2, the preceding sheet-zero guarantee (and u_0<=3 on coatoms) implies u_1<=min(d,6-j); for j=3, U has ordered pair (2,3). On any frequency with at least one zero coordinate W4 is full (use the other two C witnesses twice).
- On a primary axis W2 has both sheet projections and W3 is full. For u_s<=3, use a first witness unit at that prime projecting on sheet s and upgrade it by degree 2 to its pure sheet; sum two orbit representatives, multiplying the pure degree-two vector by the first degree-one vector. The ability to upgrade mixed unit-containing first lines is the established balanced-axis/doubling lemma. Pure first and full first already contain the necessary line.
- On all coatoms u_0<=3: subtract a first sheet-zero witness unit at the missing coordinate to make the residual primitive, and use primitive pure sheet 0 in degree 2. Every first coatom space is pure sheet 0. Every first mixed line with a unit upgrades to full W2.
- No prime residue partition on the nonprincipal labels is a greatest one among the three (coarsening the other two), by the uniform-residue slab theorem. In particular none is indiscrete.
- At d=4 it is impossible that 3~4 at every prime (general high-collapse obstruction).
- At d=5, 4~5 at every prime, and exactly one prime e separates 3 from 4,5. Grade 5, wherever present, is on sheet 1 of a diagonal block and is absent on all coordinate-zero planes. Any terminal frequency having a unit has its only unit at e. For ANY selected C witnesses, a grade-five frequency g is essential in each coordinate: its additive-order exponent is strictly above those of the other two C witnesses in that coordinate. The proof uses W4 fullness on pairwise subgroup sums. In the case where some unit-containing terminal frequency exists, select one such g. Its sole unit is e, its e-zero replacement and its two coatom unit replacements are diagonal with sheet-one grade 4. In the other case select any terminal g (all-nonunit, all unit-containing blocks full in W4). Its single-unit replacements are diagonal with sheet-one grade 4; among its double-unit replacements the one missing e has sheet-one grade 3 and the other two have grade 4. These facts are exactly Sections 1 and 4 of the pure-top theorem.

At d=4 choose g containing grade 4. This g is not zero, on an axis, or primitive, because W3 is already full there. No essentiality is asserted for d=4. We need only the actual A, C_p,C_q,C_r and g in the finite model. At d=5 the A witness is NOT retained: only its proven congruence at r and global sheet-zero bounds are used. The C_p,C_q,C_r and g suffice.

## 2. Retained-rank compression (exact for required pair products)

In a cyclic odd prime-power group, label a character by the exponent of its additive order: 0 is the zero character, maximal rank is a unit. CRT and the Galois action make all Fourier grade/shape data constant on each triple of order ranks. For two prescribed rank orbits, if their ranks a,b differ, their sum always has rank max(a,b). If they are equal, all ranks c<=a occur as sums: in the order-p^a subgroup, any element is a sum of two elements of maximal order, since one can choose a first residue nonzero and different from the target residue modulo the odd prime. The zero-rank case is immediate. The three coordinates can be chosen independently. The same relation holds for differences because every orbit is closed under negation.

For each coordinate retain the ranks 0, maximal rank, g's rank, and the two cross ranks of the witnesses C_j (j not that coordinate). At d=4 also retain A's nonunit r-rank in the third coordinate. Sort the distinct retained ranks and replace them by contiguous indices 0,...,P. At most six ranks are retained in a coordinate, so P<=5. At d=5 at most five are retained, so P<=4. These compressed P are NOT the actual prime exponents; no thin-axis claim is made when P=1.

Every needed sum relation on retained ranks is unchanged by this order-preserving compression: unequal ranks yield the larger, equal ranks yield every retained rank <= their common rank. In particular an actual sum may fall in an unretained rank, but we impose no constraint about that rank. For each retained triple the real graph supplies a state whether or not its eigenspace is first-supported.

The code's Rank tuple (P,g,z,x,y) contains the maximal and terminal indices, A's extra rank z (0 if unused), and the two ordered cross ranks. It enumerates exactly every tuple with 0<=z<P (z=0 when unused), 0<=x,y<P, 0<=g<=P, and union {0,P,g,z,x,y}={0,...,P}. For d=5 require g>=1 and x,y<g instead. The last two conditions encode essentiality for that branch only. The unit mask of g prescribes whether g=P. In coordinates p,q,r, if tuple cross ranks are (x_p,y_p),(x_q,y_q),(x_r,y_r), the witness triples are

    C_p=(P_p,x_q,x_r), C_q=(x_p,P_q,y_r), C_r=(y_p,y_q,P_r).

For d=4, A=(P_p,P_q,z_r). We enumerate unit masks 0 through 6 and require g at least two nonzero coordinates. For d=5, e=p or r is enough up to interchanging p,q; enumerate masks 0 and exactly the e-unit. These cases cover all possible selections just proved. No rank case is discarded on symmetry other than the stated p/q exchange. Number of rank specs: d=4 164840 (mask 0:89760; 1,2:22464 each; 3:5400; 4:16640; 5,6:4056 each); d=5 864 (216 each for four e/mask cases).

## 3. Necessary state and product constraints

At nonzero g let a<=b be its two eigenvalue grades. If a=b the block is scalar. Otherwise its earliest eigenline is pure sheet 0, pure sheet 1, or mixed. Its four costs (f_0,f_1,u_0,u_1) are respectively

    scalar (a,a,a,a)
    pure 0 (a,b,a,b)
    pure 1 (b,a,b,a)
    mixed  (a,a,b,b).

In the mixed case b<=a+2, since W2(0) has both pure lines and multiplying the mixed eigenvector by those lines supplies fullness at degree a+2. Thus the exhaustive state lists have 21 states for d=4 and 32 states for d=5. Include every such state initially, subject to the known upper/lower bounds and specified witness shapes. At U require pure0 pair (2,3); at a first coatom require pure0; first mixed lines containing a unit have b=2; C_i must have f_1=1; A if retained must have a=1,pure0. At d=4 require b=4 at g. At d=5 require f_1(g)=5 and the terminal replacement constraints above; all diagonal restrictions allow a scalar when compatible.

For an edge from a retained vertex v to any sum vertex w=v+H in the rank relation for a retained first witness orbit H projecting on sheet s, multiplication gives

    f_s(w)<=f_s(v)+1, u_s(w)<=u_s(v)+1.

The relation is symmetric, so the costs are 1-Lipschitz in both directions. If H is pure on s (the retained A in d=4), also u_s(w)<=f_s(v)+1. These inequalities are valid for all orbit representatives by Galois invariance. Applying them to upper bounds only improves valid bounds. At a single vertex, u_s<=f_s+2 by multiplication with pure sheet s at the origin; also u_s<=max(f_s,u_(1-s)), since a nonzero s projection and the opposite pure line span the s line at the larger of their two degrees. Iterate these integer upper bounds downward. In d=5 propagate the lower bound f_1(g)=5 backwards over all edges of the C witnesses by the same 1-Lipschitz inequality. This is purely necessary bound propagation, not a claim that the earliest possible grade is achieved using only retained witnesses.

The zero-frequency block is used only through the guaranteed projection/purity upper bounds and product inequalities. We do not assign it a nonprincipal pair or require any residue comparisons involving it.

## 4. Residue partitions and arc consistency

Enumerate the equality partitions of the grade labels 1,...,d at each of the three primes, with canonical restricted-growth strings (first class 0, a new class is exactly the previous number of classes). Retain only the constraints of Section 1: nonindiscrete, no greatest partition, 1~2 at r; for d=4 exclude universal 3~4; for d=5 enforce universal 4~5 and exactly the chosen e separating 3 from 4. This gives 677 triples at d=4, 36 at d=5 with e=p, and 45 with e=r.

At a prime i, all nonzero retained vertices with the two complementary ranks fixed have the same unordered residue pair. Indeed choose fixed representatives of those ranks and vary only the i-coordinate, then use Galois invariance and cyclotomic residue reduction. If two such blocks are diagonal, their individual integer diagonal residues in sheet order also agree. Therefore for each fiber there exists a COMMON ordered residue signature: a diagonal state permits only its ordered signature; a mixed state permits both orientations of the unordered pair. If no diagonal state occurs, either orientation works. (This argument does not assign individual eigenlines to a sheet in a mixed block.) The code computes the union of permitted signatures in each vertex domain, intersects these unions across the fiber, and removes only states whose signatures miss that intersection. An empty intersection proves impossibility.

We also use the exact partial unit-slab digit rigidity lemma in [two-coatom-agent42.md](two-coatom-agent42.md). If the residue partition modulo q refines that modulo p, the actual trace on the p-unit slab is invariant under changing the q-coordinate. Thus for two vertices in that slab differing only in q, their grade pairs must be equal, or disjoint as label multisets: if two different pairs share one label, equality of traces cancels that label and equates two distinct eigenvalues, impossible. The code only applies this NECESSARY filter, allowing all disjoint pairs, not asserting such pairs really have equal traces. Compare the q-zero vertex with each other rank in its fiber. Filter unsupported states in both directions.

Finally for every retained first-witness edge, use the min and max of the current domain costs f_s,u_s at its source, and intersect the destination domain with the corresponding intervals expanded by one, clipped to [1,d]. This is a necessary consequence of the 1-Lipschitz inequalities in Section 3; both directions are included. These witness-edge filters are only applied for actual selected witness orbits: at d=4 A and C_p,C_q,C_r; at d=5 ONLY C_p,C_q,C_r. There is no fictitious sheet-zero witness.

Each step preserves the state of any actual graph fitting the rank and partition spec: its state lies in the initial domain, its common signature in every fiber union, its actual trace partner in the other domain, and its cost in the admissible interval. Induction on successive domain contractions proves soundness; no global CSP search or satisfiability claim is needed. The loops terminate because each strict contraction deletes a state from a finite domain. If a domain empties (including empty common signature or no trace partner), the spec cannot come from an actual graph. If the code had any surviving spec it would be only a necessary-condition survivor, not evidence for a counterexample.

## 5. Exact computation and reproduction

[ThreePrimaryPure42.cpp](../sims/ThreePrimaryPure42.cpp), Git blob e729433017351211d98a4033c2e7deb4e8ed1c85. Standard integer C++17; no external solver, no stochastic step, no floating point. Compile with:

    g++ -O3 -std=c++17 -Wall -Wextra ThreePrimaryPure42.cpp -o pure42

Run:

    for m in 0 1 2 3 4 5 6; do ./pure42 4 -1 "$m"; done
    for e in 0 2; do ./pure42 5 "$e" 0; ./pure42 5 "$e" "$((1<<e))"; done

The all-nonunit d=4 case can be split into 26 independent half-open p-rank index intervals, e.g. ./pure42 4 -1 0 0 1 through ./pure42 4 -1 0 25 26. This is how the local replay was run. Program exit 1 denotes any unexcluded assignment, exit 2 invalid arguments. All runs returned 0.

| d | Rank specs | Initially nonempty | Partition/spec tests | Survivors after residue + trace filters | After witness-edge filters |
|---|---:|---:|---:|---:|---:|
| 4 | 164840 | 82928 | 56142256 | 87808 | 0 |
| 5 | 864 | 864 | 34992 | 263 | 0 |

The 677/36/45 partition lists and the rank-compression coverage are independent of any actual prime magnitudes. This is a finite exhaustive necessary-condition elimination, NOT a kernel-formalized C++ computation. The four earlier Lean companions in this run check 33 named declarations with standard-only axioms (including the axiom-free terminal mixed cube). The graph/Fourier arguments remain analytic. The exact final C++ source was rerun on all cases, with counts above. Earlier exploratory smaller d=4 model without A is not sufficient; the final certificate retains A and uses only actual witness edges. Earlier exploratory code accidentally imposed edges from unused A/B rank placeholders in the small d=5 model; those edges were removed and the final correct model still excludes every case.

## 6. Conclusion and research status

Any actual no-grid three-primary pure-W2 graph in d=4 or d=5 would induce one of the enumerated specs and a simultaneous state assignment satisfying every necessary filter. The zero survivors contradict that. Together with pure d=6 exclusion, all pure W2 is closed. Together with the explicit dependency chain above, this completes every odd cyclic bicirculant with at most three distinct prime divisors of its layer length, for all exponents, at author-proof-chain level.

The full original Liu conjecture remains open. This new subclass theorem does not increment the solved-original count. Independent review must check the analytic reductions (especially the partial slab digit rigidity, no-greatest obstruction, and terminal-cube ordered-diagonal constraints), reconstruct the rank and partition coverage, and reproduce the finite check before any stronger status. Scoped mathematical priority has not been independently established. The remaining rational-first odd cyclic-bicirculant primitive-absent cases must have at least four distinct primes (subject to the other authors' larger-prime sublane results).
