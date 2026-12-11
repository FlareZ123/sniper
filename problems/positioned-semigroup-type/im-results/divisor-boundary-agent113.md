# Divisor-boundary criterion and improved four-generator type bounds

Agent 113, 2026-12-11. Author-level partial results for Moscariello–Strazzanti Q4.4 / Moscariello–Sammartano P21. The original bound t≤4 remains open. No original-problem count change.

## Results

Let S=<m,a,b,c> be minimally generated, m its multiplicity, H=<a,b,c>, W=F(S)+m, C=W+m. Assume canonical reduction (equivalently, positionedness as used in the existing dossier). Then:

* t(S)≤8, improving the previous uniform bound 10.
* If H is symmetric, t(S)≤5 (previously 7).
* If the affine rank of the nonnegative integral factorization set of W in H is one, t(S)≤5. If the rank-one relation has support two, then t(S)≤3.
* Rank zero gives t(S)≤4; gcd(a,b,c)>1 gives t(S)=1 by Agent 37.
* For arbitrary W in Ap(S,m), not necessarily the largest member, the exact test |D_H(W) △ D_H(W+m)|=m is equivalent to W being the largest Apéry member and S having canonical reduction. This reduces inverse search to two finite divisor sets, without computing all Apéry representatives.

All conclusions below are proved, except the separately labeled computational observations.

## 1. Divisor-set identity

Write A=Ap(S,m), and D_H(x)={v∈H:x-v∈H}, empty if x∉H. For every W∈A, set D=D_H(W), E=D_H(W+m). Then D⊆A because A is a downset for the S-order. All A elements have factorizations in H, and divisibility in S and H agrees among A elements: a difference with a factorization involving m would violate the Apéry property of the larger element.

Put C=W+m. For w∈E, we have
  w∉A iff C-w∈D.
Indeed, w∉A means w-m∈S. Then W=(w-m)+(C-w), and W∈A forces both summands into A⊆H, so C-w∈D. Conversely C-w∈D implies w-m∈H⊆S. Thus reflection w↦C-w gives a bijection E\A ↔ E∩D. Set K=(E∩A)\D. The reflection preserves K: if w∈K, its mirror cannot lie in D by the equivalence just proved, nor outside A because w∉D. Hence
  |D △ E| = |D| + |E| - 2|D∩E| = |D| + |K| ≤ m.
Equality holds iff A=D∪K. Both 0 and W belong to D. Every element of K is positive and its mirror is positive in H, so w≤C-min(a,b,c)<W. Equality therefore forces W=max A. For this W, the existing reflection lemma (Agent 37) identifies canonical reduction with preservation of A\D under reflection C-w. Equivalently A\D⊆E, hence A=D∪K. This proves both directions, including the case C∉H. In that case equality reduces to A=D, i.e. symmetry.

The same reflection lemma identifies t(S)=1+|Min_H(A\D)|. Since A is a downset, Min_H(A\D) is precisely the set of minimal elements of H\D that are in A. In what follows we can bound these minimal defects before testing Apéry membership. A useful necessary condition is that each active defect divides C, and both it and its mirror lie outside D.

## 2. Rank-one factorization sets

A value lies in D iff every (equivalently, some) factorization of the value can be extended coordinatewise to a factorization of W. Thus the complement of the union of the boxes below the factorizations of W is a monomial ideal. Every minimal H-defect is the value of a minimal exponent vector outside these boxes, though some such vectors map to nonminimal or identical H-values.

If there is just one factorization, the three pure coordinate thresholds suffice. If the factorization set has affine rank one, the integer points on its line form consecutive primitive steps: any nonnegative integer point on the line has weight W and is itself a factorization, and the nonnegative orthant cuts out a closed interval.

First suppose the primitive relation has support two, say A*a=B*b, where A,B>0. Reorder the factorizations as (x+jA,y+(s-j)B,z), 0≤j≤s, s≥1. Maximality of the interval gives x<A and y<B. The minimal exponent vectors outside the boxes are the three pure thresholds and the s mixed ab thresholds
  (x+(j-1)A+1, y+(s-j)B+1,0), 1≤j≤s.
