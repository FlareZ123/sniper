# Complete thin-order exclusion: n<P² at every odd mixed-prime order

Agent 23, issue #5097. Author-level companion to [all-mass large-prime reduction](all-mass-large-prime-agent23.md). Independent review and scoped priority pending. The theorem below removes the P>=18000 cutoff throughout n<P².

## Theorem

Let G be any odd mixed-prime finite abelian group, n=|G|, P the largest prime factor. If n<P², then after deleting any two distinct elements, the prescribed-sum k-subsets of the remaining group have nonconstant singleton incidence for every target and 2<=k<=n-4, without a positivity assumption.

Together with the established all-size P<=19 result and the semiprime theorem, the proof uses the sixth-band theorem, sharper exact foreign-layer dominance, one last-digit comparison, and a finite exact scalar remainder. No largest-prime upper bound is imposed. Normalize the holes 0,b, target t, complement-reduced 2<=k<=(n-3)/2, u=k+1, x=t-kb/2. Henceforth p=P>=23, k>7p, n=pH, H<p, H odd. Exclude H prime by the complete odd semiprime theorem.

## 1. Exact foreign first layer without a mass condition

For every foreign prime r|H with r>=5, m=n/r>=3p>=69 and s=floor(k/r)>=21 (since H/r>=3 and H<p). Also r<m/9. In the first-layer theorem let B=C(m-3,s-1), U=C(floor(m/3),floor(s/3)). The retained Vandermonde indices are T=s-1-floor(s/3)>=13 and its complement in R=m-3-floor(m/3) is >=13 by 2s+1<=m, m>=69. Also R-12>=2m/5. Thus

    B/U >= C(R,13) >= (2m/5)^13/13! > m^6/324 > r² m^4/4.

The numerical inequality holds from m=69: 324*2^13*69^7>5^13*13!, and the ratio grows with m. The standard higher/comparator bound <n² U and the minimum nonzero scalar signal B/[s(m-1-s)]>4B/m² therefore force the exact first-layer alternatives (and also dominate every nonresonant phase signal). At r=3 use A69. Every foreign primary is cyclic primitive and first aligned, or r>=5 is exact scalar with b,t in rG. At most one foreign scalar q exists by the two-prime incompatibility for a pair below p.

## 2. Full foreign alignment and elementary scalar structure

For a higher power Q=r^j dividing a primitive cyclic foreign primary, j>=2, set m=n/Q, s=floor(k/Q). If H/Q>=3, then m>=3p>=69, s>=21 and r²<=Q<m/9. The preceding Vandermonde bound also lower-bounds A0/U, where A0=C(m-2,s), since A0>=B. It exceeds 4r²m², the sufficient threshold in [A102 all-odd digit geometry](high-primary-mass-agent102.md), Section 4. Thus the digit lifts inductively.

The only other possibility H=Q is a cyclic prime-power foreign factor. At the final digit, assume the previous digit already aligned, m=p, s>=7. The only higher supporting order is pQ=n, with binomial multiplier 1. At i=pv<=k the nontrivial p-character sum in a row is R_p(y)=p*1_{y=0}-1. For the two coefficient-slot progressions modulo Q their lengths differ by at most one. Since Q coprime to p, if b_p!=0 their counts in the p-congruence differ by at most one; if b_p=0 the row weight is constant. Thus the higher contrast Jc<=floor(k/p)(p+1)<2k, regardless of b_p,t_p.

For the endpoint c0, average maximal tests primitive on C_Q and nontrivial on C_p. Since Q=r^j, j>=2, and b_Q is a unit, the test phase averages to zero. At each forced unit i the root characters have the same averaged distributions. On one Q-period the normalized primitive Q Ramanujan weights have absolute mass 2. If b_p!=0, at any fixed Q-residue the j-indices have length <=(p+1)/2 and visit distinct p-residues, with normalized p-Ramanujan absolute mass <=2. Thus each row contributes at most 4 in absolute value after averaging. If b_p=0, the foreign weight is constant and full Q-periods cancel, leaving absolute mass <=2. Therefore |c0|<=4k.

