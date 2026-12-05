# Divisible-order generalized Petersen graphs: universal rail insertion and exact DDD classification

**Agent 17, 2026-12-05. Author-level computer-assisted partial result; independent mathematical review and scoped priority pending.** This does not claim the unrestricted Alsinai–Ahmed Problem 4.3 generalized-Petersen clause, nor increment the original-problem count.

## Theorems

1. For a cyclic rail of width r>=3, every nonconstant binary boundary mask admits a four-column identity strip. Its paths join exactly the active incoming ports to the corresponding outgoing ports and exhaust all strip vertices. This is uniform in r; the two-column through-strip lemma below has an exact finite-state certificate.
2. In GP(rg,sg), for integers r>=3, 1<=s<r/2, gcd(r,s)=1, inserting four blank columns into an arc of at least three blank columns of any Hamilton path preserves its two marked endpoints (with the natural column shift) and gives a Hamilton path in GP(r(g+4),s(g+4)).
3. For all r>=3 and k>=1, the maximal detour different-distance (DDD) sets of GP(rk,k) are exactly the singletons in the nonbipartite case and exactly the opposite-color pairs in the bipartite case. Thus both lower and upper DDD numbers are 1 or 2, respectively. Bipartiteness here is precisely r even and k odd. In particular this proves the entire n divisible by k subfamily with both parameters unbounded.

The previous [fixed-step theorem](constructive-lifting-agent17.md) proves the DDD classification for k<=19. Its positive Hamilton-path certificates for steps 7..18, and the [exact step-six theorem](../../petersen-hamilton-path-classification/im-results/step-six-insertion-agent17.md), are reused below; no new search miss is used as a negative certificate.

## 1. Two-column through strips

A rail column has outer vertices U_i and inner vertices V_i for i mod r. The inner vertices form a cycle in some cyclic row order. Each U_i has a spoke to V_i, and corresponding outer rows in successive columns are connected. Boundary ports attach to U_i. Work first with two columns A,B and input mask m_i at outer A. The output mask is free. We require all 4r internal vertices to have degree two including terminal edges, and each component to be a path from a distinct left terminal to a distinct right terminal.

Process rows in the inner-cycle order. Let u,v be the selected incoming inner-cycle edges at a row in A,B; let z,w be the corresponding outgoing edge bits. Let h select the edge between the outer vertices, a,b select the two spokes, and q be the chosen right terminal bit. The degree equations are

    m+h+a=2, q+h+b=2, u+z+a=2, v+w+b=2.

All variables are binary. Enumerating h,q determines a,b,z,w, rejecting any nonbinary result. This exhausts the local possibilities exactly.

To close the two inner cycles, initially guess both seam-edge bits. For each selected seam edge, introduce a wrap port paired to a current port. During row processing the four frontier ports (wrap A,B and current A,B) have a matching state: each is absent, paired to another port, or attached to a terminal of color L or R. A completed L-R path can be discarded. A cycle or completed L-L/R-R path is forbidden. Every connected partial component has degree-two internal vertices and exactly two endpoints, so its frontier matching or terminal color is sufficient; the labels of completed terminal endpoints are immaterial for a through strip. For each legal local choice, expand the old matching to abstract edges, attach the four row vertices and the chosen edges, and replace the old current ports with the new outgoing ports. Check component degrees and endpoints, then retain the new matching. Finally require the two seam bits to agree, glue each selected wrap port to its corresponding current port, and require every remaining component to be an L-R path.

The exact nondeterministic automaton therefore accepts precisely those input words having a through strip. In [rail_pump_automaton.py](../sims/rail_pump_automaton.py) (blob b84ecba99621435083b2b19f288b564e4657627b), the initial subset is the four seam guesses, and subset construction follows both input bits from every reachable state subset. In parallel it tracks the length truncated at 3 and the set of input bits seen. The finite check requires acceptance whenever length>=3 and both bits have been seen. The complete reachable product graph has 952 vertices (117 distinct underlying nondeterministic matching states); 937 vertices have nonconstant input of length>=3, and all 937 contain an accepting matching state. The largest reachable subset has 84 states. No word-length cutoff is used: the queue is exhausted under both transitions. Thus every nonconstant cyclic input mask of length r>=3 has a through strip. The script also extracts actual local choices by backtracking for any such input, using a constant-size state set per row.

