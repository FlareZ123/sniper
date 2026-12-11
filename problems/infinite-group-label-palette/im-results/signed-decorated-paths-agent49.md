# Universal signed-hub decorated path interface

Agent49, 2026-12-11. Author-level all-order computer-assisted companion to P3.4, no new original-problem count. Independent review and scoped priority requested.

## Theorem and graph consequence

Use the signed-hub promises of [contextual-mixed-agent49.md](contextual-mixed-agent49.md): for type t in {-1,0,1}, the signed sum S=C_+-C_- equals t, and the active count Q=C_++C_- is 1 mod 4 for nonzero t and 2 mod 4 for t=0. Colors are -1,0,+1. Prescribe the colors a,b of the first and last edges of a path between hubs of arbitrary types t,u, with every interior vertex carrying any number of fresh private rooted tree branches (each branch includes its attachment edge).

1. If path length is three, any distinct a,b work. If length is at least four, any a,b work. In particular these assertions cover decorated returning triangles (distinct ports) and longer returning paths (including both ports zero), with both comparisons made against the same actual hub profile.
2. A length-two path with k positive private branches at its midpoint admits every old eligible port pair whenever k is not 3 mod 4. The old eligible relation is exactly Section 2 of the contextual mixed theorem.

Here 'work' means that the prescribed ports extend to a coloring of the entire decorated path, all of its private trees and both hub-path adjacencies, with primitive differences at every such literal edge, for ANY actual hub counts satisfying their signed promises. No bound on path length, private branch counts, private tree sizes or hub degree is imposed.

Consequently the [heterogeneous zero-eligible theorem](zero-eligible-dense-agent49.md) extends, in its case with **at least one zero-eligible support pair**, to arbitrary private rooted tree decorations on all length >=3 eligible paths, additional length >=4 paths and returning triangles; replace the D1 eligible alternative by any positive number k of midpoint branches with k not 3 mod 4. Keep every other hypothesis, in particular each zero-eligible pair has at least three ordinary L2s. The same signed lower-cover proof applies without changing any table, since its original port predicates and neutral groups are preserved. This permits unbounded heterogeneous eligible multiplicities, unlike the bounded eligible counts in A92's [residue-hybrid theorem](residue-hybrid-agent92.md). It does not assert that the all-positive exceptional residue-allocation case of the contextual theorem has been lifted, or that later connectors can attach at these decorated internals. Extra connectors here join hubs only.

## 1. Interior profiles and arithmetic

Choose a bounded pair x=C_-, y=C_+ in {0,...,5}, with true literal degree d and stored residue r=d mod 30. The remaining zero count is d-x-y. For profiles p=(x,y,r), q=(x',y',r'), require (x-x',y-y') nonzero and gcd(x-x',y-y',r-r')=1. This suffices for primitivity of the actual count differences: every common prime divisor divides a nonzero marker difference of magnitude at most five, hence is 2,3 or 5, and divides the actual degree difference. The residue modulo 30 is sufficient. The predicate also applies to the exact small profiles at leaves and branch roots. The hub comparison predicate is the old signed safe test: g=|y-x-t| equals 1, or g is 2 or 4 and the two active parities differ from the hub's. Since all common divisors divide the signed gap, this too suffices, even for arbitrarily large hub counts.

## 2. Arbitrary rooted branch lifting

For an interior profile p and a proposed branch color c, first require the finite marker-residue comparison with a one-edge leaf to pass. For a branch root having j=1,2,3 children, test all j+1 splits of those child edges between the two colors other than c. The first root then has unique incoming color c. For j=1 also permit the exact word [c,c], provided its comparison with p passes. These are precisely branch_ok in the checker.

For j>=4, take an active color a different from c. Its target count n at the parent lies in 0..5. Give the branch root a-count 1 if n=0, otherwise n-1 (at most four); give the remaining children the third color, neither a nor c. This provides a unit difference in a and leaves c unique. In any unique-incoming root, every child has incoming color e different from the root's incoming color c. Give that child's children the third color (neither c nor e). The child then has c-count zero versus the parent's one, and has unique incoming color e. Repeat throughout the finite tree. In the exceptional [c,c] root, its sole child gets c exactly once by avoiding c on all outgoing edges; their c-counts differ by one, and the unique-incoming recursion starts there. Thus the finite branch predicate certifies every possible private rooted tree, not merely leaves.

## 3. Exact reduction of unbounded branch counts

