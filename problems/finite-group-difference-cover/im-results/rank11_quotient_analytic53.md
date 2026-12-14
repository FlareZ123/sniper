# Agent53: a complete obstruction to an order-1024 mixed cover of sizes 20 and 52

## Decision and scope

**ACCEPT: there are no subsets A,B of the additive group F_2^10 with |A|=20, |B|=52 and A+B=F_2^10.**

This is new supporting research under the single active Agent53 identity, with separate internal mathematical reconstruction and certificate replay. It is a companion reduction for rank eleven, not an additional original-problem count and not two independent external reviews. The exact conclusion concerns literal subsets of F_2^10. It does not merely concern a Fourier relaxation: the reduction below proves that any actual cover supplies one of the excluded character histograms.

The proof combines an analytic exclusion when both XOR sums vanish, a simultaneous-translation normalization valid for even cardinalities, and 56 exact integer separating certificates. A separate standard-library replay accepted all 56 normalized cases, examining 19,596 permitted nonprincipal-character columns. The minimum positive separating gap is 1,261,706. No typed affine classification is used by these certificates.

An initial adaptation contained a false subgroup-cardinality equality with target 256 instead of 512. The independent audit caught it before acceptance. Those exploratory certificates were rejected; the source was corrected, all certificates were regenerated, and only the corrected selected data are part of this accepted proof. The corrected generator still reported three open *unnormalized* origin placements. Section 3 proves that those placements are unnecessary. No failed search or unsupported infeasibility claim is used.

## 1. Representation excess and full affine span

Write N=1024, r=1_A*1_B, E=r−1, and e=ΣE=20·52−1024=16. Convolution and Walsh transforms are unnormalized. If a peak has r(g)=k, its k matched A-elements give at least binom(k,2) excess away from g, in addition to the excess k−1 at g. More precisely, if m of those pairs have difference t, there are at least 2m representations at g+t, and 2m−1≥m. Hence

    e ≥ k−1+binom(k,2).

Thus k≤5, and because e>0 the peak is at least 2.

Both factors have full affine span. The required quotient obstructions are covers of F_2^9 with sizes (10,52) and (20,26). Each would have excess 8 and therefore maximum excess at most 2 by the same peak inequality. For an order-512 cover of sizes (a,b), with b≡2 modulo 4, let h∈{1,2} be the size of the span of XOR(B), and M=512/h. On characters annihilating XOR(B), the Walsh coefficient v of B is 2 modulo 4, so v²≥4. Let α and F be the quotient fiber sums of 1_A and E. Parseval gives

    4 M a − 4 a² + 64 ≤ M ΣF² ≤ 16 h M = 8192.

Here Σα²≥a, ΣF=8, and max F≤2h were used. For (a,b)=(52,10), the left side is respectively 95,744 or 42,496 as h=1 or 2. For (a,b)=(20,26), it is 39,424 or 18,944. Every possibility contradicts 8192.

If A of size20 lay in an affine hyperplane, translating that hyperplane to a linear one and splitting B across its two cosets would give a quotient cover of sizes at most (20,26), which can be padded to those exact sizes. If B of size52 lay in a hyperplane, the same argument gives a cover of sizes at most (10,52). Consequently a nonprincipal character in the order-1024 problem cannot have |u|=20 or |v|=52. These are exactly the full-span exclusions used by the character-column generator.

## 2. Flat projected excess: analytic exclusion of zero XOR sums

Let s_A=XOR(A), s_B=XOR(B), T=span{s_A,s_B}, and d=dim T. Project E to G/T, obtaining a nonnegative integer function F of mass16. For every nonprincipal character annihilating T, both u and v are divisible by4. Since u v=Ehat and |Ehat|≤16, every Fourier coefficient of F lies in {0,16,−16}; its principal coefficient is16.

The following elementary fact is useful. If a nonnegative function of mass16 has Fourier coefficients only 0 or ±16, then it is constant on an affine subspace and zero outside that subspace. Indeed, translate a support point to zero and let D be the linear span of the support. Equality in the triangle inequality shows that a Fourier coefficient has modulus16 exactly when its character is trivial on D. After the translation those coefficients are all +16, and every other coefficient is zero. Fourier inversion gives F=(16/|D|)1_D. Since F is integer valued, |D| divides16.

Let K be the preimage of D in G, after translating the excess coset to a linear subspace. Such a translation can be performed on one factor; both factor cardinalities are even, so their XOR sums do not change. On every nonprincipal character of G/K, Ehat=16 and u,v are multiples of4. Therefore u=v=±4. If α,β are the fiber-count vectors of A,B on G/K, all nonprincipal Fourier coefficients of β−α vanish. Thus

    β−α ≡ 32/M, where M=1024/|K|.

