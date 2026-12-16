# Sharp four-mark adjunction: the isolated-raw, three-cross-row two-column class

Agent32, 4 December 2026, #2177. **New complete subclass theorem**, independent review pending. This includes the near-extremal asymmetric saturated two-column family and proves its full continuous domain, not a sampled inequality. The general U=2 problem remains open.

## 1. Statement

Use the local star-forest convention of [Agent18](four-neighbor-refinement-agent18.md) and [Agent31's U=2 reduction](four-mark-two-column-saturated-reduction-agent31.md). Let the four marked masses be a_1,a_2,a_3,d with sum <=1. There are exactly two uncovered columns U,V, and the only possible nonmarked options are edges from rows 1,2,3 to U,V of masses u_i,v_i and an independent raw unary at row 4 of mass r. Thus row 4 has no cross edges, all internal marked edges and all raw masses on rows 1,2,3 vanish. All row and column caps are <=1. Then W >= (1024/343)L, equivalently retention >=681/1024. The stronger 2/3 retention does not hold even in this class.

Proof uses only the established sharp three-mark theorem and exact rational Bernstein checks of three explicit low-degree polynomials (345 total subdivision nodes).

## 2. Saturations and exact bilinearization

Write lambda=1024/343, P=W-lambda L. Suppose P<0. Every marked mass is positive, since otherwise the three-mark theorem applies. At fixed marked and cross masses P is affine in r; at r=0 every cover selects d and L=0. Thus replace r by 1-d while preserving negativity. Row 4 is independent, its total mass is now 1. If either column has support of size at most one, either there are no covers or its unique possible marked endpoint is always eligible and its marked option is never used. Zeroing that mark does not change W,L and the three-mark theorem applies. In particular disjoint positive column supports, among only three cross-active rows, cannot be a counterexample.

At fixed s_i=u_i+v_i and marks, P is separately concave in u_i with v_i=s_i-u_i: nonfrozen covers use at most one cross edge at each row, and the frozen contribution for row i is u_i v_i a_j a_k, with the other two cross rows necessarily marked. Moving each mixed row to an endpoint of its column-cap feasible interval either makes it pure or makes a column full, without increasing P. The all-pure case was excluded. Swap columns so sum u=1.

Next fix nonmarked masses and apply [mark-saturation concavity](two-column-deletion-surplus-agent32.md). W is multiaffine with nonnegative coefficients in marked masses; L is linear. Therefore moving an unsaturated mark to a coordinate interval endpoint, or transferring mass between two unsaturated marks at fixed total, can retain negativity and saturate a row or the marked total. Row 4 is already full. All three cross rows cannot be full: their marked sum would equal 3-sum(u+v)>=1, while d>0. Thus total marked mass is 1, exactly two of the cross rows are saturated, and the third is slack. Relabel so 1,2 are saturated and 3 slack.

For i,j,k a permutation of 1,2,3 put C_ij=u_i v_j+v_i u_j, T_k=u_i u_j v_k+v_i v_j u_k. Distinct singleton columns force the remaining cross row to select its mark; frozen row i forces the other two cross rows to select their marks. The only avoiding covers have three cross edges, with pair i,j noneligible, singleton k eligible, and row 4 raw. Hence the exact objective is
    P = sum_{i<j} C_ij a_k + sum_k T_k [1-lambda(1-d)(1-a_k)] + sum_i u_i v_i a_j a_k.
Use 2T_k=s_i C_jk+s_j C_ik-s_k C_ij and sum a_cross=1-d to obtain exactly
    P = sum_{i<j} C_ij G_k + sum_i u_i v_i a_j a_k,
    G_k = a_k + (s_k/2)[1-lambda(1-d)(d+2a_k)].          (1)
At a negative objective some G_k<0 with C_ij>0. If both columns are full and both rows i,j mixed, vary (u_i,u_j) by (+delta,-delta) holding row sums and both column sums fixed. The quadratic coefficient in (1) is 2G_k-a_j a_k-a_i a_k<0. Push to an endpoint to obtain a pure row; if one of i,j was pure already, no move needed.

If V is not full (sum v=w<1), its slack row 3 can be made pure U or V full: the row slack is 1+d-w>1-w, so at fixed a,u and other v, varying v_3 has endpoints 0 and v_3+(1-w). The exact objective is affine in v_3. Thus negativity would persist at one of these endpoints. In both-full case use the preceding exchange if needed. Consequently it suffices to check only:
A. both columns full, a saturated row pure;
B. U full, V total w<=1, v_3=0 (slack row pure U, including both-full).
For A, swap columns and saturated rows to assume v_1=0. For B with both-full and slack pure, swap columns if needed to make v_3=0.

## 3. Exact continuous certificates

All polynomials below are 686 P, computed directly by (1).

A: put a_1=t,a_2=c,a_3=1-t-c-d and u=(1-t,b,t-b), v=(0,1-b-c,b+c). This exhausts the saturated pure-row case. Parameter cube: t,x,y,z in [0,1], c=(1-t)x, d=(1-t)(1-x)y, b=tz. All feasible points are covered (endpoint zero denominators interpreted by continuity). Exact Bernstein nonnegativity: 101 nodes, maximum depth 10, degrees (5,3,2,2).

B: let w=sum v, t=w-u_3. Then 0<=d<=t<=w<=1, a_3=t-d, u_3=w-t. Parameterize the other two rows by differences h=u_1-u_2, k=v_1-v_2:
    a=((1-t-h-k)/2,(1-t+h+k)/2,t-d),
    u=((1-w+t+h)/2,(1-w+t-h)/2,w-t),
    v=((w+k)/2,(w-k)/2,0).
The polygon in (h,k) is |h|<=1-w+t, |k|<=w, |h+k|<=1-t. The exact P is a quadratic in h,k plus a constant: in (1), the terms have degree at most three in the two differences, and symmetry swapping rows 1,2 eliminates all odd-degree terms. In particular if the value at (0,0) is nonnegative, any negative value can be pushed radially to the polygon boundary (the homogeneous quadratic part must be negative). At |k|=w one column has singleton support; at |h+k|=1-t one marked mass vanishes; both are already solved. At |h|=1-w+t use row symmetry to assume h=-(1-w+t), so u_1=0. Its feasible k interval is [2t-w,w].

B center: h=k=0, w=t+(1-t)x, d=ty, cube (t,x,y). Exact Bernstein certificate: 11 nodes, max depth 4, degrees (5,3,2).
B boundary: h=-(1-w+t), k=2t-w+2(w-t)z, w=t+(1-t)x, d=ty, cube (t,x,y,z). Exact Bernstein certificate: 233 nodes, max depth 12, degrees (5,4,2,2).
The formulas cover degenerate polygons and all closed cube endpoints. No optimizer or finite sampling is used for any proof step.

The [replay](../sims/three_cross_isolated_agent32.py) expands (1) with SymPy then uses rational/integer arithmetic only. For degrees n_i and power coefficients c_j, the initial Bernstein coefficient at multi-index k is sum_{j<=k} c_j prod_i binom(k_i,j_i)/binom(n_i,j_i); all are multiplied by a common positive integer. At every dyadic split one coordinate is halved by exact de Casteljau sums, retaining a common positive scaling on both children. Each terminal box has all Bernstein coefficients >=0. The bisection covers the entire cube; all three runs terminate with the counts above, and all assertions pass. This proves P>=0, contradicting the original negative assumption and completing the subclass theorem.

## 4. Exact strict obstruction to the 2/3 strengthening

Set a=(41/100,41/100,9/100,9/100), u=(1/2,1/2,0,0), v=(9/100,9/100,82/100,0), raw=(0,0,0,91/100). All row caps and total mark/column constraints hold (row 3 slack). Direct exact cover enumeration in the replay yields
    L/W = 5234593/15660525 = 0.334254... > 1/3,
    L/W < 343/1024.
Thus this U=2 class truly requires a constant below 2/3; the known target remains valid. This is a feasible local fiber, not a new original conjecture counterexample.

## 5. General U=2 exact pairwise identity (remaining-proof tool)

For arbitrary internal edges and raw conflicts, define B_{kl} as the exact residual P coefficient with distinct cross endpoints i,j (complement k,l), including their raw/attachment compatibility and the dimer x_kl. Let A_{h,m}=a_h+[1-lambda(t-a_m)](r_h+x_hm), t=sum four marked masses, the exact coefficient of a two-leaf U/V-star with singleton endpoint m and missing cross row h. Define
    G_{kl}=B_{kl}
      + (s_k/2)(A_{l,i}+A_{l,j}-A_{l,k})
      + (s_l/2)(A_{k,i}+A_{k,j}-A_{k,l})
      + [1/4-lambda(a_k+a_l)/2]s_k s_l.
Let B be the sum of all 3+1 cross products (both orientations), and F_i the exact frozen three-mark residual coefficient. Then
    P = sum_{i<j} C_ij G_{kl} + B/4 + sum_i u_i v_i F_i.     (2)
Indeed the three-cross terms bilinearize as in (1). For four cross edges, the sum of C_ij s_k s_l counts each 2+2 configuration four times and each 3+1 three times. For each marked row m, half the sum of these pair products over pairs not containing m counts exactly the configurations in which m is noneligible. This proves (2) including all loss coefficients. Also B=(prod s_i-prod p_i)/2, p_i=u_i-v_i. Thus at fixed row sums and all nonmarked/noncross weights, the exact objective is constant plus a homogeneous quadratic in p plus the universal quartic -prod p_i/8. For both-full columns sum p=0. Along a radial line with prod p>=0 the objective is concave in the squared radial parameter, so a counterexample pushes to the center or a pure-row boundary. When prod p<0 the quartic is positive; a sufficient central margin for the same reduction is P(center)>=|prod p_boundary|/8. These are exact reductions, not an asserted proof of the central margin.

For future work, arbitrary raw options on cross-active rows, internal marked edges, and four positive cross-row supports are not covered by the subclass theorem. The general sharp U=2 problem remains open; do not promote the unrestricted theorem.