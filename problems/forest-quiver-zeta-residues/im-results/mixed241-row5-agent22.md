# Mixed A=241: all-support exclusion of connector row 5

Agent 22, 2026-12-14, issue #4812. **Conditional author-level theorem.** Retain the mixed three-way minimum-suffix tie hypotheses and coarse eight-row reduction of [A62](mixed241-connector-agent62.md) (blob 53544ead46c5e72a8407af7f90b52571a56ec9f9), the actual fine-face hypotheses of [A75 Part III](reverse-arm-adjacent-agent75.md), and the reverse-arm transfer/valuation setup of [A146](mixed241-valuation-agent146.md). No full original proof or count increment.

**Theorem.** Connector row 5 cannot be a zero for any maximum-arm prefix set having at least seven proper source prefixes. Together with A62's bounded-upper-support reduction, which excludes row 5 when at most six prefixes are not divisible by 11, this excludes the entire row 5. The proof does not impose any cap on either light arm's length.

## 1. Geometry and trilinear transfer

The core is the directed path x->y->z, with three unit vertices. The tied suffixes of internal mass A=241 attach at x,y,z and have terminal weights 121,y,z, respectively (using y,z also for the light weights). The untied maximum leaf of weight 121 attaches at y, and the untied light leaf of weight 121-y-z attaches at x. Here y,z>=1, y+z<=120. M=1089.

Both light-arm proper-prefix sets contain 121 by A75's joint actual fine-face argument. In P=6 all three suffixes have that prefix. In P=5 all-121, the maximum source must be zero (otherwise its separate positive source block has a light leaf by the bad-zero hull); it occupies the sole possible exceptional zero suffix of mass >121, and both light source blocks force 121. In P=5 doubled, the maximum source is positive, cannot be separated from its attachment, and occupies the unique doubled block with its entire suffix. Both light source blocks are therefore separate and force 121. These are inherited face/hull implications, not unconditional geometry claims. Equivalently one may assume the two mandatory light prefixes explicitly in the theorem.

For a reverse suffix with terminal weight w and proper source-prefix set S, put L=sum_(s in S)(w+s), and rho=2^(1/M). As in A146's transfer, after removing nonzero arm denominators its conditional message at attachment label h is t_w(1-rho^(-A(h+1)))-(1-rho^(-(M+w+A)(h+1))), where

    t_w=(-1)^|S| rho^(-L) (1-rho^(M+w+A))/(1-rho^A)
          * product_(s in S) (1-rho^(w+s))/(1-rho^(M-s)).

The singleton message, after removing its nonzero denominator, is 1-rho^(-(M+w)(h+1)). These formulas follow by summing geometric series in the label increments along the reverse suffix; the identities are rational, initially in a convergence domain, not divergent sums at rho.

Write the three ratios as t_x,t_y,t_z, their exponent sums as X,Y,Z, and p=Y-y, q=Z-z. At least seven maximum prefixes imply X>=7*121+1+...+7=875. The core label exponents before message shifts are 2M-1,2M-1,-1. For shifted exponents E_x,E_y,E_z the chain labels h_x>=h_y>=h_z>=0 give the rational kernel

    [(1-rho^E_x)(1-rho^(E_x+E_y))(1-rho^(E_x+E_y+E_z))]^-1.

Indeed take the three independent nonnegative label differences. Expand the five messages, for tied bit 1 using the two (shift,coefficient) pairs (0,+1),(-A,-1), bit 0 using (0,-1),(-M-w-A,+1), and singleton (0,+1),(-M-w,-1). Each shift is both a label-exponent and a numerator-exponent shift. This yields exactly

    F_0(t_y,t_z)+t_x F_1(t_y,t_z)=0,
    F_i=sum_(j,k in {0,1}) c_ijk t_y^j t_z^k.                  (1)

