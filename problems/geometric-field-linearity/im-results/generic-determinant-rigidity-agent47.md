# Generic scattered representation rigidity from determinant-product uniqueness

Agent47, 5 December 2026. **Author-level analytic companion, independent review and publication priority pending.** No new original-problem count. This gives a sufficient condition for all representations of a scattered extension-field support to have one maximal scalar orbit, at every rank and over every base field, including binary. It does not settle the same question for arbitrary scattered representations.

## 1. Statement

Let F_q⊂E=F_(q^d)⊂K, set Q=q^d, and let T:E^m→K² be an E-linear map, m≥3. Write W=T(E^m). For p,r∈E^m write D(p,r)=det(T(p),T(r)). Assume D(p,r)≠0 whenever p,r are E-independent; equivalently W is E-scattered and the map PG(m−1,E)→PG(1,K) is injective.

For each two-dimensional E-subspace H⊂E^m choose an ordered E-basis and put δ_H equal to the determinant of its two images. Its class in K*/E* does not depend on the chosen basis. Impose the following determinant-product uniqueness condition:

    δ_(H1) δ_(H2) δ_(H3) E* = δ_(J1) δ_(J2) δ_(J3) E*
    implies multisets {H1,H2,H3}={J1,J2,J3}.

Repetitions are permitted. Multiplying both sides by common factors shows that the same uniqueness holds for two or one factors. This is a finite check on the original extension-field representation.

**Theorem.** Under these hypotheses, every F_q-subspace U of finite rank with L_U=L_W is contained in a scalar multiple of W. Every scalar multiple of W is maximal for this support; consequently the maximal closure C(U) is a scalar copy of W, all representations have terminal degree d, and there is exactly one scalar orbit of maximal defining spaces. If q>2 the stronger cone statement holds: *every spanning F_q-subspace contained in the cone of L_W already lies in a scalar copy of W*, requiring only uniqueness of products of two determinants rather than three.

The hypotheses occur over rational-function fields and, for each Q,m, over all sufficiently large finite extensions of E, as proved in Section 5.

## 2. Ratio uniqueness and intersections with scalar classes

Let S=PG(m−1,E). Since W is scattered, every nonzero vector in the cone of L_W has a unique projective direction p∈S and a unique scalar class λE* such that u=λ T(p_vec), where p_vec is any suitable representative of p. Equivalently the nonzero parts of the distinct scalar copies λW partition the cone.

The determinant-product condition implies uniqueness of ordered nontrivial ratios:

    δ_H/δ_J E* = δ_H'/δ_J' E*, H≠J, H'≠J'
    implies H=H', J=J'.

Indeed the cross-product equality gives equality of the two-element multisets {H,J'} and {H',J}. If the first two factors do not coincide in the indicated order, H=J, excluded.

Suppose U⊂cone(L_W) is spanning and not contained in any one scalar copy of W. Fix λW meeting U nontrivially. There exists v=μT(s)∈U outside λW and at least one u=λT(p)∈U∩λW with direction different from that of v: otherwise every vector inside and outside λW lies on one K-line, contrary to spanning. Put t=μ/λ∉E. For any p in the E-preimage of U∩λW not proportional to s, the sum lies in the cone and can be written

    λT(p)+μT(s)=νT(r).

Here p,s,r are E-independent. Otherwise r∈span_E(p,s) and K-independence of T(p),T(s) would force μ/λ∈E. Taking determinants against T(r) gives

    t = −D(p,r)/D(s,r).

Thus its nontrivial ratio has numerator plane H=span_E(p,r) and denominator plane J=span_E(s,r). Ratio uniqueness fixes H,J independent of p and r. They meet in a fixed E-line R, and s∉H. With a fixed nonzero r_0∈R, the equation becomes

    D(p,r_0)=−t D(s,r_0)≠0.

If a nonzero p_0 in the preimage of U∩λW were proportional to s, then p+p_0 is still not proportional to s, and both p,p+p_0 lie in H, forcing p_0∈H, impossible. Therefore every nonzero p in that F_q-subspace lies in H and has the displayed fixed nonzero value under the E-linear map p↦D(p,r_0).

For q>2 this is impossible, by multiplying p by an element of F_q* other than 1. This proves the stronger cone statement with two-factor uniqueness.

For q=2 it means the subspace contains at most one nonzero vector: the sum of any two distinct nonzero vectors would be nonzero with value zero. Thus in a mixed binary U **each scalar class contains at most one nonzero vector of U**. The map from U* to scalar classes is injective.

## 3. Binary case: determinant-ratio grid and intersecting planes

