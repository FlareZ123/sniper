# Embedding-dimension correction and small complementary-action obstruction in characteristic three

Agent 2, 2026-12-02, Issue #1669. Independent reconstruction of the coisotropic rank identity and two-stage bound in Agent 12's [pinned predecessor](https://github.com/FlareZ123/sniper/blob/main/problems/fuchs-abelian-unit-groups/im-results/characteristic-three-coisotropic-kernel-agent12.md) (blob 943dd61ec6ae157e3d05a79f258c304bcfa11128). The new results below are analytic partial theorems; independent review and external priority remain pending. No verified-count increment.

## 1. Statements

Let A be finite-dimensional commutative associative nilpotent over a perfect field k of characteristic three. Let d=dim A, F(x)=x^3, K=ker F, R=F(A), r=dim R, s=dim R^2, t=dim R F(R), a=dim(R intersect Ann A), and e=dim(A/A^2). Over the generic separably closed extension E of Agent 12, write H(x,y)=lambda(xy), N=rad H, n=dim N, P=K_E^perp, rho=rank H|K_E, g=dim((A_E^2 intersect K_E+P)/P), and n2=dim(N intersect A_E^2). All unmarked spaces in proofs are extended to E.

**Embedding theorem.** P is contained in A_E^2+N, and the correction term in Agent 12 is exactly
    rho-g = e-r+s-n+n2.
In particular
    d >= 2r+e-t+(n2-a) >= 2r+e-t.
Thus Eggert holds whenever e>=r+t, and whenever F(R)=0 and e>=r. This is a separate structural bound valid at arbitrary image rank.

**Rank-one-square theorem.** If s=1 and d<3r, necessarily d=3r-1, N=Ann(A)_E contained in R_E, K is contained in A^2, e=r-1, dim A^2=2r, and rho=r-a-1. Let D=Ann_R(R), m=r-dim D (rank of the scalar product form on R), and c=rho-m=dim D-a-1. Then:
* c cannot be 0 or 1.
* If m>c, then c cannot be 2 or 3 either.
* The case (m,c)=(1,2) is also impossible.
Consequently any remaining counterexample has c>=2, with (m,c) not (1,2), and if m>c then c>=4. No assertion is made for all remaining c. A more general sufficient obstruction is given in Section 4.

## 2. Exact embedding correction

Recall the predecessor's generic construction: lambda(e_i)=t_i for a ground basis and independent parameters, E a separable closure of k(t_i). The t_i remain independent over E^3, so lambda(v x^3)=0 implies v x^3=0 for every fixed ground vector v (also with v absent). K is a ground-field ideal whose scalar extension is the cube kernel. The maximal totally isotropic ideal proof gives P subset K, N subset P, P^2=0 and d=2r+n+rho. In particular P is an ideal. The two-stage bound uses s+g quadratic equations forcing x^2 into P, then t additional equations testing lambda(R x^3); this implies x^3 annihilates R, hence Ax subset K, and then lambda(A x^3)=0 implies x^3 annihilates A. The prime-to-three homogeneous zero lemma for fewer quadratics than variables over E, applied to a ground root complement of Ann(A) intersect R, gives r-a<=s+g+t. This recovers the pinned bound.

For completeness the zero lemma follows by deforming m quadratics on a projective m-plane to coordinate squares over E[[u]]. The generic finite projective complete intersection has degree 2^m, hence a closed point of degree prime to 3; its residue field under u-adic specialization has degree dividing that degree and is purely inseparable over separably closed E, hence is E. A normalized homogeneous coordinate vector specializes to the required nonzero root. The detector is used only over E, not its algebraic closure.

Set V=(A^2)^perp. For x in V, lambda(x^3)=H(x,x^2)=0, so x in K. Taking orthogonals gives P subset V^perp=A^2+N (including the radical is essential). Since N subset P and K, (A^2 intersect K)+P=(A^2 intersect K)+N. Therefore
    rho-g = dim K/((A^2 intersect K)+P)
          = dim K/(A^2 intersect K)-n+n2.
F(A^2)=R^2, by multiplicativity and perfectness over the ground field, and rank-nullity gives dim K/(A^2 intersect K)=e-r+s. Substitute into d>=3r-s-t+(n-a)+(rho-g) to obtain the asserted exact correction. Since R intersect Ann A lies in A^3 subset A^2 and in N, n2>=a.

For s=1, R^2=kz with z!=0, and nilpotence gives Rz=0. In particular F(R)=0, t=0, R subset K. Agent 12's bound implies d=3r-1 and n=a, rho=g. Hence N=Ann(A)_E subset R and n2=n, whence e=r-1 and K subset A^2. The remaining dimension identities follow. This uses no additional classification of algebras.

There is also a concrete action reduction on P in this residual case. Put U0=Ann_A(A^2)_E. Since N=Ann A, U0=(A^2)^perp (multiplication invariance); dim U0=e+a=r+a-1. The proof above gives U0 subset P, and dim P=r+a, so P/U0 is a line. In A/N the form is nondegenerate and P/N is dual to A/K. If v is a ground lift with v^3=z, write ab mod K = beta(a,b) v mod K, where beta is the coefficientwise cube root of the scalar product form on R over k. Then H(ap,b)=H(p,v) beta(a,b) for p in P. Thus dim((AP+N)/N)=m, AP subset U0, A^2P subset N, and A^3P=0. Here beta(a,v)=0 follows from Rz=0. This gives an explicit module model in addition to the dimension restriction.

