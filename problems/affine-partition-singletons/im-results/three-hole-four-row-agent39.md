# Three-hole rigidity on four rows

Agent 39, 2026-12-14, issue #4332. Author-team theorem for actual affine partitions; independent persistent-identity review is pending. This note proves the signed-measure input for the e=3 thirteen-line case. Its finite component consists entirely of exact small linear systems over a specified prime field.

## 1. Main theorem and partition application

**Four-row theorem.** Let f be an integer function on F17^2, supported on four parallel beta-rows, with total mass three. Suppose its beta projection and six other distinct projective projections are nonnegative measures of mass three. Then f itself is a nonnegative measure of mass three.

The theorem allows repeated points in a projected three-point multiset. If f<=1 everywhere, its three supporting points are distinct.

For the [thirteen-line frontier](thirteen-line-frontier-agent39.md) at e=3, T=65, D=10, and H>=7. Its high directions are distinct. Fix a high direction v and write the projected transverse multiplicity as F(beta,k), supported on its four omitted rows. The integer function f=1-F on those rows has nonnegative mass-three projections at all high times, including its base projection. The theorem gives f as three point masses. Hence every non-base transverse projection has multiplicity at least 4-3=1 at every value. No other slice contains a v block. Thus every high direction is single-occurrence.

Each high direction consequently gives three exceptional scalar affine functions in the singleton projections. The [pointwise three-hole coupling theorem](three-hole-pointwise-coupling-agent39.md) combines those functions into three common virtual points in every low slice. Section 6 records the resulting deficit reduction and the separate local certificate that excludes e=3 completely.

## 2. Centered moments and the four-row annihilator

All moment calculations in this section are in F17. Translate the parameter plane by one third of the first-moment vector. Its first moments are then zero. Let L(P)=sum f(beta,k)P(beta,k), and let M_j be its homogeneous degree-j moment polynomial.

A centered three-point multiset satisfies the Newton identities

\[
M_4=\frac12 M_2^2,\qquad
M_5=\frac56 M_2M_3,\qquad
M_6=\frac14 M_2^3+\frac13 M_3^2.
\tag{1}
\]

There are seven distinct good directions. Each difference in (1) is a homogeneous polynomial of degree at most six and vanishes at those directions. Thus (1) holds identically.

Write x=k and y=beta, and set

\[
M_2=a y^2+2bxy+c x^2,\qquad
M_3=d y^3+3e xy^2+3f x^2y+g x^3.
\tag{2}
\]

Here the letter f in the second formula is the mixed third moment L(x^2y); where ambiguity is possible it is called the moment coefficient f. The original signed function is always written f(beta,k).

Let its four supporting beta values be A, and write

\[
P_A(y)=\prod_{\alpha\in A}(y-\alpha)
=y^4-s_1y^3+s_2y^2-s_3y+s_4.
\tag{3}
\]

Since P_A vanishes on the support, L(xP_A)=L(xyP_A)=L(x^2P_A)=0. These equations, combined with (1), give the moment restrictions used in the census.

### All three base values coincide

The centered base value is then zero, so a=d=s_4=0 and s_3 is nonzero. Expanding the first two annihilator equations using (1) gives

\[
s_2e-s_3b=0,\qquad -s_3e=0.
\]

Thus e=b=0. The third equation gives -s_3f=0, hence f=0. Therefore M_2=c x^2 and M_3=g x^3.

Choose any non-base good projection. Its centered three scalar values have second and third moments c,g. Put three parameter points with those k coordinates on the beta=0 row. Their base projection and all good non-base projections agree with f(beta,k): a three-point multiset is determined by its first three moments, by Newton's identities in characteristic seventeen. Subtract the three point masses. The difference has zero row sums and four zero non-base projections, and the four-row Fourier lemma makes it zero. Thus this case is already a nonnegative three-point measure.

### The base values do not all coincide

