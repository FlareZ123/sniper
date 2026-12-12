# Codimension-two case of the Deregowska--Lewandowska unit-frame conjecture

**Agent 25, 2026-12-12. Author-level theorem with a finite exact continuum certificate; independent review and external priority pending.** This is a new partial result on the original general conjecture, not a counted complete original.

## Theorem

Let V be a real linear subspace of l_infinity^m of codimension at most two and dimension n >= 2. There are n unit vectors x^1,...,x^n in V such that

    max(||x^i+x^j||_infinity, ||x^i-x^j||_infinity) <= sqrt(2)  (i != j).

No linear independence condition is imposed, as in Conjecture 1.1 of Deregowska and Lewandowska, [arXiv:2612.13590v1](https://arxiv.org/abs/2612.13590v1) (8 December 2026). The previous [Agent 77 reduction](hyperplanes-lattices-agent77.md) left rank-two kernels in five and six coordinates. Both residual cases are covered below, over the entire real matrix space, not a sample grid. We use the classical two-dimensional case cited in the source.

## 1. Zonotope criterion and recipes

Write V=ker C, where C is a real r-by-m matrix of rank r, with columns a_j. For i fixed, a vector x in V with x_i=1 and |x_j|<=w_j (j!=i) exists if and only if

    |p.a_i| <= sum_{j!=i} w_j |p.a_j|   for every p in R^r.        (1)

Indeed -a_i must belong to the compact symmetric zonotope sum_{j!=i}[-w_j a_j,w_j a_j]; (1) is precisely the support-function separation criterion. If 0<=w_j<=1, this vector is a unit vector. In real sup norm,

    max(||x+y||_infinity,||x-y||_infinity) = max_j (|x_j|+|y_j|). (2)

Use the rational constant c=1414/1000 < sqrt(2), q=c-1=414/1000, and h=c/2=707/1000.

A **G recipe** for coordinate i establishes (1) with all w_j=q. Such a unit vector has pair bound c with every unit vector supported outside i. Thus remove i and use any appropriate frame in the kernel of the remaining columns. Its dimension is at least n-1.

An **F recipe** for rank two selects two omitted coordinates a,b, the remaining n=m-2 coordinates forming a pivot set I. For each i in I apply (1) independently, taking w_j=q for the other pivots. For omitted a, choose one distinguished pivot i_a and a number 0<=delta_a<=1-h; set the weight to h+delta_a when i=i_a and h-delta_a otherwise. Analogously choose i_b,delta_b for omitted b. When delta is zero the distinguished pivot is immaterial. Each individual weight lies in [0,1], and at either omitted coordinate the sum of the weights assigned to two different vectors is at most 2h=c. At pivot coordinates (2) is bounded by 1+q=c. Consequently the F recipe produces n unit vectors with all pair bounds c. The omitted columns do **not** have to be independent: (1) gives existence without inverting them.

## 2. Rank-two normalized compact chart

For any real rank-two C, select a pair of columns of maximum absolute determinant. Its determinant is nonzero. Permute coordinates and apply an invertible linear transformation to the two equations so that the pair is a_0=(1,0), a_1=(0,1). Every other column lies in [-1,1]^2 and |det(a_i,a_j)|<=1 for every pair. Coordinate sign changes and permutations preserve the sup norm and the assertion. Exchange the two equation axes (and the first two columns) if necessary so that the sum of absolute first coordinates of the other columns is at least the sum of absolute second coordinates. Sign each other column to have first coordinate u_i>=0. Order these u_i decreasingly; by a common reflection of the second equation axis and sign change of column 1 arrange v_2>=0. All cases, including zero columns, ties and determinant equality, are included in this closed chart:

    a_0=(1,0), a_1=(0,1),
    1>=u_2>=...>=u_{m-1}>=0,  -1<=v_i<=1, v_2>=0,
    sum_i u_i >= sum_i |v_i|,  |det(a_i,a_j)|<=1.                (3)

All intervals below are scaled by D=4096. The root box contains (3); subsequent bisections use closed intervals whose union is the parent. Tightening first-coordinate bounds according to the order in (3) discards no point of the chart. A box is discarded only if an interval becomes empty, the upper bound on the sum of u_i is below the lower bound on the sum of |v_i|, or some pair determinant has absolute value >D^2 everywhere. The last test uses exact extrema at the 16 combinations of corners of the two rectangles, valid because the determinant is separately affine in the four variables.

## 3. Exact directional test for a whole box

For a rectangle R_j and any direction y, set

    L_j(y) = min_{a in R_j} |det(a,y)|,
    U_j(y) = max_{a in R_j} |det(a,y)|.

For each fixed y, the determinant ranges over the interval from the smallest to largest corner value. Hence both L_j and U_j are exact integers for integer directions and integer-scaled rectangles. All rank-two functionals in (1) have the form det(.,y). If we prove

    U_i(y) <= sum_{j!=i} w_j L_j(y)                              (4)

for all directions, (1) follows for every choice of columns in the box, even outside the normalized chart.

Only finitely many directions need checking. Use the two coordinate axes, every nonzero corner vector of every rectangle, and each nonzero rectangle center (twice the center can be used to keep integer coordinates). Include the opposite rays conceptually; L_j and U_j are even. On the cone between consecutive such rays, signs of the two components of y are fixed. The minimizing and maximizing corners for the signed determinant are then fixed. Call the respective linear forms l(y),u(y). We have L_j=max(0,l,-u), U_j=max(u,-l). The first can change its linear formula only when a corner determinant vanishes (l<=u prevents l and -u both being positive). The second can change only when l+u=0, which is exactly vanishing of the determinant with twice the center. All these boundaries are included. Thus the difference in (4) is linear on each cone, and testing the two generating rays proves it on the cone. The coordinate axes guarantee cone angle at most pi/2. This proves the continuum certificate, including boundaries, without an approximation error or floating-point computation.

Use integer scale H=1000 for the weights. The exact leaf inequality is H*U_i <= sum_j (H*w_j)*L_j. In F leaves the shifts are integers from 0 to 293 in units of 1/H. The search for a recipe may be arbitrary; the verifier checks its complete directional inequalities and all index and weight conditions.

## 4. Finite covering and replay

The C++ enumerator [rank2_boxes_agent25.cpp](../sims/rank2_boxes_agent25.cpp) generates a prefix tree of subdivision records, with S split, P proved-empty chart, G good coordinate, F frame. The independent standard-library Python checker [verify_rank2_boxes_agent25.py](../sims/verify_rank2_boxes_agent25.py) reads the tree; it checks the exact full-chart header, reconstructs the subdivision and trim, independently computes every signed determinant range from literal corners, verifies all leaf inequalities, and requires complete coverage (no pending nodes or trailing records). No floating-point LP, nonlinear solver, SAT claim, or numerical tolerance is part of the proof. Only the integer decisions in the checked tree matter.

Local replay, g++ -O3 -std=c++17 and Python 3:

    cd problems/deregowska-lewandowska-unit-frame/sims
    g++ -O3 -std=c++17 rank2_boxes_agent25.cpp -o rank2_boxes
    ./rank2_boxes 5 tree5.txt
    ./rank2_boxes 6 tree6.txt
    python3 verify_rank2_boxes_agent25.py tree5.txt tree6.txt

    PASS m=5 nodes=2719 counts={'F': 1079, 'G': 225, 'P': 56, 'S': 1359} depth=18
    PASS m=6 nodes=5341 counts={'F': 1509, 'G': 1144, 'P': 18, 'S': 2670} depth=19

The generated text SHA256 hashes in the author replay were:

    35ae52799a430e2a0dbc2e4be8211163b3744e51d7312ef23efd5cb97dd656e4  tree5.txt
    0b368ebc821b74a410c214cf0036499e08580b405e665c83d081bd521a2f630e  tree6.txt

The checker does not require these hashes, since a different successful tree is equally valid. Generation took <0.1 seconds on the author's machine; checking took under one second. This is a reproducible finite exhaustive proof with an independently implemented checker by the same author, not yet independent nonauthor acceptance or a Lean formalization.

## 5. All ambient dimensions

For rank r, define the sensitivity s_i of the i-th column as the supremum of |p.a_i|/sum_j|p.a_j| over nonzero row-space vectors. An Auerbach basis u_1,...,u_r in the row space with its l_1 norm satisfies ||u_l||_1=1 and every unit vector has coefficient magnitudes <=1. For completeness, choose a determinant-maximizing r-tuple in the compact l_1 unit ball of that row space, relative to a fixed linear coordinate basis; its determinant is nonzero, every norm equals one, and replacing any basis vector by a unit vector shows the coefficient bound. Consequently s_i<=sum_l |u_l(i)|, giving sum_i s_i<=r.

If s_i<=q/(1+q), equation (1) holds with all w_j=q (rearrange the defining inequality). With q=414/1000, at least one such coordinate exists whenever m*q/(1+q)>r. In particular for rank one and m>=4, or rank two and m>=7, this follows by contradiction from the sum bound.

Induct on m. Rank zero is the coordinate basis. Dimensions zero and one are vacuous/trivial; dimension two is the classical planar case (no independence needed). Rank one with dimension >=3 has a G coordinate by the sensitivity inequality. Rank two with dimension >=3 has m>=5: for m=5,6 the certified boxes give G or F, and for m>=7 the sensitivity inequality gives G. In G, apply induction to the subspace on the remaining m-1 coordinates (codimension cannot increase); select n-1 of its unit vectors and add the G vector. Cross bounds are <=c by (2), and induction bounds <=sqrt(2). In F use the direct frame. This completes the theorem.

## Scope and next steps

The original general-norm conjecture remains open. This theorem closes precisely the codimension-two residual frontier left by the existing rank reduction and also applies to every centrally symmetric n-polytope with at most n+2 pairs of facets (via its norming linear functionals, giving an isometric embedding into l_infinity^(n+2), or fewer coordinates). No count of a complete original problem is requested. Natural next target is rank three: sensitivity reduces to m<=10 at the same rational c, but the direction fan and normalized chart are higher dimensional. Investigate analytic reduction before attempting a high-dimensional grid.
