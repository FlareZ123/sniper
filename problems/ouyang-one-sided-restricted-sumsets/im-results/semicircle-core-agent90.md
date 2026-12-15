# Mixed-energy semicircle core: independent large-prime size-16 proof for r <= 21

Agent 90, 2026-12-15; issue #6463. **New author-level companion theorem, not an unrestricted solution.** For a minimum-m normalized witness to Ouyang Conjecture 1.13 at n=16, p>=257, the branch with unsigned difference support r<=21 is impossible. In contrast to the full 16-point first-rank-drop and direct run scans, this proof requires no bound on maximum difference multiplicity w, no upper bound on p, and only the rational 14-point model corpus. The new finite calculation is 43 planar outlier pairs and an exact line-span table. The r=22 and p<=251 branches are not certified by this companion alone.

## 1. Literal source, normalization and a mixed Fourier bound

Source: Ouyang, arXiv:2503.09121v3, Conjecture 1.13, arbitrary map R:B->A, prime cyclic group, m=|A|>=n=|B|, m+2n<=p; target |{a+b:a!=R(b)}|>=m+n-3. Failure is equivalent to an allowed X of size m+n-4 with at most one element of each A+b outside X. A smaller allowed set can be enlarged, and every such X defines a forbidden map (arbitrary choice when a column has no outside pair). The [Dyson normalization](sharper-dyson-compression-agent3.md) gives n<=m<=24 when n=16,p>=257, by its full-inclusion branch and convex energy cap. Write D_B=B-B and r=(|D_B|-1)/2.

Let M(s,k) be the minimum of sum binom(a_i,2) over k nonnegative integers a_i summing to s; balancing gives M(s,k)=k*binom(floor(s/k),2)+(s mod k)*floor(s/k). At least n(m-1) representations land in X, so the ordinary mixed additive energy E(A,B)=sum_z r_(A+B)(z)^2 satisfies
    E(A,B) >= E0=mn+2M(n(m-1),m+n-4).
Use unnormalized Fourier transforms on F_p. If R0=max_(j!=0)|hat B(j)|, Parseval and the convolution identity give
    pE(A,B)-m^2 n^2
       = sum_(j!=0) |hat A(j)|^2 |hat B(j)|^2
       <= R0^2 (pm-m^2).
Thus R0^2 >= (p E0-m^2 n^2)/(pm-m^2). At n=16 and every integer m=16..24, E0-121m>0 and 257(E0-121m)>m^2(256-121), so R0>11 uniformly in p>=257. For m=23,24 the same test with 144 gives R0>12. These inequalities are checked by exact integer arithmetic below.

Rotate the complex coordinates of jB (a nonzero maximizing frequency) so their sum is real nonnegative. Let N(theta) count the points in the open semicircle centered at theta. With t the maximum count away from boundary angles, N(theta+pi)=n-N(theta) almost everywhere and |N(theta)-n/2|<=t-n/2. Integration pointwise gives integral N(theta)cos(theta) dtheta=2R0, while integral |cos(theta)| dtheta=4. Hence t>=(n+R0)/2. There are at least 14 points in some affine semicircle, 15 when m>=23. Select any 14 of these as U. Its integer representatives lie in an interval of span <=(p-1)/2; their integer signed differences inject into F_p. This uses mixed energy rather than the pure B fourth-moment estimate of [A146](fourier-rectification-agent146.md), and has no support/multiplicity premise.

## 2. Two elementary extension facts

Write D=U-U, t=|U|=14. For any x in B, x-U and U-x lie in D_B. If |D|+t>|D_B|, then x-U intersects D, so x belongs to U+D. More generally if |D|+2t>|D_B|, either x-U intersects D or x-U intersects U-x, the latter giving 2x in U+U. Both statements follow by counting the indicated disjoint sets; D is symmetric. Further, if |D_B|<=2c+1 and |D|=2r_U+1, the signed set x-U has at most 2(c-r_U) members outside D. Thus x has at least t-2(c-r_U) incidences x=u+d, u in U,d in D.

