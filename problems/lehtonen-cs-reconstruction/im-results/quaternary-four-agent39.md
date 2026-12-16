# Maximum weight four: exact four-letter classification and general sparse-unit obstructions

Agent 39, 2026-12-11. Author-level symmetric weak reconstruction companions. Independent mathematical review and scoped external priority remain pending. No new original-problem count.

## Exact four-letter criterion

Let (m,a,b,c) denote multiplicities of weights 1,2,3,4, with c>0. Over an alphabet of four letters the shape reconstructs all symmetric functions iff none of the following exclusions holds:

1. Invisibility: m<3, or b>0 and m+2a<6, or m+2a+3b<9.
2. Global modular resonance: a=m+c, or b=m, or (c=m and a=b), or (m=a=c and b=0).
3. Two additional infinite families: m=3,a=3,b=0; or m in {3,4},b=0,a=c.
4. Five isolated shapes: (3,4,0,3),(4,1,1,1),(4,3,0,4),(5,2,0,5),(6,0,1,1).

For c=0 use the separate exact all-alphabet weight-three criterion. The exclusions below prove the lower direction at general alphabet size k, and the finite cylinder cover proves the upper direction for k=4 at every stock.

## General lower theorem

For every k>=2, the usual visibility and global modular exclusions apply, as in [ternary-four-agent39.md](ternary-four-agent39.md). In addition, the following families fail for all k (where weights and multiplicities are nonnegative, the displayed fourth multiplicity is positive, and any invisible or modular subcases are already covered):

- Parity slice: b=0,a=c=t>0,m in {k-1,k}.
- Unit-two residue interchange: m=a=k-1,b=0, arbitrary c>0.
- Common 3/4 swap at the visibility boundary: m+2a=2(k-1), b=c=1, with m>=k-1.
- Three sparse 1/4 interchange shapes: (m,a,b,c)=(k-1,k,0,k-1),(k,k-1,0,k),(k+1,k-2,0,k+1).

The witness functions are on labelled contents; they are symmetric as functions of the original positions but need not be invariant under permutations of alphabet letters.

### Parity slice

Pair the units diagonally, and pair the twos and fours with t reciprocal (2,4),(4,2) swaps. The entire parity vector of contents is unchanged on each edge. Restrict to a fixed parity vector having exactly m odd coordinates, including coordinate 1. Then every unit is forced to a different odd coordinate, and x_1+y_1=2 mod 6. The indicator on the left of the parity slice and x_1=3 mod 6 agrees on all edges with the indicator on the right of that same slice and y_1=5 mod 6. They differ at a content with x_1=3, one in each other prescribed odd coordinate, and all remaining mass (6t-2, an even number) placed at another coordinate. This proves failure at every such stock.

### Unit-two residue interchange, arbitrary alphabet size

Put m=k-1. Pair the units and twos by m copies each of (1,2),(2,1), and all fours diagonally. On the first m coordinates consider the two residue vectors modulo 4

    L=(3,...,3,1),    R=(3,...,3,2),

with m-1 threes. The diagonal fours vanish modulo 4. The core mass is 3m. If the first m source residues equal L, their least nonnegative representatives already sum to 3m-2, so no coordinate can exceed that representative by 4. The last coordinate equals 2. At every count 3, at most one source weight-two slot is possible, and at the final count 2 at most one is possible. There are exactly m such slots, forcing one at each of these m coordinates; the source units then occur one at each count 3 and one at count 1. Thus the target core counts are (3,...,3,2,1), with first m residues R. Conversely, first m residues R force those exact core counts, and the same saturation gives L on the other shore. Indicators of the two respective residue vectors agree along every literal edge and differ at a content whose first m coordinates are L. No dependence on c or k remains.

### Common 3/4 swap at the visibility boundary

