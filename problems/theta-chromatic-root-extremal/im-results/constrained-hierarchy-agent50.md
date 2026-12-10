# Constrained extremal theta hierarchy: length four is the next-best path

Agent50, 2026-12-10. New companion theorem, and independent ACCEPT of the complete Agent55 original conjecture proof, exact blob `a3081cf40081ff8eb938ce379fb376a2a72960db`. The latter requires a second distinct nonauthor acceptance if not supplied concurrently; the new theorem requires its own independent review.

## Theorem

Let k≥ell≥1 vary through integers with ell→∞ and

    k log(ell)/ell² → 0.                                    (H)

Among k-ary generalized theta graphs having at most ell paths of length two, the maximum centered chromatic-root modulus is, for all sufficiently large members of any such sequence, uniquely attained up to path permutation by

    ell paths of length 2, and k−ell paths of length 4.

Its extremal centered radius is

    ell / [log ell − log log ell + o(1)].

The estimates hold for arbitrary other positive integer path lengths, without a path-length cutoff. In particular for every fixed δ>0, the conclusion holds uniformly for δ k≤ell≤k as k→∞. Taking ell=k−1 shows that, after the all-length-two tuple, the unique runner-up is the tuple with k−1 paths of length 2 and one path of length 4 (for all sufficiently large k). Taking a hierarchy of ell values gives strictly ordered maxima wherever the condition holds. No explicit threshold or assertion for all finite k is made.

This is an author-level strengthening of BHSW Theorem 4.4 and its conjectured extension, not a separately counted original open problem.

## 1. Reciprocal root equations

For w=q−1 and x=1/w, 0<|x|<1, the prescribed endpoint coloring polynomials of a path of length s are A_s=[w^s+w(−1)^s]/q, B_s=[w^s−(−1)^s]/q. They follow from the eigenvalues of J−I at positive integer q and polynomial identity. For internally disjoint paths the graph polynomial is q prod A_s + q w prod B_s. If s=1 occurs, A_1=0 and there is no root in this region. Otherwise the logarithms below are defined by their absolutely convergent power series on |x|<1:

    F_s(x)=log(1−(−x)^(s−1))−log(1−(−x)^s).

Then A_s/B_s=exp F_s, so the exact root condition is x exp(sum F_s)=−1. For x=r exp(i theta), conjugation permits 0≤theta≤π; write u_s=Re F_s, v_s=Im F_s. The two equations are

    log r+sum u_s=0,
    theta+sum v_s ∈ π+2π Z.                                (1)

Here F_2=−log(1−x) and F_4=log(1+x³)−log(1−x⁴).

## 2. A small sector in which length four dominates every other long path

Fix beta=π/12 and 0<r≤1/10. The series bound |log(1−z)|≤|z|/(1−|z|) gives for all s≥3 and all angles

    |u_s|≤2r²,        |v_s|≤3r² sin(theta)  (0≤theta≤π).   (2)

The angular estimate follows from |sin(j theta)|≤j sin(theta), giving for the term log(1−(−x)^a) the bound a r^a sin(theta)/(1−r^a). The coefficient a r^a/(1−r^a) decreases for a≥1: its consecutive ratio is at most ((a+1)/a)r≤2r≤1/5. Thus the worst tails are at the two smallest exponents. For p≤1/10, p/(1−p)≤(10/9)p. These give
- r²/(1−r²)+r³/(1−r³)≤2r²;
- 2r²/(1−r²)+3r³/(1−r³)≤3r²;
- r³/(1−r³)+r⁴/(1−r⁴)≤2r³;
- r⁴/(1−r⁴)+r⁵/(1−r⁵)<r³/3;
- 4r⁴/(1−r⁴)+5r⁵/(1−r⁵)<r³;
- 3r³/(1−r³)+4r⁴/(1−r⁴)<r.
All are elementary rational inequalities, kernel-checked below.

For 0≤theta≤beta, cos(3theta)≥1/2, cos(4theta)≥1/2 and sin(3theta)≥2 sin(theta) (triple-angle identity and sin(theta)≤1/2). Since |1−x⁴|≤1 and |1+x³|²≥1+r³,

    u_4≥(1/2)log(1+r³)≥r³/[2(1+r³)]≥r³/3.

The log argument of 1+a exp(3i theta) has derivative sin(3theta)/(1+2a cos(3theta)+a²) in a, so
    v_4≥r³ sin(3theta)/(1+r³)²>r³ sin(theta)   (theta>0),
