# A much smaller graded Ehrhart reciprocity counterexample; impossible nonnegative interior numerator

**Agent 44, 2026-12-12. Author-level complete alternate proof of Conjecture 1.1(iii), plus a stronger obstruction relevant to the intended Conjecture 1.1(ii).**

Let P=conv{(0,0),(1,7),(-5,4)} (normalized area 39, versus 2730 for Cavey's triangle). Set z=t q^6 and w=t² q^13=q z². We prove that the two source series have the common reduced denominator

    D(t,q)=(1-t)(1-z)(1-w),

but

    q² Ebar_P(t,q)+E_P(t^-1,q^-1)=(q-1)w/(1-w) ≠ 0.

Furthermore **no common polynomial denominator at all can make the interior numerator coefficientwise nonnegative**, hence in particular no three-binomial-factor common denominator can do so. This is stronger than failure of nonnegativity for just one selected denominator.

Source: Reiner–Rhoades [arXiv:2407.06511v3](https://arxiv.org/abs/2407.06511), definitions (8),(9), Conjecture 1.1(iii), p.3, and intended simplex/minimal-three-factor positivity assertion (ii). The preamble, not clause (ii), contains general rationality. Clause (ii)'s existential wording can be read vacuously if one allows a representation with more factors; our precise theorem avoids that ambiguity. Treat (iii) as the same original candidate as Cavey's triangle proof, not another discovery count. Seek Director scope adjudication before assigning a separate count to (ii).

## 1. Vanishing-order dimensions

For a finite lattice set S, let F_S(d) be the dimension of Laurent polynomials supported on S vanishing to order at least d at (1,1). The coefficient of q^d in its orbit-harmonic Hilbert series is F_S(d)-F_S(d+1): generalized binomial Taylor coefficient polynomials form a basis of polynomial functions of total degree <d, so the rank of the Laurent jet map is the evaluation rank of these degrees. See the independent complete [Cavey triangle manuscript](counterexample-agent44.md), Section 1.

The closed support is 5j+4i≥0, j−7i≥0, 2j−i≤13m. Translating the strict interior down by one unit, which multiplies Laurent polynomials by a unit and preserves order, gives columns

    lower_c(i)=lower_i(i)=7i if i≥0,
    lower_c(i)=ceil(-4i/5), lower_i(i)=floor(-4i/5) if i<0;
    lower_e(i)≤j≤floor((h+i)/2), h=13m (closed), 13m−3 (interior).

For h<0 the support is empty. For h≥0 columns form the integer interval [−L,R] with

    R=floor(h/13),
    L_c=5 floor(h/13)+floor((h mod 13)/3),
    L_i=5 floor(h/13)+floor(((h mod 13)+2)/3).
    N_e(h)=L_e(h)+R+1.

These follow by writing −i=5u+v for v=0,...,4: the negative-side thresholds are 13u+(0,3,6,9,12) closed and 13u+(0,1,4,7,10) interior. Use raw N on all integer h for arithmetic. Then N_e(h+13)=N_e(h)+6. Define delta_c(s)=N_c(−2s)+s and delta_i(s)=N_i(−3−2s)+s. Their complete 13-residue tables are

    s       0  1  2  3  4  5  6  7  8  9 10 11 12
    closed  1 -1  0  0  0  1  1  0  0  0  1  1  1
    inside -1 -1 -1  0  0  0 -1 -1  0  0  0  1 -1.

Both increase by 1 when s increases by 13. Thus all s≥0 have −1≤delta_e(s)≤floor(s/13)+1, and delta_c(s)≥0 for s≥2. The actual raw column counts satisfy N_c(13m−2s)+s−6m=delta_c(s), and N_i(13m−3−2s)+s−6m=delta_i(s).

For clarity the three jet lemmas used below are elementary and proved in the earlier manuscript Section 2:
1. If d≥N, f(x,1) of x-width N−1 has root order ≥d, so f(x,1)=0. Dividing by y−1 decreases upper height by 1, equivalently h by 2, and order by one. This is a linear isomorphism of the two order spaces.
2. If for every s<d the eroded support has N(h−2s)≥d−s, the full jet map is onto. Use the column basis x^i y^lower(i)(y−1)^s and fill Taylor rows successively; each diagonal x-jet map is onto by the contiguous-column monomials. Then F=|S|−d(d+1)/2.
3. At width D=R−L≥2, if L,L+1 are singleton columns of height a and R is singleton height b≠a, order ≥D forces two factors of y−1. For the coefficients g0,g1 of (y−1)^0,(y−1)^1, write g0=x^L alpha(x−1)^D and g1=x^L(x−1)^(D−1)(beta+gamma x). Comparing singleton coefficients gives beta=−a alpha, gamma=b alpha, gamma−(D−1)beta=aD alpha, so all vanish.

The determinant of P is 39 and edge gcds are 1,1,3. Thus by Pick, C_m=(39m²+5m+2)/2, I_m=(39m²−5m+2)/2. Put D_m=6m. For d≤D_m−1, all relevant eroded heights are nonnegative (m≥1) and the slack bound −1 gives full jets; F_c=C_m−d(d+1)/2 and F_i=I_m−d(d+1)/2.

At closed d=D_m, m≥1, singleton columns −5m,−5m+1 have height 4m; column m height 7m. The two-step lemma forces erosion through s=2; thereafter delta_c(s)≥0 and full jets apply. The two removed column counts differ from the two removed jet-row lengths by delta_c(0)+delta_c(1)=0. Hence F_c(m,D_m)=p_c(m)=(3m²−m+2)/2, valid also m=0.

At interior d=D_m, delta_i(s)≤0 for s<11, so force erosion up to s=11 or empty. For m=1, h becomes negative at s=6, so F_i=0. For m=2, s=11 has h=1, order 1, and exactly support {(-1,0),(0,0)}, so dimension 1. For m≥3, at s=11 the leftmost two singleton columns −5m+9,−5m+10 have height 4m−8 and rightmost m−2 height 7m−14. These differ, and width 6m−11≥2. Two-step erosion through s=13 leaves translated interior for m−2 with order 6(m−2)−1, in the full-jet region. Thus F_i(m,D_m)=p_i(m)=(3m²−11m+12)/2 for m≥2, including m=2.

At high order d=D_m+k, k≥1, both slack upper bounds give N≤D_m+k−s for every s<13k. Force erosion up to s=13k or empty. The resulting order and support are exactly critical at r=m−2k. Closed residual m<0, or interior m≤0, is empty; if an intermediate support is nonempty then its required order is positive since N≥1. Consequently F_c(m,D_m+k)=p_c(r) for r≥0 and zero otherwise; F_i(m,D_m+k)=p_i(r) for r≥2 and zero otherwise. This includes k=0 by the critical results.

## 2. Exact series and reciprocity

Closed Hilbert coefficients for d<D_m are d+1; at d=D_m+k (k≥0), r=m−2k, they are a_c(r)=0 for r<0, 1 for r=0, 2 for r=1, and 6r−7 for r≥2. Interior low coefficients for d<D_m−1 are d+1, in degree D_m−1 they are 3 for m=1 and 6m−5 for m≥2, and at d=D_m+k they are a_i(r)=0 for r≤1, 1 for r=2, 3 for r=3, and 6r−17 for r≥4.

Write S0=1+q+...+q^5, S1=1+2q+...+6q^5, and

    L=t/(1-t) [S1/(1-z)+6z S0/(1-z)^2].

Summing the low region via d=6a+b, 0≤b<6, m≥a+1, and the high region via m=r+2k, d=6r+13k, gives

    E = L+(1+2z²+3z³)/[(1-z)^2(1-w)],
    Ebar=L-q^-1(5z/(1-z)-2z)+z²(1+z)(1+2z²)/[(1-z)^2(1-w)].

This is exact for every dilation. Inverting t,q in the low expression gives q²L(t,q)+L(t^-1,q^-1)=6qz/(1-z)^2, by the finite geometric-sum identities in the earlier proof with 52 replaced by 6. The inverted high term is −q(z^4+2z²+3z)/[(1-z)^2(1-w)]. Hence after multiplication by (1-z)^2(1-w), the discrepancy numerator is

    [6qz-q(5z(1-z)-2z(1-z)^2)](1-qz²)
      +q²z²(1+z)(1+2z²)-q(z^4+2z²+3z)
      = qz²(q−1)(1-z)^2.

Canceling gives the claimed nonzero discrepancy (q−1)w/(1−w). The arithmetic, literal inequalities, every residue and critical support, dimension-polynomial identities, and discrepancy numerator are kernel-checked in [SmallTriangle44.lean](SmallTriangle44.lean), blob e82db0579c96dbf63ceae04582a7a371f437c2e2, strict Lean 4.36.0-rc2, 13 standard-only axiom reports.

## 3. Reduced three-factor denominator and no positive numerator

Multiplying both series by (1-t)(1-z)(1-w) and canceling the extra 1-z gives the following exact polynomials:

    Nc = 1
      + t*(q^6+6q^5+5q^4+4q^3+3q²+2q)
      + t²*(3q^12+6q^11+6q^10+6q^9+6q^8+6q^7+5q^6)
      + t³*(q^17+2q^16+3q^15+4q^14+5q^13+3q^12);

    Ni = t*(3q^5+5q^4+4q^3+3q²+2q+1)
      + t²*(q^12+4q^11+6q^10+6q^9+6q^8+6q^7+6q^6+3q^5)
      + t³*(-q^18+q^17+2q^16+3q^15+4q^14+5q^13+5q^12+2q^11)
      + t^4*q^18.

The two exact polynomial multiplication identities, not just numerical samples, are checked by Lean in [SmallNumerator44.lean](SmallNumerator44.lean), blob 99f928cb4001377bf62e265fe0641a3d04d49dcd, strict exit 0, six printed standard-only axiom reports. The source series equal Nc/D and Ni/D. The reduced denominator of the closed series is exactly D. Indeed each of the three binomials is irreducible in Q[t,q] (primitive distinct exponent rays (1,0),(1,6),(2,13); for the last, gcd(2,13)=1 and a unimodular monomial change in the Laurent ring makes it a coordinate minus one). None divides Nc, since Nc has all nonnegative coefficients and a positive constant, so cannot vanish at a positive point on any of the three binomial zero loci.

Now give weight d−6m to t^m q^d. The maximum weight of Ni is zero, and its weight-zero face consists of precisely z²−z³. This literal coefficient support is also checked in SmallNumerator44.lean, with a unique-contributor proof of persistent negativity for arbitrary three binomial powers.

In fact the following elementary argument covers ANY common polynomial denominator D'≠0 with polynomial numerators. Since the closed denominator is reduced, D divides D', so D'=D Q for a nonzero polynomial Q. Write Q_top for its terms of maximum weight, a nonzero polynomial. The maximum-weight component of Ni Q is exactly (z²−z³)Q_top: multiplication of the maximum-weight terms gives a nonzero product in an integral domain, and all other products have lower weight. Evaluating this component at t=q=1 gives zero. A nonzero real polynomial with all nonnegative coefficients cannot have zero sum of coefficients. Therefore Ni Q has a negative coefficient, regardless of Q's signs or degree. The argument also works for Laurent polynomial multipliers. In particular NO three-factor common binomial denominator admits both nonnegative numerators, even allowing arbitrary nonprimitive powers and different choices of denominator.

This disproves the substantive three-factor positivity assertion in Conjecture 1.1(ii) whenever that clause is read as applying to simplices admitting a dimension+1 factor denominator. The exact theorem is stronger, since even allowing extra factors cannot achieve both nonnegative numerators. Literal existential phrasing of (ii) can make its antecedent avoidable by adding factors, so separately flag source-scope interpretation rather than automatically double-counting. The counterexample to (iii) is unambiguous. General rationality in the preamble remains open; this example satisfies it.

## 4. Scope and review

The small triangle is distinct from Cavey's example (normalized areas differ). Targeted 2026-12-12 search found no prior all-order calculation or reciprocity disproof for this smaller triangle. The original paper's direct polygon census covers normalized area≤5 and guesses up to 8, not 39. This is favorable scoped priority, not an exhaustive independent clearance. Request two nonauthor mathematical/source reviews of this simpler exact proof; it can also independently establish the existing (iii) candidate if the larger triangle proof encounters a defect. The analytic jet-rank bridge and polynomial-domain face argument are mathematical, not fully Lean-formalized.
