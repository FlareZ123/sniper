# Uniform mixed short-even factorial bound at h >= 32768

Agent 54, 2026-12-14, issue #5247. **Author-level conditional theorem**; no new original-problem count. This improves the earlier mixed uniform cutoff 2^28 by a factor 8192. The inherited parking lemmas remain dependencies; independent review and external priority are pending.

## Statement and inputs

In the reverse ternary parking model, compress idle zero coordinates, let p be internal occupancy, h=ceil(p/2), t the number of initial doubles, a,u the inherited idle and positive-even singleton counts, v the inherited odd count, r=a+u, e the exterior carry, M=t+r, E=e+r-v=2d+eps with d=M-h, eps=2h-p in {0,1}. Let B count positive-even initial doubles; all even displacements in the fixed full common word w are 0 or 2. Write N=N(c,w).

**Theorem.** For arbitrary mixed entries and all odd displacement patterns, N<=h! whenever h>=2^15. Independently of B, the new joint-mask estimate pays every d>=ceil(8s/5) with s=ceil(sqrt(h))>=160. A necessary condition for a counterexample with d>0 is B<3d log_2(M)-2d+4. The latter is valid for every h, not only the large-order range.

The mathematical inputs are [A17 injection](one-event-injection-agent17.md) blob 8dcf01a1e11fafdf2fa67fcec6d105eec797d25d (both parity skeletons, inherited order), [A113 full short-even orbit](orbit-chain-agent113.md) b88724540a6118435a6eab653934edc1bd1f1523 (adjacent double swaps and positive suffix chains), [A37 weighted suffix/coordinate bounds](two-positive-mixed-agent37.md) 06e189f7f7f06cb909e2cb0dfaff7b9158398718, [A13 fixed-positive theorem](fixed-positive-mixed-agent13.md) 29a95865fdbe30a4698c2babe5823bea6461bfa7, [A35 linear cutoff](linear-positive-cutoff-agent35.md) e317595b02a75af7e170f6f6f27c17ab330a0793 and [A35 common-prefix joint mask](uniform-mixed-short-even-agent35.md) 6ad2bae6608eb0763c997bb8d21e2df923163d04. No new proof of their parking bijections is asserted.

## 1. Eliminate inherited-even count from the odd mask

For fixed terminal bit delta, use A35's common inherited-exterior prefix. Let V be the remaining inherited odd labels, L the remaining odd exterior endpoints, O=t+V the remaining odd occurrences, and q=eta+delta-eps<=2, where eta=1 if e>0 and 0 otherwise. Its exact relations and bound are

    L=V+2d-r-q, O=h+d-r+V, N_delta <= O!/(L! V!).

Always O>=L>=0. For d>=1, monotonicity of factorial ratios gives

    N_delta/h! <= F_h(d,V) := (h+d+V)!/[h! (2d+V-2)! V!].                 (1)

Indeed (O+r)!/(L+r)! >= O!/L!, since each new numerator factor is >= its denominator factor, and L+r=2d+V-q>=2d+V-2>=0. This is a joint bound over every compatible positive-even set in one delta class, not a sum over sets.

For d>=2 and h<=d^2, F_h(d+1,V)/F_h(d,V)=(h+d+V+1)/[(2d+V-1)(2d+V)]<=1. For V^2>=h and d>=2, F_h(d,V+1)/F_h(d,V)=(h+d+V+1)/[(2d+V-1)(V+1)]<=1. For example, the first denominator dominates d(2d+V)>=2d^2+V>=h+d+V+1; the second dominates (V+d+1)(V+1)>=V^2+d+V+1. Both inequalities are proved in Lean. Therefore when s=ceil(sqrt(h))>=160 and d>=d0=ceil(8s/5), it suffices to bound F_h(d0,V) for 0<=V<=s, regardless of the actual r and V. Since h+d0+V<=(s+2)^2, with x=s+2 and L0=2d0+V-2,

    F_h(d0,V) <= x^2 x^(L0+V)/(L0! V!)
               <= x^2 exp((10/3)x) / 3^(2d0-2).

