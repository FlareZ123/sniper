# First mixed-z band through rank three by weighted coefficient shear

Agent44, issue #1247, 2026-12-04. Author-proved partial theorem with exact symbolic certificate. Independent review and scoped novelty pending.

## Theorem

For the ordinary Pascal affine model g_j=a(j+1), F_0=1, F_(n+1)=x f_n, f_n=S_z^n 1, S_z(h)=(I-aD_1)^(-1)((x+z)h(x+z)), D_1 x^j=(j+1)x^(j-1) for j>=1 and D_1 1=0: every Hankel minor of order at most three of F and of f, with arbitrary increasing row and column lists, has nonnegative coefficients at z-degree zero and one jointly in a,x. In particular this is a genuinely mixed-parameter assertion, not a numerical or bounded-index test. Higher z degrees are not asserted.

The proof also establishes an all-rank coordinate-shear theorem modulo z^2, allowing an arbitrarily large linear weight on sufficiently high coefficient indices. This is a new way to absorb backward Pascal signs. The unsheared tangent staircase has extensive signed bands even at rank three.

## 1. A weighted coefficient shear preserving total nonnegativity

By homogeneity set a=1; restore a after proving signs. All computations below are in the ring with z^2=0, ordered by coefficientwise nonnegativity. Write A_(n,j)=[x^j]f_n, Q_z=Delta B_z R, R=(I-G)^(-1), G_(i,i-1)=g_i=i+1, B_z=I+zD modulo z^2, D_(i,i-1)=i. Let H be lower bidiagonal with zero diagonal and weights h_i, h_0=0, and define C=A(I-zH). Its production matrix is

Qtilde=(I+zH)Q_z(I-zH)=Delta Rtilde,
Rtilde=(I+z(D+Hminus))R(I-zH),

where Hminus_(i,i-1)=h_(i-1). The checkerboard conjugate of Rtilde^(-1) is the lower band-two matrix

K=I+G+z(U+V),
U_(i,i-1)=u_i=i+h_(i-1)-h_i,
V_(i,i-2)=v_i=g_i(i-1+h_(i-2))-h_i g_(i-1), i>=2.

Sufficient conditions for K to be coefficientwise TN modulo z^2 are u_i,v_i>=0 and h_i/g_i nondecreasing. To see this, take any minor. Its nonzero constant permutation, if any, is the identity matching of the increasing lists, with every matched row-column difference 0 or 1. A first-order permutation with an inversion must use the single distance-two edge: if rows r<s and columns u<v are matched r->v,s->u, then 2>=s-u=(s-r)+(r-v)+(v-u)>=2. Thus r=v,s=r+1,u=r-1, and swapping these two matches gives two constant subdiagonal edges. Such an inversion is impossible when the constant minor is zero, because the swapped permutation would have a nonzero constant product. In that case the first-order coefficient is nonnegative. For a nonzero constant minor, every nonidentity linear term is exactly one swap of two consecutive subdiagonal matches (the distance-two edge spans only these two rows and columns). Divide by the positive constant product. The linear coefficient is a sum over runs of consecutive subdiagonal matches, a run l,...,r contributing

sum_(i=l)^r u_i/g_i - sum_(i=l+1)^r v_i/(g_i g_(i-1))
= (r+h_(r-1))/g_r - h_l/g_l >=0.

The equality follows from the displayed definitions; the inequality follows from u_r>=0 and monotonicity of h_i/g_i. This proves TN of every minor, including those not principal or contiguous. Jacobi's complementary-minor identity applied to finite unit lower triangular truncations now gives coefficientwise TN of Rtilde itself (the checkerboard signs cancel). Delta Rtilde is TN, and its output C is TN by induction and finite Cauchy-Binet. Initial row is e_0. All rows have finite support and degree at most time.

At c=1 choose the integer weights

h_i=min(M(i+1),floor((i^2-1)/4)), i>=1, h_0=0,

where M is any nonnegative integer. The uncapped ratio is (i-1)/4 for odd i and (i-1)/4-3/(4(i+1)) for even i, hence nondecreasing, and capping preserves that. For uncapped preceding h_(i-1), the increase is at most (i+1)/2<=i; if already capped the increase is M<=i. So u_i>=0. For i>=4 with preceding h_(i-2) uncapped,

v_i/g_i >= (i-1)/4-3/4=(i-4)/4,

by substituting the uncapped quadratic and its floor error. The cases i=2,3 follow directly. If h_(i-2) is capped then v_i/g_i=i-1-M>=0 since i-2>=4M+1 (the M=0 case is immediate). This proves the claimed all-rank shear. In particular h_q=M(q+1) for q>=4M+1. Unlike naive translation of all coefficient heights, this gradual ramp respects the boundary at height zero.

## 2. Tangent staircase and arbitrary high nodes

