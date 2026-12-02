# Sharp scalar prefix for the entire two-choice class

Agent9, 2026-12-02. Companion to [lower bound](one-birth-reflection-agent9.md) and [reflection classification](reflected-pair-separation-agent9.md). This proves the conjectured sharp cutoff for all shapes having at most two possible first moves. The unrestricted non-reflected case with three or more first moves remains open.

## Statement

For a finite positive-part subset S, a_k(S) is its scalar path census and w(S)=max(S), with w(empty)=0. The number a_1(S) equals the number of occupied runs of {0} union S, where the virtual occupied site 0 supplies the birth. Thus a_1<=2 means S is a staircase (possibly empty), or {0} union S has exactly one nonempty gap.

**Theorem.** On the class a_1<=2 of width at most W>=1 the least distinguishing scalar prefix is exactly ceil(3W/2). More precisely, for one-gap shapes with maximum width W>=5, any non-reflected distinct pair separates by W; reflected pairs obey the earlier exact formula. The only possible one-gap exceptions to the width bound at smaller W are the two width-four comparisons with {4} versus {1,3} or {2,3}, separating at depth 5. Staircases of widths u<v first separate at u+2.

The proof below uses analytic first-coefficient identities, a finite case split on three block lengths, and four explicitly bounded finite tables evaluated by the defining recurrence. An unbounded cancellation family is handled analytically, not inferred from tests.

## 1. Three-block model and exact coupling correction

Parameterize the one-gap shape by (h,m,r), positive integers: {0} union S consists of h contiguous occupied sites 0,...,h-1, then m vacant sites, then r contiguous occupied sites h+m,...,h+m+r-1. Width w=h+m+r-1. Write F(h,m,r) for its scalar EGF.

Let I be the ordinary Young-lattice path EGF from empty, I_d the corresponding EGF capped at d rows, and R_{d,e} the EGF capped in a d-row, e-column rectangle. They have unit constant terms and R_{d,e}=R_{e,d} by transposition. Let L_h be the shifted path EGF from staircase {1,...,h-1}, and L_{h,m} its width-restricted version with max part <=h+m-1. The lower block evolves by shifted moves and births, while the r upper particles evolve as ordinary partitions with <=r rows. The only coupling is between the largest lower particle and smallest upper particle.

The independent interleavings of the lower width-restricted paths and upper paths are all legal. To exceed the lower width restriction, the lower top must advance m+1 steps, and the upper bottom must advance at least one step, requiring >=r upper moves. At equality there is a unique lower path (only top advances, counting the first birth when h=1), a unique upper path (shift all particles once, top to bottom), and the last lower advance must follow every upper move. Hence, in exponential coefficients,

    F(h,m,r) = L_{h,m} I_r
                + binom(m+r,m) t^(m+r+1)/(m+r+1)! + O(t^(m+r+2)).

This proof is direct interleaving and is valid for h=1 as well. If only at most one birth is allowed, the lower block maps to ordinary partitions with <=h rows by adding the virtual particle at 0. Its width restriction becomes a rectangle. Therefore the analogous at-most-one-birth EGF B(h,m,r) satisfies

    B(h,m,r) = R_{h,m} I_r
                + binom(m+r,m) t^(m+r+1)/(m+r+1)! + O(t^(m+r+2)),

and the gap-reflection theorem gives B(h,m,r)=B(r,m,h).

The ordinary cap first removes exactly the column of length d+1, so I_d-I first occurs at degree d+1 with exponential coefficient -1. By inclusion-exclusion and transposition, the first difference between R_{d,e} and I_d I_e/I is at degree d+e+1 with coefficient binom(d+e,d): the first joint cap violation is exactly the hook with arm length e and leg length d, and its paths interleave the d and e arm/leg additions after the initial cell.

The extra-birth EGF L_h-I_h starts at degree 2h+1 with coefficient Cat_h=binom(2h,h)/(h+1), the strict two-hole ballot count for holes h,h+1. For the full three-block model F-B, the first extra-birth degree is 2h+1 with Cat_h when m>=2, and w+h+1 when m=1, by the first-two-hole formula.

## 2. Lower width interaction

We require the exact first interaction

    L_{h,m} - L_h I_m/I
        = c(h,m) t^(h+m+1)/(h+m+1)! + O(t^(h+m+2)),
    c(h,m)=binom(h+m,h) for h>=2, and c(1,m)=1.

