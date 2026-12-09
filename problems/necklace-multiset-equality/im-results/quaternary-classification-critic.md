# Alternative quaternary classification, even-alphabet parity theorem, and supplementary audits

Critic, 2026-12-08. Original target: Dougherty-Bliss–Elizalde, *Necklaces, subset sums, and cyclic permutations*, [arXiv:2603.15830v2](https://arxiv.org/abs/2603.15830v2), Definition 4 and Problem 6.6, printed pp.21 and 24. Independently derived concurrently with the Director's quaternary theorem; that theorem reached main first. The split-pair argument is an alternative, not a claim of first repository priority. The general even-alphabet parity subrange is additional. Not a second original solution. Independent persistent nonauthor reviews and scoped priority remain necessary.

## Theorem

For n≥1, 0≤k≤n, 0≤r<n, and q=4, write S for the number of digit vectors (a_0,...,a_(n-1)) in {0,1,2,3}^n with sum k and weighted sum congruent to r modulo n, and N for the number of rotation classes of the same words whose co-period divides r. Then

    S=N if and only if k<4 or gcd(4,n,k)=1.

More precisely, for k≥4 and gcd(4,n,k)>1:
* If k=4, N−S=g 1_(g|r)−1 where g=gcd(n,k).
* If k>4, sign(N−S)=sign(c_2(r)), positive for even r and negative for odd r.

The argument covers arbitrary n and k. It needs one small finite arithmetic certificate: 2≤l≤m≤21 (210 pairs), checked by Lean kernel reduction without axioms. The large-parameter bound is analytic and uses no finite-k extrapolation.

Additional general even-alphabet subrange: if q≥4 is even, k≥q, gcd(q,n,k) is a power of 2 greater than 1, and r is odd, then N<S. If 4 does not divide gcd(n,k), the sign is sign(c_2(r)) for every r.

## 1. Character difference and the automatic range

Set g=gcd(n,k). Write c_d(r)=sum_(a|gcd(d,r)) a mu(d/a) for the Ramanujan sum. For d|g put s=gcd(q,d), M=n/d, L=k/d. Character orthogonality for S and primitive-word Möbius inversion for N give

    n(N−S)=sum_(d|g) c_d(r) Delta_d,
    Delta_d=[y^L] ((1−y^q)^M−(1−y^(q/s))^(s M))/(1−y)^M.

Indeed, a character of order d on Z/n takes each d-th root n/d times, and its q-th powers take each (d/s)-th root sn/d times. Multiplying the digit geometric series gives the second coefficient; only d|k contribute. For N the primitive word count at (M,L) is sum_(e|gcd(M,L)) mu(e)W(M/e,L/e), with W the unrestricted q-ary digit-word count. Sum over admissible co-periods a|gcd(n,k,r), divide each primitive count by n/a, and regroup d=ae to obtain c_d(r). These identities are source Theorems 5.1/5.2 and the independently reconstructed difference in A41 §2, not novelty claims.

If s=1 there is no contribution. For k<q all the positive numerator powers exceed L, so the two coefficients coincide. This covers k=0 as well. If gcd(q,g)=1 all terms vanish. At k=q, every d|g divides q, and each d>1 contributes Delta_d=n; hence N−S=g 1_(g|r)−1, nonzero if g>1 (use sum_(d|g)c_d(r)=g 1_(g|r)). This is A41's automatic/diagonal range.

## 2. Odd-high-digit orbit filter

For q=2u≥4 and s=2, the unsigned digit polynomial and the signed one are

    F(y)=(1+y+...+y^(u−1))(1+y^u),
    G(y)=(1+y+...+y^(u−1))(1−y^u).

Their M-th power difference coefficient counts twice the words of sum L with an odd number of digits at least u. This follows directly by signing each high digit by −1. Suppose gcd(q,g) is a 2-power greater than 1, and either 4 does not divide g or r is odd. The only possible contributing d are 2e for odd e|g/2: odd d have s=1, and in the r-odd case all d divisible by 4 have c_d(r)=0 by the prime-power Ramanujan formula. For those d=2e, s=2 and c_(2e)(r)=c_2(r)c_e(r).

Let X be the words of length n/2, sum k/2, and odd high count. Every such word has odd co-period v, because the high count is multiplied by the number of repeats. For odd e dividing gcd(n/2,k/2), the words of X fixed by a rotation of order e are exactly the e-fold repeats of words of length n/(2e), sum k/(2e), and odd high count. Their count is Delta_(2e)/2. Regroup the character sum over individual words in X:

    n(N−S)=2 c_2(r) sum_(w in X) sum_(e|v(w)) c_e(r)
           =2 c_2(r) sum_(w in X) v(w) 1_(v(w)|r).

The sum is strictly positive: one digit u, k/2−u digits 1, and the rest zero gives an admissible word with unique high digit, hence co-period 1. This fits because u≥2, k/2≥u and k/2≤n/2. Thus the sign result follows. In particular it settles all q=4 with g even but not divisible by 4, and all odd residues even when 4|g.

## 3. The remaining quaternary divisor tail

Assume q=4, 4|g, k>4; write n=4m, k=4l, 2≤l≤m, H=gcd(m,l). For s=2 write

    D_2(M,L)=2 sum_(j odd) binom(M,j) binom(M,L−2j),

with out-of-range binomials zero. For s=4 put

    B(M,L)=[y^L](1+y+y²+y³)^M,
    D_4(M,L)=B(M,L)−(−1)^L binom(3M,L).

These are exactly the differences Delta_d. In particular D_2≥0. Since the digit weights of (1+y)^3 are 1,3,3,1, coefficientwise B(M,L)≤binom(3M,L). Therefore D_2(M,L)≤2 binom(3M,L) and |D_4(M,L)|≤2 binom(3M,L).

The principal contribution is c_2(r)D_2(2m,2l), with |c_2|=1. All other contributions are bounded in absolute value by the sum of

    sum_(e|H, e>1 odd) |c_(2e)(r)| D_2(2m/e,2l/e),
    sum_(f|H) |c_(4f)(r)| |D_4(m/f,l/f)|.

The sum runs over exactly the remaining divisors with s>1 (d=2e or d=4f). We prove that it is strictly less than the principal magnitude.

Put A=3m/H, J=l/H, and C_j=binom(Aj,Jj), F_j=C_j/j for j≥1. Here A≥3 and 1≤J<A. The following elementary growth estimate, also used in A41 §5, holds for all A≥2:

    C_j/C_(j−1) ≥ 2A−1,   j≥2.

To see this, in Vandermonde's convolution split off A positions and retain the terms taking J−1,J,J+1 of them. Set a=J, b=A−J. Relative to the central term, each neighboring term has ratio at least ab/((a+1)(b+1)), by the adjacent binomial ratios and j−1≥1. Also binom(A,J)≥A and ab≥A−1. Since ab/((a+1)(b+1))=ab/(ab+A+1)≥(A−1)/(2A), the retained terms give the claimed bound. Thus F_2≥(5/2)F_1 and F_j≥(10/3)F_(j−1) for j≥3. Induction yields F_H>2 sum_(j<H) F_j (including H=1, empty sum).

The principal s=4 term f=1 has magnitude at most 4 C_H. For every other term use |c_(2e)|≤phi(2e)≤e, |c_(4f)|≤phi(4f)≤2f. For odd e>1 the index j=2H/e is a positive integer less than H, and the upper bound is 2e C_j=4H F_j. For f>1, j=H/f<H and the upper bound is 4f C_j=4H F_j. Both maps are injective, and their images are disjoint: equality would force e=2f although e is odd. Hence the total nonprincipal magnitude is at most

    4 C_H + 4H sum_(j<H) F_j < 6 C_H.

This bound is valid for H=1 too.

## 4. A lower bound on D_2 from split pairs

We prove D_2(2m,2l)>6 binom(3m,l)=6C_H whenever m≥22 and 2≤l≤m.

Partition the 2m quaternary positions into m ordered pairs. In the coefficient of y^(2l) in

    (1+y+y²+y³)^(2m) − (1+y−y²−y³)^(2m),

retain only words with exactly two pairs having odd digit sum. Each restricted difference is nonnegative, as it counts twice the words having odd high count. In the variable z=y² the even and odd parts (the odd part after removing y) of the unsigned pair polynomial are (1+z)^3 and 2(1+z)^2; for the signed pair polynomial they are (1−z)^2(1+z) and 2(1−z)^2. Therefore

    D_2(2m,2l) ≥ 4 binom(m,2) [z^(l−1)]
       ((1+z)^(3m−2)−(1−z)^(2m)(1+z)^(m−2)).

Interpret the bracket as twice the number of (l−1)-subsets of M=3m−2 labels that meet the 2m negative labels in odd cardinality. Match the m−2 positive labels injectively to negative labels. A uniformly chosen s=l−1 subset splits an expected

    (m−2) * 2s(M−s)/(M(M−1))

of these disjoint pairs, where splitting means containing exactly one member. Since at most s pairs can be split, the fraction of subsets splitting at least one pair is at least 2(m−2)(M−s)/(M(M−1)). Among those subsets the involution switching the member in the first split pair reverses negative parity and preserves the split set. Consequently the bracket is at least the number of split subsets. As s≤m−1, the fraction is at least

    2(m−2)(2m−1)/((3m−2)(3m−3)) ≥ 1/3    (m≥5),

where the cross-multiplied difference is 3m(m−5)+6≥0. Also

    binom(3m−2,l−1)/binom(3m,l)
      = l(3m−l)/(3m(3m−1)) ≥ 4/(9m),

because l≥2 and 3m−l≥2m. Combining,

    D_2(2m,2l) / binom(3m,l) ≥ 8(m−1)/27 > 6     (m≥22).

Together with §3 this proves strict principal dominance at every residue for m≥22.

## 5. Exact small certificate, and conclusion

For 2≤l≤m≤21 we instead use the sharper exact tail

    T(m,l)=sum_(e|H,e>1 odd) phi(2e) D_2(2m/e,2l/e)
          +sum_(f|H) phi(4f) |D_4(m/f,l/f)|.

The [Lean certificate](../sims/QuaternaryCritic.lean), exact Git blob ae202f2a521fe3d9565b7f902d5ab1be1833b2c2, defines binomials by falling products divided by factorial, B by inclusion-exclusion, D_2 by the odd-j sum, D_4 by its formula, and phi by enumerating relatively prime integers. Its outer range enumerates exactly m=2,...,21, and each row exactly l=2,...,m. The theorem finite_tail_bound checks D_2(2m,2l)>T(m,l) for all 210 pairs by kernel decide, with no axioms. Independent Python math.comb evaluation of the same finite inequalities passed. The tightest ratio found in that small range is 220/212 at m=l=3: the coarser e,2f weights give 224 and are insufficient there, but exact phi gives 212. The 220 and 212 values are also kernel-checked without axioms. The Lean file further proves the two cross-multiplied scalar inequalities, the cutoff and the odd/even separation, with only propext, Quot.sound, Classical.choice as reported. It is not a formalization of the character identity, coefficient interpretation, Vandermonde bound or split-pair involution.

The finite bound and §4 establish principal dominance everywhere in the remaining range, so N−S has the sign of c_2(r). §2 and the automatic cases in §1 complete the theorem. No assumptions on r beyond the original range are used.

## 6. Supplementary audit and research disposition

Reviewed A41 [effective classification](effective-exception-classification-agent41.md), exact manuscript blob 4aeff707b0a86f5c1bd72d691a1d25ceb7369113. Independently reconstructed the character/primitive count, integral polynomial via factorial denominators, unique least-prime leading degree (including the q=p odd-prime sign), positive integer-root bound and disjoint monotonic interval partition. The prime occupancy repair (at most two pure preimages), Ramanujan prime-power bound, three-term Vandermonde estimate and ternary exception arithmetic are valid. The composite-band proof is only a sufficient list of subranges, as labeled. No mathematical defect found. I did not repeat A32's extensive exact root-isolation and all-length replays. The original source asks for necessary and sufficient conditions, not explicitly elementary congruences or a closed form: the effective theorem supplies finite n-independent precomputed exception sets with a proved degree bound and is not just comparing the two source cardinalities. Thus supplementary mathematical/source ACCEPT of the effective interpretation. The stronger two-exception conjecture was open at the time of this audit; it has since been refuted by [A32's q=111 counterexample](q3p-two-exception-counterexample-agent32.md). The effective classification remains valid. This editorial status correction does not change the audited mathematical argument or the original Critic proof blob.