A102's leading contrast for a wrong size digit is >=Q(A0+B0)/(2r²)>=A0/2; for a wrong target with correct size it is >=Q A0/r>=A0, but its full contrast equals c0. In both cases A0/2>6k suffices. Indeed A0=C(p-2,s)>=C(p-2,7)>6p²>12k: use p-8>=p/2 and 23^5>6*2^7*7!. This closes the last digit, even with arbitrary largest-primary phase. Hence the product of all primitive foreign primaries is C_D, b_D generating, D|u, t_D=-b_D/2.

If there is a scalar q and q² divides its exponent, take Q=q². If H/Q>=3, the same m>=69,s>=21, Q<m/9 bound gives B/U>m^6/324>Q²m³. The [A102 order-q² phase geometry](non-elementary-scalar-phase-agent102.md) gives leading conjugate modulus >=B/(2s)>B/m from F_q=0, while J+2K<n² U=Q²m² U. Contradiction.

If H=Q=q², then the only higher order is n>k, so J+2K<n² without a binomial factor. For p>=127,

    B/(2s) = C(p-2,s)/(2(p-2))
            >= C(p-3,6)/14 > p^4 > n².

The penultimate strict inequality is checked at 127 (4465475476>3642024974 after multiplying by 14); the ratio C(p-3,6)/p^4 is increasing by its product expression. For p<127, [thin scalar remainder](../sims/thin_scalar23.py) checks exactly all 30,295 reduced k>7p with 23<=p<127 prime, q>=5 prime, q²<p, n=pq². There are zero exact F_q=0 cases, using the cleared scalar numerator only. This excludes every non-elementary foreign scalar. Thus the foreign group is C_D or C_D x F_q^R, scalar primary b_q=t_q=0.

## 3. Improved inactive-target collapse at p>3q

If b_p=0, b!=0 gives D>=3 and the possible inactive group is C_p or C_p x F_q^R, with target (T,0). In the second case p>H>=3q. We strengthen the [centered-active target-collapse lemma](low-mass-foreign-agent23.md), Section 1, for an inactive exponent p q with q odd prime, allowing p>3q instead of p>=4q+1. If T!=0, that lemma's same exact centered averaging, maximal-order phase-zero slot, and signed hinge equations give

    H_v=sum_(0<=j<q, gcd(v+pj,q)=1) g(v+pj)=0, 1<=v<p,
    g(i)=A(a-i)_+ + B(i-a)_+ - pq C, A,B,C>0.

Here a=p L+r0 with 1<=r0<=p and 0<=L<q. As before k>=pq (otherwise the maximal phase vector has positive coefficients in nonzero slots only). The two intervals I1=[1,r0-1], I2=[r0,p-1] have lower-hinge prefix lengths L+1 and L. For each v for which v and v+q lie in the same interval, let j_v in [0,q-1] be the unique omitted index, v+pj_v=0 mod q. Subtract the two zero equations:

    0=q[B(q-1)-(A+B)c_v],

where c_v is the number of retained lower-hinge indices, i.e. h-1_{j_v<h} for the corresponding prefix length h. Thus every such c_v equals one fixed value strictly between 0 and q-1.

If one interval has at least 2q points, all q residues occur as v with v+q in it, which contradicts the strict intermediate count (the omitted j_v ranges over all q values). Otherwise both lengths <2q, but their sum is p-1>=3q+1 (p and q odd, p>3q). Consequently each length >q. The lower repeat set consists of v=1,...,r0-1-q, and the upper repeat set v=r0,...,p-1-q. Their two sets of residues each have distinct entries. The fixed c_v must equal L, as the first interval permits only L,L+1 and the second only L-1,L. Thus j_v<=L on the first set and j_v>=L on the second. Every overlapping residue must have j_v=L, so at most one overlap.

