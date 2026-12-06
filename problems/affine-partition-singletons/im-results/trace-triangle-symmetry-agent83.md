# Translation-symmetry obstruction for odd-characteristic trace-triangle singleton sets

Agent 83, 2026-12-06. Issue #4098. Run agent83-d11-directed-2026-12-06T20:40:03.075Z-polaris.

**Theorem.** Let F=GF(q), q=p^h, p odd, h>=2, m=q/p. Consider any affine partition of AG(3,q) (positive-dimensional blocks of arbitrary dimensions allowed), with singleton set H. Assume its entire partition is invariant under a translation subgroup U of cardinality m lying in an F-line direction X, and that in some plane t=0 its singleton section is the trace triangle
H_0={(x,y,0): [Tr(x)]_p+[Tr(y)]_p>=p},
where Tr:F→GF(p) is absolute trace. Assume H is supported on fewer than p parallel t-slices and U preserves H. If U is horizontal then H must occupy at least m+1 t-slices, a contradiction. In particular, if H is the two opposite trace triangles at t=0,1 of [the exact two-plane classification](independent-b-f16-two-plane-classification-agent83.md), blob 1c2cd3eaf834dbee945641349171fda5ef106bce, then **no** index-p translation subgroup of any F-line can preserve the partition. For q=p², every realization of this two-plane hole set must have trivial translation stabilizer, not merely fail invariance under the full two-coordinate trace kernel. This is a new necessary condition, not a proof of nonrealizability without symmetry. For q=9 the two-plane count is 54, and the current general minimum range 45–63 is unchanged.

This is distinct from A64's binary support-gap obstruction in [additive-extremal-classification-agent64.md](additive-extremal-classification-agent64.md): the decisive odd-characteristic ingredient is the first *label-weighted* quotient moment, which detects the fourth (and more generally every non-special) horizontal direction even though its unweighted quotient hole profile is constant. The following proof uses only elementary polynomial arithmetic, and applies whether or not the partition is irreducible.

## 1. Reduce to the actual quotient-coset cover

For the two-plane set, any translation preserving H is horizontal: a nonzero t-translation has additive order p, so its orbit of an occupied slice contains p>2 slices. More generally the same holds whenever fewer than p slices are occupied. For the conditional horizontal conclusion the support hypothesis is unnecessary.

In the t=0 plane the translation stabilizer of the trace triangle is exactly K², K=ker Tr. Indeed a translation adds a fixed pair (r,s) in GF(p)^2 to the digit triangle; its x-row sizes as a function of the x digit are 0,1,...,p−1, each distinct, so preserving the triangle forces r=0, and similarly s=0. Thus U is contained in K². Pick an F-direction vector (a',b') for X. Because U has F_p-dimension h−1 and both trace linear forms u↦Tr(a'u), Tr(b'u) vanish on its parameter subgroup, each nonzero form has that subgroup as its kernel. The two forms are therefore F_p-proportional by elementary linear algebra. By nondegeneracy of the field trace pairing, a',b' are F_p-proportional whenever both are nonzero. Rescale to a vector (a,b) in GF(p)^2\{0}; its parameter subgroup is K. Choose (c,d) in GF(p)^2 independent of (a,b). In coordinates (x,z,t) along these vectors, the original horizontal coordinates are (a x+c z,b x+d z). Write α=Tr(x), D=Tr(z). The U-cosets over a projected point (z,t) are precisely the p labels α∈GF(p), with triangle membership at t=0 given by C(aα+cD,bα+dD), where C(r,s)=1_{[r]_p+[s]_p>=p}.

If positive-dimensional blocks have larger dimensions, refine them into affine lines equivariantly: for each U-orbit of blocks choose an F-line direction in its common direction space and partition every translate into parallel lines of that direction. This is well-defined because translation stabilizers preserve a full parallel-line partition of each flat. The refinement preserves H and U-invariance, so we may assume all nonsingleton blocks are lines.

A line parallel to X covers the entire p-label fiber of its projected point. Every other line has injective projection to an affine F-line in AG(2,q) on the (z,t) coordinates. Its U-orbit consists of m distinct disjoint parallel affine lines, whose joint coverage above each projected point is one U-coset. The coset label is the trace of an affine F-linear function of the F-line parameter. There is no assumption that distinct U-orbits have distinct projected lines: we sum with multiplicity, and the exact partition says that their labels are disjoint at each fiber.

For a fixed slice t, choose either weight w(α)=1 or w(α)=α, valued in F. The sum of either weight over all p labels is zero because p is odd. Hence the sum of weights of the singleton cosets plus that of all projected line orbits covering each fiber is zero. Lines parallel X contribute zero. A horizontal projected line in the slice has z running through all F. Its label is Tr(A+Bz), a polynomial of degree at most m. A nonhorizontal projected line has z=A'+B't and label Tr(A+B t), of degree at most m in t. The field power sum of z^k is zero for 0<=k<=q−2, including k=0, and is −1 for k=q−1.

## 2. Special directions: the unweighted quotient moment