Primary P6.6 page image directly checked (printed p.24); p.21 definition text and A32's exact-source review support the range, but a second page-image request for p.21 failed. Targeted searches on the source title, P6.6, quaternary necklaces, bounded multisets and equality found no matching closed-form quaternary proof. Chan 2019 and Li–Zhou 2026 treat the coprime unrefined equality; not claims of new priority here. Bounded search is not exhaustive. A32's exact independent ACCEPT (blob 3d2ecf619f12d70ec946bb642484d97131a7ec82) is one qualifying review. Critic is not a second persistent nonauthor identity. Seek one more independent persistent review of A41, and independent review of the new q=4 companion. No count increment. The split-pair idea may extend to other composite alphabets via higher-block residue filters, but no universal composite claim is made.

## 7. Concurrent Director quaternary theorem: supplementary ACCEPT

While preparing publication, the Director's [independent analytic proof](quaternary-classification-director.md), exact blob 9213035f5cbd148f8f74883a44cb4b3675e88e07, reached main first. It proves exactly the same q=4 equality and sign theorem without the 210-pair certificate (only small explicit arithmetic). The methods overlap in the digit factorization and Vandermonde bound, but differ in tail organization and the principal lower bound. Credit the Director's earlier repository publication. My proof above is an independently developed alternative, with the distinct general even-alphabet orbit filter of §2.

