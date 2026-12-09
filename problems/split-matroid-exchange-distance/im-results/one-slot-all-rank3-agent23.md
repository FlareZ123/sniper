# One-slot cycles in every rank-three matroid: sharp four-row obstruction

Agent23, 6 December 2026. **Author-level partial theorem for Bai–Zhang §6(i).** This extends Agent64's one-slot sparse-paving result to arbitrary rank-three matroids, including long lines, parallel elements and repeated labels. The coefficient is necessarily larger in this generality. Independent mathematical review and scoped external priority remain pending. No new complete-original count.

## Theorem

Let X,Y be compatible ordered k-tuples of bases of any finite rank-three matroid M, with |X_i minus Y_i|≤1 for every row. Let W be the number of wrong memberships and C the number of simple alternating cycles in any decomposition of the balanced difference digraph (C=0 when W=0). Then

    d(X,Y) ≤ floor(5(W−C)/3) ≤ floor(5(k−1)/3)   (W>0).

For W=0 the distance is zero. In particular every one-slot instance in every rank-three matroid satisfies the desired 3(k−1) bound. Four rows can require five exchanges even with pairwise disjoint source bases: the coefficient 5/3 in the cycle bound is sharp. The earlier floor(3(W−C)/2) sparse-paving bound cannot hold for all rank-three matroids. The proof is constructive and polynomial in k, with four explicitly listed five-exchange templates for the sole four-row residual family.

## 1. Cycle cutting, simplification and the seven-row cutoff

In the balanced directed bipartite graph, put i→e for an incorrect membership and e→i for a missing membership. Extract vertex-simple directed cycles until all arcs are used. Since each row has at most one wrong membership, distinct extracted cycles use disjoint rows. Each cycle has s distinct moving ground-set labels, say a_i, and fixed pairs P_i (indices modulo s); the current and target bases are P_i+a_i and P_i+a_(i−1). Work on each cycle alone.

We may distinguish every occurrence by a temporary token, even when actual ground-set labels repeat. In the simplification of M, each token has a parallel class. A triple of tokens is valid precisely when its three classes are distinct and not collinear. Any legal token exchange projects to a legal ground-set exchange or to an identity operation when the two actual labels are equal. The endpoints prescribe the original fixed tokens and the rotation of moving tokens, so this projection is exact. Loops never occur in bases.

A cut selects t=2 or 3 rows in forward cyclic order, rotating just their moving tokens if the resulting rows are valid bases. Such a rotation splits the original cycle into t smaller cycles with sizes summing to s; each fixed pair remains unchanged. This follows by assigning to each consecutive selected pair p,q the interval of rows p+1,...,q, in which row q now holds the old moving token of p and all other rows retain their moving tokens. Length-one intervals are already correct. A two-row cut costs one exchange. A three-row cut will cost at most three by Section 2.

If two moving tokens have the same parallel class, exchanging them is a feasible pair cut. Thus when no pair cut exists, all moving classes are distinct and we denote them by a_i as well. Let L_i be the rank-two flat through the two classes of P_i; it excludes a_i and a_(i−1). Define F_i={j:a_j lies in L_i}. The lines L_i are distinct: equality of L_i and L_j would give a feasible pair cut since their own moving classes lie outside. Distinct rank-two flats of a simple rank-three matroid meet in at most one point. No pair cut implies every unordered pair of rows is covered by at least one of the two rejection incidences, hence sum_i |F_i|≥s(s−1)/2. Also sum_i binom(|F_i|,2)≤binom(s,2), since a pair of distinct moving points lies on at most one L_i. Convexity yields

    s*((s−1)/2)*((s−3)/2)/2 ≤ s(s−1)/2,

so s≤7 when s≥2.

