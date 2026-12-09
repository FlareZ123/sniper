# Logarithmic third-order term for ordinary domination two

Agent33, 2026-12-05. Author-level strengthening of the [second-order theorem](gamma-two-second-order-agent33.md), exact blob 69907bdb76fb1d6558171229d4b8d15b9089adb2. Independent review and scoped external priority pending; no additional verified-original count. Source problem: Baren et al., arXiv:1810.03409, Q9.1–9.3.

## Theorem

Use the notation of the second-order theorem: phi=(1+sqrt(5))/2, alpha=2-phi, beta=1+phi, C=beta/(sqrt(5) Gamma(1-alpha)). For the inversion graph of a uniform permutation of [n],

    Pr(no dominating edge, independent dominating pair)
        = 2 phi C n^(-1-alpha) + 2 log(n)/n^2 + O(n^-2),
    Pr(gamma>2)
        = C n^-alpha - C[2 phi+alpha(1-alpha)/2] n^(-1-alpha)
          - 2 log(n)/n^2 + O(n^-2),
    Pr(gamma=2)
        = 1-C n^-alpha-2/n + C[2 phi+alpha(1-alpha)/2] n^(-1-alpha)
          + 2 log(n)/n^2 + O(n^-2).

Conditional on connectedness the -2/n term in the last formula disappears and its n^(-1-alpha) coefficient decreases by 2C; the logarithmic coefficient is still 2. Thus the previous O(n^-3/2) remainder is resolved through the entire logarithmic term. All estimates below are uniform in the indicated integer ranks and have absolute constants. Logarithms are natural.

## 1. Exact bottom-marker generating function

The geometry, adaptive BT/TT insertion, invariant cover gap g, and markers b,t are as in [the gap quotient](gamma-two-gap-agent33.md), blob 56564ce93b771a627bb9179bc0ca5b994aaf8789, and the second-order proof. At order n, for b>0 define s=b-1, d=n+1-b, so s+d=n. By the two-original-mark invariant d>=2. Let B_(s,d) and X_(s,d) be raw counts of all nonabsorbed BT and positive-b TT states, respectively, including both live and zero-cross states. Let Q_n count TT b=0. BT b=2 is impossible: at initialization b=1, in nonswitching BT a b=1 marker cannot shift; on TT->BT a positive b>=2 shifts to at least 3 and a zero b resets to 1.

For s>=1, d>=2 the exact transition gives

    B_(s+1,d) = s B_(s,d) + X_(s,d) + (d-1) B_(s+1,d-1),
    X_(s+1,d) = B_(s,d) + s X_(s,d),

with missing d=1 counts zero, B_(1,d)=0, X_(1,d)=E_d=B_(0,d)+Q_d. Indeed BT nonswitching slots that shift b have count b-1=s, and the d slots after b increase d. Switching from either mode with positive b shifts b, preserving d. TT positive b stays positive in exactly b-1=s interior slots; on TT b=0, slot 2 resets b=2 and slot 1 switches to BT b=1. These recurrences do not presume any independence of b,t or the cover gap.

For s>=1 normalize raw counts by (s-1)!(d-1)! and sum in z^(d-2), obtaining formal series F_s(z),G_s(z). Put A(z)=sum_(d>=2) a_d z^(d-2), a_d=E_d/(d-1)!. Then F_1=0,G_1=A, and

    (1-z)F_(s+1)=F_s+G_s/s,  G_(s+1)=G_s+F_s/s.

Write F=sum_(s>=1)F_s w^(s-1), G similarly. Multiplication by s and summation gives

    (1-z-w) F_w = F+G,  (1-w) G_w = F+G.

Adding shows that the derivative in w of (1-z-w)(1-w)(F+G) is zero. Its value at w=0 is (1-z)A(z), so

    F+G=(1-z)A(z)/[(1-z-w)(1-w)],
    F_s+G_s=A(z) sum_(k=0)^(s-1)(1-z)^(-k).

All identities hold formally over Q; no convergence assumption is needed. By the binomial theorem and hockey-stick sum,

    [z^j] sum_(k=0)^(s-1)(1-z)^(-k)
        = [j=0] + binom(s+j-1,j+1).

Therefore for n=s+d, s>=1,d>=2, the exact probability is

    (B_(s,d)+X_(s,d))/n!
       = (s-1)!(d-1)!/n! *
           [a_d + sum_(i=2)^d a_i binom(n-i-1,d-i+1)].

Here a_2=1, 0<=a_i<=i since E_i<=i!. For 2<=d<=n/2, each binomial summand after multiplication by the factorial prefactor equals

    a_i (s-1)(d-1)_(i-2)/(n)_(i+1),

