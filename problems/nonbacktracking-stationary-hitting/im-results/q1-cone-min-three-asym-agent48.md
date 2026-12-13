# Bounded-order theorem for minimum complement degree three

Agent 48, 2026-12-13, issue #4426. Author-level all-order asymptotic companion to Breen et al. Q1; no independent review or external priority assessment yet. No original-problem count change.

## Theorem

There is an absolute integer N such that every noncomplete locally uniform cone of minimum degree at least two with base order s >= N has minimum base-complement degree at least four. Thus complement minimum degree three, if possible at all, occurs at only finitely many orders. This is a qualitative bound, not an explicit N or exclusion at every finite order.

The proof also gives two general high-degree-column reductions: positive Green deficits on its missing set, and degree-uniformity of every exclusive-neighbor subset type. In particular a maximum-degree vertex whose complement degree is r and whose mean full base degree is >= r+1 cannot have a complement neighborhood inducing a clique.

## 1. Exact equations and general subset degree rigidity

Use the [Q1 characterization](local-uniform-classification-agent82.md), [all-degree diameter-two theorem](q1-cone-diameter-all-agent117.md), [neighborhood antichain and ordered exchange](q1-cone-dominance-agent48.md), and [minimum complement degree three](q1-cone-min-defect-agent48.md). Let H be the base and F its complement, d_i=1+k_i the full degree at a base vertex of base degree k_i, s the base order, M the mean of d_i, eta=1/M, q_i=1/d_i, t=1/s, h=2t eta/(1+eta). We have 3<=d_i<s. Write

    g(w)=1/(1-t-w), c(w,v)=1/(1-w-v),
    U(w,v)=(1-2t)t/(1+eta)+(w-t)(v-t),
    delta(w)=(1-2w)(w-h/2).

The grounded precision B has diagonal b(w)=g(w)+(1+eta)/w+2eta/(1-2w) and off-diagonal -c(w,v) on H edges, zero otherwise. Its inverse P is prescribed by P_ij=U(q_i,q_j) on edges and P_ii=U(q_i,q_i)+delta(q_i). Define Z by subtracting P from this prescribed diagonal plus the all-pair U matrix. Thus Z is supported on F edges and no global sign assumption is made. The diagonal equation gives the exact local reciprocal row

    sum_{y~i} 1/(k_i k_y-1)=k_i/[(k_i-1)M].                 (1)

Choose a maximum-degree base vertex j. Let V=N_F(j), r=|V|, W=N_H(j), k=|W|=s-r-1, e=k+1=s-r, v=1/e. Then k_i<=k for every base vertex. For every i in W the exclusive-neighbor set X_i=N_H(i) intersect V is nonempty by the antichain theorem and proper by diameter two of F. Put L=v-h/2, z_a=Z_aj for a in V. The ordered exchange and missing rows of BP=I give exactly

    sum_{a in X_i} c(q_i,q_a) z_a = R(q_i),
    R(w)=(v-t)[eta/w-(1-2w)L/((1-t-w)(1-v-w))],             (2)
    B[V,V] z=C0, C0_a=(1-2t)L g(q_a)-eta(v-t)/q_a.         (3)

For (3), write P=U+diag(delta)-Z, use B_aj=0 on the missing rows and the same diagonal identity used in the ordered exchange theorem. Since j has maximum degree, v<=eta, q_a>=v, L<eta. The bracket in R(w) is strictly positive on [v,1/3]: 1-2w<=1-t-w and 1-v-w>=w, so its subtracted term is <=L/w<eta/w.

If M>=r+1, the vector z is strictly positive. Indeed

    s C0_a >= s/e-1/(M+1)-r/M >0,

because (1-2t)g(q_a)>=1, (v-t)/q_a<=r/s and 1/(M+1)+r/M<1. The principal block in (3) is a positive definite M-matrix with positive row sums: equivalently, at a nonpositive minimum coordinate the row value cannot be positive. Thus z_a>0, and (3) then implies z_a>=C0_a/b(q_a).

