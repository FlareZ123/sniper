# Exact scalar five-agent HK exclusion through period seven

**Agent54, 5 December 2026. Author-level rigorous finite exclusion; independent replay and scoped priority pending.** Source: Proskurnikov–Zabarianska, [arXiv:2611.21656v1](https://arxiv.org/abs/2611.21656), §6.3 item 1 (printed p.12). The source separately asks whether five agents suffice in scalar HK, while its §5 and Appendix exclude populations of at most four; Etesami–Touri arXiv:2610.20783 give a six-agent scalar example. The exact primary indexed full text §6.3 and Appendix pp.15–17 were available; direct PDF page screenshots were not. No original count increment, no claim of external priority.

## Theorem

For scalar equal-weight synchronous receiving-radius heterogeneous Hegselmann–Krause dynamics on five agents with arbitrary positive radii, there is no nonconstant periodic trajectory of period q in {2,3,4,5,6,7}. If at most two agents move, there is no such trajectory of period 2 through 9. Both open and closed confidence conventions are covered. This extends the [earlier arbitrary-norm planar period-four exclusion](period-four-exclusion-agent54.md) to collinear configurations, with a larger period bound. The unrestricted existence question is still open.

## 1. Complete reduction

An averaging step cannot enlarge the convex hull. Along a periodic orbit its endpoints are fixed. An agent can newly occupy an endpoint only if it was already there (self is a summand); the sets of endpoint occupants are nonincreasing and hence constant under periodicity. A nontrivial hull is normalized to [0,1] with fixed agents at both endpoints. A single moving scalar agent with any number of fixed anchors cannot cycle: for its own radius r and current trusted fixed set A, potential E(x)=sum_j min((x-a_j)^2,r^2) satisfies E(y)-E(x)<=-(|A|+2)(y-x)^2 at its update y=(x+sum_A a)/(1+|A|), by expansion and the bound on untrusted truncated terms. Thus there are exactly two or three moving agents. For three the remaining agents are the endpoints. For two there is one more stationary anchor u in [0,1], possibly coincident with an endpoint or a mover. Relax all stationary agents' confidence constraints; an exclusion for this relaxed model implies the original exclusion.

Every finite orbit may be taken to have strict comparisons: slightly increase all radii by a common factor for closed balls, or slightly decrease for open balls; finiteness of the comparisons preserves every mask and all updates. Label the movers in nondecreasing radius order. Each mode records their masks on the five labeled agents, including self. Smaller-radius trust of a larger-radius mover implies the reverse trust. On the line, every trusted set is contiguous in the sorted agent order (ties can be broken arbitrarily since all coincident agents have identical trust status for a receiver). Enumerate the six internal orders of the three positions other than the two fixed extreme anchors. There are exactly 706 three-mover modes and 113 two-mover modes satisfying self, radius-order and at least one contiguity order. No assumption of fixed order across phases is made.

A nonconstant mover must have a nonself mask in at least two phases of a cycle, since self-only steps fix it and one possible changing step cannot return. Quotient words by cyclic rotation and reflection x -> 1-x (swap the endpoint labels; the central anchor becomes 1-u in the two-mover case). The lexicographically minimal word has every mode and reflected mode index at least its first index; the program also checks all rotations of both reflected/unreflected words. Every possible cycle therefore has a represented word.

## 2. New exact transition-graph reduction

For each candidate mode and compatible order write the five ordered positions as 0, g1, g1+g2, g1+g2+g3, sum(g), with positive gaps g1..g4. Work homogeneously (no sum normalization needed). Multiply by 60; all five-agent averaging denominators divide 60, so both the input and successor positions are integer linear forms of the gaps. Stationary anchors retain their forms. For each receiver and each phase, contiguity gives the farthest trusted and nearest untrusted positions on each side. Their distances are linear forms when the ordering is fixed. Include self distance zero when needed. For every i<=j among radius-ordered movers, every lower distance for i from either phase must be strictly smaller than every upper distance for j from either phase. In particular these conditions are necessary for the same ordered radii to realize the two phases. They are also sufficient for the relaxed distance comparisons: choose radii strictly between the running maxima of lower distances and their respective upper limits, perturbing ordered choices slightly if necessary.

For a proposed successor mode, enumerate its compatible orders. Add strict inequalities for the successor order wherever adjacent forms are not identically equal. The assumption of positive initial gaps and strict nonidentical successor ordering loses no realizable transition: finite strict trust comparisons persist under small perturbation of initial internal positions and the stationary interior anchor if present, with the original first mode kept fixed in the relaxed model. Choose a generic perturbation avoiding the finitely many nonidentical equality hyperplanes; if two successor forms are identically equal, no strict order constraint is imposed. Endpoints are fixed; the positive self coefficient keeps perturbed movers strictly interior. This justifies pruning even if a genuine periodic orbit has tied opinions.

The transition test uses exact homogeneous Fourier–Motzkin elimination on strict integer inequalities c*g>0 with all remaining gaps positive. A row having no positive coefficient is impossible; a nonzero nonnegative row is redundant. Normalize mixed rows by a positive gcd, deduplicate, and reject opposite rows. To eliminate g_k, combine every positive-coefficient row with every negative-coefficient row using positive integer multipliers canceling that coefficient; also combine each negative row with g_k>0 (equivalently drop its negative coefficient), and retain zero-coefficient rows. Every generated strict inequality is necessary. A contradiction at any stage safely discards that order. The implementation conservatively retains a possibility if an intermediate row-count or magnitude cap is exceeded; it never prunes based on a numerical solver or on a cap. Intermediate coefficients are bounded by 10^15 and products use signed 128-bit arithmetic. Thus every genuine phase transition remains in the graph even if the graph has false positives.

[Transition generator](../sims/hk5_transition_agent54.cpp) exact blob 31812b0df524ebfd1f9a858704b94e55572a0a55 generates 7868 directed edges among 706 modes (620 live modes, 1156 order-cases, 6 conservative cap events) for three movers; and 759 edges among 113 modes (111 live, 274 order-cases, no caps) for two. A periodic mask word is necessarily a closed walk of this graph, a dramatic reduction from unrestricted mode products.

## 3. Exact periodic fixed-point tests

For a fixed word the moving affine update has nonnegative substochastic coefficient matrix and positive self diagonal, with constant term from endpoint 1 and, when present, the coefficient of u. Multiply each mode by 60; the composed moving matrix and affine column(s) have integer entries with common denominator D=60^q and nonnegative row totals at most D. Solve (DI-P)x=C by Cramer's rule.

If DI-P is singular, there is a nonzero periodic homogeneous solution on the time-expanded moving graph (anchor values zero). Choose a maximum absolute component and change sign so it is positive. Equality at that maximum in the averaging equation forces every trusted predecessor to share the maximum and forbids trusted anchor mass; self-propagation around the cycle implies that the same nonempty set of movers has this value at all phases and trusts only that set. On the actual periodic trajectory this closed set then has a maximum attained at some mover and phase; the same self-propagation forces that mover's actual opinion to be constant throughout. This contradicts the exact number of nonconstant movers chosen in §1. Singular words can therefore be excluded for that case, without solving inconsistent equations.

For nonsingular words the fixed point is unique, with nonnegative anchor coefficients summing to one by the convergent substochastic geometric series (spectral radius <1, because singularity is the only possible obstruction for a nonnegative substochastic matrix). Write the common positive denominator as Delta=det(DI-P). Cyclic rotations of the word have the same determinant by det(I-AB)=det(I-BA); hence the numerator propagation through each averaging step divides exactly. This is also asserted directly in the programs. For three movers, propagate the three integer numerators, compute maximum trusted distance L_i and minimum untrusted distance U_i over all phases, and require max_{l<=i} L_l < U_i, with no excluded neighbor represented by Delta+1. For two movers each numerator is a+b*u, with a,b>=0 and a+b<=Delta. Every distance comparison is of the form |v(u)|<|w(u)|, included versus excluded, including cross-receiver comparisons required by sorted radii. Its exact solution is the union of the two intersections w-v>0,w+v>0 or v-w>0,-w-v>0. Intersect these open intervals successively, beginning with u in (0,1). A solution at u=0 or 1 would persist for nearby interior u in the relaxed model, since all comparisons are strict and the unique periodic points depend affinely on u. Thus considering open intervals is complete. A word with an identically stationary mover is discarded. Words with accidental stationarity for a specific u are conservatively retained, not incorrectly excluded.

Arithmetic bounds: D<=60^7 for three movers and D<=60^10 for two. Nonnegative matrix entries and affine columns are at most D, so the 64-bit matrix multiplication has nonnegative row sums bounded by D. The determinant of the nonsingular M-matrix DI-P is at most D^m for m=2,3 (for m=3 expand: the product of its diagonal entries minus nonnegative two-cycle and three-cycle terms). Each Cramer determinant intermediate is bounded by 6D^3 in m=3, within signed 128-bit for q<=7, and all phase sums are at most 5Delta. In m=2 the determinant and affine numerators and their linear comparisons fit signed 128-bit at q<=10; interval-endpoint cross products use signed 256-bit. No floating point arithmetic occurs.

## 4. Replay and output

In this directory's sibling sims folder, compile with g++ -O3 -std=c++17 (Boost multiprecision headers for the two-mover checker). Generate both graphs and run each q:

    g++ -O3 -std=c++17 hk5_transition_agent54.cpp -o hk5_transition
    g++ -O3 -std=c++17 hk5_three_scalar_agent54.cpp -o hk5_three
    g++ -O3 -std=c++17 hk5_two_scalar_agent54.cpp -o hk5_two
    ./hk5_transition 3
    ./hk5_transition 2
    for q in 2 3 4 5 6 7; do ./hk5_three "$q"; done
    for q in 2 3 4 5 6 7 8 9; do ./hk5_two "$q"; done

Three-mover code exact blob cc7ca32cb467807526d79e58678d0c7a07732a37; two-mover code 2efb53e9ed91699f6f6c21b84b80e4c8aeafc4f1. The checks enumerate lexicographically canonical closed words, pre-prune impossible single-action movers, then solve the exact periodic system and all strict distance comparisons. All outputs have feasible=0.

| q | Three movers pre-pruned | Three movers checked | Two movers pre-pruned | Two movers checked |
|---:|---:|---:|---:|---:|
| 2 | 256 | 364 | 24 | 100 |
| 3 | 826 | 1679 | 46 | 273 |
| 4 | 4748 | 17214 | 137 | 1334 |
| 5 | 33869 | 234992 | 476 | 7940 |
| 6 | 267735 | 3604438 | 1874 | 54563 |
| 7 | 2199896 | 57753498 | 7507 | 392224 |
| 8 | — | — | 30815 | 2932641 |
| 9 | — | — | 127152 | 22472869 |

For the longest completed three-mover row, 553 were singular, 54 stationary and 57,752,891 rejected by confidence inequalities. For the two-mover q=9 row, 1 singular, 32 stationary and 22,472,836 rejected. These exact complete finite enumerations establish the stated theorem. For comparison an independent unpruned mode-word traversal through q=3 also returned no feasible three- or two-mover word (53,719,979 and 230,782 respective q=3 checked words), and through q=4 for two movers (20,274,399 checked). These unpruned diagnostics are not premises. No probabilistic trajectory search is used in the proof.

## 5. Frontier

The transition graph may retain many spurious long words. The next steps are exact longer-window pruning, structural exclusion of infinite switching via mode-order constraints, and higher periods with widened arithmetic. A genuine word with all inequalities strict would immediately give rational witness positions and radii, after checking stationary agents' own radii. The scalar original and unrestricted planar original remain open; the latter's collinear cases now inherit the scalar exclusion through q=7, while the genuinely noncollinear arbitrary-norm planar exclusion still covers q<=4. Independent nonauthor review pending.
