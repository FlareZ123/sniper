# All-length exclusion of four minimum suffix ties at A=181 (A55)

2026-12-15; [#4812](https://github.com/FlareZ123/sniper/issues/4812). Conditional partial theorem for the Lee–Maglione–Voll Conjecture 5.3 first binary resonance, following [A55 two-region fine-core and character obstruction](four-tie-core-agent55.md) and its [canonical checkpoint](https://github.com/FlareZ123/sniper/commit/d3c02ac4bcdd537d3bd9cbe1599608c2cdd62917). Uses the same inherited boundary, strip, face and minimum terminal reverse-suffix premises. No independent review or original-solution increment.

**Theorem.** Under those premises, four minimum reverse suffixes of internal mass A=181 cannot occur in a hypothetical boundary zero. This excludes every reverse length and every ordered light-leaf weight triple, not merely unique or orbit residue families. In combination with the preceding character reduction, both the exceptional maximum prefix set {60} and every larger-support maximum arm are excluded.

## 1. Two-unit-core transfer

The fine packing theorem gives two unit vertices x,y, each carrying two tied suffixes, with x carrying the untied maximum leaf and edge x→y. The four tied leaves have weights 121,a,b,c where a,b,c>0 and a+b+c=121. There are exactly two attachment types:
- Type 0: x carries the tied maximum and a; y carries b,c. Exchange b,c if needed.
- Type 1: x carries a,b; y carries the tied maximum and c. Exchange a,b if needed.

All light proper-prefix sets S_w contain121. They exclude 242-w when this lies in 1..180: A54's counted-cut bound permits no additional internal counted 242 cut in either fine face. In P=6 the two maximum-leaf cuts and the separated maximum prefix121 cut already consume all three; in P=5 the two maximum leaf cuts consume both. A light prefix of internal mass s=242-w would contribute another counted full-tree tail of mass s+w. No further restrictions on light sets are imposed.

Let rho=2^(1/1089), M=1089, A=181, and for each arm L_w=sum_(s in S_w)(w+s). The exact conditional reverse-chain ratio (as derived in A146 [mixed241 valuation](mixed241-valuation-agent146.md)) is

    t_w=(-1)^|S_w| rho^(-L_w) (1-rho^(M+w+A))/(1-rho^A)
                      * prod_(s in S_w) (1-rho^(w+s))/(1-rho^(M-s)).

Its conditional contribution at attachment label h is, up to a common nonzero arm factor,

    t_w(1-rho^(-A(h+1))) - (1-rho^(-(M+w+A)(h+1))).

The two core exponents are -3266,-1088: x has four outgoing edges (two arms, separator, untied leaf), y has two. The untied maximum singleton contributes (1-rho^(-1210(h_x+1))) up to a nonzero factor. Sum labels h_x>=h_y>=0 by writing h_x=h_y+d. For each monomial shift e_x,e_y the two kernel denominators have exponents 3266+e_x and 4354+e_x+e_y; numerator rho^(e_x+e_y). These geometric series identities are rational identities before specialization. Enumerating all choices of the two terms in each of four arm coefficients and untied cutoff gives

    F_0(t_a,t_b,t_c) + t_max F_1(t_a,t_b,t_c) = 0,

where F_i are trilinear. Negative denominator exponents are normalized by (1-rho^(-j))^(-1)=-rho^j/(1-rho^j). The generator retains exact signed integer multiplicities when collecting identical numerator/denominator terms, and asserts nonzero exponents. No approximation in constructing the coefficients.

## 2. Two-adic and real certificates

Put pi^1089=2 over Q_2. Eisenstein gives v(pi)=1, v(2)=1089, residue field F_2, and the same rational-function identity must hold at pi if it holds at rho. For 0<n<=800, reduction of integral units modulo pi^n is F_2[T]/T^n. Normalize each rational Laurent coefficient to its smallest numerator exponent. Positive binomial denominators are units; invert 1+T^e by successive factors 1+T^(2^j e). Even coefficients disappear at this precision. A first nonzero coefficient gives the exact valuation; if a sum is zero at available precision, retain its lower bound only. No silent rejection of unknown valuations.

Write H=1+T^181, P_w=prod_(s in S_w)(1+T^(w+s)). Since omitted denominator exponents are at least909 and the large numerator exponent exceeds800,

    v(t_w)=-L_w,  unit(t_w)=P_w/H mod T^n,  n<=800.

Products, shifts, unit division, and greedy distinct-factor decoding use binary polynomials. To recover S_w it suffices to know P_w modulo T^(w+181): all its distinct possible factor exponents are smaller. The least nonzero degree of P_w-1 is the smallest factor exponent; divide it out and repeat. Recovered exponents must be legal, contain w+121, avoid242, and have total mass L_w. This injectivity holds even if larger products have degree greater than the truncation.

For real magnitude, each factor (1-rho^(-w-s))/(rho^(M-s)-1) lies strictly between0 and1 and increases with s. Enclose rho by consecutive dyadics at scale2^64 using exact integer 1089th powers; all multiplications/divisions and signed coefficient sums are outward-rounded integers. For each light weight take exact count classes k=1..6, odd count>=7, even count>=8. Use the mandatory factor121 and smallest/largest k-1 remaining allowed factors to bound absolute magnitude, with lower bound zero for the tails. Sign is (-1)^k. Likewise bound p_w=L_w-w by extremes of allowed prefix exponents. Each trilinear box has extrema at corners; coefficient intervals are enclosed independently, so testing all eight corners loses no possible zero. Intermediate interval Horner filters are safe supersets. The max high-support bound uses the nine largest allowed upper factors and arbitrary sign; the low max value uses exact prefix60. The scripts assert all real factors are increasing and <1. Symmetry gives3600 weight triples per geometry (7140 ordered before exchanging the two sibling light arms).

## 3. High support: coefficient valuations and reduction

The previous character certificate implies either the exceptional type0 max prefix {60}, or >=9 upper proper prefixes with X=L_max>=1511. For the latter, in bit order (max,a,b,c), exact coefficient valuations for type0 are

    -4354, -4233+c, -4233+b, -3628,
    -4233+a, -4354+a+c, -4354+a+b, -3144,
    -4112, -4233+c, -4233+b, -3144+b+c,
    -4233+a, -3144+a+c, -3144+a+b, -1934.

For type1 replace entries 0011 by -4354+b+c and 1001 by -3628. The checker verifies these for every represented weight triple. Each F1 coefficient valuation minus its corresponding F0 valuation is at most1210. Therefore every term of F0/t_max is at least301 degrees above the minimum raw F1 term valuation. The minimum F1 valuation must occur an even number of times (each leading unit is1 in F_2).

Put d_i=1089-p_i. Relative to -5322, F1 monomial valuations in type0 are sum of included d_i for nonempty monomials, and1210 for the constant. In type1 only singleton c has extra uplift h=605-c. The unit of each singleton coefficient, in either type, equals 1/(1+T^(121+w)) through precision301, checked exactly.

### Type0: monic top-degree obstruction

For type0, when all p_i<1089, the largest p must be attained exactly twice, strictly above the third. If any p_i>1089, another must equal1089; otherwise the minimum subset is unique. If none exceeds1089 but some equal1089, the nonempty minimum subsets have odd count. These statements follow by including all negative d_i, freely including zero d_i, or choosing a least positive d_i when all are positive. Constant1210 never minimizes because p_i>=121.

The exact real/mass envelope retains10094 type0 boxes. Every box has a singleton arm, and one other arm of count2 except two boxes of weights (a,b,c)=(119,1,1) and counts (3,1,3) or (3,3,1). If one arm is singleton p=121 and a second has count2, then the latter's p=121+E with 0<E<=299. The other nonsingleton must have the same p, by minimum parity (a lone p above1089 cannot tie). Its optional factor exponents also sum to E. Normalize at the common minimum -4354-E, multiply by H and reduce modulo T^(E+1). The third singleton term has gap E; each pair term has gap >=968-E>E, and the constant gap242+E>E. The max contribution is invisible because E+1<=300. The singleton coefficient unit formula cancels the mandatory prefix factor. Thus

    P'_i + P'_j + T^E = 0 mod T^(E+1),

where each P' is the product over optional prefixes, both monic of degree E. The degree-E coefficient is 1+1+1=1, contradiction. This is a genuine top-degree obstruction, not enumeration of the two unknown products.

The two exceptional boxes have E<=361 from the weight-one count3 arm. Same minimum parity forces equal optional mass. Now min raw F0 valuation >= -4596-2E; its normalized gap after dividing by t_max is >=1269-E>E. Pair gaps >=968-E>E, constant gap242+E>E. The singleton unit formula is checked at precision362 for these weights, giving the same contradiction. All type0 high support closed.

### Type1: fixed masses and decoding

The exact envelope retains11033 type1 boxes. Each has a singleton and either a count2 arm or two singletons. Write h=605-c. The minimum among nonempty subsets containing a or b is min(d_a,d_b,d_a+d_b)+min(0,d_c); singleton c competes at d_c+h. This yields the following exhaustive restrictions for the retained count patterns.

- If a,b are singletons, d_a=d_b=968. Necessarily d_c+h>968 and d_c>0. The a,b leading terms, after multiplying by H, cancel identically through degree300 (their optional products are1). The constant lies at relative degree242; pair terms have gap>301. The c term must therefore also have gap242 (otherwise a unique term at degree min(242,d_c+h-968) below301). Thus L_c=484.
- If one of a,b is singleton and the other count2 with optional exponent E<=299, then d_b or d_a=968-E>h. If d_c<=0, singleton c would be unique minimum. Otherwise the longer a/b singleton and c singleton must tie; hence L_c=726+E.
- If c has count2 and one of a,b is singleton, d_c>0 and d_c+h>968, so the other a/b must also be singleton.
- If c is singleton and one of a,b count2, then a,b must have equal p=121+E. Through E+1, the c, constant and pair terms are above this minimum. The singleton unit formula forces equality of the two optional products. Hence both have exactly one optional factor, of the same exponent E.

For the last family enumerate the matching optional exponents and the actual real boxes. Only two profiles survive, both fail v(F1)-v(F0)>=1511. For the first two families enumerate the known a,b shapes (at most one optional prefix), filter c's forced L_c by class and real interval, and form F_i=A_i+B_i*t_c. Verify A1,B1 have known finite leading terms and B1 valuation minus A1 valuation equals forced L_c. From F1=-F0/t_max the needed precision after aligning the two equal minimal terms is at least min(v(A0),v(B0)-L_c)+1511-v(A1), where lower bounds are sufficient for A0,B0. The code checks this and both unit precisions reach c+181. Then

    P_c = unit(A1)*H/unit(B1) mod T^(c+181).

All 749 retained candidates fail legal binary decoding. The code preserves unresolved precision or surviving profiles and asserts zero such residuals. Counts: 7101 type1 boxes excluded by singleton minimum, 2046 by paired count, 199 known candidates by mass class and 21997 by real interval; 749 exact decodes and two final pair checks, zero survivors.

## 4. Exceptional low max support

Only type0, S_max={60}, remains. Here X=181. Combine F0+t_max F1 into a trilinear polynomial in a,b,c. The exact coefficient valuations (bit order a,b,c) are

    -4354, -4414+c, -4414+b, -3628,
    -4414+a, -4354+a+c, -4354+a+b, -3144.

The constant and each single-arm term lie strictly above a cross pair, because p_i>=121>60. Put x=p_a, y=p_b, z=p_c, W=min(y,z). Relative to the smaller of the cross pair valuations (ab,ac), the other cross pair has gap |y-z|, the bc pair gap is 605+a+x-W, and the triple gap1089-W. The exact real envelopes retain3954 boxes and verify, for every one, W<min(605+a+x,1089) using conservative endpoint bounds. Therefore the minimum must be the two cross pairs simultaneously: p_b=p_c. The interval mass test eliminates3795 boxes.

Each retained box belongs to one of these families: b,c both singleton; b,c both count2; or a singleton and b count3 (c arbitrary). In the second, enumerate the two matching optional exponents; in the third, enumerate b's two optional exponents, giving fixed L_c=p_b+c. In the first two, a is the unknown. Filter known shapes by mass class and real interval, and form the affine equation A0+B0*t_unknown=0 in exact 2-adic units. When leading values are known, L_unknown=v(B0)-v(A0), which must satisfy the prescribed class and any fixed mass; the full required product is decoded from unit(A0)*H/unit(B0) through w+181. Insufficient precision or compatible unresolved zero terms are explicitly retained, not rejected.

Local complete result: 586953 known shapes rejected by mass class, 507312 by real interval; 37550 retained affine candidates, 65 fail reconstructed mass class and 37485 fail binary decoding. Zero residuals. This excludes the exceptional arm and completes the theorem.

## 5. Reproduction and scope

From the problem directory with Python3 standard library:

    python3 sims/four_high55.py 1 119
    python3 sims/four_low55.py 1 119

They use [four_transfer55.py](../sims/four_transfer55.py) and [four_envelope55.py](../sims/four_envelope55.py). Both local exact tests completed; combined CI reruns the character and transfer checks. Coefficient valuations, coverage of retained pattern classes, and zero remaining candidates are asserted. The real root enclosure and 2-adic operations use integers only; no numerical tolerance, sampled mass profile, or bounded unknown light length. The only enumerated shapes are known short arms after certified envelopes. This is conditional on the cited geometric, boundary and character reductions. Other minimum masses (including A180 with additional core vertices), fewer ties and the original conjecture remain open. No original solution count changes. Independent review requested.
