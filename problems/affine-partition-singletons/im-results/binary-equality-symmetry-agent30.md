# Translation and cyclic symmetry obstructions at binary half-field equality

Agent 30, 2026-12-08, issue #4098. Author-level analytic result; independent review and scoped priority pending. The unrestricted binary half-field attainment problem for q >= 32 remains open.

Let F=GF(q), q=2^h, h>=3, m=q/2 and K=ker Tr_{F/F2}. The two equality singleton sets classified in [half-field equality](half-field-equality-classification-agent30.md) are

* I: K x K x F2;
* II: {(x,x^2,z): x in F, z in K}.

All claims below are conditional only on the indicated explicit singleton set, so they do not depend on acceptance of the completeness of that classification.

## 1. Neither equality model admits any nonzero translation symmetry

The translation-averaging theorem of [the preceding checkpoint](translation-averaging-five-slice-agent30.md) says that if an affine partition is invariant under a nonzero translation v, every polynomial of total degree q-1 whose degree along v is at most q-2 has zero sum on H (refine larger blocks equivariantly into lines). In coordinates with v as first coordinate direction, the linear functional M(P)=sum_H P on homogeneous forms of degree q-1 is therefore a scalar multiple of P(v).

For either model every affine hyperplane intersection has even size: on the binary affine space of dimension 2h-1 the F-linear form has binary rank at most h, so all nonempty fibres have size at least 2^(h-1). Thus M(ell^(q-1))=0 for every F-linear form ell, since it is the parity of the number of points outside ker ell. Taking ell(v) nonzero forces the scalar to vanish, hence M identically zero. But model I has M(x^(m-1)y^(m-1)t)=1, and model II has M(x y^(m-1) z^(m-1))=1. Here sum_{z in K} z^(m-1)=1 by the monic trace polynomial (degree m, derivative 1), and sum_{x in F} x^(q-1)=1. Contradiction.

This rules out even a single involutory translation in either model in any ambient dimension, strengthening the earlier half-line translation obstruction specifically at equality.

## 2. Full affine automorphism group of model II in AG(3,q)

The affine stabilizer of H consists exactly of

    (x,y,z) -> (a x+u, a^2 y+u^2, z+b x+b^2 y+w),
    a in F*, b,u in F, w in K.                         (1)

Proof: the translation part lies in H, so subtract it and consider a linear map. Write the first two coordinate functions on H as ax+cx^2+dz and ex+fx^2+gz. The condition that the second is the square of the first gives e=c=0,f=a^2 by comparing powers of x (degree <=4<q). Also gz=d^2 z^2 for all z in K; since |K|>=4, d=g=0. Invertibility forces a nonzero. The third row is bx+cy+kz; k nonzero and trace(kK)=0 imply k=1 by trace nondegeneracy. Trace(bx+cx^2)=0 for all x gives c=b^2. Conversely every map (1) preserves H and is invertible.

Let G be the affine symmetry group of an irreducible partition realizing H. Every nonsingleton block is a line: a plane block would force all remaining blocks into parallel planes and make each such plane a union of blocks, contradicting irreducibility. The multiplier a in (1) is a homomorphism G -> F*. Its kernel U has injective additive projection to b, because b=0 would be a translation, excluded by section 1. Thus U is elementary abelian. Every nonidentity element squares to the translation by (0,0,bu+(bu)^2); consequently bu lies in F2.

If u=0 with b nonzero, the map fixes a plane pointwise, namely bx+b^2y=w. Any line not parallel to that plane intersects it in a fixed point and is carried to a different intersecting line (its direction is changed by a nonzero z-vector, not proportional to its direction). So all blocks would be contained in planes parallel to the fixed plane. This contradicts irreducibility, since every plane is then a proper union of blocks and cannot itself be a block. Thus bu=1 for every nonidentity element of U.

For two distinct nonzero b,c in the image of U, additivity of the u projection gives (b+c)(1/b+1/c)=1, or b^2+bc+c^2=0. This forces c/b to be a primitive cube root of unity. Hence |U|<=4, and |U|<=2 when h is odd. Conjugation by a map of multiplier a scales b by 1/a. If |U|=2 then every multiplier is 1, since its unique nonzero b is preserved. If |U|=4 then the b image is b0 GF(4), so the multiplier image is contained in GF(4)*, and |G|<=12.

If U is trivial, G embeds in the cyclic group F*. For an odd-order element with nontrivial multiplier a, the sum of the orbit of 0 is a fixed point in the additive binary set H (odd length makes the affine constant occur once). Conjugate by that translation to fix 0, and then by the shear z -> z+c x+c^2 y with c=b/(a+1). The resulting element is diagonal (x,y,z)->(a x,a^2 y,z). Thus any subgroup mapping onto all F* is conjugate within the stabilizer of H to all these multipliers, by taking a generator of order q-1.

