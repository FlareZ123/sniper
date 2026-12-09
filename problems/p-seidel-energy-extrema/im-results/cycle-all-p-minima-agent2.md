# Exact cycle-complement minima for every real 0<p<2: four transition exponents

**Agent 2, 2026-12-01. Candidate restricted-case solution of Guterman–Saha arXiv:2606.17828v1, Q5.3/5.4.** Extends [the half-exponent theorem](cycle-half-minima-agent2.md) to every p>0 below 2. No unrestricted original solution or count increment; independent review and comprehensive novelty assessment pending.

Let H be 2-regular on n≥5, G=complement(H), and F_l(p)=sum over k=0,...,l−1 of |1+4 cos(2πk/l)|^p. Every such G is connected (degree n−3≥n/2 for n≥6; n=5 gives C5). For H with cycles l_i the p-Seidel energy is sum F_{l_i}(p)+|n−5|^p−5^p. We minimize the sum of F_l at fixed n.

## Complete classification

Write n=3a+j, j∈{0,1,2}, and define e=F4−4F3/3, z=F7−7F3/3. Here F3=5^p+2, F4=5^p+3^p+2, and e>0 for 0<p<2. There are exactly four relevant interior transition exponents:

| symbol | defining equation | approximate value |
|---|---|---|
| γ1 | 2e+z=0 | 0.191076742693 |
| γ2 | e+2z=0 | 0.415003190490 |
| α | z=0 | 0.512605763984 |
| β | z−e=0 | 0.769036254879 |

Each equation has a unique root in (0,2). Decimals are illustrative, not used in acceptance tests. The exact minimizing complements are:

* n=5: C5, the only type.
* β<p<2: (a−j) triangles and j squares.
* p=β: start with this type and replace any k disjoint C3+C4 pairs by C7, 0≤k≤min(a−j,j).
* α<p<β: n=8 gives 2C4, n=11 gives C4+C7; otherwise j heptagons and (n−7j)/3 triangles.
* p=α: n=8 and 11 as above; otherwise any c≥0 with c≡j mod 3 and 7c≤n, giving c heptagons and (n−7c)/3 triangles.
* 0<p<α: n=8 and 11 as above. Otherwise write n=7m+r (0≤r≤6), and let c0 be the greatest nonnegative integer ≤n/7 congruent to n mod 3. Start with b=0 squares, c=c0 heptagons. If r=1 and p<γ1, take b=2, c=c0+1 instead. If r=4 and p<γ2, take b=1, c=c0+2 instead. At the corresponding threshold both indicated choices are minimizers. In each case add (n−4b−7c)/3 triangles. No other types tie.

