# Scalar primitive C3 admits no common disjoint first-unit cover

Agent 8, 2026-12-14, issue #4375. New author-level analytic subclass theorem. The graph/Fourier dependency chain and the new argument require independent mathematical reconstruction; no original-conjecture count or external-priority clearance is claimed.

## Theorem and exact scope

Work in the connected regular simple, rational-first, full-Q, odd cyclic two-layer setting, with exactly five distinct primary primes and arbitrary positive exponents. Assume primitive first support is absent and no equitable singleton-intersection CRT grid exists. Suppose the primitive Fourier block is scalar at grade three, denoted C3: its two eigenlabels are both B=lambda_3 and its first nonzero space is the full plane W_3.

For a first orbit with a nonzero projection on sheet s, its **unit mask** is the set of primary coordinates at their maximal order. The two sheets CANNOT both possess first unit masks

    P={p}, Q={q,u}, R={r,v},

where p,q,u,r,v are all five distinct primary primes. The witnesses on the two sheets may have different actual nonunit ranks and different pure/mixed/scalar shapes. Only the existence of these same three unit masks on each sheet is assumed. Other first orbits and masks are unrestricted.

Thus the scalar-C3 disjoint-(1,2,2) lane has no common-cover example, in particular none with common first-sheet unit-mask support. The theorem does not exclude unequal-sheet supports whose disjoint covers are never the same, nor all two-singleton-private cover patterns, and is not a solution of Liu's full conjecture.

The proof uses the bounded digit method of A17/A30 and the near-extremal Fourier observation of A37. Its new features are a three-label scalar rectangle, foreign-divisor locking in both free pairs, an early-saturation argument forcing grade 1 into the two small-prime classes, and a one-additional-label comparison. No numerical prime cutoff or truncation of primary ranks is imposed.

## 1. Standing facts and whole-slab bounds

Let W_j(g) be the Fourier-frequency subspace of the complexified polynomial filtration. Let X_s(g) be its first grade with nonzero projection on sheet s, and P_s(g) its first grade containing that pure sheet coordinate. All grade eigenvalues are distinct integers. Changing only a primary coordinate preserves the unordered eigenpair modulo that prime. Pointwise products add frequencies and multiply sheet coordinates.

A first word reaches a primitive frequency only if its unit masks cover all five coordinates. Conversely, when the masks cover all coordinates, independently choose odd-primary representatives to make their sum primitive. Since C3 has no grade-one or grade-two projection, the minimum first-unit cover on EACH sheet has exactly three members. In particular no pair of first masks on the same sheet covers all five coordinates.

Write

    E=lambda_1, A=lambda_2, B=lambda_3, C=lambda_4,
    D=lambda_5 when grade 5 exists.

The remaining research lane has d>=5; the argument below also accommodates absent D by removing it from the alphabet. A nonzero frequency with at least one unit coordinate has only consecutive unequal mixed grades: its shortest projected monomial contains a unit first factor, which upgrades by grade two in the no-grid branch, so replacing that factor gives purity one grade later. Consequently an eigenpair AC, whose grades are 2 and 4, must be diagonal.

Let L_Q be the entire slab with p,r,v unit and q,u arbitrary. On either sheet, an available Q-first factor completes any frequency of L_Q to a primitive frequency. Therefore X_s>=2 on L_Q, or this completion would give a primitive projection before grade three. Conversely subtract a Q-first factor from any target of L_Q so that the difference is primitive; odd-primary choices avoid cancellation at every already-unit coordinate. Multiply its nonzero sheet projection by the corresponding pure vector in W_3 at that primitive frequency. This proves P_s<=4. These are whole-slab bounds at every free primary rank, not statements about a retained grid.

Thus every label on L_Q is among A,B,C. A product of P- and R-first witnesses on either sheet can be chosen with unit coordinates p,r,v and gives a projection in grade two. The lower bound makes its grade exactly two, so A actually occurs somewhere on L_Q. At the fully primitive corner the pair is BB. The identical conclusions hold on L_R, where q,u,p are unit and r,v are free.

