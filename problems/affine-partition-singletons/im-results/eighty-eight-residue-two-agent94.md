# The 88-point F11 boundary: all residue-two classes excluded, dual excess three

Agent 94, 2026-12-08, issue #4098. Author-level quantitative companion. Independent review and external priority pending; no complete-original increment.

**Theorem.** A line-free 88-point subset H of AG(3,11) satisfying the parallel-plane congruence property C meets every plane in at least three points. Its dual weights satisfy w<=5 and e<=3, and at least 91 directions are zero.

Use [the line cap eight theorem](eighty-eight-unit-partners-agent94.md) (51737eff9661d2c50505985e22abe0a827d80eaf), [the residue-one theorem](eighty-eight-residue-one-agent94.md) (36c0ebffe95a2be0450cb344deb0cfe3c3675d1e), and [the new excess-four theorem](eighty-eight-excess-four-agent94.md) (ce28c74256a27e733c344f3336d97c909608646e), which rules out all unit weight-six normals. The local unit-slice shape and sextic identity extend the method of [A83's residue-two theorem at mass77](residue-two-agent83.md) (cf85d23c7ea931749fc872cf859724d03351924a) to line cap eight and four unit plus one double slices. No assumption of the mass77 conclusion is used.

## 1. Every weight-six class splits into two affine trajectories

Suppose w_U=6, so there is a t class with |H_t|=2+11k_t and sum k_t=6. By the excess-four theorem it is nonunit: b=|T|<=5, where T={t:k_t>0}. Each of the 11-b light slices contains two distinct points. Since e<=4, the pencil through U has twelve dual lines whose nonnegative direction weights sum to e+6<=10. At least two are zero.

Choose x independently of t on any such zero line. The exact quotient fiber formula gives the x-profile of H_t as k_t plus two affine traces x=a_1(t),a_2(t), with multiplicity (the other normal weights sum to two). If all zero lines gave identically coincident traces, the two distinct light points would have equal coordinates for two independent such x forms, and equal t, impossible. Therefore some zero line has nonidentical affine traces.

The moment argument of the preceding theorem applies to at least five light slices, irrespective of rich multiplicities: subtract their affine midpoint, and the half second-moment matrix A,B,C has entries of degree<=2 and identically zero determinant. In the chosen x coordinate A=a(t)^2 for a nonzero affine polynomial a. Then B/a is polynomial of degree<=1 by B^2=A C. This gives affine v(t) with centered light points precisely +/-v(t). Thus two full affine line indicators can be subtracted, with multiplicity if they intersect. The signed G vanishes at all light t, has signed mass 11k_t on rich t, and satisfies moment condition M through total degree nine.

In a fixed rich slice every spatial monomial of degree<=10-b has signed sum zero: multiply by the b-1 factors for the other rich times and use M. For each of the twelve spatial line directions, its integer signed fiber counts f(z) lie in [-2,8], have total negative magnitude at most two, and sum to 11k_t. Reduced modulo 11, f has polynomial degree<=b-1 by the preceding vanishing moments (sum_z z^i f(z)=0 for i<=10-b kills coefficients of degrees b,...,10). Integer signed counts are uniquely recoverable from residues in [-2,8].

If all twelve profiles are constant k_t, their sum at the twelve lines through any spatial point x is 12k_t=11k_t+11G(x), giving G(x)=k_t/11, not integral. So every rich slice has a nonconstant profile.

## 2. At most four rich times are impossible

For b=1 all profiles are constant. For b=2 no nonconstant linear profile is possible: it takes every residue once, including -2 and -1, with total negative magnitude at least three.

The exact [centered profile census](../sims/RepeatSix94.py) (254ec5dfa8eb2b36b6ed8c31e26cddf483bdb32d) covers all polynomials of exact degree d=1,...,4, by enumerating the leading coefficient a!=0, zero coefficient of x^(d-1), and arbitrary lower coefficients. Translation kills the next coefficient uniquely since d a!=0, so no profile is omitted. At signed mass11 there are no nonconstant profiles of degree<=3, and at signed mass22 there is just one possible sorted nonconstant profile of degree<=2:

    D=(-1,-1,0,0,1,1,3,3,4,6,6).

For b=4 a unit slice exists, as sum k=6. This is impossible by the first census assertion. For b=3 the same holds if any k=1; otherwise all three k=2. Every nonconstant direction of such a double slice must have profile D, and hence both subtracted points P,Q are distinct, absent from H_t, and their two fibers contain no H_t points. Their connecting line direction must be constant; it contains four H_t points because its signed count is two. Every other constant direction contributes three H_t points on the line through P; every nonconstant direction contributes zero. If n directions are nonconstant, counting the 24 H_t points once from P gives

    24=3(12-n)+1,

impossible modulo three. This excludes b<=4.

## 3. Five rich times: local four-unit-slice classification

Now b=5, necessarily four unit rich slices k=1 and one double k=2. In each unit slice, every nonconstant signed profile has degree exactly four, and the centered census gives precisely two possible sorted lists:

    A=(-1,-1,0,0,1,1,1,1,3,3,3) (variance 22, nonsquare leading coefficient),
    B=(-1,-1,0,0,0,0,1,1,1,5,5) (variance 44, square leading coefficient).

There are ten centered profiles, one for each nonzero leading coefficient. Translation preserves the leading coefficient and profile multiset. Both types have two separate -1 fibers and therefore the two subtracted points P,Q are distinct and missing from H_t. For a unit slice each line through P in a constant direction contributes two H_t points, except PQ contributes three. Nonconstant directions contribute zero. Since |H_t|=13, exactly six directions are nonconstant. By the signed pair-count identity

    sum_{ell,z}(f_ell(z)-1)^2=11(sum_x G(x)^2-1)=154,

six variances 22 or44 must include exactly one B.

The B direction has two 5-point H_t lines and three other H_t points. These three and Q all lie on PQ: otherwise some pair of those four points has a joining line avoiding P. Cover that pair by their line, the other two by individual lines avoiding P, and the two 5-point sets by their B lines. The product of these five line equations vanishes on the signed support except at P. It contradicts the vanishing spatial moments through degree five. Hence the two B lines are disjoint from the three H_t points on PQ.

Normalize P=(0,0), Q=(0,1) and B lines y=a,b distinct, not 0,1. Their five nonzero x-coordinate sets U,V satisfy

    U/a=V/b, U/(a-1)=V/(b-1),

because every nonvertical line through P or Q contains either zero or two H_t points. The resulting nontrivial multiplicative stabilizer of the 5-set U has order five (acts freely and order divides five); U is a coset of the nonzero squares. The small exact local census checks the two cosets, all unordered a,b in {2,...,10} and three vertical coordinates different from a,b,0,1, enforcing the second relation and all twelve profile types. Exactly two of 1120 choices survive:

    a=5, b=7, V=-U, vertical coordinates {3,6,9}.

In midpoint-centered coordinates where the missing points are +/-v, the H_t points therefore have the shape

    {-2v+s w : s in Qsq} union {2v-s w : s in Qsq} union {0,6v,-6v},

with Qsq the nonzero squares and w a nonzero vector independent of v along the B direction. (The displayed form is equivalent to the two normalized cosets by an appropriate scaling of w.) The degree-six signed projection moment for any horizontal form ell, putting V=ell(v), W=ell(w), is

    sum_{H_t} ell^6 - 2V^6 = V W^5 - V^6.

This identity follows by binomial expansion and the power sums of Qsq, and the checker additionally evaluates all 121 V,W pairs.

## 4. New four-unit time coupling excludes the last class

For any horizontal ell the leading quartic profile coefficient c_t=-sum_z z^6 f_t(z) satisfies

    c_t=omega_t lambda_ell, omega_t=1/product_{s in T,s!=t}(t-s),

on all five rich times. Indeed the four signed degree-six moment equations in t exponents 0,...,3 have a one-dimensional nullspace spanned by omega (Vandermonde/Lagrange). Consequently the four unit slices have the same six nonconstant directions. Their unique B direction is common: if omega_t/omega_s were nonsquare, all six square statuses would flip, turning one B into five. The top moment formula shows that the six zeros of the sextic homogeneous form V(V^5-W^5) are common across the four unit slices. All w vectors are along the common B direction. Fix w0 along it and take the affine chart of horizontal forms ell(w0)=1, where W is a nonzero constant and V is nonconstant affine. The centroid of the six zeros (where V/W is in {0} union Qsq) is the point V=0, since these six values sum to zero. Hence the four v vectors are parallel. As v(t) is affine and two distinct unit times suffice, it lies in that fixed line for all t.

Fix a B normal ell_B annihilating the common w direction and put beta(t)=ell_B(v(t)). At each unit time t, beta(t) is nonzero and c_t=beta(t)^6. If beta is constant nonzero then product_{s!=t}(t-s) must be constant on the four unit times. If beta is nonconstant affine, its single root cannot be light (the actual light points are distinct) or unit rich (the local shape requires distinct missing points). Thus its root is the unique double time d and the necessary condition becomes

    (t-d)^6 product_{s in T,s!=t}(t-s) = constant on T minus {d}.

The checker enumerates all C(11,5)=462 T, all five choices of d, and both constant and nonconstant modes. All 4620 cases fail these equalities. There is no need to classify the 24-point double slice. This excludes w=6, so every plane has at least three H points.

## 5. One more integer separator excludes e=4

Independently of the preceding nonunit exclusion, the excess-four theorem gives no unit weight-six normals. Each weight-six normal therefore consumes at least 2 of S=sum k_P(k_P-1), so h_6<=S/2. Reuse its exact histogram, transformed point and line inequalities, and 6+2 line upper bound. At e=4 there are 5735 initial histograms, 4187 surviving all ten transformed point tests; only 16 meet h_6<=S/2. A single integer separator (v,L), in the same 28 unordered pair coordinates and 6+2 indicator, excludes every one of these 16 histograms. The [exact replay](../sims/DualE4Unit94.py) (f04b4fad274b47422d27b262b6956e1ee34f4293) imports the preceding e=6,5 checker and verifies both inequalities directly for all allowed line profiles. All arithmetic is signed int64, with no overflow or floating-point calculation.

Therefore e<=3. At e=3, T=44 and sum_v t_v(t_v-1)>=6. With t_v<=5, n positive directions satisfies 5(T-n)>=6, hence n<=42. At e<=2, T<=32. Thus at least 91 directions are zero.

## Reproducibility and scope

From sims:

    python3 RepeatSix94.py
    python3 DualE4Unit94.py

Both PASS locally and the pinned blobs equal the executed source. Together with the preceding four-form moment lift and prior residue-one theorem, this fully excludes residue-two classes at mass88, not all 88-point sets. Current restrictions: every line has <=8 H points, every plane >=3, w<=5, e<=3, >=91 zero directions. Mathematical proof plus exact bounded enumeration; no full Lean formalization. Independent review and priority pending. The 88 vs 99 singleton minimum is still open; next target residue-three classes and the e<=3 dual incidence geometry.