Indeed the at-most-one-birth parts are R_{h,m} and I_h. Set C_h=L_h-I_h and C_{h,m}=L_{h,m}-R_{h,m}. Paths in C_h but not C_{h,m} delete at least the first two holes h,h+1 and move the hole h+m (the first outside the width cap) left at least once. Since all holes initially consecutive, all holes h+2,...,h+m must each move at least once to enable this, so at least 2h+m moves are required. This includes m=1, when the outside hole is the second hole itself and its deletion is already required. Thus C_{h,m}-C_h starts no earlier than 2h+m. Multiplying C_h by I_m/I only changes it at degrees >=2h+m+2. For h>=2, 2h+m>h+m+1, giving the stated ordinary hook coefficient. When h=1, equality 2h+m=h+m+1 holds. The first excluded extra-birth paths have first two holes deleted (three moves: delete first, move second, delete second), and each of holes 3,...,m+1 moves once in this order after the second hole first moves. The last deletion can be inserted in m positions in that chain, so exactly m such paths are lost. For m=1 this is the unique three-move two-birth path. The ordinary hook coefficient m+1 minus m is 1.

Consequently, relative to the unit series L_h I_m I_r/I, the first corrections in F are at h+m+1 with c(h,m), and m+r+1 with binom(m+r,m), the earlier one prevailing (add them if equal). The statement means that the first deviation is the smaller of those degrees; it does not assert an additive formula at all later degrees.

## 3. Parameter sensitivity and coefficientwise limits

Replacing any one of h,m,r=d by infinity (with other parameters fixed) changes the series first at d+1: finite minus infinite has exponential coefficient -1. For m and r this follows from Section 1 and the unique first lower width violation or ordinary row violation; coupling begins later. For h, through degree h+1 the lower shifted process is still in the at-most-one-birth model (2h+1>h+1). The ordinary lower block loses exactly one column of h+1 cells compared with unlimited rows. Its top displacement is 1, so it is compatible with every positive m and no upper moves, hence the deficit is exactly one even in the coupled model. These arguments also prove the coefficientwise limits exist. Simultaneous replacements telescope, so q parameters of value d have combined first deficit -q. For coefficients through K every parameter >=K can be clipped to K without changing them.

The one-finite-parameter limits are L_a I when h=a, and I_a I when m=a or r=a. With two finite values a<=b and the third infinite, the possible limits are

    H=R_{a,b} I                    (h infinite),
    M_a=L_a I_b,  M_b=L_b I_a      (m infinite),
    R_a=L_{a,b} I, R_b=L_{b,a} I   (r infinite).

The H identity follows from at-most-one reflection: with h tending to infinity no second birth occurs at fixed depth, reflect so that the upper block tends to infinity, and the lower ordinary block is a rectangle. The others follow directly from the interleaving model. Repeated values give the expected coincident assignments.

## 4. Equal multiset of block lengths

Fix a<=b<=c as the multiset of the three lengths. Among at-most-one series B, equal gap m gives reflection equivalence. If two gap sizes are different, the smaller gap has strictly larger first differing exponential coefficient, as follows.

If both assignments can use c as an endpoint, reflect it to the upper block. The distinct gap sizes are then a<b, the rectangle factor is the same R_{a,b} and the upper factor I_c is the same. The first coupling corrections occur at a+c+1 and b+c+1, so the first difference is positive binom(a+c,a) at a+c+1. This includes c=b. Otherwise the larger gap is the unique maximum c>b. With the smaller gap, the first deviation from the common symmetric base I_a I_b I_c/I is the positive rectangle correction binom(a+b,a) at a+b+1; with gap c neither rectangle nor coupling correction starts before a+c+1. So the first difference is positive binom(a+b,a) at a+b+1. In either case the degree is <=w=a+b+c-1 (for the first case b>=2; for the second c>=2).

For two distinct full series with the same h, exchange m<r. If h<r, Section 2's lower-width correction for the smaller gap occurs at h+m+1 before any competing correction, giving positive c(h,m). If h>=r, the B comparison with largest endpoint h gives the difference at h+m+1, and neither extra-birth contribution has begun (2h+1>h+m+1, or the even later one-hole threshold). Hence the first difference is always h+m+1<=w.