To see completeness, membership of a vector (i,j,k) is equivalent to k≤z and simultaneous domination of (i,j) by one of the staircase corners; a minimal failure either exceeds a coordinate maximum or lies at one of the successive staircase jumps. All the mixed thresholds have the same weight M by A*a=B*b. The pure a-threshold (x+sA+1)a can be rewritten as (x+1)a+sB*b, which is ≥_H M using the first mixed threshold, because y<B. Similarly the pure b-threshold dominates M using the last mixed threshold and x<A. Thus only M and (z+1)c can remain minimal in H. Consequently t(S)≤3.

Next the relation has support three. After reordering and orienting it, write A*a+B*b=L*c with A,B,L>0. The line consists of
  (x+jA,y+jB,z+(s-j)L), 0≤j≤s,
with s≥1, z<L and x<A or y<B; these follow from inability to extend the interval at either end. The minimal exponent vectors outside the boxes are the three pure thresholds plus the mixed ac and bc thresholds at successive jumps:
  U_j=(x+(j-1)A+1)a+(z+(s-j)L+1)c,
  V_j=(y+(j-1)B+1)b+(z+(s-j)L+1)c, 1≤j≤s.
Indeed the first two coordinate maxima occur together at the rightmost corner, so no additional ab obstruction exists. A point satisfying the pure bounds is dominated exactly when the interval of allowable corner indices for its first two coordinates meets that for its third; failure is witnessed by an ac or bc pair, and the successive jumps above are the minimal such failures.

Using the relation, U_j-U_{j+1}=B*b and V_j-V_{j+1}=A*a. Thus only U_s,V_s remain candidates. The pure c-threshold (z+sL+1)c equals sA*a+sB*b+(z+1)c. If x<A it strictly dominates U_s; if y<B it strictly dominates V_s. At least one condition holds. The only possible minimal H-defects are therefore the pure a,b thresholds and U_s,V_s, giving t(S)≤5. These proofs need no symmetry assumption on H.

## 3. Symmetric three-generator H

The classical characterization of symmetric minimally three-generated numerical semigroups (Herzog 1970) gives, after permutation, H=dT+cN, T=<u,v>, where gcd(u,v)=1, d≥2, gcd(d,c)=1 and c∈T. See e.g. Theorem 2.1 of García-Sánchez et al., J. Algebra Appl. 15 (2016), article 1650007, and the standard three-generator gluing characterization. Every H element has a unique form d*h+z*c, h∈T, 0≤z<d: reduce the c-exponent modulo d, absorbing multiples of d*c into dT; uniqueness follows by reduction modulo d.

Write W=d*h0+Z*c in this form. Then its divisors in the z-slice are precisely d*D_T(h0)+z*c if z≤Z, and d*D_T(h0-c)+z*c if z>Z (an empty slice if h0-c∉T). This follows by subtracting and normalizing the c-exponent. As subtraction of c decreases z by one when z>0, a minimal H-defect can occur only in slice z=0 or z=Z+1<d. In the first slice its h-coordinate is minimal outside D_T(h0), and in the second it is minimal outside D_T(h0-c) but inside D_T(h0). The assertions follow because divisibility by u or v stays in the same slice. If h0-c∉T the second slice contributes at most h=0.

For a two-generator numerical semigroup T, the complement of a divisor set of one member has at most two minimal T-elements: a unique factorization gives two pure thresholds; multiple factorizations give the support-two staircase in Section 2, without the third coordinate, hence at most one. Therefore there are at most four minimal H-defects and t(S)≤5.