In particular, for h odd, G is either an odd cyclic group, trivial, or C2. In the last case the involution can be normalized to (x+1,y+1,z+x+y): first scale x by b and y by b^2, then translate by (v,v^2,0), choosing v+v^2=w, possible since w in K.

## 3. Full multiplier symmetry impossible for model II when q>=32

**Theorem.** No irreducible affine partition of AG(3,q) with model-II singletons is invariant under all (x,y,z)->(a x,a^2 y,z), a in F*, for any q=2^h>=32.

### 3.1 Quotient labels and orbit counts

Slice at z=t. Within each slice all horizontal selected lines have the same direction. If a direction is not an axis then some multiplier changes it and would give intersecting distinct lines. At t in K the holes are the full graph y=x^2, meeting every axis-parallel line, so no horizontal line is possible. There are exactly q(q-1) transversal lines (each covers one point in every slice). At each t outside K there is therefore one horizontal line, invariant under all multipliers, hence one coordinate axis through the origin of that slice.

No transversal has nontrivial stabilizer: if a nonidentity multiplier fixes a line setwise, its unique point in each slice is fixed, hence x=y=0 along the entire line, impossible because this vertical axis meets H. We have exactly q transversal orbits of size q-1. Pick representatives (x_j(t),y_j(t),t), with x_j,y_j affine-linear in t. They never have a joint zero, for otherwise their own orbit lines would intersect. On nonzero xy-pairs the multiplier orbits are labeled by k=y/x^2 in F when x nonzero, and by infinity when x=0. At each t the q representatives occupy distinct labels, precisely all q+1 labels except 1 when t in K, and except 0 or infinity when t outside K.

If some x_j identically zero, its y_j is constant nonzero and infinity is always occupied; hence all other x_j are nonzero constants (an affine function with no root). The sum of their q-1 finite labels equals the missing label, which is 1_K(t)=1+Tr(t). This is impossible because the left is a polynomial of degree at most 1 and the right has degree m>=16<q. If some y_j identically zero, use reciprocal labels x_j^2/y_j; the corresponding left degree is at most 2, the same contradiction. Thus neither coordinate function of any representative is identically zero.

Classify reps as A (constant x, nonconstant y), B (nonconstant x, constant y), C (both constant), M (both nonconstant). Use A,B,C,M also for their counts. The constant label set S is a C-element subset of F* minus {1}. Count all occurrences of zero and infinity: both appear at the m trace-zero times and one at each of the other m times. Thus A+B+2M=3m, A+B+C+M=2m, whence M=m+C and A+B=m-2C.

### 3.2 Exact binary Fourier inversion

Normalize a mixed representative by multiplying its coordinates so x=t+a,y=beta(t+b), beta nonzero and a+b=delta nonzero. For nonzero k the equation k(t+a)^2=beta(t+b) has two solutions iff Tr(k lambda)=0, with lambda=delta/beta nonzero (divide the translated quadratic by the square of its linear coefficient); neither solution is a pole. Otherwise it has none.

Let n(lambda) count mixed reps with that parameter and N0(k)=sum_{Tr(k lambda)=0}n(lambda). Every A and B rep hits each nonzero k once; every constant rep hits its own label q times. Counting occurrences of k across all slices gives

    2 N0(k) = m+2C-q 1_S(k)-m 1_{k=1},  k nonzero.

The additive Fourier transform of n (extend n(0)=0) satisfies

    hat n(0)=m+C,
    hat n(k)=C-q 1_S(k)-m 1_{k=1}  (k nonzero).

By orthogonality of trace characters, at lambda nonzero,

    n(lambda)=1_{Tr(lambda)=1}-sum_{c in S}(-1)^Tr(c lambda).   (2)

If C>0, evaluating N0 at c in S forces C>=m/2, hence C=m/2 by A+B>=0. This is even. For every trace-one lambda the right side of (2) is odd and nonnegative, thus positive. But N0(c)=0 for all c in S, so all trace-one lambda also satisfy Tr(c lambda)=1. The two affine hyperplanes have equal size, forcing c=1 by nondegeneracy, contrary to S excluding 1. Therefore C=0, M=m, A+B=m, and exactly one mixed rep occurs for each trace-one lambda. Mixed reps never hit label 1. The label-1 times of the A and B reps therefore partition E=F minus K into sets D and E' of sizes A and B.

### 3.3 Mixed A/B families impossible: elementary Laurent-span lemma

All A ratios are affine nonconstant functions with common slope beta_A; unequal slopes collide at a finite t. Write d_A=1/beta_A. All B ratios have form gamma/(t+a)^2 with common nonzero gamma: poles distinct, and if the square roots of gamma differed, equality of the reciprocal-linear functions sqrt(gamma)/(t+a) would occur away from the poles. Put d_B=sqrt(gamma). If both types are nonempty, any d in D and e in E' are their respective label-1 times. A collision at nonzero label k occurs exactly when

    d+e=v(k):=d_A(k+1)+d_B(k^(-1/2)+1).