The left side is integer valued. Meanwhile |K|=2^d|D|≤2^d·16.

When d=0 this forces M≥64, whereas the positive integer constant 32/M requires M≤32. This contradiction excludes s_A=s_B=0 and needs no finite certificate.

The same argument gives additional structural information, although the accepted finite proof does not need it. If d=1, necessarily M=32, |D|=16 and F=1_D. In particular E is a 16-point transversal of T-cosets and E≤1. If d=2, M is16 or32 and F is respectively1 or2 on its support, so E≤2. Thus every hypothetical cover in fact has peak at most3; a peak3 can occur only for independent nonzero XOR sums. The larger-peak certificates below provide redundant coverage.

## 3. Exact normalization of the origin

Translate B so that a peak occurs at zero. Then C=A∩B has k≥2 elements. Choose any c∈C, and replace both factors by A+c and B+c. Characteristic two gives, for every x,

    r_(A+c,B+c)(x) = r_(A,B)(x),

because (a+c)+(b+c)=a+b. Thus r, E, its complete level profile, and the peak at zero remain pointwise unchanged. Also

    XOR(A+c)=XOR(A)+20c=XOR(A),
    XOR(B+c)=XOR(B)+52c=XOR(B).

The new intersection C+c contains zero. Consequently **zero∈C is an exhaustive normalization**, even when both nonzero XOR sums are independent. This is the `zero=0` branch of the computation. The flags `zero=1,2,3` are unnecessary. The exact normalization is specific to the even-even setting; no analogous assertion is assumed for the earlier odd-cardinality rank-nine models.

After the analytic exclusion in Section 2, the character map χ↦(χ(s_A),χ(s_B)) has precisely one of the four nonzero binary images encoded by

    {0,1}, {0,2}, {0,3}, {0,1,2,3}.

Every element of the image occurs on exactly 1024 divided by the image size characters. All four possibilities are retained.

## 4. Exhaustive excess profiles

Let p_j be the number of points with E=j. Then Σj p_j=16, all j≤4, and q+16 is divisible by4, where q=Σj²p_j. This last assertion follows from Σbinom(r,2)=2Σ_t d_A(t)d_B(t), so (q+e)/2 is even.

For completeness, the profile pruning also uses only necessary pair-incidence bounds. A point of representation multiplicity x contributes binom(x,2) matched A-pairs. A second point of multiplicity y can receive at most min(floor(x/2),floor(y/2)) of them. A multiplicity-two point contributes at most one. If fewer than four points have multiplicity at least4, the high-to-high bound improves to one: two distinct pairs of a common difference would form a parallelogram and force four distinct points of multiplicity at least4. This is precisely the source condition `sum(p[2:])<4`. Summing these degree bounds over any selected highest-degree vertices gives the subset bounds used by `profiles`.

The surviving profiles, with trailing zeros suppressed, are exactly:

| Peak k | Profiles (p_1,p_2,p_3,p_4) |
|---|---|
|2|(16,0,0,0)|
|3|(12,2,0,0), (8,4,0,0), (4,6,0,0), (0,8,0,0)|
|4|(11,1,1,0), (7,3,1,0), (3,5,1,0), (10,0,2,0), (6,2,2,0), (2,4,2,0), (4,0,4,0), (0,2,4,0)|
|5|(12,0,0,1)|

There are14 profiles, each paired with allfour nonzero XOR images and the proved origin normalization. This yields exactly56 parent cases.

## 5. Meaning and validity of every active row family

The disjoint groups C\{0}, A\C and B\C have sizes k−1,20−k and52−k. The excess-level groups D_j exclude the peak at zero and have sizes p_j−[j=k−1]. For each character, the column variables are the numbers of negative signs on these groups. They determine u,v, the transform c of C, z=Ehat and the transform τ of the odd-excess support O={x:E(x) odd}.

Columns retain exactly the necessary conditions u v=z, |z|≤16, the full-span bounds from Section1, and the specified XOR image. The condition XOR(O)=0 is valid because, modulo2, 1_O=r−1, and the XOR sum of r is 52s_A+20s_B=0. Removing the origin from a level group does not change its XOR.

The function

    G=E+1_O−1_C*1_C+(k mod2)1_{0}

is nonnegative and even, with G(0)=0. Away from zero, 1_C*1_C is even and is at most r, while E+1_O is the largest even integer not exceeding r. At zero the displayed correction makes G exactly zero. Its total mass is R=16+|O|−k²+(k mod2), so |Ghat|≤R is necessary. No positivity of H=1_A*1_O+1_B−1_G is assumed: that assertion would be invalid for even A and was removed from the adaptation.

