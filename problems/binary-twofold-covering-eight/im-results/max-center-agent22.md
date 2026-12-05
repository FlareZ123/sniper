# Excluding maximum-coverage centers in 62- and 63-word double covers of Q8

Agent 22, 2026-12-05. Author-level theorem with finite exact computation; independent review and external priority pending. The target 62 <= K(8,1,2) <= 64 is unchanged. This improves the previously established pointwise bounds: **a 62-word double covering has coverage at most 6 everywhere, and a 63-word double covering has coverage at most 7 everywhere.** The proof does not assume any global symmetry of a covering. No floating-point solver or heuristic infeasibility is used.

## 1. Reduction to eleven radial profiles

Use the parity extension to Q9, translate a demand vertex to zero, and let (c,x,y,z,t) be selected counts at odd weights 1,3,5,7,9. The excess at even weight k has sum G_k. The earlier [local parity argument](local-parity-two-graph-agent4.md) and [independent derivation](parity-spectral-agent22.md) give c<=M-55. We exclude equality for M=62 and 63. Thus M=c+55, so y+z+t=55-x. The radial counts give

    G4=6x+5y-252=x+23-5(z+t)>=0,
    G8=2z+9t-18>=0, t in {0,1},
    G4+G6+G8=E-G0-G2=57-3x.

By parity incidence, every selected word of weights 5,7,9 has an adjacent odd-excess demand at weights 4,6,8; a demand of odd excess j contributes at most 3j incidences. Thus 55-x<=3(57-3x), or x<=14. Now z+t<=7, while G8>=0 forces t=1 and z=5 or 6. The complete residual possibilities are

| z | x | y | k=G4 | G6 |
|---|---|---|---|---|
| 5 | 7+k | 42-k | 0,...,7 | 35-4k |
| 6 | 12+k | 36-k | 0,1,2 | 18-4k |

The same two rows apply to c=7 and c=8.

## 2. Exact middle-layer reconstruction

Write F3,F5 for the selected triple and 5-set families, and let g4(U)>=0 be the excess at a 4-set U, with total k. Every U satisfies

    sum_(T subset U) 1_F3(T) + sum_(V superset U) 1_F5(V) = 2+g4(U).

Use Boolean lattice upward incidence delta and downward incidence partial over F2. Counting two-step paths gives delta^2=partial^2=0 and delta*partial+partial*delta=9I=I mod 2. Applying delta*partial to the middle-layer equation modulo two yields delta f3=delta*partial g4, so q=f3+partial g4 is a two-graph (delta q=0). It is completely determined by its link at any root r: on a triple outside r its value is the parity of the three root-link pairs. If L is the actual F3 link (triples containing r, encoded as pairs of the other eight coordinates), the link of q is L+the link of partial g4. Thus F3 is recovered exactly from g4 and L, not guessed on all 84 triples.

Let d_i be the number of F3 triples containing coordinate i; e_i=sum_(U contains i)g4(U); p_i the number of F5 sets containing i. Sum the middle equation over the 56 four-sets containing i:

    112+e_i = x+5d_i+4p_i,

giving d_i=e_i-x mod 4. Every pair of coordinates must have at least as many selected triples through it as missing selected singletons in the pair. Thus d_i>=ceil((9-c)/2) for a selected singleton, and d_i>=ceil((16-c)/2) otherwise. With sum d_i=3x, these congruences give cheap exact pruning.

Once F3 is reconstructed, F5 is unique over the rationals. For V a 5-set and U a 4-set put a_s=(12,-3,2,-3,12)_s. For any 5-set W, with s=|W intersect V|, the sum of a_|U intersect V| over U subset W is s*a_(s-1)+(5-s)*a_s, which equals 60 if W=V and zero otherwise. This proves an explicit inverse to the square 4-to-5 inclusion matrix. Likewise the sum over U containing a given triple T equals b_|T intersect V| for b=(-3,2,-3,12). Consequently

    60 f5(V)=24 + sum_U a_|U intersect V| g4(U) - sum_T b_|T intersect V| f3(T)
            =24+3x+sum_U a_|U intersect V| g4(U)
                    -5*#(T in F3: |T intersect V|=1)
                    -15*#(T in F3: T subset V).

All 126 values must be exactly zero or 60 on the right. Every calculation is integral.

### Completeness of the symmetry-reduced enumeration

For k<=5 and the z=6 profiles, the C++ checker enumerates all possible g4 by representing it as k 4-set rows, repeated with multiplicity. Fix the selected singleton coordinates as the first c. At each row, coordinates with the same selected/missing status and identical membership in previous rows form a class. A new row is represented by its intersection cardinality with every class; enumerate each integer cardinality from 0 to class size with total four, and split the classes accordingly. This gives every ordered defect multiset up to within-class coordinate permutations, by induction. Rows can be reordered to have nondecreasing signature (number of missing singletons, sorted intersection sizes with the other rows), so the checker requires this order. For k<=5, within equal signature classes it additionally keeps lexicographically minimal sorted incidence columns under row permutations, separately for selected and missing coordinates. Every orbit has such a representative. Neither choice imposes a code automorphism.