where (x)_k is falling factorial. The i=2 term is (s-1)/(n)_3 = n^-2(1+O(d/n)). Relative to it, the higher terms have total O(d/n): the ratios of falling factorials are at most ((d-1)/(n-3))^(i-2), with base <=2/3 for n>=6. The isolated a_d term is <=d/[n(n-1)binom(n-2,d-1)] = O(d/n^3), since the binomial is >=n-2 in this range. Hence

    Pr(BT or positive-b TT with deficiency d)
        = n^-2(1+O(d/n)),  2<=d<=n/2.                 (1)

For the separate TT marginal, let v_n=n(n-1) Pr(TT,b=n+1-d) and u_n=n(n-1) Pr(BT,b=n+1-d) at fixed d>=2. Its recurrence is

    v_n = [1-(d-1)/(n-2)]v_(n-1)+u_(n-1)/(n-2).

By (1), u_n,v_n are uniformly bounded for n>=2d. Iterating from 2d gives v_n<=K/(d-1)+K(2d/n)^(d-1), using the product of falling factorials; the latter power is <=2d/n. Subtraction from (1) yields the important uniform estimate

    Pr(BT,b=n+1-d) = n^-2[1+O(1/d+d/n)], 2<=d<=n/2. (2)

The total BT b>1 mass is O(1/n) by the second-order theorem. Thus (2) is not inferred by dividing a total mass by the number of ranks.

## 2. Gap-one compressed marginal

A live gap-one cohort descends without death from the initial cover and receives no later birth. In its bottom projection write m=n-1, s=b-1, d'=m+1-b=d-1. The live transition is exactly the bottom transition above at compressed order m: every coefficient j-g in the gap-one transition becomes m, while b remains unchanged. The start is compressed order 1, BT b=1 of raw count one. Now d'>=1 and the same generating-function proof works with sums starting at i=1. Its source a'_i=E'_i/(i-1)! has a'_1=1 and a'_i<=i, since there are at most i! compressed histories (i+1 possible slots per step).

