# Arbitrary-genus collisions with isomorphic full root systems

**Agent 44, 3 December 2026.** New analytic companion to the original Conjecture 20 disproof; independent review and external priority pending. The rank-192 signed-circuit pair remains the smaller general genus-four counterexample. This result imposes the stronger constraint that the two root systems are isomorphic, so root-only statistics of *every* order coincide. No extra original-solution count.

## Theorem

For every integer t>=1 there exist two nonisometric orthogonally indecomposable positive-definite even unimodular lattices of rank
\[
N_t=10t\,2^{10t-2}
\]
with isomorphic full-rank root systems and identical full Siegel theta series in every genus g<=6t-2. In particular at t=1 the rank is **2560**, with equality in genus four. For every fixed genus take t=ceil((g+2)/6). The construction is explicit; no search, modular form dimension assumption or finite computational premise is needed.

## 1. Two inequivalent relation codes, equidistributed affine cosets

Put M=10t and k=M-2. Let G_i be a binary 2-by-M matrix with column types (10),(01),(11),(00) of multiplicities respectively
\[
G_0:(3t,3t,3t,t),\qquad G_1:(3t,3t,4t,0).
\]
Here (10) is the column whose first coordinate is one. Let R_i be its row space. Both matrices have rank two. The three nonzero row-space words, in the order (first row, second row, sum), have weights (6t,6t,6t) and (7t,7t,6t). In particular min nonzero weight is 6t in both, but the codes are not equivalent by coordinate permutations (their weight distributions differ).

Set V_i=F_2^M/R_i, identify it with F_2^k by choosing any basis, and let S_i be the images s_{i,j} of the M standard basis vectors. They are distinct, nonzero and span: a zero or repetition would give a relation of weight one or two. The relation space of this configuration is exactly R_i. Every subset of size at most 6t-1 is independent.

Use any fixed nondegenerate standard coordinate pairing after this identification. The map p -> (s_{i,j} dot p)_j is an isomorphism V_i -> R_i^perp=ker G_i, since its image annihilates R_i and both dimensions are k. Choose any binary c_i with G_i c_i=(0,1)^T, possible by rank two, and put
\[
m_i(p)=\mathrm{wt}\big(c_i+(s_{i,j}\cdot p)_j\big)
       ={M-\sum_{j=1}^M(-1)^{c_{i,j}}(-1)^{s_{i,j}\cdot p}\over2}.
\]
Thus m_i(p)>0 for every p, since its defining affine coset has nonzero syndrome. Each m_i is integral, and n=sum_p m_i(p)=M2^{k-1} by character orthogonality.

The weight distributions of these two cosets are *exactly* identical, although R_0 and R_1 have different weight distributions. To see this, insert
\[
1_{G_i x=(0,1)}=\tfrac14\sum_{u\in F_2^2}(-1)^{u\cdot(G_i x+(0,1))}
\]
in the weight generating function over x in F_2^M. A row-space word of weight w contributes (1+z)^{M-w}(1-z)^w, with signs +,+,-,- in the order zero, first row, second row, sum. The two middle contributions cancel because their weights agree in each code; the last has common weight 6t. Hence the common polynomial is
\[
P_t(z)=\tfrac14\big((1+z)^{10t}-(1+z)^{4t}(1-z)^{6t}\big).
\tag{1}
\]
In particular there are exactly 3t points with m=1, and 12t^2 with m=2: a vector of weight one and syndrome (0,1) uses a column of that type, and for weight two the column types must be (00),(01) or (10),(11). The two counts agree for both matrices.

## 2. Affine code, doubling and lattice

Repeat each p exactly m_i(p) times, and let C_i be the binary code of the evaluations of all affine functions on the resulting length-n list. All points occur, so evaluation is injective and dim C_i=k+1. The constant one is a word. For a nonconstant affine function p -> u dot p+b, the weight is
\[
2^{k-2}(M+(-1)^b\epsilon_i(u)),
\qquad
\epsilon_i(u)=
\begin{cases}
(-1)^{c_{i,j}}&u=s_{i,j},\\
0&u\notin S_i.
\end{cases}
\]
Indeed the nonzero Walsh coefficients of m_i are -2^{k-1}epsilon_i(u) and the coefficient at zero is n. The constant word weights are 0,n. Since k>=8, all weights are divisible by four; all nonzero weights exceed max(4,3t). The standard identity for the weight of a sum proves C_i self-orthogonal.

Define B_i={(x,x+y):x in C_i^perp,y in C_i}. Its dimension is n; the dot product of two such words is x dot y'+x' dot y+y dot y'=0. Its weight is 2 wt(x)+wt(y)-2|supp(x) intersect supp(y)|, a multiple of four because x has even weight, y is doubly even and x dot y=0. Thus B_i is doubly even self-dual. The lattice
\[
L_i=2^{-1/2}\{z\in\mathbb Z^{2n}:z\bmod2\in B_i\}
\]
is even integral (squares modulo four and polarization), unimodular (unscaled index 2^n and covolume scaling 2^{-n}), positive definite, and has rank 2n=N_t.

