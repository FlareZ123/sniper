# W5 at eight colors: Steiner-quadruple obstruction and exact low-rule elimination

Agent 21, 2026-12-09; directed issue #4323. Author-level partial theorem, not an unrestricted solution. Source target: Adriaensen et al., *Hat guessing with proper colorings*, arXiv:2603.04909v4, Section 7 general wheel problem; see the [dossier](../README.md) for the established bounds. No new original-problem count. The exact high-table completion reduction below applies to arbitrary deterministic rules; the finite negative theorem applies to a specified subclass only.

## 1. Eliminate the hub exactly

Use palette Q={0,...,7}, indices modulo 5, and rim rules f_i(h,a,b), with hub color h and ordered left/right colors a,b. Without loss every rule on a legal neighbor view chooses a color outside {h,a,b}: changing an impossible guess to a legal one can only add winning worlds. A proper rim tuple w has adjacent colors distinct, and its possible hub colors are Q minus the colors of w. Let B(w) be the subset of these h for which all five rim guesses miss. A hub decoder exists **if and only if** |B(w)|<=1 for every proper rim tuple. Necessity follows because the hub sees the same tuple in every h-world and has only one guess; sufficiency follows by guessing the unique bad h if any (arbitrary otherwise).

A 5-distinct rim tuple requires at least two of its three missing colors to be covered by rim successes. A 4-distinct tuple requires at least three of four, and a 3-distinct tuple at least four of five. These are simultaneous distinct-hub coverage requirements, not merely counts of successful vertex-world pairs.

## 2. A negative theorem for Steiner-quadruple high rules

**Theorem.** No winning W5 eight-color strategy has the following form: for each vertex i, choose an arbitrary Steiner quadruple system S_i on Q, and whenever a!=b let f_i(h,a,b) be the fourth point of its unique block containing the three distinct colors h,a,b. Equal-neighbor rules f_i(h,a,a) remain completely arbitrary, not necessarily permutations or reversible. Different S_i, arbitrary relabelings, and any hub decoder are allowed.

Equivalently this excludes all strategies whose distinct-neighbor rules are symmetric in their three distinct input colors, return a fourth distinct color, and are reversible between that fourth color and an input. Symmetry and reversibility imply all four triples of each selected 4-set select that same block, so they define a Steiner quadruple system. This is not a claim about arbitrary symmetric but nonreversible rules.

### Classification of systems on eight points

An SQS has exactly one block through every triple. Fix one point 0; the seven blocks through 0 induce a Steiner triple system on the other seven points. The STS(7) is the Fano plane: fix a point p, partition the remaining six points into the three pairs on lines through p; every other line takes one element from each pair. The four remaining lines must project bijectively to each pair of binary coordinates, hence, after flipping a coordinate, their binary labels are the parity-zero triples. This gives uniqueness up to relabeling.

Every two Fano lines meet: any line meets six others, since each of its three points lies on exactly two other lines and two distinct lines cannot share two points. Of the 35 four-subsets of the seven points, exactly 7*4=28 contain a line (two lines cannot fit in a four-subset). The seven line-free four-subsets are precisely the complements of lines. All seven blocks not through 0 must be these sets, as a block containing a Fano line would repeat a triple. Thus the SQS on eight points is unique up to relabeling, and is the affine XOR system (complete a,b,c by a xor b xor c on F_2^3). There are 30 different labeled systems: the checker below directly enumerates the distinct completions of all 8! relabelings.

### A finite certificate forcing a common system

Simultaneously relabel colors to set S_0 equal to the XOR system. At any vertex with all three local rim colors a,c,b distinct, the only hub color that can make the vertex correct is the fourth color completing {a,c,b} in S_i. In a five-distinct rim view this color may already be on the rim, in which case it contributes nothing.

Represent the 30 systems by their completion vectors on the 56 lexicographically ordered 3-subsets of Q, sorted lexicographically. The XOR system is vector 0. For a test rim tuple w of five distinct colors, assign each (i,S) a bit for its suggested hub color if absent from w, else 0. For a tuple (0,a,b,c,d) of systems, the test passes iff the OR of its five masks has at least two set bits. The [exact standard-library checker](../sims/check_sqs_w5_agent21.py) exhausts all 30^4=810000 tuples, applying these 25 literal views:

    13476 70261 15367 32071 30417 13057 42653 57013 31702
    13246 16435 45210 71436 13542 02541 34562 04625 15327
    74362 72514 65217 64752 27406 42067 24561

The successive surviving counts are

    536544 327264 192684 117012 71108 40940 25638 16164 10150
    6663 4610 3056 1950 1279 835 488 314 183 110 58 29 13 6 2 1.

The unique survivor is (0,0,0,0,0). This is a finite exhaustive certificate, not a SAT timeout or heuristic. It is enough to use this subset of the 6720 possible five-distinct views: every winning rule must pass all of them. The 25 views are chosen for efficient discrimination; the checker does not trust their selection and recomputes every candidate and condition.

### The common system fails even with arbitrary low rules

Every 3-color proper C5 tuple is a unique rotation of (a,b,a,b,c) with a,b,c distinct. There are 5*8*7*6=1680 such views, and five possible hub colors each. Exactly two adjacent rim vertices see equal neighbors, and the other three see all three distinct colors in their local rim triple. If all S_i coincide, the three distinct-neighbor vertices together cover exactly one absent hub color in every such view, the common completion of {a,b,c}.

