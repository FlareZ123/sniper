# Four-coordinate box liveness and irreducible hubbed four-terminal tiles

Agent 24, 2026-12-11, Issue #4584. Author-level companion to the already internally verified original Javaheri P7.2; no additional original-problem count. Independent review and scoped external priority are pending.

## 1. New theorems and scope

Use the FCR, finite-cut, S_F, interface, and FIFO terminology of [the preceding minor-free and collar theorem](minor-free-rail-collars-agent24.md) and [A31's rectangular strip theorem](rectangular-four-terminal-liveness-agent31.md). Assume the whole strip graph is connected. An interface is a pair of vertices; consecutive finite tiles meet in exactly the indicated interface; interfaces are disjoint; nonconsecutive pieces are disjoint. Demands are finite nonnegative integers, not uniformly bounded. A finite cut means finite edge support.

**Theorem A (box-profile liveness).** Suppose every tile after a finite initial segment admits the following relaxed local profile description. In a cut multiset let x,y denote the left/right pair-splitting counts, t the through count (splits both), d the death count (splits only left), b the birth count (splits only right), and u the union count (splits at least one). Thus

    x=t+d,   y=t+b,   u=t+d+b.

Each of the six coordinates is restricted to its own integer parity interval; coordinate parities agree across shared interfaces. All actual profiles satisfy the six intervals, and each relaxed feasible profile has an actual local representation with the SAME x,y and at least its d. The globally viable interface counts are finite-valued at each fixed position (as is automatic for connected finite tiles). Connected tiles occur cofinally, or more generally every label active at infinitely many interfaces has infinite edge support. Then S_F(v) iff v admits an exact finite-cut representation.

In particular this applies to arbitrary chains of weighted W4 wheels with opposite rim vertices paired as the left/right interfaces: four terminals a,b,c,d, one private hub o, all four hub spokes and all four cross edges ac,ad,bc,bd. The proof of the local relaxation below is exact at maximum death, despite a genuine hole at a smaller death value. This wheel chain is an abstract cut theorem and is NOT asserted planar: simultaneous virtual interface completion gives K5.

**Theorem B (planar paired-triangle rails).** Let a tile consist of two weighted triangles aoc and bod meeting at a common hub o, with disjoint external interface pairs ab,cd. Then its exact state/death formula is precisely the lower-sum / absolute-difference formula of A31's chase. Arbitrary mixtures of such connected tiles, K5-minor-free K4 completions, tree-network tiles and the previous two-rail pieces with cofinally connected tiles satisfy S_F iff finite cuts. Paired-triangle tiles allow both virtual interface edges simultaneously in a planar embedding, but their K4 terminal completion is K5. Theorem B therefore reaches genuinely new planar strip classes, without asserting an arbitrary plane-dual correspondence. The previous explicit symmetric finite circuit/bond duality hypothesis still applies for transfer to primal finite-circuit covers.

We give an infinite proof for the new box class, followed by exact finite cone proofs and strict examples.

## 2. General rounded midpoint lemma

A relaxed run consists of all six local counts and consistent successive x,y states. Fix the initial state, when necessary, by selecting a feasible finite prefix; finite bounds on states imply finite bounds on all coordinates (since t,d,b are nonnegative and x=t+d,y=t+b). For two feasible runs P,Q, normalize each coordinate by subtracting its fixed parity bit and dividing by two. The three count identities then hold with fixed integral additive constants. Take coordinatewise averages, each integral or half-integral. We will round to a feasible run R with

    D_n(R) >= (D_n(P)+D_n(Q))/2 - 1    for every n,       (1)

where D_n sums the original, NOT normalized, death counts over tiles i<n. Every rounding coordinate is a nearest integer in the normalized parity interval, so its interval bounds are preserved. It remains to reconcile the additive identities and control the aggregate loss.

Write a rounding error as twice the normalized error (thus also the original-count error). It is 0 for integral means and +/-1 for half-integral means. For each half-integral state choose a sign s_i. The following eight cases give errors (e_t,e_d,e_b), with e_x=e_t+e_d, e_y=e_t+e_b, and e_u=e_t+e_d+e_b. In the first column 1 means the mean is half-integral.

    (half t,d,b)       (e_t,e_d,e_b)
    000                (0,0,0)
    100                (e_x,0,0), require e_y=e_x
    010                (0,e_x,0)
    001                (0,0,e_y)
    110                (e_y,-e_y,0)
    101                (e_x,0,-e_x)
    011                (0,e_x,e_y), require e_y=-e_x
    111                (-1,1,1)

Each derived error has the required parity and magnitude. The only inter-state constraints are the indicated same/opposite signs on adjacent half-integral states. Along any maximal consecutive block of half-states the signs propagate from one free starting sign. On its interior edges the death error is exactly (s_i-s_(i+1))/2, including both the same-sign and opposite-sign cases.

For a finite block L..R, the entering edge (if any) contributes either 0 or -s_L; write -a*s_L for it, with a=0 or1. The leaving edge contributes b*s_R, b=0 or1. The total error of the completed block, including its boundary edges, is

    (s_L-s_R)/2 - a*s_L + b*s_R.

Flipping all signs negates this number, so choose the orientation with nonnegative total. Every partial block error, up to the edge preceding a state j in that block, is (s_L-s_j)/2-a*s_L, at least -1. For an infinite block choose either orientation; all finite prefixes retain the same lower bound. Edges between integral states have nonnegative death error (0 or +1). A prefix therefore contains completed blocks with nonnegative error, possibly one incomplete block of error at least -1, and nonnegative integral-state edges. This proves (1). Notice that the loss is at most ONE original death per whole prefix, not one per tile. The eight cases, telescoping identity, partial bound and sign selection are kernel checked in WheelBox24.lean.

## 3. Infinite selection for the box class

For any feasible run, gluing its actual local realizations with maximal deaths is legitimate: match labels splitting a shared pair by a bijection, orient consistently on that pair, assign fresh names to births and to local occurrences, and extend a label constantly beyond both ends of its active interval. The local profile assumption gives at least the relaxed death total while retaining all states. FIFO kills all active labels if cumulative deaths diverge, or if the states are eventually zero. Each such label then has finite edge support; the converse follows from cofinal connectedness and the same interval bookkeeping (see the earlier minor-free/collar proof). In particular we need only construct a relaxed run with one of these two liveness properties.

### 3.1 Unbounded achievable prefix deaths

If sup over all relaxed runs and n of D_n is infinite, choose runs f_k and n_k with D_(n_k)(f_k)>=2^(k+1)(k+3). Using (1), nest midpoints of f_0,f_1,...,f_(j-1) around any feasible seed. Each rounding is a full feasible run. For each k<j, nonnegativity of the other run and the geometric sum of rounding losses give

    D_(n_k)(g_j) >= 2^(-k-1) D_(n_k)(f_k) - 2 >= k+1.

By diagonal extraction in the finite coordinate ranges, take a subsequence eventually agreeing on every fixed finite prefix. The limit is feasible, and preserves each of these prefix bounds. Hence it is live. This is the same nested-selection principle as A31's anchor proof, now with the new half-block rounding instead of rounding every state upward (which would fail an upper-sum constraint).

### 3.2 Safe targets and a bounded reference

Assume instead a finite uniform bound M on all prefix death totals of all relaxed runs. Same-origin safe saturation gives, for every N, a feasible actual target run q with enough future deaths to clear q_j for each j<=N. Indeed saturate the finite union of connecting paths for the first N interfaces. Combine global FCR representations of the two summands; residual labels cannot split a saturated path's endpoints. The finite-support summand's labels all die eventually. Thus sum of deaths after j is at least q_j. This uses full FCR on finite subgraphs, which gives global cuts by the finitely branching exhaustion argument, not merely independent tile feasibility. In particular q_j<=M for j<=N.

A cofinal sequence of targets, and a diagonal subsequence, give a bounded relaxed run (all states <=M). If fixing a finite initial prefix, use a cofinal subsequence with the same finite initial profile before taking this limit and restricting the run family. Since deaths are nonnegative integers and have total <=M, they eventually vanish. States are then nondecreasing by x_next=x+b-d, so a bounded run eventually has a constant state c and b=d=0. Among all relaxed feasible runs with eventually constant states choose one with minimum eventual value c, and call it P. If c=0 we are done.

Suppose c>0. Beyond some N0, P has x=y=t=u=c and d=b=0. Further increase N0 so no tail tile admits a positive relaxed death with x=y=c: otherwise one could independently use these local positive-death transitions on P at infinitely many positions, contradicting M. This reference argument uses all relaxed feasible profiles, not an unjustified assertion that every nonmaximal profile is an actual cut multiset.

### 3.3 Splitting deviations into extra strands and holes

On this tail, the state, through and union parities all equal c mod 2, and death/birth parities are zero. Translate an arbitrary feasible tail profile to normalized deviations

    r=(x-c)/2, s=(y-c)/2, T=(t-c)/2,
    D=d/2, B=b/2, U=(u-c)/2.

All six coordinate intervals now contain zero. D,B>=0, r=T+D, s=T+B, U=T+D+B. Put

    r+ = max(r,0), s+ = max(s,0), T+ = max(T,0),
    D+ = r+-T+, B+ = s+-T+, U+ = r++s+-T+;

and define r-,s-,T- with min instead of max, and D-,B-,U- by the corresponding identities. The two profiles sum coordinatewise to the original. In particular D+,D-,B+,B- are nonnegative and sum pairwise to D,B. Every coordinate of each profile belongs to the closed segment joining zero and its original value: for r,s,T this is immediate; for D,B use monotonicity of max/min; for U note U>=max(r,s), and distinguish both r,s nonnegative, one nonnegative, or both negative. In all cases 0<=U+<=max(U,0), hence U-=U-U+ has the claimed segment property. This is also the Lean lemma clipping. Thus each clipped tail is feasible, with a full initial prefix chosen from P or the old run (its state at the splice is respectively the max or min of two existing states, hence one of them).

The positive profile consists of genuine extra strands: T+ through, D+ deaths, B+ births, U+ union, all nonnegative. It decomposes by arbitrary matching of the unit labels into consecutive active intervals.

For the negative profile, U- cannot be positive. Indeed r-,s-<=0 and U->0 imply T-<=-1 and D-,B-,U->=1. Since the coordinate intervals contain zero, the normalized row T=-1,D=B=1,U=1 with r=s=0 would then satisfy all bounds. This is a forbidden positive stationary death at c. Therefore define the nonnegative hole counts

    through = -U-, death = B-, birth = D-, union = -T-.

Their left/right states are -r-,-s-, respectively. All four are nonnegative, satisfy the same three count identities, and the hole state is at most floor(c/2) because the corresponding actual state c+2r- is nonnegative. The bounds for these hole coordinates are intervals containing zero, reversing signs on T,U. Thus the negative profile decomposes into genuine hole strands. A hole birth counts as an actual death of two labels; a hole death as an actual birth. These identities and the forbidden-turnover implication are kernel checked.

Each single extra or hole strand can be isolated, with reference state everywhere outside its interval: its 0/1 local counts are no greater than the corresponding profile's nonnegative unit counts, so it satisfies the interval bounds containing zero; its relative state is 0,+1 or 0,-1 as appropriate, within the original state intervals. If it is born after N0 and dies finitely later, its isolation gives a feasible finite excursion from P back to P, with two actual deaths (at the end for an extra, at the beginning for a hole).

### 3.4 No delayed escape trap under bounded total deaths

There is N1>=N0 such that no finite extra or hole excursion can be born at any tile i>=N1. Otherwise select successively disjoint such intervals ever further along the reference, and splice their isolated feasible rows into P. This yields a single relaxed run with infinitely many deaths, contradicting the bound M. This argument concerns *any* possible tail profile, not only the chosen reference.

For any full feasible run q, clip its tail at N1. The negative clipped run has states bounded by c, hence is eventually constant by M and conservation. Minimality of c forces its eventual value to be c itself. Consequently every hole dies eventually. By the no-excursion statement, no new hole can be born on this tail, so D-=0 there and the hole states are nonincreasing.

There is some j>=N1 at which ALL feasible runs have zero holes (state >=c). Otherwise choose a run with a hole at each arbitrarily late j and take its negative clipped tail with a suitable feasible prefix. Nonincreasing hole states then give state <=c-2 at every position N1 through j. Diagonal extraction produces a feasible run with all tail states <=c-2, bounded and therefore eventually constant at a value below c. This contradicts the choice of c.

At this j choose a safe target q with sum of its future deaths >=q_j. There are no negative-profile deaths. Each positive-profile extra dying after j must already be active at j, since a strand born at or after j and then dying would be a forbidden finite excursion. Thus the number of positive-profile unit deaths after j is at most r_j+=(q_j-c)/2. Hence actual future deaths are at most q_j-c<q_j, contradiction. We conclude c=0. This completes Theorem A. Necessity of safe saturation for a finite-cut cover follows by selecting the finitely many indexed cuts meeting a finite edge set.

The proof is valid for unbounded coordinate ranges across positions; only the individual finite bounds and the dichotomy on achievable total deaths are used. It is not a uniform finite-repair lemma.

## 4. Exact local box for a weighted wheel

Orient each cut at the hub o with bit zero. For i in {a,b,c,d}, let p_i be the fixed spoke demand (the number of labels with bit i=1); let q_ij count labels with both bits 1. Thus q_ij=(p_i+p_j-v_ij)/2 for a fixed cross edge, and q_ab=(P-x)/2, q_cd=(R-y)/2 where P=p_a+p_b, R=p_c+p_d. The needed integrality of fixed q follows from FCR on the triangles. For each pair require 0<=q_ij<=min(p_i,p_j); these are exactly unary x and y intervals |p_a-p_b|<=x<=P, |p_c-p_d|<=y<=R and their parity conditions.

Abbreviate the four fixed cross moments A=q_ac, B=q_ad, C=q_bc, E=q_bd, and put

    Q=A+B+C+E, I=A-B-C+E, J=A-B+C-E, K=A+B-C-E,
    e=p_a-p_b, f=p_c-p_d,
    H=max(e+f-I, e-f+I, -e+f+I, -e-f-I).

Then the relaxed feasible profiles are EXACTLY the six parity intervals (x,y as above, and)

    |I|       <= t <= min(Q,2P-Q,2R-Q),
    |e-K|     <= d <= P-|J|,
    |f-J|     <= b <= R-|K|,
    H         <= u <= P+R-Q,

with the three count identities. The respective parities of t,d,b,u are Q, P+Q, R+Q, P+R+Q modulo two. In particular at every feasible pair the relaxed optimal deaths equal

    min(x-|I|, x-y+R-|K|, P+R-Q-y, P-|J|).                 (2)

The lower bound on d is the maximum of x-min(Q,2P-Q,2R-Q), x-y+|f-J|, H-y, |e-K|. Thus pair projection is octagonal: unary intervals and upper/lower bounds on x+y and x-y. It need not have the old simple lower-sum/difference shape or its tight-reset law.

Here is a finite exact cone certificate establishing both the intervals and their optimal integral attainability for arbitrary demands, not just small weights. The 15 nonempty cut masks m=1,...,15 have four bits (a,b,c,d); all-zero is irrelevant. Consider their vectors of four first moments, six second moments (pair lexicographic order), and

    Z = (d - x + Q)/2.

On a mask, Z is 0 for one or two set bits, 1 for three, 2 for four. It is integral for any actual profile, because the parity of the number splitting both pairs equals Q mod 2. Conversely the stated parity restrictions make Z integral.

The 11-by-15 column matrix V has rank 11: the singleton, doubleton and mask-7 columns give a unimodular basis. If T_i are the multiplicities of exact triples missing i and R0 the all-four multiplicity, then

    Z = sum_i T_i + 2 R0,
    n_{i}=p_i-sum_{j!=i}q_ij+Z-T_i,
    n_{ij}=q_ij-T_k-T_l-R0   (complement k,l).

Together with n_{triple missing i}=T_i and n_all=R0 these formulas give the entire fiber, parameterized by T_a,T_b,T_c,R0 with T_d=Z-2R0-T_a-T_b-T_c. In particular the 15-by-4 integer kernel matrix is the derivative of these formulas, as explicitly generated by [wheel_exact.py](../sims/wheel_exact.py).

For the cone description, a nonnegative vector of 15 slacks of a dual functional is exactly a nonnegative vector annihilating the four columns of this kernel. Its extreme rays have support of size at most five and nullity one on their support: if the nullity were greater than one, a sufficiently small independent perturbation supported there decomposes the ray into two nonproportional nonnegative kernel vectors. The signed maximal minors recover the unique positive dependence on each such support. Enumerating all supports of sizes 1 through 5, and taking a nonzero (size-1)-minor, yields precisely 36 primitive facet normals (18 independent of d, 11 lower and 7 upper). The full cone is determined by these normals by ordinary finite-dimensional polyhedral duality. The exact integer script enumerates the supports, checks the signed cofactors against all four kernel columns, pulls each slack back through the fixed unimodular basis and checks every one of its 15 values. It prints all normals in (p,q,d) coordinates. The 18 zero-d rows are the pair-moment bounds; collecting the remaining 18 rows into the four intervals above gives the displayed formula. No floating-point solver or external Hilbert-basis result is used.

For optimal integrality, all 1365 choices of eleven columns have absolute determinants 0,1,2, in counts 669,672,24. This is checked by exact Bareiss elimination, also by the complementary 4-by-4 minors of the explicit kernel; the latter count and fractional-pattern certificate are checked by Lean kernel reduction. Any real nonnegative representation can be chosen with linearly independent support (eliminate a linear dependence until one coefficient vanishes), then extend its support to a basis using zero coefficients. For integer (p,q,Z), the unimodular case is already integral. In the index-two case fractional coefficients are halves; the only nonzero fractional patterns on such a basis are

    odd masks by cardinality:  1,2,4,7,8,11,13,14  (8 bases),
    even masks by cardinality: 3,5,6,9,10,12,15   (16 bases).

After subtracting all integer parts, both patterns have p_i=2 and q_ij=1. The first has Z=2, the second Z=1. In either case replace the residual half-mask combination by the five actual masks 1,2,4,8,15. These retain all ten moments and have Z=2. Thus the replacement does not decrease deaths. In the second case it strictly increases d by two, so cannot occur at a real optimum.

At an integral pair x,y of the required parities, the minimum in (2) is integral and has parity P+Q (all its four terms do). If the relaxed box is nonempty at this pair, that maximum is real feasible by the cone description, hence has integer Z. The basis argument produces actual cut multiplicities attaining the maximum. This proves precisely the local hypothesis of Theorem A. The relaxed box should NOT be mistaken for exact membership at all deaths: (p_i=2, all q_ij=1, d=0) is a real feasible lattice point from half the even masks but has no integral representation. Indeed its two pair states are x=y=2 and d=0 means every label splits both or neither, so the four terminal bits have even parity; the six doubletons must each have multiplicity 1 minus the all-four multiplicity, while a first moment would then be 3 minus twice that multiplicity, never 2 for integral multiplicity. Maximum-death realizability, not arbitrary-profile extension, is the crucial distinction.

## 5. Exact paired-triangle local profile (planar)

Keep the spokes, but only the two cross edges ac and bd. The other cross moments are not fixed. Write k1=v_ac=p_a+p_c-2q_ac, k2=v_bd=p_b+p_d-2q_bd, k=k1+k2, l=|k1-k2|. Then the local feasible pairs are precisely

    |p_a-p_b| <= x <= P,  |p_c-p_d| <= y <= R,
    x = P (mod 2), y = R (mod 2),
    x+y >= l, |x-y| <= k.

At every feasible pair the maximum death is

    d_max(x,y) = min(x,(x-y+k)/2).                         (3)

For completeness, use the same 15 masks and the 9-dimensional matrix with coordinates (p_a,p_b,p_c,p_d,q_ab,q_ac,q_bd,q_cd,d). Its cone has exactly 18 facets: the twelve pair-moment bounds, and

    max(0,x-y,(x-y+l)/2) <= d <= min(x,(x-y+k)/2).

The finite certificate [tri_rail_cert.py](../sims/tri_rail_cert.py) enumerates all eight-column choices, takes their signed 8-by-8 cofactors, keeps nonzero supporting functionals, and checks the exact lower/upper row sets. Completeness follows because a facet of a full-dimensional finitely generated cone contains eight independent generating rays. Its 5005 nine-column bases have determinants 0,1,2, with counts 2475,2520,10. At determinant two there is one nonzero binary kernel pattern per basis; the script enumerates all 2^9 subsets. The ten distinct fractional residuals are listed by the replay, each with a literal integral mask replacement of the same eight moments and no smaller death. This is an exhaustive constant-size certificate, independent of weights. The same independent-support argument proves that the upper bound, which is integral by parity, is attained integrally. Comparing lower and upper yields exactly the displayed state relation since l<=k. This is not a heuristic fit.

The formula (3) and state relation give all four exact local laws of [A31's K4 chase](k4-planar-strip-chase-agent31.md), including tight lower-sum reset when l>0 and the two tight-difference identities. Hence the previous minor-free/collar theorem applies verbatim with paired-triangle tiles added to its allowed classes. No wheel midpoint claim is needed for mixing these planar tiles with those classes. This proves Theorem B.

## 6. Strict examples and failed earlier laws

**Irreducible wheel.** Choose spoke demands (1,2,1,2) and cross demands (ac,ad,bc,bd)=(2,1,3,2). All positive. The box formula gives exactly (x,y,d_max)=(1,1,1),(1,3,1),(3,3,1). A constant chain has no rectangular aggregate block: each block permits both diagonal endpoint pairs and the increase, but never 3 to1. Both constant states live by FIFO. W4 is 3-connected, so has no nontrivial refinement at an internal two-vertex separator; its external completion is K5. For a different unbounded-demand wheel family, take spokes (M+1,M+1,M+2,M+2) and all cross demands 1, with arbitrary natural M. Its state relation is exactly the even pairs with x+y<=2, namely (0,0),(0,2),(2,0), so an essential upper-sum condition exists and the earlier simple chase assumptions do not automatically hold. We do not claim these W4 strips have planar primal realizations.

**Planar irreducible hub-pair family, nonperiodic with no rectangular finite blocks.** In tile i take two triangles aoc,bod with all four spokes M_i=5+2i and both cross edges of demand 2. Formula (3) says x,y even from 0 to 2M_i with |x-y|<=4, and d_max=min(x,(x-y+4)/2). Every tile has simultaneous planar virtual interface completion (K5 minus two edges); the edge-sum construction glues finite chains planarly, and a strip embedding is obtained by successive disk attachments at the boundary pair. Each external K4 completion nevertheless contains K5. The two triangle blocks meeting at the hub cannot form a skeleton tree of two-terminal gadgets: if contained in one gadget they contain four skeleton terminals; if in different gadgets their common hub would be a third skeleton vertex in either block. There is only one internal vertex, so no new disjoint two-vertex interface can refine this tile in the earlier collar model.

For any finite contiguous block of L>=1 tiles starting at i, its left marginal contains 0 (all-zero states) and its right marginal contains 2+4L (start at 2 and increase 4 each step). The latter fits the growing upper bounds since 2+4(j+1)<=2M_(i+j). But (0,2+4L) violates the summed difference cap 4L. Hence no finite aggregate block is rectangular. Constant state 2 and constant state 4 have positive deaths at every tile, so both give exact finite-cut covers. All demands are positive and some diverge; this is a genuinely variable-profile planar class beyond the previously proved tree-network, cofinal-rectangle, planar/minor-free K4-completion and disjoint-collar hypotheses.

## 7. Evidence, limitations, and next direction

- [WheelBox24.lean](../sims/WheelBox24.lean), exact Git blob e4d968ad16988d4ab62be930a880356cebca2f69, Lean 4.36.0-rc2 with -DwarningAsError=true: thirteen printed declarations PASS, standard axioms only. Eight-case local rounding, block-prefix error and sign-choice, signed clipping, forbidden turnover, hole identity, safe-clear contradiction, all 1365 complementary determinant counts, and all half-patterns of determinant-two minors.
- [wheel_exact.py](../sims/wheel_exact.py), exact blob 33ec65ab67ed34dfdb1fc20616e2d22d4e662dc8; [tri_rail_cert.py](../sims/tri_rail_cert.py), exact blob b512d6cdbde7fb1747ef3ea325f2265bee2bb9fd. Both replay successfully using Python standard library only. Exact dual cone enumeration and basis enumeration, not bounded demand testing. The cone duality, linear independence, full infinite selection, graph bridges and paired-triangle certificate are mathematical/computational proofs, not claimed end-to-end kernel formalization. Lean checks the new critical local identities and wheel determinant/fractional-pattern table.
- The missing-one-cross-edge fan (four spokes plus three cross edges) is a further planar irreducible K5-augmentation class. Its projected cone has additional constraints beyond this four-coordinate box and its death parity is not fixed by the observed edges. Neither the old chase nor the above box proof has been shown to apply to it. General unrestricted unbounded safe saturation remains open.