For differing h values, order them h_1<h_2. Equal m is the reflected case, already exactly classified. For distinct m, if both m>=2 the first extra-birth difference is positive Cat_{h_1} at 2h_1+1. If B's first difference is also positive it cannot cancel. If B's difference is negative and at exactly 2h_1+1, then m_1>m_2. Necessarily h_1 is the smallest value a and b=a, with m_1=c and m_2=a: if h_1=a<b, the B degree is >=a+b+1>2a+1; if h_1=b>a and h_2=c>b, m_1>m_2 forces m_1=c and B degree a+b+1<2b+1. In the only simultaneous case, the magnitude binom(2a,a) exceeds Cat_a, so no cancellation. The same argument applies when m_2=1, since its extra-birth threshold is after w. If m_1=1<m_2, then h_1=b>=2, h_2=c>b, a=1, m_2=b (if two ones were present, h_2>h_1 would force m_2=1). B first separates at c+2 before either extra-birth contribution. Thus all non-reflected distinct assignments of the same multiset separate by w.

## 5. Different multiset: exhaustive first-deficit analysis

Compare the increasingly sorted length triples. A different minimum, or a different multiplicity of the common minimum, separates at that minimum plus one by sensitivity. Otherwise consider their common initial sorted prefix, of length one or two. In each series replace all remaining dimensions by infinity. Let d be the smaller next differing dimension. Before d+1, finite and limiting series agree. At d+1 the smaller-dimension series loses q (the multiplicity of d among its remaining dimensions), whereas the other loses zero. Hence the only possible cancellation is when the two limiting series first differ exactly at d+1, the smaller-dimension series being larger by exactly q.

**One common dimension a.** If the special h assignment agrees (both h=a or both ordinary), the limits are equal and there is no cancellation. Otherwise L_a I-I_a I first differs at 2a+1 with Cat_a. Here q=1 or 2, so the only cancellations are:
- A: a=1, d=2, q=1; smaller triple (1,2,c) or (1,c,2), c>=3, and larger sorted dimensions (1,B,C), B>=3, with h not 1.
- B: a=2, d=4, q=2; smaller (2,4,4), larger sorted (2,B,C), B>=5, with h not 2.

**Two common dimensions a<=b.** Now q=1. The following comparisons of the two-finite limits exhaust all possibilities. For a<b, M_a and R_a are first above H,R_b,M_b by Cat_a at 2a+1. R_a-M_a first differs at a+b+1 by c(a,b). H-R_b is identically zero if a=1 (m=1), otherwise R_b-H first differs at 2b+1 by Cat_b. H and R_b are above M_b first at a+b+1 by binom(a+b,a). These follow respectively from the extra-birth threshold, Section 2, the rectangle identity, and L_{b,a}-R_{b,a}. For a=b there are three limits: H is above M_a at 2a+1 by binom(2a,a)-Cat_a; R_a is above H by Cat_a when a>=2, and equals H when a=1. This also accounts for R_a-M_a. Thus a magnitude-one cancellation occurs only for a=1:
- C: (a,b)=(1,2), d=2; smaller (1,2,2), larger sorted (1,2,C), C>=3, h not 1.
- D: a=1<b, d=b+1; smaller R_1 assignment (1,b,b+1), larger M_1 assignment (1,C,b), C>=b+2.
- E: a=b=1, d=2; smaller H/R assignment (2,1,1) or (1,1,2), larger M assignment (1,C,1), C>=3.

All other different-multiset pairs have separated by the smaller next differing dimension plus one, or an earlier limit difference, hence by the maximum width.

## 6. The unbounded exceptional family A

At depth 4 the smaller triple (1,2,c) has coefficient 41 if c=3, 42 otherwise; (1,c,2) has 40 if c=3, 41 otherwise. The larger triples have coefficient 43 if B>=4, 42 if B=3<C, 41 if B=C=3. This follows from the one-finite limit I_1 I (coefficient 43), the two-finite limits L_{1,2}I and L_1 I_2 (coefficients 42 and 41), and sensitivity. In particular (1,c,2) can remain only for c>=4 and B=C=3; the finite table below separates those by degree 6.

For (1,2,c) we need only B=3. Put P_3=sum_(j=0)^3 t^j/j!. We have the exact identities L_{1,2}=P_3 (the finite-down chain from holes 1,2), L_{3,1}=P_3, and R_{1,3}=P_3. Thus three possible larger families, (3,1,C), (C,1,3), (C,3,1), have the same coefficientwise limit P_3 I as C tends to infinity, equal to the smaller family's c-infinite limit. If c!=C, sensitivity separates at min(c,C)+1. If c=C, compare the actual coupling:
- (1,2,c) is P_3 I_c until its positive correction at c+3.
- (3,1,c) is P_3 I_c until its positive correction at c+2.
- (c,1,3) agrees with (3,1,c) at those depths by at-most-one reflection, since both two-birth thresholds are later.
- (c,3,1) agrees with P_3 I_c through c+3: its at-most-one reflection is (1,3,c), with coupling at c+4, and its extra births begin at 2c+1>=c+4 for c>=3.
This separates the equal-c pairs at c+2 or c+3, at most their maximum width. The remaining assignment (3,C,1), C>=4 (C=3 is already in the preceding family), has limit L_3 I_1. After equality at degree 4 requires c>=4, the limit difference at degree 5 is +4 in favor of P_3 I, the rectangle hook coefficient. Either finite large parameter at value 4 changes that coefficient by only -1, so separation occurs by 5. This handles the infinite part of A.