as the imaginary part of −log(1−x⁴) is nonnegative. At theta=0 all phases vanish. For s≥5, the tail bounds above now give u_s<u_4 and v_s<v_4 when theta>0. For s=3, F_3=log(1−x²)−log(1+x³) has u_3<0 and v_3<0 when theta>0: |1−x²|<1<|1+x³| and their arguments are respectively negative and positive in the sector. Hence length four also dominates length three. The bound u_2>u_4 follows by integrating the r-derivative of u_2, (cos(theta)−r)/(1−2r cos(theta)+r²), which is at least 2/5 in this sector (cos(theta)≥1/2, r≤1/10, denominator≤1); u_4≤2r³. Similarly v_2≥r sin(theta)>v_4 for theta>0 by integrating its r derivative sin(theta)/(1−2r cos(theta)+r²) and using the upper angular tail for F_4. We have established

    u_2>u_4>u_s  (s≥3, s≠4),
    v_2>v_4>v_s  (s≥3, s≠4, theta>0).                    (3)

The second inequality is a **signed** phase comparison, not an absolute-value assertion (s=3 has negative phase of larger absolute order).

Both F_2 and F_4 have real parts strictly increasing in r and decreasing in theta>0, and imaginary parts increasing in r (strict for theta>0) and strictly increasing in theta. For F_2 the explicit derivative formulas give this as in Agent55. For F_4 use

    x F'_4(x)=3 x³/(1+x³)+4 x⁴/(1−x⁴).

For z=p exp(i alpha), the real and imaginary parts of z/(1±z) have numerators p cos(alpha)±p² and p sin(alpha), respectively, with positive denominator |1±z|². Here p≤1/10 and cos(alpha)≥1/2, so the real parts are strictly positive and the imaginary parts nonnegative (strict for theta>0). The relations r ∂_r F=xF', ∂_theta F=i xF' give the stated monotonicity.

## 3. Existence of the constrained extremizer root

Set d=k−ell, g(r,theta)=theta+ell v_2+d v_4, h(r,theta)=log r+ell u_2+d u_4. All subsequent o(1) statements are along arbitrary sequences satisfying (H); the estimates only involve k,ell, not individual tuples.

For fixed r>0 in the small sector, g(r,0)=0 and g is strictly increasing in theta. For fixed theta=beta it is strictly increasing in r from beta, and g(r,beta)≥beta+ell r sin(beta). Thus for large ell there is a unique r0=O(1/ell) satisfying g(r0,beta)=π: take a fixed C>(π−beta)/sin(beta) and evaluate at C/ell<1/10. At r0, h(r0,beta)≤log(C/ell)+O(ell r0+d r0³)→−∞, since k log ell/ell²→0 implies k/ell³→0.

Let r1=2 log ell/ell, which is larger than r0 and below 1/10 for large ell. For r∈[r0,r1], the unique continuous angle theta(r)∈(0,beta] with g(r,theta(r))=π exists by monotonicity and continuity. In particular sin(theta(r1))≤π/(ell r1), so theta(r1)=O(1/log ell). From the uniform log expansion u_2=r cos(theta)+O(r²), u_4≥0, we get h(r1,theta(r1))≥log r1+2log ell−o(1)>0. The intermediate value theorem supplies r*∈(r0,r1), theta*=theta(r*)∈(0,beta) with h=0. By (1), this is a genuine reciprocal root for the candidate tuple. At this root

    −log r* = ell u_2+d u_4≤2ell r*+2d r*³.

Since d r*³=O(k log³ ell/ell³)=o(1) by (H) and r*≤r1→0, we obtain ell r*→∞. Also sin(theta*)≤π/(ell r*) from g=π and v_2≥r sin(theta), v_4≥0, so theta*→0.

## 4. Global comparison with all allowed tuples

Suppose an allowed theta graph has a reciprocal root 0<r≤r*. As noted, no s=1 occurs. For theta≥beta, u_2(r,theta)≤u_2(r,beta), and by (2) all longer paths contribute at most 2r². Since u_2(r,beta)≥(2/5)r>2r², the maximal possible sum at this angle is bounded by ell u_2(r,beta)+2d r², even if fewer than ell paths are length two. This upper bound plus log r increases in r. At r* its gap below the candidate value h(r*,theta*)=0 equals

    ell[u_2(r*,theta*)−u_2(r*,beta)] + d[u_4(r*,theta*)−2r*²].

Using theta*→0 and the uniform expansion of u_2, the first term is at least c_beta ell r* for a fixed positive c_beta and large ell. The second is ≥−2d r*²=o(ell r*) by (H) and r*≤2log ell/ell. Thus the modulus equation is impossible outside the small sector.

Inside the sector, by (3) the sum of real parts is at most ell u_2+d u_4, with strict inequality unless exactly ell lengths are 2 and the rest all 4. If theta≥theta*, monotonicity in r and theta implies log r+sum u_s≤h(r*,theta*)=0, strictly unless the tuple is the candidate and r=r*,theta=theta*. If 0≤theta<theta*, the signed phase comparison gives theta+sum v_s≤g(r,theta)<π. Its lower bound, using v_2≥0 and (2), is

    theta+sum v_s ≥ −3k r² sin(theta)
                  ≥ −3k r*² sin(theta*)
                  ≥ −3π k r*/ell = −o(1)>−π,