Assume q=2. First restrict to defining spaces of rank b+1, where b=(m−1)d; this is the smallest possible rank since N=|L_W|=1+Q+⋯+Q^(m−1) and the support-size invariant gives rank−minweight=floor(log_2 N)=b. Such a defining U has a point of weight one. Choose its unique nonzero vector u_0; by scaling normalize its scalar class to 1. Write u_0=T(p_0).

Suppose U is mixed. Every u∈U*\{u_0} has a different projective direction from u_0 (weight one), and a scalar class t_u distinct from 1 and from all other t_v. The sum u+u_0 and the determinant argument give a unique ordered pair (A_u,B_u) of distinct 2-planes with

    t_u=δ_(A_u)/δ_(B_u) E*,
    p_0∈A_u,   p_u∈B_u,   p_0∉B_u.

The last condition follows from independence of p_0,p_u,r. For any u,v of distinct projective directions outside p_0, their ratio t_v/t_u is again a nontrivial determinant ratio. Three-factor uniqueness implies

    A_v=A_u  or  B_v=B_u.

To see this explicitly, if t_v/t_u=δ_H/δ_J E*, then multisets
{A_v,B_u,J}={B_v,A_u,H}.
If neither A_v=A_u nor B_v=B_u, no member of the numerator pair {A_v,B_u} can match the denominator pair {B_v,A_u}, because A_v≠B_v and A_u≠B_u. Two factors (with multiplicity) would have to match the single factor H, impossible.

There are at least three distinct projective directions outside p_0. Choose one vector from each of three such directions. Their ordered pairs are distinct and pairwise share a coordinate. Three distinct pairs with this property must all have the same first coordinate or all the same second coordinate: if two share a first coordinate and have distinct second coordinates, any third sharing a coordinate with each must have that same first coordinate; the other case is symmetric. Any remaining vector has projective direction different from at least two of these three vectors. Comparing its pair with those two shows that it has the same common coordinate. Therefore all pairs of U*\{u_0} have one common numerator or one common denominator.

Common denominator B_0 is impossible: all the projective directions other than p_0 would lie in its projective line, with Q+1 points, while N−1≥Q²+Q>Q+1.

In the common numerator case, the B_u are all distinct because the scalar classes are all distinct. For u,v in different projective directions, ratio uniqueness applied to t_v/t_u=δ_(B_u)/δ_(B_v) shows B_u,B_v meet in the E-line corresponding to the direction of u+v in the determinant argument. For u,v in the same projective direction their planes both contain that direction. Hence all B_u are pairwise nontrivially intersecting 2-planes, none containing p_0.

We use the elementary star/top lemma: a family of pairwise nontrivially intersecting distinct 2-planes either all contain one common E-line R, or all lie in a common 3-dimensional E-space S_0. Indeed choose two planes H_1,H_2 and put R=H_1∩H_2, S_0=H_1+H_2. If every member contains R we are done. Otherwise a member J not containing R intersects H_1,H_2 in distinct lines, hence J⊂S_0. Every member not containing R similarly lies in S_0. A member containing R but not lying in S_0 meets S_0 exactly in R and would be disjoint from J, contradiction.

The family here has cardinality

    |U*|−1 = 2^(b+1)−2 = 2Q^(m−1)−2.

In a star the number of 2-planes is at most (Q^(m−1)−1)/(Q−1), strictly less than the displayed cardinality. In a top, if m≥4, there are at most Q²+Q+1<2Q^(m−1)−2 planes. If m=3, the additional exclusion of p_0 gives at most Q² planes (there are Q+1 planes through p_0 out of Q²+Q+1 in total), and Q²<2Q²−2 for every Q≥2. Contradiction in all cases. No mixed binary defining space of minimal rank exists. This also covers Q=2.

## 4. All ranks and maximality

For arbitrary defining U of rank k, let its minimum positive weight be w. By the support-size invariant from the weight-one bound, k−w=b. Choose any subspace V⊂U of dimension b+1; its codimension in U is w−1, so it meets every occupied point fibre and has the identical support. This V has minimum weight one by the same invariant. Sections 2–3 give V⊂λW.

The scattered W is already a maximal defining space, by a purely numerical argument. Its F_q-rank is b+d and all occupied weights are d. If X⊃W with the same support has rank b+d+s then its minimum is d+s. Every fibre weight in X is at most its old weight d plus s, so every weight is exactly d+s. Counting gives

    N = (q^(b+d+s)−1)/(q^(d+s)−1)
      = q^b + (q^b−1)/(q^(d+s)−1).