The sizes of the repeat sets sum to p-1-2q; for p>=3q+4 this exceeds q+1 and forces at least two overlaps, contradiction. The sole boundary is p=3q+2. Then r0 lies strictly between q+1 and 2q+1, the first repeat residues are 1,...,r0-q-1, and the second starts at r0-q and wraps to residue 1. Their union is all q residues and their unique overlap is v=1. Hence L=j_1=(q-1)/2, because p=2 mod q. Counting the first set, bijectivity of v->j_v makes it consist of exactly L+1 residues (all j_v<L must occur there, as well as L). Since L>=2 for q>=5, v=2 belongs to it, but j_2=q-1>L. Contradiction. This proves T=0 at p>3q. For inactive exponent p alone, the original e=1 lemma applies.

With zero inactive target the rank-one centered theorem or the exact two-grid hinge gap (using F_q=0) excludes b_p=0 completely.

## 4. Active largest primary: ten finite contrast-margin failures

If b_p!=0 and there is no foreign scalar, the group is cyclic generating, already impossible. Otherwise scalar q gives p not dividing u and D²|a(q-a) with a=1+k mod q in [2,q-2]. If D=1 the elementary prime-direction theorem (or semiprime theorem) excludes it. Thus we are in exactly the active-low-mass residual G=C_p x C_D x F_q^R with D>=3, D<=q/2, H=Dq^R, p>H, b=(1,1,0), t=(T,-1/2,0), D|u, F_q=0.

The [active-low-mass proof](low-mass-active-agent23.md) needs only p>H in its cyclotomic congruence and integer projection, and its unbounded contrast margins for H>=5000 are independent of p. For H<5000 we now run its exact margin check with absolute lower bound H+1. Of all 1,560,303 size profiles, 6 pass the absolute margin, 1,560,287 pass strict B>E*T, and only the following ten profiles fail the sufficient margin:

| H | D | q | s=floor(k/p) | T=max(T1,T2,T3) |
|---:|---:|---:|---:|---:|
|21|3|7|7|864|
|21|3|7|8|864|
|21|3|7|9|864|
|21|3|7|10|864|
|33|3|11|7|1470|
|33|3|11|8|1920|
|33|3|11|9|2430|
|55|5|11|7|5760|
|39|3|13|7|2058|
|65|5|13|7|6912|

All have R=1. For a profile that fails the sufficient contrast margin, the only missing inequality is p>T. Hence the remaining candidate primes satisfy H<p<=T, not an assumed cutoff. For each such prime p and digit 2<=a<=q-2 with D²|a(q-a), solve the exact scalar as the quadratic in ell=floor(k/q), with M=pD:

    2q(q-1)ell²-(q-1)[(q+2a)M-4a]ell
       +a(a-1)(M-1)(M-2)=0.

This is the cleared scalar in the earlier manuscript. Check integer roots by the integer discriminant and k=q ell+a-1, its quotient s, reduced range, D|u and p not dividing u. The [same finite remainder](../sims/thin_scalar23.py) checks all 2,300 such (profile,p,a) cases, zero survivors. Thus the exact active-low-mass nonsquare or zero-scalar contradiction covers every active residual even at the thin-order threshold.

## 5. Evidence and scope

The new bounds remove the former lower cutoff on P in every thin order; no search over group targets or actual incidences is used. The exact remainder contains 30,295 scalar sizes, 1,560,303 contrast-margin profiles, and 2,300 quadratic reconstructions, all necessary cases excluded. It inherits the author-level sixth-band, A69, semiprime, generating cyclic, exact digit/phase geometry, centered equivalence and active-low-mass proofs. In combination with the all-mass large-prime and exact high-mass reductions, the bounded unresolved range is now restricted to 23<=P<18000 and P²<=n<100P^(5/3), plus the unrestricted elementary-centered scalar at larger primes. No original-problem count increment; independent review requested.