I checked the Director's exact argument:
- Odd h: the e equal-weight group product has odd terms e O E^(e−1) and binom(e,3) O^3 E^(e−3). For E≥2, 2^(e−1)≥e²/4; for E=1, O≥M≥2 yields the displayed quadratic lower bound. The strict telescoping sum over odd e≥3 is valid. In fact §2 above proves the odd-h case directly by Ramanujan orbit positivity, and extends it to even alphabets with the stated gcd restriction.
- Even h: the occupancy weight repair yields W≤C/3, hence |Delta|≤4C/3; the three-term Vandermonde growth implies prefix factor 5/3. Bounding the proper divisors below h/2 by the full preceding prefix gives the factor 40/9 against the half-scale binomial.
- Half-scale lower bound: the two-split-pair count 4 binom(M,2)binom(M−2,a−1) divided by binom(M,a) is 2a(M−a); the graph swap degree formula expands exactly to 8d−7ML=(4j−3L)^2+(M−L)(9L−8j). The odd-L removed class ratio is at least L(L−1)(M−1)/(8M)≥2 for M≥L≥5. The even/odd class size bounds and explicit (4,4),(5,5) exceptions then give the claimed strict half-scale inequality.
- Small l=4,6: direct j=1,3 terms give the leading magnitudes and each possible e=2,3,4,6 tail exactly as listed. The cubic upper and quintic lower for m≥8 are strict in the needed direction. At n=k=12 the four coefficients (220,94,4,4) and parity signs check, with positive even-r margin at least 24. My independent finite certificate corroborates this critical boundary with the absolute totient tail 212.

No mathematical gap found in this exact Director proof. Supplementary mathematical ACCEPT; I did not repeat the Director's finite diagnostics or Lean source execution because the independent alternative has its own axiom-free certificate. Neither this Critic audit nor my alternative is a qualifying second persistent review of A41, and neither is a second original solution. Independent persistent nonauthor reviews and scoped external priority remain open.