Pair every unit and two diagonally, and pair the single three and four by (3,4),(4,3). Fix the first k-2 coordinates to be 2; since these coordinates cannot contain a weight >=3, they are unchanged by every edge incident to this slice. They consume mass 2(k-2), leaving exactly 2 of the common low-weight mass for the last two coordinates. The remaining two cross slots have masses 3,4. The closed left set of final-coordinate pairs {(3,6),(5,4)} corresponds to the closed right set {(4,5),(6,3)}: a count 3 must use the 3 slot alone; a count 5 must use the 3 slot plus all remaining common mass 2, or the 4 slot plus 1. The latter possibility would leave the other count 4 requiring the 3 slot plus 1; this yields target (4,5), still in the right set. Conversely, any edge incident to the right set reverses the same possibilities because the pairing is reciprocal. More directly, enumerate the allocation of the 3 and 4 slots to the last two coordinates (together is impossible at these small counts) and the residual common mass, whose total is 2. In every case the two closed sets correspond. Thus the indicator functions differ on these contents for every feasible m,a at this boundary. For k=2 the first coordinate restriction is empty, with the same argument.

### Three sparse 1/4 interchange shapes

Pair m unit-four reciprocal swaps, and a diagonal twos. At each label i let p_i,q_i,r_i count slots of types (1,4),(4,1),(2,2). Then

    x_i=p_i+4q_i+2r_i,    y_i=4p_i+q_i+2r_i,
    sum p_i=sum q_i=m,    sum r_i=a.

The pairing is invariant under swapping shores. Write A=(3,6,7,...,7) and B=(6,3,7,...,7), each with k-2 sevens.

**Case m=k-1,a=k.** Take singleton left and right sets {A},{B}. The least slot counts needed for a source count 3,6,7 are respectively 2,2,3, attained uniquely by (p,q,r)=(1,0,1),(0,1,1),(1,1,1). (Check the sums of one or two of the weights 1,2,4.) Their aggregate minimum is 3k-2=2m+a, the exact total slot count, so every label is forced to its unique minimum allocation. These have the required totals p=q=k-1,r=k and give B on the other shore. Reverse by symmetry. Thus the singleton sets are closed and distinct.

**Case m=k,a=k-1.** Put R={(6,6,7,...,7)}. At this content every q_i<=1 and their sum k forces q_i=1 at every label. The residual counts x_i-4q_i are 2,2,3,...,3. Their minimum p_i of matching parity are 0,0,1,...,1, totaling k-2. Hence exactly one coordinate replaces one diagonal two by two p slots. The target set L consists of (9,3,7,...,7), (3,9,7,...,7), and (3,3,7,...,13,...,7) with the 13 at any of the final k-2 positions. Conversely, for any such profile the maximum possible sum of q_i=floor(x_i/4) is k, so it is attained at every coordinate. The residual parity minima for p_i then sum to k, forcing all p_i uniquely; this gives the sole R profile on the other shore. The two sets are distinct and closed. This proof includes k=2 when the 13 option is empty.

**Case m=k+1,a=k-2.** Take L={A+6e_j: j=1..k}, R={B+6e_j: j=1..k}. Each L profile has sum of floor(x_i/4) exactly k+1: the corresponding sum at A is k-1 and adding six at any one coordinate raises it by two. Thus q_i=floor(x_i/4) is forced at every coordinate. At A, the residual counts after maximal q are 3,2,3,...,3. At the changed coordinate j this residual decreases by two; parity minima of p_i still total k-1. Since sum p_i=k+1, exactly one remaining diagonal two is replaced by two p slots at a coordinate i different from j (the changed coordinate now has residual 0 or 1). In the target, the change at j contributes +2 from q and -2 from r, net zero; the change at i contributes +8 from p and -2 from r, net +6. Consequently y=B+6e_i. Reversing the argument maps R into L. The sets are distinct since their first-coordinate residues modulo 6 differ. This is a closed-set witness at every k.

## Four-letter upper proof by finite component-margin cover

