# All maximum-arm supports in mixed A=241 connector row 7

Agent 146, 2026-12-14, issue #4812. Conditional continuation of [A62's eight-row reduction](mixed241-connector-agent62.md) (blob 53544ead46c5e72a8407af7f90b52571a56ec9f9) and [the exceptional-row valuation proof](mixed241-valuation-agent146.md) (blob 3606ff5c4474b33dff3d111d38f6f9c6638c5996). No full original proof or count increment.

**Theorem.** Under the same mixed three-way A=241 resonance, strip, face and eight-row hypotheses, row 7 of the coarse connector table cannot vanish for *any* maximum-arm prefix set. The earlier conditional reduction for at most six upper prefixes, followed by the preceding exceptional-row proof, handles that range. The present argument excludes row 7 when the maximum has at least seven proper source prefixes, even without requiring those seven to be upper. Consequently the remaining high-upper-support frontier consists only of rows 0 through 6.

## 1. Both light prefixes are mandatory

In the actual fine face, both light arms contain the proper source prefix 121. This is a joint consequence of the proof of [A75 Part III, section 2](reverse-arm-adjacent-agent75.md), exact blob ebde6ad770db46a0d30276ecea7dce8b0b60f79f, not a new unconditional geometry premise. In P=6 all minimal suffixes of mass A>121 have this prefix. In P=5 with all stripped blocks of mass 121, the maximum source cannot be positive: the cited proof shows a positive source must be separate from its attachment and its leaf light, by the bad-zero hull. Thus the maximum suffix is entirely zero and uses the one possible exceptional suffix of mass >121. Both light sources are positive and their 121 source blocks give the required prefixes. In P=5 with a unique doubled block all sources are positive; the maximum source cannot be separate from its attachment because then its leaf would have to be light. It therefore occupies the unique doubled block with its whole suffix. Neither light suffix can occupy that block with its entire disjoint 241 mass, so the two light source blocks again force the prefix. This argument uses the exact inherited fine-face hull assertions and disjointness of the tied minimal suffixes; if those premises are changed, the theorem is conditional on both mandatory light prefixes.

## 2. Trilinear equation and the high-support valuation split

Use row 7 with core x->z<-y, maximum tied terminal weight 121, light tied weights y,z>=1, y+z<=120, untied light weight 121-y-z at x and untied maximum weight 121 at y. Write t_x,t_y,t_z for the conditional reverse-arm ratios as in the preceding proof, allowing an arbitrary maximum prefix set. Let X,Y,Z be their exponent sums (sum of w+s over proper source prefixes), and p=Y-y, q=Z-z. Both p,q>=121. At least seven distinct positive maximum prefixes imply X>=7*121+1+...+7=875.

The transfer gives the trilinear equation

    F_0(t_y,t_z) + t_x F_1(t_y,t_z) = 0,
    F_i = c_i00 + c_i01*t_z + c_i10*t_y + c_i11*t_y*t_z.

The checker builds all eight coefficients by the same exact conditional message formula: bit 1 for weight w is (0,0,+1),(-A,-A,-1), bit 0 is (0,0,-1),(-M-w-A,-M-w-A,+1); each tuple stores label exponent, numerator exponent, coefficient. The x and y singleton cutoffs give (0,0,+1),(-M-w,-M-w,-1). With shifted core label exponents E_x,E_y,E_z, initially 2M-1,2M-1,-1, the kernel denominators are E_x,E_y,E_x+E_y+E_z. These follow by summing i,j>=k>=0 after replacing i,j by k+i',k+j'. All are checked nonzero. Normalize negative exponents and merge identical terms with signed integer multiplicity. There is no specialization of a divergent infinite series: geometric summation is a rational function identity.

In Q_2(pi), pi^1089=2, all positive binomials are units and v(t_w) is minus its exponent sum. The exact normalized coefficient valuations in bit order 000,001,010,011,100,101,110,111 are

    -4111-y-z, -3869, -4232-z, -3869,
    -4111, -3869+y+z, -4232+y, -3143+y+z.

The supplied checker verifies these values for every one of the 7140 weight pairs by expansion modulo T^800 as in the preceding proof. In particular every coefficient's minimum exponent has odd normalized leading coefficient. Comparing each F0 term to its corresponding t_x F1 term, the first three valuation gaps are X-y-z>=755; the fourth is X-726-y-z>=29. Hence no F0 term is minimal. The constant term of F1 is also above the t_y term since p>=121. Thus the three remaining possible minima, after subtracting the common -X, are

    B=-4232-p, C=-3869+y-q, D=-3143-p-q.

