# Two-hole rigidity for the thirteen-line frontier

Agent 39, 2026-12-14, issue #4332. Author-team theorem for actual affine partitions; independent persistent-identity review is pending. This extends [the thirteen-line frontier](thirteen-line-frontier-agent39.md). The finite part of the rigidity argument is a 19,110-case exact modular Fourier obstruction.

## 1. Statement

For the thirteen-line parallel class at d=13,e=2, T=66, total deficit D=11, and H>=6. All high directions are distinct by the frontier theorem.

Every high direction is single-occurrence. There are two common affine virtual trajectories c_+(t),c_-(t) such that, in every slice and every high direction, the singleton projection is uniform D_t plus those two projected virtual points.

Consequently H=6. All eleven low slices have deficit one and contain nineteen singleton points. Their two virtual points occupy distinct parallel rows outside the five omitted rows of the twelve contained blocks. The signed singleton measure minus those virtual points has uniform-one projections in six distinct directions. The [six-projection, five-row local theorem](six-projection-five-row-agent39.md) excludes this configuration. Thus the entire e=2 thirteen-line case is impossible.

## 2. A signed four-row measure and its moments

Fix a high slice at time zero, with block direction v. Project transverse trajectories modulo v and write their scalar affine functions as beta+t k, with multiplicity F(beta,k). Only the four omitted beta-rows A occur. On those rows put f(beta,k)=1-F(beta,k), and put f=0 elsewhere.

Its beta-row sums count the two singleton points of the high slice. At every other high time, its projection is a nonnegative two-point measure. This follows from disjointness and distinctness of the high directions; single occurrence is not assumed.

Take moments of f in F17 and center the parameter plane at half its first-moment vector. Every good projected two-point measure is an opposite pair, with repetitions allowed. Its homogeneous moment polynomials satisfy

\[
M_3=0,\qquad M_4=\tfrac12 M_2^2,\qquad M_5=0.
\tag{1}
\]

Each identity has degree at most five and holds at six distinct projective directions, so it holds identically. Write M_2=2Q.

### Coincident base-row holes

The common centered beta value is zero. Write A={0,b,c,d}, with b,c,d nonzero, and write Q=k alpha^2+2h alpha gamma, where alpha multiplies the slope coordinate and gamma multiplies beta.

The polynomial P(Y)=Y(Y-b)(Y-c)(Y-d) vanishes on the support. Sum kP(beta) against f. The degree-five term vanishes by M_5=0, the degree-three term by M_3=0, and the sum f k beta^3 vanishes because M_4=2Q^2 has no alpha gamma^3 term. The remaining term is -2bcd h. Thus h=0, so Q has rank at most one.

### Distinct base-row holes

Translate and scale beta to put the two base values at 1 and -1, with row masses one each. Center the slope coordinate and shear it by a multiple of beta to diagonalize Q. If Q had rank two, scale the slope coordinate to obtain one of the forms

\[
Q(u,1)=u^2+\kappa,\qquad \kappa\in\{1,3\},
\tag{2}
\]

where 3 is a nonsquare in F17. The non-base projections are written k+u beta. Their four supporting beta values contain {1,-1} and two of the other fifteen residues.

Every good non-base projection must be exactly

\[
\delta_r+\delta_{-r},\qquad r^2=u^2+\kappa.
\tag{3}
\]

There are at least five such directions. The next finite obstruction excludes rank two.

## 3. Exact rank-two Fourier obstruction

**Finite lemma.** No integer function supported on four beta-rows containing 1 and -1 can have the projections (3) in five distinct directions, for either kappa in (2).

The checker is [two_hole_four_row39.mjs](../sims/two_hole_four_row39.mjs), with [recorded output](two_hole_four_row39-output.json). It checks that 100267 is prime and zeta=17939 has exact order seventeen.

For each supporting set A, let the four unknowns be

\[
W_a=\sum_k f(a,k)\zeta^k\quad\text{in F}_{100267}.
\]

The first nonzero Fourier frequency of (3) forces