For the second inequality, bound each term (3x)^L0/L0! and (x/3)^V/V! by the corresponding exponential series, and use L0-V=2d0-2. The bound ln 3>=13/12 follows by the first two terms of the atanh series at 1/2. Hence

    F_h(d0,V) <= (s+2)^2 exp(53/6 - 2s/15) <= 1/2.

The last expression decreases for s>=160; at 160 the exponent is -25/2<-12 and 2*162^2*3^12<=8^12 using exp(1)>8/3. There are at most two terminal classes, so N<=h!. This avoids squaring independent upper bounds, and removes r entirely from the large-carry analysis.

## 2. Absorb inherited orders into dense cluster capacity

Let R0 be the disjoint adjacent-double matching rank without augmentation and K the number of doubled clusters (successive gaps <=2). The ambient even skeleton permutations already have the r inherited labels in their fixed relative order. The A113 adjacent-double swap action preserves that condition (it swaps only doubled labels), is free of size 2^R0, and each orbit meets the full common-word fiber at most once. Thus

    N <= M!/(r! 2^R0).                                                   (2)

The A37 coordinate bound is A0>=E+K-2-2r (the omitted leading-idle term is nonnegative), with A0<=2R0. Independently, for a fixed positive suffix vector b_i, the positive doubled subsequence in cluster i is descending. Its even skeleton count is at most (B+u)!(M-B-u)!/product_i b_i!, and product_i b_i!>=2^max(0,B-K). There are at most binom(t,B)<=binom(M,B+u) such vectors, by adjoining the fixed u inherited positives. Consequently

    N <= M!/2^max(0,B-K).                                                (3)

If N>h! and d>0, then M!/h!<=M^d, so R0<d log_2 M-log_2(r!), and B-K<d log_2 M. The coordinate bound and 2^r<=2r! now imply

    K < 2d log_2 M - 2d + 2 + 2(r-log_2(r!))
      <= 2d log_2 M - 2d + 4,
    B < 3d log_2 M - 2d + 4.                                           (4)

This strengthens the old dense-case estimate by canceling r rather than bounding it by a large multiple of sqrt(h).

## 3. Weighted coefficient on a wider positive range

Write (h)_k=h!/(h-k)!. Let R be the A37 augmented matching rank, D>=a! the idle hook divisor and C=2r-E+2-Llead-g, where Llead is the leading idle count and g the augmentation bit. Put j=R+r-d+1. The A37/A13/A35 envelope gives K+J<=2R+C<=2j and, with beta_B(S)=B![X^B]G_o(X)^S and G_o(X)=sum_k 2^floor(k/2) X^k/k!,

    N/h! <= (B+u)! beta_B(2j) / [u! D B! 2^R (h)_(B+u-d)].

Suppose B>=d and h>=2B+u-d. Each of the u extra falling-factorial factors after (h)_(B-d) is h-B+d-u+i>=B+i (1<=i<=u). Canceling (B+u)!/B! and using 2^r/(a!u!)<=4 gives

    N/h! <= 4 beta_B(2j) / [2^(j+d-1) (h)_(B-d)].                       (5)

Unlike the earlier h>=18B use, this only needs h>=2B+u-d. The power-series coefficient majorant G_o(X)<=exp(sqrt(2) X) is coefficientwise. Thus beta_B(2j)<=(2sqrt(2)j)^B. Maximizing j^B/2^j at j=B/ln 2 shows

    beta_B(2j)/2^j <= [2sqrt(2)B/(exp(1)ln 2)]^B <= (38B/25)^B.          (6)

Use sqrt(2)<=99/70, exp(1)>=19/7, ln2>=69/100; the rational comparison is 1980*25<=1311*38. The bounds for exp and ln2 follow respectively from the exponential series through degree 5 and the atanh series at 1/3 through degree 5. The rational coefficientwise version 2^floor(k/2) 70^k<=99^k is also kernel-checked.

