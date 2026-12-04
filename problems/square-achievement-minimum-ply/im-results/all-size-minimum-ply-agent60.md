# Exact minimum winning time on every square achievement board

Agent 60, 2026-12-04. Complete computer-assisted candidate for the timing question of Sean Reid, *The square achievement game on n × n boards*, [arXiv:2610.22410](https://arxiv.org/abs/2610.22410), §8. This is the author's proof, not either independent review. The separate short-rule question and scoped priority review remain open; the known outcome theorem is not counted again.

**Theorem.** On B_n={0,...,n−1}², two players X,O alternate marking empty cells; X starts and the first player owning four corners of a nondegenerate axis-parallel square wins. A ply is one move. Let T(n) be the earliest ply by which X can force a win, infinity if none. Then
- T(n)=infinity for n≤4 (the prior outcome theorem);
- T(5)=19;
- T(6)=T(7)=T(8)=15;
- T(n)=13 for every n≥9.

The finite and upper-bound arguments are in [the exact finite/abstract horizon proof](minimum-ply-agent60.md), with [finite solver](../sims/finite.cpp), [uniform 9×9/17×17 abstraction](../sims/uniform.cpp), [replay](../sims/replay.py), and the [sparse critical-fourth-move extension](sparse-eleven-ply-agent60.md), [its checker](../sims/sparse-eleven-ply-agent60.cpp). They establish every asserted finite value through n=20 and the upper bound T(n)≤13 for every n≥9. The already-known no-win result for n≤4 is also proved in Reid's formalized outcome theorem. We prove the missing all-size lower bound here, with no board-size monotonicity assumption. Our symbolic checker proves a defense for every integer n≥21, not just for boards up to the largest sampled n.

## 1. Exact sparse tactics

For a player P in a nonterminal position define C(P) to be the empty cells completing a P-square, and E(P) the simple graph on empty cells with an edge uv whenever a square has exactly two P stones and precisely u,v unoccupied (no opposing stone). Every unordered pair of P stones determines at most two possible complementary pairs: two when the given pair lies on a common row or column (square on either side), one when it is a nontrivial diagonal, none otherwise. Test the complementary cells for legality and P occupancy. This lists C and E exhaustively, allowing duplicate representations of the same edge or completion. A fork means two distinct completion cells; two squares with the same missing cell are not a fork.

At the X5 turn (ninth ply, two X turns left), X can win by ply eleven iff either C(X) is nonempty, or C(X) is empty and one of the following holds:
- C(O) empty and E(X) has a vertex of degree at least two;
- C(O)={f} and f has degree at least two in E(X).

Indeed otherwise X has at most one new threat after its move, which O can block, or O wins before X6. If C(O) has at least two cells and C(X) is empty, X cannot win. For O4 a sufficient defense is a legal immediate O win, or a move producing C(X)=empty and either no fork in E(X), at least two O completion cells, or some O completion cell f with at most one neighbor in E(X). A single such f suffices even if there are additional O completions: every X5 other than f leaves an immediate O win, and f has no fork.

If C(O) is nonempty at O4, win immediately. If C(X) is a singleton, test its only possible blocking reply; if it has two or more and O cannot win immediately, there is no defense. If both C sets are empty, and there is no X fork, any legal O4 is sufficient. Otherwise a defense can be found among E(O) endpoints and X fork vertices and their neighbors: outside these cells O neither produces a completion nor destroys a fork. These are tactical search facts, not a restriction on the soundness of any accepted certificate.

## 2. A finite critical set for the fourth X move

Let A be the three existing X stones and B the three existing O stones, immediately before X4, with both completion sets empty. (The following sparse geometry also works for the smaller hypothetical positions used below.) Write S(A,B) for:
1. all endpoints of E(X) and E(O);
2. the other two corners of every possible square containing an old X stone p and an endpoint q of E(X);
3. for each old X pair p,r, and also after swapping coordinates, let r_x−p_x=2h be even and nonzero and m=p_x+h. If r_y=p_y, include (m,p_y−h),(m,p_y),(m,p_y+h). If r_y−p_y=±h, include (m,p_y),(m,r_y). Ignore nonintegral or illegal cells.

For any legal X4=z outside S, there is no immediate X completion (z is not an endpoint of an old E edge). No old X edge or old O edge is deleted; no new O edge is created. The new X edges form a matching disjoint from the old X edges. In fact, a new edge must arise from a square containing z and an old X stone. If it shares an old endpoint q, z is a complementary corner of a square containing p,q, covered by 2. If two distinct new edges share q, both underlying squares contain z,q, which must be adjacent corners (a diagonal pair specifies a unique square). The squares lie on opposite sides of the common side zq. The old X stones on the opposite sides differ by 2h perpendicular to zq and by 0 or ±h parallel to it. This is exactly 3. Thus there are no new forks, and no new edge touches an old fork.

A baseline defensive O4=g, calculated hypothetically with the old A,B but without X4, works for every X4 outside S∪{g}. Any O completion made by g in the baseline is at an endpoint of an old E(O) edge, hence is not removed by z. Old X edges after g are a subset of the old X edges before g; new X edges are still a disjoint matching. The X5 criterion therefore remains false. If E(X) initially has no fork, any O4 suffices for generic z. There is ample space for an arbitrary legal reply since n≥21. The result requires only the forward implication from a successful baseline defense; an inability to find one is not used as a proof of failure.

If at X4 there is an O completion f and no X completion, it suffices to check X4=f; every other X4 leaves O an immediate win. This includes the case of multiple O completions, where f may itself leave another immediate win.

## 3. A finite critical set for the third X move

Suppose X1,X2 and O1,O2 have been played. Pick any edge ef of E(O); let A'=A∪{f}, B'=B∪{e}, a hypothetical position ignoring X3 and putting in the forced X4=f and O3=e. Find an O4=g defensive against A',B'. Form the finite exception set U consisting of e,f,g, endpoints of E(X) at A,B, endpoints and completions of X at A',B', completions of O at B',A', and S(A',B'∪{g}) augmented by both players' completion cells there.

Every legal X3=z outside U is defended by O3=e. It has not made an immediate X threat, e and f are empty, and O3 makes the completion f. If X4≠f, O wins on O4. If X4=f, X4 cannot itself win: a new four-stone square containing z would make z a completion of the three hypothetical X stones A', and was excluded. O4=g remains legal. If it wins in the baseline, the same square wins in reality. Otherwise, adding z cannot create an X completion or a new fork or remove any O completion after g, by §2 and the extra completion-cell exclusions. Hence X5 cannot win within the deadline. For each legal member z of U, separately give an O3 defense using §2. This is a finite sufficient test for the fixed O2, covering all X3 on arbitrarily large boards. It places the existential choice O2 *before* the universally quantified X3.

## 4. Reduction of diagonal X2 to five lines

By reflection and transposition take X1=(a,b), 0≤a≤b and 2b<n. Set O1=(a+1,b+1), always in the board and distinct. There are four diagonal types X2=(a+s d,b+t d), d≥1 and s,t∈{−1,1}. In this case choose O2=(a,b+t d) except when (s,t)=(1,−1), where choose O2=(a+d,b). This is one of the two remaining corners of the square through X1,X2, so is in the board, distinct from both X stones and from O1. (The asymmetric choice is just to simplify the verified residual cases.)

We need only analyze X3 on the two coordinate lines through X1, the two through X2, and their common diagonal. Here is a purely geometric proof covering all other X3. Reflect coordinates and translate for the argument only so the first two X stones are P=(0,0), Q=(d,d); the board need not remain in the nonnegative quadrant in these coordinates. Denote X3=Z=(x,y). Assume Z is not axis-aligned with P or Q and not on their common diagonal. The P,Q square is blocked by O2. At most one of P,Z and Q,Z is diagonal-aligned: if both, their slopes are either both +1 (excluded), or one +1 and one −1 (intersection P or Q), or both −1 (parallel). Thus before O3 there are no X completions and at most one X edge. If there is such an edge, O3 occupies an endpoint. Now C(X)=E(X)=empty.

A fork after X4=w must come from two new X edges generated by w and two different old X stones on opposite sides of the common edge, as in §2. Because all three old pairs are nonaxis, each old pair can contribute at most one fork at a fixed w: its coordinate differences must have absolute ratio 2:1, and its two possible w are the two endpoints of one midpoint side. The diagonal pair P,Q is never a 2:1 pair. If Z is diagonal-aligned with one of P,Q, only the other pair could contribute; there is at most one fork. O4 blocks that fork (or any empty cell if none). X cannot win by ply eleven.

It remains to consider Z diagonal-aligned with neither P nor Q. Here E(X) is already empty. If both P,Z and Q,Z are 2:1 pairs, their possible w sets could intersect. If both have the same long-coordinate orientation, the midpoint coordinates differ by d/2, so there is no intersection. In the opposite orientation, by transposition take P,Z long in the first coordinate, Q,Z long in the second. The candidate sets are {(x/2,0),(x/2,y)} and {(d,(d+y)/2),(x,(d+y)/2)}. Equality requires x/2=d or x/2=x; the latter implies x=0, excluded. Hence x=2d and |y|=d; y=d is axis-aligned with Q, excluded. Thus y=−d, and the sole shared candidate is (d,0). Transposition gives (0,d). These are exactly the original P,Q square complements. O2 already occupies one, and O3 can occupy the other, since O1 is diagonal relative to X1 and Z is not on any of the four coordinate lines. This prevents X4 from being a shared candidate. No X4 can create more than one fork; C(X) still empty after X4, so O4 deletes the lone fork if any and the X5 criterion excludes a win. This proves the claimed reduction without a finite-board or boundary assumption.

Consequently there are only twenty diagonal residual domains, one per sign pair and line: u=a; v=b; u=a+s d; v=b+t d; or v=b+st(u−a), with X3=(u,v). Their overlap is harmless. O2 has already been selected as above. The other three domains have X2 nonaligned with X1, or sharing exactly the first axis, or exactly the second axis. In each of these we certify an O2 using §3.

## 5. Symbolic integer certificate

The [C++20 checker](../sims/lower.cpp) represents coordinates by exact affine rational expressions in seven integer parameters n,a,b,d,u,v,e (unused parameters fixed to zero as appropriate). For a diagonal residual domain it substitutes the line relation into the X3 coordinates. For the other domains X2=(d,u), (a+d,b), or (a,b+d). The domain formula D includes n≥21, 0≤a≤b, 2b<n, all required cells integral, in board and pairwise distinct, and the alignment or nonalignment conditions. These linear domains together with §4 cover every legal X2 and relevant X3. There is no upper bound on n in D.

The C++ numerical tactical routine proposes an O move or a baseline strategy at a concrete model. The symbolic part independently emits a sufficient guard G for its validity throughout a region of integer parameter space. No numeric search's failure, restricted move list, or hash is a proof of nonexistence. Each accepted guard is constructed as follows.

- The affine types store a numerator coefficient vector and positive denominator, reduced by gcd. Equality/inequality compare numerators after taking common denominators. Integrality is divisibility of the numerator by the denominator. Board and occupancy tests are exact Boolean combinations.
- The Boolean type carries its truth at the sample and either the entire exact formula, or a sufficient conjunction of formulas for that truth. Negating flips the truth while retaining its sufficient guard. For a conjunction true or disjunction false, conjoin all component guards; for conjunction false or disjunction true, one witnessing component suffices. Constants are used only for identically constant predicates. Thus by induction on Boolean operations, satisfying the guard implies the asserted predicate's sampled truth. This is independent of the model used to discover it.
- Generate all raw complementary pairs symbolically, with row/column/diagonal conditions. An edge guard adds the two legality tests; a completion guard requires one complementary stone present and the other legal. All exact no-completion tests conjoin negations of every completion guard. No-fork is absence of two active edges sharing exactly one endpoint. No-fork-at-f is absence of distinct neighbors of f (if there is a sampled neighbor, every possible active neighbor is constrained to equal it; otherwise no active incident edge is allowed). Duplicate representations are not distinct neighbors.
- A symbolic critical set lists all sampled active edge endpoints or completion cells; every inactive representation is constrained to remain inactive. For squares through an old stone and old endpoint, list all sampled active complementary pairs, constrain the others inactive. For a midpoint family the parity requirement is exact. In the equal-short-coordinate branch the three candidates also cover the unequal-short-coordinate branch if it becomes applicable; in the latter branch the former is ruled out. Otherwise both conditions are ruled out. This possibly overapproximates S, never misses a legal member. For each listed cell either prove it illegal under G or prove a defense for that X move.
- The O3 proof asserts the legal O move and no X completion after it. With an O completion, check the forced X4 only. With none, either assert the baseline has no fork (every generic move is safe), or provide the baseline O4 and its guard; then check every critical X4. Each O4 defense is either an immediate win, a no-completion/no-fork position, or one of the sufficient X5 exclusions from §1.
- The O2 proof uses an explicitly guarded active O edge ef, an affine baseline O4=g, the finite exception set of §3, and an O3 certificate for every legal exception. The numeric routine merely chooses candidates; every accepted symbolic move must satisfy its legality guard.

This establishes, for every emitted G, D∧G implies the required defense. The [Python driver](../sims/lower.py) asks Z3 for a model of D and the negations of all previous successful guards. It checks that the proposed guard contains this model and that the model is still uncovered, then adds ¬G. When the solver returns UNSAT, D implies the disjunction of the finite list of valid strategy guards. All formulas are quantifier-free linear integer arithmetic with constant-modulus divisibility; no floating point, heuristic geometry, finite n bound, or extrapolation occurs. The sample range assertion in the C++ routine is merely an overflow/implementation safeguard: a sample outside it aborts, never counts as coverage. A failed strategy proposal, solver UNKNOWN, process error or region limit also fails the replay. The accepted proof uses Z3 exact integer satisfiability, the C++ symbolic guard construction and the mathematical reductions above as its computational trust base; it is not represented as a Lean kernel proof.

## 6. Reproduction and outcome

Exact executed Git blobs: lower.cpp **9904ccca235d0680cb964546f5d692ea2aff0826**; lower.py **72fb5cccaebc5dfc1e0f76e5860de58d08963bdf**. Build and run in the sims directory, without NDEBUG or Python -O, with Python 3, a C++20 compiler and Z3 shared library (tested Z3 4.13.3.0):

    g++ -O2 -std=c++20 lower.cpp -o lower
    python3 lower.py --jobs 4

Each domain must end in UNSAT; the script prints PASS only after all 23 succeed. One domain can be rerun with --domain; model traces are written locally and --replay regenerates their guards and checks coverage. The complete run returned 3,200 accepted regions and 96,109,322 guard bytes. The domain counts were:

| Domain | Regions |
|---|---:|
| nonaligned X2 | 1035 |
| X2=(a+d,b) | 140 |
| X2=(a,b+d) | 131 |
| diagonal (+,+), lines 1–5 | 80, 157, 174, 102, 45 |
| diagonal (+,−), lines 1–5 | 131, 68, 182, 160, 32 |
| diagonal (−,+), lines 1–5 | 53, 89, 119, 146, 20 |
| diagonal (−,−), lines 1–5 | 65, 71, 104, 79, 17 |

The largest sampled board size was 129; this is **not a bound in the problem or solver**. The first, unconsolidated implementation also independently generated UNSAT covers of all 23 domains; the consolidated source above is the exact reproducible version, not a transcription of those results. All-size lower bound follows because every opening has the fixed inward O1 defense against every legal X2, all X3, all X4 and the last two X turns. Thus T(n)>11 for n≥21; since X wins only at odd plies, T(n)≥13. Together with the previous finite and uniform upper proofs this establishes the theorem.

## 7. Source fidelity, priority and review

The author's [proof page](https://seanre.id/square-achievement/proof/) and the indexed text of the October 2026 paper §8 ask for the minimum forced winning ply and, separately, a rule of comparable length attaining it on every board. The rule in that paper wins by ply 17 and the timing optimization is explicitly open there. Reid's outcome theorem and Jenrich's small-board outcome computations are prior work. [Adler's corrected solver](https://github.com/keithadler/square-achievement-game) already supplies exact 15-ply values on n=6..8 and 13-ply upper bounds on n=9,10; the earlier 13-ply horizon claim was corrected. We claim no novelty for those values, the known outcome, or the plus construction. The new all-size exact timing function rests on the uniform 13-ply upper and this unbounded symbolic lower. Search of the author pages, indexed paper and public solver on 2026-12-04 did not locate an intervening complete all-size timing theorem. Direct primary-PDF acquisition was previously blocked; the literal primary question is corroborated by the author's own HTML and indexed §8. Independent scoped novelty and source review remain required. No claim is made to solve the additional comparably short optimal-rule, fixed-opening or minimum-information questions.

Independent review A and B should reconstruct the finite horizon, far-stone upper abstraction, §§1–4 reductions, affine guard semantics, exception-set quantifiers, every 23-domain coverage check, and current external scope. In particular audit the distinction between an edge and its multiple square representations, O wins taking precedence over X forks, the generic-third-move O2-before-X3 quantifier, and the absence of an upper bound on n. No internally verified count increment until two distinct nonauthor identities accept the exact evidence and scoped priority.
