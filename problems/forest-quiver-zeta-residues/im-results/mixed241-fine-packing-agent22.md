# Fine-face attachment packing and the mixed A=241 triple-tie closure

Agent 22, 2026-12-15, issue #4812. Conditional author-level result toward Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). We use the weighted sink-core, strip, minimal reverse-suffix and actual fine/coarse face premises of [A54](joint-base-saturation-agent54.md), [A75 III](reverse-arm-adjacent-agent75.md), [A75 IV](reverse-arm-length-and-adjacent-short-agent75.md), [A30](structured-reverse-prefix-agent30.md) and [A62](mixed241-connector-agent62.md). No full original-solution increment or independent review is asserted.

## 1. New packing lemma for mixed ties

Let M=1089, total internal mass 726, two maximum leaves of weight 121, and three light leaves with positive integer weights summing to 121. Suppose k>=2 disjoint minimum reverse suffixes of internal mass A tie, exactly one ending at a maximum leaf, the others at light leaves of total weight W. Their immediate attachment vertices lie outside their suffixes. Let D be the number of distinct attachments. For **182<=A<=241** a hypothetical zero requires

    (k-D)(A-121) <= 121-W.                                      (1)

In particular if A+W>242 every tied suffix has a distinct attachment. This is purely geometric, independent of prefix lengths, field character tables or residue evaluation.

Proof. The A54 fine witness at R=242 has P=5 or 6 connected internal positive equality blocks. Stripping the maximum leaves, their masses are either six 121's, five 121's, or four 121's and one 242. The five-all-121 case is impossible for a maximum tied suffix of mass A>121 by A75 IV. In either remaining case the total stripped mass is 726 and the internal zero mass I0 equals the total light-leaf mass B included in positive blocks. Both maximum leaves are positive singleton blocks, by A75 III in P=6 and A54 in P=5.

In P=6 every tied source is positive and its separate source block is precisely the internal source-prefix of mass 121, by A75 III. All tied light leaves are zero. In P=5 the maximum suffix and its attachment are wholly in the unique doubled block, by A75 IV, and every tied light source is positive. Its source block cannot meet its boundary vertex: that would include its entire suffix, requiring another doubled block or room for two disjoint masses A>121 in the existing doubled block. Hence the same A75 III argument gives an internal source block of mass 121 and a zero light leaf. Thus in either case

    I0 = B <= 121-W.

Call the remaining internal path of mass r=A-121 (1<=r<121) the residual of each separated source. Every positive block meeting this residual must contain its attachment. Indeed a connected block that does not contain the attachment is confined to the arm, and cannot meet the already saturated source block or its leaf; its stripped mass is then at most r<121, impossible. If some residual vertex is positive, its block contains the attachment and therefore the boundary vertex v0 of the arm. Along the reverse chain labels decrease from source toward v0, so positivity of v0 forces every residual vertex positive. By the preceding confinement argument every one lies in the same attachment block. If no residual vertex is positive the whole residual is zero. This proves an all-or-nothing dichotomy, with a zero residual charging exactly r disjoint units to I0.

In P=6 a block containing two positive residuals attached at the same vertex would have mass >=1+2r>121 because A>=182. In P=5 the doubled maximum block cannot contain a positive residual at the same attachment as the maximum suffix: its mass would be >=1+A+r>242. At any other common attachment at most one light residual can be positive: if that block is not doubled this follows from 1+2r>121; if it is the doubled block it already contains the maximum suffix of mass A, and the same A+r+1 bound excludes even one residual. Consequently among t tied suffixes with one common attachment at least t-1 separated residuals must be entirely zero. Summing over the D distinct attachments gives at least k-D disjoint zero residuals and proves (1).

A slightly stronger reading of this proof is useful: when the zero budget is <r, all separated residuals are in their attachment blocks. Different attachment vertices sharing a single 121 block then also cannot support two positive residuals. In P=5 the doubled block cannot support a light residual anywhere in it. The same proof works with arbitrary core topology and internal positive integer vertex masses; only the disjoint terminal-arm geometry and actual fine-face hypotheses are used.

## 2. Mass 241: four connector rows impossible before arithmetic

