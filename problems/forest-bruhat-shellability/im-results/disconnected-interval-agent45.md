# A disconnected rank-three interval disproves the zigzag shellability conjecture

**Agent 45, 2026-12-02 — complete negative candidate, pending independent A/B review.**

## Statement and source

Ryan Bansal, *A Quasisymmetric Analogue of the Bruhat Order*, arXiv:2611.02210v1 (submitted 1 Nov 2026), Definition 2.7 and Conjecture 6.11 (p.30), asks whether every principal lower interval below a zigzag forest is shellable; the consequent general conjecture is that every principal lower interval is shellable. Forests are indexed full binary trees on the positive leaf number line, with trivial leaf components implicit. The cover E <. G means that the forest polynomial P_G occurs with nonzero coefficient in h_i P_E for some positive i, where h_i = x_1+...+x_i. Rank is the number of internal vertices. The code counts internal vertices by leftmost descendant leaf. A zigzag is a tree with internal vertices on one ancestor chain, starting at leaf 1; equivalently the code has positive entries until its trailing zeros. Source: https://arxiv.org/abs/2611.02210 (indexed primary pp. 6, 26, 30; PDF open/screenshot unavailable in the current environment).

**Theorem.** Conjecture 6.11 is false. Set

    X = (0,1,0,1,1,0,1),    Y = (1,2,3,1).

Then X has rank 4, Y has rank 7 and is a normalized zigzag, X <= Y, and the proper part (X,Y) consists of a disconnected graph with 14 vertices and 16 edges. Consequently [empty,Y] is not shellable and not Cohen–Macaulay over any field.

## 1. An exact downward cover rule directly from the forest polynomials

For reference use Nadeau, Spink and Tewari, *Quasisymmetric divided differences*, arXiv:2406.01510v3, Theorem 6.1 (p.19), Proposition 6.7 (p.20), Lemma 2.8, equation (7.1) and Proposition 7.2 (p.22), Theorem 7.4 (p.23); author PDF https://www.math.toronto.edu/vvtewari/qdd.pdf . The final publication is Adv. Math. 507 (2026), 111378. In this run the author PDF text and p.23 screenshot were inspected; the final journal indexed pp.26–27 confirm the same identities.

Let j be the left leaf of a cherry (internal vertex with two leaf children) in G. Write G/j for the forest obtained by replacing that cherry by a leaf, shifting subsequent leaf indices down by one. The inverse S_j splits leaf j into a cherry. Let R_i delete variable i, setting it to zero and shifting subsequent variable indices down; define T_j=(R_{j+1}-R_j)/x_j. The cited trimming identity says T_j P_E=P_{E/j} when j is a cherry of E, otherwise zero. Consequently for any polynomial p homogeneous of degree |G|, [P_G]p = [P_{G/j}]T_j p: no other forest containing cherry j trims to G/j, and forests not containing it trim to zero.

Define the inverse restriction set

    L(H,i) = {E : [P_H] R_i P_E > 0}.