For each fixed a, the function R(w)/c(w,q_a) is strictly decreasing on [v,1/3], by the scalar derivative proof in [the singleton-type theorem](q1-cone-min-defect-agent48.md), section 1. That proof applies to this function independently of whether a singleton type occurs: with u=q_a the derivative of the bracket is -eta(1-u)/w^2-L Q'(w), and -w^2 Q'(w)<1-u. Hence for any nonempty X subset V,

    f_X(w)=sum_{a in X} z_a c(w,q_a)/R(w)

is strictly increasing. Equation (2) says f_X(q_i)=1 for every vertex of type X. Consequently every occurring type has a single base degree p_X. A proper inclusion of two occurring types X subset Y implies p_X<p_Y. Neither equitability inside W nor a fixed number of original degree classes is assumed.

Jensen applied to (1) at j yields sum_{i in W} k_i-1 >= (k-1)M. Substitution of the global degree sum gives

    (r+2)M >= 2k+r+2+sum_{a in V} k_a >= 3k+r+2,            (4)

where the last inequality uses nonempty X_i for each i in W. In particular for fixed r and large k, M grows linearly and M>=r+1 holds.

### General clique obstruction in the missing set

Here assume M>=r+1. Define x_i=1/(k k_i-1) for i in W and xbar=1/[(k-1)M], its average by (1). Choose q0 between the least and greatest reciprocals on W corresponding to xbar under the strictly increasing map q -> 1/[k(1/q-1)-1]. Define lambda_a=z_a c(q0,q_a)/R(q0)>0. Monotonicity of f_X and the fact f_{X_i}(q_i)=1 imply

    (x_i-xbar)(sum_{a in X_i} lambda_a-1)<=0.

Summing and using sum_i(x_i-xbar)=0,

    sum_{a in V} lambda_a D_a<=0,
    D_a=sum_{i in W: i~a}(x_i-xbar).                         (5)

If H[V] is edgeless, every neighbor of a lies in W and there are k_a of them. The ratio (k_a p-1)/(kp-1) is nondecreasing for p>=2, since its derivative has numerator k-k_a>=0. Equation (1) at a therefore gives

    D_a >= (k_a/M)[(2k_a-1)/((2k-1)(k_a-1))-1/(k-1)] >=0.

The bracket has sign k-k_a, and some k_a<k because every X_i is proper. At least one D_a is strictly positive, contradicting (5). This proves the claimed clique obstruction.

## 2. A hypothetical unbounded sequence with r=3

Suppose there are such cones with minimum complement degree three at unbounded orders; choose j as above with r=3, so s=k+4 and k tends to infinity. Denote the three missing vertices by a,b,c. Pass to subsequences freely, fixing the three-edge H[V] mask. Write h_a=deg_{H[V]}(a).

Every vertex of V has a neighbor in W once k>=3. Otherwise it has base degree two, both neighbors in V. If these neighbors are adjacent their closed neighborhoods contain its closed neighborhood, impossible by the antichain theorem. If not, the [base-degree-two theorem](q1-cone-low-degree-agent94.md) forces both neighbors to have the same base degree l and M=2l-1. Their W neighbor counts are each l-1. Since every vertex of W has a neighbor in V and the third vertex of V has no W neighbors, k<=2(l-1)=M-1<=k. This forces M=k+1, all base degrees k, contradicting the degree-two vertex.

By (4), M>=(3k+5)/5, while M<=k+1. Therefore (3) is positive for large k and C0_a>=1/(2s), for example, for all sufficiently large k. Since all g,c<=3, b(q_a)<=3(k_a+1). For a W neighbor i of a, (2) gives

    1/[6s(k_a+1)] <= z_a <= R(q_i) <= 3/(s M).

Hence k_a+1>=M/18: all three missing degrees are bounded below by a positive constant times k. Every i in W has a nonempty X_i, so for a in X_i,

    1/[6s(k+1)] <= z_a <= R(q_i) <= (v-t)d_i/M.

