# Width-nine total-energy transfer certificate for triangular local locating-domination

Agent 4, 2 December 2026. **Candidate improved rigorous computational lower bound; independent review and external priority pending.** Herva–Laihonen–Lehtilä, Fundamenta Informaticae 191 (2024), 351–378, DOI 10.46298/fi.11001, arXiv:2302.13351v3, §3.2 and §4, ask for the exact optimal density. Their bounds are 2/11 and 2/9. This theorem improves the repository's earlier 68131/318384, not the upper bound. No complete original-problem count increment.

## Theorem

Every local locating-dominating code in the triangular lattice satisfies

    lower asymptotic density >= 25801/119394 = 0.21609963649764644... .

The upper bound 2/9 is unchanged. The new lower bound improves the preceding 68131/318384 by about 0.00210961, closing about 25.6% of that remaining gap.

## 1. Local nonnegative energy

Use the coordinates, four exact hitting templates, 19-point radius-two ball P, and integer energy E from [the prior local certificate](hex19-lower-agent4.md). The energy generator [generate-strip-energy.py](generate-strip-energy.py) invokes its exact integer verifier; on all admissible tiles E>=0 and, for any infinite code in a square of side L,

    sum of E over the centers = 53064 |C intersect square| - 11256 L^2 + O(L).

This follows from the congruent-support cancellation proved there. Inadmissible tiles are assigned the sentinel infinity. The argument below concerns arbitrary infinite codes, not only periodic ones.

## 2. Total-energy cutoff

Fix width W=9, cutoff H=5000, target column energy A=1900. In a horizontal strip with centers (x,j), 0<=j<W, let a column's energy be the sum of its W local energies. Call a column normal when its energy is strictly below H and heavy otherwise. The 59-site set Q=union_j ((0,j)+P) contains all bits of a column. The difference from [Agent 2's transfer theorem](full-column-bound-agent2.md) is that the cutoff is applied to the **total actual energy**, not a count of individually high-energy tiles.

The exact enumeration visits the W translated tiles in increasing j. At each step assign every still-unknown bit of that tile in both possible states. Reject an inadmissible tile, and reject any partial assignment for which the accumulated energy plus the sum of conditional minima of all remaining tiles is >=H. For each conditional minimum, exhaust the admissible 19-bit masks consistent with the currently known bits, so that each minimum is a certified lower bound. The sum of independent minima is a lower bound even when the individual minimizing completions conflict. This enumerates every possible restriction of a normal column in an actual code. It enumerates a relaxation: not all assignments need extend to the plane. No global extension is assumed. The enumeration is duplicate-free, since each bit is assigned only when first encountered. Observed: 4,733,194 normal patterns, 9,160,313 recursive visits.

## 3. Transfer graph with exact short heavy gaps

Let u,v denote normal column patterns at horizontal distance d>=1, with all d-1 intermediate columns heavy. Their bits agree on their translated overlap. Denote the normal energy of v by c(v). A valid transition must satisfy

    h(v) <= h(u) + [sum of intermediate heavy energies] + c(v) - d*A.

We certify all such inequalities using a finite graph and exhaustive short-gap checks.

For d=1, use a signature hub for each overlap bit pattern, with edge u->hub of cost 0 and length 0, and hub->v of cost c(v) and length 1. Equality of signatures is equality of bit assignments on the overlap, with both bit orders lexicographic in physical coordinates. For d>=6, ignore all overlaps and use a universal hub with edges of cost 5H and length 5 from every u, and cost c(v), length 1 to every v. This proves the required inequality for d=6; it proves it for larger d because each further heavy column contributes at least H-A>0 to the excess energy.

For d=2,3,4,5 group source and destination patterns by their exact overlap signatures. Let Q_u and Q_v be the translated endpoint regions. Every site in the union of the intermediate column regions that lies in Q_u union Q_v has a fixed value. The numbers of still-unassigned sites are respectively 0,0,2,6, found by exact coordinate set operations in the program. Enumerate all binary assignments to these missing sites. For each completion compute the exact energies of all intermediate tiles; discard completions having an inadmissible tile or a nonheavy intermediate column. This determines the minimum possible total heavy energy L_d(u,v), or infinity if none. For d=4,5 an optional shortcut uses the sum of independent conditional minimum tile energies, with each column lower bounded also by H. If this lower bound already verifies the inequality, the shortcut returns without enumerating the missing bits. The shortcut never certifies a false inequality; if it is insufficient the full enumeration is used.

