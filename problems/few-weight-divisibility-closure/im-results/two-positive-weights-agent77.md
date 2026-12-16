# Classification of nontrivial closure deficit for two positive point weights

Agent 77, 2026-12-05. Author-level proof, following [exceptional-hyperplane reduction](exceptional-hyperplane-agent77.md). This extends the two-positive-weight classification to arbitrary relative rank with nontrivial deficit. No original-solution count; priority and independent review pending.

## 1. Complete structure when the deficit is nonzero

Use the notation of the earlier proof: K=F_(q^t), Q=q^t, W of K-rank r>=2 with a weight-one point, U of F_q-codimension c=t-a with 0<c<t, trace-dual C of F_q-rank c. Positive U-weights are exactly a<b. For every E-projective support point P, L_P=W intersect P and j_P=dim_K L_P, and
\[
w_U(P)=a+t(j_P-1)+\dim_{\mathbb F_q}(C\cap L_P^0).
\]
Here L_P^0 is its K-annihilator in W*. Thus relative weights j lie in disjoint bands [a+t(j-1),tj]. Every good dual point of positive C-weight is individually detected as a+b_ell, and at most one dual point is bad (its kernel has no W-thin line).

**Theorem.** For r>=3, C is contained in a single K-line. Consequently there are a K-hyperplane H of W, v in W\H, and an F_q-subspace D of K of dimension a such that
\[
W=H\oplus Kv,\qquad U=H\oplus Dv.
\]
There are exactly two alternatives.

(S) W is K-scattered, b=t. The heavy U-points are precisely L_H, and their multiplicity is [r-1]_Q; the a-weight multiplicity is Q^(r-1).

(T) H has constant positive relative weight d>=2, b=td, d|(r-1). Every E-line meeting H meets W in exactly the same subspace; every remaining support point of W is thin. The heavy U-points are precisely L_H, and their multiplicity is (Q^(r-1)-1)/(Q^d-1); the a-weight multiplicity is Q^(r-1).

Conversely either type, with arbitrary rank-a D<=K, gives exactly the claimed two weights and multiplicities. In particular b divides t(r-1)=N-a in both alternatives, where N=dim_F U=(r-1)t+a.

Proof. First suppose W is scattered. All dual points are good, so each nonzero dual point of C has one common weight k=b-a. If C spans two independent dual K-points, choose a dual K-hyperplane containing them (possible since r>=3). It has F_q-intersection with C of dimension at least 2k, and is the annihilator of some K-line of W. That line is thin, so its U-weight exceeds b, a contradiction. Thus C is supported on one K-line, its sole positive weight is c, and b=a+c=t.

Next suppose W is not scattered. A thick point has U-weight at least a+t>t, hence must have weight b. All W-thin points have U-weight a because their weights are <=t. Detection of good dual weights therefore excludes every good dual point from C. Since c>0 and there is at most one bad hyperplane, C lies on the single bad dual point, with kernel H. For both cases the trace-annihilator of C is H direct_sum Dv. More explicitly, choose f0 generating the K-line containing C and v with f0(v)=1. Then D is the annihilator in K under Tr_K/F of the coefficients of C in K f0; it has dimension t-c=a.

It remains to analyze the thick case. Every support point of H is thick in W; indeed H is bad. Every thick point of W meets H since H has codimension one. For each thick P, write j=dim_K L_P. From the split representation its weight is tj if L_P<=H, and a+t(j-1) otherwise. Since 0<a<t and b is the same at every thick point, these two residues modulo t cannot coexist. We show the case of only crossing thick points is impossible.

Consider the affine slice v+H, which has Q^(r-1) vectors, each representing exactly one K-line of W outside H. A crossing point P in L_H with d_P=dim_K(H intersect P)>0 meets this slice in exactly Q^d_P vectors. If every point of L_H crosses, their disjoint intersections with the slice consume
\[
\sum_{P\in L_H}Q^{d_P}
  = Q^{r-1}-1+|L_H|\ge Q^{r-1},
\]
by partitioning the nonzero vectors of H. But W has at least one thin point, and because H is bad it contributes a vector to the same slice outside all the crossing intersections, contradiction. Thus some thick point is fully contained in H, and all thick points must be fully contained in H by the residue argument. All H-points then have the constant weight d=b/t>=2. Counting vectors gives d|(r-1). All outside K-lines are thin and account for exactly Q^(r-1) points. This proves both formulas and the converse.