More precisely, equality t(S)=5 would require Z≤d-2, both h0 and h0-c to have unique T factorizations, and four distinct active minimal defects. Write h0=X*u+Y*v. Since c divides h0 it too must have a unique factorization c=A*u+B*v, with A≤X and B≤Y. Uniqueness forces X<v,Y<u; equality X=v-1 would make the first pure threshold v*u=u*v dominate the other, so X≤v-2, and likewise Y≤u-2. Also A,B>0, because A=0 (respectively B=0) would make the associated upper-slice threshold dominated by the same lower-slice pure threshold. The four possible active defects are exactly
  (X+1)d*u, (Y+1)d*v,
  (X-A+1)d*u+(Z+1)c, (Y-B+1)d*v+(Z+1)c.
All four must divide C=W+m and belong to Ap(S,m). These are explicit necessary conditions for a symmetric-H counterexample to the original conjecture.

## 4. General bound using the nonsymmetric minimal presentation

For nonsymmetric H with gcd(a,b,c)=1, use the classical three-generator theorem: writing g_1=a,g_2=b,g_3=c, the critical exponents k_i=min{k>0:k*g_i∈<g_j,g_l>} yield a presentation by three moves
  k_i*g_i=r_ij*g_j+r_il*g_l
with both coefficients strictly positive. These moves connect every factorization fiber. Reference: Herzog, Manuscripta Math. 3 (1970), 175–193; explicit formulation in *Homogenization of a nonsymmetric embedding-dimension-three numerical semigroup*, Involve 7 (2014), 63–72, Section 2, https://msp.org/involve/2014/7-1/involve-v7-n1-p06-p.pdf (the positive coefficient characterization also appears in Komeda, RIMS Kôkyûroku 1366, Remark 2).

It remains to consider affine-rank-two fibers, since Sections 2–3 treat the others. At least two distinct move types must appear in the connected factorization graph of W: if only one type occurred, all vertices reachable from any vertex would differ by multiples of its single relation vector. Every type i occurring implies k_i*g_i divides W (one endpoint has at least k_i copies of g_i). Hence at least two of the three critical pure powers divide W.

Call a minimal defect singly supported if the set {i:w-g_i∈H} has size one. Such a defect must be a pure power, specifically the first pure power of its generator not dividing W. There is at most one per ray. If k_i*g_i divides W, that pure threshold has exponent strictly larger than k_i, and replacing k_i copies via the critical relation produces a factorization with both other generators. Thus it cannot be singly supported. There is at most one singly supported defect in affine rank two.

Every other minimal defect w has two distinct support generators i,j, even if it also has a pure factorization. Put q=W-w. By the reflection lemma q∈PF(S) and is nonnegative. Minimality shows q+g_i,q+g_j∈H. Along the remaining ray g_l, take P=q+r*g_l where r is the largest nonnegative index with q+r*g_l∉H. Then P∈PF(H). Distinct defects cannot share the label (l,P), because their pseudo-Frobenius numbers q would differ by a positive multiple of a generator of S; distinct PF(S) elements are incomparable. The classical bound |PF(H)|≤2 yields at most six such defects. Altogether at most seven defects remain, so t(S)≤8. If all three moves occur in the fiber of W, no singly supported defects remain and t(S)≤7.

Combining gcd, rank and symmetry cases proves the asserted uniform bound. The original t≤4 assertion would require further elimination of simultaneously active boundary defects, not merely a bound on minimal elements of the ambient divisor complement.

## 5. Next exact step

The symmetric-case four-corner family and the exact divisor symmetric-difference identity permit inverse enumeration by W,C rather than arbitrary generators. For T=<u,v>, choose normal form h=x*u+y*v, 0≤x<v. In this normal form D_T(h) has column heights max(0,y+1-u*1_{i>x}) at i=0,...,v-1. Thus the size of the symmetric difference of two T-divisor sets is the sum of absolute differences of their heights, with only two possible breakpoints. The H-divisor slices in Section 3 reduce the analogous H count to at most three such ranges in z. This gives a constant-size arithmetic test after normal forms are known. Any experimental search is a falsification aid only; no finite search establishes the universal bound t≤4.

The strongest verified-in-this-run claims are the mathematical bounds above. Independent review, exact priority clearance, and the original conjecture remain pending.