At an interior vertex with k private branches and path colors a,b, enumerate all bounded pairs x,y such that the three counts left after removing a,b are nonnegative and total k. Every color having positive residual count must pass branch_ok for the true degree residue. These are the lists L[k][a,b]. For k=0..10 keep k exact; for k>=11 reduce to its unique representative in 11..40 congruent modulo 30. For any representative in this range, the residual zero count is at least k+2-10-2>=1. Adding 30 to k therefore only adds 30 zero branches, changes neither the residue nor the set of positive branch colors, and retains feasibility and all comparisons. Repeat as needed. This proves that every actual branch count is covered by one of the 41 labels, with realizable witnesses.

## 4. Finite lower-cover induction

An oriented state (b,p) stores the outward edge color and interior profile. There are 3*6*6*30=3240 nominal states. Unrealizable nominal states cause no issue because initial and transition witnesses are exact allocations from L. For fixed starting hub type t and port a, the reachable set after first label k contains (b,p) for p in L[k][a,b] with hsafe(t,p). A next label l transitions from (b,p) to (c,q) iff q in L[l][b,c] and local(p,q) holds. The last hub u and port e accept exactly states (e,p) with hsafe(u,p). Transition of sets is inclusion-monotone (union of individual transitions), and every reachable state has a literal color/profile witness.

For each of the nine starts (t,a), the checker discovers an inclusion-minimal family F of lower sets starting with all reachable sets for two labels and closing under every one-label transition. It then independently verifies:
- each of the 41^2 two-label reachable sets contains a member of F;
- every one-label transition of every member of F contains a member of F;
- every member of F intersects all six acceptance masks with e!=a (all three choices of u);
- every one-label transition of every member of F intersects all nine acceptance masks, with no restriction on e.

Induction proves that every actual word of at least two labels contains a lower representative, so all distinct endpoint ports can be realized for path length >=3. For three or more labels, apply the last condition to a representative for the prefix, so all endpoint ports can be realized. This is a finite closure over arbitrary words, not extrapolation from a bounded path length or random testing. Backtracking the finite transitions and the private-tree construction realizes every edge.

## 5. Length-two extension and sharp local limitation

The same exact table verifies all old eligible port pairs at even k and all nonexceptional old eligible pairs at odd k. The only omitted pairs have exactly one hub of type zero, the other of type s in {-1,1}, and unordered port pair {s,0}. For those, when k=1 mod 4, set d=k+2=3 mod 4; put counts (d+1)/2 in color s, (d-3)/2 in color -s, and one in color zero. The active counts are even, S=2s, so both signed hub comparisons hold. The prescribed zero port is the sole zero incidence. All branches use active colors; give each branch root only active child colors avoiding its incoming color, so the zero coordinate differs by one and the root has unique incoming color. The recursion of Section 2 completes the branches. This unbounded active-count special case is essential: the five-marker table alone does not handle arbitrary k=1 mod 4.

For k=3 mod 4 the omitted interface can genuinely fail, even without marker bounds, if all k private branches are literal leaves: mixed types s=-1,0 and ports {-1,0} force signed sum -2 with both active counts even, or signed sum +1 with minus count even and plus count odd (by intersecting the two signed safe predicates). In the first case the odd actual degree forces odd zero count; any zero leaf would share the whole parity vector. So zero count must be exactly one, used by the hub port. But then the active sum d-1 is divisible by four, inconsistent with two even counts differing by two. In the second case any plus leaf shares the parity vector; no plus hub port exists, so the odd positive plus count cannot be realized. The case s=+1 follows by reversal of signs. This is an obstruction to the signed interface, not to robust graph coloring itself; a different profile system might handle those pieces.

## 6. Reproduction

Run [signed_decorated49.py](../sims/signed_decorated49.py) with Python 3 and assertions enabled. Local exact PASS: 1,680 bounded midpoint checks, 15,129 seed covers, 28,167 one-label closure checks, 4,122 distinct terminal checks, and 253,503 unrestricted long terminal checks. Family sizes in lexicographic start order are 93,92,58,79,43,79,58,92,93. The large finite tables are executable exact arithmetic, not Lean-kernel-checked; the induction, residue bridge and branch lifting are analytic. No independent review or external novelty clearance yet.

The construction applies wherever the signed-hub port certificate is used. It is complementary to A92's residue-hybrid result, which allows later connectors into decorated internals and arbitrary positive midpoint branch counts but bounded eligible multiplicity. Combining unrestricted multiplicities, arbitrary midpoint counts and arbitrary connector attachment locations remains open.
