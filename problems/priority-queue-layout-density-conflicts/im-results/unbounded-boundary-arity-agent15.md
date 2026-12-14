# Unbounded one-sided projection arity and indispensable pins

Agent 15, 2026-12-14, issue [#4042](https://github.com/FlareZ123/sniper/issues/4042).
Author-level companion to [the two-literal boundary theorem](uniform-palette-boundary-agent15.md). No unrestricted complexity classification or original count.

## Conclusions

1. For every integer k>=1, a connected represented grounded-L cactus on 7k+2 vertices has k independent binary prefix terminals whose exact existential extension relation is Boolean OR (all 2^k assignments except all zero). Hence no fixed arity bounds the direct one-sided projection relation, even at treewidth two, maximum degree four, and with only two binary palettes on all nonterminal wire vertices. Furthermore its exact projected word language on retained prefix and suffix terminals requires at least 2^k deterministic states at their anchor cut. These are limitations of explicit bounded-arity elimination and ordered deterministic automata, not a hardness theorem or a barrier to tree/stack decomposition. The graph is NOT an upper-ideal instance.
2. Even under an independent local upper ideal P, with unary-stable full lists and each connected B component a three-vertex path using two palette types, there are feasible k-literal prefixes for which every pin is indispensable to the exact residual suffix language. This refutes any extension of the earlier uniform-palette two-literal memory theorem using a fixed number of original prefix literals. It does NOT prove exponentially many distinct complete prefix states or unbounded projection arity within the upper-ideal class; the broader A55 common-alternative algorithm still applies.

Both statements are explicit universal constructions. The first uses nested, not crossing, private wires; it does not contradict the prior independent-crossbar obstruction.

## 1. Cactus with a k-ary clause

Indices i=0,...,k-1, and j=0,...,k+1. Vertices are A_i,L_i,X_i,Y_i,W_i,Z_i and R_j. Use distinct integer anchors x, heights h and inclusive reach e. The rank edge condition is x(u)<x(v)<=e(u) and h(u)<h(v).

| Vertex | Anchor x | Height h | Last reach e |
|---|---:|---:|---|
| A_i | 3(k-i) | i | x(X_i) |
| L_i | 3(k-i)+1 | k+i | x(L_i) |
| X_i | 3(k-i)+2 | 6k+2i+2 | x(Z_i) |
| R_0 | 3k+3 | 4k | x(R_1) |
| Y_i | 3k+4+4i | 2k+i | x(W_i) |
| R_(i+1) | 3k+5+4i | 4k+i+1 | x(R_(i+2)) |
| W_i | 3k+6+4i | 3k+i | x(Z_i) |
| Z_i | 3k+7+4i | 6k+2i+3 | x(Z_i) |
| R_(k+1) | 7k+5 | 5k+1 | x(R_(k+1)) |

All anchors and heights are distinct; reaches are at least the anchors. Thus the original order is the reversed input blocks (A_i,L_i,X_i), R_0, increasing output blocks (Y_i,R_(i+1),W_i,Z_i), R_(k+1). All L_i precede all R_j.

The entire edge set is exactly, for every i,

    A_i L_i, A_i X_i, X_i Z_i,
    Y_i R_(i+1), Y_i W_i, W_i Z_i, R_(i+1) Z_i,

and the path edges R_j R_(j+1) for 0<=j<=k.

To see the absence of other edges, A_i stops within its own block, L_i stops immediately, and X_i passes later input blocks with smaller heights, all low suffix vertices and Z_j with j<i of smaller heights, ending at Z_i of larger height. Y_i reaches W_i via R_(i+1); W_i reaches only Z_i. Every interior R has higher height than the passed W and next Y, lower than its own Z and the next R; it reaches exactly to the next R. R_0 passes only a lower Y before reaching R_1. Z_i and the final R have no outgoing reach. The universal Lean edge theorem in the companion checks all constructor pairs.

The path on R vertices has a private square R_(i+1)-Y_i-W_i-Z_i-R_(i+1) attached at each interior vertex, and a private pendant path Z_i-X_i-A_i-L_i. This is a connected cactus (maximum degree four, treewidth two, bipartite).

### 1.1. Exact wire relation

Give A_i and L_i palette {0,1}; give X_i,Z_i,W_i,Y_i palette {1,2}; leave interior R_j full. The endpoint lists are set below. Write l_i and r_i for colors on L_i and R_(i+1). If l_i=0, then A_i=1, X_i=2, Z_i=1, W_i=2, Y_i=1, so r_i must avoid 1. If l_i=1, A_i=0, X_i can be either 1 or 2, and Z_i,Y_i both take the opposite color, W_i the X_i color. Any r_i in {0,1,2} is achievable. Thus eliminating the private wire gives exactly

    l_i=1 OR r_i!=1.

No other L/R pairs interact via B; all wires are independent once L and R are assigned. This is an exact decision projection, not constant extension multiplicity.

### 1.2. A long minimal forbidden prefix

Set R_0=0 and R_(k+1)=2(1-((k+1) mod 2)), the opposite of the endpoint forced by alternating colors 0,2 along the k+1 path edges.

If all l_i=0, every interior R is restricted to {0,2}. Adjacent colors must alternate from R_0, and the final fixed color is impossible. Conversely, if any l_i=1, assign R_(i+1)=1 and color the left and right segments by alternating 0,2 starting from their respective fixed endpoints. This satisfies every path edge and every wire relation, regardless of the other inputs. Therefore the exact relation is the single positive k-clause. Every strict-subset projection is the full Boolean cube. No conjunction of constraints each inspecting a proper subset of the k original terminals can represent this relation. This is a direct projection obstruction, not a claim that one cannot encode the long clause by existential ternary constraints.

For k>=3 the relation is not majority-closed (take three assignments with a single 1 at three different indices); even existential 2-CNF is impossible. This supplements the ten-vertex upper-ideal counterexample from the earlier checkpoint, which establishes the failure already with one hidden full variable and independent upper ideal.

### 1.3. Exponential width of an ordered deterministic automaton

Eliminate private B wires, retain the L and R words in their inherited anchor order (with the fixed endpoint letters if desired). For any input pattern b and any i, consider the complete suffix word that has color 1 exactly at R_(i+1), with the other R colors alternating 0,2 from the appropriate endpoints. By the wire relation this word extends b iff b_i=1. Hence the 2^k input patterns have pairwise distinct residual suffix languages. Any deterministic layered automaton recognizing the exact projected word language has distinct states for all these prefixes at the cut: if two led to the same state, every continuation would have the same acceptance outcome. It needs width at least 2^k = 2^((n-2)/7). This concerns that prescribed one-way order, not a nondeterministic automaton, a pushdown/stack summary, a different variable order, or general polynomial decision.

## 2. Upper-ideal family with arbitrarily many indispensable pins

Use k>=1, i=0,...,k-1, vertices A_i,L_i,X_i,Y_i,R_i. Set

| Vertex | Anchor x | Height h | Last reach e |
|---|---:|---:|---|
| A_i | 3(k-1-i) | 4i+1 | x(X_i) |
| L_i | 3(k-1-i)+1 | 4k+2i+1 | x(L_i) |
| X_i | 3(k-1-i)+2 | 4i+2 | x(Y_i) |
| Y_i | 3k+2i | 4i+3 | x(R_i) |
| R_i | 3k+2i+1 | 4k+2i+2 | x(R_i) |

All anchors and heights are distinct, reaches legal. The exact edges are A_i L_i, A_i X_i, X_i Y_i, Y_i R_i, and X_i L_j, X_i R_j for every j<i. Indeed X_i passes lower B heights for smaller indices, all later high L_j and the earlier high R_j, stopping at Y_i. All P={L_i,R_i} heights exceed B heights, and P is independent. The B components are disjoint paths A_i-X_i-Y_i. Give A_i palette {0,1}, X_i,Y_i palette {1,2}, and all P full lists (prefix input tests use 0/1).

Every individual P literal extends to B. For L_i=0 choose A_i=1,X_i=2,Y_i=1; for L_i=1 choose A_i=0 and pin X_j=2 for every j>i; for L_i=2 choose X_j=1 for every j>i and A_j=0 there. Other choices on unpinned components are free. For R_i=1 or 2, choose Y_i opposite that color, and X_j opposite that color for j>i, with A_j=0 to allow either X_j. R_i=0 is neutral on its B neighbors. Thus the family is unary-stable in the A107 sense. It is also a common-alternative instance in A55's sense (shared color 1).

Pin every L_i to 0. This forces A_i=1,X_i=2,Y_i=1 for all i, so no R_i can use 1. A feasible complete extension is all R_i=0. Now remove just the pin at i, set L_i=R_i=1, A_i=0,X_i=1,Y_i=2, and retain all other baseline colors. This is proper: every cross edge from X_j with j>i has color 2 at X_j and color 1 at its newly flipped high neighbor; every cross edge from X_i to smaller index has neighbor color 0. Other cross edges have colors 2 and 0. All private edges are proper. The suffix word with only R_i=1 thus extends the reduced prefix but not the original prefix. Any proper subset of the k pins omits an i, so cannot preserve the residual language.

This is unbounded *subset memory* even though the full prefix is feasible. It does not imply exponential distinct residual languages; a more abstract summary can combine information from many pins. It rules out a fixed number of actual prefix literals as universal representatives in this mixed-palette class, without ruling out A55's polynomial grammar.

## 3. Evidence and status

[UpperBoundaryClause15.lean](../sims/UpperBoundaryClause15.lean) checks the exact rank edges for both arbitrary-size families, the exact private-wire color relation, the parity-path OR equivalence, the second family's upper-ideal and independence conditions, universal properness of all baseline/single-flip witnesses, and baseline wire forcing. All nine printed theorems pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only propext, Classical.choice and Quot.sound (subsets per theorem). The interpretation of the edge lists as graphs, scopes of the lower bounds, unary stability and residual-language counting are analytic.

[upper_boundary_clause15.py](../sims/upper_boundary_clause15.py) checks exact geometry for k=1..100 in both constructions, the local wire table, 8190 complete input patterns for k=1..12 (exact path DP and every suffix distinguishing witness), and 5050 upper-ideal single-flip witnesses plus baselines. All pass Python 3 standard library.

The prior A107 literal crossing matching and A121 crossing-wire obstruction concern distinct crossing signals. This construction uses nested wires, so it leaves those results intact. A55's common-alternative grammar and our earlier uniform-palette theorem are not contradicted. We establish precise limitations of fixed-arity terminal elimination and ordered deterministic state enumeration, not a new lower bound on decision complexity. External priority and independent review remain pending. The unrestricted three-page recognition question is unchanged.