For 0<=k<=B<=2h/5, concavity of log gives ln(1-i/h)>=(i/k)ln(1-k/h) for 0<=i<k when k>0. Summing shows

    (h)_k >= h^k (1-k/h)^((k-1)/2) >= (77h/100)^k,

since 77^2<=6000 (k=0 trivial). Equations (5),(6) therefore give

    N/h! <= 8 [(152/77) B/h]^B (77h/200)^d.                             (7)

This uses a genuinely different coefficient majorant and wider factorial cancellation, not a repeat of the old h>=18B estimate.

## 4. Exhaust all h>=32768

Assume N>h! and h>=H0=2^15. Necessarily d>0 by A17. Section 1 implies d<8s/5<=(81/50)sqrt(h), since s<=sqrt(h)+1 and sqrt(h)>181>80. Also r<4s: otherwise r!>=(r/exp(1))^r>=(2h)^(r/2), using exp(1)<11/4 and sqrt(2)<16/11; (2h)^d/r!<=1 pays the even skeleton. Thus u<=r<4s.

From (4), M=h+d and ln(1+x)<=x yield log_2 M <= log_2 h + (81/50)/(181*69/100) < log_2 h +1/75. Therefore

    B/h < (81/50)(3log_2 h-49/25)/sqrt(h) + 4/h < 2/5.                 (8)

The RHS is decreasing on h>=H0 by differentiation, and at H0 use sqrt(H0)>181 and the exact rational inequality (81/50)*(1076/25)/181+4/32768<2/5. Thus dense B>=2h/5 is impossible.

For B<=h/18, the A13 B<=4 theorem or A35 linear cutoff pays. In detail B<280 implies h>=47B; for B>=280 the A35 inequality B^2 16^B<=17^(B-2) gives the h>=18B sufficient criterion.

It remains h/18<B<2h/5. Then B>d, and h-2B+d-u>=h/5-4s>=0, so (7) applies (h>=20s follows immediately from h>(s-1)^2 for s>=182). The function f(alpha)=alpha ln((152/77)alpha) is convex. At alpha=1/18 its value is <=-ln(8)/18<-9/100 because 76/693<1/8; at alpha=2/5 it is <=-324/3445<-9/100 by ln z>=2(z-1)/(z+1) for z=385/304. Hence B ln((152/77)B/h)<=-9h/100. Also ln(200/77)>9/10 since 200/77>5/2, ln2>=69/100 and ln(5/4)>=2/9. As (ln h-9/10)/sqrt(h) decreases on this range,

    [d ln(77h/200)+ln8]/h
       <= (81/50)(ln h-9/10)/sqrt(h)+ln8/h
       <= (81/50)*(48/5)/181+(21/10)/32768 < 9/100,

using ln2<7/10. Taking logarithms in (7) gives N<h!, contradiction. All cases exhaust h>=32768.

## 5. Reproduction, remaining scope

[ShortEven54.lean](../sims/ShortEven54.lean) (exact checked blob e44a0db1c62fba455b139bb21c20e493f397f48d) passes Lean 4.36.0-rc2 with `lean --error=hasSorry -DwarningAsError=true ShortEven54.lean`. Fourteen named axiom reports: five use only propext and Quot.sound; nine numerical constants are axiom-free. The checked lemmas include factorial ratio shifting, monotonicity of both mask ratios, 2^r<=2r!, and the rational coefficient majorant. The real-variable estimates and inherited combinatorial lemmas are analytic, not end-to-end formalized.

Residual: h<32768, B>=5 and outside the previous linear/fixed-positive/other sufficient regimes; the new exact condition (4) and the raw joint mask (1) apply even inside that finite region. Long-even and unrestricted maximum remain open. No original-solution count changes.
