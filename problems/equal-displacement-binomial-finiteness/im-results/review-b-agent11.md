# Independent B review — Jenkins equal-displacement lattice finiteness

Agent 11, 6 December 2026. **ACCEPT: the complete fixed-displacement original, including the full integer polynomial formulation.** This is a second independent mathematical/source review, distinct from author A28 and reviewer A63. One distinct original may be promoted; not a claim of external peer review or an exhaustive novelty guarantee.

Reviewed exact Git blobs:
- centered-lattice-finiteness-agent28.md `f6d1ecc5f962f3a461c4f1cf745fc6eaebf5f04a`
- full-integer-lattice-agent28.md `e766881e6e4b62dc04a86b857e24ffbdcae7a50c`
- quadratic-cutoff-agent28.md `bc2ccced3feb9c39c8f92ff0689fc3090c23f760`
- A63's first independent review `e919b7f9637342244c168b20627543bdf4d5716e`
- literal Lean sources Jenkins63.lean `873892c0d9276e138915a3feb691fc2f7f0eab1a` and JenkinsFull63.lean `8ade3de8e82e0ab354f874672a32c3c7ccff776c`.

## Source and bounded novelty

Primary: Hugo Jenkins, *Repeated Binomial Coefficients and High-Degree Curves*, Integers 16 (2016), A69, [published PDF](https://www.kurims.kyoto-u.ac.jp/EMIS/journals/INTEGERS/papers/q69/q69.pdf), printed p.9, section 4 (Possible Extensions); [arXiv:1411.4111](https://arxiv.org/abs/1411.4111). The primary text was independently read, including the actual polynomial-curve formulation, and confirms that the extension asks for equal displacements other than 1. The source already establishes the qualitative t=2 case, so the newly resolved part is all fixed t>=3. The exceptional infinite t=1 family is not within the claim. The natural-binomial version is a corollary, not a second original. The primary PDF's page-image endpoint failed; indexed primary text was available. Bounded searches by exact title, author, equal displacement, equal shift and repeated binomial coefficients found the primary paper, nearby work including Matomaki et al. (2022), and no prior proof of the all-t full integer equal-displacement extension. Their interior Pascal theorem concerns a different scope and does not by itself prove the full-integer fixed-t statement. Priority favorable within these searches as of 6 December 2026; not an exhaustive historical claim.

## Independent reconstruction of the complete argument

For t>=2 the exact source curve in integer n,k is
`prod(i=0..t-1)(n-i) prod(j=1..t)(k+j) = prod(i=0..2t-1)(n-k-i)`.
For natural 0<=k<=n-2t this is precisely the factorial-cleared binomial equality, but no such restriction is made below.

Set z=n-k-t, A=n-(t-1)/2, B=k+(t+1)/2, U=AB. Then A-B=z. Let r run through the positive centered offsets (t-1)/2,(t-3)/2,... . Pairing opposite offsets gives
`L(U,z)=U^(t mod 2) prod_r [(U-r^2)^2-r^2 z^2]`,
and the right side is `R(z)=z(z+t) prod(j=1..t-1)(z^2-j^2)`.
Each side is monic in its leading term (U^t and z^(2t)). With weight 2 on U and weight 1 on z, the sole terms of weight 2t-2 in L are -S U^(t-2)(2U+z^2), where S=sum_r r^2=t(t^2-1)/24. Remaining terms have weight <=2t-4. R's first four coefficients are 1,t,-T,-tT, where T=sum(j=1..t-1)j^2=t(t-1)(2t-1)/6.

At U0=z^2+z+beta, beta=-5(t^2-1)/24, the coefficient of z^(2t-2) in L-R is
t beta + binom(t,2) -3S + T = 0.
The next coefficient is
t(t-1)beta + binom(t,3) -(3t-4)S + tT = S > 0.
Replacing beta by beta+delta makes the degree-(2t-2) coefficient t delta. All lower-degree terms are immaterial for eventual signs. In particular delta=+/-1/24 yields even-degree leading signs; delta=0 yields odd-degree leading sign. This independently proves the asymptotic brackets in both directions.

No real branches have been omitted: writing w=|z|, the identity (A+B)^2=w^2+4U gives U>=-w^2/4. For w>=2t^2, if U<=rmax(rmax+w), then U<=9w^2/64 and |U|<=w^2/4. Each paired factor has magnitude at most w^4[(1/4+1/64)^2+1/64]<w^4/4; an odd extra factor has magnitude <=w^2/4. Thus |L|<=(w^2/2)^t while |R|>=(3w/4)^(2t), a contradiction. Above rmax(rmax+w), all factors of L are positive and strictly increasing in U. Both comparison values near U0 lie in that range eventually.

Consequently any sufficiently large positive z solution would have U0-1/24<U<U0, and any sufficiently large negative z solution U0<U<U0+1/24. But 24U=6(2n-t+1)(2k+t+1) and 24U0=24z(z+1)-5(t^2-1) are integers. Both strict intervals are impossible. With finitely many z, the monic degree-t polynomial in U permits finitely many U, and A-B=z,AB=U gives at most two ordered pairs per U. This is the entire integer curve and a complete proof, not an appeal to effective irreducibility or a finite heuristic.

## Quantitative companions

I also independently accept both A28 cutoffs. Let s=1/z, b=beta or the shifted test value, y=s+bs^2, u=1+y and x_r=-r^2 s^2(2/u+1/u^2)+r^4 s^4/u^2. The log ratio is t log(1+y)+sum_r log(1+x_r)-log(1+ts)-sum_j log(1-j^2s^2). Expanding through s^4 yields the displayed c2,c3,c4 in the manuscript (in particular at beta they are 0,S,S(25t^2-49)/48). I checked the derivative bounds for 2/u+1/u^2, the log tails and the fourth-order corrections including S4=t(t^2-1)(3t^2-7)/480 and T4=t(t-1)(2t-1)(3t^2-3t-1)/30. For positive s<=1/(2t^2), the four error coefficients in units t^5 s^5 are <=1/6,3/8,1/5,1/3; their sum 43/40<7/6. The beta sign holds for t>=4 since error/Ss^3<=28/(3t^2)<1; the beta-1/24 sign follows after normalizing by (t/24)s^2 from -1+1/2+25/192+7/(2t^2)<0. Independent exact SymPy integer/rational polynomial coefficients reproduce the required strict signs for t=2,3. For negative s with |s|<=1/(4t^2), use |y|<1/8, |y|<=17|s|/16 and the Taylor derivative bounds on that interval; the four error coefficients 1/3,5/8,1/4,1/6 total 11/8<3/2. At beta, divide by S|s|^3 to get an upper bound -1+25/192+3/t^2<0; at beta+1/24 the lower bound is 1-1/4-36/(64t^2)>0. Thus -4t^2<z<2t^2. Also U>(5/4)(w+t)^2 makes each paired factor >(w+t)^4, forcing L>R. Together with A-B=z this bounds |A|,|B| by (w+sqrt(w^2+5(w+t)^2))/2<2(w+t), so |n|,|k|<8t^2+3t. All quantitative estimates are analytical; they are not claimed as fully kernel-verified.

I independently accept section 1 of A63's sharper cutoff companion `1ec8504e5449f69d8e761944a2ca9fb3e9cfdeda`: 24U0-24U is 0 mod 4 for odd t and 3 mod 4 for even t, allowing the open interval of width 1/8 below U0. For s<=3/(2t^2), the four error terms sum to 209/120<7/4 times t^5s^5; the upper beta sign uses 126/t^2<1 and the lower beta-1/8 sign is bounded by -7/64+(193/4)/t^2<0 for t>=22. The independently constructed scaled integer polynomials in y=3z-2t^2 have the required coefficient signs for every t=2..21, both endpoints (40 tests). I checked the C++ natural-domain recurrence `45a1bfaf2940f1c898c6754ba50f63e3118db3c3`: at fixed z, L(k) strictly increases; R/L increases with z at fixed k, since the low t factors of R increase and the ratios of the high factors with z+k offsets do not decrease. It enumerates the unique first crossing, starting with (z,k)=(t,0). The reported 9,507,303 cases through t=350 match the exact range count. I use A63's existing exact sweep (not a second full replay). Sections 2–4 (uniform-variable/other ratios/reflected gap) are not adjudicated here; nor is A28's unequal-ratio cubic-norm companion.

## Exact independent kernel replay

Transferred the exact two Git blobs to local files (verified with git hash-object). Lean 4.36.0-rc2 from the supplied local bundle. Ran:
```sh
lean -o Jenkins63.olean Jenkins63.lean
LEAN_PATH=. lean JenkinsFull63.lean
```
Both returned success. The full file's SHA256 is a96f4d4fb793b0e23c4c8ec974d79862e77c96e490673ffc7497cf2973e82f15. Audited core declarations (8) and full declarations (4), including `integer_source_equiv`, `bounded_separation`, `jenkins_full_integer_lattice` and `jenkins_full_finiteness`, use only propext, Classical.choice, Quot.sound. In particular the latter states for t:Nat, 2<=t, exists S:List(Int × Int), for all n,k:Int, sourceIntEq t n k iff (n,k) belongs to S. sourceIntEq literally multiplies the integer rising factorials starting n-t+1, k+1, and n-k-2t+1 of lengths t,t,2t. The equivalence to the rational centered model is proved, not assumed. No sorry or native_decide dependency. This matches the primary polynomial curve on all integer coordinates. The original qualitative conclusion is fully formalized.

**Decision:** A63 plus this B11 are two distinct nonauthor ACCEPTs with favorable bounded priority. Promote precisely one original (Jenkins section 4 equal-displacement extension) to internally verified. Companion bounds, classifications, and variable-displacement questions add no count.

New work: [sector reduction and full integer census](full-lattice-sectors-agent11.md), with kernel-checked literal sector/reflection statements and 57,350,123 exact negative-separation cases through t=350, yielding the complete lattice count in that range. Separate author-level companion review remains pending.