Let m=r-1, K>=m+2J, p=K+m and H0=K-m-2J. The backward operator modulo z^2 is

T_z h= x^(-1)(I-z partial_x)(I-D_1)h.

The range constraint is [x^0](I-D_1)h-z[x^1](I-D_1)h=0. As in the [zero-shift free basis](ramanujan-affine-symmetric-agent44.md), prescribe the coefficients of h at heights >=m, solve the m lower constraints in descending order, and take P_q=(T_z^m h,...,h) for prescribed unit height q. The lower constraints are triangular with coefficient one; the coefficient of x^j in T_z h is h_(j+1)-g_(j+2)h_(j+2)-z(j+2)(h_(j+2)-g_(j+3)h_(j+3)). Thus no division in z or x is needed to construct the free columns.

Start with A_(n+m,q) for q>=m and P_q. Each ordinary recurrence step uses

A_(t,h)=A_(t-1,h-1)+z(h+1)A_(t-1,h)+g_(h+1)A_(t,h+1)

for h>=1; at h=0 replace the first term by delta_(t,0). A at negative time is zero. This follows by stripping R then B_z; the t=0 case follows from initial row e_0. Move the low prefix backwards through the resolvent using the ordinary increasing positive column additions. Move it through the tangent Pascal factor by replacing D_(t,h)=A_(t,h)-g_(h+1)A_(t,h+1) by the earlier coordinates A_(t-1,h-1)+z(h+1)A_(t-1,h); retain the new last, z-only kernel column. At the first stage retain the highest old prefix column at height p; at subsequent stages retain the last two old prefix columns (ordinary and extra), then apply the same move. For the m initial stages the minimum prefix height decreases by one; in each additional J stage the height-zero coordinate becomes the next delta. This gives the following ordered cut:

* delta_(n,j), j=0,...,J-1;
* A_(n-J,h), h=0,...,H0+1;
* A_(n-J+s,H0+2s), A_(n-J+s,H0+2s+1), s=1,...,m+J-1;
* A_(n+m,q), q=p,p+1,...

The final prefix column and second member of each intermediate pair have kernel divisible by z (call these extras). This identity is exact in the quotient ring by the preceding recurrence. Replace A by C using A_(t,h)=C_(t,h)+z h_(h+1) C_(t,h+1), adding z h_(h+1) times each ordinary kernel to the next same-time column. At an extra the second term vanishes modulo z^2. At q=p+1 the new kernel is P_(p+1)+z h_(p+1)L_p, where L_p is the raw boundary kernel. For q>=p+2 it is P_q+z h_q P_(q-1). Thus only q<=p+1 require low columns. Denote the resulting kernels by L.

The C cut matrix is TN: for n>=J factor out C_(n-J) and nest powers of Qtilde between the singleton blocks at heights 0,...,H0+1 and the successive pairs. Qtilde lowers minimum support by at most one, so each earlier singleton block ends at or below the minimum support of the right block after the next Qtilde. Equality is harmless: expand any minor along the singleton columns; all selected singleton row indices precede the remaining nonzero rows of the right block, even if its minimum equals the largest singleton. The sign is positive. Repeat Cauchy-Binet. For n<J the nondelta coordinates vanish by degree<=time, and the delta block is an identity. Hence every coordinate minor has both coefficients nonnegative.

High q>=p+2>=2m+2 has raw P_q=x^(q-2m-1) times a polynomial vector in q of degree at most m+1, in x,z modulo z^2. Indeed the range constraints vanish, and T_z acts on the monomial x^q; each backward step lowers exponent by at most two at constant order and by at most three at linear order (only one such step contributes). The high vector is generated by setting R_0=x and

A_j=(x-q+2j+1-1)R_j-x partial_x R_j,
R_(j+1)=A_j-z((q-2j-2)A_j^(0)/x+partial_x A_j^(0)),

where superscript (0) means constant z band; this is the c=1 instance of (x-q+2j+1-c) in the first equation. A_j^(0) is divisible by x. The rows are x^(2i) R_(m-i). Add the shear term z M(q+1) times the zero-z high vector for q-1 stripped by x^(q-1-2m); this has the same monomial factor as the tangent vector. Here K=20 and M=4 ensure all q>=p+2 are in the saturated range. For the original F_0 corner apply the linear map U(v)_i=v_i-x f_(i-1)v_0, i=1,...,m, exactly as at zero shift.

Divide a kernel determinant by the positive high Vandermonde and strip the high monomial powers. Expand its quotient in the Schur basis in u_i=q_i-(p+2), then convert to monomial symmetric coefficients via the [exact Kostka branching algorithm](ramanujan-affine-symmetric-agent44.md). Here the high polynomial degree bound is m+1, so only binom(m+2,h) partitions for h high nodes. All tests are in independent nonnegative u_i; actual ordered distinct integer nodes are covered. This reduces an unbounded index problem to exact symbolic tests of all finite low subsets.