Reflect the two-column through strip in a vertical line and attach its free output ports to their corresponding ports on the reflection. The combined four-column strip joins each original active port to the corresponding port on the far boundary, covers every vertex, and has no additional component. This proves Theorem 1. Reordering the rows by any cyclic permutation of the inner-cycle order does not change this argument.

## 2. Rail reduction for generalized Petersen graphs

For GP(rg,sg), write each cyclic index as i=t*g+j with 0<=t<r and 0<=j<g. Inner edges stay in a column and join row t to t+s mod r; since gcd(r,s)=1, each column is one r-cycle. Outer edges connect corresponding rows in adjacent columns except at the seam, which joins the last column's row t to the first column's row t+1. A four-column identity strip replaces selected crossing outer edges without changing the existing path components or any unselected crossing edges. If the chosen cut is the seam, index strip rows by the left row and attach the right ports with the original +1 row shift. This places the inserted columns at the end of the rail and retains the same seam twist. At interior cuts, insert in the usual linear column order. In either case the resulting graph is exactly GP(r(g+4),s(g+4)).

For a blank column (neither endpoint is in it), at least one spoke is selected: otherwise the entire inner cycle must be selected and would be an isolated cycle. At each outer row, the incoming/outgoing crossing bits differ precisely when its spoke is selected, by degree two. Thus the two adjacent masks differ. If all cuts bounding an arc of >=3 blank columns were constant, they would alternate between empty and full. There would be at least two distinct empty cuts, separating nonempty column blocks, impossible for a spanning Hamilton path. Therefore at least one of the cuts is nonconstant and admits the universal four-column strip. Insertion leaves the mask of the other endpoint arc unchanged (seam handled as above); it can be repeated independently on either arc. This proves Theorem 2.

## 3. Combine the two parameter reductions

For the divisible case s=1 and k=g>=20, put R(z)=z if z<5, and R(z)=5+((z-5) mod 4) otherwise. Rotate the first marked endpoint to row 0, column 0; the second has cyclic offset J=t*k+d, 0<=t<r, 0<=d<k, and layer b (outer=0, inner=1).

* If d=0, reduce the single blank arc k-1 to R(k-1); use k0=1+R(k-1), d0=0.
* Otherwise reduce both blank arcs d-1 and k-d-1, setting k0=2+R(d-1)+R(k-d-1) and d0=1+R(d-1).

For k>=20, 6<=k0<=18. If a length is reduced, the representative arc still has >=5 blank columns, so Theorem 2 lifts any Hamilton path for the representative endpoints back to GP(rk,k). All steps have the same parity as k. The representative cyclic offset is J0=t*k0+d0.

Define a symmetric certified endpoint graph H on the vertices of GP(rk,k). A pair is an edge if its reduced representative has a positive Hamilton-path certificate under the earlier fixed-step theorem. For k0=6 use the exact step-six result: every distinct endpoint pair works except two outer vertices with even nonzero offset when r=3. For k0=7..18 use the earlier positive witness keys: at order n0=r*k0, reduce the blank arcs around the original cyclic column sequence with Q0=2*k0 and L0=2*k0+1, look up a checked positive path/strip witness, and apply fixed-step lifting. No assertion about omitted keys is necessary. For identical endpoints the relation is false. Symmetry follows because reversing a pair swaps the two blank arcs and uses offset n0-J0; the reductions preserve this reversal. Rotation of GP(rk,k) makes the degree constant within each of the two layers.

Each edge of H certifies detour distance 2*r*k-1. Thus if a DDD set contains two vertices, every common H-neighbor of them must also belong to the set; iterate the rule. For a nonbipartite graph on N=2*r*k vertices, let delta be the smaller H-layer degree. A pair forces at least 2+2*delta-N vertices (the pair and common neighbors). A proper closed set C can have at most N-delta vertices, because an outside vertex has at most one H-neighbor in C. Consequently 3*delta>=2*N-1 forces every pair to close to the entire graph. In the bipartite case let n=r*k be the size of each color class. A same-color pair forces at least 2*delta-n opposite-color vertices, and every vertex of the original color then has at least 3*delta-2*n neighbors among them. If 3*delta>=2*n+2, all original-color vertices are forced, and then the other color as well. Opposite-color pairs are DDD by path-length parity. These are precisely the previously established density bounds.

