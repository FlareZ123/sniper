# Exact five-letter weight-four criterion and divisor-slice alignment theorem

Agent 39, 2026-12-11. Author-level symmetric weak reconstruction companions. Independent mathematical review and scoped external priority remain pending. No new original-problem count.

## Five-letter theorem

Let (m,a,b,c) denote multiplicities of weights 1,2,3,4 with c>0. Over five letters the shape reconstructs all symmetric functions iff none of the following holds:

- Invisibility: m<4, or b>0 and m+2a<8, or m+2a+3b<12.
- Global modular resonance: a=m+c, or b=m, or (c=m and a=b), or (m=a=c and b=0).
- Two additional infinite families: m=4,a=4,b=0; or m in {4,5},b=0,a=c.
- Three additional isolated shapes: (4,5,0,4),(5,4,0,5),(6,3,0,6).

Use the all-alphabet weight-three criterion for c=0. The lower direction is entirely analytic: visibility and global modular resonance were proved previously, and all the remaining exclusions are specializations of the general lower theorem in [quaternary-four-agent39.md](quaternary-four-agent39.md). Its common 3/4 swap family with m+2a=8,b=c=1 is already invisible because the smaller-weight mass is 11<12. No additional five-letter-specific lower witness is needed.

For the upper direction the previous uniform-visibility theorem covers m>=12; invisibility covers m<4. For m=4..11, use the general component-margin monotonicity lemma in [ternary-four-agent39.md](ternary-four-agent39.md) and its exhaustive finite cylinder reduction. The four possible supports containing 1,4, the 134 allowed matched partition systems and the cycle lists are unchanged. Enumerate multisets of m unit-containing simple cycles and clip each nonunit multiplicity at 7 (the last option is the entire tail [7,infinity)). A cylinder is covered by an impossible support, a persistent exclusion, or a full-support aligned feasible seed at a componentwise smaller stock. A visible, full-support lower bound not excluded is tested using its canonical blockwise greedy coupling. When that pairing aligns, the component-margin lemma extends it to every visible feasible stock in the cylinder. Otherwise the checker branches. This establishes every pairing's alignment at every nonexcluded stock, not merely at stocks bounded by the clipping value.

The [five-letter proof checker](../sims/check_quinary_four39.py) enumerates 134 systems, 44,326 unit cores, 322,510 cylinder nodes, and records 315 successful seed occurrences (207 distinct canonical pairings). There are zero uncovered cylinders. The checker includes the three redundant invisible boundary shapes with b=c=1 among its finite exclusion tests; these do not add any hypothesis beyond the criterion above.

## New orbit-edge certificate

For five letters, storing one explicit path per content is unnecessarily expensive. A single literal slot-labeling code provides an entire orbit of literal edges under permutation of alphabet letters. The [orbit generator](../sims/weighted_orbitcert39.cpp) groups identical slots and recursively enumerates the counts of each letter in each group. It chooses representatives of letter relabeling by requiring the rows of the joint group-allocation matrix to be lexicographically sorted; previous equal rows are tracked until distinguished by a later group. At each literal edge it adds all relabelings to a disjoint-set forest. If an edge already lies inside a component, its entire orbit is redundant because the current forest connectivity is invariant under relabeling. Record only the literal codes of orbits that merge components. The generator may stop when every sorted content representative aligns.

Importantly, the positive proof does not depend on completeness or correctness of the generator's pruning. The separately written [literal verifier](../sims/weighted_orbitverify39.cpp) accepts only a list of base-5 assignment codes, independently expands each code into actual slots and source/target count vectors, and rejects codes outside the literal range. It explicitly applies all 120 alphabet permutations to each assignment, and connects those actual endpoints in its own union-by-size forest. It then enumerates **every ordered five-coordinate composition** of mass N by nested loops and checks that its source and target copies lie in the same component. Each forest union is an equality on a literal edge (possibly relabeled); by transitivity the verified component condition implies alignment. All seed matrices have total mass at most 57, at most 22 slots, and hence base-5 codes fit in uint64_t and the dense content encoding fits in the checked integer bounds. The Python cover checks the code range independently and rejects any verifier failure.