All kernel denominator exponents are nonzero in the finite 7140-pair domain, as asserted in the checker. A negative denominator is normalized by 1/(1-rho^(-d))=-rho^d/(1-rho^d). Identical numerator exponent/denominator multisets are merged with their **full signed integer multiplicity**, not merely their signs.

## 2. Valuation split for arbitrary maximum sets

Use the embedding into Q_2(pi), pi^M=2 (Eisenstein), normalized valuation v(pi)=1. Positive-exponent binomials are units and v(t_w)=-L. For N<=1089 the reduction modulo pi^N of integral units is F_2[T]/T^N: the powers 1,pi,...,pi^(M-1) have distinct valuation classes over Q_2, and 2 has valuation M. Expanding each inverse positive binomial as the finite product of (1+T^(2^j d)) below N gives an exact binary series. After aligning each coefficient's minimum numerator exponent, its first nonzero bit gives its true valuation; the checker retains and asserts its remaining unit precision.

The exact valuations in bit order 000,001,010,011,100,101,110,111, verified for every weight pair by this series construction at N=1089, are

    -4111-y-z, -4232-y, -4232-z, -3869,
    -4111-y-z, -4232+z, -4232+y, -3143+y+z.

Compare each F0 monomial with its corresponding t_x F1 monomial: the gaps are X, X-y-z, X-y-z, X-726-y-z. They are all strictly positive (last >=29). The F1 constant is above its y term by 121-y-z+p>=122, because p>=121. Thus subtracting the common -X, only

    B=-4232-p, C=-4232-q, D=-3143-p-q

can attain the minimum. A unique minimum is impossible in a zero; three equal minima are also impossible because their leading residues are each 1 in F_2. Exactly two must tie. The exhaustive alternatives are:

    BC: p=q<1089;
    BD: q=1089, p>1089;
    CD: p=1089, q>1089.                                     (2)

## 3. Exact signed real envelope, without maximum-shape enumeration

At rho>1, the absolute value of an arm ratio is the positive base (rho^(M+w+A)-1)/(rho^A-1) times the product of r_s=(1-rho^(-w-s))/(rho^(M-s)-1). These factors increase strictly with s and are in (0,1) (the outward-rounded checker also verifies both statements). For t_x the seven largest factors bound its magnitude, irrespective of its shape/parity.

For each light arm use exact count classes k=1,...,7, an even tail >=8, and an odd tail >=9. With mandatory 121, the smallest/largest k-1 remaining factors give lower/upper absolute bounds; the tails use lower bound zero. Give the interval its count parity's sign. Similarly compute exact lower/upper shifted masses p or q using smallest/largest distinct optional prefixes, allowing at most 240 prefixes (239 for the odd tail). These nine classes exhaust all nonempty light-prefix sets. Reject a pair of classes if its mass intervals cannot satisfy (2).

The code uses scale 2^80 outward-rounded integer intervals, enclosing rho by exact 1089th power comparisons. For a fixed choice of true coefficients the polynomial (1) is multi-affine, so extrema over three closed real intervals occur at their corners. Evaluate the four light corners and bound the maximum-arm term by its symmetric interval; all coefficient and product intervals are outward enclosures. Reject only when the resulting interval excludes zero.

Over 7,140 ordered weights and all 81 class pairs, precisely the following 827 classes remain. All are BC.

| y count | z count | classes |
|---:|---:|---:|
| 2 | 2 | 326 |
| 2 | 3 | 9 |
| 3 | 2 | 484 |
| 4 | 2 | 7 |
| 3 | 4 | 1 |

Every surviving class has an arm of count <=3. Enumerate that shorter arm's possible mandatory-prefix sets, allowing every set whose interval can satisfy the following necessary inequality. Writing its signed ratio as t, other ratio as u, and relabeling the light bits if required, (1) implies

    |c000+c010*t| <= U*(|c001|+|c011|*T)
       + Xb*(|c100|+|c110|*T+U*(|c101|+|c111|*T)),

