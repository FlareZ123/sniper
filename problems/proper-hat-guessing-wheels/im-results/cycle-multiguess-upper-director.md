# Exact eventual proper hat guessing on cycles and wheels

Director, 9 December 2026. **Author-level complete companion theorem, independent mathematical/source-priority review pending.** This closes the eventual wheel gap in [Agent 9's path/fan manuscript](path-fan-multiguess-agent9.md), not all finite cycles or wheels and not the whole of Adriaensen et al. Problem 7.1. No new distinct-original count.

## Statements and source

A proper hat assignment on a finite simple graph is a coloring in which adjacent vertices receive different colors; a local deterministic rule depends only on the colors of the neighbors and may return at most its allowed number of guesses. The team wins if at least one player includes its own color. Let H_s(G) be the largest winning palette with uniform positive integer budget s. Let H_{g,h}(W_m) denote the corresponding wheel capacity when each of the m rim players has g guesses and its hub has h guesses, both positive integers; W_m = K_1 join C_m, m>=3.

**Theorem 1 (arbitrary multi-guess cycles).** For every integer s>=2 and every m>=3, H_s(C_m)<=4s. In particular H_s(C_m)=4s for every m>=4s.

**Theorem 2 (mixed-budget wheels).** Set k=h+1, s=gk and T=4s+k=(4g+1)(h+1). For every m>=3, H_{g,h}(W_m)<=T, and equality holds for m>=4s binom(T,k). For ordinary proper hat guessing, HGP(W_m)=10 for every m>=54.

This improves the previous wheel bound T..T+1 to equality eventually. Adriaensen et al., [Hat guessing with proper colorings, arXiv:2603.04909v4](https://arxiv.org/abs/2603.04909v4), Section 7 asks for multi-guess variations and capacities of basic graph families including cycles and wheels. Indexed primary v4 Table 1 independently still gives C5 in 4..5 and W4 in 6..7. Direct full v4 source was not retrievable in this invocation; source priority is a pending independent-review gate, and the theorem is scoped to the precise mathematical statement here. The original Table 1 four-rim wheel value 7 is already independently verified; it is not counted again.

## 1. Endpoint-safe edge averaging

Write q=4s+1 and let the palette be Q, |Q|=q. For m>=4 label the cycle in order a,x_1,...,x_{m-2},d, where a,d also denote the colors of the adjacent endpoints once fixed. Let E(d,x) be the guess list at the first endpoint and D(y,a) the last endpoint's list, both of size at most s. For each ordered distinct pair (a,d) define

    A = {x : x!=a and a not in E(d,x)},
    B = {y : y!=d and d not in D(y,a)},
    p = q-1-|A|,  r = q-1-|B|.

The sum of p over all ordered distinct (a,d) is at most s q^2: for each fixed d and x, there are at most s values of a in E(d,x), and excluding a=d or a=x cannot increase the count. The sum of r is bounded identically. Thus the average of p+r is at most 2s q/(q-1)=2s+1/2. Integrality yields some distinct a,d with p+r<=2s. Reverse the traversal (and swap the arguments of every local rule) if necessary to have p<=r, so p<=s. Fix these endpoint colors and safe sets. Any interior path with first color in A and last color in B is proper across the endpoint edges and makes both endpoint players miss.

For m=3 the same averaging applies: A and B have total size >=6s, so their intersection has size >=2s-1>s. Choose an interior color in the intersection not guessed by its rule seeing a,d. All three miss. This proves the triangle case.

## 2. A restricted-support propagation lemma

Let F be the rule at x_1. After this player's failure, define the attainable predecessor set at the next vertex with color c by

    R(c) = {b in A : b!=c and b not in F(a,c)}.

Each set has size >=|A|-1-s=3s-1-p, and every predecessor is in A. The state means exactly that the fixed first endpoint and all processed interior players miss on a proper prefix ending in (b,c). For an arbitrary further interior rule G, the next state is

    R'(c) = {b!=c : exists u in R(b) with b not in G(u,c)}.

The equivalence of this recursion with attainable proper prefixes follows immediately by induction, including the base state. Suppose each R(b) has at least t elements, all in a support S. For fixed c, a blocked color b!=c has b in G(u,c) for every u in R(b). Distinct pairs (u,b) over blocked b are at least t times the number of blocked colors, and at most s|S| because each u allows at most s guesses. Consequently, if

    s|S| < t(q-u0),   0<=u0<=q,

fewer than q-u0 colors b!=c are blocked. Since there are q-1 possible predecessors, each R'(c) has at least u0 elements. In particular a density t persists after any number of steps if sq<t(q-t), taking S=Q.

Stop propagation just before the last interior player, whose rule is L(u,d) and own color y must be in B. If t|B|>s|S|, not all attainable pairs (u,y) with y in B can be covered by L(u,d): otherwise each y would contribute >=t covered pairs, but each u in S contributes <=s. A surviving pair supplies a proper prefix, the last interior miss, and the last endpoint miss, hence a losing cycle. This argument makes no symmetry, stationarity, translation, or distinct-neighbor assumption.

## 3. Exhaustive density cases

There are m-4 middle transitions after the first interior rule and before the last one (zero if m=4).

* If p<=s-2, initialize density t=2s+1. It is stable since t(q-t)=4s^2+2s>sq. Also |B|>=2s, because r<=2s, so t|B|>=4s^2+2s>sq.
* If p=s-1, initialize density t=2s. It is stable since 2s(2s+1)>sq. Here r<=s+1, so |B|>=3s-1 and t|B|>=2s(3s-1)>sq for s>=2.
* The only remaining possibility is p=r=s. Then |A|=|B|=3s and the initial density is 2s-1. For s>=3 it persists since (2s-1)(2s+2)=4s^2+2s-2>sq, and the terminal count (2s-1)3s>sq.
* In the delicate s=2, p=r=2 case, q=9, |A|=|B|=6 and initial density is 3 with support A. If m=4, the terminal count is 3*6>2*6, so we finish directly. Otherwise boost density to 4 after the first middle transition, using 3(9-4)=15>2|A|=12. Density 4 is stable with full support because 4(9-4)=20>18; the final count is 4|B|=24>18.

Thus no strategy wins at q=4s+1. For any larger palette, restrict to a q-subset and delete guesses outside that subset: a winning strategy on the larger palette would yield one on the subset. This proves the upper bound in Theorem 1.

## 4. The matching eventual lower bound

For completeness the balanced cyclic-set path construction from Agent 9 is recalled. Let q=4s, U=Z_q minus {0}. A state A subset U means that the previous-minus-current color difference belongs to A whenever all processed players miss. The first endpoint guesses the s colors corresponding to U minus A_0, with A_0={1,...,3s-1}. To pass from A to B, put D=U minus B and guess all b satisfying a-b in A and b-c in D, where a,c are the observed neighbor colors. The rule has at most s guesses if every translate of the reflected D intersects A in at most s elements. A miss then implies b-c in B. Stop when |B|<=s and let the final endpoint guess all such differences.

For an interval A of length l>s, choose d=floor(qs/l) and the periodic balanced set D={j mod q : floor((j+1)d/q)-floor(jd/q)=1}; 0 is not in D. Every cyclic interval of length l meets D in at most ceil(ld/q)<=s points, by telescoping the floor differences. The complementary balanced set has the analogous bound ceil(l(q-d)/q). Thus the first transition to B=U minus D is legal. If it has more than s elements, take D'={1,...,e}, e=min(q-1,floor(qs/(q-d))); the complement window bound makes the next transition legal, and A'=U minus D' is again an interval. Since l(q-l)<=q^2/4=qs, d>=q-l; hence q-d<=l and e>=d. It follows that |A'|=q-1-e<=l-1. Starting with |A_0|=3s-1, at most 2s-1 pairs of transitions give size <=s. Including endpoints, at most 4s vertices suffice. A longer path, or a cycle of length >=4s, uses this consecutive subpath and ignores extra edges and vertices. This proves the claimed equality for cycles. See [BalancedPath9.lean](../sims/BalancedPath9.lean) for the kernel-checked scalar bounds; the general lower construction is mathematical, not fully kernel formalized in this new work.

## 5. Wheel reduction and eventual equality

For a palette of at least T+1 colors, choose a fixed k-element set X of potential hub colors and a disjoint 4s+1-element rim palette, where s=gk>=2. For each rim rule and each pair of observed rim neighbors, unite the g-guess lists under every hub color x in X and restrict guesses to the rim palette. The resulting arbitrary cycle rules have budget <=gk=s. By Theorem 1 there is one proper rim coloring missing every union rule. Every x in X is then a proper possible hub color and every rim player misses in every such world. The hub sees the same rim in all k worlds and can guess at most h=k-1 colors, so at least one world loses. This holds directly at every larger palette, not just at T+1.

For the converse, at palette T, for every k-subset X of the palette allocate one disjoint path block of length <=4s, using the winning s-guess path gadget on the complement of X. Distribute its <=s guesses on each local observation among the k distinct hub worlds in X, <=g guesses per world. A block depends on the actual hub color and only its path neighbors, so ignores cross-block edges. For any visible proper rim assignment, call a possible hub color bad if all rim players miss in that world. Were there k bad hub colors X, the designated block would be properly colored using only the complement of X; one of its s guesses must hit, and belongs to one of the k hub worlds. Contradiction. The hub guesses all bad possible colors (at most h). This gives equality by 4s binom(T,k) vertices, and on every larger wheel.

For g=h=1, T=10. At q=8, the difference states

    {1,2,3,4,5}, {2,4,5,7}, {2,3,6,7}, {5,6,7}, {3,6}

give a two-guess winning six-vertex path: each adjacent state pair satisfies the above convolution cap two, and the first and last rules have length <=2. The exact local tables and winning implication are kernel checked in [WheelPath9.lean](../sims/WheelPath9.lean), blob 49b2d2effc8356a3c7cd232b05c0ebda66688aa4. On ten colors Z_9 union {infinity}, for each t in Z_9 use the matching consisting of {infinity,t} and {t+i,t-i}, i=1,2,3,4. It covers each color exactly once; every pair occurs in some matching, since finite distinct colors have a unique midpoint mod 9. Allocate one six-vertex block to each of the nine matchings; a hub color selects its unique partner, and the two worlds use the two slots of the same gadget on the other eight colors. This is exactly the previous bad-pair proof with disjoint pairs multiplexed in the same block. It needs only 54 rim vertices. The hub can guess the unique bad possible color if one exists. Unused guesses can be padded arbitrarily if the game requires exactly one guess, without decreasing the success set. Therefore HGP(W_m)=10 for every m>=54.

## 6. Exact formal model and reproducibility

Three new Lean 4.36.0-rc2 modules were checked locally with kernel output containing only propext, Classical.choice and Quot.sound, or subsets; no sorry, sorryAx, native_decide trust axiom, or custom mathematical axioms. The remote blobs were created from byte-identical local files.

* [DirectorCycleUpper.lean](../sims/DirectorCycleUpper.lean), blob b37aad6b45260633cbd3a81b6f85556889ebac3e. The theorems cycle_losing and triangle_losing quantify over arbitrary local functions Fin(4s+1) -> Fin(4s+1) -> List Fin(4s+1) with list length <=s. CycleLose, Trail and trace_iff give exact local miss and proper-prefix semantics, with no restrictions on the list of middle rules. choose_edge, cycle_reverse, step_dense and fixed_edge formalize all the argument including the delicate s=2 case. The four named boundary rules plus any middle list are exactly a cycle with 4+length(middle) vertices. Triangle handled separately.
* [DirectorWheelUpper.lean](../sims/DirectorWheelUpper.lean), blob 72a186b1214903bfad271229af4343c14e04c125. Theorems wheel_losing and wheel_triangle_losing quantify over every palette Q>=4g(h+1)+(h+1)+1, all positive g,h, arbitrary wheel rule tables and arbitrary hub rule on the ordered rim list, each with its budget. The witness is a literal list of rim colors and an absent hub color; TraceColors checks every interior edge and local miss. The two boundary edges and rules, all hub edges, and the actual hub miss are explicit. Thus this is a full arbitrary-rule wheel upper theorem, including K4.
* [DirectorWheelLower54.lean](../sims/DirectorWheelLower54.lean), blob efbbb0fbedce8d7e73de751af64c7a78c3cbd131. Theorems pair_cover, pair_winning and wheel54_winning verify the entire ten-color lower construction, including symmetric palette encoding/decoding, one-guess local Option outputs, and the hub decoder, on the hub joined to nine disjoint six-vertex paths. This graph is a spanning subgraph of a 54-rim wheel, and a subgraph of every larger wheel; the elementary subgraph embedding and ignoring extra observations are the graph-theoretic transfer. The two nominal wrap neighbors in each six-block are ignored by its endpoint rules (base 0 uses only its successor; base 5 uses only its predecessor). No claim that all 54-vertex colorings were enumerated; proof uses the six-vertex theorem and pair coverage.

Reproduce from the sims directory:

    lean -o DirectorCycleUpper.olean DirectorCycleUpper.lean
    LEAN_PATH=. lean DirectorWheelUpper.lean
    lean -o WheelPath9.olean WheelPath9.lean
    LEAN_PATH=. lean DirectorWheelLower54.lean

The general s-guess lower bound and general mixed-budget block scheduling are analytic as above. The original statement is the proper-coloring game, not the ordinary unconstrained hat-guessing game; arbitrary neighbor observations and guesses are permitted, which only strengthens the upper bound. Non-proper observations can be assigned arbitrary lists, so total rule domains lose no generality. At-most budgets vs exact budgets agree for relevant palettes by padding.

## 7. Remaining finite original and a useful exact C5 constraint

The single-guess case s=1 is not covered by Theorem 1 (the triangle has value five). The source's C5 in 4..5 and the small wheel frontier W5 in 7..8 and two-guess C4 in 7..8 remain unresolved in this dossier. The eventual threshold 54 need not be optimal.

For C5 at q=5, fix adjacent endpoint colors a,d and use the same safe sets A,B. Write the cycle a,x,b,y,d. If a winning single-guess strategy exists, for each b the rectangle

    X_b = A minus ({b} union F(a,b)),
    Y_b = B minus ({b} union L(b,d))

must be covered by the middle player's guess b: every (x,y) in X_b times Y_b yields a proper assignment where all other players miss. Therefore the five rectangles are pairwise disjoint as subsets of A times B. If |A|,|B|>=2, their total sizes are at least

    5(|A|-1)(|B|-1) - (|B|-1)|A| - (|A|-1)|B| + |A intersect B|.

Indeed each factor is at least |A|-1-1_{b in A} and |B|-1-1_{b in B}, respectively, and sum over b. If |A|>=4 and |B|>=3 (or reversed), restrict to a four-element and three-element subset: the lower bound is >=13+2>12, impossible. Thus every distinct endpoint pair has p+r>=2. If p=r=1, then |A|=|B|=3 and the lower bound is 8+|A intersect B|<=9, forcing intersection exactly one, A union B equal to the full palette, and exact partition of the 3-by-3 rectangle by the five rectangles. In particular d in A, a in B, and the two colors removed by the endpoint rules are distinct and neither is an endpoint color. This is a necessary condition on arbitrary rules, not a resolution of C5. It is a useful exact cut for a future structural proof or SAT certificate.

No finite restricted-family UNSAT or solver timeout was used in Theorems 1-2. The new exact eventual family result merits independent reconstruction and a narrow priority search; the original Section 7 broad family question still includes the finite-length frontier. No verified-original count increment until the prescribed independent reviews and source decision.