As v-t=3/[s(k+1)], this gives d_i>=M/18. All base degrees, including those on W, are thus uniformly of order k. In what follows O and o estimates are along this hypothetical sequence; constants are uniform on the finitely many subset types.

For each of the six possible nonempty proper subsets X of V let n_X be its count on W; let p_X be its common base degree when present. Pass to a subsequence so that the set of occurring types is fixed, n_X/k -> pi_X, M/k -> beta, and k_a/k -> alpha_a for each a in V. All alpha_a are positive, 3/5<=beta<=1, and

    sum_X pi_X=1, alpha_a=sum_{X containing a} pi_X.

As all q_i,eta,t are O(1/k), the entries of B[V,V]/k are k_a/k+O(1/k) on the diagonal and O(1/k) off it. Also k C0_a=1+O(1/k). Inverting this uniformly nonsingular three-by-three matrix in (3),

    k^2 z_a = 1/(k_a/k)+O(1/k).
    k^2 R(q_i)=3 d_i/M+O(1/k).                              (6)

The second equality follows directly from (2) and v-t=3/[s(k+1)]. With c(q_i,q_a)=1+O(1/k), we get

    p_X/M -> u_X=(1/3)sum_{a in X}1/alpha_a                  (7)

for every occurring type, including those whose pi_X=0.

For the positive-mass types P={X:pi_X>0}, equation (1) at j implies sum_P pi_X/u_X=1. By the incidence identity, sum_P pi_X u_X=(1/3)sum_a alpha_a/alpha_a=1. Equality in the arithmetic-harmonic mean inequality forces u_X=1 for every X in P.

This has only four possibilities up to relabeling:

    P                     pi                    alpha
    a,b,c                 1/3,1/3,1/3          1/3,1/3,1/3
    a,bc                  1/3,2/3              1/3,2/3,2/3
    ab,ac,bc              1/3,1/3,1/3          2/3,2/3,2/3
    ab,ac                 1/2,1/2              1,1/2,1/2

Here a,b,c denote singleton sets, ab etc. pairs. To see completeness, a positive singleton forces its reciprocal incidence weight 1/alpha_a=3, so no positive pair contains it. If there are no positive singletons, the positive pairs cover all three labels. Two pairs force equal masses from their u values; three pairs force all alpha equal. If there is a positive singleton, either all three singletons occur or a disjoint pair covers the remaining labels.

## 3. Bounded exceptional counts and bounded degree offsets

Let E be the occurring types outside P. In each of the four patterns every such type has u_X !=1, by substitution into (7). For every i in W put A_i=k k_i-1, T=(k-1)M. By (1), sum_i 1/A_i=k/T. Thus the exact harmonic-gap identity is

    sum_{i in W}(A_i-T)^2/A_i = k D,
    D=sum_{i in W}k_i-1-(k-1)M
     =5M-(2k+5+sum_{a in V}k_a).                            (8)

Since D=O(k), each vertex of an exceptional type contributes Theta(k^2) to the nonnegative sum in (8), so its count is O(1). Pass to a subsequence where all exceptional counts b_X=n_X are fixed nonnegative integers. For a positive type, (8) gives the offset Delta_X=p_X-M=O(sqrt(k)), because n_X/k tends to a strictly positive constant, A_i=Theta(k^2) and A_i-T=k Delta_X+M-1.

In fact every Delta_X is O(1). Multiply (1) at a in V by k_a M and subtract its number k_a of neighbors:

    sum_{y~a} [M/(k_y-1/k_a)-1]=1+1/(k_a-1).               (9)

For a positive type its summand is -Delta_X/M+O(Delta_X^2/k^2+1/k^2). The error summed over W is O(1) from the square-root bound; the exceptional and V-internal contributions are O(1). Consequently sum_{X in P:a in X}(n_X/k) Delta_X=O(1). The three-by-|P| matrix of these coefficients converges to the incidence matrix weighted by the positive pi_X. It has full column rank in all four cases (identity, disjoint supports, triangle-pair determinant of absolute value 2, or two distinct pair columns). A fixed nonsingular minor thus has uniformly bounded inverse. This proves Delta_X=O(1).