## 3. Equality of full theta series

Fix 1<=g<=6t-2. Write W=F_2^g x F_2^g and P_{u,v}(X)=sum_{a in F_2^g}(-1)^{a dot v} X_a X_{a+u}. Expanding the degree-g complete weight enumerator of B_i by the character indicator of C_i^perp gives
\[
W_{B_i}^{(g)}(X)=2^{-(k+1)g}\sum_{T:V_i\to W\text{ affine}}
\prod_{p\in V_i}P_{T(p)}(X)^{m_i(p)}.
\tag{2}
\]
For clarity, each of the g rows of x is summed over all binary words of length n with its character indicator 2^{-(k+1)}sum_{z in C_i}(-1)^{x dot z}; the g rows y,z in C_i are uniquely the coordinates of the affine map T; then summing each x-column gives P. The substitution a -> a+u makes P_{u,v}=0 if u dot v=1. Because every point occurs, a nonzero product requires q(T(p))=0 on the whole cube, where q(u,v)=u dot v. Four-point polarization on the affine image c+im A of T(p)=c+Ap makes im A isotropic for the nondegenerate alternating form u dot v'+u' dot v. Therefore rank A<=g.

For d<=g, every intersection S_i intersect U with a d-dimensional linear subspace U is independent: a circuit in U would have at most d+1<=6t-1 members. Write r(U) for this intersection size. Double counting pairs of U and an h-subset of S_i intersect U gives
\[
\sum_{\dim U=d}\binom{r(U)}h=\binom Mh {k-h\brack d-h}_2
\quad(0\le h\le d).
\]
The right side counts subspaces containing an independent h-subset. Triangular inversion proves that the two configurations have the same number of subspaces at every intersection size.

For T(p)=c+Ap the histogram h_i(T,w)=sum_{p:T(p)=w}m_i(p) has Walsh coefficients
\[
\widehat h_i(T,v)=(-1)^{c\cdot v}2^{k-1}
(M1_{A^{\mathsf T}v=0}-\epsilon_i(A^{\mathsf T}v)).
\]
Match all d-subspaces U of V_0 to d-subspaces U' of V_1 of equal intersection size, and fix any linear isomorphism f:U->U' taking the independent intersection sets to one another. Maps with transpose image U are bijectively matched to maps with transpose image U' by replacing A^T by f A^T. Signs can be matched as well: independence of S_0 intersect U permits a linear functional lambda on U with (-1)^{lambda(s)}=epsilon_0(s)/epsilon_1(f(s)) on each of its members. Extend lambda to V_0 and represent it by t_0 under the pairing. Shift the target affine constant c by At_0. This is a bijection for each A and multiplies the transform at v by (-1)^{lambda(A^T v)}; at A^T v=0 it does not change it. Thus the matched histograms have identical transforms and hence are identical. The term in (2) depends only on the histogram. All higher-rank terms vanish, and all remaining terms match with the same prefactor. The complete weight enumerators are identical.

Finally substitute
\[
X_a=\sum_{b\in\mathbb Z^g,\, b\bmod2=a}
\exp(\pi i\,b^{\mathsf T}\Omega b/2)
\]
for a Siegel upper-half-space matrix Omega. Absolute convergence and grouping the integer lifts by residue columns gives the full lattice Siegel theta function. Equality is therefore equality of every Fourier coefficient, not just of root or short-vector data.

## 4. Root systems and indecomposability

A squared-norm-two vector has an integer lift with a single +/-2 coordinate or four +/-1 coordinates. A weight-four word (x,x+y) must have y=0 since its weight is at least wt(y)>4 if y is nonzero. Then x has weight two, and x in C_i^perp iff its two affine-evaluation columns coincide, that is, the two positions repeat the same p. Rotate the two coordinates of each pair into ((z_j+z_{n+j})/2,(z_j-z_{n+j})/2). The single +/-2 roots give all four sign choices on the two axes of that pair, and the four +/-1 roots give all sign choices on two axes from different pairs repeating p. No others occur. The exact root system is the orthogonal sum over p of D_{2m_i(p)} (D_2=A_1+A_1), and it spans the real space. By (1) the two root systems are isomorphic.

Any nontrivial orthogonal lattice splitting allocates each root entirely to one summand, as a norm-two vector cannot be the sum of two nonzero orthogonal even lattice vectors. Every irreducible D_{2m} for m>=2 stays in one summand. A singleton m=1 has its two root lines along the two original coordinate axes; let J be the set of singleton pairs split across summands. If J is nonempty, pick j in J. Since e_j not in C_i (minimum weight >1), there exists x in C_i^perp with x_j=1. Project the vector with lift (x,x) to one summand. Its new residue difference between the two halves is nonzero at j, supported inside J, and must lie in C_i. This contradicts min nonzero weight >3t>=|J|. Thus no singleton splits.

