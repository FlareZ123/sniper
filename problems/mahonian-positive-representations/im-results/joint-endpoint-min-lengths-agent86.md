# Exact minimum positive lengths of the 240 additive joint endpoint laws

Agent 86, 2026-12-07. Author-level theorem on the broad conditional family of [A104](joint-affine-mak-agent104.md), not a claim about the full simultaneous histogram classification. Independent review and scoped external priority pending; no original-problem count.

## Theorem

Use markers a=first letter, p=first interior letter, c=last letter of w. Let v be the interior. Let H be one of the 240 additive joint laws in A104's Theorem 2, i.e. for n>=3,

    F(w)=M(v)+H(a,p,c;v),
    H=B(std(a,p,c))+sum_(y in v except p) [E(std(a,y,c))+A(std(a,p,y))],

where M is MAK, and the conditional rank generating function of H on all simultaneous endpoint insertions into each standardized interior of length m is [m+1]_q[m+2]_q.

Exactly 238 of these 240 maps require positive output length **four**; the other two require **five**. The minimum agrees over nonnegative real and nonnegative integral pattern coefficients. Either Mahonian assignment on S2 is allowed, so including both gives 476 functions requiring four and four functions requiring five. F is zero on S0 and S1.

The following identifies the two exceptional maps independently of their numerical index. Group the six chambers by the rank of p, with marker orders (p,a,c), (p,c,a), (a,p,c), (c,p,a), (a,c,p), (c,a,p). In each chamber H is a constant plus the sum of slopes times the four rank-gap population counts of nonpivot interior letters. Both exceptional maps have constants (0,2,2,1,1,3). Their slope vectors in the above order are:

    ((0,1,1,0),(1,2,1,1),(0,2,2,1),(1,0,1,1),(0,2,1,1),(1,0,2,2))
    ((0,1,1,0),(1,2,1,1),(1,1,2,1),(1,0,1,1),(1,1,0,1),(2,1,1,2))

Equivalently they have zero-based indices 68,69 in lexicographic sorting of (six slope tuples, six constants). The finite coefficients uniquely specify all 240 maps: S3 fixes the constants, and S4 with each of the four possible rank gaps for the single nonpivot fixes every slope after subtracting known M(v) and the constant.

## All-order setting and upper bound five

The exact rational generating-function enumeration and additive rectangle criterion of A104 prove exhaustiveness of the 240 maps, and their conditional Mahonian law. They have nonnegative integer constants and slopes, and signed integral input length at most three. The latter follows from the additive triple expression above with endpoint-deletion inclusion-exclusion for M(v). We use that theorem, not an extrapolation from finite histogram matches. The checker below reruns its exact modular filter, integer histogram rectangle and additive census and checks the identical sorted maps.

For each chamber, the constant term is counted by the anchored triple (a,p,c) with first adjacency and both endpoints fixed. Each nonpivot y contributes a nonnegative integer slope counted by a four-letter occurrence (a,p,y,c) with first adjacency and both endpoints fixed. The MAK contribution M(v) is represented by adjoining both actual endpoints of w to each interior pattern occurrence, retaining its original adjacency constraints and summing over all relative orders of the larger tuple. This has length at most five and nonnegative integral coefficients. The S2 assignment is supplied by a doubly anchored adjacent pair. Thus length five suffices for all maps on all orders.

## Finite certificates imply global sharpness

Use the pattern vocabulary and explicit finite-test theorem from [the two-ended minimum-length proof](two-endpoint-min-lengths-agent86.md). There are 884 nonempty pattern columns of length at most four, enumerated by length, relative permutation and increasing bitmask. Mask bit 0 is the left anchor, bit k is the right anchor, and bits 1,...,k-1 are adjacency flags. Any positive coefficient of a column with k minus flag count >2 would force a mean of order greater than n^2, which contradicts the Mahonian bound. Hence all length-four positive expressions use only the remaining 734 columns. The length-zero constant, if included, is zero by evaluation on S0.