\[
\sum_{a\in A}\zeta^{ua}W_a=\zeta^r+\zeta^{-r}.
\tag{4}
\]

An actual integer f would therefore solve five equations in four unknowns over this prime field. Reduction to this field is valid for every integer f; no complex nonsingularity theorem is being transferred to a finite field.

The exhaustive coverage is:

| kappa | Allowed u | Row sets | Five-direction choices | Cases |
|---|---|---:|---:|---:|
| 1 | 0,1,4,5,7,10,12,13,16 | 105 | 126 | 13,230 |
| 3 | 1,4,7,8,9,10,13,16 | 105 | 56 | 5,880 |

Exact Gaussian elimination finds every one of the 19,110 augmented systems inconsistent already at the first frequency. There are no unresolved rank-deficient cases and no feasible cases. There are no solver tolerances or search cutoffs. All products are below 100267 squared and are exactly representable in JavaScript's integer-safe range. The ordered case transcript has SHA-256:

e46f7bc1bbf1b11ee95af30e58ab802c81a8ce1ff1bf7e191dc17c29c5d24282.

This proves the finite lemma and shows that Q always has rank at most one.

## 4. From rank one to two common virtual trajectories

For one high direction v, rank one identifies two parameter points having f's base-row masses and all its good two-point projections. In the distinct-base case they are (beta,k)=(1,h),(-1,-h) in centered coordinates. In the coincident-base case they have beta=0 and opposite k coordinates; their k variance is a square because a non-base good projection exists.

Subtract these two point masses from f. The difference is supported on the same four beta-rows, has zero row sums, and has zero projections in at least five non-base directions. The four-row Fourier lemma in the frontier manuscript makes it zero. If the two parameter points coincided, f would equal two at one entry, impossible since f=1-F<=1. Thus f consists of two distinct point masses.

At every non-base time its transverse projection is four minus a two-point measure and has multiplicity at least two everywhere. Every v-row meets a transverse block. No other slice can contain a v block, proving single occurrence. This applies to each high direction.

To combine the scalar pairs, let B_t be the singleton set in slice t and define, over F17,

\[
m(t)=\tfrac12\sum_{P\in B_t}P,\qquad
Q_t=\tfrac12\sum_{P\in B_t}PP^{\mathsf T}-m(t)m(t)^{\mathsf T}.
\tag{5}
\]

The whole affine plane and every affine line have zero vector moments of degrees one and two. Thus singleton moments are the negatives of transverse moments. Consequently m has degree at most one in t and each entry of Q_t has degree at most two.

At each high time B_t consists of two distinct points, so Q_t has rank one. The polynomial det Q_t has degree at most four and vanishes at H>=6 times; it is identically zero.

For each high normal n, the scalar-pair conclusion gives n^T Q_t n as the square of an affine polynomial in t. At least one such square is nonzero. Otherwise the binary quadratic Q_t vanishes in more than two projective directions and is identically zero, contradicting a high slice's two distinct points.

Choose a nonzero square as the first coordinate, Q_11=ell(t)^2. The identity det Q=0 implies ell divides Q_12 in F17[t]. The degree bounds give Q_12=ell r and Q_22=r^2, with deg r<=1. For constant nonzero ell the same conclusion follows from Q_22=Q_12^2/ell^2. Thus

\[
Q_t=\begin{pmatrix}\ell(t)\\r(t)\end{pmatrix}
\begin{pmatrix}\ell(t)&r(t)\end{pmatrix}.
\]

The two trajectories

\[
c_\pm(t)=m(t)\pm(\ell(t),r(t))
\tag{6}
\]

are affine. Their unordered scalar projections agree with every high direction's exceptional pair: a two-point multiset is determined by its first and second moments in characteristic seventeen. At high times they are the actual singleton pair.

In a low slice the block direction differs from every high direction. Counting along each high-direction row gives

\[
\operatorname{proj}_v(1_{B_t})
=D_t+\delta_{\operatorname{proj}_v c_+(t)}
+\delta_{\operatorname{proj}_v c_-(t)}.
\tag{7}
\]