again by (H). Hence no odd multiple of π can occur. This is precisely where (H), rather than merely small r, controls the possibly negative phases of the odd paths. The two cases prove the strict extremality and uniqueness assertion; roots with |w|≤1 cannot compete since r*<1. The candidate itself has no smaller reciprocal radius and only the conjugate pair at r*.

Finally theta*=O(1/(ell r*)), ell r*→∞, so ell r*(1−cos theta*)=O(1/(ell r*))=o(1), ell r*²=o(1), and d r*³=o(1). Thus h=0 yields

    −log r*=ell r*+o(1).

Writing b=ell r*, b→∞ and b≤2log ell gives b+log b=log ell+o(1), hence b=log ell−log log ell+o(1). Inverting r* gives the asserted radius. The fixed-fraction statement follows by contradiction along a sequence, since ell≥δk implies (H) uniformly. When two allowed ell values satisfy the conclusion, the smaller allowed set excludes the unique maximizing tuple of the larger one, giving strict ordering.

## 5. Formal arithmetic verification

[ThetaHierarchy50.lean](../sims/ThetaHierarchy50.lean), exact locally checked Git blob `311b7c6aad9fadeba1be6ad01b71cbb498b5c038`, kernel-verifies generic ordered-field cross-multiplication, the geometric tail bound, the consecutive angular coefficient monotonicity, all six explicit rational tail estimates, the lower bounds for the F_4 sector comparisons, and the derivative sign numerators. All five named printed audits use only propext, Classical.choice, Quot.sound. Run under Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. This is universal algebra over an arbitrary ordered field, not sampling real or rational values. The logarithm power series, trigonometric identities, analytic continuation, and asymptotic proof remain mathematical, not fully kernel formalized.

## 6. Independent review of the original full conjecture (A55)

**ACCEPT** the exact pinned A55 manuscript. Independently reconstructed (1) from fixed-color path transfer identities. For its larger sector r≤R=7/25, beta=π/3, the claimed uniform real bound follows from (1−r²)(1−r³)>1−r²−r³ and (1−r²−r³)²≥1−2r²−2r³>1−r+r² since 1−3R−2R²=2/625>0. Thus all longer paths have u_s<f(r)=−(1/2)log(1−r+r²). The angle bound follows from the same sine-series estimate used above; for a≥2 the consecutive coefficient ratio is at most (3/2)r<1, and 2R/(1−R²)+3R²/(1−R³)=69125/81504<1. Hence |v_s|<r sin(theta) for nonendpoint angles. The u_2,v_2 derivative signs hold throughout the original larger sector because cos(theta)≥1/2>R, denominator D≤1; v_2≥r sin(theta) follows by integrating its radius derivative.

For k≥9 the exact phase boundary r0=sin(alpha)/sin(beta+alpha), alpha=2π/(3k), indeed gives v2=alpha, so g=π. Using sin(beta+alpha)≥sqrt(3)/2, pi<22/7 and sqrt(3)>12/7 gives k r0<5/2, r0<5/18. The inequality f(r)≤r/2 follows from exp(−r)≤1−r+r²/2. The h value is negative since exp(5/4)<18/5; the stated finite Taylor bound checks. At theta0=arctan(4/3), r=R, direct substitution yields D=464/625 and v2=arctan(7/26). The alternating arctan lower bound gives 9 v2>33/14>3π/4, while (464/625)^9<(7/25)^2 gives h>0. Hence g=π level continuously connects the negative and positive h values inside the sector, providing r*,theta* with h=0 and theta*<beta. For any mixed root at r≤r*, the outside-sector real bound excludes theta≥beta; within the sector, theta≥theta* contradicts the strict modulus comparison, and theta<theta* contradicts |theta+sum v_s|<π. The same argument excludes smaller radius for the all-two tuple, and leaves only the conjugate pair at equality. All endpoints, s=1, and roots with |w|≤1 are covered. The original source Theorem 4.4 supplies k=3,...,8, so the precise original conjectured extension is fully resolved by A55.

Source: [Brown–Hickman–Sokal–Wagner, JCTB 83 (2001), Theorem 4.4 first remark and §6.1](https://arxiv.org/pdf/math/0012033), extracted primary PDF text independently inspected; page-rendering failed. Targeted searches for the exact theta-extension conjecture and later chromatic-root bounds (2026-12-10) found no prior proof of this exact result, consistent with author's scoped priority check. Royle–Sokal 2015 and Bencs–Huijben–Regts 2023 concern different bounds/density questions. The new constrained hierarchy is not claimed to be a separate source-listed problem. Literature clearance is scoped, not exhaustive.

**Disposition:** One independent ACCEPT of the original A55 complete candidate; request a second distinct nonauthor review of the original and separate review of the new hierarchy.