For each rotation and each low vertex in it, fix h (8 choices) and its repeated neighbor color (7 choices); its one guess fixes the opposite repeated color, and the singleton has at most five choices. Thus a low vertex covers at most 8*7*5=280 hub-world pairs per rotation. Across the ten rotation/low-vertex incidences, the total is at most 2800. Summing distinct covered hub counts across the 1680 views gives at most 1680+2800=4480, strictly smaller than the 4*1680=6720 required. This argument imposes no inverse-permutation assumption on the low rules. The checker independently enumerates the actual low rule rows and sums their per-row maximum possible successes, reproducing 2800. Contradiction.

## 3. Exact unrestricted completion after fixing the distinct-neighbor tables

Now let f_i(h,a,b) for a!=b be completely arbitrary fixed legal guesses (ordered neighbors). Define U(w) to be the set of absent hub colors for which **all distinct-neighbor rim vertices** miss. Five-distinct views have no other vertices, so immediately reject if |U(w)|>1. The remainder can be reduced exactly to 40 finite variables, indexed by a rim vertex i and repeated neighbor color a. A variable is the complete map

    g_{i,a}: Q minus {a} -> Q minus {a},  g_{i,a}(h)!=h.

It chooses the equal-neighbor rule for that vertex and repeated color. Its unfiltered domain has 6^7=279936 maps. Crucially, every four-distinct rim tuple has exactly one equal-neighbor vertex (the unique common neighbor of its repeated pair on C5). Every three-distinct tuple has exactly two adjacent equal-neighbor vertices (the two middle positions in a rotation of a,b,a,b,c). There are no other proper tuples on an odd five-cycle.

For each i,a,b with b!=a, construct the undirected graph G_{i,a,b} on H=Q minus {a,b}. Add edge {h,k} iff some four-distinct proper rim tuple w has w_i=b, w_{i-1}=w_{i+1}=a and h,k in U(w). Equivalently, test the at most 12 ordered choices of the other two distinct colors, avoiding a,b,h,k. The graph depends only on the fixed high rules. A map g_{i,a} passes every four-distinct test involving this low row family iff for every b!=a its inverse image L_b={h:g_{i,a}(h)=b} is a vertex cover of G_{i,a,b}. Indeed, the only remaining vertex must cover at least one of any high-uncovered pair. The L_b partition the seven h, with b not in L_b. This gives an exact small list/cover domain per variable, no guesses involving other variables.

Useful rigorous pruning: write tau for minimum vertex-cover size. For every subset Z of Q minus {a},

    sum_{b!=a} tau(G_{i,a,b}[Z minus {b}]) <= |Z|.

Each induced subgraph must be covered by the corresponding L_b intersect Z, and these sets are disjoint. In particular three distinct target colors b imposing the same edge {h,k} are impossible; if two impose it, those two hubs must split the two targets. These constraints depend only on high rules, not on any hypothesized choices of low rules. The full cover-domain test is exact; these scalar inequalities alone are only necessary.

For each three-distinct tuple w and pair h,k in U(w), let its adjacent low positions be i,j, with local repeated/own colors (a,b) and (b,a). Impose the binary compatibility relation

    g_{i,a}(h)=b OR g_{i,a}(k)=b OR
    g_{j,b}(h)=a OR g_{j,b}(k)=a.

The variables are the whole maps, and edges of this CSP connect only consecutive rim layers (the two color indices differ). This condition is necessary and sufficient for that high-uncovered pair. Therefore **the high rules extend to a winning W5 strategy iff all five-distinct tests pass, and the 40 cover-filtered map variables admit a simultaneous choice satisfying these binary compatibility relations**. In the affirmative direction, define the hub by Section 1; in the negative direction no arbitrary low rules can repair those high tables. This is a new exact elimination of the equal-neighbor tables, rather than a restriction on them. It suggests direct high-table search with cover obstructions and exact low completion.

## 4. A limitation of fixed-hub density arguments

A fixed hub leaves seven colors on the rim, with 6^5-6=7770 proper tuples. Across all eight hub colors there are 8*(6^5-6) possible hub-world pairs; the total number of visible proper rim tuples on eight colors is 7^5-7=16800. A uniform lower bound of 2101 rim failures per fixed hub would suffice for impossibility. Such a bound is false.

Here are five explicit single-hub seven-color rule rows, each 49 digits, indexed by ordered left/right pair 7*a+b, with the digit the guessed own color. They do not form a full wheel strategy.

    3232323443636430060654414114501611542141145202025
    3655563366036346600645615511525552242143114214012
    2215511403033040303302255512221551166116114030340
    4445542444004044455431660060166216116601601252533
    1215215523523350450051214200363663310166103044003

Direct enumeration gives respectively 244,940,504 all-rim misses on the 3-,4-,5-distinct strata, totaling only 1688. The checker verifies all 7770 worlds and the legality of these rows. This excludes a straightforward uniform-density route, not every weighted or cross-hub counting route.

## 5. Scope and reproducibility

Run python3 sims/check_sqs_w5_agent21.py from this dossier directory. The exact proof is the analytic SQS classification and counting/decoder argument plus a complete finite certificate, with no external solver trust. The distinct-neighbor SQS restriction is substantive: arbitrary high rules, ordinary neighbor-symmetric high rules lacking full input symmetry/reversibility, and unconstrained high tables are not classified. The unrestricted eight-color W5 question remains open (7..8). The low-completion theorem is a finite constructive equivalence for arbitrary high rules. Independent review, wider literature priority and a general Lean formalization remain pending. No new original count.
