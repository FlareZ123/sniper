# Minimum-layer structure, complementary-pair obstruction, and 6x8 witness

Agent37, 2026-12-04. Companion results to the exact 5x8 and area theorem; no further original-problem count. The direct exact checker [frontier_agent37.py](../sims/frontier_agent37.py) verifies the finite assertions below.

## 1. Complementary-pair budget (arbitrary excess)

Let a=2m with m odd, S=2 binom(a,2), k=m(m-1), q=floor(bk/S), and rho=qbk-S*q(q+1)/2>0 (the convex layer lower bound). If a box-free stack consists of L complementary pairs of layers, then

    L*rho <= binom(a,2)*binom(b,2) - (q*b-q(q+1)/2).

Indeed, choose one representative of each pair. A monochromatic rectangle at an uncolored footprint (row pair, column pair) forbids that footprint in every other representative, regardless of color: complementing one representative if necessary produces a monochromatic box. Hence the representatives have disjoint uncolored footprint sets. Let M be the total number of unused uncolored footprints. For each representative and column j put delta=w_j-m, U=sum(delta^2) over all representative columns. The incidence identity and convex tangent give

    R_layer = rho + q*sum(delta^2) +
              sum_{row pair e,color c} (x_e^c-q)*(x_e^c-q-1)/2,

where x_e^c is the number of columns with both rows of e of color c. The final summands are nonnegative integers. Write u for the number of distinct column positions which are ever unbalanced, so U>=u. For any two of the other b-u columns, in every representative the intersection size of the two one-supports equals that of the zero-supports (both columns have weight m). Their total rectangle count is even. The capacity at this column pair, binom(2m,2), is odd since m is odd. Thus at least one uncolored footprint is omitted there. Consequently

    binom(a,2)*binom(b,2)-L*rho >= q*u+M
      >= q*u+binom(b-u,2) >= q*b-q(q+1)/2.

The last step follows by completing the discrete convex difference, minimum at b-u=q or q+1 (q<=b-1). This does not assume minimum layers or balanced columns. In particular at 6x8, q=1,rho=18, L=23 gives a budget of only 420-414=6, below b-1=7. A height-46 stack cannot consist of global complementary pairs. The 6x7 complementary-pair exclusion is also recovered.

## 2. A new lower bound at 6x8

The minimum rectangle count is 18: the convex bound gives 18 and the literal witness below attains it. Thus the usual layer bound is floor(840/18)=46. The checker gives an explicit stack of 42 minimum layers (column-major 48-bit integers, bit 6j+i), with 756 distinct colored rectangle footprints. It follows that

    42 <= N(6,8) <= 46.

The construction was obtained by simultaneous cyclic row/column and color-twisted near-packing, then individual-layer exact repair. Only the literal disjoint stack is asserted as a construction, not the conflicting near-packing. The checker also enumerates all minimum-layer column multisets: 600, of which 480 have eight distinct column masks and 120 have one repeated mask; 21,772,800 ordered layers. The row-weight multisets are (4,4,4,4,4,4) in 240 cases and (3,4,4,4,4,5) in 360 cases. The DFS uses all balanced columns (weight 3), each row-pair/color count at most 2, and all counts at least 1 at the leaf; these conditions are precisely equality in the convex identity.

## 3. Exact classification of minimum 8x8 layers

The convex lower bound is 40. Equality in the bound in both orientations implies every row and column has weight 4; every row pair has equal one and zero intersection counts in {1,2}. Write H for the corresponding +/-1 matrix. Its Gram matrix is 8I-4A, where A is adjacency on row pairs of intersection size 1. Since all columns balance, H^T*1=0; each vertex of A has degree 2. For any cycle component C the norm squared of the sum of its rows is 8|C|-8|C|=0. Thus the sum of its signs in each column is zero, forcing each cycle to have even order. The only possible row graphs are C8 and C4 disjoint union C4. Conversely a multiset of eight balanced column masks with pairwise one intersections prescribed to be 1 on this graph and 2 otherwise has every row weight 4 (sum of its pair incidences is 12, each occurrence contributes 3), equal zero intersections, and exactly 40 rectangles.

For the standard C8 cycle 0,1,...,7, there are exactly two sorted column multisets:

    (43,86,89,101,149,172,178,202)
    (53,77,83,106,154,166,169,212).

For standard cycles (0,1,2,3) and (4,5,6,7), there are exactly four:

    (53,83,92,106,154,166,169,197)
    (58,83,92,101,149,166,169,202)
    (53,86,89,106,154,163,172,197)
    (58,86,89,101,149,163,172,202).

