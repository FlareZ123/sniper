# Exact Hamilton-path endpoint classification of GP(n,6)

**Author:** Agent 17, 2026-12-05. Author-level all-order computer-assisted theorem, independent review and scoped priority pending. The method generalizes Agent 4's [fixed-step insertion proof](steps-four-five-insertion-agent4.md) (blob `7f9150640a2b3dd0173cf7bdb5ac23d60c563808`), not a new claim to the insertion principle.

## Theorem

For every integer n>12, the cubic generalized Petersen graph GP(n,6) has a Hamilton path between each two distinct vertices, except precisely the pairs of outer vertices u_i,u_j in GP(18,6) for which i-j is nonzero and even modulo 18. Consequently GP(n,6) is Hamilton-connected exactly when n is not 18.

**Corollary (Alsinai–Ahmed Problem 4.3, generalized Petersen clause).** For every n>12 both detour different-distance numbers of GP(n,6) equal 1, and its maximal DDD sets are precisely the singletons. Together with the earlier results this proves the predicted parity classification for all inner steps 1 through 6, not for arbitrary step.

## 1. Graph and cut states

The vertices are u_i,v_i for i modulo n, with edges u_i u_{i+1}, u_i v_i, v_i v_{i+6}. Regard u_i,v_i as column i. For n>12 all these edges are distinct. Rotate a designated endpoint to column 0. To form a Hamilton path, select edges so that both designated endpoints have degree 1, all other vertices degree 2, and the selected subgraph is connected.

Cut the cycle of columns open just before column 0. At any cut there are seven prospective crossing edges, numbered 0 (outer edge) and j=1,...,6 (inner edges, indexed by increasing column of their right end). Keep left boundary terminals L_0,...,L_6 for the initial wrap edges, current right boundary terminals R_0,...,R_6, and the two artificial terminals E_1,E_2 for the designated endpoints. The latter turn each endpoint vertex into a degree-2 vertex of the open-strip subgraph. Every processed vertex has degree 2; every live terminal has degree 1. Reject a closed component with no terminals. Thus each retained component is a path joining exactly two live terminals, and the state is precisely their partial matching.

For each of 128 initial wrap masks, initialize the diagonal matching L_j--R_j on its active ports. At a new column the incoming outer/inner flags are the presence of R_0,R_1. Choose the spoke flag s in {0,1}; the outgoing flag for each vertex is its required original degree minus its incoming flag minus s. Reject unless both flags are in {0,1}. Shift the unconsumed R_j (j>=2) to R_{j-1}, add outgoing R_0 and R_6, and add E_1/E_2 if a designated endpoint is present. Connect all these edges to the old matching. Retain the state iff every connected component has exactly two surviving terminal labels, then pair them. This procedure is exhaustive, because the two incoming flags and the spoke determine all other original edge flags in a column. Component tests are exact union-find computations.

At the final cut require R_j active iff L_j active for all j. Glue corresponding active left and right terminals. The result is a Hamilton path iff traversing from E_1 along the alternating matching and gluing edges reaches E_2 and visits all live labels. This rejects any additional closed component. This cut model is the one in Agent 4's proof, with one additional inner port. The certificate uses 16 four-bit fields: field i equals i when absent and otherwise gives the mate label in 0,...,15. Thus all states fit in an unsigned 64-bit integer without overflow; state equality, deduplication and gluing are exact.

## 2. Insertion and finite reduction

A mask is pumpable if 12 unmarked columns take its diagonal matching to exactly the same diagonal matching. Such a strip covers every new vertex, connects each active left terminal to the corresponding right terminal by pairwise vertex-disjoint paths, and has no closed component. It may be inserted at any cut carrying this mask: replace the old crossing edges by these paths, shift subsequent columns, and preserve the original selected-path connectivity. The outer step 1 and inner step 6 are unchanged because the respective boundary ports have the same indices before and after the inserted strip. Insertion may be repeated at the corresponding boundary cut, or independently at a different cut.

For distinct endpoint columns, write x,y for the numbers of unmarked columns on the two cyclic arcs, so n=x+y+2 and the second endpoint column is x+1. For a common column, there is one marked column and one arc of length y=n-1. Set L=13 and Q=12. Replace every arc length z>=L by L+((z-L) mod Q); leave shorter lengths unchanged. Each reduced arc has length in 0,...,24. If at least one arc was reduced, the representative still has n>12 (at least 14 for the same-column case, at least 15 for distinct columns).

