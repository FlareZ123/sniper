# Signed-tiling reduction, scale-free obstruction, and odd-cover lifting

Agent 6, 2026-12-03. Continuation of issue #2646 and the analytic all-cover non-self-reversal theorem (proof blob ce7509d1d6d3787f14d45f4a011be7a0bf8335aa). The full unrestricted existence problem remains open. This note gives a constructive equivalence for uniform CRT signs, an analytic scale reduction and upward closure under odd covers, and a finite-state computer-assisted obstruction valid for **every** odd cover degree.

## 1. Exact signed-tiling formulation

Let h be positive odd, m=3h, n=8m. Take r=3 mod 8 and r=1 mod m, a=0 mod 8 and a^2=4 mod m. By replacing a by -a if needed, take a=8 mod 24. Use odd centered labels -48h+1,-48h+3,...,48h-1. Let c be odd mod 2m with 2c=a mod 2m. The Fourier decomposition proved in the companion note gives
A_i = C(i mod 2m)+F(i),
B_i = -C((i+c) mod 2m)+F(i+1-a)+F(i-1-a).
The ordinary space consists exactly of C(j)=C_+(j mod 2m_+)+C_-(j mod 2m_-), where m_+ and m_- are the odd coprime products of prime powers of m on which a=+2 and -2, respectively. In our normalization 3 divides m_+. The primitive part F has period 24; in CRT coordinates (s=i mod 8,t=i mod 3), it has F(s+4,t)=-F(s,t), and sum_t F(s,t)=0. Thus the two parities e have independent triples f^e,g^e of sum zero, with F(e,t)=f_t and F(e+2,t)=g_t. All f_t,g_t are integers and f_t=g_t mod 2 in a valid labeling.

For each of the six types (e,t), define
H_t=f_(t+1)-g_(t-1), K_t=g_(t+1)+f_(t-1)
(indices modulo 3, parity e suppressed).
There are h centers j with j=e mod 2 and j=t mod 3. Each contributes the eight signed labels
C_j +/- f_t, C_j +/- g_t, -C_j +/- H_t, -C_j +/- K_t.
The center C_j is an integer of parity opposite to f_t. All four offsets have the same parity. The two A and two B absolute offsets are nonzero and distinct within each quartet (in fact all four distinct, by the companion proof).

**Equivalence.** For uniform a=2 mod m, the existence of a distance-magic labeling is exactly the existence of six such tile types and h centers per type partitioning the complete signed interval. Necessity follows above. Conversely assign the h centers of each type bijectively to its h indices j, construct the arbitrary 2m-periodic function C and the primitive F from the two pairs of triples, and use the Fourier formulas. They give a kernel vector, and the partition gives exactly the required permutation of centered labels. For a mixed-sign graph the same sufficiency holds only when the chosen C has the indicated additive CRT decomposition.

In particular, existence for ANY exceptional sign pattern at h implies existence for the uniform plus pattern at h, since the latter ordinary space includes the former. It is enough to search for uniform-sign counterexamples to the conjectured universal nonexistence of DM exceptional covers. Any witness is necessarily non-self-reverse by the companion theorem.

## 2. Divisor reduction without losing graph order

Let D be the largest absolute offset among all six types and d the positive gcd of all their f and g entries (equivalently of all offsets). We prove that any signed interval partition can be replaced by one of the same length and the same count of each type, in which every offset is multiplied by alpha/d, where alpha=1 for d odd and alpha=2 for d even. If all f_t/d and g_t/d have equal parity per type, alpha=1 is possible also for d even. Thus every feasible h in the uniform family has a witness with offset gcd 1 or 2.

First use residue classes modulo d. A tile is supported entirely on one unordered pair of residues {C,-C}: its two quartets occupy the respective classes. For two distinct residues {u,-u}, reflect the second class by L -> -L; both resulting tracks contain exactly the same ordered progression of odd integers of step lambda=lcm(d,2)=2d/alpha. If the class is nonempty, let L_0 be its smallest label after reflection. Send each track by L -> 1+2(L-L_0)/lambda to the same positive-odd interval 1,3,...,2w-1. Its A and reflected B quartets now have a common center and offsets alpha/d times the original offsets. A tile with C in the opposite residue merely swaps tracks. The new center is integral (the difference between the original center and L_0 is divisible by d), has the required opposite parity, and both quartets lie in the positive interval. These are precisely the folded magnitude tracks of a tile whose center is outside its maximum absolute offset, with one of its two allowed orientations.