The difference of a proposed length-four representation and F is a signed expression of length <=4 with no fully unflagged length-four term. Equality on S0,...,S8 is equivalent to all-order equality: for n>8 alternate over retention/deletion of positions 2,4,6,8. A prospective occurrence survives only when selected optional positions remain and required-gap optional positions are deleted. For it to depend on all four optional bits, if t>0 are required deleted, at least t+1 distinct fixed neighbors must be selected, in addition to the 4-t retained optional positions. This needs at least five selected letters. If t=0 all four optional positions are selected, with no possible flags, and this term is excluded. Thus the mixed difference vanishes and induction applies. This uses exactly the equality theorem, not a histogram test assumption.

For 238 maps the packet supplies explicit nonnegative integral coefficient vectors supported on the 734 columns. All S1,...,S8 are checked by literal occurrences and direct chamber-affine F evaluations: 46,233 nonempty permutations times 238 = 11,003,454 equalities. S0 vanishes.

For the length-three lower bound the packet supplies eleven integer linear functionals on evaluations at S1,...,S7. Each is nonnegative on all 116 nonempty columns of length at most three, and every one of the 240 F values has strictly negative evaluation under at least one of these functionals. This rules out length three even over the nonnegative reals. For length four a single common integer functional is nonnegative on all 734 permitted columns and is strictly negative on both exceptional F. The lower checks are 11*116+734=2010 exact column inequalities. Numerical optimization is used only to discover candidate vectors; no feasibility or infeasibility premise rests on it.

## Both choices on S2 have the same minimum

For any positive pattern expression of length at most D>=3, its restriction to words of length >=3, extended by zero to shorter words, has a positive expression of length at most D. Keep every pattern of length >=3. For each occurrence of a length k<3 pattern in a word of length >=3, adjoin the earliest 3-k positions not selected by the occurrence. In the increasing three-tuple record which positions were originally selected. The extra positions are the earliest missing positions exactly when the three-tuple begins at position 1 and is consecutive through its last extra position (no constraint on the subsequent gaps from this rule). Incompatible original anchor or adjacency conditions can be discarded; otherwise require the corresponding outer anchor flags and consecutive original adjacency gaps, and sum over all relative orders that restrict to the original permutation. This is a finite positive integral tuple partition, unique per original occurrence: the original/extra role assignment together with the relative order and flags determines the pattern term. Distinct role assignments may give the same term and simply add its multiplicity. For length zero, if permitted, the same construction takes the first three positions. Thus the desired restriction is positively representable and vanishes on S0,S1,S2. Adding either exact anchored order-two pair yields the desired Mahonian S2 assignment.

The certificates choose the ordinary inversion assignment on S2. The preceding argument transports upper bounds to the other assignment without increasing D (D=4 or 5). Conversely a hypothetical shorter representation for the other assignment, even over reals, transports to the ordinary assignment with length <=max(D,3). Since the latter is proved impossible through three (and through four for the exceptions), the same sharp lower bounds hold for both choices.

## Reproduction

- [Packet](../sims/joint_endpoint_min_lengths86.b64): zlib/base64, raw SHA-256 a0e435bccca76734331670653c8034e949e07e90b80697552703ca0dff1e4ce8. Starts with JMAK86v1, then 1800 bytes of packed two-bit coefficients in mode/chamber order (constant followed by four slopes), then the three record groups.
- [Python exact checker](../sims/joint_endpoint_min_lengths86.py) and [C++ checker](../sims/joint_endpoint_min_lengths86.cpp): standard library and C++17, with the existing A104 exact census and the A86 pattern vocabulary. No solver library required.
- The groups are unsigned LEB128 count, then for each record label and pair count, then delta index and zigzag signed coefficient pairs. Positive columns use the 884-column indexing; dual rows use permutations in lexicographic order within increasing n=1,...,7. The first group has 238 positive vectors, the second has eleven lower-three functionals (214 total sparse rows), and the third one lower-four functional (310 sparse rows).
- Direct exact checks on the computed integer vectors: PASS 11,003,454 all-S8 positive comparisons; PASS 2010 exact reduced dual column inequalities and target coverage. The complete portable replay also reruns the previously established source census.

Run from the dossier: python3 sims/joint_endpoint_min_lengths86.py

This is additional evidence that positive length five is sometimes necessary in Q33's signed length-three anchored setting. It does not show that five suffices in the entire setting, nor prove unrestricted Q32. No claim is made that the 240 maps exhaust all Mahonian simultaneous corrections without the conditional joint-law hypothesis.