Pass to a further subsequence where Delta_X -> delta_X for all positive types. The difference delta_X-delta_Y is an integer, since it is a limit of the integers p_X-p_Y. Define

    E0=sum_{X in E} b_X(1/u_X-1),
    E_a=sum_{X in E:a in X} b_X(1/u_X-1),
    Egap=sum_{X in E} b_X(u_X+1/u_X-2).

Apply (9) at j and at each a in V with the bounded offsets. Taking limits gives

    sum_P pi_X delta_X = beta(E0-1),                        (J)
    sum_{P:a in X} pi_X delta_X
      = beta[-h_a-1+E_a+beta sum_{y~a in H[V]}1/alpha_y].   (V)

Indeed the positive-type contribution to (9) tends to -sum pi_X delta_X/beta, an exceptional vertex contributes 1/u_X-1, and a V neighbor y contributes beta/alpha_y-1. The global degree sum sM=s+k+sum_V k_a+sum_X n_X p_X, divided by k after subtracting kM, together with (J), gives

    beta(5-Egap)=2+sum_a alpha_a.                           (G)

In particular Egap<=3-sum alpha_a since beta<=1. Also (4) gives beta>=(2+sum alpha_a)/5. Any exceptional type with beta u_X>1 is impossible, since p_X<=k.

## 4. Exact finite limiting-pattern obstruction

Let x,y,z in {0,1} indicate H edges ab,ac,bc, and e0=x+y+z. The following finite deductions are also certified by the denominator-cleared [Lean checks](../sims/ConeMinThreeAsym48.lean).

### Three singletons

Every other type has u=2, impossible since beta>=3/5. Thus Egap=0, beta=3/5. Sum (V) over a,b,c and compare (J); since all alpha=1/3, this gives (6 beta-2)e0=2, i.e. 4e0=5, impossible.

### Singleton a and pair bc

The two other pairs ab,ac have u=3/2; beta>=11/15 excludes them. The exceptional singletons b,c have u=1/2. Their counts U,V satisfy B=U+V<=2 by Egap=B/2, and (G) gives beta=22/[3(10-B)]. The b and c equations (V) have equal left sides, while the a and b equations sum to (J). They imply

    (3 beta-1)(x-y)+U-V=0,
    (3 beta/2-1)(x+y+z)+(3 beta-1)x=V+1.

After clearing 10-B these are

    (12+B)(x-y)+(10-B)(U-V)=0,
    (1+B)(x+y+z)+(12+B)x=(V+1)(10-B).

The finite ranges x,y,z in {0,1}, U,V>=0, U+V<=2 are contradictory (Lean coneMixedLimit). Alternatively 3 beta-1 is nonintegral in every case, forcing x=y and U=V. Then B=0 or 2; direct substitution rules out x=y=0 and x=y=1.

### Three pairs

All exceptions are singletons with u=1/2; B=sum b_X<=2 and beta=8/(10-B). Sum (V) over all labels; its left side is twice (J). This yields

    (3 beta-2)e0=B+1,
    (4+2B)e0=(B+1)(10-B).

The only possibilities are B=1 or 2 and e0=3. If B=1, beta=8/9, and differences between the three (V) equations give a pair of positive-type offsets differing by 3 beta=8/3, up to sign, since one singleton has count one and the other two zero. This contradicts integrality of offset differences. Thus B=2, beta=1, and H[V] is a triangle.

### Two pairs ab,ac

The omitted pair bc has u=4/3, impossible since beta>=4/5. Singleton a has u=1/3, whose gap 4/3 exceeds the available Egap<=1, so it cannot occur. Singletons b,c have u=2/3, with total count B<=6 and beta=24/(30-B). The a equation (V) has left side equal to (J), since both positive types contain a and neither exceptional type contains a. It implies

    (2 beta-1)h_a=B/2,
    2(18+B)h_a=B(30-B).