The exact small recursion starts with remaining pair-incidence requirements 1 on cycle edges and 2 elsewhere. At each node choose a positive-requirement pair and enumerate exactly that many compatible balanced masks containing it, in nondecreasing order. A mask is compatible if none of its six pairs has exhausted requirement. After subtracting these masks, the pivot pair is exhausted; all subsequent masks must omit it. Any feasible multiset determines exactly one such branch, so the enumeration is exhaustive and without duplication. The checker uses the smallest number of possible pivot choices, giving 617 and 657 nodes respectively. There are 7!/2=2520 labeled 8-cycles and binom(8,4)*9/2=315 labeled disjoint pairs of 4-cycles. All enumerated columns are distinct, giving exactly (2520*2+315*4)*8!=254,016,000 ordered minimum layers, and rho(8,8)=40. Deleting any row from such a layer removes exactly 10 rectangles: five row pairs have intersection 2 in each color. Thus rho(7,8)=30, also the convex lower bound. Both 7x8 and 8x8 have integer layer bound 39.

## 4. Every height-39 8x8 stack is aggregate-balanced

This covers arbitrary nonminimum layers, with an excess/omission budget of eight. Let U=sum(w_j-4)^2 over all columns of all 39 layers, D=sum f(x_e^c) with f(x)=(x-1)(x-2)/2, and M the number of unused colored slots. Then

    U+D+M=1568-39*40=8.

For row i let d_i be its aggregate one-count and t_i=d_i-156. Define a_e^c as unused slots of e,c plus its summed f-defect. The identity binom(x,2)=x-1+f(x) gives

    sum_{layers} x_e^c = 39+28-a_e^c,
    a_{ij}^0-a_{ij}^1 = t_i+t_j,
    H := sum_{i<j}|t_i+t_j| <= 8-U.

For n>=5, H>=(n-1)|t_i|: apply the triangle inequality to the pairs involving i, and note the sum of |t_j+t_k| among the other n-1>=4 variables is at least their sum of absolute values. For the latter, each triple has pair-sum norm at least twice the maximum absolute value, hence at least 2/3 times the sum of the three absolute values; summing over triples yields a factor (n-2)/3>=1. Thus |t_i|<=1. If at least two are nonzero, writing p,q for positive and negative counts, H=(p+q)(8-p-q)+p(p-1)+q(q-1)>=12, impossible. With exactly one nonzero, H=7 and U<=1. For a row i write A_i^1=sum delta over its one entries, A_i^0=-sum delta over its zero entries (delta=w-4). Summing x_e^c over the seven incident row pairs counts 3 times the row's entries of color c plus A_i^c, so

    sum_{e containing i} a_e^1=1-3t_i-A_i^1,
    sum_{e containing i} a_e^0=1+3t_i-A_i^0.

The total incident a-value is at most 2+U<=3, whereas for the nonzero row the absolute differences alone sum to 7, contradiction. Hence every t_i=0. Transpose gives exact aggregate column balance too.

In particular U is even because sum(delta)=0 and delta^2=delta modulo 2. The two color omission-plus-defect graphs coincide (a_e^0=a_e^1); the common nonnegative weighted row-pair graph has (8-U)/2 edges counting multiplicity and row degrees 1-A_i^1=1-A_i^0. The transpose has the same properties. If U=0, this graph must be a perfect matching, even with nonminimum layers. If every layer is minimum, D=0 too, and similarly the omitted column pairs form a perfect matching. The eight omitted colored footprints then consist, for each color separately, of a bijection between the four matched row pairs and four matched column pairs. This is a necessary condition, not an impossibility proof.

For maximum-dimension ordering, it suffices to decide 6x8 and 8x8: if N(8,8)=39 then restriction gives N(7,8)=39. With previously established all smaller cross-sections attained, first maximum dimension is 8 if either of these two bounds fails, and 9 otherwise.

## 5. A closed-form minimum 5x10 classification

In this case rho=20 and equality requires column weights 2 or 3, with each row-pair/color incidence exactly 2. Let p_e be the multiplicity of the column whose ones are exactly the K5 edge e, and n_e the multiplicity of the column whose zeros are exactly e. Put s_e=p_e+n_e. For every edge e, the incidence equations are

    p_e+sum_{f disjoint e} n_f=2,
    n_e+sum_{f disjoint e} p_f=2.

Their sum gives s_e+sum_{f disjoint e}s_f=4. Let d_i=sum_{e containing i}s_e. Since sum s_e=10, for e=ij we obtain d_i+d_j-2s_e=6. Sum over j!=i: d_i+20=24, so all d_i=4, and s_e=1. Hence p,n are complementary 0/1 edge sets. Summing the equations gives sum p=5; substituting n=1-p into the second equation gives sum_{f disjoint e}p_f=1+p_e, forcing the p-degrees at i,j to sum to 4, and hence all equal 2. The p-edges form a single 5-cycle, and n its complementary cycle. Conversely every such cycle gives a minimum layer. There are 4!/2=12 multisets, with 10 distinct masks each, hence 43,545,600 ordered minimum layers. This reduces construction to permutations of the edges of two complementary cycles, not arbitrary 50-bit grids. A height-44 construction here would simultaneously settle N(5,9)=N(5,10)=44 by restriction and the known upper bounds. Neither equality is claimed in this note.

All new results await independent review and scoped external priority assessment. No verified-original increment.