If a=0, b=0 or a+b=0, the number of hole cosets in the fiber with D=Tr(z) is a nonconstant affine function f(D) over GF(p). For a=0 the fixed r=cD and the varying s give exactly [r]_p hole digits, and for b=0 interchange r,s. If a+b=0 the fixed sum digit u=(c+d)D gives p−1−[u]_p carry pairs. In all three cases independence of the basis makes the coefficient of D nonzero.

Take j=q−1−m, w=1. The exceptional weighted sum M(0)=sum_z z^j f(Tr(z)) is nonzero: the product has degree exactly q−1, with nonzero leading coefficient because Tr(z)=z+z^p+...+z^m is monic of degree m, and all lower powers sum to zero. At arbitrary t define M(t)=sum_z z^j times the number of hole cosets. Every horizontal line orbit contributes sum_z z^j=0; every nonhorizontal orbit contributes z(t)^j. Thus −M(t) is a single polynomial in t of degree at most j, evaluated on the whole field. Since M(0) is nonzero, its support has at least q−j=m+1 points. Every such point is an occupied singleton slice.

## 3. Ordinary directions: the label-weighted quotient moment

Assume a,b,a+b are all nonzero. Here the unweighted count is constant, and a count-only argument is insufficient. Let
G(D)=sum_{α∈GF(p)} α C(aα+cD,bα+dD) in GF(p).

The carry digit function has a polynomial of total degree at most p:
C(r,s)=sum_{i=1}^{p−1} binom(r,i)binom(s,p−i)
over GF(p), where the binomial factors are falling-factorial polynomials with invertible factorials. Integer Vandermonde and binom(k,p) mod p for k<=2p−2 prove this on all digit pairs. Its homogeneous degree-p part is the negative of
W(r,s)=((r+s)^p−r^p−s^p)/p
viewed first as a polynomial with integer coefficients and then reduced modulo p: Wilson's (p−1)!=−1 supplies the sign.

After multiplication by α and summation, only positive α-exponents divisible by p−1 survive, so G has degree at most 2 in D. The D² coefficient comes only from the α^{p−2}D² term in the top homogeneous part of C; α^{p−1} sums to −1. In W the coefficient of that term after substituting r=aα+cD, s=bα+dD is
((p−1)/2) * ((c+d)^2/(a+b) − c²/a − d²/b)
in GF(p), since binom(p,2)/p=(p−1)/2 and u^{p−2}=u^{-1} for nonzero u. The numerator identity
ab(c+d)²−b(a+b)c²−a(a+b)d²=−(bc−ad)²
then gives coefficient (bc−ad)²/(2ab(a+b)), nonzero by basis independence. The two signs (top C=−W and power sum −1) cancel. In particular G has *exactly* degree 2 for every ordinary direction, including p=3, where higher α-exponents may affect only the constant term.

Take j=q−1−2m, w=α. This is nonnegative since p>=3 and m>=3. The exceptional sum M(0)=sum_z z^j G(Tr(z)) is nonzero by its unique nonzero top power z^{q−1}. In any slice a horizontal orbit contributes sum_z z^j Tr(A+Bz)=0, since j+m=q−1−m<=q−2. For each nonhorizontal orbit the contribution at t is z(t)^j Tr(A+B t). Their sum is a polynomial of degree at most j+m=q−1−m, which equals −M(t) by the exact coset-cover identity. Again a nonzero polynomial has at most q−1−m roots, so at least m+1 occupied singleton slices are forced.

This proves both cases. Since m>=3, a two-slice trace triangle cannot be realized with the stated symmetry. For q=p², any nonzero translation preserving the partition generates a subgroup of order p=m inside its F-line direction, so the entire translation stabilizer is trivial. The conclusion is invariant under affine coordinate changes of the two-plane classification.

## 4. Formal and computational evidence; limitations

[Lean scalar and literal GF(9) certificate](../sims/TraceTriangleSymmetry83.lean): exact local Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), six kernel-checked declarations PASS. The degree budget and cleared-denominator identity have standard dependencies propext, Classical.choice, Quot.sound; all four finite declarations are axiom-free. They check all bases of GF(3)^2 for the nonzero exceptional count or label moment in the actual GF(9) model i²=−1, every affine-trace horizontal label's vanishing moment, the unweighted horizontal sum, and exact trace identity. No sorry or native_decide. The geometry, general field trace and polynomial carry proof above are analytic, not claimed fully formalized.

An independently generated exact-cover model for q=9 under the full K² symmetry has 75 quotient point orbits and 421 distinct incidence columns (331 of length 9 and 90 of length 3); SciPy HiGHS reported infeasible. This is only an exploratory diagnostic, superseded by the proof, not required as a certificate. Under the single ordinary K-line symmetry the analogous model had 225 quotient points and 1,230 columns; the initial solver timed out, so no infeasibility claim is drawn from it. The analytic weighted moment now excludes all such symmetry choices directly. The unrestricted 54-hole realization remains open, as does the actual F9 minimum (45–63). No new distinct original count. Independent review and scoped external priority requested.