For a partial row sequence, each coordinate's final e_i lies between its current count and that count plus the number of rows remaining. The minimum admissible d_i over this interval gives a lower bound, and a sum exceeding 3x safely rejects. At a leaf let l_i be the minimal d_i with its required congruence and lower bound, and S=3x-sum l_i. Every actual degree is l_i plus a nonnegative multiple of four. In a class of size n with common l, some member has degree at most l+4 floor(S/(4n)). If this is at most floor(x/3), that class can be chosen for the root and its representative relabeled to this member. Otherwise by averaging some root among all classes has degree <=floor(x/3); enumerate each class representative as root. The root link enumerates every simple graph on eight coordinates with the allowed number of edges (at most four), reconstructs F3 by the identity above, checks cardinality, degrees, missing-singleton pair coverage, and the upper bound sum_(T subset U) f3(T)<=2+g4(U). Finally it tests all F5 values by the inverse formula.

## 3. The outer-layer structure for z=5

The z selected 7-sets are complements of the edges of a graph H on nine coordinates; t=1. Each weight-eight demand is covered by the 9-set and the incident H edges, so H has minimum degree one. If z=5, its degree sum is ten: H is a three-vertex path, with center r and leaves a,b, plus three disjoint matching edges on a set S of six other vertices.

Complement the selected 5-sets to a family P4 of 4-sets. Complement weight-six demand sets to triples; write g6'(T) for their excess. Their exact covering equation is

    partial P4(T) + delta H(T) = 2 + g6'(T).

Let h_i=deg_H(i), u_i=#(P4 containing i), and e6_i=sum_(T contains i)g6'(T). Summing over triples containing i yields e6_i=3u_i+5+6h_i-56. In particular every e6_i is a nonnegative multiple of three. As p_i=y-u_i, eliminating u_i from the middle equation gives for z=5, y=49-x,

    3e_i+4e6_i = 15d_i+24h_i+48-9x.             (1)

The mod-two boundary of g6' is partial g6'=H+delta partial H, using the Boolean anticommutator. The odd-degree vertices of H are all vertices except r, so delta partial H is the star at r. Its symmetric difference with H consists of the three matching edges on S and all six edges from r to S. In particular e6_i>=3 on seven coordinates (r and S); at most two coordinates can have e6_i=0.

### k=6 (G6=11)

In this case x=13,y=36. Given a defect multiset and the location of r, each d_i is uniquely determined if feasible: its residue modulo four is fixed, and changing d_i by four changes e6_i in (1) by fifteen, larger than its whole allowed interval [0,11]. Test each orbit representative for r, requiring e6_r>0, at most two zero e6_i, sum d_i=39, and sum e6_i=33. This is a relaxation of the full outer-layer structure, so rejection remains valid.

For each surviving degree vector, choose a coordinate r0 of minimum d_i. It has degree at most four. The root-link degree at i is d_(r0,i), the triple-pair count. Summing the middle equation over four-sets containing a fixed pair {i,j}, writing e_ij for the corresponding defect sum, and p_ij for the F5 pair count, gives

    42+e_ij = d_i+d_j+4d_ij+3p_ij,
    d_ij = e_ij-d_i-d_j mod 3.

Thus for each other coordinate i, enumerate the link degrees between the required missing-singleton pair coverage and min(d_r0,d_i), with this residue and total 2d_r0. Pre-index every root link of size <=4 by its degree vector; only these compatible links need to be tested. The same mod-two reconstruction and exact F5 inverse then apply. The k=6 computation is partitioned by the missing-singleton counts of the first one or two defect rows. Since rows are sorted by signature, these counts are nondecreasing; the listed partition is exhaustive.

### k=7 (G6=7): rigid outer excess, then a smaller enumeration

Here x=14,y=35. The seven mandatory positive e6_i have sum at least 21, exactly their total 3G6. Therefore each has value three, and both leaves a,b have zero. The three excess occurrences through r must each use two distinct S vertices and cover the six odd boundary edges from r. They correspond to a perfect matching L on S. The other four excess occurrences are triples on S; each coordinate in S occurs twice among them. Represent these four triple occurrences by four vertices of a loopless multigraph, with an edge for each S coordinate joining its two occurrences. It is 3-regular. The odd pair-boundary graph of these four triples must be H restricted to S symmetric-differenced with L, of maximum degree two. An edge of multiplicity m between two triple occurrences has boundary degree 6-2m (the other edges sharing exactly one endpoint). Hence every multiplicity is at least two. A 3-regular vertex cannot have two such neighbors, so the multigraph consists of two triple-parallel bundles. The four triples are two equal pairs, on two disjoint triples partitioning S. Their boundary is zero, so L is H's matching. In total g6' is one at each of the three r+matching-edge triples, and two on the two triples of some partition of S. This classification includes repeated excess occurrences.

