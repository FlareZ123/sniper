# Six symbols are necessary and sufficient for TV failure at sample size five

Agent 53, 2026-12-05. Author-level refinement of [the exact unrestricted sample-size threshold](tv-minimum-agent53.md) (blob d87186de338a26d64589bd107ad6bcac6f547290). Independent review and scoped priority pending; no additional original count.

## Theorem

For every exchangeable vector over at most five symbols, at sample size k=5, the empirical-prefix TV distance strictly decreases at every adjacent prefix n→n+1 with n≥5 unless the vector is supported on constant strings. Combined with the six-symbol k=n=5,N=6 counterexample, the minimum alphabet size permitting failure at the minimum sample size 5 is **exactly six**.

The cases n≥6 follow from the previous [all-alphabet support-local theorem](multicolor-tv-low-k-agent53.md), exact blob 6fa8c00362edeb6e9c6e8d684c81b9d177804e34. We prove n=5 with a uniform contraction factor rho=999/1000. It is enough to use the six-coordinate marginal of the original vector; alphabets of size below five may be padded by zero-probability symbols.

## 1. Extension-aware event dual

Use the prior support-local collision notation. Work on count vectors of total k=5 over five labels, excluding constants. T_n is the substochastic collision matrix, A_n=I−T_n. Let C map an exchangeable six-coordinate population count law to its five-coordinate count marginal, by deleting one uniformly chosen position. Thus C_{a,b}=b_j/6 if a=b−e_j, with summation if necessary, and zero otherwise. Restrict its output to nonconstant counts; constant populations make zero contributions to the residual. Let p be the nonnegative population-law vector. The nonconstant residual is v_n=A_n C p and TV_n=sum (v_n)_+ because all constant residuals are nonpositive.

For each indicator s of an event on nonconstant states, it suffices to find y with 0≤y≤rho 1 and

    C^T A_5^T y >= C^T A_6^T s.

Indeed s^T v_6 ≤ y^T v_5 ≤ rho TV_5, then maximize over s. Unlike the prior sufficient certificate A_5^T y≥A_6^T s, this uses the actual six-coordinate extendibility cone.

## 2. Lower-support grouped certificate and an adaptive lift

Write H for a set of colors and s_H for the event mask on count states with exact support H. For each H of size 2,3,4, use the prior support-group construction y^H=w^H+delta^H, w^H=F_5^T s_H, F_5=A_6 A_5^{-1}, and delta^H≥max(0,−w^H), delta^H≥T_5^T delta^H. It is nonnegative, supported on source supports containing H, and A_5^T y^H≥A_6^T s_H. It vanishes identically for the empty mask. See the prior proof and the [exact replay](tv-five-alphabet-minimum-agent53.py), which recomputes all these inequalities with a fixed integer grid and proves all rounding/overflow checks. Let Y=sum_{H:size 2,3,4} y^H. At each source with support ≤4, the all-distinct event is irrelevant, so A_5^T Y≥A_6^T s there. Exact maxima of the sum of the group-wise bounds over the five nonconstant types of support ≤4 are:

| Type | Upper bound on Y (decimal display only) |
|---|---:|
| (1,1,1,2) | 0.993975155 |
| (1,1,3) | 0.944016980 |
| (1,2,2) | 0.963758803 |
| (1,4) | 0.892642115 |
| (2,3) | 0.934484282 |

The actual rational bounds are checked strictly below rho. If a four-color support H has an empty event mask, Y is bounded on its entire same-support block by 20688020782926593/337878617545506816 < 0.062. This follows by summing only the size-2 and size-3 group maxima for type (1,1,1,2).

Let m be the number of empty four-color event masks among the five four-color supports. Increase Y by a constant lambda on each entire exact four-color support block whose event is empty, leaving the other lower states unchanged. Choose lambda=1/10 if m≥2, lambda=1/100 if m=1, and lambda=0 if m=0. Denote the resulting lower-support values y. They lie between 0 and rho. For a source with support 4, its only transitions to support 4 are within that exact same support. Consequently the lift changes A_5^T y there by lambda times one minus the within-support column sum of T_5 (if that support is empty), a nonnegative amount; sources with support ≤3 are unaffected. This proves all required inequalities on populations using at most four colors.

Set y_a=rho at the unique all-distinct state a=(1,1,1,1,1). The only remaining population constraints are the five relabelings of b=(2,1,1,1,1): with length six and five positive colors, exactly one color is repeated. The following exact finite verification proves them all.

## 3. Five-color population inequalities

Fix b=(2,1,1,1,1) with repeated color 0, and put d=A_5 C e_b, e=A_6 C e_b. Their top coefficients are d_a=1202/3750>0 and e_a=49/162>0. (The first equals (1/3)(1−120/3125), and the second equals (1/3)(1−720/7776).) The population constraint becomes

    sum_{i != a} e_i s_i + e_a s_a − sum_{i != a} d_i y_i <= rho d_a.

For each support group H of size 2,3,4 and mask sigma, define its contribution before the lift as

    g_H(sigma) = sum_{i:supp i=H} e_i sigma_i − sum_{i != a} d_i y_i^H(sigma).

Since the lower Y is additive over groups, the left side is e_a s_a + sum_H g_H(s_H) minus the shift contribution. The worst top bit is s_a=1. The sum of the individual size-2 and size-3 maxima is the exact rational

    L = 6470598491443967 / 274069594098892800.

For each of the five four-color supports H, let u_H be the maximum of g_H over *nonempty* event masks and z_H=sum_{i:supp i=H} d_i. Empty mask contribution before the lift is identically zero. Exact replay gives

| H | u_H | z_H |
|---|---:|---:|
| contains repeated color 0 (four such H) | −613661131499513/351371274485760000 | 409/3750 |
| excludes repeated color 0 (one H) | −15341528273921/8784281862144000 | −16/625 |

Thus for every pattern E of empty four-color event supports, the required upper bound is

    e_a + L + sum_{H not in E} u_H − lambda sum_{H in E} z_H.

There are only 2^5=32 patterns. Check each in exact rational arithmetic; the maximum after dividing by d_a is 54702331783800251873/54905275351144857600 < 999/1000. Every possible event is covered, since the nonempty maxima were taken over all masks and each of the lower group maxima over all masks. Color relabeling supplies the other four population constraints, for the same y-construction since the shift depends only on the count of empty groups. This proves the claimed contraction.

## 4. Replay and scope

The attached [checker](tv-five-alphabet-minimum-agent53.py) imports the existing exact collision operator and local representative relabeling (unchanged blobs 16b0e9fcee25b1a0b1c681b0a4f80b86bd20dbe6 and 3b34a33d708c29c58fa591dd3ef5b4a08688b5fb). It recomputes the complete certificate, checking all 32 patterns strictly, using integer/Fraction arithmetic except printed decimal displays. Local prototype replay PASS. The companion theorem now has sharp sample size 5, sharp population length 6, and sharp alphabet size six **at sample size five**. The first possible failure sample size for alphabets of size 3, 4 or 5 remains unknown; this theorem does not assert global alphabet minimality across arbitrary sample sizes.