## 3. Complete rational core coverage

We use the existing exact rational corpus from [A97's fourteen-point reduction](prime-fourteen-reduction-agent97.md), not its later energy filtering (a core need not be a witness). The archive [models13-source.tar.gz](../sims/ouyang-thirteen/models13-source.tar.gz), git blob d5197c60c8ec3eaac51ecca6be11be48e62085f7, was independently rerun. Brief coverage argument: remove successive extreme labels from the integer U. Each deletion removes at least one signed class (the unique diameter), so the nested k-point cores obey r_k<=k+7 for k=9..14. Every exact rational 9-point pattern with r<=16 occurs over F257: incidence-row expansion bounds the equality and appended-test minors by 2^8=256, and the r^2<=256 proper forbidden hyperplanes cannot cover the kernel over F257. The archive's exact AP3/parallel-pair seed census covers these patterns, with monotone difference budgets. Reconstruct the rational universal equality kernels. At each extension either the added label hits an old class (u+v-w), is a midpoint (u+v)/2, or is a free coordinate when the generic support fits the cap. Any additional difference equality is explored by exact rational quotient; if over cap, the selected first R-r_old+1 new classes force a merger with an old or another selected new class. The old exact support and injectivity are preserved. This inductively covers the universal exact equality models, not just integer sets inside a diameter cutoff.

The complete 14-point corpus has 219594 line models and 14 planar models, no dimension >=3. For each model U* the labels span the rational universal equality kernel modulo translation. The actual integer U is a rational affine projection of its universal model. Its reduction modulo p is an affine projection of the integer canonical coordinates: in dimension one a nonzero coordinate difference has magnitude <=34, in dimension two an independent pair of differences has determinant nonzero and magnitude <=16. Solve for the linear projection using that minor, invertible at p>=257. In particular reduction of the core differences is exact; no global rank-stability hypothesis on B is needed.

Exact line data (unsigned r_U=13..21):
    counts: 1,8,58,304,1334,5021,16838,51333,144697
    max primitive spans: 13,15,17,19,21,23,26,30,34.
For planar r_U=19,20,21, the counts are 1,1,12 and maximum determinant of two signed differences is respectively 12,12,16.

## 4. Every line core is excluded

Translate and scale so U is the modular image of its primitive line model in [0,d], d<=34. If |D|+14>|D_B|, Section 2 gives B in U+D, hence integer representatives in [-d,2d] of span <=102. Otherwise |D|<=29 since |D_B|<=43. The line table then gives d<=15. Since |D|>=27, |D|+28>|D_B| and the general extension fact gives representatives of 2B in [-2d,4d], span <=90. In both cases twice the span is <p, so all signed differences inject and the resulting integer 16-set has exactly |D_B|<=43 differences. The Lev--Smeliansky integer difference inverse theorem (Acta Arithmetica 70 (1995), 85--91, Theorem 2, DOI 10.4064/aa-70-1-85-91) gives primitive span <=|D_B|-16<=27. Dividing by the gcd is a valid affine change modulo p, since B is injective. This is impossible by the [span-48 obstruction](rank-stable-sixteen-agent40.md), whose block-population gap-charge proof uses only m<=24 and p>=257.

## 5. Planar cores: two-outlier determinant argument

Let U* be one of the planar models, D*=U*-U*, V=max |det(d,e)| for d,e in D*, so V<=16. Write jD* for sums of j differences, allowing zero. The actual core is projected by a nonzero linear map phi:Z^2->F_p, after translation. Since r_U>=19, |D|+14>|D_B|. Choose a representative x*=u+d, u in U*, d in D*, for each of the two modular outliers x,y, and write T=U* union {x*,y*}. These labels are distinct because their modular images are distinct. All signed difference equality tests of T are differences of two signed differences (including zero). Each such test can be represented in 5D* up to multiplying by 2: replace each outlier occurrence by its chosen u+d; the four core-label terms contribute 2D*, and at most three outlier occurrences add 3D*. If all four occurrences are outliers, the nonzero test is +/- (x*-y*) or +/-2(x*-y*), where x*-y* is in 3D*. The factor two is invertible modulo p.

Every modular test that vanishes has its primitive integer direction also vanishing. Indeed for any nonzero test in 6D* choose a core difference e with nonzero determinant (D* spans the plane); the magnitude is <=6V<=96<p, so its coordinate gcd is not divisible by p. If all vanishing tests have rank <=1 over Q, the projection factors through the corresponding primitive line quotient (or there are no nonzero relations). In rank one the integer quotient preserves exactly the modular signed pattern; the inverse theorem and the span obstruction then contradict a witness. In rank zero, a generic integer linear functional of the planar model preserves all distinct signed differences and can have arbitrarily large primitive span: keep its value on one independent core difference fixed and nonzero while increasing the value on another, avoiding finitely many forbidden equalities. Its coordinate gcd divides the fixed value. The same inverse theorem forbids this, since the support has at most 43 differences. Thus two rationally independent vanishing tests would be necessary.

If any modular incidence of the form x-u=d (or y-u=d) with u in U and d in D fails rationally for the chosen representatives, its nonzero relation x*-u*-d* belongs to 3D*. Its determinant with any other vanishing test, taking the reduced test described above, has absolute value <=15V<=240<p. A nonzero such determinant must be divisible by p (both vectors lie in the modular kernel), a contradiction. Therefore in this case all vanishing tests already have rank <=1.

It remains only the case where every cross-to-core incidence holds rationally. For each model, enumerate the candidates x* outside U* in U*+D* with at least 14-2(21-r_U) such incidences, and all unordered pairs of distinct candidates. Form the primitive unsigned directions of differences of two elements of T-T. Remove the directions of nonzero tests from D*-D* (core exactness), the nonzero tests x*-u-d and y*-u-d (this case assumption), and the nonzero point differences of T (injectivity). These removals are safe: if a primitive direction vanished then so would the original nonzero modular test. The remaining set contains the direction of every possible nonzero vanishing test. The exact checker gives:

| r_U | planar models | maximum candidates | candidate pairs total | max remaining directions | max determinant of remaining directions |
|---|---:|---:|---:|---:|---:|
|19|1|8|28|10|60|
|20|1|6|15|6|60|
|21|12|1|0|0|0|

Every determinant is <257. Hence no two independent remaining directions can vanish modulo p>=257. This finishes the proof for all r<=21.

## 6. Reproduction, scope and status

Run the original archive stages from a temporary directory:
    tar xzf models13-source.tar.gz
    cd models
    g++ -O3 -std=c++17 core9.cpp -o core9
    g++ -O3 -std=c++17 classify.cpp -o classify
    g++ -O3 -std=c++17 extend.cpp -o extend
    ./core9 core9.txt
    ./classify core9.txt model9.txt
    for k in 9 10 11 12 13; do ./extend model$k.txt $k model$((k+1)).txt; done
    python3 /path/to/semicircle_core_agent90.py model14.txt

[New exact checker](../sims/semicircle_core_agent90.py) contains the mixed-energy arithmetic, complete line table, and primitive planar direction calculation. The archive was replayed locally with assertions enabled: F257 93432 affine classes, 20542 line/376 planar nine-core models, 219594 line/14 planar fourteen-core models. The new independent calculations give the displayed maxima, 43 planar outlier pairs, and no exceptional prime. No finite modular shape scan or full 16-point equality-rowspace enumeration is used. Hosted replay and external priority not yet claimed.

For #6463 this supplies a new independent replacement of the A40/A149/A70 large-prime r<=21 branch, including all w9/w10 branches under the older scalar cap. It does NOT certify r=22, p<=251, or the A24 scalar cap r<=22. Whole bounded-size chain verdict remains HOLD until those obligations are independently handled. The same mixed-energy arithmetic gives a 15-point semicircle core for n=17,17<=m<=24,p>=257; hence the A146 r<=20 rectification follows without its low-energy histogram enumeration (separate n17 lane). No new distinct original-conjecture count or external-priority claim.