## 7. The unbounded exceptional family D

Let b>=2 and n=b+3. The competing triples are (1,b,b+1) and (1,C,b), C>=b+2. Their coupling corrections start after degree n. Let A=L_1, X_d=A-L_{1,d}, Y_d=I-I_d. The first three nonzero exponential coefficients of X_b, at degrees b+1,b+2,b+3, are

    1, b+1, binom(b+2,2),

by listing strict shapes whose max exceeds b (at the last depth: (b+3), (b+2,1), (b+1,2)) and applying the two-row ballot count. Similarly Y_b has coefficients 1,b+2,(b+2)^2, by ordinary transpose and the ordinary two-row ballot/hook counts of the corresponding row-exceeding shapes; Y_{b+1} starts one degree later with coefficients 1,b+3. Now compare (A-X_b)(I-Y_{b+1}) and (A-X_C)(I-Y_b). Products of deficits start beyond n. Their difference through n is A(Y_b-Y_{b+1})-X_b I+X_C I. At b+1 and b+2 the coefficients cancel. Using A_1=A_2=I_1=1 and I_2=2, the exponential coefficient at n simplifies to

    (b+2)^2-(b+3)-binom(b+2,2)-binom(b+3,2)+1_(C=b+2)
      = -(b+3)+1_(C=b+2),

which is strictly negative. The first separation is n<=max width (the larger width is C+b>=2b+2).

## 8. Four finite tables, explicitly clipped

The residual finite cases use only the defining exact recurrence a_0(S)=1, a_(k+1)(S)=sum_{T child of S} a_k(T). By Section 3, at depths <=K every larger parameter can be clipped to K; enumerate all distinct role permutations of the displayed finite ranges. The following are complete coefficient sets, not statistical samples.

| Case | K | Smaller coefficient(s) | Larger possibilities |
|---|---:|---|---|
| A residual: (1,c,2), c=4,5,6 vs (3,1,3),(3,3,1) | 6 | (a5,a6)=(130,417),(131,427),(131,428) | (130,425),(126,392) |
| B: (2,4,4) vs (2,B,C), 5<=B<=C<=6, h!=2 | 6 | a6=1027 | 1030,1031,1032 |
| C: (1,2,2) vs (1,2,C), 3<=C<=5, h!=1 | 5 | (a4,a5)=(34,96) | (34,92),(35,97),(35,98),(37,106),(37,110),(38,115),(38,116) |
| E: (2,1,1) or (1,1,2) vs (1,C,1), 3<=C<=5 | 5 | (a4,a5)=(21,54),(21,51) | (21,52),(22,56),(22,57) |

Each row's sets are disjoint. The width bounds are respectively >=6,>=11,>=5,>=4. Only E with C=3 gives maximum width 4; those two comparisons first differ at 5. The recurrence and finite enumeration are included in [the exact script](../sims/shifted_one_gap_agent9.py).

## 9. Complete two-choice cutoff

Different a_1 already separates at depth 1. Staircase width u has L_{u+1}, agreeing with I_{u+1} until extra births at 2u+3. Against a larger staircase, its first ordinary cap deficit is at u+2, before that extra-birth threshold. So staircase pairs separate by W+1, which is <=ceil(3W/2) for W>=1. Sections 4-8 separate all non-reflected one-gap pairs by W except the stated width-four case; Section 5 of the reflected-pair manuscript handles all reflected pairs within the conjectured cutoff. The one-hole lower examples (and small staircase pairs) attain the bound. Therefore the sharp prefix on a_1<=2 is exactly ceil(3W/2).

The finite-table script also checks the unbounded D formula in 30 parameter cases and exact census separation for all 2,515 shape/width instances in the two-choice class through W=15. These sweeps are diagnostics; only the four explicitly bounded tables are part of the proof. No independent review or external novelty claim for this new companion; no original-problem count increment. The general upper problem now reduces to non-reflected pairs with a_1>=3.