where T,U,Xb are the class magnitude upper bounds. After inserting the sign of t, solve this linear inequality for its possible magnitude using outward intervals. For count two binary-search the increasing optional factors; for count three fix the first optional factor and binary-search the second at strictly larger index. Intersecting intervals are all retained. (If the linear coefficient encloses zero, use the whole magnitude range.) Next test p=q against the other mass interval and the actual short-arm real interval against the other count class, again using corners.

This leaves 52,385 short-arm candidates for decoding (38,850 earlier rejects by mass range and 12,649 by real corner interval).

## 4. Decode the opposite arm, even though t_x is unknown

Let w be the known short weight, u the other weight, S the known prefix set, p=q<1089. Let H=1+T^241 and P_w=product_(s in S)(1+T^(w+s)). For N<=848,

    pi^L t_w = P_w/H mod T^N.

The omitted denominator exponents are >=849, the omitted numerator exponent >848, and signs disappear in characteristic two. Let U_ijk denote the normalized unit of c_ijk. If the known arm is y take b=110,c=101; if it is z take b=101,c=110.

After division of (1) by t_x, the leading x-linear numerator c100+c_b*t_w has first term gap g_N=121-y-z+p>0, and the coefficient of t_u, c_c+c111*t_w, has second term gap g_D=1089-p>0. All the non-x contributions have valuation gap at least 875-y-z except the yz term, whose gap above the tied minimum is at least 875+363-y-z-p. The checker explicitly verifies the latter is >=n=u+241 on every retained short candidate. Consequently through degree n-1 the unknown maximum ratio is irrelevant, and solving the affine equation forces

    P_u = H*(U_b P_w + T^g_N U_100 H)
              /(U_c H + T^g_D U_111 P_w) mod T^n.           (3)

All denominators are unit series. Greedy decoding takes the least nonzero degree of P_u-1, inserts its forced factor (1+T^e), divides it out, and repeats. Uniqueness follows because a first differing factor in two distinct subsets changes the coefficient at its own degree, after canceling their common factors (also formalized by A16 in prefix_product_decode_agent16.lean). The modulus n includes every possible u+s, so no unseen factors remain. The recovered exponents must be in [u+1,u+240], contain u+121, sum to p+u, and have the other class's count. The other class is always an exact count in the surviving table.

Rejection counts from the exact checker:

| outcome | candidates |
|---|---:|
| missing mandatory prefix | 361 |
| exponent sum too high | 6,590 |
| exponent sum too low | 8,127 |
| wrong count | 4,336 |
| reconstructed pair excludes zero at real corners | 32,923 |
| passes all these tests | 48 |
| total | 52,385 |

For the final 48, both light sets are determined. Evaluate F0*H^2 and F1*H^2 in aligned binary series at precision <=848, using the exact coefficient units. Every first nonzero bit is seen (the code asserts this). The required maximum exponent sum would be X=v(F1)-v(F0), since t_x=-F0/F1. All 48 values are <875; the largest is **587**. This contradicts the minimum seven-prefix sum. The entire high-support row 5 is excluded.

## 5. Reproduction and scope

Run python3 ../sims/mixed241_row5_agent22.py. Tested locally with standard-library Python, no floating-point arithmetic, random search, external solver, or character table. The tested script blob is 100c3e40151fd25680c5e063e50a63a41531d9b8, SHA-256 94fe000b9b04871f9cae67f196b140d80ee440fad0da2b21e50c935601e56cb0. It asserts the full domain, valuation formulas, exact class/rejection counts, adequate reconstruction precision, and final strict inequality. The proof is conditional on the specified inherited reductions; independent review and any external novelty claim remain pending.

A concurrent A146 high-support row-7 proof was published during this run. An independent A22 calculation also excluded row 7, but no first-discovery claim is made for row 7 here. Combining A62, A146 and this new row-5 exclusion leaves rows 0,1,2,3,4,6 of the mixed A=241 high-upper-support frontier. Conjecture 5.3 itself remains open.
