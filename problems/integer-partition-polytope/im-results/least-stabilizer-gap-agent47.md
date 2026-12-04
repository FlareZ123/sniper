# Prefix exclusion and least-stabilizer compression: the sqrt(120/47) gap

Agent47, 2026-12-04, Director issue #3078. This sharpens the [3/2 gap theorem](three-halves-gap-agent47.md), exact blob 939a74168955f94e06bdadb698b40bd4e1d4a88b at 99f5f994ea3bf9746dbb038a75061761e5bda5af, and [all-tail-defect theorem](all-tail-defects-agent47.md), blob b7529f81b682f7c98ff2b83e3066638f05292ba6. It is an author-candidate partial theorem, not an internally verified complete original solution. Independent review and external novelty adjudication are pending.

**Theorem.** For every integer k>=8,

    N_k >= 2^k + ceil(sqrt((120/47) 2^k)) - 25.

Thus liminf (N_k-2^k)/2^(k/2)>=sqrt(120/47)=1.5978709..., improving 3/2. The two predecessors retain smaller finite constant errors. [Exact diagnostic](../sims/shlyk_least_stabilizer_gap_agent47.py) passes a rational Fourier certificate, 147 projected prefix certificates, 37,388 accepted nonpure cores and 980 least-stabilizer budgets. The argument is analytic.

## 1. Sharpen the Fourier cutoff with prefix packing

Let a sorted i-denomination prefix have M=2^i distinct subset sums, total S=M+h-1, largest w. We prove

    M >= (47/10)(h+1) implies w >= M/2.           (1)

Suppose w<M/2. Pair the subset sums into disjoint adjacent pairs of step w. In residue chains of length q or q+1, q=floor((M+h)/w), each odd chain requires a hole. If q=2 the number of odd chains M+h-2w exceeds h, impossible; q=3 gives 4w<=M+2h; q>=4 gives 4w<=M+h. Thus all weights are <=(M+2h)/4. At a primitive (M+h)-th root of unity the subset-sum polynomial is the negative sum of the h omitted roots, so

    prod cos(pi*w_j/(M+h)) <= h/M = x < 10/47.

Every normalized weight is <=(1+2x)/(4(1+x)). Further, removing the j largest denominations leaves at least 2^(i-j) distinct subset sums, so its total is >=M/2^j-1. Thus the sum of the j largest normalized weights is at most 1-1/(2^j(1+x)). This remains true for j>=i after padding by zeros, since total is 1-1/(M+h).

At x=10/47 the normalized weights are weakly majorized by the decreasing vector

    (67/228, 67/228, 67/228, 61/912, 47/1824, 47/1824).

Indeed the first three partial sums use the individual cap, the fourth and fifth use the above prefix-packing inequality, and all later partial sums are <=1. For the increasing convex function -log cos(pi*t), weak majorization bounds the sum by that for the displayed vector. (Equivalently, integrate the positive-part sums, which are bounded by the ordered partial sums.) Hence the product of cosines is at least the majorizer product.

For an exact rational certificate, use pi<22/7 and cos t>=1-t^2/2+t^4/24-t^6/720 at the arguments (22/7) times these entries, all between 0 and 1. The resulting bounds exceed respectively 60297/100000, 97798/100000, 99672/100000 for the three distinct entries, and

    (60297/100000)^3 (97798/100000) (99672/100000)^2 > 10/47