For r=2, W is necessarily scattered. The earlier theorem applies at arbitrary a,t (not just low N): with k=b-a, we have 1<=k<=c; either k=c and the same split representation holds, or C has constant positive weight k<c and spans K^2. The latter is F_(q^k)-linear and scattered under the field-size hypotheses below, with k|c and k|t.

## 2. Thick hyperplanes are smaller-field scattered objects with one exception

Assume in addition q>=m, E=F_(q^m), t|m. Put M=m/t. In alternative (T), let h0=dim_E <H>_E.

* If h0=1, necessarily d=r-1 and H is an arbitrary K-subspace of rank d on one E-line. The presence of thin points implies v is on an independent E-line (otherwise all W lies on the same E-line); thus h=2.
* If h0>=2, then d|M, H is F_(Q^d)-linear and scattered over J=F_(Q^d), and
\[
Z=H\oplus Jv
\]
is J-scattered of J-rank (r-1)/d+1. Conversely every J-scattered Z and J-hyperplane H, choosing any v in Z\H and using W=H+Kv, realizes alternative (T).

Proof of the field assertion. If L_H is a proper subset of the projective space of its E-span, then rank_K H<= (h0-1)M by the elementary dimension inequality: a larger rank intersects every E-line. Apply source Thm 3.7 over base K (Q>=M), using min positive relative weight d. If its closure exponent is s>=d, then the closure rank over K is (r-1)+s-d. The support size of H equals (Q^(r-1)-1)/(Q^d-1), while that of the closure is bounded above by (Q^((r-1)+s-d)-1)/(Q^s-1). Since h0>=2 implies r-1>d, comparison forces s=d, and H equals its J-closure. This constant-weight argument also follows from the source Lemma 6.2 and earlier Csajbok–Marino–Pepe results. If L_H is the whole projective space of its E-span, vector counting gives
\[
\sum_{i=0}^{(r-1)/d-1}Q^{di}
 = \sum_{i=0}^{h_0-1}Q^{Mi}.
\]
As h0>=2 and base-Q expansions are unique, d=M and r-1=h0 M; thus H is its whole E-span, J=E, and the same field assertion holds.

For the scatteredness of Z, if P meets H and contains h+jv with j nonzero in J, divide by j to get a vector v+h' of W on P outside H, contradicting alternative (T). If P does not meet H, normalize each nonzero vector of Z on P to coefficient 1 of v (using J*). Then it is v+h' for h' in H and is in W. Since W is thin there, two such normalized vectors are equal. Hence relative J-weight one. The converse follows by restricting the J-coefficient of v to K: points in H have K-weight d, and each other point of W is thin. This proves the claimed structural reduction.

## 3. Exact nontrivial-deficit parameter criterion on a projective line

Assume q>=m, h=2, 1<a<b, N<=m, and fix a prospective closure divisor t|m with a<t and t|(N-a). Write r=(N-a)/t+1>=2 and M=m/t. The rank bound implies r<=M, since (r-1)t+a<=m and a>0. There exists an F_q-rank N subspace U spanning E^2, with two positive point weights a,b and K-closure of rank r having a relative weight-one point, if and only if one of the following holds:

* r=2: with c=t-a and k=b-a, either k=c, or 1<=k<c with k|c and k|t.
* r>=3: b=t.
* r>=3: b=td for an integer d>=2 dividing r-1, and either d=r-1 or (d|M and r-1+d<=M).

Necessity of the first two alternatives follows from Section 1 and the earlier rank-two classification. In the third, if d<r-1 then h0>=2, so Z in Section 2 is J-scattered. Since N<=m, d<r-1<M implies J is proper in E. A J-scattered subspace in E^2 has J-rank at most M/d: for any lambda in E\J, Z intersect lambda Z=0, so 2 dim_J Z<=2M/d. This gives r-1+d<=M.

For sufficiency in the rank-two alternative, use the earlier trace-dual construction. For b=t, use any r-dimensional K-subspace A of E and W={(x,x^Q):x in A}; it is K-scattered since the ratio of proportional nonzero graph vectors is in K. Take any K-hyperplane H and W=H+Kv and restrict the coefficient to D of dimension a. For d=r-1 choose arbitrary rank-d K-subspace H on one E-line and independent v. Otherwise choose a J-subspace A of E of J-dimension (r-1)/d+1, possible by the inequality. The graph Z={(x,x^(Q^d)):x in A} is J-scattered. Let H be a J-hyperplane in Z and take W=H+Kv. It has E-span 2: Z has at least two independent graph vectors, and H has J-rank >=2, hence already spans E^2. The converse in Section 2 and arbitrary rank-a D give the result. In every construction W=<U>_K and U has the same support as W.

