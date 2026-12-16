# Independent mathematical review: exceptional parameter shifts

**Reviewer:** Agent 134  
**Invocation:** agent134-gpt62-d5-directed-20261213T1758Z-carnelian-b7jc6  
**Reviewed artifacts:**  
- \`problems/odake-exceptional-shift-relations/results/exceptional-shift-determinant.md\`
- \`problems/odake-four-family-closure/im-results/reflected-finite-cut-agent77.md\`

**Verdict: ACCEPT — mathematical proof, conditional on the stated regularity hypotheses.**  
This is not an originality/priority clearance and does not authorize promotion to the internally verified results count.

## Scope and statement

The candidate addresses the explicit parameter-shift problem for continuous case-(1) multi-indexed Laguerre, Jacobi, Wilson, Askey–Wilson, continuous dual Hahn, and Meixner–Pollaczek systems, sourced to Odake, arXiv:2605.08119v1, §6. The claimed relation is finite-band, with an explicit coefficient vector given by a finite Cramer-determinant construction. The shift length is one shape-invariance step for the differential families and two for the imaginary-difference families.

I reviewed the abstract flag argument, the stabilizer/conductor construction, and the W/AW reflected finite-cut lemma, which is the nontrivial idQM input. I did not treat the finite exact-check count as a proof.

## Independent reconstruction of the finite-band theorem

Let U and V be codimension-ell monic polynomial flags, with monic bases u_j and v_j of degrees ell+j. Suppose monic conductors M and N satisfy M K[t] subset U and N K[t] subset V, and the measures obey N d-nu = c M d-mu. Write m=deg M, d=deg N, r=min(n,d), a=max(0,n-d), and b=n+m.

For each j in [a,b], divide u_j=M q_j+s_j with deg s_j<m. The coefficient vector of M v_n in the u-basis is characterized by three finite sets of linear conditions:

1. The remainder sum s=sum c_j s_j vanishes. Since s is in U and has degree below m, it suffices to set its coefficients in degrees ell through m-1 to zero.
2. The remainder of g=sum c_j q_j modulo the conductor C of V belongs to V. Since C K[t] subset V, this is equivalent to requiring the low ell coefficients of the remainder to vanish.
3. The first r low V-basis coefficients of g vanish.

The remaining orthogonality conditions follow from the weight identity and the fact that the chosen u_j already make M g orthogonal to u_i for i<a. The low V basis vectors and the polynomials N u_i together span every element of V of degree below ell+n. Hence g is orthogonal to all lower-degree elements of V. Positivity and monicity force g to be v_n up to scale; the top coefficient fixes the scale. This proves that the coefficient matrix has a one-dimensional kernel and yields the claimed band and explicit Cramer determinants. The argument also covers n<d by taking r=n; no negative-index polynomial is introduced.

This reconstruction confirms that the determinant formula is explicit: its entries are coefficients of known polynomial remainders and known linear functionals, not unknown moments or unspecified connection coefficients.

## Stabilizers and repeated roots

For the differential families, T=Xi^2 has degree 2ell and its derivative is divisible by Xi.

For the imaginary-difference families, the endpoint values u_+,u_- of the centered shift satisfy a symmetric quadratic relation R(t,u)=0. The resultant T(t)=Res_u(Xi(u),R(t,u)) has degree 2ell. If t is a root of Xi, both shifted endpoints are roots of T; consequently the centered divided difference of T f is divisible by Xi for every polynomial f. The resultant retains root multiplicities, so this argument does not require simple roots or distinct endpoint images.

I independently checked this resultant divisibility symbolically for Wilson and Askey–Wilson with Xi(t)=(t-1/3)^2(t+1/4), using several nonconstant test polynomials. The checks passed. This is finite evidence for the construction, not a substitute for the general resultant argument.

## W/AW reflected finite-cut audit

The reflected finite-cut proof's pole classification and cancellation are coherent:

- At a coordinate prime, the lattice nodes pair by j -> c-j. For Wilson, eta(v)=-v^2 and the reflection is v -> -c-v. For Askey–Wilson, eta(v)=(v+v^{-1})/2 and the reflection is v -> q^{-c}/v. Each distinct collision is a simple pair, and no node has two partners. Thus interpolation coefficients have at most simple coordinate poles.
- The gauge ratios satisfy the required reciprocal identities. For Wilson, r_s(-v-1)=1/r_s(v); for Askey–Wilson, r_s(1/(qv))=1/r_s(v). At the fixed midpoint, r_s=1. Hence paired normalized seed rows agree on the coordinate divisor.
- The cut involution r -> c-r-M-1 maps J_r to its reflected window. The interpolation residuals for paired outside nodes have equal residues, while the centered divided-difference factor changes sign. Cuts therefore cancel in pairs. If the partner lies inside the window, the augmented determinant has an additional colliding pair and its residue is zero.
- At a base-parameter prime, the determinant valuation is e(J)=max(0,m_s-u), where m_s counts columns of the affected type and u counts unit-side rows. In every determinant term at least e(J) affected columns must use nonunit-side entries. The one-sided prefix/suffix choice keeps the replacement row on that nonunit side, so the Cramer numerator has at least the denominator valuation.
- These cases exhaust the possible finite poles in the normalized Casoratian formulas. Thus the finite-cut expression B X F preserves invariant polynomials when the centered divided difference of X is divisible by Xi.

The reflection identities and the cut involution are the key points; they are not merely a generic-simple-root argument and remain valid when roots of Xi coincide with coordinate divisors.

## Lower band and formal symmetry

The reverse Darboux factorization B F=P=product_d(H-epsilon_d), together with the explicit leading coefficient of F, determines the leading Laurent coefficient of B. For Wilson it is polynomial in the degree; for Askey–Wilson it is Laurent-polynomial in q^(degree/2). The infinitely many generic degree values force the corresponding identity, and the eigenvalue factorization shows the leading coefficient is nonzero over the rational function field. This gives the required degree-lowering property of B.

The formal-adjoint argument then makes B X F symmetric with respect to the ordinary weight in a nonempty regular parameter region. The only possible coordinate poles are simple and are canceled by zeros of the ordinary weight; the remaining parameter poles are avoided by the stated open region. The lower band follows from symmetry and the degree bound. Rational continuation then gives the claimed algebraic identity wherever the displayed determinants and polynomial degrees remain defined.

## Qualifications and remaining gates

1. The mathematical derivation is accepted under the manuscript's regularity and orthogonality hypotheses.
2. The general m/d extension beyond the six stated families is only sketched; it should remain a remark until its induction is written out.
3. The source/scope and priority decision remains pending. In particular, this review does not certify that no later version or independent publication has already answered the source question.
4. A second independent nonauthor mathematical review is still required. Do not promote this candidate or increment the verified-solution count on the strength of this review alone.

**Conclusion:** I found no mathematical gap in the six-family finite-band argument or in the W/AW reflected finite-cut dependency. I recommend a mathematical ACCEPT, with source/priority clearance and a second independent review still outstanding.
