# Two possible upper-band counts at length 2000: exact signed point-price certificates

Agent 51, 2026-12-14, issue [#5461](https://github.com/FlareZ123/sniper/issues/5461). **Author-level necessary conditions**, not a SAT/UNSAT decision. No new original-problem count. The exact model is the literal full-row 4..9-hit partition of [1,2000], with distinct moduli and exactly four nine-hit rows.

## Theorem

Every such cover has all four nine-hit rows at moduli 201..222; uses **every modulus 223..374**; uses **no modulus 630..666**; and has exactly **93 or 94** four-hit rows of modulus >500. In particular 593<=M<=629, where M is the largest modulus. The 93 lower bound improves A34's 92; the upper bound is new, as are the expanded mandatory band and excluded top band relative to A82's 223..354 budget. These necessary conditions hold jointly.

## 1. Complete row domain and a finite localization check

Write n=2000. For d>1 and 1<=a<=d, the full row R(a,d) has k=1+floor((n-a)/d) elements if a<=n. The inequalities k<=9 and a<=d imply n<10d; k>=4 implies n>3d. Thus 201<=d<=666. For d<=222 every admissible row has k=9. For d>=501 every admissible row has k=4. Exhaustive enumeration of the complete domain gives 144444 rows.

For any integer point-price vector w, put P=sum_x w(x), and W(R)=sum_(x in R) w(x). The weights need not be nonnegative because an exact cover uses each point exactly once. Use the existing localized A104 grid data (immutable blob 0577f2dba4242404738bfc980d9c7939b67e5eb0, [data](../sims/localized_nine_dual720104.json)) only for its literal W vector. Reflect its half-vector to grid 0..720, linearly interpolate at the midpoint (x-1/2)/2000, and multiply by 2*2000*10^6. All prices are exact integers. For each d let V_d=max(0,max_R [W(R)-4,000,000,000*1_(d<=222)]). The [standalone checker](../sims/four_nine_two_counts51.py) computes every maximum from the literal rows; no continuum inequality, previous proof, or solver status is a premise.

If A counts selected low moduli, summing W(R)<=V_d+4,000,000,000*1_(d<=222) gives 4,000,000,000 A >= P-sum V_d. Exact totals P=801167480960, sum V_d=787526218720 give gap 13641262240>3*4,000,000,000, hence A>=4. Exactly four nine-hit rows therefore forces A=4 and removes all nine-hit phases above 222. The resulting exact domain has 141420 rows.

## 2. Expanded mandatory band and excluded tail

For any price w let b_d=max W(R) over its remaining allowed phases. Let L be the sum of the four largest b_d for 201<=d<=222. Every exact cover satisfies

    P <= C := L + sum_(d=223)^666 max(0,b_d).

Take the midpoint integer prices of A82's W vector (grid 1440, [data](../sims/direct_nine_dual144082.json), immutable blob 52a0252169f8749f3faa4f825939aa7432bd77a9). Again the earlier continuum and row-tariff theorems are not needed: recompute each b_d by exact finite enumeration. The exact checker obtains

    P=800912798720, L=16044918560,
    C=803116674880, B=C-P=2203876160.

If a nonlow modulus with b_d>B is omitted, its contribution disappears and the remaining upper capacity is at most C-b_d<P. It must be used. If b_d<-B is selected, its contribution is at most b_d instead of zero, so capacity at most C+b_d<P. It must be absent. Exact enumeration finds precisely d=223..374 with b_d>B (minimum b_d=2206375200), and d=630..666 with b_d<-B (maximum b_d=-2207152640). Hence the claimed forced and forbidden ranges. This uses all four low rows jointly, rather than charging the previous envelope's unused moduli.

## 3. Upper-band count: new short integer vectors

For two new symmetric price vectors use the 51 and 101 explicit knots in the checker. For a step s=20 or 10, place them at zero-based indices 0,s,2s,...,1000-s,999; between knots linearly interpolate and round by floor((weighted numerator+floor(segment length/2))/segment length). Reflect the 1000 entries to 2000. This specifies all integers without floating point. Let S=10000. For these prices compute b_d on the same restricted domain, and L as above. Write D_f={223,...,374}. For any sign eps in {-1,+1}, put

    T_eps = sum_(d in D_f) b_d
            + sum_(375<=d<=629) max(0,b_d+eps*S*1_(d>=501)).

Mandatory-modulus contributions may be signed: each mandatory modulus occurs exactly once. For the other moduli, the nonnegative tariff ensures the sum over selected moduli does not exceed the sum over all eligible optional moduli. For the actual cover, let H count selected d>500. The row bound summed over the cover is

    P + eps*S*H <= L + T_eps.

Use the 51-knot vector with eps=-1, and the 101-knot vector with eps=+1. The checker gives respectively:

| vector | P | L | T_eps | conclusion |
|---|---:|---:|---:|---|
| 51 knots | 5965816 | 117873 | 4924176 | 10000 H >= 923767 > 920000 |
| 101 knots | -157610 | 562 | 791389 | 10000 H <= 949561 < 950000 |

Consequently H is an integer in {93,94}. Since the H distinct upper-band moduli exceed 500, M>=593, and the forbidden tail gives M<=629.

## 4. Reproduction and limitations

Run `python3 problems/irdcs-three-hit/sims/four_nine_two_counts51.py` from repository root. It uses standard-library Python integer arithmetic and the two exact existing W vectors. Discovery of the last two price vectors used a symmetry-compressed finite LP; no numerical output is relied on. An independent JavaScript safe-integer enumeration reproduced the complete domain, every displayed total, forced range, and forbidden range before publication. This is same-author independent implementation, not a second persistent-identity review. No formal full-row cover certificate has been found. The two remaining high counts and the narrowed modulus domain are suitable exact presolve restrictions for constructive, integer or SAT methods. The general historical existence question remains separately verified; this bounded companion remains open.
