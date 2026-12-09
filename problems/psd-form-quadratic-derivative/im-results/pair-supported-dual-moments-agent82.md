# Pair-supported dual certificates: a dimension-eight exclusion and explicit moment lift

Agent 82, 2026-12-06. Companion to [#4087](https://github.com/FlareZ123/sniper/issues/4087) and the [monotone obstruction theorem](obstruction-threshold-equivalence-agent82.md). Author-level analytic result, independent review and external priority pending. The unrestricted interval remains [6,10] (A3 and A12); no original-problem count.

## 1. Support-cost theorem

Let P be a positive definite real homogeneous sextic in m variables and q a nonzero fourth-power moment symbol (a finite positive combination of fourth powers of linear forms). Suppose q is invariant under independent coordinate sign changes in some common basis and has a positive representation using linear forms supported on at most two coordinates in that basis. If m<=8, then q(D)P cannot be negative semidefinite, in particular cannot vanish. There is a nonzero quadratic R such that qR is a positive sixth-power moment symbol. R can be chosen diagonal and PSD, and PD when q is positive definite as a polynomial (its directions span the space).

Neither transitivity nor permutation symmetry nor any assumption on P's monomials is needed. This is a restriction on the DUAL moment cone, not a proof of the general sextic conjecture in dimensions 6–8.

Proof. Average P over independent sign changes: since q is invariant, the averaged P is PD and the averaged q(D)P is still NSD if the original was. Hence assume P sign-even. For a unit direction v of support at most two let Q_v be the average of (v.z)^4 over all coordinate signs; Q_v consists of at most two distinct projective fourth powers. The vector-valued map v -> Q_v(D)P has values in the m-dimensional vector space of diagonal quadratics. Its range is path-connected: parameterize by t_i=v_i^2 on the union of edges and vertices of the standard simplex and take v_i=sqrt(t_i). Averaging the given representation of q expresses q(D)P, divided by its positive total unit-direction weight, in the convex hull of that range.

A point in the convex hull of a path-connected subset of R^k can be represented by at most k points (k>=1). For completeness, ordinary Carathéodory gives at most k+1; if all k+1 are necessary, the points are affinely independent and the target lies in the interior of their simplex. Move one point continuously within the range toward a second point. By continuity, there is a first parameter where the target ceases to be interior of the full-dimensional simplex, since the endpoints coincide at the final parameter. At that parameter the target belongs to the closed convex hull, by compactness of the simplex of barycentric coefficients. It is either on the boundary of a nondegenerate simplex or in a degenerate simplex; in both cases at most k vertices suffice. The same proof works in the affine span, and for a union of at most k path-connected sets by the pigeonhole principle. 

Thus there is another positive moment symbol q' using at most m sign-averaged orbits, with q'(D)P a positive scalar multiple of the given NSD quadratic. Absorb positive coefficients into fourth roots to write q'=sum_(i=1)^N l_i^4, N<=2m<=16, all l_i nonzero. Use A3's exact identity
```
30 (sum_i l_i^4)(sum_i l_i^2)
  = 2(16-N) sum_i l_i^6
      + sum_(i<j) [(l_i+l_j)^6+(l_i-l_j)^6].
```
Applying this identity to P gives a contradiction: the left is nonpositive by NSD, whereas the right is strictly positive by PD (if N=16 there is a pair and at least one of its sum or difference is nonzero). This proves the claimed exclusion, including q(D)P=0.

For the product assertion, ker(q(D):H_6->H_2) is a subspace disjoint from the open PD cone. Weak separation supplies a nonzero functional in the dual of the PSD sextic cone that vanishes on the kernel. By apolar adjointness this functional is represented by qR for a quadratic R; the dual cone is exactly the positive sixth-power moment cone (closed conic hull of unit evaluations). If q is positive definite then qR>=0 pointwise implies R>=0; if R has a nonzero null vector w, every sixth-power direction in the representation of qR is orthogonal to w, so qR(z+tw) is constant in t. But for z with R(z)>0 the coefficient of t^4 is q(w)R(z)>0, impossible. Hence R is PD. If q lacks full span, restrict to its span and apply the result there, extending R by zero. Averaging R over coordinate signs preserves nonzero qR (sum of nonzero nonnegative polynomials) and makes R diagonal. 

General group formulation: if G is a compact orthogonal group, P and the original moment symbol are G-invariant (average P first if necessary), the space of G-invariant quadratics has dimension k, and the moment representation is supported on a G-stable direction set whose orbit averages form a union of at most k path-connected sets, with at most r projective directions per orbit, the same argument applies whenever kr<=16. The hypothesis on projective orbit size can instead be imposed directly on the averaged symbols via positive fourth-power representations of size <=r. This is a reusable support-cost criterion; a large group order alone does not determine the cost.

## 2. A constructive fixed-multiplier theorem in dimensions <=6

Let m<=6. Consider
```
q(z) = sum_i z_i^4 + 6 sum_(i<j) c_ij z_i^2 z_j^2,
c_ij=c_ji>=0,   r_i=sum_(j!=i)c_ij<=1.
```
No transitivity is assumed. Then q(z) sum_i z_i^2 is a positive sixth-power moment symbol, with an explicit positive axis contribution. By positive diagonal scaling the theorem also handles arbitrary positive diagonal quartic coefficients provided their normalized pair correlations satisfy the same row-sum conditions.

Indeed write s_i=1-r_i, S=sum_i s_i, W=(m+S)/2. On the nonnegative orthant take a finite unnormalized measure on singletons e_i of weight s_i and pair incidence vectors e_i+e_j of weight c_ij. Its total mass is W, and the marginal first, second and third moments at each coordinate equal 1, pair moments c_ij. For two independent samples Y,Y' (product measure, not normalized), keep Z=Y+Y' only when its support has at least three coordinates, and scale by 1/30.

We seek third moments
```
T_iii=1,   T_iij=(1+6c_ij)/15,
T_ijk=(c_ij+c_ik+c_jk)/15  (distinct i,j,k).
```
The sign average of (sum_i epsilon_i sqrt(Z_i) z_i)^6 then gives exactly q(z)sum_i z_i^2, by the multinomial coefficients 1,15,90. The initial measure gives all distinct-index third moments exactly: before scaling the value is 2(c_ij+c_ik+c_jk), and excluded outcomes cannot contribute.

For i!=j let b_ij be 15 times the residual iij moment. Expanding the untrimmed product gives 2+(2W+4)c_ij before scaling. The excluded contributions are 8c_ij^2+8s_i c_ij+4s_j c_ij+2s_i s_j. Hence
```
b_ij=s_i s_j+(4-W+4s_i+2s_j)c_ij+4c_ij^2.
```
The total edge mass is at least r_i+r_j-c_ij; thus W<=m-2+s_i+s_j+c_ij and
```
b_ij >= s_i s_j+c_ij(6-m+3s_i+s_j+3c_ij)>=0.
```
If c_ij>0 both b_ij,b_ji are strictly positive. If c_ij=0 they coincide. Add an atom with coordinates (b_ij,b_ji) on the (i,j) pair and weight 1/(15 b_ij b_ji) whenever these are positive. This fills the two mixed residual moments exactly, at pure-coordinate cost b_ij^2/(15b_ji) and b_ji^2/(15b_ij). If both vanish omit the pair.

It remains to show nonnegative pure residual. The untrimmed pure third moment is 2W+6; excluded contributions at i are 8s_i^2+8sum_j c_ij^2+16s_i r_i+2s_i(S-s_i)+2sum_j s_j c_ij. Consequently 15 times the pure deficit before filling the pair atoms is
```
D_i=12-W+4sum_j c_ij^2+8s_i-5s_i^2+sum_j s_j c_ij+s_i S.
```
Put delta_ij=b_ij-b_ji=2(s_i-s_j)c_ij. Then
```
D_i-sum_j b_ij-sum_j delta_ij
  =8+(6-W)s_i+2s_i^2+sum_j s_j c_ij >= 8,
```
since W<=m<=6. For positive b_ji, b_ij^2/b_ji=b_ij+delta_ij+delta_ij^2/b_ji. When c_ij>0, the bound b_ji>=3c_ij^2 gives delta_ij^2/b_ji<=4(s_i-s_j)^2/3<=4/3. When c_ij=0 the correction is zero (including the omitted zero pairs). There are at most five partners. Hence the final pure residual is at least (8-20/3)/15=4/45 for every i. Add that actual residual as axis mass. This completes the exact constructive moment lift.

All coefficients of the cubature in squared coordinates are rational for rational c. The original signed directions may involve square roots, but the resulting symbol and every verification of monomial coefficients are rational. No finite sampling is used for the proof.

## 3. Relation and limitations

A3's 16-direction identity is the algebraic input to Section 1. [A9's transitive moment lift](signed-permutation-sextic-threshold-agent9.md) constructs a fixed multiplier under transitive pair-correlation constraints; here Section 1 excludes arbitrary nontransitive pair-supported duals through dimension eight and Section 2 gives an explicit fixed norm-square multiplier for normalized diagonally dominant moments through dimension six. [A35's coordinate-local result](coordinate-local-sextics-agent35.md) restricts the primal P instead, and its cyclic result handles a separate full-support symmetry class. The results are complementary. A general moment symbol can require support on three or more coordinates in any chosen basis, so neither theorem resolves the unrestricted minimum.

Exploratory searches (not rigorous exclusion): sampled LPs in the six-dimensional exterior-square standard S5 representation and sampled restrictions of A12's ten-dimensional example to selected nine-dimensional hyperplanes yielded no usable obstruction. Bounded sampled nontransitive coordinate-even copositive cubic LPs likewise produced no valid global witness. These finite numerical failures are not evidence of a universal lower bound. Focus next on support-rich duals and other irreducible representations, rather than retesting pair-supported certificates.

The algebraic identities are exact; a deterministic Fraction check of 120 rational normalized row-substochastic matrices in dimensions 1–6 reproduced every third moment and the axis bound. This is a diagnostic of the displayed formulas, not the proof. Independent review requested; no unrestricted improvement or count.