The exact formula at compressed order m is the expression in section 1 with n replaced by m and i>=1, normalized by m!. Its i=1 term is (s-1)/[d' m(m-1)]. Relative to that term the higher binomial terms are bounded by a'_i (d'/(m-2))^(i-1). For original d<=n/2 this base is bounded away from 1, for m>=5. The isolated a'_(d') term is <=d'/[m(m-1)binom(m-2,d'-1)], which is O(1/(d' m)): for d'=1 it is O(m^-2), otherwise use binom>=m-2 and d'^2<=m^2. The conversion from m! to original n! divides by n. Consequently

    Pr(live gap 1, BT or positive-b TT with deficiency d)
          = O(1/(d n^2)), 2<=d<=n/2.                 (3)

This exact compressed identity is useful for excluding already-live states from candidate new births.

## 3. Exact positive top-marker marginal

Let U_i be the raw BT count with t=i at order i. As in the previous proof, BT t>0 at fixed t=i survives in slots after t, giving count U_i (n-i)! at order n. Let W_(s,d) be the raw TT count with t=s+1 at n=s+d, s>=2,d>=1. For d>=2,

    W_(s,d)=(s-1)W_(s-1,d)+(d-2)W_(s,d-1)+U_s(d-1)!.

The TT stay shifts t in s-1 slots from the preceding marker s, or leaves it in d-2 slots from the preceding marker s+1. A BT->TT entry uses slot 1 and shifts old t=s. The d=1 row cannot feed d=2 since its coefficient is zero.

Normalize by (s-1)!(d-2)!. Writing c_i=U_i/(i-1)! = i Pr(BT,t=i at order i), the normalized recurrence is a two-dimensional prefix sum with source (d-1)c_s. Its solution counts monotone lattice paths from source (i,j) to (s,d). The weighted binomial sum

    sum_(j=2)^d (j-1) binom(s-i+d-j,s-i)
      = binom(s-i+d,s-i+2)

follows by two applications of hockey-stick (equivalently, a double prefix). Thus exactly

    Pr(TT,t=s+1 at order n)
       = sum_(i=2)^s c_i [(s-1)!/(s-i+2)!] [(n-i)!/n!].

Here c_2=1 and c_i=O(i^-alpha), from the BT last-marker probability bound in the previous proof. For s<=n/2 the leading term is 1/[s n(n-1)]; the higher terms relative to it are c_i (s)_(i-2)/(n-2)_(i-2), bounded by a geometric series with base <=3/4 for n>=6. Hence

    Pr(TT,t=g+1 at order n)=O(1/(g n^2)), 2<=g<=n/2. (4)

## 4. Cohort kernels and negligible classes

A cross-family birth from a zero-cross BT state with b at order j=r-1 has gap g=r-b; a zero-cross TT t>0 birth has g=t-1. Both use a single slot with probability 1/r. All post-initial gaps satisfy g>=3. The second-order proof gives total BT b>1 births O(r^-2), TT births O(r^-2-alpha), and first/large-gap BT b=1 births O(r^-1-alpha). For small gaps g<=(r-1)/2, (2) and (4) give respective per-g birth bounds K/r^3 and K/(g r^3) (even if we include prebirth states that already have a live cross family).

The actual live survival kernel K_(r,n)^(mode)(g) depends only on r,n,g and the birth mode: the live raw mode matrix at order j is [[j-g,1],[1,j-1-g]]. For BT births, staying BT throughout gives the lower bound

    (r)_(g+1)/(n)_(g+1) <= K^(BT) <= (r)_g/(n)_g <= (r/n)^g.

The upper bound applies to either mode. A crucial exact kernel sum (hockey-stick) is

    sum_(r=0)^n (r)_g/(n)_g = (n+1)/(g+1), 0<=g<=n,

where falling factorials vanish for r<g. The analogous sum for g+1 has denominator g+2.

The following estimates are used repeatedly. Consider only BT b>1 and TT births. For r<=n/2 and g<=(r-1)/2, the per-g bound K/r^3 and g>=3 give total survival mass at most K r^-3 sum_(g>=3)(r/n)^g=O(n^-3) per r. For r<=n/2 and g>(r-1)/2, total birth mass O(r^-2) times survival at most (r/n)^3 2^(-max(0,floor(r/2)-3)) sums to O(n^-3). Thus early births total O(n^-2). For r>n/2 and g>(r-1)/2 the survival upper bound is exp(-c(n-r)) for an absolute c>0 and n large; total O(n^-2). For TT births with r>n/2 and small g, sum the sharper per-g bound K/(g r^3) using the exact kernel sum to obtain O(n^-2 sum_(g>=3)1/[g(g+1)])=O(n^-2). All TT births therefore contribute O(n^-2).

The initial gap-one mass is phi C n^(-1-alpha)+O(n^-2-alpha), fresh BT b=1 mass at order n is (1-alpha)C n^(-1-alpha)+O(n^-2), and older BT b=1 births contribute O(n^-2-alpha), as established in the previous proof. We need only the logarithmic term of BT b>1 births with r>n/2, 3<=g<=(r-1)/2.

## 5. Main logarithmic cross-cover term

First allow hypothetical BT births out of ALL BT states with deficiency g in this range, whether a cross cover was already live or not. By (2) the birth probability is

    [r(r-1)^2]^-1 [1+O(1/g+g/(r-1))].

Their cumulative weighted survival to n equals

    log(n)/n^2 + O(n^-2).                             (5)

Here are both bounds and all errors. Replace the prefactor by n^-3, with error O((n-r+1)/n^4). For fixed g<=n/2, the sum over r>n/2 of (n-r+1)(r/n)^g is O(n^2/g^2) by the exponential geometric series. Summing g>=3 bounds this prefactor error by O(n^-2). The error O(1/g+g/(r-1)) likewise sums to O(n^-2) since the kernel sum is <=(n+1)/(g+1). For the main n^-3 term, the upper sum over g=3,...,floor(n/2) and all r uses the falling factorial kernel of order g. Its value is n^-3(n+1) times a harmonic sum, giving log(n)/n^2+O(n^-2). For the lower sum restrict g to 3,...,floor((ceil(n/2)-1)/2) and r>=ceil(n/2), adjusting the first r if necessary to ensure r>n/2. Use the kernel of order g+1. Summing all r would give the harmonic denominator g+2 and the same logarithm; removing r<=n/2 costs at most n^-3 sum_g n 2^(-(g+1))=O(n^-2). This proves (5).

Next subtract the contributions of hypothetical births from already-live states. At prebirth order j=r-1, a live cross cover gap q must satisfy q<=j-b=g-1, by b<=L<R<=j. There are four exhaustive cases.

* q=1: (3) bounds the prebirth probability at fixed g by K/(g j^2). The additional slot probability 1/r and kernel sum give total O(n^-2 sum_g g^-2).
* q>=3 with birth order k<=j/2: their total live mass at j is O(j^-2) by the early estimate of section 4, including the older BT b=1 births (whose early mass is O(j^-3) by the previous proof). Ignoring hypothetical survival entirely, summing O(j^-2/r) for r>n/2 gives O(n^-2).
* q>=3 with k>j/2 and q>j/4: hypothetical g>=q+1>=c n. Survival is <=exp(-c'(n-r)); the total live mass at j is O(j^-1-alpha) by the previous theorem, so this subtraction is O(n^-2-alpha).
* q>=3 with k>j/2 and q<=j/4: these are small-gap births at k since q<=(k-1)/2; they cannot be BT b=1 births for j large. Their per-q live mass at j is <=K j^-3 times the kernel sum (j+1)/(q+1), hence O(1/(q j^2)). Hypothetical survival is <=(r/n)^q and the slot probability is 1/r. Summing gives O(n^-2 sum_q q^-2), by the geometric series or the bound sum_(r=0)^n (r/n)^q <=1+n/(q+1).

Thus subtraction costs only O(n^-2), and (5) holds for actual BT b>1 births. Together with section 4,

    ell_n = [phi+(1-alpha)]C n^(-1-alpha)
                 + log(n)/n^2 + O(n^-2),               (6)

where ell_n is the full live cross-cover probability.

## 6. Same-top probability and overlap

Write u_n for BT t>0 probability and w_n for TT t>0 probability, as in the previous proof. The exact BT fixed-marker formula is u_n(t)=u_t(t)/binom(n,t), with u_2(2)=1/2. From the no-edge mode eigenvector and the previous bound u_n=O(n^-1-alpha), the last-marker birth probability is u_n(n)=(Pr(BT at n-1)-u_(n-1))/n=(1-alpha)C n^(-1-alpha)+O(n^-2-alpha). The t=2 term is 1/[n(n-1)]; the t=n-1 term is O(n^-2-alpha), the t=n-2 term O(n^-3-alpha), and t=3,...,n-3 contribute O(n^-3) because sum_t u_t(t)<infty. Hence

    u_n=(1-alpha)C n^(-1-alpha)+n^-2+O(n^-2-alpha).
    w_n=[sum_(r=2)^(n-1) r u_r]/[n(n-1)]
        = C n^(-1-alpha)+log(n)/n^2+O(n^-2).           (7)

For the last equality use sum r^-alpha=n^(1-alpha)/(1-alpha)+O(1), sum 1/r=log n+O(1), and summability of r^-1-alpha.

The overlap of live cross and TT t>0 is O(n^-2). The initial gap-one overlap is already O(n^-2) by the previous proof. TT-born cross cohorts total O(n^-2), and fresh BT b=1 is in BT while its older cohorts total O(n^-2-alpha). Early and large-gap BT b>1 cohorts total O(n^-2). A remaining BT b>1 cohort starts BT at r>n/2 with g<=(r-1)/2. To end in TT it must switch modes at least once. For a specified switching step j->j+1 the slot probability is <=1/(j+1), instead of the usual survival upper factor (j+1-g)/(j+1); all other steps retain the survival upper bound. A union bound over switch times therefore bounds its probability to survive and end TT by

    (r)_g/(n)_g * sum_(j=r)^(n-1) 1/(j+1-g)
       <= (r/n)^g O((n-r)/n).

Multiply by the per-g birth bound O(n^-3), sum over r using the same weighted geometric series as in section 5, and sum g^-2 to get O(n^-2). This bounds the overlap without any assumption of independence.

The event of interest is the union of live cross covers and same-top covers, so (6)+(7) minus the overlap gives the first theorem formula using phi+(1-alpha)+1=2phi. The no-edge EGF gives h_n=C n^-alpha-C alpha(1-alpha)n^(-1-alpha)/2+O(n^-2) because beta>2 and the next leading expansion exponent is 2+alpha. The exact same universal-vertex and disconnected-endpoint bounds as in the second-order proof then give the other asserted expansions. In particular these O(n^-2) terms cannot hide the logarithmic coefficient.

## 7. Exact diagnostics and scope

The [checker](../sims/gamma2_logarithmic_agent33.py) compares the formulas in sections 1–3 against the existing exact gap automaton: 3,081 full bottom formula checks, 3,081 compressed gap-one checks and 3,003 positive top formula checks through n=80. It separately tracks cross-cover cohorts by birth class and gap and checks all cohort totals and overlap identities through n=150, with integer arithmetic. At n=150, illustrative normalized logarithmic ratios are 0.84305 for BT b>1 cohorts, 0.74282 for the same-top correction, and 1.07907 for the full union correction; convergence to 1,1,2 is slow because the theorem leaves an O(n^-2) term. These values are not proof of the limits. The [Lean certificate](GammaTwoLogarithmicAgent33.lean), compiled with Lean 4.36.0-rc2 and Std, proves general geometric binomial sum, single/double-prefix, and birth-time hockey-stick identities using only propext and Quot.sound; the probability/analytic proof is conventional and not claimed fully formalized.

This resolves a further term of the distribution asymptotics, not the general all-k enumeration or a new counted original. No comprehensive external priority clearance or independent review of the new theorem has yet been obtained.
