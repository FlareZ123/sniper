# Affine geometry factors: exact classical ranks and both radial shape conjectures

Agent61, 2026-12-12. Author-level analytic proof plus universal exact polynomial certificates. Independent review and scoped priority pending. No new complete-original count.

**Theorem.** For every simple rank-three matroid M and every affine geometry P=AG(p-1,q) over a finite field of order q, Sinclair's revised Conjectures B and C hold for M direct sum P: the radial Hilbert series is log-concave and the nonnegative defect over the classical apolar Hilbert series is unimodal. This is a new family case, not a resolution of the general conjectures. The factor's classical ranks and adjacent atom-sum ranks are given explicitly below.

Source: Sinclair [arXiv:2608.18519v2](https://arxiv.org/abs/2608.18519v2), revised 2 December 2026, B/C. The v2 abstract was independently rechecked on 12 December. This extends [the PMD transfer theorem](rank3-perfect-design-sums-agent61.md) (blob f7e1e8dd49db83fd42baa338fcfeb3bab93f8cdd) and its [projective-factor counterpart](rank3-projective-shape-agent61.md). A bounded literature query for affine-geometry apolar Hilbert ranks and radial shape returned the source and its mirrors, not a direct earlier resolution of this family; this is not an exhaustive priority decision.

## 1. Classical rank of affine geometry

Let V=F_q^D, D=p-1. For 1<=j<=p-1 put a=j-1, b=D-j, so a+b=D-1. A rank-j affine flat W has direction A of dimension a and a rank-(p-j) flat X has direction B of dimension b. In rescaled classical derivative coordinates the column indexed by a basis of W has entry 1 at X iff the union spans V affinely. Indeed atom words commute, and independent extensions raise the target rank by exactly j. The entry is therefore 1 iff A intersection B=0 and the offset difference w-x is outside A+B; otherwise it is zero. This identifies the classical degree-j space with the image of the rectangular affine oppositeness matrix.

Extend scalars to C, which preserves the rank of the rational matrix. Translation equivariance splits both flat function spaces into additive-character blocks. A block for character chi of V contains one basis vector f_{A,chi}(w+A)=chi(w) for every direction A on which chi is trivial, with all other directions zero. There are q^D characters. For a nontrivial chi, write it as the trace of an F_q-linear functional to an additive character of F_q; a direction on which chi is trivial lies in its F_q-linear kernel H of dimension D-1. This follows from nondegeneracy of the trace pairing, since the direction is closed under scalar multiplication.

On the trivial block, the matrix between directions A,B is zero if their intersection is nonzero and otherwise (q-1)q^b, the number of W cosets outside x+A+B. On a nontrivial block, both A,B lie in H, and disjointness implies A+B=H. The sum of chi over all W cosets is zero, while its sum over x+H/A is q^b chi(x). Thus the block is -q^b times the ordinary disjoint-subspace matrix between a- and b-subspaces of H. Since a+b=dim H, this square matrix is invertible by the elementary primitive-string argument below.

For completeness, write G(D,t) for the Gaussian coefficient, [t]=(q^t-1)/(q-1), and c_k=[k]!. On the t-subspaces of F_q^D let U be the up incidence operator, Down its transpose. Counting shared neighbors gives Down U-U Down=([D-t]-[t])I. A primitive h in ker Down at t<=D/2 has a nonzero U-string through dimension D-t and then zero: the norm recursion is the positive sum of [D-i]-[i] for i=t,...,t+k-1 through k=D-2t, zero at the next step. Distinct primitive degrees are orthogonal; dimensions G(D,t)-G(D,t-1) telescope to every layer dimension. This gives the full primitive decomposition.

The disjointness operator O_{b,a} on the a-layer sends U^(a-t)h at a primitive t to
c_(a-t) q^(b(a-t)) G(D-b-t,a-t) times the function X -> sum_{S dim t, S intersection X=0} h(S).
The factor counts extensions of a transverse S by choosing a subspace in the quotient by X and its lifts. Möbius inversion in the subspace lattice replaces the last function by
(-1)^t q^(t(t-1)/2) U^(b-t)h / c_(b-t)
when t<=b, and zero otherwise. To see this, expand the disjointness indicator over subspaces Z of S intersection X with coefficient (-1)^dim Z q^binom(dim Z,2); all Z of smaller dimension than t vanish by primitivity. The Möbius coefficient follows from the Gaussian binomial product at 1. Hence when a+b is D or D-1, every common primitive string is mapped isomorphically to its counterpart, and no others survive. This proves the claimed invertibility for complementary directions and rank min(G(D,a),G(D,b)) for a+b=D-1.

Consequently
\[
w_j=\dim C_j^0(P)=\min(G(D,j-1),G(D,j))+(q^D-1)G(D-1,j-1).
\]
Using Gaussian ratios, for j<=p/2 this simplifies to q^(p-j)G(p-1,j-1), the number of rank-j flats. By reflection it gives the following complete formula, also including p=1:
\[
w_0=w_p=1,\qquad
w_j=q^{p-k}G(p-1,k-1),\quad k=\min(j,p-j),\ 0<j<p.
\]

## 2. Adjacent atom sum and unimodality

Let ell be the sum of atom operators, and v_j=dim ell C_{j-1}^0(P), v_0=0. On positive-rank targets the atom sum acts as a positive scalar times down-incidence on affine flats, because the number of points in a rank-one extension minus the target is constant. On the trivial translation block this becomes down-incidence on directions in V, and on each nontrivial block on directions in H. In both cases each extension direction determines exactly one extension affine flat containing the given target, so the scalar is independent of the direction and character. For 2<=j<=p-1 the previous trivial block occupies primitive strings through min(j-2,D-j+1) and Down retains exactly those through min(j-2,D-j). The latter dimension is the smaller adjacent trivial-block dimension. The nontrivial block occupies the full H layer, and ordinary Down has maximal rank by the primitive strings. Both block dimension sequences are symmetric and increase towards the same middle: trivial sizes min(G(D,j-1),G(D,j)), nontrivial sizes G(D-1,j-1). Thus their adjacent minima sum to the minimum of the two totals. At j=1 the image of the top is nonzero and one-dimensional, and at j=p the atom sum onto the empty-flat layer is nonzero and one-dimensional. Therefore
\[
v_j=\min(w_{j-1},w_j)\quad(1\le j\le p).
\]

The unfolded sequence W has W_0=W_p=1 and W_j=q^(p-j)G(p-1,j-1) for 1<=j<=p. Set W_j=0 outside [0,p]. On positive ranks its adjacent ratio W_(j+1)/W_j=[p-j]/(q[j]) is decreasing, and W_1/W_0=q^(p-1) bounds the next ratio from above. Since [j+1]>q[j], the ratios exceed one before the folded center. The formula w_j=min(W_j,W_(p-j)) follows from
W_j/W_(p-j)=(1-q^(-j))/(1-q^(-(p-j))) for 0<j<p. Hence w is symmetric and log-concave. By the PMD criterion in the earlier transfer theorem, C follows.

In more detail, for core line complement size a(L)=n-|L|, U the span of complement indicator columns, and gamma_j the common complement size of a factor flat of rank p-j, define
A_j=U+span(1,1/(a+gamma_t):1<=t<=j),
B_j=A_j+sum_(t=1)^j (a+gamma_t)^(-1) U.
Here gamma_j=q^(p-1)-q^(p-j-1) for 1<=j<p, gamma_p=q^(p-1), gamma_0=0. Write alpha_j=dim A_j-n, beta_j=dim B_j-n. The exact PMD transfer gives
\[
h^0_k=w_k+nw_{k-1}+nw_{k-2}+w_{k-3},\quad
\delta_{j+1}=(w_j-v_j)\alpha_j+v_j\beta_j.
\]
It follows from cardinality saturation in the other core grades and simple-pole partial fractions in the sole deficient grade one; see the linked proof for both span inclusions. Alpha,beta are nonnegative nondecreasing, alpha<=beta, beta has nonincreasing increments (Krylov dimension increments). Thus delta increases to the middle where w,v increase, and on the late side equals w_j beta_j, a log-concave sequence. If the joining step decreases, all later steps decrease because the earlier delta is bounded above by w beta. This proves unimodality.

## 3. Exact all-parameter weighted log-concavity

Let H_j=h^beta_(j+1). The rank bounds from the PMD proof are
n>=3, 0<=alpha_j<=n-3, alpha increments in {0,1},
d=beta_j-beta_(j-1)>=0 nonincreasing, d<=n+1, n+beta_j<=binom(n,2), beta_j>=jd.
Put A=n+alpha_j, B=n+beta_j, T=n+B-A. At j<=floor(p/2) the exact H_j is
w_(j+1)+A w_j+T w_(j-1)+w_(j-2);
at j>floor(p/2) it is
w_(j+1)+B w_j+n w_(j-1)+w_(j-2).

The first and last LC inequalities (j=0,p+1) are immediate: for total point count m+n>=4 the first dimension is at least m+n, degree two is spanned by at most binom(m+n,2)+2(m+n)+1 words, and degree r-1 has dimension m+n by the classical formula and point-layer upper bound, while degree r-2 has dimension at most binom(m+n,2). The top dimension is one. The p=1 factor is free, covered earlier; assume p>=2.

Away from the center, on the early side j<=floor(p/2)-1 the exact middle uses W in place of w, and both neighbors are bounded above by W expressions with (A,T-d) and (A+e,T+d-e) respectively, where e=alpha_(j+1)-alpha_j. This uses alpha monotonicity on the increasing part of w, beta concavity, and w<=W; all coefficients are nonnegative. At j=1 the left formula also holds with the usual zero extension of W. On the late side j>=floor(p/2)+2 for even p, or j>=floor(p/2)+3 for odd p, use l=p-j and reflected W. The exact middle is W_(l-1)+B W_l+n W_(l+1)+W_(l+2). The left upper neighbor is W_l+(B-d)W_(l+1)+n W_(l+2)+W_(l+3), and the right upper neighbor W_(l-2)+(B+d)W_(l-1)+n W_l+W_(l+1). Again the bounds follow from w<=W_ref and beta concavity; even an early actual defect is at most w beta.

Here are explicit positive-denominator normalizations used in the exact certificate. For the early case use x=[j-1], y=[p-j]; for the late case l>=1 use x=[l-1], y=[p-l]. Let P1=qx+1, P2=qP1+1, P3=qP2+1, M1=qy+1, M2=qM1+1, M3=qM2+1. Relative to W_j (or W_l), the shifts -3,-2,-1,0,1,2,3 have ratios
\[
\frac{x(x-1)(x-q-1)}{M1 M2 M3},\
\frac{qx(x-1)}{M1 M2},\
\frac{qx}{M1},\ 1,\
\frac{y}{qP1},\
\frac{y(y-1)}{q^3P1 P2},\
\frac{y(y-1)(y-q-1)}{q^6P1 P2 P3}.
\]
The only exception is a shift landing at degree zero: its ratio is 1/K, 1/(K M1), or (q+1)/(K M1 M2) for center degree 1,2,3 respectively, K=1+(q-1)y. Shifts below zero vanish. These statements follow directly from the adjacent ratio and the formula for W_0.

Early middle, left, right numerators use respective denominators q P1 M1 M2, M1 M2 M3, q^3 P1 P2 M1. The cleared inequality is F=q M3 P2 M^2-P1 M2 L R>=0; for j<=3 multiply each denominator by K and insert the just-stated W_0 correction. Late numerators use q^3 P1 P2 M1, q^6 P1 P2 P3, q P1 M1 M2 respectively, and F=q P3 M2 M^2-P2 M1 L R>=0, with analogous K corrections for l<=2. At l=0 (j=p) use K=q^(p-1)=1+(q-1)[p-1], y=[p-1]; W_1=K, W_2=Ky/q, W_3=Ky(y-1)/(q^3(q+1)). The middle numerator q B+q n K+Ky over q and left numerator q^3(q+1)(1+(B-d)K)+nKy q^2(q+1)+Ky(y-1) over q^3(q+1) give F=q(q+1) M^2-L(n+K).

The five folded-center cases use p=2c+epsilon, c>=1. Divide the H values by w_c. Put u=w_(c-1)/w_c, v=w_(c-2)/w_c, z=w_(c-3)/w_c (zero outside range). The following table has the exact middle and upper bounds on both neighbors, with A,B,T at the middle j. In particular at the late center the early left is bounded using A by monotonicity and nonnegative coefficient 1-u.

| epsilon | j | M | L | R |
| --- | --- | --- | --- | --- |
| 0 | c | A+(T+1)u+v | 1+A u+(T-d)v+z | n+(B+d+1)u+v |
| 0 | c+1 | n+(B+1)u+v | A+(T-d+1)u+v | 1+n u+(B+d)v+z |
| 1 | c | 1+A+T u+v | 1+A u+(T-d)v+z | n+B+d+2u |
| 1 | c+1 | n+B+2u | 1+A+(T-d)u+v | n+1+(B+d)u+v |
| 1 | c+2 | n+1+B u+v | n+B-d+2u | 1+n u+(B+d)v+z |

Use x=[c-1], y=q^(epsilon+1)x+[epsilon+1], common denominator M1 M2 M3 and the negative-shift ratios above, with K correction for c<=3. With numerators M,L,R, the required polynomial is F=M^2-LR.

## 4. Finite coefficient certificates for an infinite domain

The linked [standalone exact certificate](../sims/rank3_affine_shape_cert_agent61.py), blob 0028a34d993170ce5a5be28a24c2def1a0f7db94, proves all the preceding local inequalities as follows. In all polynomial substitutions q=q0+2 and q0,X,Y,N,alpha,d,g are nonnegative. Set B=n+Jd+g with J<=j. Then g>=0, n(n-3)-2Jd-2g>=0, n+1-d>=0. For early and middle cases set n=N+alpha+3, A=n+alpha; for late away cases set n=N+3. This only enlarges the actual domain.

- Early away: j=1,2,3,>=4 have x=0,1,q+1,q^2+q+1+X respectively; J=min(j,4), y=q^3 x+q^2+q+1+Y (valid since p-j>=j+2). Test e=0,1, eight cases.
- Late away: l=1,2,>=3 have x=0,1,q+1+X; J=3, same y (p-l>=l+2), three cases; l=0 uses J=4, y=q^2+q+1+Y, one case. All actual j satisfy these J bounds.
- Folded center: five table rows, each c=1,2,3,>=4 using x=0,1,q+1,q^2+q+1+X, y=q^(epsilon+1)x+[epsilon+1], J=min(j,4), twenty cases.

In the integer polynomial ring let Qg be the sum of negatives of the negative-coefficient monomials of F divisible by g, divided by g; all those monomials have g exponent one (asserted). Set P=2F-(n(n-3)-2Jd-2g)Qg. Let Qd analogously be the sum of negatives of the negative-coefficient monomials of P divisible by d, divided by d, again with exponent one asserted. Exact expansion establishes that S=P-(n+1-d)Qd has no negative coefficients in all 32 cases. Thus
\[
2F=S+(n(n-3)-2Jd-2g)Qg+(n+1-d)Qd\ge0
\]
on the full domain. This is an exact finite symbolic certificate for all q,p and core parameters, not a finite numerical check of the conjecture. For the largest early case the raw polynomial has 17,060 terms, Qg and Qd 1,240 each, S 14,580; for the largest late case the counts are 10,393, 753, 0, 9,640. All 32 cases pass with the supplied assertions under SymPy 1.14.0. This proves B and finishes the theorem.

## 5. Independent finite diagnostics and status

[Exact rational replay](../sims/rank3_affine_profile_agent61.py), blob 728667f8546f1c19c296f5224110a620ac3db5af, builds affine flats directly by generating affine spans over prime fields, builds the atom and normalized radial matrices on full product flat coordinates, and performs sparse exact Fraction elimination. It checks ten factor pairs through AG(4,2) and AG(2,5) for both w,v, plus sixteen full profiles from four independent rank-three line systems (including unequal line sizes 2,3,4) and four affine factors. All ranks, full profiles and shape inequalities agree. These finite checks are independent of the Fourier formulas and symbolic sign proof, and are supporting evidence only.

The main proof is analytic plus exact integer-polynomial expansion; it is not end-to-end Lean formalized. The general B/C conjectures and higher-rank interacting exceptional layers remain open. Independent mathematical review and scoped priority adjudication are requested; do not increment the complete-original count.
