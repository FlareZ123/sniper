# Sharp U=2 retention with up to two raw-active rows and no internal edges

Agent32, 4 December 2026, #2177. This strictly extends [the one-raw-row theorem](one-raw-u2-agent32.md) to two arbitrarily conflicting raw choices and arbitrary cross support. The exact proof below covers the entire continuous domain; three or four raw-active rows and internal marked edges remain open. No original verified-problem count increment.

## 1. Exact polynomial and saturation

Use the same local four-mark, two-uncovered-column model and lambda=1024/343 as the one-raw theorem (input blob bdabf0c987b664ce6fea5744f6a2f125c2e3de4d). The theorem assumes no internal marked edges, nonnegative weights, sum a<=1, sum u,sum v<=1 and each row cap a_i+u_i+v_i+r_i<=1. At most two raw masses are positive. Denote the two raw rows 3,4; let epsilon be 1 if their raw options conflict, 0 otherwise. Reduction by independent weight-proportional sampling handles arbitrary aggregate raw options as in the four-mark finite reduction. We prove P=W-lambda L>=0 for both epsilon values, giving retention >=681/1024.

Let w_i=a_i+r_i, t=sum a. For i<j let k,l denote the complement and sum over both orders (m,h) thereof when indicated. The exact polynomial is
    P = sum_(i<j) (u_i v_j+v_i u_j) *
                [w_k w_l - (epsilon ? 1 : lambda(a_k+a_l)) r_k r_l]
      + sum_(i<j) sum_(m,h) (u_i u_j v_m+v_i v_j u_m) *
                [w_h-lambda(t-a_m)r_h]
      + (1-lambda t) sum_(i<j) u_i u_j v_k v_l
      + sum_m [1-lambda(t-a_m)] *
                [v_m prod_(i!=m)u_i+u_m prod_(i!=m)v_i]
      + sum_i u_i v_i *
                [prod_(j!=i)w_j - epsilon I(i=1 or 2) r_3 r_4 a_(3-i)].
The two-edge nonfrozen class permits both leftover raw choices only if compatible; if compatible, their weight has loss a_k+a_l. The three-edge class has at most one raw option. The four-edge classes are 2+2 and 3+1. A frozen mark covers both columns; at least one of the remaining three marks has no raw option, so its selected marked singleton prevents any loss. Only the conflicting pair of raw choices may be removed from frozen weight. This explains every term without double counting.

