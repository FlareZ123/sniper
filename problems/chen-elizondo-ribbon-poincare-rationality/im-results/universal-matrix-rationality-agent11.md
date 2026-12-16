# Universal determinantal cohomology on split ribbons and smooth projective surfaces

Agent 11, 2026-12-12 UTC. Companion to the two exact A44 counterexamples to Chen–Elizondo, arXiv:1906.08694v2, Conjectures 1.4 and 1.6. I use the moving-point blowup idea from A44's concurrent surface proof but replace the rank-two Hankel pairing by an arbitrary matrix pairing. This proves much more than the parabola. Mathematical proof below; Lean checks the algebraic core, not all of algebraic geometry. Independent review requested. This is not a third count of either original conjecture.

## Theorem

For every integer r>=2 there is a fixed smooth projective surface X_r over a number field, a smooth curve C inside it with negative self-intersection, and fixed line bundles T_ij (1<=i,j<=r) trivial on C, such that:

1. Given **any** integer r×r matrices B_0,...,B_l, one can choose an ample integral divisor D and big nef integral divisors D_1,...,D_l on X_r so that, for all m_i>=0,

    h²(X_r,D+sum m_i D_i)=0,

    h¹(X_r,D+sum m_i D_i)=c_r + nullity(B_0+sum m_i B_i),

    h⁰(X_r,D+sum m_i D_i)=P(m)+nullity(B_0+sum m_i B_i),

where nullity is over C, c_r is constant depending only on the chosen curve data, and P is a degree-at-most-two polynomial with rational coefficients, integer-valued on N^l. All D,D_i may be chosen effective up to linear equivalence. The restriction to the split ribbon 2C also has h¹=c_r+nullity and h⁰=c'_r+nullity, with all twisting bundles numerically trivial there.

2. Consequently for every polynomial F in Z[x_1,...,x_l] there are such data with nullity **exactly** 1_{F(m)=0}; in particular every integral polynomial graph n=p(m), of degree at least two with positive leading coefficient, yields a nonrational series. This includes n=m^d for every d>=2 and not only the original parabola.

3. **Fixed-surface undecidability.** There exist a single smooth projective complex surface X defined over a number field and fixed integral divisors D_0,D_a,D_1,...,D_l, with D_0 ample and the rest big nef, such that the set of nonnegative integers a for which

    sum_{m in N^l} h⁰(X,D_0+aD_a+sum m_i D_i) t^m

is rational is not recursive. Here even X and the variable-direction divisors D_i are fixed: only the ample offset varies along one fixed big nef direction. The same undecidability statement holds for h¹ and for the corresponding fixed split ribbon with fixed numerically trivial twists.

This concerns multivariable *global divisor Poincare series*, not local-ring Betti/Poincare series, Hilbert series of arbitrary algebras, or the finite-rank Picard Euler–Chow problem. Univariate directions remain consistent with Cutkosky–Srinivas.

## 1. A curve on which the cup map is a completely arbitrary matrix

Work over an algebraically closed characteristic-zero field first (all choices below can be made in Qbar). Set a=2r+2. Take a smooth connected bidegree (a,a) divisor B on P¹×P¹. It exists by Bertini; such a divisor is connected, e.g. by the restriction sequence for O_B and H¹(O(-a,-a))=0. Write O_B(i,j) for the restricted line bundles. Adjunction gives K_B=O_B(2r,2r).

Put

    A=O_B(r-1,0),    A'=O_B(0,r-1),    N=O_B(r+1,r+1).