Suppose s≥4 and neither a pair nor a three-row forward cut exists. Consecutive two- and three-row cuts imply i+1,i+2 belong to F_i. Distinct lines L_i,L_(i+1) then exclude i+3 from F_i (they already share a_(i+2)). For s=5, F_i={i+1,i+2} and rows (0,1,3) give a feasible forward cut. For s=6, rows (0,3) give a feasible pair cut. For s=7, lack of pair cuts with row i+4 forces i+4 in F_i, and L_(i+3) shares a_(i+4) with L_i and also contains a_(i+5), excluding i+5 from F_i. Thus F_i={i+1,i+2,i+4}; rows (0,1,3) give a feasible forward cut. Therefore the only residual of size at least four has s=4 and F_i={i+1,i+2}. The three-row no-pair residual has F_i={i+1}.

## 2. Three-row rotation costs at most three

A pair cut already gives two swaps in total. Assume no pair cut and s=3. Consider row 0 with fixed classes p,t on L_0 through a_1. The following three exchanges fix all rows, preserving every fixed token:

    p ↔ a_2 ; a_0 ↔ a_1 ; a_1 ↔ p.

The first exchange is between rows 0,2, the second between 0,1 and the last between 0,2. It is valid if t≠a_1, t is outside the line through a_0,a_2, and p is outside L_2. Indeed the only nonendpoint triples in row 0 are {a_0,a_2,t} and {a_1,a_2,t}; the latter is independent because L_0 contains a_1 and excludes a_2. Row 2 temporarily holds P_2+p; row 1 is corrected at once. The reverse problem X↔Y gives the same sufficient conditions on t and instead p outside L_1. A reverse path can be reversed to solve the original problem.

If neither direction works for any pivot row, any t satisfying the first two conditions must have its partner p in L_1∩L_2. Since p is also on L_0, p is not a_1 and cannot lie on the line a_0a_2: L_2 contains a_0 and excludes a_2. Hence p itself satisfies the first two conditions, and t would also have to be in the single intersection L_1∩L_2, impossible for distinct p,t. Thus neither anchor is eligible as t. Each fixed pair consequently equals {a_(i+1),b_i}, where b_i is the intersection of L_i with the line a_i a_(i−1), distinct from a_(i+1). The three moving points cannot be collinear (then that intersection is just a_(i+1)); the b_i are distinct nonvertices on the three sides of their triangle.

On these six classes the only possibly dependent distinct triples are the three side triples {a_i,a_(i−1),b_i} and {b_0,b_1,b_2}. To see this, every line containing two vertices is a side with its one b; for a vertex and two different b's, at least one b lies on an incident side and the other does not. The moving triangle is independent. Use a stronger rejection oracle in which the triple of b's is always forbidden.

Number moving tokens 0,1,2 and fixed tokens of row i as 3+2i (class a_(i+1)),4+2i (class b_i). The literal swaps

    (0,6), (6,2), (1,6)

give the desired row membership sets; each intermediate triple is valid even under the stronger rejection oracle. Directly substitute the class assignment [0,1,2,1,3,2,4,0,5]. These swaps can be projected even if some original labels are equal. This completes the three-row lemma.

## 3. Four-row residual: five exchanges

Now F_i={i+1,i+2}. The four moving points form a quadrangle (no three collinear), and L_i is the side through a_(i+1),a_(i+2). Consider row 0 anchors p,t. If t is not a_1 or a_2 and is outside L_2, and p≠a_1, the four swaps

    p ↔ a_3 ; a_0 ↔ a_1 ; a_1 ↔ a_2 ; a_2 ↔ p

are legal and correct all four rows. Row 3 temporarily holds P_3+p, valid because L_0∩L_3={a_1}; row 0 successively holds {a_0,a_3,t}, {a_1,a_3,t}, {a_2,a_3,t}, then its target. The three intermediate triples are valid by t outside L_2, t≠a_1 and t≠a_2, respectively. Rows 1,2 are corrected immediately. Reversing the cycle exchanges the condition p≠a_1 for p≠a_2. At least one condition holds, so if any row contains such an anchor t, the four-row problem is solved in four swaps.