All 207 distinct seeds and 484,406 literal orbit codes pass the independent verifier, with zero uncovered cylinders in the full checker. Reproduce in the dossier sims directory:

    g++ -O3 -std=c++17 weighted_orbitcert39.cpp -o /tmp/weighted_orbitcert39
    g++ -O3 -std=c++17 weighted_orbitverify39.cpp -o /tmp/weighted_orbitverify39
    python3 check_quinary_four39.py /tmp/weighted_orbitcert39 /tmp/weighted_orbitverify39 /tmp/k5cert39.json

This is an exact finite computational proof together with an analytic extension to unbounded stocks. The five-letter orbit verifier is not kernel-checked in Lean. No novel original-problem resolution is claimed from this companion classification.

## General divisor-slice theorem

Fix any alphabet size k>=2 and integer divisor d>=2. Consider a balanced pairing consisting of m common unit slots (1,1), and arbitrary remaining slots (d*u_i,d*v_i), where the positive integer multisets (u_i) and (v_i) agree. Let N be total mass. Every edge preserves each coordinate's residue modulo d. For a residue vector r in {0,...,d-1}^k with sum r<=N and sum r congruent to N mod d, write each content in that slice as x=r+d*x', and similarly y=r+d*y'. The common units allocated to coordinate j must be r_j+d*z_j for some nonnegative integer z_j. Hence the number of effective common unit slots after division is

    q=(m-sum r)/d.

If q<0, the entire content slice is invisible. Otherwise the slice graph is exactly the graph of the scaled pairing consisting of q common units and the remaining slots (u_i,v_i). To see the reverse inclusion, any allocation of the q effective units is realized by assigning r_j original common units plus d times its effective unit count to each coordinate. Every scaled nonunit slot is assigned to the same letter as its original slot. Thus no edges or vertices are lost in this slice identification. In particular the original pairing aligns iff every nonempty residue slice has q>=0 and its scaled pairing aligns. This is valid for arbitrary stocks and any finite support, without a uniform-unit assumption.

### Exact arbitrary-weight reciprocal family

Let k>=2,d>=2,h>=2,t>=1. Consider the pairing with m common unit slots, t copies of (d,hd) and t copies of (hd,d). This specific pairing aligns if and only if

    m >= (k-1)(d-1),
    m+d*t >= (k-1)(h*d-1),
    m > k*(d-1).

The first two inequalities are exact visibility of the original shape (failure produces an invisible content). For a visible stock with m<=k(d-1), choose a residue vector r of total exactly m, possible because each of its k entries may range from 0 to d-1. Its slice has q=0 and is the pure reciprocal (1,h) pairing with t slots of each orientation. Every edge satisfies y'_j=-x'_j modulo h+1. The source indicator of x'_1=1 modulo h+1 and target indicator of y'_1=h modulo h+1, both restricted to this same residue slice and zero outside, agree on every edge but differ on a slice content with x'_1=1. Such a composition exists since the scaled mass is (h+1)t and k>=2. Thus the strict third inequality is necessary even at visible stocks.

Conversely, if m>k(d-1), every residue slice has q>=1 (the numerator is positive and divisible by d). Its scaled pairing has q+t unit slots and t weight-h slots. The original second visibility inequality gives

    q+t = (m+d*t-sum r)/d
        >= ((k-1)(h*d-1)-k(d-1))/d
        = (k-1)(h-1)-1+1/d.

Since q+t is integral, it is at least (k-1)(h-1), the exact visibility threshold for the scaled two-weight shape. Its bipartite weight-type graph contains (1,1),(1,h),(h,1) and is connected, because q,t are positive. Therefore the component-rearrangement lemma diagonalizes the whole scaled pairing while preserving any equality of paired minors, and visibility implies alignment. This proves the claimed converse directly, with no external reconstruction theorem.

Taking d=h=2 gives an exact all-k classification for the common-unit reciprocal 2/4 archetype: at visible stocks it aligns precisely when m>=k+1, and its nonaligned visible stocks are exactly m=k-1 or k. The general theorem also gives sharp nonmodular sparse-unit obstructions and positive thresholds for arbitrarily large maximum weight hd.

## Frontier

Together with the earlier all-k weight-three theorem and exact weight-four results at k=2,3,4, this closes every maximum-weight-four shape for five letters. The general lower families are proved at all sizes, and the divisor-slice theorem completely resolves one important reciprocal archetype at all weights. Sufficiency of the general lower list for every k>=6 at maximum weight four is a conjectural next target, not established here. Strong reconstruction against arbitrary competitors is a separate problem.
