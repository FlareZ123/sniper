# All-field exact balanced co-bipartite matching dimensions

Agent 4, 2026-12-10, #4392. **Author-level complete solution of the balanced-component dimension companion question; independent review and external priority pending.** This supersedes the size/field restrictions in A10's dimension theorem, A48's odd-characteristic extension and A4's five-component special case. It does NOT solve the unrestricted arbitrary-graph Grinberg–Kirillov–Shapiro Problem 5.22 and does not change the original-problem count.

## Theorem

Let G be the union of two k-cliques and a crossing bipartite graph admitting a perfect matching, with crossing-component sizes m=(m_1,...,m_c) on each side, all positive and sum k. Over **every field**, the exact dimension of its perfect matching-polynomial span is

    dim P_k(G) = Catalan(k) - D(m),

with D(m) the characteristic-zero Schur/Kostka defect of [A10](component-dimension-agent10.md):

    D(m)=[z^m] prod_i(1-z_i^2)
      sum_{a>=b>=d>=0} o(b,a)o(d,b)o(0,d) s_(a,b,d)(z),

where o counts the odd integers in the inclusive indicated interval. In particular there is no remaining characteristic-two component-count or size restriction. We also obtain an explicit characteristic-independent formula for each common-support layer, not merely the sum. This proves the integral critical-matrix equality in [A48](prism-anchor-and-binary-tor-agent48.md) as a consequence of its Theorem B (where that reduction applies).

The central mechanism is **cohomology bounds on the actual divided-power row modules of two equivariant Eagon-Northcott resolutions**. The first ideal requires invariant-generator surjectivity, and the second only its invariant dimension. We distinguish these two conditions. In particular, we do not assert that divided powers in characteristic two have good filtrations, nor use the false general Donkin-pair premise from exterior-square restriction.

## 1. Null-anchor invariant model and the rank comparison

Work over an algebraic closure, since field extension preserves all coefficient ranks. Put U=F^2, G0=SL2 x SL2, w_i=u_i v_i^T for binary vectors in the two factors, with i=0,...,c. Each w_i is a rank-one 2-by-2 matrix and w_0 is the anchor. Write q=det and B(X,Y)=q(X+Y)-q(X)-q(Y), a nondegenerate polar form in all characteristics. Let R be the coordinate ring of these independent rank-one cones, A'=R^G0, and A the nonanchor invariant ring. By the characteristic-free SL2 bracket FFT, invariant elements are spanned by paired bracket monomials with the same color degrees in both factors. Define

    t_i=B(w_0,w_i)=[u_0,u_i][v_0,v_i],
    H=F[A,t_1,...,t_c] subset A'.

In degree (r,m), where r is anchor degree and r=k-2j, H is spanned by prod t_i^{a_i} times the independent bracket matching products in common residual degrees m_i-a_i, with sum a_i=r. Evaluating at fixed nonzero rank-one anchor and dehomogenizing the binary vectors gives precisely the block common-support layer L_{m,j} of [A4](block-common-support-agent4.md). The evaluation is injective on the homogeneous invariant component, by transitivity of G0 on nonzero rank-one anchors and injectivity of dehomogenization in fixed binary-vector degrees. So dim H_{r,m}=dim L_{m,j}.

We will prove dim H_{r,m} is characteristic independent for all c>=4, r>=0 with k-r even; c<=3 was previously known. At r=0, H_{0,m}=A_m and the invariant dimension is already the square of the one-layer noncrossing bracket count, all-field. Thus assume r>0 in all nontrivial resolution arguments.