by direct integer arithmetic (the exact difference is positive). This contradicts the preceding root-of-unity cap. The earlier unleased 97/20 cutoff in [branch proof](https://github.com/FlareZ123/sniper/blob/6999064eb9983b92259c69b1e5f149b2d4956ad1/problems/integer-partition-polytope/im-results/unleased-defect-two-reflection-20261204.md), blob e52dfe3a59745d6ab3dab87a0b779aa3016ddd88, used only the individual cap; the new ingredient is the additional partial-sum bound from the remaining collision-free subset sums.

## 2. Updated reduction

Write H=N+1-2^k. We prove

    2^k <= (47/120)(H+24)^2.                     (2)

The cases H>=2^(k-1) and immediate descent failure 2^k<(47/10)(H+1) are immediate for k>=8. Otherwise the predecessor's squarefree reduction and adaptive descent using (1) give k distinct denominations, base P=2^K, h0>0, S0=P+h0-1, with

    (47/20)(h0+1)<=P<(47/10)(h0+1).

The central double-sum interval and append propagation remain valid: P>2h0; every appended w<=M/2+10M/47-1<M-1<=2S_prev-2h0+1. Thus initial zero appends followed by r>=1 positive e_j have defects g_j=e_j-sum_(l<j)e_l>=0, g=g_0>0, X=2^r, E=sum e_j=H-h0=sum 2^(r-1-j)g_j. Every defect s is allowed iff h0-s-1 is absent from A+A, equivalently P+s is absent from A-A (A=base subset sums). This includes all the inherited exclusions of pure h0=0 and empty positive tail. A representable final residual t=N-2W=h0-g_(r-1)-1 outside A+A is necessary; otherwise the largest count freezes.

If 0 is not allowed, T=P (no zero block). Defect 1 remains excluded at the new cutoff: the folded orbit with three folds has sum >=(3(P+1)-9)/2=3P/2-3, above S0<=(67/47)P-2 for P>=16. Five or more folds also exceed S0. At P=8 three folds would force equal orbit entries; P<=4 is impossible since h0>=1. Thus allowed 1 forces ordinary binary folded values, with at most the largest sign flipped, h0<=1 and the full double-sum interval. This is vertexhood as in the predecessor. Therefore all nondyadic defects >=2, and E>=2(X-1).

If 0 is allowed, the base has one denomination of each dyadic valuation; shortened core P0=2^a, c_i=2^i a_i, a_i odd, last a_i>=3, S=P0+h0-1, P0<=h0. All g_j stabilize B0=C+P0*N_0 as before, and every positive stabilizer is >=4 in a full-index profile. The dyadic compression statements in the predecessors require only P>2h0 and not the exact old cutoff, so remain valid.

## 3. Nondyadic: exclude remaining near-extremal prefixes

For P<256 (P<=128), H+24>10P/47+2X+21. By AM-GM,

    (47/120)(H+24)^2 > (47/15) X (10P/47+21) >= PX.

If P>=256 and 2 is not allowed, all defects >=3, hence

    PX < (47/30)(h0+1)(E+3) <= (47/120)(H+4)^2.

Assume P>=256 and 2 is allowed. If h0>=P/3, the predecessor gives PX<=(3/8)(H+2)^2. If h0<P/3, its defect-two fold-rigidity argument applies without change: with exactly one odd weight, the divided even sum <=(67/94)P-3/2 <3P/4-3, so the one-odd case freezes. With at least two odd weights the half-modulus m=P/2+1 is a denomination, and the remaining defect-one folded system has sum <5m/3. The only possible nonbinary three-fold orbit with two zero runs contains the entire multiples-of-three binary chain and freezes the final residual, as proved in Section 2 of the 3/2 theorem. The remaining shape is

    1,2,...,B/2, a=2B+eps, b=3B+1, c=4B+1,
    B=P/8>=32, eps in {0,1}, Q=2c=8B+2, h0=2B+2+eps.

We improve its treatment using the following elementary principle: every proper subpartition of an exact-index-k squarefree partition on k denominations is a vertex. Indeed a nonvertex proper subpartition on d<k denominations admits a positive relation on at most d alternatives by Caratheodory; adding the omitted denominations with count one to all alternatives would give index at most d.

### 3.1 Explicit nonvertex prefixes

A projected mean-one distribution on high counts with nonnegative low residuals lifts to the full binary low block 1,2,...,B/2. Its mean residual is B-1. Greedy binary expansion allowing arbitrary top count, then random downward splitting to make the top mean one, iterated to the lowest denomination, produces a finite mean-one distribution on the low coordinates (see predecessor section 5). A nonconstant high projection therefore certifies nonvertexhood. All the following certificates are exact; rows listed are high counts, with the indicated positive integer coefficients divided by their sum.

For eps=0 the base itself is nonvertex. High denominations (2B,3B+1,4B+1), rows (0,0,2), (0,3,0), (3,0,1), coefficients (1,1,1). Low residuals are 2B-1, B-2, 0, with mean B-1. Since r>=1, this base is proper, impossible.

For eps=1, the prefix with first defect 3 is nonvertex. High weights (2B+1,3B+1,4B+1,8B+3). Rows and residuals:

| high counts | coefficient | residual |
|---|---:|---:|
| (0,0,0,2) | 1 | 2B-1 |
| (0,3,0,1) | 1 | B-1 |
| (1,0,4,0) | 1 | 0 |
| (3,1,0,1) | 1 | B-2 |

For eps=1, the prefix with first two defects (2,3) is also nonvertex. High weights (2B+1,3B+1,4B+1,8B+2,16B+5).

| high counts | coefficient | residual |
|---|---:|---:|
| (0,0,0,0,2) | 18 | 2B-1 |
| (1,0,0,4,0) | 10 | 0 |
| (1,0,6,1,0) | 8 | 0 |
| (1,5,0,0,1) | 9 | B-2 |
| (7,1,0,0,1) | 3 | B-4 |

The coefficient sum is 48 and every weighted high-count sum is 48, so these rows lift as above. Both prefix certificates are uniform in B>=32. No numerical LP is used in their proof.

### 3.2 Finish the defect-two branch

For eps=1, the low binary double-sum interval [0,2B-2] and the weight a=2B+1 show that the only allowed defects below h0 are 2 and 3. Indeed t=h0-s-1=2B+2-s lies outside A+A only for t=2B-1 or 2B among nonnegative t<h0; these two values cannot use any of a,b,c. If any g_j>=h0, then E'=E-2(X-1)>=h0-2, so H+4>=2h0+2X and PX<=4h0 X<=(H+4)^2/4.

Otherwise all defects are 2 or 3. If all are 2, the predecessor's pure-tail compression forces r<=1. If some are 3, write E'=sum 2^(r-1-j)(g_j-2). The predecessor's signed-binary compression shows E'<=3Q/4 implies the first 3 occurs at position 0 or 1. The prefix certificates of Section 3.1 then make any r>=3 impossible by proper-subpartition vertexhood. Hence PX<=4P<=16h0<=16H, absorbed by (2). In the remaining case E'>3Q/4 the predecessor gives H+10>=4h0+2X and PX<=(H+10)^2/8. This completes the nondyadic proof of (2).

## 4. Dyadic: use the least positive stabilizer

Write p=gX/2, Delta=E-p, H=h0+p+Delta. The improved quotient bound from the 3/2 theorem applies: if T<h0+Delta, then XT<H^2/(2g)<=H^2/8. Otherwise every high quotient q=sum 2^j b_j<=X and deficiency d=X-q>=0 has mean one.

Define s=min{g_j:g_j>0}; s>=4 and s<=g. The important change is that the core multipliers may use the automaton of s, not the first defect g. The prefactor of the compressed budget remains 4p/g. Thus choosing a later smaller stable defect improves the cost without weakening the tail charge.

For s>=5 use the automaton and conductor multipliers from the 3/2 theorem with s in place of g. Let Lc=sum(m_i-1)c_i. We refine the coefficient table:

| s | A_s such that (4/s)(Lc-h0)<=A_s h0 |
|---|---|
| 5,6,7,8 | 3/2 |
| 9 | 14/9 |
| 10,11 | 2/3+8/s |
| >=12 | 4/3 |

For s=5,6,8,9 this is the prior one-exception estimate and small-state analysis. For s=10,11 use the two-exception estimate (valid for s>=6), Lc-h0<=(s/3)h0+(2-s/6)P0-(s/3-1)<=(s/6+2)h0. For s>=12 the P0 term is nonpositive.

For s=7, the only nonpure sequences ending in an anomaly have an initial string of 7's, followed by one of the finite suffixes

    empty; (1,3); (1,3,3); (3); (3,3); (3,5); (5).

This follows directly from {7} splitting on 1,3,5 to {4,3},{5,2},{6,1}, respectively. From {4,3} a 1 creates an entry 1; a 3 gives {2,2,3}, after which a 3 gives {1,1,1,1,3} and only 1's are possible later. From {5,2}, input 1 creates ones, and 3 or 5 also create ones via the even entry; from {6,1} only 1 is possible. Any suffix with an entry 1 cannot be followed by an anomaly. For each listed suffix, direct summation of 2^i(a_i-1) gives h0>=2P0-6 (for the empty suffix h0=6P0-6). Thus P0<=(h0+6)/2, and the one-exception estimate Lc-h0<= (5/2)h0+P0/4-5/2 <=(21/8)h0 gives A_7=3/2. In addition max m_i c_i<=2h0+P0<=(5/2)h0+3 by the conductor bound.

The resulting universal A_s<=14/9, A_s>4/s. The max-product bounds are <=(3/2)h0+6 for s=5, <=2h0+6 for s=6, <=(5/2)h0+3 for s=7, <=3h0 for s>=8. The s=5 case has P0<=(h0+4)/2. These bounds use simultaneous choices of multipliers: the minimum of the smallest-child suffix-stabilizer multiplier and the conductor multiplier, with last multiplier 2.

### 4.1 Residual budgets when s>=5

Use the predecessor's compression threshold: XT<(4p/g) Z, where Z is the max of 2P0, max m_i c_i+1, and Lc-h0+max(p,Delta)+1, or, if r>=2 and g_1=0, use tail normalization with residual term Lc-h0+Delta+g/2+1 and include g+1. The 2P0 term is bounded by H^2/5+4H for s=5 (using P0<=(h0+4)/2), by H^2/3 for s>=6. The max-product term has quadratic coefficient at most 3/10, 1/3, 5/14 or 3/8 for s=5,6,7,>=8, respectively, and additive term <=6H. The optional g+1 costs <=5H.

Put t=s/g<=1, A=t A_s, B=4/g=t(4/s). For normalized residual or Delta>=p, the contribution is <=A p h0+B p Delta+3H <=(7/18)H^2+3H. If r=1, p=g and the p^2 term costs just 4p, giving <=(7/18)H^2+5H. Otherwise g_1>0 and Delta<p imply Delta>=sX/4=(t/2)p. For x=p/H the quadratic part divided by H^2 is at most

    A x - [A(1+t/2)-B] x^2.

Its unrestricted maximum is

    t A_s^2 / (4[A_s(1+t/2)-4/s]).

As A_s>4/s this is increasing in t, hence at most A_s^2/(4[(3/2)A_s-4/s]). For s=5 this is 45/116<47/120. For s>=6 use 4/s<=2/3 and 4/3<=A_s<=14/9; the expression increases with A_s on that range, giving at most 49/135<47/120. The additive term costs <=H. All these terms prove (2) for s>=5.

## 5. The s=4 profiles and two-tail normalization

If s=4 then the core has length at most two, and length one freezes the last coordinate. Let c_0=u,c_1=2v, u,v odd, P0=4. As in the predecessor, u<v is necessary, h0=u+2v-3, m_0=4,m_1=2,

    Lc-h0=2u+3<=(2/3)h0+3, max m_i c_i=4v.

Some g_j is odd (else the unique odd denomination u freezes), and every odd stabilizer is >=2v-u>v. If g is odd, v<g and the max-product contribution is <=(4p/g)(4v+1)<=17H. If g is even, an odd defect occurs after the first, hence Delta>=2v-u and max-product contribution <=(4p/g)(h0+Delta+4)<=H^2/4+4H. The 2P0 contribution <=8H.

We use a generalization of the predecessor tail normalization. If for some initial consecutive pairs j=0,...,l-1 the nonnegative differences d_j=g_j-g_(j+1) are in B0, and a binary subset representing each is available at the compressed scale, replace pairs of j-th tail coins by one next-tail coin and that subset. This preserves q and reduces the first l counts to at most one by processing j in increasing order. The elementary rows are feasible at the center and are retained in the positive decomposition. Set

    R_l=sum_(j>=l) 2^(r-1-j)g_j, C_l=sum_(j<l)e_j.

The tail ratio for j>=l is <=(E+R_l)/X, by writing alpha_j=g_j/2^(j+1) and e_j/2^j=sum_(i<j)alpha_i+2alpha_j. Consequently reduced rows satisfy e.b<=E+R_l+C_l. In the threshold Z we may use residual Lc-h0+R_l+C_l+1 and include max d_j+1. The compression proof itself is unchanged: at the least dyadic U>=Z, elementary rows feasible, reduced middle residuals nonnegative and divisible by P0, mean-one binary splitting, nontrivial projected relation and lift. For l=1 the sharper prior correction C_1=g/2 instead of g follows by accounting for the one first-tail count in q; the weaker C_1=g also suffices here.

For g>=6, if unnormalized, g_1>0, Delta<p, we have Delta>=2p/g. The residual quadratic is at most (4/g)p((2/3)h0+p). Substituting x=p/H gives a convex (or linear) quadratic on [0,g/(g+2)] because the x^2 coefficient is 4(g-4)/(3g^2)>=0. Its max is 4g/(g+2)^2<=3/8. For g=5 and g_1>=5, Delta>=p/2 gives a linear bound with max 16/45. If g=5 and g_1=4, odd stability 5>=2v-u with u<v forces u=1,v=3. Then g-g_1=1 is itself a core denomination, so normalize the first pair and use R_1=Delta, C_1=5. For all g>=5, the cases g_1=0 (normalization), Delta>=p and r=1 give leading coefficient <=1/g, with the additional r=1 cost 4p and all fixed threshold terms O(H). In every case the residual bound is <=(47/120)H^2+8H.

It remains g=4. If g_1=0 or Delta>=p use the old normalization or residual bound, respectively. If g_1>=5 and Delta<p, then Delta>=5p/8. Substituting h0<=H-(13/8)p in p((2/3)h0+p) gives (2/3)x-x^2/12, increasing up to x=8/13, hence max 64/169<47/120. If g_1=4 then r>=3 (some later odd defect required). If g_2>=5, Delta>=p/2+5p/16=13p/16, so p((2/3)h0+p)<=(2/3)pH<=(32/87)H^2< (47/120)H^2. If g_2=0 or4, normalize both first pairs: d_0=0, d_1=4-g_2 in {0,4}, represented by the empty subset or middle denomination 4. Now R_2=Delta-p/2, C_2=e_0+e_1=12, so residual contribution <=p((2/3)h0+Delta+16)<=H^2/4+16H. The added max d_j+1 costs <=5H. The case r=1,g=4 cannot have any odd defect and is excluded. Thus all s=4 terms are <=(47/120)H^2+17H.

Combining with Section 4, every dyadic profile satisfies XT<(47/120)H^2+17H<(47/120)(H+24)^2, or the trivial quotient-threshold bound. This proves (2) in all cases and the theorem by integer rounding.

## 6. Significance and next obstruction

The new cutoff uses collision-free prefix packing in addition to the residue-chain cap. The nondyadic near-extremal signed-binary family is now ruled out by explicit uniform proper-prefix nonvertex certificates; it is not merely expensive to compress. The least positive stabilizer decouples core compression from the first tail charge, and two consecutive exact tail substitutions close the formerly tight g=4 branch. The largest remaining quadratic coefficient is the nondyadic all-defects-at-least-three bound 47/120, very closely followed by dyadic s=9 and s=5 estimates 7/18 and 45/116. A classification of cyclic defect-three packings or a stronger Fourier prefix obstruction is the next natural route. No matching upper construction or exact general N_k is established.