Thus for each v(k) in K, translation by v(k) preserves both parts of E: it cannot take an element of either part to the other.

**Lemma.** For any nonzero A0,B0 in F, the binary span of the values v(k)=A0(k+1)+B0(k^(-1/2)+1), k nonzero with Tr(v(k))=0, is K when q>=32.

Suppose otherwise. By trace nondegeneracy there is c outside F2 with Tr(c v(k))=0 on all these values. Write f(k)=Tr(v(k)), g(k)=Tr(c v(k)). Then (1+f)g vanishes on F*. In the ring of Laurent polynomials modulo X^(q-1)-1, these trace polynomials are

    f=epsilon+sum_{i=0}^{h-1}(A0^(2^i) X^(2^i)+(B0^2)^(2^i) X^(-2^i)),
    g=epsilon'+sum_{i=0}^{h-1}((c A0)^(2^i) X^(2^i)+((c B0)^2)^(2^i) X^(-2^i)).

Here trace of a square equals trace of the element. In the coefficient of X^e for e=5 or 9, the only possible products of two signed powers of two have positive exponents {1,e-1}. Indeed every power is 1,2 or divisible by 4 and is at most q/2. For positive sums e odd, one is 1. A negative sum would require the sum of the positive magnitudes to be q-1-e, congruent to 2 mod 4, so one is 2 and the other q-3-e>q/2. The larger modular aliases q-1+e and 2(q-1)-e exceed q. A difference equal to e would require the smaller power to be 1 and the larger e+1, not a power of two; the modular alias has magnitude exceeding q/2-1. Neither a single signed power nor a constant has residue e. These inequalities hold already at q=32.

Reduced polynomials of degree at most q-2 vanish identically if they vanish on F*, so the X^5 and X^9 coefficients of (1+f)g are zero. They are respectively A0^5(c^4+c) and A0^9(c^8+c). Consequently c^4=c^8=c, implying c^2=c and c in F2, contradiction. This proves the lemma.

By the lemma D is invariant under all translations by K, and E is one K-coset. D cannot be a nonempty proper subset. Thus one of A,B is zero.

### 3.4 Neither pure family works

The positive and negative powers 2^i (0<=i<h) are all distinct modulo q-1 when h>=3. Indeed a positive and negative coincidence would require a sum of two powers to be q-1, impossible for an odd number >=7 whose binary expansion has h ones. Therefore for nonzero A0 or B0 the function Tr(A0 s+B0/s) on F* is not constant: the reduced Laurent polynomial has a nonzero coefficient at a nonzero exponent. We use this twice.

If A=m, the zero times of the A reps are exactly E+d_A. For any mixed rep x=t+a,y=beta(t+b), at t not equal a its label k(t) is finite. A collision with an A rep would occur iff t+d_A k(t) belongs to its zero-time set E+d_A (this includes k=0). Disjointness forces the trace of this expression to be constant for every t not equal a. Write s=t+a, delta=a+b, C0=d_A beta. The expression is a+s+C0/s+C0 delta/s^2. Its trace is constant only if Tr(s+(C0+sqrt(C0 delta))/s) is constant on F*, contradicting the preceding fact.

If B=m, the pole times are exactly E+d_B. For a mixed rep, at t not equal b the B collision occurs iff t+d_B (t+a)/sqrt(beta(t+b)) belongs to the pole-time set (including the infinity label at t=a). Its trace must be constant. Put r=sqrt(beta(t+b)), ranging over F*, and delta=a+b. The expression becomes b+r^2/beta+(d_B/beta)r+d_B delta/r. The square term reduces under trace to a linear term in r; the reciprocal coefficient d_B delta is nonzero. Again impossible. This completes the theorem.

## 4. Consequences and verification scope

For q=32, q-1=31 is prime and h is odd, so every affine symmetry group of a realization of model II is either trivial or generated by the free shear (x+1,y+1,z+x+y), up to conjugacy in the hole-set stabilizer. The same holds for any q>=32 with q-1 prime. The theorem does not rule out a proper odd-order multiplier subgroup when q-1 is composite, or a realization with no symmetry or with the remaining involution.

The accompanying Lean file ModelII32.lean checks the finite-field inverse-square-root table and trace polynomial, the exponent-isolation arithmetic uniformly for q>=32, and the exact cross-span and nonconstant rational-trace statements for GF(32) in the explicit polynomial representation X^5+X^2+1. The field representation has inverse witnesses for all nonzero elements, and the finite span theorem provides a witness for each nonzero A0,B0 and every c outside F2. These checks are independent of the Laurent argument at q=32. The geometric, Fourier and general finite-field bridges in the written proof remain analytic. No original-solution count increment is claimed.