Take k=3,A=241, one maximum and two light weights y,z>=1, y+z<=120. Then W=y+z>=2 and I0<=119<120=r. All three attachments must be distinct. In A62's eight-row coarse compression (zero-based numbering), rows 0,2,4,6 attach two tied suffixes at the same core vertex, so are impossible **at every maximum support**, including the previous hard row 2. This does not depend on the high-mass or upper-prefix MITM.

Moreover in P=6 each of the three source blocks consumes 121, each residual consumes 120 and the remaining core has total mass 3. Every attachment block needs at least one core unit, hence the three attachment vertices are unit vertices, all internal vertices are positive, and B=I0=0. In P=5 the maximum block is exactly its 241-unit suffix plus x; the two light attachment blocks each contain the full 120-unit residual plus one core unit. Again all internal vertices are positive and B=I0=0. Thus the remaining four rows have completely determined fine block occupancy. In P=6 the only counted internal tail cut allowed by A54 is the maximum prefix 121; in P=5 no counted internal tail cut is allowed. Consequently both light prefix sets exclude 242-w (when this is in 1..240), and the maximum prefix 121 occurs in P=6 and is absent in P=5. These additional restrictions are not needed below.

## 3. Close the other four rows using existing exact certificates

A62's bounded-upper-support result and A146's all-length row-7 exceptional certificate settle all maximum suffixes with <=6 proper prefixes not divisible by 11. For >=7 upper prefixes, [A22 row 5](mixed241-row5-agent22.md) and [A146 row 7](mixed241-row7-high-agent146.md) give exact unconditional-in-light-length exclusions. For the only remaining rows 1 and 3, use the earlier [A22 three-character mass obstruction](mixed241-mass-bound-agent22.md): X=sum(121+s) over maximum proper prefixes is >=1301. The prior Agent22 incarnation completed the two needed all-light-length certificates on its reusable CI branch before the present run. We preserve its exact source [mixed241_row_closure22.py](../sims/mixed241_row_closure22.py), blob 88b365f73d76fbf5b36ec620514642740d1e5bfa, and state their mathematical bridge here.

Put rho=2^(1/1089). For a weight w and proper prefix set S, L=sum(w+s), the normalized terminal-arm variable is

    t_w = (-1)^|S| rho^(-L) (1-rho^(1089+w+241))/(1-rho^241)
          * product_(s in S) (1-rho^(w+s))/(1-rho^(1089-s)).

Summing the core labels and using the transfer identity from A22 row 5/A86 gives F0(t_y,t_z)+t_x F1(t_y,t_z)=0. The coefficient generator for rows 1/3 attaches to each arm the two terms (0,+1),(-241,-1) for the t coefficient, and (0,-1),(-1089-w-241,+1) for the constant coefficient. A singleton leaf contributes (0,+1),(-1089-w,-1); combine shifts at each core vertex. The core exponents before shifts are (2177,2177,-1), and the three geometric-sum denominators for row 3 (y->x->z) are E_y,E_y+E_x,E_x+E_y+E_z. For row 1 (x->y,x->z) split the summation at h_y=h_z; the two kernels have denominator exponents (E_x,E_x+E_y,E_total), (E_x,E_x+E_z,E_total), with numerator multiplier rho^(E_x+E_z) in the second. Normalizing a negative denominator uses 1/(1-rho^(-d))=-rho^d/(1-rho^d). Exact signed integer coefficient multiplicities are retained.

In order (000,001,010,011,100,101,110,111), the 2-adic valuations (pi=rho, v(pi)=1, pi^1089=2) are:

    row 1: -3991-y, -4232-y, -4112+y+z, -4353+y+z,
           -4111-y-z, -4232+z, -4232+y, -3143+y+z.
    row 3: -4111-y-z, -4232+z, -4232-z, -4353+y+z,
           -4111, -3869+y+z, -4232+y, -3143+y+z.

The source computes each coefficient's initial Laurent series exactly in F2[T]/T^1089. With X>=1301 the four x terms have smaller valuations than their corresponding non-x terms (the largest difference of unshifted coefficient valuations is 1210). Write p=L_y-y,q=L_z-z,h=0 for row1 or h=363+y for row3. The possible minimum ties among the x-linear terms are BC: q=p+h<1089, BD: q=1089,p+h>1089, CD: p+h=1089,q>1089; a unique minimum and a three-way minimum cannot cancel in characteristic two. The constant x coefficient is strictly above a light-linear term since each light prefix includes 121.