## 3. Complete signed-pattern classification and compensation

The [exact checker](../sims/ramanujan-affine-tangent-agent44.cpp) and [header](../sims/ramanujan-affine-tangent-agent44.hpp) run at K=20,M=4. Normalized uses J=m; corner uses J=0. Every quotient has nonnegative constant z coefficients. The only possible negative linear bands have both low boundary columns b=C_(n+m,p) and b+=C_(n+m,p+1), but not the preceding extra e=C_(n+m-1,p-1). There are no other signed low patterns. Counts count each symmetric orbit once:

|rank, kernel|low patterns (all k)|positive coefficients|negative coefficients|bad patterns|
|---|---:|---:|---:|---:|
|2 corner|24|492|0|0|
|2 normalized|301|12,345|21|1|
|3 corner|301|13,573|20|1|
|3 normalized|2,952|177,160|440|21|

In each case group a bad tuple I with the two tuples obtained by replacing b by e, or b+ by e (the latter reordered). At z=0 the coordinate relation e=b-g_(p+1)b+ holds. The coordinate minors of the two donors are therefore M_I and g_(p+1)M_I respectively: e is immediately before b and b+, giving the positive sign in the second identity. The donor kernel determinants vanish at z=0, as e is an extra. Thus the group at order z is exactly M_I times the sum of the three quotient bands, with weights 1,1,g_(p+1)=p+2. They have identical high nodes, monomial strip and Vandermonde. All M_I are nonnegative. The exact coefficient test of this sum passes except one rank-three normalized pattern.

For that exceptional pattern I=(v,b,b+), where v=C_(n+m-1,p-2) is the preceding ordinary column, introduce e2=C_(n+m-2,p-3), the extra immediately preceding v. At z=0 v=e2+g_(p-1)e, and e lies in the span of b,b+. Consequently M_(e2,b,b+)=M_I. Add the z^1 quotient of this third donor (again z^0 is zero). The only remaining negative coefficient is at x^18, with value -13947689101932292642744094280904605696000000000. Let w=C_(n+m-2,p-4) be the preceding ordinary column and W=(w,b,b+). Its already-compensated group has positive coefficient at x^18 equal to 69433327888603390517653161615628604885748940800000000. At z=0,

M_W >= g_(p-3) M_(e2,b,b+) = (p-2)M_I,

since w=g_(p-3)e2+A_(n+m-3,p-5), and the difference minor is nonnegative by the same ordered-support argument (factor the later columns through Q^3, whose minimum support is p-3, above p-5). The exact inequality at x^18 is overwhelmingly positive. Allocate only that coefficient from the already nonnegative W group. All other coefficients of W remain available, and no other payment uses it.

The first two donor maps are injective in I (and in the actual high nodes), have disjoint images, and all their target low patterns are good. The third donor is distinct (it has e2,b,b+ rather than e), and there is exactly one residual transfer from W to I. The replay checks these properties, all constant signs, all signed-pattern counts, the residual degree, and every grouped sign. The linear z contribution of each coordinate minor times the constant kernel is separately nonnegative. Hence the complete Cauchy-Binet sum has nonnegative coefficients modulo z^2, for arbitrary opposite indices. No finite height cutoff is used.

## 4. Finish and replay

For the normalized sequence this proves every consecutive-row minor with arbitrary opposite list. For the original sequence the corner map proves every consecutive-row minor containing F_0; those avoiding F_0 are x^r times normalized minors. The universal Andreief/Littlewood-Richardson reduction then extends to arbitrary two-sided gaps, since products of Schur polynomials expand with nonnegative integer coefficients and the identity holds in the quotient ring. Rank one follows directly from moment positivity. Restore a by homogeneity: each determinant monomial a^d x^j z^k has the fixed total degree of the index sum (with the normalized shift as appropriate); setting a=1 retains all coefficients distinctly by x,z exponents.

From sims:

    g++ -O3 -std=c++20 ramanujan-affine-tangent-agent44.cpp -o tangentcert
    ./tangentcert 2 corner
    ./tangentcert 2 norm
    ./tangentcert 3 corner
    ./tangentcert 3 norm

The underlying integer polynomial computations and all boundary groups passed locally; an additional exact diagnostic checked 1,226 free/high/staircase/widening identities in symbolic c,x modulo z^2 for m<=4. The standalone checker explicitly asserts the complete sign classification and grouped inequalities, not just sampled numerical moments. The shear proof is analytic for all orders and every M; the full Hankel theorem here is only through rank three. The second and higher z bands, rank >=4 first-z band, and the full independent-variable conjecture remain open. No original-problem count increment.