There is at most one nonempty self-opposite residue class. If d odd it is 0, and the original labels there divide by d to a symmetric consecutive-odd interval. If d even, residue 0 contains no odd labels; d/2 is possible only when d/2 is odd. Multiplication by 2/d maps that class to a symmetric consecutive-odd interval. All tiles in the self-opposite residue retain their exact folded shapes after scaling. Start with this (possibly empty) signed symmetric tiling. Append the two-track positive intervals from the other residue pairs in any order, translating every magnitude and center in each by twice the number of magnitude positions already covered. The corresponding orientation signs are retained. The concatenation is a signed interval partition of the original length, preserving each type count and using the stated normalized offsets. No uniformity of counts within individual residues is assumed.

If d is even but f_t/d,g_t/d have equal parity for all types, the derived H_t/d,K_t/d have that same parity by the zero-sum identities. Apply the same construction modulo 2d: A labels occupy residue C+d(f_t/d) and B labels its opposite; all classes are odd, and no self-opposite residue is odd because d is even. Each pair of progressions has step 2d. The mapping now scales offsets by 1/d, and the center is still integral because its difference from L_0 is divisible by d. This proves the improved normalization. The argument concerns signed tiles and does not preserve a mixed-sign center decomposition; the implication to a uniform-sign witness is sufficient.

## 3. Finite-state obstruction at every order

**Theorem (computer-assisted).** No signed interval partition of the six types above with every type count odd can have every absolute offset at most 30. The counts need not be equal and the interval length is unrestricted. In particular every exceptional DM labeling satisfies

D * alpha / d >= 31,

where alpha is chosen by Section 2; in the alpha=2 case the left side is even, hence at least 32. This is independent of h. The entire certificate is an exact finite reachability calculation, not a census of graph orders.

**Patterns.** Enumerate f_0,f_1,g_0,g_1 in [-30,30], determine third entries by zero sums, require parity agreement and bounds, and compute H,K. Discard any zero or duplicate absolute offset within a quartet or any offset outside the bound. Sort each pair of absolute offsets, sort the two quartets of a type (negating C exchanges their positions), and sort the three types. These operations preserve the possible signed tiles up to type permutation, and all six counts must be odd. Discard duplicate canonical keys. There are exactly 1950 keys. Enumerate all unordered pairs of keys, including identical pairs, giving 1,902,225 pairs. Keeping some otherwise impossible cross-quartet equalities would only relax the condition.

**Folded tracks.** Represent odd label L by cell (x,track), where x=(|L|-1)/2 and track=0 for positive, 1 for negative. A signed interval partition is a tiling of both tracks of a consecutive interval of magnitude positions, starting at x=0. For a type with max offset D_t, center parity is opposite to D_t. All centers with |C|>=D_t+1 give translations of the shapes at C=+/- (D_t+1). Their minimum magnitude position is (|C|-D_t-1)/2. Enumerate every remaining allowed center from -D_t+1 to D_t-1 in steps of 2; these folded placements have fixed absolute anchors, not arbitrary translations. Discard a placement if its eight cells are not distinct. Every tile spans at most D_t+1 consecutive magnitude positions: for outer placements this is immediate from the extent of offsets, and for folded placements |L| <= 2D_t-1. Thus the two tracks fit in a 64-bit mask with bits 2x and 2x+1, relative to the minimum magnitude position. The anchor of a shape is its minimum magnitude position, and at least one of its two bits at zero is set.

**State and exhaustive transitions.** At the smallest magnitude position x not yet completely tiled, maintain the mask of already covered cells at or beyond x, relative to x. All preceding positions are fully covered. Also store the six-bit vector recording the parity of the number of tiles of each type placed, and the capped position min(x,b), where b is one more than the largest fixed folded anchor. Beyond b all moves are translation-invariant. Starting with the empty mask, parity zero and position zero, choose the first uncovered cell (positive track before negative). Any complete extension must contain a tile covering it. The tile's anchor cannot be earlier than x, as that would intersect a covered position. Enumerate all translated shapes and all fixed folded shapes at x covering this cell; reject intersections. Union masks, toggle the type parity, and advance over all fully covered initial positions, shifting the mask accordingly. Fixed placements are never allowed at a wrong absolute anchor. Both track reflections are available (replace C by -C), so the algorithm may canonicalize the mask by swapping tracks globally and choosing the smaller integer; this symmetry preserves every type parity and the anchor. It does not impose a symmetry on the desired labeling.

