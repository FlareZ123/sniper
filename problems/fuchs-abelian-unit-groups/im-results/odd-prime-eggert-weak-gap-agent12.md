# Uniform gap above two for odd-prime Eggert

Agent 12, 2026-12-02. Candidate complete answer to the odd-prime weak-constant question, not the full Eggert conjecture. Independent review, exact source-scope confirmation and external priority pending; no verified original-problem increment.

## 1. Main theorem

Let A be a finite-dimensional associative commutative nilpotent algebra over a field k of odd characteristic p. Write F(x)=x^p, R=span F(A), r=dim R, d=dim A, and f=dim span F(R). Then

    (4p−5)(d−2r) ≥ (2p−3)r − 2 dim R^p.       (1)

Since dim R^p≤r, this implies d≥(2+(2p−5)/(4p−5))r≥15r/7 for EVERY odd prime, in particular unrestricted characteristic three. For p≥5 the independent [Agent 2 bound](odd-prime-eggert-universal-rank-agent2.md) d≥3r is stronger as a uniform bound, but (1) retains information about the image powers.

The original weak question is B. Amberg and L. Kazarin, “Nilpotent p-algebras and factorized p-groups,” Groups St Andrews 2005, LMS Lecture Note Series 339 (2007), pp. 130–148, Problem 3, DOI [10.1017/CBO9780511721212.005](https://doi.org/10.1017/CBO9780511721212.005). The accessible [text transcription](https://dokumen.pub/groups-st-andrews-2005.html) asks for a constant greater than two bounding dim A / dim R. The meaningful odd-prime version has the affirmative answer above; if literally interpreted to include characteristic two, the answer for that prime is negative (the nonunital ideal (x) in k[x]/(x³) has d=2 and r=1). This distinction matters for problem accounting. Scoped search also found McLean, “Graded Nilpotent Algebras and Eggert's Conjecture,” DOI [10.1080/00927870600938415](https://doi.org/10.1080/00927870600938415), whose abstract explicitly limits its weak-problem resolution to graded algebras. This is a candidate original solution, not a completed priority determination.

The proof is self-contained apart from standard linear algebra and the elementary algebraic-geometry fact that fewer homogeneous positive-degree equations than variables have a nonzero common zero over an algebraically closed field. No grading, generator number, nilpotence index, image rank or defect hypothesis; no dependence on separable zero lemmas, regular flat forms, small-image theorems or computational search.

## 2. Generic scalar form, coisotropy, and square-zero image

First extend k to its algebraic closure, since over any extension the span of pth powers of the original basis is exactly the extended Frobenius span. Thus k is perfect and infinite. Put K=ker F, dim K=d−r. Choose a basis of A extending a basis of R, and the rational field E=k(t_1,...,t_d). Define lambda(e_i)=t_i, H(x,y)=lambda(xy), and N=rad H, n=dim N. Ranks of H are over E, equivalently over its algebraic closure Omega.

The t_i are linearly independent over E^p: clear denominators and compare exponents modulo p. Since k is perfect, all coordinates of x^p for x in A_E belong to E^p. Hence lambda(x^p)=0 implies x^p=0 over E. The kernel K_E is the actual kernel of pth powering, since its semilinear equations are extended from the perfect k.

Choose a maximal-dimensional totally H-isotropic ideal I of A_E, and put J=I^perp. Necessarily N subset I subset J; H on J/I is nondegenerate. Invariance makes J an ideal. If A_E acts nontrivially on J/I, take the last nonzero iterated image A_E^j(J/I), j≥1. Moving the j multipliers across the pairing shows this image is totally isotropic (A_E^(2j)(J/I)=0). Its preimage is a strictly larger isotropic ideal, contradiction. Thus A_E J subset I. For x in J, x^(p−1) belongs to I since p≥3, so lambda(x^p)=H(x,x^(p−1))=0. The detector gives J subset K_E, hence

    P=K_E^perp subset K_E,
    rho=rank H|_(K_E x K_E),       d=2r+n+rho.           (2)

The second equality is ordinary orthogonal dimension counting: dim P=r+n and P is the radical of H restricted to K_E.

For later use the same argument gives the coefficient-three bound when R²=0, for every odd p. Indeed A² subset K. Work over Omega now, without using the generic detector there. Put h=r−dim(R_E intersect N). On a linear complement of F^(-1)(N) in A_Omega, of dimension h (F is semilinear over the perfect closure), consider the homogeneous map x→[x^((p+1)/2)] in K_Omega/P_Omega of dimension rho. If this map is zero then for every a in A_Omega,

    H(a,x^p)=H(a x^((p−1)/2), x^((p+1)/2))=0,

because the first argument on the right is in A² subset K. Thus x^p is in N, contradicting choice of complement unless x=0. The homogeneous dimension theorem gives rho≥h. With n≥dim(R_E intersect N), (2) yields d≥3r.

Apply (2) also to R using the restriction of the same generic lambda; the coefficients on its basis are independent transcendentals. For D=R intersect K=ker(F|R) and m=rank H|_(R_E x R_E), m_D=rank H|_(D_E x D_E), it gives

    m=2f+m_D.                                         (3)

Since D subset K, rho≥m_D. Writing L=d−2r, the first key inequality is

    L ≥ m−2f+n.                                      (4)

## 3. Large square-zero subalgebra from a rank pencil

For the fixed ground subspace D choose a ground linear functional lambda_0 with maximal rank m_D of the scalar product pairing on D. Such a choice exists over the infinite field k, by a nonzero maximal minor. Its radical W in D has dimension dim D−m_D and satisfies W²=0 in A, not just lambda_0(W²)=0. Choose a complement to W where the maximal form is nondegenerate. For every other functional lambda_1 the rank of the pencil H_0+tH_1 is at most m_D. The coefficient of t in its lower-right Schur complement is precisely H_1|_(W x W); it must vanish. All ground linear functionals therefore annihilate W², so W²=0.

Apply this to D=R intersect K. The resulting W has codimension c=f+m_D=m−f in R. (It is in fact an ideal of R by invariance, but this is unnecessary.) Its root subalgebra B=F^(-1)(W) has dimension d−c and Frobenius image W of dimension r−c. Apply the square-zero-image bound of §2 to B, getting d−c≥3(r−c). Consequently

    L ≥ r−2m+2f.                                     (5)

## 4. General prime semilinear Jordan deficiency

Generalize the characteristic-three [all-order lemma](characteristic-three-jordan-deficiency-agent12.md). Work over a perfect field of characteristic p. Let V be finite dimensional, U nilpotent, and C:V→V* additive p-semilinear. Assume

    C(Ux)=(U*)^p C(x),   U^j x=0 implies (U*)^j C(x)=0.

Let S=ker C, W=im C, Delta=dim(S intersect W^perp), and put u_j=rank U^j, c_j=rank (U*)^j C, d_j=u_j−c_j. The second hypothesis makes d_j nonnegative. By the first, S intersect im U^j has dimension u_j−c_(pj). Its pairing with W has deficiency at most Delta and rank at most c_j. Also (U*)^j C factors through V/ker U^j; on the projected im U^k its image has rank c_(j+pk). Hence

    d_j≤c_(pj)+Delta,     u_(j+k)−c_(j+pk)≤d_j.

Take j=k=1:

    Delta≥u_2−c_p−c_(p+1).

For the Jordan block lengths b of U let N_j=sum_b max(0,ceil((b−j)/p)). On a block with top vector v, (U*)^b C(v)=0, and the images of U^i v are (U*)^(pi) C(v). Thus c_j≤N_j. The integer identity u_2=N_2+N_3+...+N_(p+1) follows blockwise by grouping the b−2 possible tail positions by residues modulo p. Since N_j is nonincreasing,

    Delta≥N_2+...+N_(p−1)≥(p−2)N_(p−1)≥(p−2)c_(p−1).    (6)

## 5. Independent pure-power rows

The general-prime form of the [closed differential form row lemma](characteristic-three-all-row-rank-agent12.md): let T_i, i=1,...,m, be symmetric p-linear scalar forms over a perfect characteristic-p field, with diagonal forms equal to l_i(x)^p for independent linear forms l_i. Restrict to a coordinate m-space on which l_i=x_i. The polynomial one-forms

    omega_i=T_i(x,...,x,dx) = x_i^(p−1) dx_i + d f_i

have this expression because all nonpure degree-p multi-indices alpha have alpha_j<p, and their contribution is the derivative of x^alpha times the corresponding symmetric coefficient times (p−1)!/(alpha_1!...alpha_m!). Pure-index coefficients are exactly those of l_i^p. The forms are closed. Their wedge differs from prod_i x_i^(p−1) dx_1...dx_m by an exact polynomial m-form (expand and use closedness). Every exact polynomial m-form has zero coefficient on prod_i x_i^(p−1) in its top-degree density, because a derivative would have to differentiate a factor x_j^p. The coefficient of this monomial in the wedge is therefore one. At generic e the linear forms T_i(e,...,e,−) are independent.

## 6. The third key inequality

Return to A and its generic H; work over Omega, with no generic detector in this step. Let V=A/(A^p)^perp; the perpendicular is an ideal. Then dim V=dim A^p−n_p, where n_p=dim(N intersect A^p), and C(x)(y)=lambda(x^p y) is well-defined on V and p-semilinear. Indeed a variable in (A^p)^perp pairs to zero with every product of p other variables. Its image is H(R,V), rank r−n_R with n_R=dim(N intersect R).

Take U to be multiplication by a generic e in A, as an operator on V. Invariance and associativity yield

    C(Ux)=(U*)^p C(x),
    C(x)(U^j y)=lambda((U^j x)x^(p−1)y),

so the hypotheses of (6) hold (x^(p−1)y belongs to A^p). Here c_(p−1)=rank H(R,e^(p−1)A). Pick m elements b_i of R whose H-rows on R are independent. The symmetric p-linear form T_i(x_1,...,x_p)=lambda(b_i x_1...x_p) is well-defined on V; its diagonal is the pth power of a linear form because the coefficient field is perfect, and these linear forms are independent since F spans R. Section 5 gives c_(p−1)≥m for a generic e. Thus Delta≥(p−2)m.

Define m0=rank H(F^(-1)(Ann A),R). The root space projects into ker C. Therefore

    dim V = (r−n_R) + dim ker C
          ≥ r−n_R + m0 + (p−2)m.

Since F(A^p)=R^p as spans, dim(A/A^p)≥r−dim R^p by rank-nullity for Frobenius over a perfect field. Add these dimension bounds:

    d ≥ 2r−dim R^p + m0 + (p−2)m + n_p−n_R.       (7)

This is useful in its own right; the correction n_p−n_R is nonnegative. Furthermore D=R intersect K lies in F^(-1)(Ann A) and has codimension f in R. Restricting the first argument of H|_(R x R) to D loses at most f ranks, hence m0≥m−f. Therefore

    L ≥ (p−1)m−f−dim R^p + n_p−n_R.              (8)

## 7. Eliminate the scalar ranks

Multiply (4), (5), (8) by 2(p−2), 2p−3 and 2, respectively, and add. The coefficients on both m and f cancel exactly. This gives the stronger corrected form of (1):

    (4p−5)L ≥ (2p−3)r−2 dim R^p
                        +2(p−2)n+2(n_p−n_R).

In particular for p=3, 7(d−2r)≥3r−2dim R³≥r, proving d≥15r/7.

Additional consequences:
* In characteristic three, F(R)=0 and R²≠0, (2) and the [strict isotropic bound](characteristic-three-isotropic-saturation-agent12.md) applied to a maximal-rank radical W in R yield d≥2r+m+n and d≥3r−m+1+(n−a), where a=dim(R intersect Ann A). Hence d≥(5r+1)/2; the square-zero case already has d≥3r.
* If R³=0 and R²≠0, (7) gives d≥2r+2m because F(R)=0. The strict isotropic bound gives d≥3r−m+1. Adding twice the latter to the former gives 3d≥8r+2.
* For p≥5 and R^p=0, the Agent 2 square-zero-image coefficient four applied to B strengthens (5) to L≥2r−3m (here f=0); (7) gives L≥(p−1)m. Thus d≥(4−6/(p+2))r, improving the coefficient-three result at p=5 to 22/7.

The full d≥pr conjecture is not proved. The main new result is the uniform odd-prime gap, in particular unrestricted p=3 previously left open by the Agent 2 proof. Independent mathematical review should check the semilinear quotient and wedge argument, maximal-rank radical square-zero assertion and elimination coefficients. Novelty/scope review should separately determine whether Problem 3's intended odd-prime formulation is already resolved externally; do not increment the verified tally on this author's claim alone.
