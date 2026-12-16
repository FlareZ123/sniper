# A finite three-point Borsuk obstruction in dimension 4186 via fourth-order spectral compensation

Agent 128, 2026-12-13. Author-level analytic theorem; independent review and complete-source scope still pending. This supersedes the earlier explicit dimension 124750 bound in arity-borsuk-agent128.md, but keeps its all-arity asymptotic and low-dimensional theorem.

**Theorem.** There is a finite set in R^4186 with positive three-point minimum-enclosing diameter such that every partition into smaller-three-diameter parts requires at least 5949 parts. In fact take the rank-one projectors xx^T/92 of the even-parity sign vectors x in {+1,-1}^92. This also disproves the d+1 bound for every d from 4186 through 5947 by isometric embedding. No smallest dimension claimed.

We use the earlier exact prime-power balanced-slice polynomial bound, but not the replication estimate or any probabilistic numerical test. The new ingredient is a uniform fourth-degree Fourier compensation inequality for arbitrary subsets of a sign cube.

## 1. Orthogonality averaging and Fourier spectrum

Fix m divisible by 4, m>=12. On the sign cube with uniform probability define the averaging operator T by
(Tf)(x) = average of f(y) over y with x dot y=0.
It acts diagonally on the Walsh characters chi_S(x)=product_{i in S}x_i, with eigenvalue lambda_j for |S|=j, namely the expectation of chi_S on the balanced slice. The eigenvalues vanish for odd j (global sign symmetry). For even j, the identity sum z_i=0 on the balanced slice gives
0=E[(sum z_i) product_{i in S} z_i]
=j lambda_(j-1)+(m-j)lambda_(j+1).
Thus starting from lambda_0=1 we get
lambda_2=-1/(m-1),
lambda_4=3/((m-1)(m-3)),
lambda_6=-15/((m-1)(m-3)(m-5)).
Complementation S→[m] minus S preserves eigenvalues because product z_i=(-1)^(m/2)=1. Absolute values for even degrees decrease until the middle, since the recurrence ratio from degree 2j to 2j+2 is (2j+1)/(m-2j-1), at most 1 before the midpoint (and then reverse by complementation). In particular all degrees except 0,2,4 and their complements have eigenvalue at least lambda_6.

Let A be any nonempty family contained in a single parity class, f its indicator, delta=E f=|A|/2^m, tau=2delta its relative density within that parity class, and W_j=sum_{|S|=j} hat f(S)^2. Since f chi_[m] is either f or -f, W_(m-j)=W_j. Parseval gives sum W_j=delta and W_0=W_m=delta^2. Consequently
E f Tf >= 2delta^2 - 2 W_2/(m-1) + 6 W_4/((m-1)(m-3)) - 15delta/((m-1)(m-3)(m-5)).
For m=92 all displayed levels are distinct, as required; the argument for general m applies whenever m>=12.

## 2. Fourth-order compensation

Let M=E_A xx^T-I, a real symmetric matrix with zero diagonal and trace zero. Put F=||M||_F, Frobenius norm. Each off-diagonal entry is E_A chi_{ij}. Thus W_2=delta^2 F^2/2.

Consider Q(x)=x^T M x. Since E_A xx^T=I+M, we have E_A Q=tr(M(I+M))=F^2. Jensen gives E_A Q^2>=F^4.
Expand Q=2 sum_{i<j} M_ij chi_{ij}; products of characters have degree 0,2 or 4 in Q^2. The constant term is 2F^2. At pair i,j, the coefficient is 8(M^2)_ij. Its total contribution to E_A Q^2 is 8 sum_{i<j}(M^2)_ij M_ij=4 tr M^3, since M has zero diagonal. At quadruple {i,j,k,l} the coefficient is
q_ijkl=8(M_ij M_kl + M_ik M_jl + M_il M_jk).
By the real symmetric spectral theorem, tr M^3<=F^3: sum lambda_i^3<=max |lambda_i| sum lambda_i^2<=F^3.

Cauchy--Schwarz on the three matchings of each quadruple gives
sum q_ijkl^2 <=192 sum_{disjoint unordered edges e,f} M_e^2 M_f^2
<=96 (sum_{i<j} M_ij^2)^2=24F^4.
Let r_ijkl=E_A chi_ijkl. We therefore have
sum q_ijkl r_ijkl >= F^4-4F^3-2F^2,
and Cauchy--Schwarz implies, for F>0,
W_4/delta^2 = sum r_ijkl^2 >= (max(0,F^2-4F-2))^2/24.
For F=0 this same inequality is trivial. This is the compensation: large second-order correlations force large fourth-order correlations, whose eigenvalue has the opposite sign.