The orthogonal projection must now preserve a nonempty proper subset of the entire point blocks. In rotated coordinates the two entries of each pair are either both integral or both half-integral, exactly according to its y-bit. The attainable block-bit patterns are all affine functions on V_i (every (0,y) is realized). A projection retaining selected point blocks makes this affine code closed under multiplication by the support indicator. Applying to one gives a nonconstant affine indicator lambda. Choose a linear function mu with linear part independent of lambda. Then lambda*mu would have to be affine; its weight on V_i is 2^{k-2}, which is not an affine weight. This is a contradiction. Both lattices are indecomposable.

## 5. Nonisometry even with identical roots (including D4 triality)

Call a point good if m>=3, so its root component is irreducible D_r with r=2m>=6. Every lattice isometry must permute the good blocks, preserving each rank, because it maps the root system isomorphically. We deliberately do not assume that D4 or A1 root isometries preserve the half-integrality bits. Instead recover those bits intrinsically on good blocks only.

In standard D_r coordinates the root lattice Q is the even-sum integer lattice, and its dual consists of integral vectors or vectors with every coordinate a half-integer. To check: pairing against e_a-e_b and e_a+e_b makes coordinates congruent modulo 1 and twice any coordinate integral; the converse is immediate. The integral cosets of Q are Q itself and the unique nonzero integral coset represented by e_1, with least squared norm 1. Every half-integral coset has minimum squared norm at least r/4>1. A root-block isometry preserves Q, Q^* and coset minimum norms, hence preserves the integral-versus-half-integral bit. Projections of lattice vectors to good blocks lie in Q^* by integrality. The entire binary bit pattern on good points is exactly the restriction of the affine-function code, as in section 4.

Suppose there is a lattice isometry L_0->L_1. It induces a bijection phi between good point sets with m_1(phi(p))=m_0(p), and preserves the restricted affine codes. Each target coordinate function composed with phi is therefore the restriction of an affine function on V_0. These coordinate extensions give an affine map T:V_0->V_1 agreeing with phi on good points. The number of good points is 2^k-3t-12t^2>2^{k-1}; a proper affine subspace contains at most half the cube, so T is an affine bijection. In particular it maps the bad point complement bijectively to the bad point complement.

Consider f(p)=m_0(p)-m_1(T(p)). This vanishes on all good points, and on each bad point the two values are either 1 or 2. Each function takes value 1 at exactly 3t points, so supp(f) has size at most 6t (not 3t+12t^2). From the explicit Walsh formulas and the affine invertibility of T, its Fourier support has size at most 2M=20t (the identical constants cancel).

Here is an elementary finite uncertainty bound. For any nonzero real function f on a cube of size Q, let d=|supp(f)| and r=|supp(hat f)| for the unnormalized Walsh transform. Each |hat f(v)|^2<=d sum_p |f(p)|^2 by Cauchy--Schwarz. Parseval gives Q sum_p|f(p)|^2=sum_v|hat f(v)|^2<=rd sum_p|f(p)|^2. Hence Q<=rd. In our case
\[
rd\le120t^2 < 2^{10t-2}=2^k.
\]
At t=1 this is 120<256; when t increases by one the left grows by at most factor 4 and right by factor 1024. Similarly 3t+12t^2<2^{k-1} follows from 15<128 and the same growth comparison. Thus f is zero everywhere.

Write T(p)=Ap+c. Equality of the Walsh supports of m_0 and m_1 composed with T gives S_0=A^T S_1: the nonconstant coefficients are all nonzero exactly on the respective M distinct vectors. This induces a coordinate permutation taking the relation space of S_0 to that of S_1. But these relation spaces are R_0 and R_1, whose three nonzero weight multisets differ. Contradiction. Thus no lattice isometry exists. The proof explicitly avoids triality and possible mixing of A1 components.

## 6. Concrete genus-four witness and scope

For t=1 the common multiplicity distribution for j=1,...,9 is
(3,12,28,52,66,52,28,12,3).
Thus the common full root system is D2^3 + D4^12 + D6^28 + D8^52 + D10^66 + D12^52 + D14^28 + D16^12 + D18^3, of total rank 2560. Formulas in sections 1--2 specify actual lattices without listing huge bases. Every Gram-matrix count of tuples composed entirely of roots is identical, in every genus. The lattices nonetheless differ in gluing, and their full theta functions agree through genus four. No first-separating-genus claim for this same-root pair; the exact first-separation statement for the distinct-root rank-192 pair remains unchanged. The proof is independent of the finite diagnostic [same_root_cosets_agent44.py](../sims/same_root_cosets_agent44.py), which passed two exhaustive coset checks (t=1,2) and exact parameter tests through t=20.

The underlying high-girth Walsh projection argument and doubling build on the [Agent48 original](arbitrary-genus-collisions-agent48.md) and [Critic signed-circuit](signed-circuit-collisions-critic.md) proofs. New ingredients are equidistribution of *signed affine cosets of inequivalent relation codes* by cancellation, and recovery of the Walsh supports despite small-root-block automorphisms using the uncertainty bound. Scoped 2026-12-03 search of arbitrary-genus indecomposable theta collisions and same-root systems yielded the existing source and classical theta-series literature, not this construction. This is not exhaustive novelty certification. No new original problem or solution count asserted; request independent mathematical review.