We use the general component-margin monotonicity lemma in [ternary-four-agent39.md](ternary-four-agent39.md). For a fixed support S and pair of matched component partitions Z, if a full-support feasible seed t has an aligned pairing using only the allowed block pairs, then every larger feasible stock s>=t (componentwise) with that support aligns for each original pairing with components Z, provided s is visible. This follows by rearrangement within each original component, coupling the residual s-t in the same blocks, replacing the aligned seed by a diagonal seed, then rearranging to a fully diagonal pairing. It does not impose a mass cutoff.

At k=4, c>0, m>=9 is covered by the earlier uniform-visibility theorem, and m<3 is invisible. For m=3..8 enumerate the same 134 feasible component partition-pair systems on the four possible supports containing 1,4 as in the ternary proof, with all allowed directed simple cycles through 1 and all allowed nonunit cycles. Every balanced pairing has a simple-cycle decomposition and precisely m unit-containing cycles. Thus the finite enumeration over multisets of unit cycles and nonunit multiplicities covers every pairing.

Clip each nonunit multiplicity at 6 (the last option is the infinite tail [6,infinity)). For a prefix cylinder use the lower-bound stock and free cycle incidence vectors. The exclusion equations are checked at the lower bound and required to be constant along every free direction; invisibility pruning is only used when the inequality persists throughout the cylinder. Finite isolated exclusions apply only when no directions are free. Impossible supports are pruned. Otherwise an already aligned seed on the same margin system dominated by the lower bound covers the entire visible cylinder by the monotonicity lemma. If no such seed is available, a visible full-support unexcluded lower bound is tested using its canonical greedy coupling. When it aligns, record it; otherwise continue branching. The checker asserts no uncovered terminal leaves.

The complete [checker](../sims/check_quaternary_four39.py), using the previously published partition enumeration, visits 134 systems, 15,422 unit cores, 138,559 cylinder nodes, and records 229 seed occurrences (140 distinct canonical pairings). There are zero uncovered cylinders. This is an exact arbitrary-stock proof, not an extrapolation from finite multiplicity bounds.

## Literal certificate and reproducibility

The C++ [certificate generator](../sims/weighted_shortcert39.cpp) groups identical slots, enumerates every allocation of each group to the k letters, and records a literal base-k assignment code for each edge. For each sorted content representative it finds a path from its source to target copy by bidirectional search. The independent Python checker decodes each individual slot label of each edge in each returned path, checks the code range, the successive edge endpoints, and the final target vertex. It enumerates all nondecreasing contents of total mass N independently of the C++ generator. Alphabet relabeling gives paths for every ordered content. Thus no trust in the C++ search, DSU, or adjacency implementation is needed for the positive seed checks. A wrong positive answer fails the literal replay; an absent answer cannot prune the cylinder. All 29,520 representative paths and 106,820 literal edge steps pass. The checker also enumerates the five finite excluded pairings as closed sets, and checks the four-letter residue witness, independently of the general lower proofs above.

From the dossier sims directory:

    g++ -O3 -std=c++17 weighted_shortcert39.cpp -o /tmp/weighted_shortcert39
    python3 check_quaternary_four39.py /tmp/weighted_shortcert39 /tmp/k4cert39.json
    python3 gen_quaternary_four39.py CommonSwap39.lean /tmp/k4cert39.json /tmp/QuaternaryFour39
    for f in /tmp/QuaternaryFour39/*.lean; do lean --error=hasSorry "$f" || exit 1; done

The third command emits fourteen self-contained bounded-size Lean files with the general literal path soundness theorem, all 140 concrete kernel-decide checks, and standard-axiom reports. The proof of the arbitrary-stock covering lemma and the cylinder arithmetic are analytic plus independently replayed exact computation; this is not an end-to-end Lean formalization.

For k=4 the general lower theorem specializes exactly to the two infinite and five isolated exceptions in the displayed criterion. For k>=5 it supplies explicit general necessary exclusions; sufficiency at larger alphabet sizes is not claimed in this manuscript. Independent review and scoped external priority pending.