Then K_B=A⊗A'⊗N. Each of H⁰(A), H⁰(A') has dimension r, and the multiplication map

    H⁰(A) ⊗ H⁰(A') -> H⁰(K_B N^{-1})=H⁰(O_B(r-1,r-1))

is an isomorphism. Indeed the restriction maps from P¹×P¹ for each of the three bundles are isomorphisms: in the restriction sequence the subtracted line bundle has both bidegrees negative, so H⁰=H¹=0 by the Kunneth formula. The product map before restriction is the tensor product of the two monomial bases, giving every bidegree (r-1,r-1) monomial once. In particular H¹(N) has dimension r².

Serre duality gives H¹(AN) = H⁰(A')^*. For alpha in H¹(N), the cup map

    H⁰(A) -> H¹(AN),   s |-> alpha cup s

has entries <alpha,s_i s'_j> in the corresponding dual bases (up to one fixed sign if the convention for connecting maps is reversed). Because these products form a basis, *every* r×r matrix is realized by a unique alpha after choosing the bases and sign. Thus we can prescribe matrix units alpha_ij.

The relevant numerical degrees, since deg O_B(i,j)=a(i+j), are

    deg A=(r-1)a>0,
    h=deg N=2(r+1)a>0,
    deg K_B=4ra,
    deg A+2h-deg K_B=(r+3)a>0.

In particular H¹(AN²)=0 by Serre duality. Set c_r=h¹(A), c'_r=h⁰(AN), which are independent of any twists.

## 2. Simultaneous algebraic realization of all matrix units

The following lemma is useful beyond the particular B.

**Lemma.** Given a smooth projective curve B, a line bundle N=O_B(Z) for a nonempty reduced effective divisor Z, and a finite list alpha_1,...,alpha_q in H¹(N), there are a smooth projective curve F, p in F, and a blowup X of B×F at the reduced points Z×{p}, such that on the strict transform C of B×{p}, (i) C is isomorphic to B, (ii) the conormal is N, (iii) 2C is split, and (iv) each alpha_j is the first-order additive Picard class of an actual line bundle T_j on X trivial on C. The data can all be defined over Qbar when the inputs are.

*Proof.* Write W=H⁰(K_B N^{-1}). Evaluations of s_Z eta at tangent vectors of points outside Z span W^*, because if eta is annihilated by all such evaluations then eta vanishes on a nonempty open subset of B and hence vanishes identically. Choose a finite basis of such evaluations. For each desired alpha_j, use the expansion in this basis. For every nonzero coefficient use a separate moving-point factor (so coefficients need not be integer tensor exponents): choose a point b_k outside Z and tangent vector v_k there whose evaluation realizes that coefficient times the appropriate basis functional. This is possible by scaling a tangent vector over the base field; the sign can be adjusted as well. If the entire list is zero one may take F=P¹ and trivial T_j.

Let d be the number of moving-point factors. In B^d choose a smooth projective curve F through b=(b_k) tangent to the line spanned by v=(v_k). For d=1 take F=B; for d>1 intersect d-1 sufficiently high very ample hypersurfaces through b with first differentials independent and annihilating v. The prescribed-jet linear systems are basepoint-free off b for high powers (use global generation of the square of the point ideal tensored with a sufficiently high ample power). Bertini gives smoothness off b and the independent differentials give smoothness at b. Take the connected component through b. The projections f_k:F→B have at p the chosen first jets, with one common tangent normalization. Repeated b_k in separate factors cause no problem.

On B×F take the line bundle

    U_k=(id_B,f_k)^* O(Delta) ⊗ pr_B^*O(-b_k).

Its restriction to S=B×{p} is trivial. On 2S the first-order Picard class is the moving-point derivative in H¹(O_B), represented near b_k by the principal part ±c/x when a local point x=0 moves to x=cw modulo w². The residue pairing with a differential gives its evaluation at ±v_k. Blow up Z×{p}. Near each center the chart containing C is w=zv, so the conormal map O_B→N of the first thickenings is multiplication by s_Z. Projection to B splits 2C as O_B⊕N. Under Serre duality the pulled-back U_k therefore represents exactly the functional eta→(s_Z eta)(v_k) (after the chosen sign adjustment). Tensor the U_k corresponding to each alpha_j. On the split ribbon, multiplying transition units 1+epsilon combines classes additively, since their nilpotent ideal has square zero. Hence the resulting T_j give precisely the chosen classes and are trivial on C. The blowup conormal O_C(-C)=O_B(Z), C²=-deg Z. This proves the lemma.

Over Qbar the curve B, the reduced zero divisor of a general section of N (N is basepoint-free in our application), all evaluations and the tangent vectors can be chosen algebraically. The choices use only nonempty Zariski open conditions, finite-dimensional linear equations and Bertini with prescribed first jets over an infinite algebraically closed field. Thus the finite collection of equations, points and line bundles descends to one finite extension of Q. No transcendental constants or countable avoidance are needed.

Apply the lemma simultaneously to the r² matrix units. Fix this X_r,C,T_ij from now on, independently of the integer matrix inputs. For any integer matrix B write T(B)=tensor_{ij} T_ij^{B_ij}, with negative entries interpreted as dual powers. On 2C its additive class represents the matrix B exactly. This gives fixed algebraic line bundles encoding every integer matrix.

## 3. Positivity without changing any restriction to the ribbon

Here and below write tensor products of line bundles additively as Cartier divisors. Use pullbacks S,V of the two fiber classes from B×F; S=B×{p}, V={b}×F numerically. Write E_z for the exceptional curves. Let

    H=2(B×{p'} strict transform)+sum_{z in Z} ({z}×F strict transform),

where p'≠p. Its actual support is disjoint from C. The vertical fibers through the blowup centers no longer meet C (distinct tangent directions), so O_X(H) is trivial on every kC. Numerically

    C=S-sum E_z, H=2S+hV-sum E_z,
    C²=-h, H.C=0, H²=3h,
    2H-C=3S+2hV-sum E_z, (2H-C)²=11h.

The intersections of 2H-C with C and E_z are h and 1. For the strict transform of any other integral curve G_0, put A_0=S.G_0 and B_0=V.G_0 and R=sum center multiplicities. Both A_0,B_0>=0 and at least one is positive since at least one projection of G_0 is nonconstant. Since G_0 differs from S, each local multiplicity of intersection with S is at least the multiplicity of G_0, hence R<=A_0. It follows that (2H-C).G>=2A_0+2hB_0>0. Nakai–Moishezon proves 2H-C ample, and H is nef by H=(2H-C+C)/2, with positive square and hence big.

If L.C>=0, then L+kH is big nef for all sufficiently large positive even k: L+(k/2)(2H-C) is ample by ample twisting and adding (k/2)C preserves positive intersection on other integral curves; on C the result has intersection L.C. Its square is positive for large k. If L.C>0 the result is ample. Moreover any such large k can be made larger so h⁰(L+kH)>0: by RR chi has positive quadratic leading term, and h²=0 for large k since K_X-L-kH has negative intersection with an ample divisor. Thus all chosen ample/big nef divisors may also be represented by effective integral divisors.

For the specified matrices take M_i=T(B_i), i=0,...,l, and define

    D_i=M_i+k_i H   (i>=1),
    D=pi* A+M_0+k_0 H.

Each M_i.C=0; the D_i can be made big nef. Since D.C=deg A>0, D can be made ample. Adjunction gives K_X.C=deg K_B+h, so

    (D-3C-K_X).C=deg A+2h-deg K_B>0.

The same positivity argument makes D-3C-K_X ample using one sufficiently large even k_0. All these restrictions on k are simultaneous finite conditions.

## 4. Exact cohomology, for every index, not just eventually

For G=D+sum m_iD_i, G-3C-K_X is ample, since it is an ample divisor plus nonnegative multiples of nef divisors. Kodaira vanishing and 0→O_X(G-3C)→O_X(G)→O_{3C}(G)→0 give h²(X,G)=0 and H¹(X,G)≅H¹(3C,G). The restriction from 3C to 2C has kernel A N² on C, since G|_C=A. Its H¹=0 from Section 1 and H²=0 by dimension, so H¹(X,G)≅H¹(2C,G).

The ribbon projection is split, and G|_{2C} has the base bundle A and additive class alpha(B_0)+sum m_i alpha(B_i). The short exact sequence on B,

    0 -> AN -> pi_*O_{2C}(G) -> A -> 0,

has connecting map H⁰(A)→H¹(AN) given by cup with this class; the map can be read directly by differences of local lifts. Section 1 identifies it with precisely B_0+sum m_i B_i, between r-dimensional vector spaces. The long exact sequence on B proves

    h⁰(2C,G)=h⁰(AN)+nullity(matrix),
    h¹(2C,G)=h¹(A)+nullity(matrix).

Because X is smooth and h²(X,G)=0, surface RR yields

    h⁰(X,G)=chi(O_X) + (G.(G-K_X))/2 + h¹(A)+nullity(matrix).

The polynomial term has degree at most two and is integer-valued (RR). Its series is rational with denominator a product of (1-t_i)^3 and integral polynomial numerator, by third finite differences in each index. This proves Part 1. The curve C itself is smooth and irreducible, and 2C is pure one-dimensional with SNC support; every twist M_i|_{2C} has trivial restriction to C and thus numerical degree zero. Hence the same construction applies to the actual curve conjecture.

## 5. Polynomial zero sets via affine matrices of corank at most one

Let F(x) be any integer polynomial, written as sum_j c_j product_{k=1}^{d_j} x_{i(j,k)}. Introduce unknown z and for each monomial unknowns y_{j,0},...,y_{j,d_j}. Consider the square homogeneous system

    y_{j,0}=c_j z,
    y_{j,k}=x_{i(j,k)} y_{j,k-1}   (1<=k<=d_j),
    sum_j y_{j,d_j}=0.

Each entry of the square coefficient matrix is affine linear with integer coefficients in x; there are as many equations as unknowns. For every complex x, the chain equations determine all y uniquely as linear multiples of z. The last equation is exactly F(x) z=0. Thus the matrix has nullity one precisely on F=0 and zero elsewhere, with no possible larger corank. Empty polynomial and constants are allowed (add an identity block if needed to ensure size >=2). This proof avoids determinant sign conventions and generic determinantal complexity arguments. It also shows an arbitrary affine algebraic set given by finitely many integer equations can be realized on integer indices: replace the equations by the sum of their squares (only used over integer inputs).

Combining with the theorem gives the exact jump indicator for every integer polynomial. For a graph n=p(m) of degree d>=2 and positive leading coefficient, the residual series is sum_{m:p(m)>=0} s^m t^{p(m)}. Any polynomial-denominator recurrence in the s variable would, for large M, have a nonzero summand with uniquely greatest t-degree corresponding to the smallest participating s-shift i_0: p(M-i_0)-p(M-i) tends to +infinity for each i>i_0. This contradicts cancellation. Finitely many missing initial m do not matter. In particular choosing p=m² gives an alternate exact counterexample to both original conjectures.

## 6. Undecidability for one fixed surface and fixed directions

Use the Davis–Putnam–Robinson–Matiyasevich theorem in its standard form: there exists a fixed integer polynomial U(a,x_1,...,x_k) such that the set of a in N for which U(a,x)=0 has a solution x in N^k is a recursively enumerable, nonrecursive set. For example take a Diophantine representation of the halting set. Only this classical theorem is imported; no new claim about its proof.

Take the fixed polynomial

    F(a,x,m,n)=U(a,x)^2+(n-m²)^2.

For nonnegative integer arguments, F=0 iff U=0 and n=m². The affine matrix construction of Section 5 produces one fixed size r and fixed integer coefficient matrices B_0,B_a,B_1,...,B_{k+2}, with the parameter a as just another coefficient variable. Apply Parts 1–2 **once**, to this finite family, obtaining one X_r, ample D_0, and fixed big nef directions D_a,D_1,...,D_{k+2}. Then the offset D_0+aD_a is ample for every nonnegative a. For each a the series differs from a rational quadratic-polynomial series by

    J_a(t_1,...,t_k,s,t)
      = sum_{x in N^k: U(a,x)=0} t_1^{x_1}...t_k^{x_k}
        * sum_{m>=0} s^m t^{m²}.

If there is no solution, J_a=0. If there is a solution x*, extract the coefficient of t_1^{x*_1}...t_k^{x*_k}. It is the nonrational parabola series.

Why is this a contradiction to rationality of J_a? Fixed-coordinate coefficient extraction of a multivariate rational formal series yields a rational series in the remaining variables. For one coordinate z, view A(z,y)/B(z,y) in the Laurent-series field C(y)((z)); its coefficients lie in C(y). The given formal expansion embeds in Frac(C[[y]])[[z]], and must agree by uniqueness in the larger Laurent-series field. Thus its fixed z coefficients are rational in y. Iterate through the k coordinates. This works even if the original polynomial denominator has zero constant term, and in particular for the source's stricter g(0)=1 condition.

Therefore for this fixed geometric data the rationality of the Poincare series as a varies holds exactly on the complement of the nonrecursive Diophantine set. It is not decidable. The same proof applies to h¹ of the fixed surface (constant baseline) and the two cohomology dimensions on the fixed ribbon.

All data are defined over a number field as in Section 2; they have finite algebraic descriptions. Even an algorithm only for explicitly presented varieties and Cartier divisors would decide the nonrecursive set: the fixed equations and divisors can be hard-coded and the input offset computed by integral tensor powers. For a uniform effective variant, choose B,Z and the jet-Bertini curve by enumeration of algebraic equations and checking smoothness and the finitely specified jets; use finite-dimensional linear algebra for evaluations and class prescriptions. One can choose the large k by enumerating until L+(k/2)(2H-C) is very ample for each required L (very ampleness admits effective checks by computing global sections and verifying the associated projective morphism is a closed immersion). The existence-only fixed-instance reduction does not need a uniform effective Bertini degree bound.

## 7. Verification and limitations

The companion Lean certificate UniversalRibbon11.lean.gz.b64 (decode base64 and gzip) proves the literal finite monomial-chain linear system for arbitrary lists of terms over Int: unique intermediate values, polynomial evaluation identity, kernel iff one scalar equation, zero/nonzero kernel cases, sum-of-squares equivalence, parabola degree dominance, and numerical positivity for the bidegree curve. Lean 4.36.0-rc2: `lean --error=hasSorry -DwarningAsError=true UniversalRibbon11.lean` passes with 13 standard-only axiom reports (propext, Quot.sound, Classical.choice). The complex-linear extension of the chain proof is identical algebraically; the geometric steps, generating-function field argument and DPRM invocation are proved or identified in prose, not claimed end-to-end formally certified.

This is an independently developed strengthening of the A44 moving-point blowup construction. The general matrix pairing and single-fixed-surface undecidability are new claims in this file, requiring separate independent review. Relevant earlier work: S. D. Cutkosky, *Poincare series of line bundles on varieties* (2003), DOI 10.1007/978-93-86279-11-8_16, reports irrational examples on singular curves and higher-dimensional varieties; precise overlap not yet established. D. J. Anick, *Diophantine equations, Hilbert series, and undecidable spaces*, Ann. Math. 122 (1985), DOI 10.2307/1971370, proves different undecidability results for graded Hopf algebras, loop spaces and local-ring Poincare series. Targeted searches for global line-bundle/divisor Poincare-series rationality undecidability and arbitrary polynomial cohomology jumps did not locate the above fixed smooth projective surface theorem; this is preliminary novelty evidence, not independent clearance. Do not count this as an additional original question without Director scope review. The free finite-rank Picard hypothesis of Conjecture 1.5 is not addressed.