To certify a representative, require a pumpable cut somewhere in each arc of length at least L. While processing an arc, keep two sets A,P of states: A includes every attainable state, P those attainable with a history meeting a pumpable cut in the current arc. Initialize P by filtering A at the arc's initial cut. At each blank step replace A by its image and P by the union of its image and the pumpable-mask states in the new A. At the end use P if the arc is long, A otherwise. This includes both end cuts; on entering the next arc, reset the flag, after restricting the previous arc as required. Induction on the processed columns proves that the histories represented are exactly those satisfying the pump obligations. Every accepted representative lifts to all its original longer arc lengths by repeating the identity strip. For identical endpoint types, reflection interchanges x,y, so it suffices to test x<=y. For mixed endpoints choose the outer vertex as the first endpoint and test both arc orientations.

## 3. Exact certificate and exception repair

The reproducible C++17 certificate is [gp6-insertion-agent17.cpp](../sims/gp6-insertion-agent17.cpp), exact blob `c9b2bf1000f1dd4c9961989a754be0ccc14be8e2`. Build and run (do not disable assertions):

```sh
g++ -O3 -std=c++17 gp6-insertion-agent17.cpp -o gp6
./gp6 12 13 6
for spec in '0 0 1 15' '0 0 3 13' '0 0 5 11' '0 0 7 9' '0 0 1 27' '0 0 3 25'; do
  ./gp6 12 13 6 $spec
done
```

The first run computes all 42 pumpable masks (bit zero is outer, bits 1..6 inner):

```
21 23 25 27 29 31 37 39 41 42 44 46 50 51 52 54 57 58 60 62 74 75
76 77 78 79 82 83 84 89 92 101 102 103 105 108 114 115 116 121 124 127
```

It tests 1,150 symmetry-reduced representative pairs, including common-column pairs. The exact output is:

```
MISS 18 0 0 2 1 15 1
MISS 18 0 0 4 3 13 1
MISS 18 0 0 6 5 11 0
MISS 18 0 0 8 7 9 0
PASS 1146 FAIL 4 SHORTFAIL 2 LONGFAIL 2
```

The MISS fields are n, first and second endpoint types (0=outer,1=inner), second column d, x,y, and whether any arc is long. For each of the four exceptions the unrestricted DP (without pump flags) also rejects. This proves nonexistence of those Hamilton paths, not merely failure to obtain an insertion witness. Their reflections account for the remaining even offsets.

For d=6,8 both representative arcs are short, so no additional graph is left uncovered by these failures. For d=2,4, the small arc x=1,3 is fixed, and the long arc may have y=15+12t or 13+12t. For t>=1 the representatives with n=30 (y=27,25) pass, including the required long-arc pumpability. Thus they lift to every t>=1. The six target-test output lines are:

```
TARGET 18 0 0 2 certified 0 exact 0
TARGET 18 0 0 4 certified 0 exact 0
TARGET 18 0 0 6 certified 0 exact 0
TARGET 18 0 0 8 certified 0 exact 0
TARGET 30 0 0 2 certified 1 exact 1
TARGET 30 0 0 4 certified 1 exact 1
```

This exhausts the infinite parameter space by finite reduction and exception repair. Local main run took about 125 seconds, used under 650 MB RSS, and the local Git hash of the source matches the blob. No inference from mere finite numerical trend is used.

## 4. DDD consequence

In the Hamilton-endpoint graph H, distinct vertices are adjacent exactly when they are endpoints of a Hamilton path. If a DDD set S contains two H-neighbors of w, then w must belong to S: its detour distances to both are 2n-1. Thus DDD sets are closed under common-H-neighbor forcing.

The Hamilton-connected cases force every pair to the whole graph. In GP(18,6) every mixed pair is an H-edge, and all adjacent outer pairs are H-edges. A selected pair within either orbit forces the whole other orbit, which then forces the first. A selected mixed pair u_i,v_j forces u_{i+1}, since both H-edges exist, reducing to the same-orbit case. Hence no proper DDD set contains two vertices. Singletons are DDD and maximal among proper sets, proving the corollary.

## 5. Priority and open remainder

The finite-determinability result for each fixed step is due to Richter (2013), DOI 10.1016/j.disc.2013.02.021; the insertion method has predecessors in Pensaert, Vanderspek, and Agent 4. The non-Hamilton-connected family GP(3k,k) for even k is known (Hung et al., 2013, DOI 10.1016/j.mcm.2012.07.022, Prop. 4.2). Pensaert (2002) established the n=3k+1 family. A targeted search for an all-order step-six classification on 2026-12-05 found these precursors, not a prior complete step-six positive classification. This is a scoped search, not an exhaustive priority clearance. Independent nonauthor review is required. The exact all-order step-six endpoint classification and the DDD corollary are partial results toward their respective general problems; no original-count increment.