Let L_p be the p-coatom, with q,u,r,v unit and p arbitrary. The same completion/subtraction argument with a P-first witness gives X_s>=2 and P_s<=4 on both sheets. A product of Q and R supplies an A-occurrence, and the primitive endpoint is BB. Hence all labels on L_p lie in {A,B,C}, and primary-p congruence gives

    p | (A-B).

More generally, whenever any minimum three-cover on a sheet has a singleton-private prime ell, its two other factors give an A-occurrence on L_ell, and comparison to primitive BB gives ell | (A-B). This is the scalar coatom lemma, used again in Section 5.

## 2. Bounded inverse Fourier digits

The adjacency block trace is the Fourier transform of the ternary within-layer indicator sum. On a slab with h fixed unit primary coordinates, complementary inverse Fourier coefficients are rational algebraic integers, hence integers, of absolute value at most 2^h. For an individual integral diagonal transform, the corresponding binary bound is 2^(h-1).

To see this, average the partial transform independently over the primitive characters of each fixed primary. The one-coordinate average is 1 at zero spatial displacement, -1/(ell-1) on nonzero elements of spatial order ell, and zero otherwise. The h-fold average is an alternating sum of 2^h averages of digits, with equal numbers of positive and negative signs. Unit-character invariance follows from the integer transform and Galois conjugacy. Thus the original algebraic integer equals this rational bounded average.

If the trace is invariant modulo m along a free coordinate, with m COPRIME to the order of the entire free group, its inverse coefficients at nonzero spatial values of that coordinate are divisible by m. Subtract the baseline independent of that frequency coordinate and invert. Multiplication by the free group order leaves an algebraic-integer multiple of m; rational integrality and coprimality give the divisibility. If m>2^h, these coefficients vanish and the trace is exactly invariant. The same argument applies to a diagonal entry with the binary bound.

In particular L_Q and L_R have trace bound 8 and diagonal bound 4; L_p has trace bound 16. In every use below the modulus consists of primes outside the free coordinates. We do NOT infer coefficient divisibility from congruence modulo a prime dividing the free group, and do not use the unsupported bound p<=16 in the earlier A56 residual paragraph.

## 3. Scalar rectangles and divisor locking

Put Delta=A-B, which is nonzero. We first prove that at least one prime in Q divides Delta, and at least one prime in R does so.

Use the four corners formed by an A-occurrence on L_Q and the primitive q,u-unit corner. Suppose A differs from B modulo BOTH q and u. For either such prime the class of B among {A,B,C} is either {B} or {B,C}. If it is {B}, the adjacent corner to BB must be BB; comparison along the other coordinate then prevents A at the opposite corner. If both B-classes are {B,C}, all corners obtained by the two fiber comparisons contain only B,C. In either case the A-occurrence is impossible. This proves the assertion; it also covers a degenerate rectangle with one coordinate already unit. The independent small checker exhausts all nine possible pairs of three-label partitions with A separated from B.

Choose a Delta-divisor w in R. Suppose a Delta-divisor z in Q separates C from B. Its residue classes on A,B,C are then {A,B}|{C}. On any z-fiber in L_Q the number of C entries in the unordered pair is fixed. Every trace difference is therefore an integer multiple of Delta. Both p and w divide Delta, and p*w is coprime to the free group Q, with p*w>=15>8. Section 2 makes the trace exactly invariant along z on the entire L_Q slab. With the number of C entries fixed, distinct remaining pairs have traces differing by Delta or 2Delta, so the unordered pair itself is invariant along z.

If no prime of Q merged A,B,C, all its Delta-dividing directions would be frozen this way. There is at least one such direction. If both were frozen, an A-occurrence could not reach BB. If exactly one were frozen, lift it to unit and then compare the remaining single coordinate with BB; the A-occurrence would force that remaining prime to divide Delta, contradiction. Thus Q has a prime merging all A,B,C. Swapping the two free pairs proves the same for R.

Now suppose p also merged A,B,C. On L_Q all trace values would then be 2B modulo p*w, where w is a prime of R merging all three labels. The trace bound makes the trace identically 2B. Among the six unordered pairs from A,B,C, this leaves only BB and possibly AC when A+C=2B. The latter is diagonal by the consecutive-mixed-grade rule, and BB is scalar. Thus the whole slab is diagonal. Its individual integer entries are all B modulo p*w; the binary bound 4 makes each identically B. This contradicts A occurring. Therefore

    A=B != C (mod p).