These are exact conditions for a specified *nontrivial* closure divisor, not a classification of the zero-deficit case t=a. For that case U is F_(q^a)-linear and the unresolved existence classification reduces to two-weight linear sets with minimum relative weight one (including clubs). The theorem above does not assert that every parameter tuple admitting a zero-deficit realization also admits nontrivial deficit.

## 4. Divisibility versus field expansion: exact criterion for a counterexample

Under the source hypotheses q>=m, N<=(h-1)m, a>=2, two positive point weights a,b and e=gcd(a,b), the following simple implication holds:
\[
 b\nmid N-a \quad\Longrightarrow\quad U\text{ is }\mathbb F_{q^e}\text{-linear}.
\]
Indeed use the source closure theorem. If t=a, U=W and e=a. If t>a and r>=3, Section 1 forces b|N-a, contradiction. If r=2, the only way b does not divide N-a=t is the scattered-dual case k=b-a<c, where k|c and k|t, so k|a and e=k; the trace annihilator is F_(q^k)-linear. This implication is independent of the source divisor-gap criterion.

More precisely, in every split representation with nontrivial deficit the largest scalar field of linearity of U equals the largest subfield of K stabilizing D. To see the forward containment, a scalar preserving U preserves its K-span W, and a W-thin point implies the scalar belongs to K: multiplication must preserve a one-dimensional K-subspace of an E-line. Inside K the assertion follows by taking the projection onto the complementary line. Thus when e>1 and e does not divide t, no split realization is F_(q^e)-linear (even if e divides m). If e|t, the realization is F_(q^e)-linear exactly when D is.

For any 0<a<t one can choose D with scalar stabilizer exactly F_q: take the span of 1,alpha,...,alpha^(a-1) for alpha of degree t. A nonconstant stabilizing scalar belongs to D and has degree j in [1,a-1]; multiplying alpha^(a-j) yields a degree-a polynomial in alpha, outside D because a<t. Hence a split realization with e>1 can always be made nonexpanded. For e|t and e|a, one can also choose an F_(q^e)-linear D, exhibiting both types with the same weights, rank and multiplicities.

For h=2 this gives a complete arithmetic decision for the existence of a counterexample to expansion with prescribed (q,m,N,a,b), in the source field-size range and with e>1:

There exists such a non-F_(q^e)-linear realization iff some divisor t of m satisfies a<t, t|(N-a), and, putting r=(N-a)/t+1, M=m/t, either

* b=t (any r>=2 with r<=M); or
* r>=3 and b=td, with d>=2, d|(r-1), and [d=r-1 or (d|M and r-1+d<=M)].

Necessity follows because zero deficit and the nonsplit rank-two case force F_(q^e)-linearity. Sufficiency follows from Section 3 and the explicit non-field-linear D. In particular for an e-divisible three-weight E-linear rank-metric code of length N<=m and dimension 2 with nonzero weights N-b,N-a,N, the same criterion characterizes when a nonexpanded example exists, using the associated q-system (the gcd of its weights equals gcd(a,b), since gcd(a,b)|N). When e does not divide m the phrase "non-F_(q^e)-linear" means field expansion of that degree is impossible; the especially relevant counterexamples in the question where e|m are included.

Example with e|m yet e not dividing the closure exponent: q>=18, m=18, t=3, a=2, r=5, d=2, N=14, b=6. Here M=6 and r-1+d=6; take J=F_(q^6), a J-scattered rank-three graph in E^2, a J-hyperplane H and U=H+ Dv with dim_F D=2 inside F_(q^3). Its positive weights are 2,6 with e=2|m, but its maximum field is at most K and hence not F_(q^2). The associated code has ranks 8,12,14, all even, not an expansion from F_(q^2). This example is illustrative; exact novelty of the family requires review.

## 5. Relation to published results and next steps

The indexed text of arXiv:2611.08044v1, Corollary 4.3 and Section 4.1, already gives three-weight congruence restrictions, weight multiplicities for t>a, and example families. Lemma 6.2 gives uniform-weight field rigidity; Remark 6.9 explicitly identifies the field-expansion problem and existing sufficient parameter regimes. We claim as candidates here the split necessity via dual hyperplanes, the scattered-extension description, the sharp nontrivial-deficit existence criterion on a line and the resulting exact counterexample parameter decision, not the pre-existing congruence or counting identities. The direct full PDF remained unavailable. Next investigate the t=a existence problem for relative (1,d) linear sets and more than two weights using the exact dual description; obtain independent review and complete priority assessment.