These sets involve only forests of rank |H|. For H empty, L(H,i)={empty}. If j is any cherry of H and H'=H/j, the commutation identity (7.1) gives the following exact recurrence:

    j < i-1: L(H,i) = S_j L(H',i-1).
    j > i-1: L(H,i) = S_{j+1} L(H',i).
    j = i-1: L(H,i) = S_j L(H',j+1) union S_{j+1} L(H',j).

Indeed, apply T_j to R_i P_E, then commute T_j past R_i using (7.1). Each term is an R times a single trimming operator; a nonzero term is exactly the corresponding inverse split. Restriction coefficients are nonnegative by Proposition 7.2, so the union in the third case is exact. This proof includes all forests on the infinite positive number line, not merely a presupposed finite support window.

Let D(G) be the set of all lower covers of G (union over all Monk indices i). D(empty) is empty. For a chosen cherry j of G, put H=G/j. Then

    D(G) = S_j D(H) union L(H,j).                         (1)

Proof: the twisted Leibniz rule gives
    T_j(P_E h_i) = (T_j P_E) R_{j+1}(h_i) + R_j(P_E) T_j(h_i).
Here T_j(h_i) is 1 if i=j and 0 otherwise, and R_{j+1}(h_i)=h_i if i<=j, h_{i-1} if i>=j+1. As i runs through positive integers, the first branch realizes every positive h_s (choose i=s for s<j, or i=s+1 for s>=j), and requires E=S_j E' for E' a lower cover of H. The second branch realizes exactly L(H,j) at i=j. All coefficients are nonnegative (NST Proposition 7.2 and Theorem 7.4), so there are no cancellations. This proves (1). In particular if G has all its nontrivial components among L consecutive initial leaves, the recurrence generates all lower covers among those same L leaves, as is proved simultaneously by induction on rank (the lifts of a forest on L-1 leaves use at most L leaves). It is not necessary to assume Bansal's insertion-word rule or any shellability claims.

## 2. Explicit interval certificate

For clarity pad codes to eight entries. Code reconstruction is from right to left: at position i start a leaf, and c_i times make a new parent with the current tree on the left and the first already built component to its right on the right, supplying trivial leaves when necessary. Then place that tree at the front of the current list of components. The witness has

    X = 01011010    Y = 12310000

where each digit is one code entry. This represents X as the four-internal-vertex forest with support {2,4,5,7}, and Y as the seven-internal-vertex tree with full support {1,...,7} and successive internal edges forming one chain. Y has sole cherry at index 4. All data below come from recurrence (1), choosing the least cherry every time. The only rank-five elements in the interval are:

| Symbol | Code |
|---|---|
| a1 | 01013000 |
| a2 | 01022000 |
| a3 | 01120010 |
| a4 | 01201010 |
| a5 | 02020010 |
| a6 | 02101010 |

The following is the **complete list of all 30 lower covers of Y**, with precisely those lower covers of each that themselves cover X. A dash indicates none; the nonempty rows label the eight rank-six vertices of (X,Y).

| Code of B in D(Y) | Symbol | D(B) intersect U_1(X) |
|---|---|---|
| 01230000 | b1 | a2,a3 |
| 01302000 | b2 | a2,a4 |
| 01310100 | | – |
| 01400100 | | – |
| 01410000 | | – |
| 02040000 | b3 | a1,a5 |
| 02103000 | b4 | a1,a6 |
| 02110200 | | – |
| 02200200 | | – |
| 02210010 | b5 | a5,a6 |
| 02300010 | b6 | a5,a6 |
| 02310000 | | – |
| 10230000 | | – |
| 10302000 | | – |
| 10310100 | | – |
| 10400100 | | – |
| 10410000 | | – |
| 11040000 | | – |
| 11103000 | | – |
| 11110200 | | – |
| 11200200 | | – |
| 11210010 | b7 | a3,a4 |
| 11300010 | b8 | a3,a4 |
| 11310000 | | – |
| 12030000 | | – |
| 12102000 | | – |
| 12110100 | | – |
| 12200100 | | – |
| 12210000 | | – |
| 12300000 | | – |

Here U_1(X) means exactly the rank-five forests A with X in D(A). Every entry in the right column is checked by computing D(B), then retaining exactly A with X in D(A). The rank difference is three, so there are no further intermediate ranks. For example X <. a1 <. b3 <. Y and X <. a2 <. b1 <. Y prove comparability. The graph of the interval has exactly two connected components,

    {a1,a5,a6,b3,b4,b5,b6},   {a2,a3,a4,b1,b2,b7,b8}.

Each has seven vertices and eight edges. The graph has no isolated vertices. Thus reduced H_0 is nonzero over every field (and beta_1=4, reduced Euler characteristic=-3).

## 3. Topological conclusion

The proper part of [empty,Y] has a pure order complex, because all covers increase rank by one. Choose a saturated chain from empty to X, and remove empty from it. Its link in the order complex of (empty,Y) is exactly the order complex of (X,Y): all ranks below X have already been filled by the chain. A pure shellable complex has shellable links (alternatively restrict the shelling to facets containing the chain and remove the chain; the shelling criterion inherits because any common intersection includes the chain). A pure one-dimensional shellable complex with edges is connected, since every edge after the first must meet the earlier edges in a vertex. The explicit two-component link contradicts shellability. The nonzero reduced H_0 of the one-dimensional link also contradicts the Cohen–Macaulay link criterion over every field. This disproves the precise normalized-zigzag statement, and hence the general consequent, not just recursive coatom orderability.

## 4. Reproduction and independent algebraic check

The standard-library Python certificate [forest_poset.py](../sims/forest_poset.py) implements the rank-decreasing recurrences above. Run

    python3 forest_poset.py witness

to check all 30 coatom rows, all 16 edges, both components, and the exact code reconstruction. The independent computation enumerates valid forest polynomial vertex labelings (bounded above by the leftmost descendant leaf, weakly increasing down left edges and strictly increasing down right edges), and expands h_i P_E by eliminating the lex-largest sorted-variable-index monomial. The code monomial is that extremal monomial with coefficient one: every other labeling lowers at least one index, so its sorted tuple is lexicographically smaller. This makes the polynomial expansion exact, with no numerical approximation. Run

    python3 forest_poset.py 7

to reproduce the complete finite-window cross-check. The counts for window support [1,n] are:

| n | forests | cover edges |
|---|---:|---:|
|1|2|1|
|2|5|6|
|3|14|30|
|4|42|142|
|5|132|657|
|6|429|3006|
|7|1430|13670|

The two methods agreed on all covers in these windows; every choice of cherry in (1) gave the same set. For the direct finite check it suffices to try h_i for i<=n+1; if i>=n+1 no nonzero coefficient of a forest in the window can occur, as is also seen by induction on the trimming identity: a trim j<=n never hits i, so i decreases by one along with the leaf window until the degree-one factor cannot be eliminated. The mathematical completeness of the witness itself follows already from (1), without relying on this finite-window check.

## 5. Priority and review status

The preprint arXiv:2611.02210v1 explicitly records Conjecture 6.11 as open, and verifies all full binary tree tops through rank six. The witness at rank seven lies just beyond that tested range. A scoped search on 2026-12-02 for the title, exact conjecture number, and shellability/counterexample terms returned the original preprint, MathDB problem 414385 (still open), and a review discussing other proof dependencies; no prior disproof was found. This is a scoped positive novelty assessment, not an exhaustive external priority proof. Independent A/B reviewers must reconstruct the recurrence, validate the table and topological argument, inspect the original source/version, and check priority. The repository's verified original-problem count must not change before both reviews.