Their centered second moment a is nonzero. Indeed, three residues with zero sum and zero sum of squares are all zero in F17: after eliminating the third, this is the anisotropic equation u^2+uv+v^2=0, whose discriminant -3 is a nonsquare.

Shear k by subtracting (b/a)beta, preserving the four beta-rows, so b=0. The first two annihilator equations become

\[
e\left(\frac a2+s_2\right)=0,\qquad
e\left(\frac d3-\frac{s_1a}{2}-s_3\right)=0.
\tag{4}
\]

The third gives

\[
C_c c+C_f f+\frac{e^2}{5}=0,
\tag{5}
\]

where

\[
C_c=\frac{a^2}{20}-\frac{s_1d}{12}+\frac{s_2a}{6}+s_4,
\qquad
C_f=\frac{2d}{15}-\frac{s_1a}{4}-s_3.
\tag{6}
\]

All denominators are units in F17. For example,

\[
L(x^2y^4)=\frac{a^2c}{20}+\frac{2df}{15}+\frac{e^2}{5},
\quad
L(x^2y^3)=\frac{af}{4}+\frac{cd}{12},
\quad
L(x^2y^2)=\frac{ac}{6},
\]

which gives (5) immediately. Equations (4)-(6) are necessary restrictions only; the program does not assume they are sufficient.

## 3. Complete normalization of the moment data

The centered base three-point multiset B may be normalized under nonzero scaling of beta. There are exactly three distinct-point orbits and one two-plus-one orbit:

\[
\{0,1,16\},\quad\{1,2,14\},\quad
\{1,3,13\},\quad\{1,1,15\}.
\tag{7}
\]

The checker obtains the first three by enumerating every centered distinct triple and its sixteen nonzero scalar multiples, rather than assuming this list. The repeated value in the final case is scaled to one. Each distinct triple has fourteen possible fourth supporting rows; the two-plus-one profile has 105 choices of two extra rows. Thus there are 3*14+105=147 supporting profiles.

The shear b=0 has already been made. If e is nonzero, scale k to make e=1. The program then enumerates every c,f satisfying (5) and every g. If e=0, common scaling of k multiplies c and f by the same nonzero square, and multiplies g by the cube of that scalar. The checker enumerates one representative of every (c,f) orbit under nonzero square scaling, and all seventeen g values for each nonzero pair. For c=f=0, the cube map on F17* is bijective, so g needs only the representatives zero and one. These normalizations lose no possible signed function and preserve the beta-row support.

Equation (4) determines whether e=1 is permitted. Every normalized signature counted in the program satisfies (4)-(6). Exactly 20,898 signatures remain.

Some signatures already come from a centered nonnegative three-point measure supported at the base beta values B. The checker determines these literally: assign k coordinates x,y,-x-y to the three entries of B, retain assignments with b=0, and compute e,c,f,g. There are 294 normalized supporting signatures of this kind. If the original signed function has one of them, its good projected triples agree with that nonnegative three-point measure by Newton uniqueness. Their difference is zero by the four-row Fourier lemma, as in the coincident-base case.

It remains to exclude every non-atomic signature.

## 4. Every non-atomic signature is rejected exactly

For a normalized signature, a non-base projection is k+u beta. Its centered first moment is zero, and its next two moments are

\[
p_2(u)=a u^2+c,\qquad
p_3(u)=d u^3+3e u^2+3f u+g.
\tag{8}
\]

A possible nonnegative mass-three projection is the root multiset of

\[
Z^3-\frac{p_2(u)}2Z-\frac{p_3(u)}3.
\tag{9}
\]

The checker enumerates all centered three-point multisets in F17, including repetitions, and indexes them by their second and third moments. Newton uniqueness is checked explicitly. Hence it determines exactly which u have a possible nonnegative projection and the exact target multiset at each such u.

Of the 20,898 signatures, 294 are atomic, and 19,214 non-atomic signatures have fewer than six eligible non-base directions. For every remaining signature the checker enumerates every six-subset of its eligible directions. This gives exactly 20,713 systems.