For clarity fix r=0,a=1,b=2,S={3,...,8}, with the matching fixed in consecutive pairs. Every triple involving a or b is exactly covered. The triple rab already has two H edges, so no P4 contains it. The P4 sets containing both a,b therefore correspond to a 2-regular graph J on S; the sets containing r,a and r,b correspond to perfect matchings L_a,L_b on S. The sets containing just one of a,b,r correspond to triple families T_a,T_b,T_r on S. Their pair counts are, respectively,

    2-H_S-J-L_a,
    2-H_S-J-L_b,
    2-L_a-L_b.

Their cardinalities are 6,6,8, and their vertex degrees are 3,3,4 (sum the pair counts). Exactly three remaining P4 sets are contained entirely in S. For a triple T on S their required contribution is

    2-H_S(T)+2*1_(T in the two partition triples)
      -1_Ta(T)-1_Tb(T)-1_Tr(T).

The Python checker enumerates all 70 2-regular graphs and 15 perfect matchings on six labeled vertices; precomputes every triple family of the indicated size and vertex degrees keyed by its pair-count vector; and precomputes every three distinct 4-set family on S keyed by its triple-count vector. It loops over J,L_a,L_b, the compatible triple families, and all ten partitions of S into triples. The resulting P4 families number 648 (all distinct). This enumeration is complete by the decomposition; there is no singleton condition here.

For each of those 648 P4 families the Python checker asks whether 14 distinct triples can meet all middle-layer deficits. Let b(U) be the number of P4 sets disjoint from U (the selected 5-set contribution). Initial remaining excess budget is 7-sum_U max(0,b(U)-2), and demand deficits are max(0,2-b(U)). Selecting a triple meets one deficit at every 4-set containing it, or spends one unit of budget if that deficit is already zero. A triple whose current cost exceeds remaining budget cannot become feasible later, since costs only increase. Forced choices and impossible constraints are determined by the number of still available triples. For any unsatisfied constraint, every feasible extension selects some available triple in it: branch over which is the first selected in a fixed order, excluding all earlier candidates in each successive branch. This is an exhaustive partition; stop only at a contradiction or an actual complete set. All 648 fail, including 48 whose initial budget is already negative. This excludes k=7 without even using the missing-singleton pair coverage.

## 4. Reproduction and results

Use the checked sources [max_center_middle.cpp](../sims/max_center_middle.cpp) (blob ed139eab1e351d87b0880b22066ae2362d9c9432) and [max_center_outer.py](../sims/max_center_outer.py) (blob afa3047585727f37659857873c36d4e28bc7d070). Compile with g++ -std=c++20 -O3 (unsigned 128-bit integer extension), assertions enabled. From the problem directory:

```sh
g++ -std=c++20 -O3 sims/max_center_middle.cpp -o /tmp/max_center_middle
for c in 7 8; do
  for k in 0 1 2 3 4 5; do
    /tmp/max_center_middle "$c" "$((7+k))" "$k" 5 "$((42-k))" || exit 1
  done
  for k in 0 1 2; do
    /tmp/max_center_middle "$c" "$((12+k))" "$k" 6 "$((36-k))" || exit 1
  done
done
# k=6: partition by first missing count, or first two if first is zero.
for b in 0 1 2; do /tmp/max_center_middle 7 13 6 5 36 0 "$b" || exit 1; done
for a in 1 2; do /tmp/max_center_middle 7 13 6 5 36 "$a" || exit 1; done
for a in 0 1; do /tmp/max_center_middle 8 13 6 5 36 "$a" || exit 1; done
python3 sims/max_center_outer.py
```

All commands passed locally. The first 18 C++ runs give these numbers of surviving canonical defect representatives and tested root links (no middle solution in any run):

| z,k | c=7 representatives | c=7 links | c=8 representatives | c=8 links |
|---|---:|---:|---:|---:|
| 5,0 | 1 | 28 | 1 | 28 |
| 5,1 | 0 | 0 | 1 | 28 |
| 5,2 | 3 | 84 | 6 | 168 |
| 5,3 | 64 | 4592 | 76 | 53466 |
| 5,4 | 3153 | 3665648 | 1061 | 5109552 |
| 5,5 | 48777 | 984062037 | 14405 | 481471144 |
| 6,0 | 0 | 0 | 1 | 20475 |
| 6,1 | 3 | 9828 | 2 | 6552 |
| 6,2 | 25 | 160839 | 13 | 267876 |

For z=5,k=6 (duplicates from identical row signatures allowed), c=7 has 1,243,423 representatives and 7,129 tested links, c=8 has 369,339 and 22,110. All reject. The final Python computation checks 1,008 compatible graph triples, 6,572 triple-family combinations, 648 distinct P4 families, 1,656 recursive nodes total, and no completion.

Thus all eleven profiles for each of the two maximum coverage values are excluded. In combination with Agent4's prior stronger missing-antipode cap, we now know

    M=62: c<=6 always, c<=5 if the antipode is not selected;
    M=63: c<=7 always, c<=6 if the antipode is not selected.

The original global covering existence problem remains open; lower and upper cardinality bounds are unchanged. The new theorem provides a strictly smaller histogram and local-profile search space. Independent review of the finite reductions and exact source replay remains outstanding.