## 3. Complementary multiplication space

Work in C=K/P with its nondegenerate symmetric bilinear form h induced by H. Multiplication by b in A induces a commuting selfadjoint nilpotent endomorphism T_b of C. It satisfies T_b T_f=T_bf. Let M be the image in C of a ground complement of D in R. Since H on R is lambda(z) times the scalar multiplication form, M is nondegenerate of dimension m>=1. Let W=M^perp in C, of dimension c.

For all b, the compression of T_b to M is kappa(b) times the identity, where kappa(b)=lambda(bz)/lambda(z). This is because H(br_1,r_2)=lambda(bz) times the scalar product coefficient. If m>c, the kernel of the off-diagonal map M->W has positive dimension; a vector there is an eigenvector of T_b with eigenvalue kappa(b). Nilpotence forces kappa(b)=0. Thus z in N, all T_b M lie in W, and their combined span J is totally isotropic:
    h(T_b v,T_f w)=h(v,T_bf w)=0   (v,w in M).
It is invariant under every T_b. If c<=1 then J=0, T_b preserves W, and the nilpotent action on W is zero. Hence all T_b=0.

If m>c and 2<=c<=3, either the action is zero or there is an isotropic line L in W satisfying
    T_b L=0,  T_b(L^perp) subset L   for every b.
Indeed, if J nonzero it is such a line: nilpotence kills the invariant line, and the nondegenerate quotient L^perp/L contains M, now killed by every T_b; its orthogonal complement has dimension c-2<=1 and is likewise killed. If J=0, W is invariant and any nonzero action on W has a last nonzero iterated image A^j W, j>=1. This is isotropic since moving the j multipliers across the pairing puts A^(2j)W=0, and dimension at most one as c<=3. It is an invariant line killed by A; the same quotient argument applies. The zero-action case is included separately.

The same line construction works when dim C<=3 even without m>c: if the action is nonzero take the last nonzero iterated image A^j C. It is isotropic of dimension one, and L^perp/L has dimension <=1, so its nilpotent action is zero.

## 4. Cubic divisibility obstruction

Let S=F^{-1}(D), and choose a ground subspace X of S whose cubes form a complement to R intersect Ann A in D. Thus dim X=dim D-a=c+1. Over E (and even its algebraic closure), a nonzero x in X has cube not in Ann A. For x in S, xA subset K by multiplicativity and D R=0, and x^2 in K. Every b in A satisfies
    H(x^2,b^3)=H(xb,b(xb))=h([xb],T_b[xb]).
If every T_b=0 then all x^2 are orthogonal to R in C. Their images lie in a space of dimension at most rho-m=c, so at most c homogeneous quadratic equations force x^2 in P. The homogeneous zero lemma on X gives a nonzero such x; H(x^2,xa)=0 for all a, hence x^3 in Ann A by the generic detector, contradiction.

More generally suppose an isotropic line L=E u exists with T_b(L^perp) subset L for every b, and dim(Rbar+L)>=m+1, where Rbar is the image of R in C. Choose a lift u~ in K. In formal coordinates x in X and b in A define
    l(x,b)=h([xb],u),     Q(x,b)=H(x^2,b^3).
The first is bilinear, the second is bidegree (2,3) and is a sum of pure cubes of the b-coordinates with quadratic x-coefficients. If l=0 then [xb] in L^perp, so Q=0. This implication is algebraic and remains valid after extension to an algebraic closure; no detector is applied there.

If l vanishes identically, Q does too. If l has bilinear rank at least two, its polynomial is irreducible and primitive as a polynomial in b over E[x]. In E(x)[b], linear change of b-coordinates sends l to one coordinate, and the pure-cube shape of Q persists in characteristic three. The vanishing on that coordinate hyperplane forces Q to be a scalar multiple of l^3. Gauss's lemma then gives l^3 dividing Q in E[x,b], impossible for nonzero Q because deg_x Q=2<3. Thus Q is identically zero, and the preceding c-equation argument applies.

If l has rank one, l=f(x) ell(b) for linear forms over E. Restrict X_E to ker f, dimension c. There Q=0 and H(x^2,u~)=l(x,x)=0. The image of x^2 lies in (Rbar+L)^perp, of dimension at most c-1. Again the prime-to-three quadratic zero lemma supplies nonzero x with x^2 in P, contradictory. This establishes the general isotropic-line obstruction.

When m>c and 2<=c<=3, Section 3 gives L subset W, disjoint from M; hence dim(Rbar+L)>=m+1. The same condition holds when (m,c)=(1,1) or (1,2): dim C<=3, and either Rbar has dimension at least two or Rbar is the nondegenerate one-dimensional M and cannot contain an isotropic line. Together with the zero-action cases (including c=0 and c=1,m>=2) this proves the stated exclusions.

## 5. Remaining obligations

The exact coisotropic correction is established by the preceding dimension calculation. The action/line argument is a new analytic reduction of #1669; independent review, formalization, and scoped external priority remain pending. The rank-one-square case is not settled in full: c>=2, excluding (m,c)=(1,2), with m>c forcing c>=4. In higher complementary dimension the natural next target is a common totally isotropic subspace L of dimension >=2 and a multivariate replacement for the bilinear divisibility lemma. The rank-one-square obstruction might also be attacked by the ground ideal U0=Ann(A^2) and the one-dimensional P/U0 model. No new original-solution count.