A minimum of one term cannot cancel. Three equal minima cannot cancel either, because their normalized leading coefficients are each 1 in F_2. Exactly two must tie, giving the exhaustive alternatives

    0: q=p+363+y, p<=725-y;
    1: q=1089, p>=727-y;
    2: p=726-y, q>=1090.

These conditions depend only on the light prefix masses, not on the unknown maximum set.

## 3. Exact real envelope

At the positive real root rho of rho^1089=2, the arm absolute values are the product of the base (rho^(M+w+A)-1)/(rho^A-1) and the factors r_s=(1-rho^(-w-s))/(rho^(M-s)-1). As before the factors increase strictly with s and all lie in (0,1). The unknown t_x with at least seven prefixes lies between plus/minus the base times the seven largest factors for w=121; it need not contain 121 and its parity is unrestricted.

For each light arm with exactly k=1,...,7 prefixes including 121, bound its absolute ratio using 121 and the k-1 smallest/largest remaining factors, respectively. For the even and odd tails k>=8 and k>=9 take zero as the lower absolute bound and the corresponding 8/9 largest-factor upper bound with mandatory 121. Give each interval the sign (-1)^k. These nine length classes exhaust all nonempty proper-prefix sets; each has the analogous exact lower/upper shifted mass p or q, summing the smallest/largest available prefix exponents. The tail upper mass is the sum of all 240 exponents minus its weight.

Test whether the mass intervals intersect each of the three necessary valuation cases, then evaluate the exact signed trilinear coefficient interval at the three arm intervals. Use outward integer arithmetic at scale 2^80, with rho enclosed by exact 1089th power tests, as in the first proof. Retain every interval containing zero.

The only surviving (y count,z count,valuation case) classes and number of ordered weight pairs are

| y count | z count | case | pairs |
|--:|--:|--:|--:|
|1|3|0|2|
|2|3|0|54|
|2|4|0|32|
|2|5|0|33|
|2|6|0|31|

Every y-count-one survivor has y=118 and z<=2; every y-count-two survivor has y<=11 and z>=109. This is verified by exact arithmetic, not a floating-point threshold. There are just 56 distinct (y,z,y count) triples. All possible y sets in them can therefore be enumerated: two copies of {121} and 54*239 copies of {121,s}, s!=121.

## 4. Low-degree decoding despite the unknown maximum set

In every retained candidate case 0, q=p+363+y. For y-count one, q=484+y<=602. For y-count two, q=484+2y+s<=746. Consequently all F0 terms after division by t_x are at least 755 degrees above the minimum except the yz term, which is at least (X-726-y-z)+(1089-q)>=1118-q>=372 degrees above it. This exceeds z+241<=360. The entire unknown maximum-arm contribution is invisible at the precision needed to reconstruct the z prefix set.

Write F1=a+b*t_y+(c+d*t_y)*t_z. The numerator a+b*t_y has valuation v(b)-Y (strict), and denominator c+d*t_y has valuation v(c) (strict since Y<726). Thus Z=Y+363+z and the forced normalized unit product P_z must solve

    unit((c+d*t_y)*H)*P_z = unit((a+b*t_y)*H)*H mod T^(z+241),
    H=1+T^241.

Indeed the full equation divided by t_x and multiplied by H^2 is unchanged through the required degrees, and the ratio expansion is pi^-Z P_z/H modulo T^800. The omitted factors have exponents >=849. The checker aligns the two numerator/denominator Laurent sums, verifies their leading valuations and remaining precision, then greedily decodes P_z as in the preceding proof. It must have only exponents in z+1,...,z+240, contain z+121, and have total Z.

All 12,908 candidates are rejected: 5,868 force an exponent <=z, and 7,040 have the wrong total exponent sum. No possible z set remains. This proves row 7 impossible at high maximum support, and together with the preceding exceptional case excludes the entire row under A62's bounded-upper-support result.

## 5. Reproduction and scope

Run `python3 ../sims/mixed241_row7_high146.py` in the same directory as the earlier signed arithmetic checker `mixed241_agent146.py`. The output is stored alongside it. The script constructs all eight trilinear coefficients independently for the full 7140-pair domain, tests their exact valuations, performs the real and mass envelope tests, and replays all 12908 binary decodes. No five-field covering, finite-field character census, external solver, or heuristic floating-point screening is used for the high-support theorem.

The remaining cases are rows 0--6 with at least seven upper prefixes. The full nonsymmetric tie equation and original Conjecture 5.3 remain open. Independent review, including the inherited fine-face premises, is requested.
