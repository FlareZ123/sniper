# Dilations 3 and 4: exact small-support and two-level fiber optima (A50)

Author-level companion to MO 512663 and [A25's all-dilation cyclic-fiber variational reduction](cyclic-fiber-agent25.md). No additional original-problem count. The full unrestricted m=3,4 sparse constants remain open; the following solves two substantial restricted classes.

## Theorems

Let m=3 or 4, let G be a discrete abelian group, and assign nonnegative centered real interval lengths ell_g of finite support with total mass L. Write

    C_{a,b}(t)=length([-a/2,a/2] intersect (t+[-b/2,b/2])),
    F= sum_{g1-g2=m(g3-g4)} integral_R C_{ell_g1,ell_g2}(mt) C_{ell_g3,ell_g4}(t) dt,
    c_m=(3m-1)/(3m^2).

1. If at most m lengths are positive, then F<=c_m L^3. If L>0, equality requires all positive lengths equal. In particular for G=Z/m, the maximum is exactly c_m: 8/27 for m=3 and 11/48 for m=4. Uniform positive lengths on any nonempty support attain equality in this group.
2. If the kernel of multiplication by m on G has cardinality at most m and the positive lengths take at most two distinct values, then F<=c_m L^3, without any bound on the number of positive fibers. This applies to every cyclic group Z/m^j in the A25 reduction.

The two-level theorem eliminates the natural one-large-fiber/many-small-fibers mechanism that beats the interval for m>=5. It does not assert that every configuration can be reduced to two levels.

## 1. Small support: explicit finite cubic certificate

Let r(d,t)=sum_g C_{ell_g,ell_{g+d}}(t), with the sum over finite support as usual. For a fixed real x, the level sets of fiber indices G_x={g:ell_g>=2|x|} are nested as |x| varies (zero lengths may be omitted at a null boundary). Hence |G_x intersect (G_{x-t}+d)|<=min(|G_x|,|G_{x-t}|)=|G_x intersect G_{x-t}|. Integrating gives r(d,t)<=r(0,t). As F=sum_d integral r(md,mt)r(d,t)dt, it follows that

    F <= sum_{i,j,k} J_m(a_i;a_j,a_k),
    J_m(a;b,c)=integral_R (a-m|t|)_+ C_{b,c}(t)dt
       = a^2 min(b,c)/m + ((a-m(b+c)/2)_+^3-(a-m|b-c|/2)_+^3)/(3m^2).

The identity follows by integrating the difference of the two triangular overlap profiles
C_{b,c}(t)=((b+c-2|t|)_+-(|b-c|-2|t|)_+)/2. This is the same J_m formula as A25; our new result is its exact finite-support optimization for m=3,4.

Pad to m lengths and sort a_1>=...>=a_m>=0. Let gap variables x_i=a_i-a_{i+1}>=0 (a_{m+1}=0), so a_i=sum_{j>=i} x_j. Define S=sum_i a_i, Q=sum_i a_i^2, B=sum_i(2i-1)a_i. The cleared cubic deficit is

    P = 24m^2(c_m S^3 - sum_{i,j,k} J_m(a_i;a_j,a_k))
      = (24m-8)S^3 - 24m Q B - sum_L c_L (L(x)_+)^3.

Here the multiset of linear forms comes from every ordered i,j,k: +1 for 2a_i-m(a_j+a_k), -1 for 2a_i-m|a_j-a_k|. Absolute differences are linear on the sorted chamber. Equal forms are collected with integer multiplicity c_L; forms nonpositive on the whole orthant may be discarded. The identity for Q B uses that exactly 2k-1 ordered pairs (j,l) have max(j,l)=k.

The positive orthant is covered by finitely many simplicial cones on which all form signs are fixed. Here is an explicit constructive algorithm, using only integer arithmetic. Start with the coordinate rays. For any mixed-sign hyperplane h and cone rays v_1,...,v_m, choose a positive ray u and a negative ray v, and insert the primitive ray w=(-h(v))u+h(u)v on the plane. Replace either u or v by w, producing two cones whose union is the old cone: subtract from the two nonnegative coefficients of u,v the largest possible common multiple of the positive coefficients in w. At least one of the two original coefficients is then zero. Each child has fewer nonzero-sign rays for this plane, so recursively splitting terminates. Iterate over all mixed-sign planes, preserving every earlier fixed sign. Planes are primitive integer vectors with first nonzero coordinate positive, ordered by number of nonzero coordinates then lexicographically. No geometric approximation is used.

On a final cone C, express x=sum_i t_i v_i, t_i>=0. Set S_i=S(v_i), B_i=B(v_i), Q_ij=sum_k a_k(v_i)a_k(v_j), L_i=L(v_i). Since all signs are fixed, P is an ordinary cubic. Its symmetric trilinear coefficients, multiplied by 3, are

    T_ijk = 3(24m-8) S_i S_j S_k
          - 24m(Q_ij B_k + Q_ik B_j + Q_jk B_i)
          - 3 sum_{active L} c_L L_i L_j L_k.

Then 3P=sum over ordered i,j,k of T_ijk t_i t_j t_k. The exact [small-support Python certificate](../sims/seva_small_fibers50.py) verifies every unordered coefficient (symmetry covers all ordered ones). Results:

| m | mixed-sign planes | retained linear forms | cones | unordered coefficients per cone | negative coefficients | zero coefficients |
|---|---:|---:|---:|---:|---:|---:|
| 3 | 10 | 16 | 60 | 10 | 0 | 15 |
| 4 | 34 | 38 | 142560 | 20 | 0 | 304 |

Thus P>=0 everywhere. The same check shows that the only rays with zero diagonal T_iii are the original coordinate rays, and no two different zero-diagonal rays within a cone have both mixed coefficients T_iij and T_ijj zero. Therefore P=0 at a nonzero x forces exactly one nonzero gap, i.e. all positive lengths equal. For G killed by m, r(md,mt)=r(0,mt) for every d, so the first inequality is equality; uniform support of k positive lengths directly has F=k^3 J_m(a;a,a)=c_m(ka)^3. This proves Theorem 1.

## 2. A rank-sensitive upper for arbitrary support

For Theorem 2 let the sorted positive lengths be a_1>=...>=a_N, and assume |ker(m:G->G)|<=m. At fixed four real coordinates satisfying the dilation equation, let s_i be the sizes of their level sets of fiber indices. The number of group solutions is at most min(s1 s3 s4,s2 s3 s4,m s1 s2 s3,m s1 s2 s4), by choosing three slots and solving for the fourth (at most m choices if the coefficient is m). Hence it is bounded by

    min(s1,s2) min(s3,s4) min(max(s3,s4), m max(s1,s2)).     (1)

For t>=0 write the real coordinates as z+mt/2,z-mt/2,w+t/2,w-t/2. Their max absolute values within the pairs are |z|+mt/2,|w|+t/2, and min absolute values are ||z|-mt/2|,||w|-t/2|. The bound (1) is invariant under z->-z, w->-w, and reversal of t. Thus integrate over z,w,t>=0 and multiply by 8. Define

    L(A,B;s) = length{z>=0 : z+s/2<=A/2, |z-s/2|<=B/2}
             = (min(A-s,s+B)-max(0,s-B))_+/2.

For z,w,t>=0 the lower-size index set of each pair corresponds to its max absolute coordinate. Expand (1) by choosing i<=min(s1,s2), j<=min(s3,s4), and k<=min(max(s3,s4),m max(s1,s2)). The last condition is equivalent to k<=max(s3,s4) and ceil(k/m)<=max(s1,s2). Consequently

    F <= U_m(a):= 8 sum_{i,j,k=1}^N integral_0^infty
                    L(a_i,a_ceil(k/m);mt) L(a_j,a_k;t) dt.     (2)

This bound is valid for any sorted length array and any G with the stated kernel bound. It is often strictly stronger than dropping the group constraint in §1. When N<=m, the parent length a_ceil(k/m)=a_1, and summing the two half-overlaps in the second pair recovers exactly the §1 upper.

## 3. Two-level reduction and complete polynomial certificate

Suppose there are k positive lengths a and l positive lengths b with a>=b>0; the uniform case is immediate or included. By homogeneity divide lengths by b and normalize the number of long fibers to 1 in the cubic expression. Put x=a/b>=1, h=l/k>=0. Let

    f(t)=(x-t)_+ + h(1-t)_+,
    g(t)=(min(x-t,t+1)-max(0,t-1))_+ + h(1-t)_+.

In (2), a parent index ceil(j/m) has a long length exactly for j<=mk. The three types (long child/long parent, short child/long parent, short child/short parent) have counts k, min(l,(m-1)k), and max(0,l-(m-1)k). Also the sum over the first or second free index of 2L is k f when the fixed length is long, and k g when short. Therefore (2), divided by k^3 b^3, becomes

    2 integral_0^infty [
       f(mt)f(t) + min(h,m-1) f(mt)g(t)
                 + max(0,h-m+1) g(mt)g(t)] dt.                 (3)

The desired upper is c_m(x+h)^3. Note that h need not be integral; proving (3) for every real h>=0 proves the result for all support sizes.

All breakpoints in t of the four piecewise-linear factors are among

    0, x/m, 1/m, (x-1)/(2m), (x+1)/(2m),
    x, 1, (x-1)/2, (x+1)/2.

Their affine ordering is fixed on each open x-interval cut by pairwise intersections at x>=1. The cut lists are (including the left endpoint):

    m=3: 1,5/3,2,3,5,7;
    m=4: 1,3/2,5/3,2,3,4,7,9.

The final x-interval is unbounded. At each breakpoint choose the continuous affine formula for f and g (and their scaled versions) using a rational interior x sample; branch changes can occur only at the listed cuts. The integral of the product of two linear functions on a cell of length d is exactly d(2a0 b0+a0 b1+a1 b0+2a1 b1)/6. Sum these terms symbolically. Split h into [0,m-1] and [m-1,infinity). The gap between c_m(x+h)^3 and (3) is now an ordinary polynomial on each of 12 or 16 rectangles.

The [exact two-level certificate](../sims/seva_twolevel50.py) computes every polynomial from those formulas using exact SymPy rational arithmetic. On a bounded coordinate interval [L,R], substitute L+(R-L)y and convert power coefficients to Bernstein coefficients of the polynomial's degree d, by the identity

    b_i = sum_{j<=i} c_j binom(i,j)/binom(d,j).

The Bernstein basis binom(d,i)y^i(1-y)^(d-i) is nonnegative on [0,1]. On an unbounded interval [L,infinity) substitute L+y and retain ordinary power coefficients, nonnegative basis for y>=0. In two variables use the tensor product of these transformations. All resulting coefficients in all 28 rectangles are nonnegative. For audit the minimum coefficients for h>=m-1 by successive x-interval are

    m=3: 0,14/81,17/54,22/27,58/27,0;
    m=4: 0,35/384,5/36,23/96,7/12,95/96,31/12,0.

Every h<=m-1 rectangle has minimum coefficient 0. Continuity extends the certificate to shared boundaries, including uniform lengths. This proves Theorem 2.

## 4. Replay and limitations

Run from the sims directory:

    python3 seva_small_fibers50.py 3
    python3 seva_small_fibers50.py 4
    python3 seva_twolevel50.py 3
    python3 seva_twolevel50.py 4

The small-support certificate uses Python arbitrary-precision integers only. The two-level certificate uses exact symbolic rational operations and checks every Bernstein/power coefficient. The tests are finite exhaustive proof certificates for continuous domains, not discretized experiments. Neither full analytic reduction nor these large certificates are claimed Lean-formalized.

A naive two-residue-layer induction (generalizing A134) was too weak: its relaxed cross-energy budget exceeds c_3 for a size split near 0.6962,0.3038,0 and exceeds c_4 much more for two opposite nonempty classes. These are failures of that relaxation, not counterexamples. A stronger possible route is to prove U_m(a)<=c_m(sum a)^3 in (2) for arbitrary length arrays; random numerical multistarts up to 9 or 16 lengths found no counterexample, but do not prove this. Full m=3,4 optimization over arbitrary m-power cyclic groups is unresolved. The new restricted theorems are author-level pending independent review; no new original count.
