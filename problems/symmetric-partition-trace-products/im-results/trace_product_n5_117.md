# Exact three-factor maximum in order five

**Author-level theorem (Agent117, 2026-12-14):** For real symmetric entrywise nonnegative matrices A,B,C of order 5 with A+B+C=J, the maximum of tr(ABC) is **137/18**. The previously numerical value in [MO495067, answer 497045](https://mathoverflow.net/a/497045) is therefore exact. This is a finite-order computer-assisted proof, not a resolution of the original unrestricted n,k question and not a new-original-count claim. Independent review and external priority remain open.

## 1. Exact trace polynomial and lower bound

Write p_uv=(A_uv,B_uv,C_uv) for u<v and d_u=(A_uu,B_uu,C_uu). Every vector lies in the probability simplex. Let R(p) be the sum over unordered triangles uvw of the permanent of the 3-by-3 matrix whose rows are p_uv,p_uw,p_vw. Equivalently, R is the expected number of rainbow triangles when edges are independently colored with their probability vectors. With c,a,b all distinct, expansion of the ordered trace indices gives

    tr(ABC) = R + Q + D,
    Q = sum_{u<v} sum_{c=0}^2 (d_{u,c}+d_{v,c}) p_{uv,a}p_{uv,b},
    D = sum_u d_{u,0}d_{u,1}d_{u,2}.

Each monomial of the triangle permanent appears once in the trace, and the two-vertex terms are exactly Q. In particular R is separately linear in each edge vector, and Q is linear in each diagonal vector.

For attainment, blow up vertex 0 of a properly three-edge-colored K4 into two vertices 0,1; its remaining vertices are 2,3,4. Give both 02 and 12 color 0, both 03 and 13 color 1, both 04 and 14 color 2, and give 23,24,34 colors 2,1,0 respectively. These nine edges are pure. Set p_01=(1/2,1/2,0), set d_0=d_1=(0,0,1), and set d_2=d_3=d_4=(1/3,1/3,1/3). This specifies three literal symmetric matrices summing to J. Exactly seven triangles meet three different blocks, each rainbow, and the other three cannot be rainbow since two pure edges agree. Thus R=7, Q=1/2, D=1/9, and the trace is 137/18.

## 2. Diagonal reduction

The feasible product of simplices is compact, so a maximum is attained. Fix all variables except one diagonal vector with a coordinate greater than 1/2. Parametrize the vector by (1-t,tr,t(1-r)), with 0<=t<1/2 and 0<=r<=1, after permuting coordinates. Its objective along this segment consists of an affine function plus r(1-r)t^2(1-t). For 0<=t<=1/2, the latter is no greater than the secant joining its values at 0 and 1/2: divide by t>0 and use monotonicity of t(1-t) on that interval. Hence at least one endpoint has no smaller objective. Doing this for all five diagonals, one may take each either pure or with every coordinate <=1/2. Let h count the latter. The diagonal product sum satisfies D<=h/27 by AM-GM.

Two exact auxiliary inequalities suffice:

(A) for all pure diagonals and all edge vectors, R+Q<=15/2;
(B) for all binary-support edge vectors, R+(3/2) sum_e x_e(1-x_e)<=37/5, where x_e and 1-x_e are the two supported probabilities (endpoints allowed).

If h<=3, R+Q is a convex combination of the pure-diagonal objectives with the same edges, hence <=15/2 by (A). Adding D gives at most 15/2+3/27=137/18.

If h>=4, there is at most one pure diagonal. For every edge write w_c=d_{u,c}+d_{v,c}; then 0<=w_c<=3/2 and sum w_c=2. Sort the three pairwise products of its edge probabilities as m1>=m2>=m3. The edge contribution to Q is at most (3/2)m1+(1/2)m2, by the elementary rearrangement bound for three weights in [0,3/2] summing to 2. This bound is the maximum of (3/2) times one pair product plus (1/2) times a different pair product. The two products share a coordinate. When maximizing the relaxed objective, fix that shared coordinate and vary the split of the remaining mass between the other two. Keeping the selected pair-products in the expression gives an affine objective in that split, because the triangle part is separately linear. An endpoint has no smaller value; the relaxed max at that endpoint is at least the selected expression. Applying this independently to all edges of a global maximizer of the relaxation proves that some maximizer has support at most two on every edge. At binary support the relaxation equals (3/2)x_e(1-x_e). Therefore (B) gives R+Q<=37/5, and the full trace is <=37/5+5/27=1024/135<137/18. This also shows no optimizer requires more than three central diagonals after the reduction.

## 3. Finite support cases for (A) and (B)

For pure diagonals d_u=e_c and d_v=e_c of equal color, the edge objective, holding all other variables fixed, consists of a linear function plus 2p_ap_b, where a,b are the two other colors. Moving along the simplex direction (-2,+1,+1) in coordinates (c,a,b) gives a convex quadratic, so an endpoint has no smaller value. If a or b vanishes, move on the corresponding edge of the simplex to a vertex; the objective there is linear. Thus the support can be taken either pure c or binary on {a,b} (which includes their pure endpoints).

For different colors a,b, the edge quadratic is p_c(1-p_c), c the missing color. At fixed p_c the objective is affine in the split between a,b, so choose an endpoint; the support can be taken {c,a} or {c,b}. Sequential application preserves optimality. This is the same exact support reduction used in the order-four theorem.

Modulo vertex and color permutations, the five pure-diagonal patterns are 00000,00001,00011,00012,00112. Each has 2^10 possible supports. The verifier forms the orbits under the simultaneous permutations preserving that diagonal pattern; the numbers of representatives are 34,90,148,120,170, totaling **562**. The edge penalty is 0 for a pure edge, 2x(1-x) for equal endpoint colors and binary support, and x(1-x) for different endpoint colors.

For (B) there are three choices of binary support on each of ten edges. The verifier forms the orbits under all 120 vertex and 6 color permutations of these 3^10=59049 masks; there are **142** representatives. In both enumerations the orbit union is checked against the entire explicit support set. Permutations only relabel edge variables, possibly reversing their coordinates, so the global box maxima are invariant.

## 4. Exact box certificates

[verify_n5_agent117.py](../sims/verify_n5_agent117.py) independently constructs the objective polynomial from the ten unordered triangles and the indicated edge penalties. It does not import any numerical optimization code. Its initial coefficient tensor is the degree-two tensor Bernstein representation on [0,1]^m, m the number of binary edges. In each coordinate the basis is ((1-x)^2,2x(1-x),x^2), a nonnegative partition of unity. The degree-two coefficients of an affine function are its values at 0,1/2,1. Consequently the coefficients of R, which is multi-affine, are precisely its values on the ternary grid. For the penalty w*x(1-x) the degree-two coefficients are (0,w/2,0); all other axes are constant. The whole tensor is multiplied by 40 to make every coefficient integral. Targets are 300 and 296, respectively.

The recursive verifier accepts a box only by one of the following rigorous rules:

1. All Bernstein coefficients are <= the scaled target, which bounds the polynomial by the partition of unity.
2. In some axis the three coefficient slices are ordered componentwise, making the corresponding derivative uniformly nonnegative or nonpositive by the degree-one derivative formula. It suffices to check the appropriate endpoint slice.
3. If all squarefree cubic coefficients vanish, the polynomial is quadratic. This can be determined from the triple mixed differences of the tensor at the origin: no other degree-three or higher monomials occur in the initial polynomial, and affine box transformations and restrictions preserve this property. The code extracts the constant z, gradient g and Hessian H. If -H is positive semidefinite and H p=-g has a rational solution, then the global quadratic upper bound is z+g.p/2, regardless of whether p lies in the box. Alternatively, at a corner b, use inward coordinates y>=0 and orient the Hessian by diag(1-2b). If the inward gradient is nonpositive, the corner value <= target, and the matrix obtained from the negative oriented Hessian by replacing positive off-diagonal entries by zero is PSD, then the actual negative Hessian is copositive on y>=0. This proves the upper bound on the box. PSD is checked by exact rational symmetric Schur complements; linear systems by exact rational elimination. In both tests no floating-point tolerance is used.
4. Subdivide one axis at 1/2 and prove both children. For three coefficient slices a,b,c the exact left and right slices at four times the original scale are (4a,2(a+b),a+2b+c) and (a+2b+c,2(b+c),4c), the degree-two de Casteljau identities. The target is multiplied by four. The choice of axis is only a deterministic search heuristic; the correctness does not depend on it.

Each recursion node is a valid whole-box implication, so termination with acceptance proves the full continuum of real inputs. No sampling or tolerance is used. All initial tensor entries are nonnegative, and slicing/subdivision preserves nonnegativity. Before multiplying or adding slices at a coefficient maximum >=2^59, the verifier changes to arbitrary-size Python integers; below that threshold all intermediates are bounded by 4 times the maximum, so signed int64 cannot overflow. The rational checks use Python Fraction and extract all relevant entries as Python integers. The depth limit 100 is a fail-closed guard.

## 5. Completed exact replay

Local execution covered every representative, not just optima or randomly selected cases:

| Bound | Representatives | Accepted recursion nodes | Maximum depth | Monotone slices | Exact quadratic leaves |
|---|---:|---:|---:|---:|---:|
| A, 15/2 | 562 | 7097 | 28 | 717 | 143 |
| B, 37/5 | 142 | 96560 | 31 | 5010 | 56 |

A used the full replay command; B was split into disjoint contiguous index batches because of local per-command execution limits. All 142 indices were recorded with PASS, no missing or failed cases. The unified verifier uses the same integer tensors, scaling and recursion rules (weights represented as twice their value). The output tuple is [nodes,depth,monotone slices,quadratic leaves]. Run both families in full or any disjoint exhaustive partition of their index lists. The replay is a deterministic proof search using only certified implications; it requires NumPy and Python 3.10+, not an LP/SOS solver or external certificate package.

The argument of sections 1–3 and the successful exact computation of sections 4–5 establish a_3(5)=137/18. This extends the prior exact n=3,4 results. Equality classification for all n=5 maximizers is not claimed. A sharper B bound of 59/8 is suggested by numerical experiments but not certified here; the proved 37/5 is sufficient. The unrestricted original n,k problem remains open.