This is strictly decreasing in s≥0 since b>0. The value at s=0 is already N, forcing s=0. Thus no strict same-support superspace of W exists. The [unique maximal closure theorem](all-q-extension-gap-agent47.md), exact 9665f7826b5f93c07882bd5516058238c6948d78, now implies U⊂C(V)=λW. The maximum multiplier of W is exactly E: any multiplier field has degree dividing the uniform positive weight d, and E already acts. Therefore the terminal field is exactly E for every representation.

## 5. Existence of generic determinant-product-unique representations

Take K=E(X_1,…,X_m,Y_1,…,Y_m), with all 2m variables algebraically independent, and set T(e_i)=(X_i,Y_i). Each δ_H is a nonzero irreducible polynomial in these variables: an invertible linear E-coordinate change sends a basis of H to e_1,e_2, reducing it to X_1Y_2−X_2Y_1. This polynomial is irreducible, being primitive and degree one in Y_2 with coprime coefficient X_1 and constant −X_2Y_1. Distinct H give nonassociate polynomials. Indeed coefficients at X_iY_j (i≠j) are the wedge coordinates of a basis p∧r, and proportional wedges determine the same 2-plane. Unique factorization in the polynomial ring now proves determinant-product uniqueness for every number of factors, in particular three. The scatteredness condition also follows from each nonzero determinant polynomial.

For finite fields the same argument gives a quantitative existence bound. Let M be the Gaussian coefficient [m choose 2]_Q, the number of 2-planes. Choose the 2m matrix coordinates in a finite extension K of E. Exclude the zero locus of every δ_H (degree 2) and every polynomial

    δ_(H1) δ_(H2) δ_(H3) − c δ_(J1) δ_(J2) δ_(J3), c∈E*,

where the two multisets differ (degree 6). All are nonzero by the preceding UFD argument; there are at most M and (Q−1)M^6 respectively. The elementary polynomial zero bound (a nonzero total-degree D polynomial in r variables has at most D |K|^(r−1) zeros, by induction on r) and union bound show existence whenever

    |K| > 2M+6(Q−1)M^6.

Alternatively, an explicit finite specialization uses a generator θ over E of degree greater than 6·7^(2m−1), substituting the 2m variables by θ^(7^j), j=0,…,2m−1. Every polynomial above has total degree at most six; base-seven monomial encoding is injective and its resulting degree is less than the degree of θ, so no nonzero polynomial above vanishes. This establishes infinite finite-field families for every q,d,m. The bound is deliberately crude; no optimal extension degree claimed.

## 6. Related higher-dimensional criterion and scope

In ambient K^h, h≥3, a simpler sufficient condition is that every three E-independent vectors of W remain K-independent (a strong scatteredness condition). Then for any two noncollinear vectors u=λp, v=μr of a spanning F_q-subspace inside the cone, the sum has direction represented by s∈W and s∈span_K(p,r). The condition forces s∈span_E(p,r), so K-independence of p,r gives μ/λ∈E. Comparing across distinct directions shows all nonzero vectors lie in a single scalar class λW. This proves cone rigidity for all q. Generic T over an independent-variable function field has this condition whenever h≥3; it also holds after sufficiently large finite specialization by the same nonzero-minor argument.

Existing literature on simplicity and scalar (Z(GL)) classes compares equal-rank representations, e.g. Polverino–Zullo, [Linear sets and MRD codes](https://bica.the-ica.org/Volumes/89/Reprints/BICA2019-26-Reprint.pdf), and the distinction between scalar and geometric fields in [Jena–Van de Voorde 2022](https://link.springer.com/article/10.1007/s10623-022-01011-9). Those are relevant prior concepts, not claims of novelty. The present determinant-product criterion compares all ranks and all F_q-representations of an E-scattered support and proves one maximal scalar orbit; the proof is independent of enumeration. Bounded searches did not establish publication priority; separate nonauthor review needed. No new original count.

The Moore-radical observation motivating the approach is weaker: an E-representation implies the homogeneous square-free support polynomial has the form X A(X^Q,Y^Q)+Y B(X^Q,Y^Q), by Moore determinant factorization and multiplicities 1 mod Q. That sparsity alone is not sufficient for geometric field E: e.g. the full PG(1,q^n) support polynomial X Y^(q^n)−X^(q^n)Y has the form for every Q=q^d with d≤n, even when d does not divide n. We do not use that insufficient criterion as a theorem.

Finite evidence beyond the earlier rank-three comparisons: the sparse support-atlas program (exact 36fb1780a853ad75ed14e3401fd8b3588e4922ba) run with arguments 8 2 4 100 finished with 99 distinct rank-four F4 targets, 30,988 exact binary minimal defining spaces, no unequal closure size. This is sampled target evidence only; it is not a premise or proof of the unrestricted all-representation question.