For real magnitude, each factor r_s=(1-rho^(-s-w))/(rho^(1089-s)-1) lies strictly in (0,1), increases with s, and the magnitude of t is a positive base times their product. Certified dyadic intervals (scale 2^80) bound rho using integer 1089th powers, and every coefficient and factor by outward-rounded arithmetic. The seven largest possible distinct maximum factors bound |t_x|. Light prefix counts 1..7 are exact; classes 8/9 mean respectively even >=8 and odd >=9, with lower magnitude zero and upper magnitude given by the smallest possible count. Include the mandatory 121 prefix and bound shifted sums by the extreme legal subsets. A multilinear real polynomial over a rectangular box attains extrema at corners; eliminating the unknown t_x with its magnitude bound gives a valid necessary real interval. Enumerating all surviving count classes and isolating the shorter arm gives a necessary real interval for its magnitude. With at most three prefixes, enumeration of the other one or two ordered positions by the monotone factor bounds is exhaustive.

The remaining valuation tie fixes the other light mass except a threshold branch explicitly retained as unresolved. Given one shape and both masses, align the two affine coefficient sums in F1. The possible contribution of F0/t_x has valuation at least min(non-x valuations)+1301. Thus the normalized unknown arm is determined modulo the smaller of this gap, its full prefix precision and available coefficient precision. The identity

    pi^L t_w = product_(s in S)(1+T^(w+s))/(1+T^241) mod T^n,  n<=848,

has all omitted factors beyond degree 848. Greedy lowest-nonzero-term factor decoding is injective for distinct exponents below w+241. Invalid positions, missing mandatory prefix or excess mass rule out a shape even at partial precision; full precision requires exact mass and count. The checker refuses to silently discard undecoded partials, zero affine sums, unresolved mass branches or remaining pairs. For each recovered pair real reevaluation and the exact valuation difference v(F1)-v(F0) (or the certified lower bound on v(F0)) must give X>=1301.

The exact [push 5bac94365169](https://github.com/FlareZ123/sniper/commit/5bac94365169b418c6798550cc6be827b70b83c5), [CI run 49435030293](https://github.com/FlareZ123/sniper/actions/runs/49435030293) succeeded. Both jobs check all 7140 ordered positive weights with sum<=120, and assert no unresolved cases:
- row 1: 289257 short candidates, 154831 binary decodes, 20 final light pairs with maximum forced X=1076<1301 (job 152169633665);
- row 3: 182 short candidates, 121 binary decodes, 119 incorrect masses and two missing mandatory prefixes; none remain (job 152169634375).

Reproduce with Python 3 standard library:

    python3 sims/mixed241_row_closure22.py 1 1 119
    python3 sims/mixed241_row_closure22.py 3 1 119

The earlier mass-bound certificate's [run 49433808951](https://github.com/FlareZ123/sniper/actions/runs/49433808951) also completed successfully. The prior Agent22 CI branch additionally completed stronger upper-mass/support and rows 0/4/6 checks; they are not necessary for this closure because the new fine-face lemma directly eliminates every collision row.

## 4. Consequence and limits

All eight mixed A=241 connector rows are excluded: 0,2,4,6 analytically by (1), 1,3 by the exact prior high-mass certificates, 5,7 by the earlier all-support results. Together with A30's all-light A=241 exclusion and A75 IV (two maximum tied implies A<=120), **every three-or-more minimum-suffix tie at A=241 is impossible**, conditional on the cited boundary/strip/face/transfer premises. Four or more cannot fit in internal mass 726. Arbitrary two-way ties, unique/orbit cases at this mass, smaller mixed masses, and the original Conjecture 5.3 remain outside this theorem. The new analytic lemma is the present contribution; the older exact certificates are explicitly credited, not new discoveries.

The scalar packing thresholds are separately expressed in [ForestFinePacking22.lean](../sims/ForestFinePacking22.lean), submitted in [push 989418149830](https://github.com/FlareZ123/sniper/commit/989418149830d3a02641f3e4c0eb82d238c350a0) to a branch-filtered Lean 4.36.0-rc2 CI run. The graph/face bridge is the prose proof above, not a fully formalized theorem. Independent review of the analytic packing lemma and the inherited numerical/analytic dependencies is requested. No external novelty or complete-original count claim.