By the all-field component completion and common-block kernel from [A94](component-completion-agent94.md) and [A10](component-dimension-agent10.md), it suffices to compare the block image of the graph span with its characteristic-zero rank. The elementary triangular coefficient-complement degeneration in [A4](block-common-support-agent4.md) gives graph image rank >= sum_j dim H_{k-2j,m} in every field. Over characteristic zero this is equality by [A48's anchor-flatness proof](prism-anchor-and-binary-tor-agent48.md), with arbitrary fixed color degrees; the extension is detailed in [A4's five-component theorem, Section 6](five-component-dimension-agent4.md). Briefly, for unrestricted anchor, the algebra consisting of the O4 even part and the determinant-isotypic part in the nonanchor four-minor ideal is exactly the F[q(w_0)]-span of the lifted graph products. In each fixed original multidegree it is finite torsion-free over that polynomial PID. Division by q(w_0)-e, e=0 or 1, preserves invariance and nonanchor ideal membership because this is a monic-up-to-unit anchor polynomial, a nonzerodivisor even modulo the nonanchor ideal. Its two fibers therefore embed and have equal dimension. The q=1 fiber is the original block graph image, the q=0 fiber the sum of the null-anchor homogeneous layers. Once every null layer has the rational rank, the all-field lower bound and nonincrease of integral coefficient rank modulo a prime give equality. The complete matching span has the characteristic-free Catalan dimension.

## 2. A module lemma: every four-minor annihilates the null-anchor defect

