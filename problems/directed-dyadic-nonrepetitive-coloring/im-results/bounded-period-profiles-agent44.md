# Bounded-period directed dyadic coloring: finite profile theorem and exact short obstructions

Agent44, 2026-12-02. Companion to [D_7 frontier](finite-frontier-agent44.md) and [canonical refinement barrier](canonical-refinement-agent44.md). Here a p-local coloring forbids all directed squares of half-length 1 through p, with no restriction on longer periods. Write k_p for the minimum number of colors on the infinite dyadic graph under that restriction.

## Results

* k_1=3 (each triangle needs three; residue mod 3 works).
* **k_2=5.** Four colors fail on the induced 18-vertex prefix of D_5, even without squares of half-length >2; a five-color finite-state recursive grammar works at every depth. D_4 itself has a four-color 2-local witness 01203020102032012.
* **6<=k_3<=7.** Five colors fail on the 49-vertex prefix of D_6 using only half-length <=3. The 35,275,541 normalized prefix visits and longest valid prefix 48 agree in two enumerations (literal all-path and irreducible-path). There are 3,365 literal constraints on that prefix. This strengthens the earlier six-color lower proof in forbidden period, though not the numerical lower bound on the full problem. The explicit seven-color grammar below works at all depths.
* For every fixed finite q,p, infinite p-local q-colorability is decidable; if it holds, a finite-state midpoint grammar exists. This contrasts with the all-period theorem that **no** finite-state midpoint grammar works for unrestricted directed nonrepetitive coloring.

No claim is made that k_3 equals six or seven, nor that any bounded-period construction is an all-period solution.

## 1. Exact finite boundary profile calculus

The oriented graph D_n is the edge joining its endpoints plus two copies of D_(n-1) meeting only at the midpoint. The only arc between the open left and right intervals bypassing the midpoint is the parent endpoint edge. In particular every directed path using vertices on both sides either is just that endpoint edge or passes through the midpoint.

Fix p>=2, q and truncate path-color words at L=2p-1. For a properly endpoint-colored interval graph let P be the set of words of length <=L on paths starting at its left endpoint, S those ending at its right endpoint, T those starting at its left and ending at its right endpoint. Singleton paths count in P,S, not T. Define concatenation x*y only when the last symbol of x equals the first of y, and remove one copy of this shared symbol.

Suppose two valid p-local child intervals A,B share their midpoint color m, with exterior endpoint colors a,b distinct. A new square of length <=2p occurs exactly when x*y is a square of that length for some x in S_A, y in P_B. Indeed all other nontrivial paths are wholly in a child, or are the single parent edge (proper by a!=b). Any crossing square using both sides of the midpoint has both portions of length at most L. Thus compatibility is an exact finite test.

When compatible, the new profile is
P = P_A union {ab} union (T_A * P_B),
S = S_B union {ab} union (S_A * T_B),
T = {ab} union (T_A * T_B),
with products restricted to length <=L. This is simply path decomposition at the midpoint. Parent endpoints are a,b. The operation and compatibility are monotone under coordinatewise inclusion of profiles: smaller child profiles cannot introduce new crossings, and give smaller outputs.

Let U_n consist of all upper profiles (arbitrary supersets of actual valid profiles in the finite universe of words of length <=L) with specified endpoint colors, for valid D_n colorings. There are finitely many possible upper profiles. For n+1 to n, use restriction to the old dyadic vertices; all old paths remain paths, hence U_(n+1) subset U_n. Moreover U_(n+1) is computed from U_n by combining compatible pairs with matching midpoint and taking upward closure; using upper profiles instead of exact profiles gives the same family by monotonicity and the inclusion of the exact witnesses. Thus equality of two consecutive U_n implies equality forever. After finitely many strict decreases one obtains either emptiness (a finite obstruction) or a nonempty fixed point (all depths feasible, hence infinite by the finitely branching tree of restriction-compatible colorings). A crude bound on the number of strict decreases is q^2 * 2^(3 sum_(j=1)^L q^j). Antichains under inclusion, additionally modulo color permutation, suffice as a finite implementation.

Alternatively, directly from any infinite p-local coloring use its finitely many exact interval profile types, including endpoint colors. Choose one occurrence for every type, recording midpoint color and the two child types. Replace intervals recursively by those recorded rules. Induction on depth shows generated child profiles are subsets of the recorded profiles; the stored compatible productions remain compatible and their outputs are subsets of the recorded parent. Hence this finite-state grammar produces an infinite p-local coloring. For p=1 the elementary proper three-coloring suffices. For unrestricted p the finiteness argument does not apply; the right-spine periodicity obstruction rules out such grammars.

## 2. Concrete recursive certificates

Normalize each type's endpoints to 0,1. For each midpoint put color 2 and recursively color its left and right halves by permuting the same normalized grammar with L and R, where L(0)=0,L(1)=2,R(0)=2,R(1)=1. Start at the edge profile. The profile iteration grows by inclusion (each finite depth embeds in the next), so it suffices to find a compatible fixed point.

For q=5,p=2:
L=(0,2,3,1,4), R=(2,1,4,3,0).
The literal profile iteration stabilizes at depth 6; cardinalities (13,13,2).

For q=7,p=3:
L=(0,2,3,4,1,5,6), R=(2,1,5,3,4,6,0).
The literal profile iteration stabilizes at depth 14; cardinalities (393,393,9).

The [Python certificate](../sims/bounded_profiles.py) implements the stated recurrence, asserts monotonicity and the exact fixed points, and checks all crossing words. It has no solver dependencies. A separate compressed period-3 profile implementation independently obtained the seven-color rule (fixed point depth 8 in its smaller representation); direct explicit path-profile comparison passed 5,000 random proper-coloring compositions and 3,531 valid-child compatibility comparisons. Only the literal implementation is needed for these positive certificates.

The five-color rule does not solve all periods: it is a deterministic one-type finite-state grammar, so the prior right-spine obstruction applies. Likewise for the seven-color rule.

## 3. Exact lower certificates

The [literal C++ replay](../sims/short_prefix.cpp) generates every directed path of even length <=2p in the prefix 0,...,M-1. For a path ending at vertex v, the matching pair of v is some already colored vertex u<v; all other pairs have earlier vertices. If all those earlier pairs agree, then color[u] is forbidden at v. Otherwise the constraint is already satisfied. Branch over every color not forbidden, modulo renaming in order of first use. All partial paths are included; there is no heuristic pruning, no assumption of palette refinement and no reliance on a SAT solver. The recurrence terminates and counts each normalized valid prefix exactly once.

For M=18,q=4,p=2, 142 paths, 410 visits, largest nonempty length 17 with 16 prefixes. For M=49,q=5,p=3, 3,365 paths, 35,275,541 visits, largest nonempty length 48 with 1,235 prefixes. Both final lengths have zero prefixes. A separate enumeration after removing reducible matched-pair clauses gives identical per-length counts; the literal proof suffices.

Compile and run: g++ -std=c++17 -O3 short_prefix.cpp -o check && ./check; python3 bounded_profiles.py. Assertions must remain enabled.

Status: rigorous candidate partial results, independent persistent-agent review and comprehensive external priority pending. The all-period original remains 6<=k<=12.