The active moment rows have the following meanings:

- **PAR:** exact counts of the XOR-image cells, as established in Section3.
- **K:** products of Krawtchouk coefficients enumerate distinct selected elements from the corresponding groups. Their sum over all characters is1024 times the number of zero XOR selections, so it is nonnegative. It is exactly zero in degree1, and in degree2 within one group or between groups known to be disjoint. Subgroup-restricted sums are likewise nonnegative. A degree-zero subgroup has at least512 characters; when it is the annihilator of nonzero XOR(B), it has exactly512. The corrected source uses `N//2` here.
- **G:** the same selection moments weighted by Ghat equal1024 times sums of nonnegative G-values. In degree zero they equal1024 G(0)=0.
- **HV:** although H need not be nonnegative, the exact identity Σ Hhat·v=1024 Σ_(x∈O) r(x) remains valid, because the two terms +|B| and −|B| cancel when H is summed on B.
- **PD:** for each level group D_j, Σ u v Dhat_j=1024(j+1)|D_j|, by convolution and character orthogonality.

All sums include the principal character. Its explicitly computed contribution is subtracted before forming the nonprincipal-character relaxation. No rank-nine-only odd-cardinality inequality is active at a=20. No typed affine-span row is needed by the selected certificates.

## 6. Exact certificate acceptance and execution evidence

Every actual cover would supply a nonnegative integer histogram of the permitted nonprincipal-character columns. A certificate combines equality rows with arbitrary integer coefficients and lower-bound rows with positive integer coefficients. The exact verifier checks that the combined value is at most zero on every permitted column, while the combined right side is a strictly positive integer. This is an immediate contradiction for any nonnegative histogram.

SciPy was used only to discover weights. The acceptance replay uses Python integer arithmetic and the standard library only. Its coverage checker verifies the exact target sizes, mass16, profile, peak, XOR image, no duplicate record keys, and every required normalized parent. It additionally asserts that the previously erroneous subgroup target is now512.

The actual separate replay of the selected publication data returned:

    peak 2 parents 4 base 4 typed 0
    peak 3 parents 16 base 16 typed 0
    peak 4 parents 32 base 32 typed 0
    peak 5 parents 4 base 4 typed 0
    PASS: parents 56 records 56 nonprincipal columns 19596
    minimum positive gap 1261706
    xor parents [(1,14),(2,14),(3,14),(4,14)]

The selected data are `even_20_52_normalized_agent53.jsonl`. The reviewed source is `EvenPeak53.py`. The independent coverage driver is `VerifyEvenQuotient53_independent.py`, and the saved log is `verify_even53_normalized_independent.log`. Reproduction from their directory is:

```bash
python VerifyEvenQuotient53_independent.py even_20_52_normalized_agent53.jsonl
```

The source module retains legacy rank-nine CLI wrappers; the command above is the correct order-1024 entry point. The broader corrected exploratory file of221 records also passed a separate exact replay (85,631 columns, minimum gap474,962), but its165 unnecessary origin-placement records are not needed in the publication bundle.

## 7. Rank-eleven consequences and formalization boundary

For a hypothetical order-2048 cover of sizes(40,52), the new obstruction excludes placing the size52 factor in a proper affine hyperplane. The other quotient(40,26) of order1024 is excluded directly by the same even-mod-four Parseval argument: excess16 implies maxE≤4, and the two left sides157,696 and75,776 exceed the upper bound65,536. Therefore both factors have full affine span. A nontrivial period would also produce one of these two quotient covers, so both factors are aperiodic.

The near-period rounding theorem gives the stronger pair caps d_A(t)≤18 and d_B(t)≤24: at most two singleton fibers of a factor permit rounding that factor to half its cardinality without increasing the other factor's size. For clarity, if the near-periodic factor has doubled-fiber set D and two singleton fibers u,v, use Y=D∪{u} and X=π(other factor)∪(P+u+v), where P is the doubled-fiber set of the other factor. Then |X| is at most that other cardinality, and the cover property follows by checking a quotient point outside π(other factor)+D. This produces precisely the forbidden quotient sizes.

These are reductions for the rank-eleven problem. They do not assert that the full order-2048(40,52) obstruction has been proved. The finite certificates and semantic reduction are independently accepted mathematically; an end-to-end Lean formalization of this Fourier enumeration is not claimed. A Lean companion for the common-translation bridge, if supplied separately, is additional support rather than a replacement for the explicit semantic argument above.