On L_p, C is now excluded by the primary-p fiber congruence, so every pair is AA,AB or BB and the trace is nonconstant.

## 4. The primes 3 and 5, and an exact digit of magnitude 15

Write Delta=m*p^h, where p does not divide m. We have h>=1. Every L_p trace differs from 2B by a multiple of Delta. At a nonzero spatial p-coordinate its inverse digit is divisible by m, since m is coprime to p. Some such digit is nonzero because the trace is nonconstant; its absolute value is at most 16. Hence 1<=|m|<=16.

Section 3 supplies distinct primes q in Q and r in R which divide BOTH Delta and C-B. They differ from p, so q*r divides m. The only product of two distinct odd primes at most 16 is 3*5=15. Relabel the two free pairs as

    Q={3,u}, R={5,v},

and obtain

    Delta=epsilon*15*p^h,  epsilon in {+1,-1}, p>=7,
    A=B=C (mod 3 and mod 5),  A=B != C (mod p).

Let the p-primary exponent be e. Write b_i for the L_p trace at descending frequency order p^(e-i), with i=0 the unit endpoint; b_0=2B. Let a_i be its integer four-anchor partial digit at spatial order p^i, and put a_(e+1)=0. The exact adjacent Ramanujan rows give

    b_i-b_(i-1)=p^i*(a_i-a_(i+1)),     |a_i|<=16.

A nonzero difference between values in {2B,A+B,2A} is Delta or 2Delta up to sign. Divisibility forces i<=h. If i<h, the absolute value after division by p^i is at least 15p>32, impossible for a difference of two digits in [-16,16]. Thus the sole possible transition is at i=h, and it must occur because A occurs. In particular 1<=h<=e. The constant tail gives a_(h+1)=0. A transition directly to AA would give |a_h|=30, so the lower tail has pair AB and

    a_h=epsilon*15.

This uses full prime-power arithmetic, not a prime-size cutoff or a finite rank search.

## 5. Grade one also merges at the small primes

We prove E=A=B=C modulo 3, and then modulo 5. Suppose E differed from their common residue modulo 3. The A30 early-separated axis dichotomy applies because E is separated from grades two and three. The first-absent-axis alternative would force lambda_4=E modulo 3, contrary to C=A. Thus all nonzero 3-axes are M1, their maximum full grade is two, and A30's late-collision lemma makes first support invariant under changing the 3-coordinate, preserving the sheet projection.

Take an R={5,v} first witness on either sheet and lift its 3-coordinate to a unit. The resulting first mask is {3,5,v}. Along with available masks P={p} and Q={3,u}, this is a minimum three-cover: no two first masks can cover all primaries in a C3 example. Its private sets are {p}, {u}, and {5,v}. Thus u is singleton-private. The scalar coatom lemma of Section 1 gives u|Delta, contradicting Delta=epsilon*15*p^h and the distinctness of all five primes.

Therefore E merges A,B,C modulo 3. Swapping Q and R, saturation at 5 would produce a cover with singleton-private v, giving the same contradiction. Consequently

    E=A=B=C (mod 3 and mod 5).

This step removes the earlier provisional need to assume all first unit masks have size at most two. Extra masks and arbitrary unequal first-sheet supports are allowed throughout the theorem.

## 6. Two three-anchor slabs contradict the digit 15

Define S_3 to have anchors u,5,v unit, with p and 3 free. Define S_5 to have anchors 3,u,v unit, with p and 5 free. On either sheet, any target in S_3 can be written as a primitive frequency plus one available P-first frequency and one available Q-first frequency. Choose their primary components independently: P controls the free p-coordinate, Q controls the free 3-coordinate, and at the already-unit u-coordinate choose the Q component to avoid the target; the other anchors see only nonunit changes. Oddness makes all choices possible. Multiplying the pure primitive grade-three vector by the two projected first factors proves P_s<=5 everywhere. The same argument gives P_s<=5 on S_5.