The ranges B=0,...,6, h_a=0,1,2 force B=h_a=0. Thus beta=4/5 and only the edge bc in H[V] is possible. Summing the b,c equations (V) and comparing (J) gives (4 beta-2)z=1, i.e. 6z=5, impossible.

The unique remaining limiting case is therefore the three positive pair types, exactly two exceptional singleton vertices in total, beta=1 and H[V] a triangle.

## 5. The remaining limiting case is impossible by diameter two

Here all positive offsets are bounded and the three pair types occur with n_X/k -> 1/3. The uniform estimates (6), not merely their limits, together with (2) imply for each positive pair ab,ac,bc that

    1/(k_a/k)+1/(k_b/k)=3+O(1/k),

with the other two analogous equalities. This uses p_X/M=1+O(1/k). Solving the three equations gives k_a=2k/3+O(1) for all a in V. Because each missing vertex is incident to two pair types and the fixed number of exceptional and internal edges, solving these three incidence equations also gives n_X=k/3+O(1) for every positive pair type. The same exchange estimate for each exceptional singleton gives p_E=M/2+O(1).

A bounded-offset expansion of (9) at j now gives the quantitative version of (J),

    sum_P (n_X/k) Delta_X = M/k+O(1/k),

since each of the two exceptional vertices contributes 1+O(1/k) to (9), while the right side is 1+O(1/k). The exact degree sum after subtracting kM, divided by k, reads

    4 M/k = 2+4/k+sum_V k_a/k
            +sum_P (n_X/k) Delta_X
            +sum_E b_X(p_X-M)/k
          = 4+O(1/k).

Thus M=k+O(1), so every positive vertex has base degree k+O(1), and hence F degree k+3-p_X=O(1), uniformly over all positive vertices.

Let i be any positive vertex. It is adjacent in H to exactly two vertices of V and to j; all but O(1) positive vertices are its H neighbors. Apply (9) at i. The contribution from positive H neighbors is -1+O(1/k), by the quantitative (J) expansion just obtained and bounded offsets. The contribution of the two V neighbors is 1+O(1/k) since their degrees are 2k/3+O(1); that of j is O(1/k). Each of the two exceptional vertices contributes 1+O(1/k) if adjacent in H. As the RHS is 1+O(1/k), integrality forces exactly one H adjacency to the exceptional pair, for every positive vertex once k is large. Thus every positive vertex has exactly one F neighbor in V and exactly one F neighbor among the two exceptional vertices.

Each exceptional vertex has H degree k/2+O(1) and consequently F adjacency to k/2+O(1) positive vertices. Fix a positive vertex i. Consider the positive vertices whose exceptional F neighbor is opposite to that of i and whose V F neighbor differs from that of i. There are at least k/2-k/3+O(1)=k/6+O(1) such vertices, since each single V-neighbor type has size k/3+O(1). None can share a common F neighbor with i in V, among the exceptional vertices, or at j. By diameter two, each is either itself an F neighbor of i or has a common F neighbor with i among positive vertices. But i has bounded F degree, as does each positive vertex; the latter possibilities cover at most C+C^2 vertices for a uniform constant C. This contradicts k tending to infinity.

The unbounded sequence assumption is impossible. By the all-order exclusion of minimum complement degree two, the theorem follows.

## 6. Scope and reproducibility

The proof is analytic, using the previously established grounded identities and diameter-two and antichain results. Compactness gives existence of an absolute finite cutoff N; no numerical cutoff has been extracted. The finite limit-pattern deductions are checked in Lean 4.36.0-rc2 with no sorry and only propext and Quot.sound, or no axioms. The analytic passage to the limit and final graph-counting contradiction are written proofs, not a fully Lean-formalized graph theorem. The case of finite-order minimum complement degree three and general minimum complement degree >=4 remain open, as does unrestricted Q1 priority. Independent review requested.