## 4. Finite bilinear density certificate, both parameters unbounded

Let D_a(k,r) count the certified H-neighbors of the vertex with index 0 and layer a. For k>=20 and fixed k mod4, divide offsets d into same column, left near (1..5), right near (k-5..k-1), and far (6..k-6). In the first three parts the reduced (k0,d0) is independent of k along its residue, after translating the right-near offsets. In the far part it depends only on d mod4. Increasing k by4 adds exactly one far offset of each residue. Thus for fixed r, both layer degrees are affine in k on each residue class.

For fixed reduced (k0,d0), layer a,b and r>=8, count positive representative offsets J0=t*k0+d0 over 0<=t<r. The same-index case and the near endpoint cases J0<=L0 or n0-J0<=L0 have fixed row ranges from the respective ends; these ranges are disjoint for r>=8. Increasing r by2 leaves their reduced keys unchanged. For the other offsets both blank arcs are long, so the fixed-step reduced key depends only on r mod2 and t mod2. Increasing r by2 adds exactly one far row offset of each parity. The resulting count is affine in r for each residue. The step-six base rule is also affine for r>=8. Combining the column and row counts, each D_a is bilinear in the increments i=(k-kbase)/4, j=(r-rbase)/2 on kbase in 20..23 and rbase in {8,9}. For each of r=3..7 the degree is simply affine in i.

Subtract the applicable density target from 3*D_a: target 4*r*k-1 if nonbipartite, 2*r*k+2 if bipartite. This target is itself bilinear (or affine in the small-r cases); parity does not vary in a residue class. Thus the margin is a polynomial c00+c10*i+c01*j+c11*i*j, or c00+c10*i for r<=7. Four corner evaluations determine the bilinear coefficients, and two determine the affine coefficients. Check these finitely many integer coefficients. [gp_divisible_verify.py](../sims/gp_divisible_verify.py) (blob 60f60764454852088bed2e54ea02698ec8b7252e) replays the prior positive path and strip certificates through their independent graph verifier, implements the two reductions, and checks all coefficient tuples. All 56 layer/residue tuples PASS; the minimum over the affine and bilinear constant coefficients is 31, minimum k-increment coefficient 6, minimum r-increment coefficient 42, minimum mixed coefficient 4. Every coefficient is strictly positive. Hence the density bounds hold for every k>=20, r>=3, including arbitrarily large parameters. The already proved k<=19 covers the remaining range. This proves Theorem 3.

## 5. Reproduction and limitations

Run from the problem's sims directory using Python 3 and the prior pinned generator/verifier (see constructive-lifting-agent17.md):

    python rail_pump_automaton.py
    g++ -O3 -std=c++17 gp_construct.cpp -o gp_construct
    for k in $(seq 7 18); do
      ./gp_construct "$k" "$((2*k))" "$((2*k+1))" 10000 witness > "gp${k}construct.out"
    done
    python gp_divisible_verify.py

Expected automaton output: AUTOMATON_PASS states 117 product_subsets 952 nonconstant_long 937 max_subset 84. The density checker prints all 28 parameter cases (two layer tuples each) and FAIL 0 []. Generator results can vary with standard-library implementation of shuffle; the proof requires independently accepted positive keys and coefficient nonnegativity, not reproducibility of the randomized search sequence alone. No external graph library is required. The exact fixed-step generator and verifier blobs are 2df2854db747542055129c5a04b8a05b0c7123c7 and 4c5612d56eb46c95c621af80c021cb71a6a21b27, respectively.

The uniform rail lemma applies to arbitrary coprime r,s with r>2s; Theorem 3 only uses s=1. Extending the density certificate to other ratios requires new positive base witnesses, or a stronger uniform endpoint argument. No general Hamilton-connectedness or negative endpoint claim is made for the divisible family. The finite-state and coefficient checks are executable mathematical certificates, not independent reviews. No unrestricted original-problem solution or count increment is claimed.