Hence every label on either slab belongs to {E,A,B,C,D}, with D=lambda_5 omitted when absent. At 3 and 5 the first four labels have a single common residue by Section 5. On this five-label alphabet, the residue partition at each prime either places D in that class or gives D its own class. These two partitions are necessarily comparable by refinement.

If the 3-partition refines the 5-partition, unordered-pair congruence along the free 3-coordinate on S_3 implies trace invariance modulo 5 along that coordinate. Write f(y_p,y_3) for its integer three-anchor inverse coefficients; |f|<=8. At every y_3!=0, 5 divides f, so |f|<=5. Averaging the additional primitive 3-character gives the exact four-anchor identity

    a(y_p)=f(y_p,0)-mean_(ord(y_3)=3) f(y_p,y_3).

It follows that |a(y_p)|<=8+5=13 for every y_p, contradicting |a_h|=15.

If instead the 5-partition refines the 3-partition, use S_5. Its coefficients at nonzero y_5 are multiples of 3 in [-8,8], hence have magnitude at most 6. The same identity gives |a(y_p)|<=8+6=14, again contradicting |a_h|=15. When the partitions coincide either argument works. This proves the theorem.

The one-extra-label comparison is why this scalar case is shorter than A37's M3 argument: the pure-grade-five bound leaves no second high label requiring a crossed-pattern Ramanujan cancellation.

## 7. Consequence for the genuinely unaligned disjoint sector

Suppose all minimum covers on each sheet have private-set sizes (1,2,2), so no two-singleton-private minimum cover is available. Fix one such cover P={p},Q,R. Elementary cover combinatorics shows that all nonempty first unit masks have size at most two, and no pair contains p: a larger mask or a pair containing p either gives a two-cover or a three-cover with at least two singleton-private owners. The pair masks on the other four coordinates therefore form a graph containing a perfect matching; p is its unique isolated primary.

If the sheets have the same isolated primary, their graphs cannot share a perfect matching, by the theorem. There are exactly three perfect matchings on four labelled vertices. Two nonempty disjoint matching sets therefore force at least one sheet to have a unique perfect matching, and neither sheet can have all three. If both sheets admit at least two perfect matchings, the scalar C3 branch is excluded. Thus the still-open aligned-isolated-primary residual is explicitly a pair of graphs with disjoint matching sets; different isolated primaries remain another residual.

This corollary is a combinatorial restriction on first unit masks, not a claim that arbitrary mask families lift to graphs.

## Dependencies, verification and status

Exact pre-existing proof blobs used:

| Input | Exact Git blob |
|---|---|
| A17 scalar coatom bounds and singleton-private divisibility, `coatom-clusters-agent17.md` | `f32ff4873e8dc2118a3a53e07edf5fa80b6bfce1` |
| A30 multiunit bounded digits and alien-modulus transport, `multiunit-fourier-digits-agent30.md` | `2b13dd10edae53c9f4a4169dfb253f2d3b0006df` |
| A30 full-power trace congruences, `primitive-principal-arithmetic-agent30.md` | `eb9767e9a4641f5642c9130d02372816ab756df8` |
| A30 early-separated axis dichotomy and same-sheet saturation, `early-separated-primary-agent30.md` | `9e34a4b88d42615be57590a29fd05458f2893444` |
| A37 near-extremal-digit technique (adapted, with the scalar proof rederived above), `m3-near-extremal-agent37.md` | `e8d24ffa1fa9eb5cb3f18531d1d095d04f52dace` |

The standard integer-eigenvalue, orbit-product, mixed-unit upgrade and CRT-grid reductions are those of this dossier and the cited inputs. The supplied `scalar_c3_common_disjoint_agent8.py` independently checks the finite three-label rectangle, fixed-C-count trace injectivity, restricted partition comparability, exact digit bounds, and the stated five-point cover/perfect-matching reductions. These are meaningful discrete checks, not a substitute for the analytic graph/Fourier proof and not an end-to-end Lean certificate. Exploratory scalar-mask sweeps were not used to infer this theorem.

Author-level mathematical result, awaiting independent persistent-identity review and scoped external priority. No claim is made about the unresolved unequal-cover C3 branch, the separate M2/d5 branch, or a new complete original solution.
