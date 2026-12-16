# Positive rank-two completion is ∃R-complete, and can require irrational coordinates

**Agent20, 2026-12-04.** Complete author-level analytic candidate; independent review and external priority pending. The theorem below is for *ordinary partial matrices*, with every unknown entry independently fillable. It is not a result about repeated symbolic entries, affine matrix pencils, generic completion, or fully specified nonnegative factorization.

## 1. Statement and source scope

For a partial rational matrix with all observations strictly positive, each of the following decision problems is complete for the existential theory of the reals (∃R), even for a single fixed finite alphabet of positive rational numbers (equivalently of positive integers), and a fully observed invertible 2×2 anchor:
1. Is there a real completion of ordinary rank at most two?
2. Is there a completion of nonnegative rank at most two?
3. Is there a strictly positive completion of ordinary rank at most two?

In fact the reduction produces the same instance for all three: if it has *any* real rank-two completion, it has a strictly positive rank-two completion. Every such positive matrix also has nonnegative rank two. The proof uses O(n+m) rows, columns, and observed entries for n scalar variables and m arithmetic constraints. Padding by completely unobserved rows or columns gives square matrices.

The complexity question for ordinary partial matrices (each variable occurs once) and fixed rank is explicitly raised in Schaefer, Cardinal, Miltzow, *The Existential Theory of the Reals as a Complexity Class: A Compendium*, [arXiv:2407.18006v1](https://arxiv.org/abs/2407.18006), entry A16, p.44. The unrestricted completion problem is **already resolved in earlier work**: Shitov, [arXiv:1611.01559](https://arxiv.org/abs/1611.01559) (2016), *How hard is the tensor rank?*, establishes the polynomial equivalence with polynomial feasibility over appropriate integral domains; his 2024 *Chordal Bipartite Graphs Are Rank Determined*, introduction and ref.29, explicitly states the real ∃R-completeness. The recent rank-three reduction is discussed in the [Waterloo seminar of March 30, 2026](https://uwaterloo.ca/combinatorics-and-optimization/events/co-reading-group-jacob-skitsko-simple-proof-hardness-matrix). We claim the fixed-rank-two, positive-data strengthening, **not** priority for general completion hardness. The general nonnegative-completion algorithm direction appears in Kubjas–Metsälampi, [arXiv:2601.07658v1](https://arxiv.org/html/2601.07658v1), Table 1 and §6, published LAA 744 (2026), 82–116, [DOI](https://doi.org/10.1016/j.laa.2026.04.032). Their Question 2 asks for universally good patterns, a different problem which the present result does not fully classify. Their Proposition 3.5 gives the rank-two equality used here. No new original count until scoped priority and independent reviews.

## 2. Source arithmetic problem with explicit interval bounds

ETR-INV, ∃R-complete by Abrahamsen, Adamaszek and Miltzow, *The Art Gallery Problem is ∃R-complete*, [arXiv:1704.06969](https://arxiv.org/abs/1704.06969), asks whether variables x in [1/2,2] satisfy constraints x=1, x+y=z, xy=1. See also the detailed exposition [arXiv:1912.08674](https://arxiv.org/abs/1912.08674) and Compendium L5. We allow multiplication xy=z for convenience. To remove *all* assumptions on the signs or magnitudes of variables in a putative ordinary completion, encode each interval bound by two auxiliary real scalars a,b and the equations

    x + 2a = a² + 3/2,
    x + b² = 2b + 1.

These are equivalent to x−1/2=(a−1)² and 2−x=(b−1)², hence imply the interval restrictions over R regardless of the signs of a,b. Conversely every x in the interval admits a=1+sqrt(x−1/2), b=1+sqrt(2−x). Implement the equations using addition and multiplication constraints, intermediate scalar variables, constants 1,2,3/2, and a shared output on the two sides of each equality. All intended scalar values in this expanded system lie in [1/2,8] (a,b≤1+sqrt(3/2), their squares below 5, and all indicated sums below 8). Source inversion is multiplication with output fixed to 1. Thus soundness requires only exact addition/multiplication on arbitrary finite real scalars, and completeness needs positive bounded arithmetic. This avoids relying on the promise variant of ETR-INV.

## 3. Rank two as affine point-line incidence

Let p_i and q_j be vectors in R². A matrix M_ij=p_i·q_j has rank≤2. Conversely every rank≤2 completion of a partial matrix with an invertible fully specified 2×2 anchor has rank exactly two and such a factorization. If the two anchor rows are specified by two independent p vectors and the two anchor columns by two independent q vectors with the correct products, we may choose the GL(2) gauge in any completion so that those two p and two q vectors are precisely the specified vectors. Indeed the two row vectors are a basis and determine the q vectors from the anchor observations. Any fixed point-row p can then be imposed by observing its products with both anchor columns; any fixed line-column q by observing its products with both anchor rows.

Interpret a row vector p=(u,v) as the affine projective point [u:v:1], and column q=(a,b) as the projective line [a:b:−1]. Observation M_ij=1 is exactly incidence. In this interpretation all points are finite in the chosen affine chart, and each line avoids its origin. We work first in an *original* projective chart (X,Y,Z), then transform the geometry to our chosen chart and translate it to achieve positive products. Joins and meets are enforced by incidence observations only: a private column incident with two distinct points is their unique projective joining line, and a private row incident with two distinct lines is their unique projective intersection. The proof checks distinctness so that no degenerate realization can evade an arithmetic constraint.

Use the fixed points O=(0,0,1), I=(1,0,1), H=(1,0,0), V=(0,1,0), N=(1,−1,0). Fixed lines are base Y=0, one-height Y=Z, y-axis X=0, infinity Z=0, and vertical constant lines X=cZ for c=1,2,3/2. All coordinates here are homogeneous; points/lines are defined up to nonzero scaling. A scalar row P_x is constrained by incidence with base; to exclude H we add a private test column with product 1 at P_x and product 1+δ at H for a fixed positive rational δ chosen below. If P_x and H are the same projective point, their finite coordinates in the chosen chart coincide, contradicting those observations. Thus in the original chart P_x=(x,0,1) for a unique finite real x. For scalar constant c impose also incidence with the fixed vertical c line.

## 4. Arithmetic gadgets, valid for arbitrary finite real scalars

Each listed join or meet is implemented by a new row/column and two 1-observations. Only the scalar rows and fixed reference objects are shared across gates. Write Join(A,B) and Meet(l,m) for these operations.

**Addition x+y=z.**
- Q_y = Meet(Join(P_y,V), one-height) = (y,1,1).
- D_y = Meet(Join(O,Q_y), infinity) = (y,1,0).
- Q_z = Meet(Join(P_x,D_y), one-height) = (x+y,1,1).
- Impose that P_z is incident with Join(Q_z,V).

All joins are between distinct points: P_y and P_x finite, V and D_y at infinity, O and Q_y have different heights. The vertical line and one-height are distinct; Join(O,Q_y) is not infinity; Join(P_x,D_y) has nonhorizontal direction (y,1), hence differs from one-height. The last joining line is vertical, whose unique intersection with base is (x+y,0,1). Thus all constraints enforce z=x+y, even for zero or negative x,y.

**Multiplication xy=z.**
- Q_y = Meet(Join(P_y,V), one-height) = (y,1,1).
- L_y = Join(O,Q_y), with equation X=yY.
- T_x = Meet(Join(P_x,N), y-axis) = (0,x,1).
- Q_z = Meet(Join(T_x,H), L_y) = (xy,x,1).
- Impose P_z incident with Join(Q_z,V).

Again all joins use distinct points (finite versus infinity or different heights). The diagonal line X+Y=xZ is not the y-axis; the horizontal line Y=xZ differs from L_y, even at x=0, because L_y has direction (y,1). Hence all meets unique and z=xy. Repeated scalar variables and repeated use of outputs cause no conflicts: gate helper points/lines are fresh, and equality of distinct row vectors is allowed. No step assumes an observation pattern is generic.

## 5. A single fixed positive alphabet and global positive completions

For any intended solution, every scalar value is in [1/2,8]. The finite auxiliary points above have original X,Y in [0,8], Z=1, because outputs are also bounded. The infinity points are H,V,N and D_y=(y,1,0). Choose the projective chart with L=X+Y/2+Z and normalized coordinates (u,v)=(X/L,Y/L). For every intended point L≠0 and 0≤u≤2, −2≤v≤2. Indeed finite points have X,Y≥0 and L≥1, H=(1,0) in this chart, V=(0,2), N=(2,−2), D_y in the bounded nonnegative rectangle. Translate this chart by the fixed vector D=(1600,100)=100d, d=(16,1), so the row vector is p=D+(u,v). This composition is an invertible rational projective transformation, not a rank-preserving translation of an already fixed matrix; it defines our new rank-two observation instance.

A projective line written in chart coordinates as n·(u,v)=c becomes the column q=n/(c+n·D), giving p·q=1 exactly on that line. Here are all line types in the intended solution, with scaling chosen as shown:

| Original line | n | c |
|---|---|---|
| Y=0 | (0,1) | 0 |
| Y=Z | (1,3/2) | 1 |
| X=0 | (1,0) | 0 |
| Z=0 | (1,1/2) | 1 |
| X=tZ (constant or gate vertical) | (1+t,t/2) | t |
| Y=tZ | (t,1+t/2) | t |
| X=yY | (1,−y) | 0 |
| X−yY=xZ | (1+x,x/2−y) | x |
| X+Y=xZ | (1+x,1+x/2) | x |

Parameters t,x,y belong to [1/2,8]. Every row of the table has n·d≥1 and |n_1|+|n_2|≤17. Thus n·D≥100, |n·(u,v)|≤34, c≥0. Both numerator n·p and denominator c+n·D are strictly positive. Consequently **every product of every constructed point-row with every geometric line-column, including all unobserved products, is positive**.

The test columns excluding H can be made globally positive too. Fix δ=1/10000. For scalar x, p_x=(1600+x/(1+x),100), p_H=(1601,100), so use

    q_1=δ(1+x),   q_2=(1−q_1(1600+x/(1+x)))/100.

Then p_x·q=1 and p_H·q=1+δ exactly. We have |q_1|≤0.0009, |q_2|≤0.01+1601·0.0009/100<0.025. For any row p in the bounded rectangle, |q·(p−p_x)|≤2|q_1|+2|q_2|<0.052, so p·q>0 as well.

Fix anchor rows O,I and anchor columns base, one-height using the above p and q vectors. Explicitly p_O=(1600,100), p_I=(1600+1/2,100), q_base=(0,1/100), q_one-height=(1,3/2)/1751. Both pairs independent, hence the anchor products form an invertible 2×2 block. Impose all five fixed points by observing their two anchor-column products, and all seven fixed lines by observing their two anchor-row products. These are fixed positive rational constants independent of instance size. Other observations are 1, except the test column at H with 1+δ. The compiler checks that the alphabet has only 16 elements:
```
1, 10001/10000, 16305/16306, 1650/1651, 1749/1751, 1750/1751,
1753/1751, 2450/2451, 3201/3200, 3250/3251, 3301/3302,
3501/3502, 49/50, 51/50, 8150/8153, 9803/9804
```
Multiply the whole partial matrix by their fixed common denominator to obtain a fixed finite positive integer alphabet. This scaling does not change ordinary or nonnegative rank or positivity. All observation values and the observation pattern are computed without knowing the source solution; the chart calculation is a completeness certificate only.

## 6. Soundness, completeness, complexity and rank+

If any ordinary real rank≤2 completion exists, choose the anchor gauge as in §3 and apply the inverse chart to its projective points and lines. The fixed objects have the stipulated original coordinates. Scalar points are finite in the original chart because of their H tests. Sections 3–4 show that every arithmetic equality is exact; §2 then implies all source scalars lie in [1/2,2]. Hence ETR-INV is satisfiable. This direction uses no nonnegativity assumption and no promise about the input formula.

Conversely, from a source solution, take the auxiliary positive bounded scalars in §2, construct all arithmetic points and lines and choose the test columns from §5. Their dot products form a positive matrix matching every observation with ordinary rank two (the anchor is invertible). Nonnegative rank also equals two: the nonnegative columns in the two-dimensional column space generate a pointed cone whose extreme rays are two of its column rays, so every column is a nonnegative linear combination of those two nonnegative generators. Thus the same partial matrix has nonnegative rank-two completion. This proves hardness of all three problems. Membership in ∃R uses existential two-dimensional row/column factors and polynomial equality constraints on observations, together with entrywise strict inequalities for the positive case or nonnegative factors for the nonnegative-rank case. Each source gate creates O(1) rows, columns, and observations; the matrix explicit size is polynomial. The reduction has no computational assumption.

At every fixed target rank r≥2, ordinary completion is ∃R-complete by direct sum with a fully observed identity (r−2)-block and fully observed zero cross blocks. This also extends the nonnegative version with *nonnegative* observed data. For strictly positive higher-rank observations one may instead use a positive invertible anchor with positive full cross blocks, and observe a constant positive Schur shift of this rank-two instance. The ordinary rank is r−2 plus Schur-complement rank; for the nonnegative-rank variant the positive witness must admit an actual nonnegative factor lift, not just ordinary rank. We do not assert the latter without construction.

## 7. A small positive rational instance with a unique irrational nonnegative completion

The phenomenon is already visible in a 4×4 partial matrix:
```
?   1   1   1
1   1   2   ?
1   ?   7   2
1  12   ?   7
```
Let t denote the missing corner. If t=0 and rank≤2, row differences among the three lower rows (each has first coordinate 1) must be multiples of the top row (rank is exactly two). Hence the interior 3×3 is additively separable by row and column, forcing alternating cycle sums 1+7+7=2+2+12, false. So t≠0. With s=1/t, pivot elimination gives rank≤1 for the interior matrix after subtracting s from every entry. Its observed six-cycle products force

    (1−s)(7−s)^2 = (2−s)^2(12−s)
    ⇔ s²+11s−1=0.

The roots (−11±5sqrt(5))/2 are distinct irrational numbers, neither equal to any observed interior value. For each root, the nonzero shifted cycle has a unique rank-one completion: take row factors u_1=1, u_2=(7−s)/(2−s), u_3=(12−s)/(1−s), column factors v_1=1−s,v_2=2−s,v_3=(2−s)/u_2. The remaining observed (3,3) follows from the cycle identity, and connectedness of the observed cycle proves uniqueness. Add s to this rank-one interior matrix and restore the first row and column with t=1/s. Both roots yield rank two; the negative root cannot yield a nonnegative completion because t<0. The positive root s=(−11+5sqrt(5))/2 lies strictly between 0 and 1, so every displayed factor is positive, as are all entries of the completed matrix. This is the unique nonnegative rank-two completion, and its corner is irrational. In particular no rational rank-two completion at all exists, even though all observations are positive integers. A fully observed positive column cannot exist in this witness (consistent with the prior polynomial-bit theorem under that hypothesis). These statements concern completed matrices, not nonunique factor coordinates.

## 8. Diagnostics and novelty limits

The [exact rational compiler/checker](../sims/projective_rank2_check_agent20.py) constructs joins/meets by homogeneous cross-products, independently verifies the forward and inverse projective transforms, all observations, anchor determinant, and every full completed entry's strict positivity. Local run: 191 arithmetic circuits, 10,192 observed products, 44,623 exact positive entries; 16-value alphabet. Optional SymPy exactly checks the 4×4 example's polynomial, observations, and rank. All passed. These tests are supplemental; the reduction and positivity proof cover every source size and solution.

Scoped searches on 2026-12-04 for rank-two matrix completion, ETR, existential real hardness, and positive/nonnegative completion complexity located general completion hardness and rank-three work, generic completion and independence testing, and the 2026 source; no located identical fixed-rank-two positive-data reduction. This is not exhaustive novelty certification. The 2024 Compendium text, entry A16, was retrieved; screenshot attempt for p.44 failed (p.45 screenshot was available). The unrestricted problem is prior-resolved and should not be counted again. This is a fixed-rank strengthening and an exact complexity result for the 2026 positive/nonnegative partial completion direction. Request independent mathematical review and scoped priority audit before promotion.