## 5. The deficit leaves exactly six high slices

Put mu_t=1_(B_t)-delta_(c_+(t))-delta_(c_-(t)). It has uniform D_t projections in H directions and total mass 17D_t. Its support occupies at most 6+D_t rows parallel to the low blocks: the 4+D_t omitted rows and at most two virtual rows.

If 6+D_t<=H, the supporting-row moment lemma makes each signed row mass divisible by seventeen. These masses lie in [-2,16], because there is no full singleton line. They must all be zero, contradicting positive total mass. Hence D_t>=H-5. Summing yields

\[
11\ge(17-H)(H-5).
\tag{8}
\]

For 6<=H<=16 only H=6 and H=16 satisfy (8); H=17 is impossible since the deficit is eleven.

If H=16, the only low slice has D_t=11. Its signed measure has mass 187 and uniform projections in sixteen directions. The two-axis Fourier argument gives mu(x,y)=g(x)+h(y) with integer g,h. Its negative mass is at most two and its positive values are at most one.

If mu is nonnegative it is a nonzero indicator containing a full parallel line, also contained in B_t. Otherwise neither component can be constant, since a negative value would repeat seventeen times. A value -2 at (x_0,y_0) consumes the entire negative budget. All other cells would be nonnegative, so every nonzero increment away from x_0 in g and away from y_0 in h is at least two. An off-row, off-column cell would be at least two, impossible. Thus the negative values are all -1. Both components have oscillation one. If their numbers of minimizing coordinates are r,s, the negative mass is rs in {1,2}, and the total mass is (17-r)(17-s)-rs, namely 255 or 238. It cannot be 187. Hence H=16 is excluded.

Therefore H=6, with eleven low slices each having deficit one.

## 6. The nineteen-point local interface and exclusion

Each low singleton set B has nineteen points on five omitted rows. The signed measure B-delta_(c_+)-delta_(c_-) has uniform-one projections in six directions. If the virtual points occupied at most one extra row, or if an omitted row had no B-point, its signed support would occupy at most six rows, contradicting the supporting-row moment lemma. Thus all five rows contain B-points, and the virtual points occupy two distinct rows outside them.

Choose affine coordinates putting the virtual points at (0,1),(0,-1). The occupied rows are y in a five-set A excluding 1 and -1. Each high form can be scaled to x+lambda y, whose projection has multiplicity

\[
1+\delta_\lambda+\delta_{-\lambda}.
\tag{9}
\]

The six lambdas are distinct finite residues. Zero may occur. Scaling x scales all lambdas by one nonzero factor. Additive shifts of the lambdas are not allowed while these virtual points remain fixed.

For 0<=j<=5, the row masses n_a satisfy

\[
\sum_{a\in A}n_a a^j=1+(-1)^j\quad\text{in F17}.
\tag{10}
\]

The first five equations give the unique Lagrange residues

\[
n_a=\prod_{b\in A\setminus\{a\}}\frac{1-b}{a-b}
+\prod_{b\in A\setminus\{a\}}\frac{-1-b}{a-b}.
\]

The sixth equation is P_A(1)+P_A(-1)=0. Among all 3,003 row sets, the only positive representatives with sum nineteen and this extra equation are:

| Rows | Masses |
|---|---|
| 0,2,6,11,15 | 5,2,5,5,2 |
| 0,3,5,12,14 | 11,3,1,1,3 |
| 0,4,8,9,13 | 5,4,3,3,4 |
| 0,5,6,11,12 | 3,6,2,2,6 |
| 3,5,7,8,10 | 1,6,1,7,4 |
| 7,9,10,12,14 | 4,7,1,6,1 |

The [six-projection, five-row local theorem](six-projection-five-row-agent39.md) checks all six profiles and all 777 six-direction orbits under common nonzero scaling. Its exact search has 4,662 cases and 81,511 recursion nodes, with no feasible case. Thus the interface is empty and the entire e=2 branch is excluded.