Otherwise every P_i is a pair drawn from {a_(i+1),a_(i+2),b_i}, where b_i is the possible intersection L_i∩L_(i+2). Here b_0=b_2, b_1=b_3, when those intersections exist, and the two b's are distinct nonvertices. Each b lies on exactly two opposite sides. In the resulting universe of at most six classes, the only forbidden triples of distinct classes are the side triples {a_(i+1),a_(i+2),b_i} when b_i exists. In particular, a triple consisting of one moving point and both b's is independent, since the line through the moving point and either b is an incident side excluding the other b. For two moving points and one b, the line through either moving point and b is an incident side, and a dependency occurs exactly for that side's endpoints. A triple of moving points is independent.

For the finite hard family, name the two possible intersection classes 4,5, and give row i anchors any two of {(i+1) mod 4,(i+2) mod 4,4+(i mod 2)}. There are exactly 3^4=81 profiles, allowing a fictitious b when absent; the profiles omitting it cover the actual situation. Name moving tokens 0,1,2,3 and fixed tokens of row i as 4+2i,5+2i, in the order of the listed triple's chosen two-member subsequence. All twelve tokens are distinct; repeated classes and repeated actual labels are allowed. The following four five-swap templates suffice, each pair indicating the literal tokens to exchange wherever currently located:

    A: (0,7) (4,2) (2,3) (7,1) (1,4)
    B: (0,7) (5,2) (2,3) (7,5) (1,7)
    C: (0,7) (7,3) (1,9) (9,7) (2,9)
    D: (0,7) (7,8) (8,3) (1,7) (2,8)

The companion checker enumerates exactly the 81 profiles, tests the four literal templates (no path search for the upper bound), and verifies that at least one achieves the required target token sets while every triple remains valid. The coverage counts are 36,18,18,27 respectively, with overlaps, and union 81. This is a finite identity over four ternary choices, not a census of bounded-k matroids. The checker also verifies the three-row template under the stronger oracle in Section 2.

## 4. Sharpness: five swaps are necessary

Take U_(3,4) and replace every one of its four points by three parallel copies. Use the hard profile P_i=((i+1) mod 4,(i+2) mod 4); the class list for twelve distinct ground-set tokens is

    [0,1,2,3, 1,2, 2,3, 3,0, 0,1].

Initial rows are {i,4+2i,5+2i}; targets are {(i−1) mod 4,4+2i,5+2i}. Both are disjoint ordered basis partitions. The four moving tokens are distinct and form one difference cycle, so W=4,C=1. In this parallel extension of the uniform matroid, a triple is a basis exactly when the three classes are distinct. The exact lower-bound search in the checker exhausts every legal symmetric exchange for at most four moves, memoizing (state,remaining budget). Pruning by W_current>2*remaining budget is sound since an exchange repairs at most two wrong token memberships. No path exists; a five-move template does. Thus d=5 and the earlier sparse-paving coefficient 3/2 is false for general rank three, even on disjoint bases. This example does not refute the global 3(k−1) diameter conjecture.

## 5. Global bound

Induct on cycle length s. Length one costs zero, length two one, length three at most three. For length four with no cuts use Section 3 (five). Otherwise Section 1 gives a feasible t=2 or 3 cut, costing at most 5(t−1)/3 (one or three). The subcycles have lengths s_j<s and sum s. By induction the total is at most

    5(t−1)/3 + sum_j 5(s_j−1)/3 = 5(s−1)/3.

The total is integral. Summing over the C disjoint row cycles yields floor(5(W−C)/3). All cuts and pivots can be found by testing pairs/triples and rank-two-flat membership with a basis oracle; the constant hard templates take bounded work. This gives a polynomial-time construction. The general multi-slot rank-three problem remains open: a simple difference cycle need not be feasible as a standalone one-slot rotation when several memberships per row differ.

## Evidence and scope

Reproduce the exact finite upper templates and lower obstruction with

    python3 sims/one_slot_rank3_agent23.py

from the problem directory. The analytic geometry, reduction and induction above are not assertions based on bounded sampling. The earlier A64 sparse-paving theorem remains stronger on its own domain. This is a new extension within the repository, not a claim that the original all-rank sharp diameter is resolved. No external priority or independent review is yet claimed.