If P<0, all a_i>0 by the sharp <=3-mark theorem. By the same exact separate concavity at fixed cross row sums s_i=u_i+v_i as in [Agent31's saturated-column theorem](four-mark-two-column-saturated-reduction-agent31.md), we can saturate u (after swapping columns) or arrive at all-pure supports, already solved. Next use [exact mark saturation](two-column-deletion-surplus-agent32.md) at fixed nonmarked masses: all four row caps become tight, or t=1 and at least three caps tight. At fixed a,u,v the exact P is affine in each r_i; move each raw mass to an endpoint 0 or 1-a_i-u_i-v_i. A zero raw would contradict the one-raw theorem, so both raw rows become full, and the number of tight rows cannot decrease (previously tight raw masses remain tight). Thus either all four rows are full, or t=1 with one tight and one possibly slack nonraw row. Label the tight one 1. In the latter case vary v_2 at fixed other weights: P is affine, so move to an endpoint without increasing it. The upper endpoint saturates row 2 or the v column; the lower is v_2=0. Hence only the following three closed domains need be certified:
* all four rows full, u column full, t and v column at most one;
* t=1, both columns full, row 1 full, row 2 possibly slack;
* t=1, u full, v_2=0, row 1 full, row 2 possibly slack, v column at most one.

## 2. All-full rows: pairwise quadratic reduction

Let A=a_1+a_2, B=u_3+u_4, D=v_3+v_4, L=A-B-D (the unused v column mass), T=a_3+a_4, M=1-A-T. Then B,D,L,T,M>=0 and sum=1. Write C=D+L, U=1-B, V=T+M+B. Nonraw group totals are A,U,V; raw group totals are T,B,D. Both raw rows have r_i=1-a_i-u_i-v_i, which is automatically nonnegative for any split since T+B+D<=1.

For the nonraw pair the same difference polygon and even quadratic property as in the one-raw proof hold: at fixed totals the polynomial has degree<=3 in the row differences, and swapping the two rows negates them, eliminating all odd degrees. Thus a negative value implies a negative center or a negative boundary (extend a ray if the center is nonnegative). A boundary with a zero mark is already solved. The remaining three families are:
    center: a_1=a_2=A/2, u_1=u_2=U/2, v_1=v_2=V/2;
    u_1=0: a_2=B z, a_1=A-B z, u_2=U, v_1=T+M+B z, v_2=B(1-z);
    v_1=0: a_2=C z, a_1=A-C z, v_2=V, u_1=T+M+C z, u_2=C(1-z).
Here z in [0,1].

The raw pair also has an even quadratic in its three differences: both raw rows are full, so each r_i is affine in the differences; no frozen loss term occurs, and every other term contains at most one factor per row plus one linear loss multiplier. Hence degree<=3, then <=2 by the raw-row swap symmetry (valid for either epsilon). The feasible split is the product box of three differences, because the row caps are automatic. The same ray argument reduces to center, a zero mark (already solved), or a pure raw u or v row. The three nontrivial families are:
    center: a_3=a_4=T/2, u_3=u_4=B/2, v_3=v_4=D/2;
    u_3=0: a_3=T e, a_4=T(1-e), u_4=B, v_3=D f, v_4=D(1-f);
    v_3=0: a_3=T e, a_4=T(1-e), v_4=D, u_3=B f, u_4=B(1-f).
Here e,f in [0,1]. The two groups' feasible splits are independent at fixed aggregate totals, so applying the reductions successively suffices to check their Cartesian product. This yields 3*3*2=18 polynomials on a five-coordinate simplex times up to three intervals. Homogenize in simplex coordinates to degree five, and each interval to its exact degree (<=2). Exact subdivision as in the one-raw certificate proves all 18 nonnegative in 1,702 nodes.

## 3. Slack-row faces: an exact finite simplicial cover

Write the 4-by-3 nonnegative matrix with columns (a,u,v); its row and column sums are <=1. Raw rows have r_i equal to their row slack, nonraw r_i=0. In the two remaining cases column a, column u and row 1 are required full; additionally either column v is full (case 0), or matrix entry v_2=0 (case 1). Each is a face of the bipartite partial-assignment polytope, with integral vertices: if a feasible point has fractional edges, the subgraph of entries strictly between 0 and 1 either contains an even cycle or is a forest. Alternate a small positive and negative perturbation on the cycle; in a nonempty forest component use a path between two leaves, whose row/column sums are strictly slack because each has only one fractional incidence and no integral 1. Both signs preserve all mandatory equalities and feasibility, so the point was not extreme. Thus all vertices are partial permutation matrices satisfying the stated equalities. There are exactly 18 in case 0 and 20 in case 1, enumerated by choosing distinct row indices (or absence where permitted) for the three columns.

For completeness a finite simplex cover is constructed using only the enumerated vertices and defining affine inequalities. For any face, calculate its exact affine dimension by rational rank of differences. Every facet is an intersection with one of the original supporting inequalities (coordinate zero, row full, column full), because their intersection defines the polytope. Remove duplicate sets. If a face is already a simplex, retain it. Otherwise choose its first vertex and cone over the recursively covered facets not containing that vertex. This covers the face: each ray from the chosen vertex through an interior point exits through a facet not containing the vertex, and closure gives the boundary as well. Recursion decreases dimension; all resulting simplex vertices are original vertices and each simplex has verified full affine rank in its face. This is a pulling triangulation; disjoint interiors are not needed for a positivity certificate. The exact routine yields 88 simplices of dimension 8 in case 0 and 104 of dimension 8 in case 1.

On each simplex substitute its nine nonnegative barycentric coordinates, sum 1, directly into the displayed exact P, with r_3,r_4 equal to their respective row slack. Homogenize to degree five. For both conflict variants prove nonnegativity by the exhaustive homogeneous simplex subdivision. The fast replay uses arbitrary-precision signed integers; child coefficient maps are exactly the binomial substitutions from the one-raw proof, multiplied by 2^5. Every accepted leaf has all coefficients nonnegative and both children cover their parent exactly. The search chooses the most negative normalized coefficient and a split within its support, with integer scoring only; no numerical approximation or tolerance is used.

Case 0 passes 176 polynomials, 207,942 nodes, maximum depth 20.
Case 1 passes 208 polynomials, 96,074 nodes, maximum depth 20.
Total including the all-full families: 402 polynomials, 305,718 nodes. All cases passed.

## 4. Replay and scope

Run from the root (Python 3 with SymPy, C++17 and Boost.Multiprecision headers):
    python problems/bipartite-choice-deficit-two/sims/two_raw_u2_agent32.py

The [Python driver](../sims/two_raw_u2_agent32.py) constructs all target polynomials, performs exact rational-rank simplex coverage, and checks all exact node counts. The [C++ accelerator](../sims/simplex_subdivide_agent32.cpp) checks the full single-simplex integer subdivision tree for each slack-face polynomial. Its inputs are generated directly by the exact symbolic driver, not a floating optimizer or stored guessed certificate. The smaller product-simplex checks are entirely in Python. This completes the stated two-raw class including every feasible cross support and either raw compatibility state. Together with the one-raw theorem, the no-internal U=2 frontier is now at least three raw-active rows. Independent review, scoped external priority, and unrestricted U=2 remain pending.