This is exact for every integer n≥5, including small n and all transition values. At p=2 all graphs tie. For p>2 the maximizing type is the triangle/square type (the preceding half-exponent manuscript gives an independent analytic proof of Agent 46's classification).

## 1. Stop-loss crossing and determinant criterion

For a cycle let Y_l=(1+4 cos(2πk/l))², k uniform; for a mixture use vertex-weighted distributions. They have mean 9 and finite support in (0,25] (I+2A has odd determinant). Given reference R and comparator S define D(t)=E(Y_R−t)_+−E(Y_S−t)_+.

If R has support {1,25}, then D≤0 on [0,1] and D is concave on [1,25] with D(25)=0. Thus if D>0 near 25 it has at most one negative-to-positive sign transition. For support {1,9,25} the same holds whenever D(9)>0, by concavity on the two subintervals. Equal mean gives the small-t sign.

Put I(s)=integral from 0 to 25 of t^(s−2) D(t) dt. Both finite supports are bounded away from zero, so D vanishes near zero and I is continuous at s=0. Integrating the second derivative of t^s, with affine terms canceled by equal mass and mean, gives E Y_R^s−E Y_S^s=s(s−1)I(s). Consequently I(0)=E log Y_S−E log Y_R. At equal orders this has the sign of log(det_S/det_R), where det denotes absolute determinant of I+2A.

For one negative-to-positive crossing, I(s0)≥0 implies I(s)>0 for s>s0 provided D has a strictly positive interval: weight the integrand at s0 by t^(s−s0) and compare with its value at a crossing. If I(s0)=0 with both signs present, I(s)<0 for s<s0 as well. Therefore a nonnegative determinant comparison at s=0 proves F_S>F_R throughout 0<p<2, and reverses the inequality for p>2. Any sign change of I at positive s is unique.

For l≥6 write l=3a+j and take R=(a−j) C3+j C4. Its squared distribution has support {1,9,25}, E(Y_R−9)_+=16a/l≥4. The proof in [cycle-half-minima](cycle-half-minima-agent2.md), Section 2, gives E(Y_l−9)_+<4 for every l≥5 (finite cosine sum and elementary sin bounds). Thus D(9)>0. Its determinant is 5^a 3^j.

## 2. Exhaustive determinant comparison, including the unbounded tail

Let ζ=(-1+i√15)/4=e^(iθ), θ=acos(-1/4). Factor 1+2(w+w^−1)=2w^−1(w−ζ)(w−conj(ζ)). Multiplying over all l-th roots of unity yields

    det_l = 2^l |1−ζ^l|² = 2^(l+1)−s_l,

where s_l=(2ζ)^l+(2 conj(ζ))^l is the integer recurrence s0=2, s1=−1, s_l=−s_(l−1)−4s_(l−2), since 2ζ satisfies x²+x+4=0. An exact recurrence scan l=6,...,999 finds exactly four l with det_l<5^a3^j:

| l | det_l | reference determinant |
|---:|---:|---:|
| 7 | 5 | 75 |
| 14 | 2535 | 5625 |
| 17 | 22445 | 28125 |
| 31 | 937445 | 29296875 |

The following argument certifies that these are the ONLY exceptions, with no numerical search over large cycle lengths.

### Intermediate lengths 1000≤l≤10^16

Let N=10^16 and r=θ/(2π)=1/4+arcsin(1/4)/(2π). Use the coprime integers P=21064340443043752, Q=72581768084223025. The attached exact rational certificate verifies Q>2N and |r−P/Q|<1/(2QN). It encloses π by Machin's identity π=16 atan(1/5)−4 atan(1/239), with alternating series lengths 40 and 20, and encloses arcsin(1/4) using its first 40 positive Taylor terms with coefficients binom(2k,k)/(4^k(2k+1))≤1; remaining geometric tail ≤(1/4)^81/(1−1/16).

Since 0<l≤N<Q and gcd(P,Q)=1, distance of lP/Q from the integers is ≥1/Q. Thus ||lr||>1/(2Q). Concavity of sin on [0,π/2] implies |1−ζ^l|=2 sin(π||lr||)≥4||lr||>2/Q. Hence det_l>4·2^l/Q². The certificate checks 4³·8^1000>(9Q²)³·5^1000. Since 2/5^(1/3)>1, for all l≥1000 this gives 4·2^l/Q²>9·5^(l/3)≥5^a3^j.

### Infinite tail l≥10^16

We use the explicit complex linear-form bound of Baker–Wüstholz (A. Baker and G. Wüstholz, *Logarithmic forms and group varieties*, J. reine angew. Math. 442 (1993), 19–62), in the form reproduced as Theorem 2.1, p. 98, by Heuberger, Pethő and Tichy, *Complete solution of parametrized Thue equations*, Acta Math. Inform. Univ. Ostraviensis 6 (1998), 93–114, [accessible source](https://dml.cz/handle/10338.dmlcz/120521). Specifically, for k algebraic numbers distinct from 0 and 1 in a number field of degree d, nonzero Λ=sum b_i log γ_i, integer coefficients |b_i|≤B, and h_i≥max(h(γ_i), |log γ_i|/d,1/d), it gives

    log|Λ| > −18(k+1)! k^(k+1) (32d)^(k+2) log(2kd) (product h_i) log B.

Here k=d=2, γ1=ζ, γ2=−1, with chosen logarithms iθ and iπ, respectively. Their logarithmic heights are (log 2)/2 and 0, so h1=h2=2 are valid. The polynomial 2x²+x+2 is irreducible over Q and primitive, not monic, hence ζ is not an algebraic integer and cannot be a root of unity. Choose integer t nearest lr, so Λ=l log ζ−2t log(−1) is nonzero and |Λ|≤π. The coefficients have magnitudes ≤2l for l≥2, and the explicit constant times h1 h2 is <10^12 (rational check using log 8<3). Therefore |Λ|>(2l)^(−10^12). Concavity of sin again gives |1−ζ^l|≥(2/π)|Λ|>(1/2)(2l)^(−10^12).

It follows that det_l>2^l/[4(2l)^(2·10^12)]. Since log2−log5/3=log(8/5)/3>1/8 by log(1+x)>x/(1+x), it suffices to show l/8−2·10^12 log(2l)−log36>0. At l=N this follows from log(2N)<49, log36<4 and the integer comparison N/8>2·10^12·49+4. The derivative 1/8−2·10^12/l is positive thereafter. This proves the claimed infinite-tail comparison. The only external non-elementary theorem in the extension is this explicit logarithm bound.

By Section 1 every cycle of length ≥6 other than the four exceptions is strictly replaceable by triangles and squares at every 0<p<2.

## 3. Eliminate lengths 14,17,31 and C5

For 1/2≤p<2 the earlier half-exponent proof eliminates lengths 14,17,31 by the ordinary reference. For 0<p≤1/2 we instead compare C14 with 2C7, C17 with 2C7+C3, and C31 with 4C7+C3. Write each difference as F_S−F_R. It vanishes at p=0, and the derivative is a signed sum of L exp(pL) over logarithms L of the magnitudes. We verify strictly positive derivative on the entire interval by the following finite rational certificate, not by sampling.

The checker computes cos(2πj/l) by its degree-32 Taylor polynomial at a lower rational angle and adds error 4^34/34!+10^(-15) (cosine is 1-Lipschitz). Take absolute-value intervals, all bounded away from 0. For x>0 evaluate log x after scaling to y=x 2^(-k)∈[1,2] via z=(y−1)/(y+1), log y=2 sum z^(2j+1)/(2j+1), first 24 terms, tail ≤2 z^49/[49(1−z²)]. Log 2 is enclosed identically. Round endpoints outward to 12 decimal places. Every L satisfies |L|<6, so |pL|≤3. With t=2p∈[0,1], expand L exp(tL/2) through degree 20; the total absolute remainder of both spectra is ≤2l·6·27·3^21/21!, using e^3<27. For each coefficient choose its exact rational lower bound from interval powers, subtracting upper bounds for the reference. If c_j are these lower coefficients, the degree-20 Bernstein coefficients of the lower polynomial are b_k=sum_(j≤k) c_j binom(k,j)/binom(20,j). Every b_k exceeds the total remainder (Bernstein basis nonnegative and sums to 1). The minimum margins, shown here rounded, are 1.2868841, 2.3434642, 4.7590779, respectively. Thus every comparison is strict for 0<p≤1/2 by integration from zero.

Only lengths 3,4,5,7 now remain. To eliminate C5 when n≥6, the earlier proof compares C5+C3 with 2C4 by strict majorization of squared magnitudes. Equivalently z5=F5−5F3/3>2e>0, which also eliminates C5+C4 against 3C3 and 2C5 against 2C3+C4. For C5+C7 versus 4C3 the reference support is {1,25}, with strictly more mass at 25, so Section 1 applies. Absolute determinants coincide: det5·det7=125·5=5^4. Thus I(0)=0 and I(s)>0 for all s>0, giving F5+F7>4F3 for 0<p<2. Every occurrence of C5 when n≥6 must coexist with another cycle (after elimination of other lengths), so none survive. This proves the universal reduction to C3,C4,C7.

## 4. Signs and exact thresholds

The comparison z=F7−7F3/3 uses a formal triangle reference with support {1,25} and strictly larger mass at 25. For z−e=F7−F3−F4 the three-point reference has D(9)>0. Their negative signs at p=1/2 and positive signs at p=1 were established in [the earlier theorem](cycle-half-minima-agent2.md), Sections 2–3. One-crossing transfer proves unique roots α,β with 1/2<α<β<1 (e>0 implies the order). Each expression is negative before its root and positive after it throughout (0,2).

For 2e+z=2F4+F7−5F3 the reference is 5C3 and the comparator 2C4+C7. For e+2z=F4+2F7−6F3 the reference is 6C3 and comparator C4+2C7. In each case the reference has strictly larger mass at 25. Their determinant ratios comparator/reference are 15²·5/5^5<1 and 15·5²/5^6<1 respectively, so I(0)<0. The earlier exact half-exponent certificate proves e+2z>0 at p=1/2, z<0 there, hence also 2e+z>0. Unique roots γ1,γ2 lie in (0,1/2), with strict negative sign before and positive sign after each. At γ1, z=−2e implies e+2z=−3e<0, so γ1<γ2. Strict concavity of the power of squared magnitudes implies e>0 as before.

## 5. Integer optimization and equality cases

Write b squares, c heptagons, and t triangles. At fixed n the objective is nF3/3 + be+cz, and 3t+4b+7c=n. Three squares are strictly worse than four triangles, so b∈{0,1,2}. If z≥0, the rules for p≥α follow directly from the earlier proof: when z>e replace every C7 by C3+C4; z=e makes such swaps exact ties; 0<z<e minimize b+c then b; z=0 minimizes b alone. With n≥7j, c=j,b=0 is feasible and all stated cases follow; n8 and n11 are the only orders n≥6 with n<7j. At n8 only 2C4 remains, and at n11 C4+C7 strictly beats C3+2C4 for z<e.

Suppose z<0, with n≥6 outside n8,n11. For fixed feasible b, choose greatest c_b≤floor((n−4b)/7) with c_b≡n−b mod3. Write n=7m+r. Direct residue calculation gives c_b=m−d_b with the following table (negative c_b means infeasible):

| r | d0 | d1 | d2 |
|---:|---:|---:|---:|
| 0 | 0 | 1 | 2 |
| 1 | 2 | 3 | 1 |
| 2 | 1 | 2 | 3 |
| 3 | 0 | 1 | 2 |
| 4 | 2 | 0 | 1 |
| 5 | 1 | 2 | 3 |
| 6 | 0 | 1 | 2 |

Subtract the least nonnegative residue necessary to impose c≡n−b mod3 from floor((n−4b)/7). The baseline b=0 is feasible. For r=0,2,3,5,6 the others are dominated since e>0,z<0. For r=1 the b=1 choice is dominated, whereas b=2 gains one heptagon for cost 2e+z relative to baseline. For r=4 the b=1 choice gains two heptagons for cost e+2z; b=2 is strictly dominated by b=1 (more squares and fewer heptagons). In both exceptional residue cases the potentially advantageous choice is feasible whenever baseline is. This gives exactly the classification at the start, including ties. No competing cycle lengths or infeasible residuals were omitted.

## Replay and status

Run `python sims/cycle-all-p-minima-agent2.py` from the problem directory; only Python standard library is needed. It checks the integer recurrence, rational Diophantine enclosure, constants of the Baker–Wüstholz application, equality and strict determinant signs, and all 63 Bernstein coefficients for the three derivative comparisons. Also run `python sims/cycle-half-minima-agent2.py` for the preceding half-exponent comparisons and endpoint signs. The numerical transition approximations are not proof inputs. The infinite tail depends on the quoted explicit theorem; no exhaustive scan beyond 999 is needed. No independent review or external priority clearance yet. General regular complements of degree ≥3 and unrestricted Q5.2 remain open; no verified original count change.