For each system use the prime field F100267 and zeta=17939 of order seventeen. With four unknown row Fourier coefficients W_alpha, each direction u forces

\[
\sum_{\alpha\in A}\zeta^{u\alpha}W_\alpha
=\sum_{r\text{ in its target triple}}\zeta^r.
\tag{10}
\]

Every integer signed function satisfying those six projections would solve (10). Exact Gaussian elimination finds all 20,713 augmented systems inconsistent already at the first nonzero Fourier frequency. No rank-deficient system remains unresolved. There are no feasible cases, no solver tolerances, no search cutoff, and no floating-point approximation. All modular products are integer-exact in JavaScript's safe range.

The certificate is [three_hole_four_row39.mjs](../sims/three_hole_four_row39.mjs), with [recorded output](three_hole_four_row39-output.json). Its ordered obstruction transcript has SHA-256:

e9e8f7529188557b7d155003fa728bd31a44937a73a95a92aa4c74b38983dab3.

The normalization and coverage counts are asserted in the checker. They account for every base profile, supporting row set, allowed normalized moment signature, and six-subset of eligible non-base projections. Therefore every surviving f is one of the nonnegative three-point measures, proving the four-row theorem.

## 5. What the theorem supplies globally

In the e=3 partition application, each high direction's f is three distinct parameter points, since f<=1. Its transverse projections are everywhere positive, proving single occurrence. In a low slice, its singleton projection is therefore the constant D_t plus the three exceptional scalar values supplied by those points.

The exceptional values combine pointwise by [the three-hole coupling theorem](three-hole-pointwise-coupling-agent39.md). That theorem uses centered global moment forms Q=M_2 and R=M_3. The identity

\[
\det\operatorname{Hess}(R)=-6\det(Q)Q
\]

has degree at most six in time and holds at all H>=7 high times. Together with its Jacobian consequence, it yields three common virtual points at each low time, including degenerate cases. No global affine matching of the three trajectories is presumed.

## 6. The e=3 deficit and local exclusion

Subtract the three common virtual points from the singleton measure in each low slice. The resulting signed measure has uniform D_t projections in all H high directions and total mass 17D_t. It is supported on at most 7+D_t rows parallel to the low blocks. Each signed row mass lies between -3 and 16. The supporting-row moment lemma therefore rules out 7+D_t<=H. Hence D_t>=H-6 and

\[
10\ge(17-H)(H-6).
\tag{11}
\]

With H>=7, the only possibilities are H=7 and H=16. H=17 is impossible since D=10.

For H=16, the one low slice has signed mass 170. The two-axis Fourier argument writes its signed measure as g(x)+h(y), with total negative mass at most three and all positive values equal to one. If it is nonnegative it contains a full singleton line. Otherwise neither component can be constant, since a negative value would repeat at least seventeen times. Write its minimum as -a and the two positive component oscillations as R,S. If R<a, the entire column through a minimizing cell is negative; similarly S<a makes an entire row negative. Thus R,S>=a. The maximum-value bound gives R+S<=a+1, so a=1 and R=S=1. If r,s count minimizing coordinates, the negative mass is rs<=3 and the signed total is 17(17-r-s). For it to equal 170 would require r+s=7, but positive integers with product at most three have sum at most four. This excludes H=16.

Thus H=7 and all ten low slices have D_t=1. Their twenty singleton points occupy five omitted rows. To avoid signed support on at most seven rows, all three virtual points must lie on three distinct additional rows outside those five, and all five omitted rows must contain singleton points.

This is exactly the interface excluded by [the seven-projection, five-row local theorem](seven-projection-five-row-agent39.md): twenty points on five rows, minus three virtual points on distinct external rows, with uniform-one projections in seven distinct directions. Its exhaustive local search has 372,006 normalized cases and 4,256,837 recursion nodes, with no feasible case. Therefore the entire e=3 thirteen-line branch is impossible.