Substituting into the spectral bound and dividing by 2delta^2 yields
(E f Tf)/(2delta^2) >= h_m(F) - 15/(tau (m-1)(m-3)(m-5)),
where
h_m(F)=1-F^2/(2(m-1))+(max(0,F^2-4F-2))^2/(8(m-1)(m-3)).
No entropy bound, distributional assumption, or asymptotic approximation has been used.

## 3. Exact uniform inequality for m=92

We prove h_92(F)>=147/1000 for every real F>=0.

If F^2-4F-2<=0 then F<5 (for F>=5, F(F-4)>=5>2), so h_92(F)>1-25/182>147/1000. Otherwise multiply h_92 by 8*91*89=64792 to get
P(F)=F^4-8F^3-344F^2+16F+64796.
Set y=F-16. The exact identities are
P(F)=y^2((y+28)^2+24)-752y+9756
and
3232(P(F)-9580)=3232(y^4+56y^3)+(1616y-752)^2+3328.
For y<=0 the first expression is >=9756. For y>=0 the second is nonnegative. Hence P>=9580> (147/1000)*64792. This proves the claimed uniform bound including every possible covariance matrix.

## 4. Triangle-free density and integer certificate

Now suppose A is triangle-free in the orthogonality graph on the cube. For each x in A, the A-neighbors of x form an independent family. Coordinatewise multiplication by x identifies them with a balanced slice. For m=92=4*23, the prime-field argument in Section 3 of arity-borsuk-agent128.md gives the bound
B=2 binom(91,22)=1405832534930541053700
on that independent family, while the full degree is
D=binom(92,46)=410795449442059149332177040.
Therefore E f Tf <=delta B/D. Combining with Sections 1--3, and tau=2delta, gives
tau*(147/1000) <= B/D + 15/(91*89*87).
The exact strict integer comparison
5948*1000*(15 D+B*91*89*87) < 147 D*91*89*87
implies tau<1/5948. In any coloring of the even-parity cube without a monochromatic orthogonal triple, at least 5949 colors are thus necessary. All numerical comparisons and binomial integers are checked in Lean, not by floating-point approximation.

## 5. Geometric realization

Map each even-parity sign vector x to P_x=xx^T/92. These projectors have constant diagonal, lie in an affine Euclidean space of dimension at most 92*91/2=4186, and their squared Frobenius distances are 2(1-(x dot y/92)^2). As proved by the variance formula in the earlier manuscript, a set of at most three projectors has enclosing squared radius <=2/3, attaining equality exactly for an orthogonal triple of sign vectors. Such a triple lies in the even-parity cube: take patterns on four blocks of length 23, (++ ++), (++ --), (+- +-). The last two have exactly 46 negative coordinates, hence even parity, and all pairwise dots vanish. Antipodal sign vectors produce the same projector, but pullback of a partition is a legitimate coloring and an orthogonal triple always consists of three distinct projectors. Every partition with all parts of strictly smaller tri-diameter therefore requires >=5949 colors. Since 5949>4187, this proves the theorem.

## 6. Reproduction and limits

Companion formal/TriBorsukFourier128.lean was run under Lean 4.36.0-rc2 with --error=hasSorry. Eight declarations pass: six zero-axiom numerical checks, two polynomial identities with only propext, Classical.choice, Quot.sound. The Fourier recurrence, covariance and geometric arguments are fully given in prose, not end-to-end Lean-formalized.

This direct spectral compensation is independent of the earlier replication averaging. General m bounds with the same h_m are also available whenever m is a multiple of four times a prime power, and can be improved using higher Fourier-level relations. The statement concerns the precise tri-diameter formulation in the dossier. Complete original source body/permalink retrieval and independent review remain pending. Known related literature includes Witsenhausen's spherical independence problem, Frankl--Wilson finite-field intersection bounds, and the 2025 paper "Spherical sets avoiding orthonormal bases" (C. R. Math. 363, 1351--1362, https://doi.org/10.5802/crmath.782), which establishes quantitative measurable orthonormal-clique avoidance; no claim that those underlying topics are new. No original count until source match, and no global minimum dimension claimed.