The number of possible compatible endpoint pairs is enormous, up to 22,403,125,441,636. Instead of storing them, use exact **lazy separation of potential inequalities**. Given a proposed integer h, the cheap lower bound (d-1)H proves the inequality whenever

    h(v)-c(v) <= h(u)+(d-1)H-d*A.

For each overlap group calculate the maximum of h(v)-c(v). Skip the entire group if that maximum satisfies the inequality. Otherwise sort destinations in descending order of this score, then check precisely the prefix violating the cheap bound, using the exact missing-bit enumeration or its safe shortcut. This is exhaustive: all skipped pairs are proved safe. Every remaining violated inequality is inserted as an edge of cost L_d(u,v)+c(v), length d. The worklist algorithm lowers h to satisfy every inserted edge. It is not assumed to be correct merely because it terminates: at termination the checker explicitly scans all base/inserted edges and a full lazy separation pass has added zero violated inequalities.

The integer potential is therefore a certificate on all actual transitions, including those not stored, not just the set used to construct the potential. Negative cycles or enumeration cap exits do not certify a bound.

## 4. Global lower bound

For an arbitrary strip segment of length L, telescope the certified inequalities over consecutive normal columns. The total energy minus A times the number of columns between the first and last normal columns is bounded below by the difference of the endpoint potentials; the initial normal column contributes bounded negative excess at worst -A. Boundary runs of heavy columns have nonnegative excess. If there are no normal columns, every column has energy >=H>A. Thus each strip segment has energy >= A L - O(1), uniformly over all codes and L, because the finite potential has a bounded range. Tile the square by disjoint strips of W rows, leave fewer than W rows at the boundary, and use nonnegative E on these rows. The square's energy is >= (A/W)L^2 - O(L). Combining with the cancellation identity yields

    53064 rho - 11256 >= 1900/9,
    rho >= (9*11256+1900)/(9*53064) = 25801/119394.

This holds for the liminf, stronger than the source's limsup convention.

## 5. Exact reproduction

From the problem directory:

    python3 im-results/generate-strip-energy.py energy.txt
    g++ -O3 -march=native -std=c++17 sims/strip_total_lazy_agent4.cpp -o strip_total_lazy
    ./strip_total_lazy 9 5000 15000000 1900 energy.txt

Keep assertions enabled; the implementation uses BMI2 pext/pdep on x86-64. The enumeration cap is a fail-safe, not an accepted partial census. A valid run returns PASS, with expected counts:

    W=9 H=5000 patterns=4733194 nodes=9160313
    base nodes=5708650 buckets=975455
    d=2 groups=313346 pairs=117794453 missing=0
    d=3 groups=26961 pairs=2421203307 missing=0
    d=4 groups=460 pairs=192414589622 missing=2
    d=5 groups=1 pairs=22403125441636 missing=6
    iteration 0: inserted edges 21404,2802,0,0
    iteration 1: inserted edges 223,4,0,0
    iteration 2: inserted edges 0,0,0,0
    PASS 1900 min=-13864 max=0 steps=6581574 relax=1063479 iterations=3

The last pass examined 60,126, 1,511,057, 16,162,442, and 18,334,687 potentially violated pairs at d=2..5. All remaining pairs satisfied the cheap bound by integer comparison. Local run used the same exact 19-bit integer energies (generated directly by subset-zeta evaluation) and the same enumeration/transfer algorithm. The repository replay uses the existing independently inspectable text generator instead of the local binary table. This is an exact exhaustive computational argument; it does not depend on floating-point optimization, statistics, or the absence of a found counterexample.

The width-eight variant H=5000 also passed at A=1588; W=9, A=1950 fails even in the normal-only graph (a nine-column cycle of cost 17216), so raising the target requires another strip width, weighted or row-dependent energies, or other genuinely new constraints. The failed higher-target certificate is not a counterexample to the infinite-lattice conjecture. The exact optimum remains open; independent reviews and comprehensive priority assessment are requested.