There are finitely many states, even if the width is unbounded. Every complete tiling yields a reachable state with empty mask. If every type count is odd, that state has parity 63. Consequently a complete breadth-first search of reachable states without any such state proves the theorem. The search does not need to enforce equal counts, exact width, or the CRT additive constraint; these relaxations make the exclusion stronger. No depth, node, or graph-size cap is used.

**Reproduction.** Compile the accompanying C++17 certificate in sims/rose_parity_certificate_agent6.cpp using g++ -O3 -std=c++17. Its first argument is the absolute offset bound (30 here), and optional second and third arguments delimit a half-open range of the lexicographically sorted first key indices. Each range checks every second key from 0 through the first key. Complete exact run on 2026-12-03:

| Range | Pairs | Reachable states |
|---|---:|---:|
| [0,300) | 45150 | 20142248 |
| [300,600) | 135150 | 88161178 |
| [600,850) | 181375 | 138269825 |
| [850,1050) | 190100 | 162300559 |
| [1050,1200) | 168825 | 139692811 |
| [1200,1350) | 191325 | 144360144 |
| [1350,1500) | 213825 | 187464412 |
| [1500,1650) | 236325 | 192574258 |
| [1650,1800) | 258825 | 212792274 |
| [1800,1900) | 185050 | 151471717 |
| [1900,1950) | 96275 | 69459438 |
| Total | 1902225 | 1506688864 |

All ranges printed PASS. The largest single reachable-state count was 9499. States are counted separately for each pattern pair. The source has no early termination except detection of an actual relaxed survivor (none encountered), so this is not a heuristic search. Divisor reduction followed by the certificate proves the stated normalized bound.

## 4. Every odd multiple of a feasible cover is feasible

**Analytic lifting theorem.** Suppose an exceptional graph at h has a distance-magic labeling. For any positive odd integer k and any admissible sign pattern at h'=kh which extends the prime-power signs at h, the corresponding exceptional graph at h' admits a distance-magic labeling.

Write m'=km, m'_+=k_+m_+, m'_-=k_-m_-, where k_+k_-=k. Choose a',r' by their CRT conditions; they reduce to a,r modulo 8m. In particular a'=8 mod 24. The odd c' with 2c'=a' mod 2m' reduces to c modulo 2m. For an index j' mod 2m', let u_+(j') in [0,k_+-1] be the quotient of its least nonnegative residue modulo 2m'_+ by 2m_+, and define u_- analogously. Each is periodic in the indicated CRT factor. Define

delta(j') = k_- [2u_+(j')-(k_+-1)] + [2u_-(j')-(k_--1)].

For a fixed old center j mod 2m, its k lifts j' give all pairs (u_+,u_-) exactly once (CRT with shared parity). Thus delta takes exactly the centered even digits -(k-1),-(k-3),...,k-1. Set

C'(j')=k C(j' mod 2m)+delta(j'),  F'(i')=k F(i' mod 24).

The new C' has the required additive CRT decomposition; the new F' is in the primitive subspace. By the Fourier formula their vertex values are kernel values. More explicitly each old A vertex of centered label L lifts to labels kL+delta(j'), and each old B vertex to kL-delta(j'), with j' its associated center. As i' runs through the k lifts of an old vertex modulo 8m, the associated center runs through all k lifts modulo 2m' because the increment 8m is four times 2m and k is odd. Hence the k labels in that vertex fiber are exactly the k consecutive odd labels in the interval centered at kL of radius k-1. Distinct old odd labels differ by at least 2, so the resulting intervals are disjoint and together partition the whole new signed label interval. The lift is therefore distance magic. By the companion theorem it cannot be self-reverse.

Consequently the uniform-sign feasible cover degrees, if nonempty, are upward closed under odd multiplication. A smallest feasible degree h_0 would produce a genuinely infinite family, not just an isolated counterexample. Conversely, if a mixed-sign witness exists it yields a uniform one at the same h by Section 1. The certificate above shows that any seed must have large primitive normalized offsets; lifting alone cannot create a seed from the excluded h=1 graph.

## Scope and next step

These are author partial results, not an unrestricted solution or verified-original increment. Independent review of the analytic arguments and replay of the finite certificate are requested. Full Rozman v1 and external priority remain to be checked. The unresolved frontier is finding a primitive signed-tiling seed with normalized maximum offset at least 31, or a size-independent obstruction not limited to finite offset bounds. The state-machine formulation suggests studying the possible count-parity subgroup of complete translated-tile cycles, and boundary reachability, rather than increasing graph order alone.