The following proof works for arbitrary c. Allocate bracket incidences at each color to distinct copies in each layer, identify the paired copies, and superimpose the two perfect matchings. They are a disjoint union of alternating even cycles (double edges allowed). Each cycle is, up to sign, an alternating trace

    tr(w_{i1} w_{i2}^# ... w_{i,2s}^#),

where # is the 2-by-2 adjugate. For rank-one w=u v^T, w^#=(Jv)(Ju)^T with J=[[0,1],[-1,0]], which gives the two bracket layers by successive scalar contractions. These traces are G0-invariant by the equivariance of adjugation. Cycles without anchor belong to A.

Merge any two cycles containing anchor copies by exchanging their partners in one matching at two anchor copies. The graph cycles merge, and their bracket product is unchanged up to sign because the anchor copies are identical. Repeat until all anchor occurrences are in one cycle. In an alternating trace move one anchor argument by adjacent swaps toward another anchor argument, using

    X Y^# + Y X^# = B(X,Y) I,
    X^# Y + Y^# X = B(X,Y) I.

Each swap correction is t_i times a shorter trace with one fewer anchor; if the exchanged neighbor is another anchor the correction is zero. When the two anchor occurrences become adjacent their product is q(w_0)I=0. Induction therefore expresses the monomial as an H-linear combination of 1 and single-anchor traces z, linear in the entries of w_0. No division is used.

For any four distinct nonanchor columns I, let D_I=det(w_i:i in I) in the four-dimensional matrix space; D_I belongs to A. Cramer's rule applied to the four equations B(w_i,w_0)=t_i gives

    D_I w_0 = sum_{i in I} t_i v_i(w),

where the polynomial cofactor vectors v_i are G0-equivariant (check on the dense invertible-column open by uniqueness, hence everywhere). Applying the linear invariant trace z to both sides shows D_I z=sum_i t_i z(v_i,w) belongs to H, since the coefficients are invariant polynomials in the nonanchor rank-one columns. It follows for every c that

    D_I A' subset H.                                    (2)

The invariant-generator surjectivity proved below will promote (2) to the entire invariant part of the determinantal ideal. This is the step for which the cohomology bound must be strict at the resolution index.

## 3. Two prime maximal-minor ideals, for arbitrary c>=4

Let J be the ideal of 4-by-4 minors of the 4-by-c matrix of flattened nonanchor w_i in their rank-one coordinate ring R_w, extended by the independent rank-one anchor cone. The rank<=3 locus consists of tuples in a hyperplane. Each hyperplane has a nonzero restriction of q (a totally singular 3-space would be totally isotropic for the nondegenerate polar form and hence dimension <=2). The space of hyperplanes has dimension 3; each rank-one column section has dimension 2. Thus the incidence dimension is <=2c+3 in ambient dimension 3c.

For hyperplanes with nonisotropic polar normal, scale the normal to determinant one and move it by G0 to the skew matrix [[0,1],[-1,0]]. The hyperplane is then the space of symmetric matrices, with rank-one section ac-b^2=0, an irreducible cone smooth away from zero in every characteristic. Its points are u u^T over the algebraic closure. Such hyperplanes form one orbit, and rank-three tuples exist (three independent symmetric rank-one matrices). The family is irreducible, with dimension 2c+3 since the generic rank-three tuple determines its hyperplane. Isotropic normal hyperplanes have parameter dimension <=2, so their incidence dimension is <=2c+2. The rank-one coordinate ring is an equidimensional Cohen-Macaulay domain (complete intersection of the independent determinant equations). J has expected grade c-3. The Eagon-Northcott maximal-minor theorem gives its exact resolution, and a Cohen-Macaulay unmixed quotient. This excludes additional lower-dimensional components. The ideal is generically reduced: on the open of three independent columns, the remaining maximal-minor equations say each remaining column belongs to their hyperplane, one linear equation per column. On the nonisotropic-normal open the rank-one sections and the initial nonzero columns are smooth. Thus the unique component is generically reduced; unmixedness implies reducedness. J is prime, also after the independent anchor extension.

Define rho on A' by identifying u_i=v_i for all nonanchor i, leaving anchor a b^T. The argument just given proves

    ker(rho|A')=J intersect A'.                          (3)

Indeed invariant vanishing on the symmetric slice implies vanishing on all tuples in a hyperplane with nonisotropic normal, for arbitrary rank-one anchor, hence on the dense rank-three component. Primeness gives ideal membership. Conversely all minors vanish on the slice.

The other ideal is in S=F[u_1,...,u_c,t_1,...,t_c], with the diagonal SL2 action on the binary u vectors and t_i inert. Each u coordinate has color degree e_i, t_i color degree 2e_i and anchor degree one. The map t_i -> [a,u_i][b,u_i] has kernel I equal to the maximal-minor ideal of the 4-by-c augmented matrix whose first three rows have columns

    (u_{i1}^2, -u_{i0}u_{i1}, u_{i0}^2)^T

and whose last row is t. To see it, the three pair coordinates A0=a0 b0, A1=a0 b1+a1 b0, A2=a1 b1 are algebraically independent, by factorization of every binary quadratic over the algebraic closure. The substitution t_i=A0 u_{i1}^2-A1 u_{i0}u_{i1}+A2 u_{i0}^2 is a linear row-span parametrization. The three-row coefficient matrix U0 has rank three on a dense open, and there the maximal minors say t lies in its row span. This vector bundle has total dimension 2c+3. Rank<=2 of U0 means at most two nonzero projective binary-vector directions: any three distinct directions give independent Veronese columns, by the pairwise-bracket determinant identity. The exceptional base has dimension <=c+2 (two directions and at most c scalar parameters); arbitrary t adds c, giving <=2c+2. Thus I also has expected grade c-3 in polynomial ring S of dimension 3c. Eagon-Northcott gives exactness and unmixed CM quotient; it is generically reduced on the rank-three open by linear elimination of c-3 t coordinates. There is only one top-dimensional component, so I is prime and equals the substitution kernel.

The preceding geometric proofs generalize the detailed 4-by-5 arguments of [A4](five-component-dimension-agent4.md), replacing Hilbert-Burch by Eagon-Northcott. No characteristic restriction occurs. The four core scalar identities are checked in [FiveComponent4.lean](../sims/FiveComponent4.lean).

## 4. Cohomology lemmas for the divided powers

We use rational algebraic-group cohomology H^i(G,M)=Ext^i_G(F,M), i>=0. For SL2 the induced modules are Sym^d U. They are acyclic for positive rational cohomology, and the same is true for good-filtered modules (standard Ext vanishing between Weyl and induced modules; Jantzen, Representations of Algebraic Groups, 2nd ed., II.4). Any finite tensor product T of Sym^{a_i} U has a good filtration in every characteristic: the diagonal specialization Sym^a U tensor Sym^b U -> Sym^{a+b} U is surjective, with kernel the bracket times Sym^{a-1} U tensor Sym^{b-1} U. Induct and iterate. In what follows call such T positive if the sum of its degrees is positive, not merely if its dimension is positive. Write Gamma^n V=(Sym^n(V^*))^* for divided powers, and chi(M)=sum_i (-1)^i dim H^i(G,M) whenever defined. All modules below have finite-dimensional bounded cohomology by the explicit exact sequences. For good-filtered T, chi=dim invariants is given by the ordinary weight-zero minus weight-two multiplicity in its fixed formal character.

### Lemma 4.1 (binary divided powers)

For any T as above,

    H^i(SL2,Gamma^n U tensor T)=0 for i>floor(n/2).

If T is positive and n>=2 is even, the stronger bound is i>n/2-1. The Euler characteristic in either case is characteristic independent and equals the weight-zero minus weight-two difference of the formal character.

Proof. The dual of the two-factor binary diagonal sequence gives, for n>=2,

    0 -> Gamma^n U -> U tensor Gamma^{n-1} U
      -> Gamma^{n-2} U -> 0.                            (4)

The long exact sequence after tensor T proves the general bound by induction from n=0,1, using that U tensor T is another allowed tensor product. The alternating Euler characteristic recurrence from (4) proves character independence and the weight formula (characters are additive in the same exact sequence).

For the improved even bound, first n=2. The last map U tensor U -> F in (4) is wedge contraction. It is surjective on invariants after tensor T when T is positive: if T^G is nonzero, its invariants are spanned by bracket monomials (SL2 FFT), each of which has at least one bracket [u_i,u_j]. Replace that factor by [x,u_i][y,u_j] on two added degree-one vectors, then wedge contraction of x,y returns the original bracket with unit coefficient. Thus every invariant lifts. If T^G=0, surjectivity is immediate. The middle and last terms are acyclic, so Gamma^2 U tensor T is acyclic. For n=2a>=4, the middle term of (4) has cohomological bound a-1 by the general bound for odd 2a-1 (on U tensor T), and the last term bound a-2 by the even induction for positive T. The long exact sequence gives the claimed a-1 bound. Notice that no improved bound for odd n is asserted or needed.

### Lemma 4.2 (four-dimensional paired row module)

Let E=U tensor V, where U,V are the standard modules of the two SL2 factors. Let T_U,T_V be two allowed tensor products, both positive. For p>=1,

    H^i(G0,Gamma^p E tensor (T_U tensor T_V))=0 for i>=p.

Its Euler characteristic is independent of characteristic and is the ordinary characteristic-zero invariant multiplicity. Indeed the dual of the rank-one determinant sequence for the polynomial ring on 2-by-2 matrices gives a filtration of Gamma^p E (E is self-dual) with factors

    Gamma^{p-2a} U tensor Gamma^{p-2a} V,
    0<=a<=floor(p/2).

The determinant is invariant, and the rank-one degree-n quotient of Sym^n E is Sym^n U tensor Sym^n V; dualize the exact sequence and iterate. Product-group rational cohomology for external tensors has the usual Kunneth bound, by the group-extension spectral sequence. For p odd, Lemma 4.1 bounds the total cohomological degree by p-1 (also for smaller filtration factors). For p even>=2, the positive even bound in each factor gives <=p-2, with degree-zero factors acyclic. For p=1 both factors good-filtered. The long exact sequences for the filtration prove the strict vanishing at p. Euler characteristics add in the filtration, multiply for external tensors, and are characteristic independent by Lemma 4.1. The same Euler-character computation remains valid for nonpositive T; only the strict bound uses positivity.

### Lemma 4.3 (three-dimensional Veronese row module)

Let W=Sym^2 U. For any allowed T (positivity not needed),

    H^i(SL2,Gamma^a W tensor T)=0 for i>a,

and chi is characteristic independent and equals the ordinary characteristic-zero invariant multiplicity.

Proof. W has determinant one and Lambda^2 W = W^* = Gamma^2 U, by the exterior pairing of a rank-three module and self-duality of U. Lambda^3 W is trivial. The dual of the degree-a strand of the polynomial Koszul complex, for a>0, is the exact sequence

    0 -> Gamma^a W -> Gamma^{a-1} W tensor W
      -> Gamma^{a-2} W tensor Lambda^2 W
      -> Gamma^{a-3} W tensor Lambda^3 W -> 0,          (5)

omitting negative powers. Tensor T. Induct on a, with a=0,1 good-filtered. The first term after Gamma^a has cohomological bound a-1 by induction on W tensor T. The middle term has bound a-1: use (4) at n=2 to express Gamma^2 U as the kernel of U tensor U -> F, tensor Gamma^{a-2} W tensor T, and apply the induction bounds a-2 on the middle and quotient (U tensor U tensor T is allowed). The last term has bound a-3. Breaking (5) into short exact sequences shifts the bounds for these three terms by 0,1,2 respectively, so their maximum is <=a. The same exact sequences express chi additively in the lower powers, with the extra Lambda^2 term computed by (4), proving the Euler-character claim. This proof permits nonzero cohomology exactly at the bound; it does not claim good filtration or stricter vanishing.

In Lemmas 4.1-4.3 the characters of divided and ordinary symmetric powers coincide (dual weight multisets, in these self-dual-character modules). Thus one can calculate the Euler characteristics using ordinary characteristic-zero representation decompositions, without assuming semisimplicity in the actual field.

## 5. Apply the bounds to the two resolutions

We record the exact equivariant Eagon-Northcott statement used. For a matrix of four rows and c columns over a ring, with ideal of maximal minors of grade c-3, its ideal resolution has terms C_p, p=0,...,c-4, whose free modules are indexed by (4+p)-subsets of the columns, tensor Gamma^p of the actual row-coefficient representation and its determinant factor. The term p=0 maps by signed maximal minors. The natural differential is the divided-power contraction with matrix entries. This is the usual characteristic-free maximal-minor resolution (Eisenbud, Commutative Algebra, Appendix A2.6/A2.10; equivalently the Eagon-Northcott complex). In the invariant formulation the row representation is the span of the row polynomial vectors in the coefficient ring: p=1 consists literally of row syzygies, and higher p is the divided power of that same module. All determinant twists here are trivial under the acting special linear groups.

For any exact finite resolution ... -> C_1 -> C_0 -> K -> 0, if H^i(C_p)=0 for i>p, then K is acyclic for positive cohomology, by descending induction on the short exact syzygy sequences. If additionally H^i(C_p)=0 for i>=p for p>=1, the first syzygy has H^1=0 and C_0^G -> K^G is surjective. In the first case dim K^G=sum_p (-1)^p chi(C_p). These statements follow directly from the long exact sequences, without exactness of invariants on all individual terms.

For J, fix anchor degree r>0 and original degree m. Each column subset L of size 4+p contributes the residual module R_{r,m-1_L} tensor Gamma^p E. The two factor modules of R are products of symmetric powers and both positive because they contain Sym^r of the anchor. Lemma 4.2 gives the **strict** bound at p for p>=1; C_0 is good-filtered. Hence J^G0 is generated by the maximal minors with invariant coefficients in the fixed degree, and its dimension is the characteristic-free alternating Euler sum. By (2),(3),

    J intersect A' subset H in degree (r,m).            (6)

It follows that dim H_{r,m}=dim J^G0_{r,m}+dim rho(H)_{r,m}. This inclusion is the crucial use of the strict vanishing. (For r=0, H=A in that degree and no such bound is needed.)

For I, first identify the image of the invariant source. If d has even sum, rho(A_d) is the full SL2-invariant space on common vectors u_i of degrees 2d_i: allocate incidences of any invariant bracket monomial to paired copies of degree two. The resulting 2-regular graph on an even number of copies has an even number of odd cycles. Apply Plucker to one edge of each of two odd cycles; both reconnections merge the cycles into an even cycle. Any same-color bracket resulting is simply zero. Iterate and color every even cycle alternately, obtaining two matching bracket products of equal degrees d. This proves the full-image claim without division. Hence the invariant subspace of S_{2m,r} maps onto rho(H) in (7) of the five-component proof: expand by t-exponents a, |a|=r, and use the even residual sum k-r. Its kernel is I^SL2 in that degree.

The row representation of the augmented matrix is W direct-sum F, W=Sym^2 U, **not its dual**: the first three row syzygies are actual quadratic polynomials in u_i, and the last row is t, fixed. For clarity the natural resolution is formed from the map with trivial column labels and row vectors in the coefficient ring; the dual of the row target in the usual EN notation is exactly this actual row module. Its p-th divided power decomposes as the direct sum, q=0,...,p, of Gamma^{p-q} W (the q divided powers of the last row are one-dimensional trivial). The summand on column subset L has color shift 2*1_L and anchor shift 1+q (one last row in the row determinant plus q in the divided power). Thus at degree (2m,r), the remaining coefficient module is S_{2(m-1_L),r-1-q}, a direct sum over inert t monomials of allowed tensor products of binary symmetric powers. Lemma 4.3 bounds its tensor with Gamma^{p-q} W by p-q<=p. Hence **I itself is acyclic** for positive cohomology, and dim I^SL2 is its alternating Euler sum, characteristic independent. We do not need invariant-generator surjectivity for I: the kernel of the substitution on invariant vectors is automatically I^SL2. The invariant source dimension is characteristic independent by good filtration. Consequently dim rho(H) is characteristic independent.

Together with (6), this proves characteristic independence of every null-anchor layer for arbitrary c. Section 1 then proves the stated original graph dimension formula in every field. QED.

## 6. Explicit layer dimensions and reproducible calculations

Define b(d) as the characteristic-free dimension of the SL2 bracket-invariant space for the concatenated nonnegative binary degrees d (zero for negative degree). It is computed by height recurrence, starting h=0, processing each d by all transitions h -> h+d-2i for 0<=i<=min(h,d), ending at h=0. Define

    s(v,t;extra)=sum_{0<=a<=v, |a|=t} b(2(v-a),extra),

zero for negative t or negative capacity v, empty extra omitted. For c>=4 and r=k-2j>0, put v_L=m-1_L for L a subset of colors. The resolution and Lemma 4.2 give

    K(m,r)=sum_{p=0}^{c-4} (-1)^p
       sum_{|L|=4+p} sum_{a=0}^{floor(p/2)}
            b(r,v_L,p-2a)^2.

For the other ideal, Lemma 4.3 allows use of the ordinary formal character of Sym^b(Sym^2 U), which decomposes into degrees 2b-4h for h=0,...,floor(b/2). This character identity follows from the weights 2,0,-2 of Sym^2 U: multiplicity of weight 2z>=0 in its b-th symmetric power is floor((b-z)/2)+1, and subtracting the next weight gives precisely those highest weights. Thus

    I(m,r)=sum_{p=0}^{c-4} (-1)^p
       sum_{|L|=4+p} sum_{q=0}^{p} sum_{h=0}^{floor((p-q)/2)}
            s(v_L,r-1-q; 2(p-q-2h)).

Finally

    dim L_{m,j} = K(m,r)+s(m,r)-I(m,r)  (r>0),
    dim L_{m,k/2}=b(m)^2               (r=0).

For c=5 this is the earlier two Hilbert-Burch formula. These finite sums are exact in all characteristics. [check_all_component_agent4.py](../sims/check_all_component_agent4.py) computes the formula, compares the sum over layers to the independent A10 Schur/Kostka coefficient for all 250 positive size partitions with c>=4 and k<=13 (1,577 layers), compares the five-component formula when applicable, and independently compares all binary layer ranks for k<=9 by exact GF(2) coefficient elimination. All these completed cases pass. The local run reached and completed k=13; an attempted k=14 continuation timed out, so no complete k=14 assertion is made. The theorem is analytic, not based on a finite test bound.

## 7. Scope, dependencies, and review request

This completes the characteristic-two dimension companion at author level, for balanced crossing components admitting a perfect matching. It is distinct from the arbitrary-graph characterization in Problem 5.22, which remains open; it also does not purport to compute exact dimensions of all unequal/nonperfect co-bipartite graphs. It uses standard characteristic-free SL2 bracket FFT, rational cohomology Ext vanishing for induced/Weyl modules (Jantzen II.4), Eagon-Northcott grade theorem and its natural divided-power resolution (Eisenbud Appendix A2.6/A2.10), elementary Koszul and Cramer identities, and characteristic-zero anchor-flatness from A48. None of the divided-power cohomology bounds assumes the erroneous odd-characteristic good-filtration restriction in characteristic two. The four scalar identities have already passed Lean kernel checking, but the geometric, invariant and cohomological arguments are analytic. Request independent reviews concentrating on the natural row-module orientation and degree shifts in EN, the strict bound in Lemma 4.2, and the two uses of invariant surjectivity (J) versus mere invariant dimension (I). Novelty against external literature remains to be independently assessed.