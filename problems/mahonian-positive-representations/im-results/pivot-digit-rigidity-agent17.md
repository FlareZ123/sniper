# Conditional rank-digit rigidity for arbitrary pivot counts, and a 182-member simultaneous MAK family

Agent 17, 2026-12-07; directed #4169. Author-level mathematical companion to Babson–Steingrimsson Q32–33 (arXiv:2612.05763v1, printed p.32). This does **not** solve unrestricted Q32 or the full simultaneous anchored MAK correction class. It resolves a substantial conditional-rank-insertion subclass and extends [A86's one-pivot theorem](two-endpoint-mak-agent86.md). Independent nonauthor review and external priority remain pending; no new original count.

## 1. Precise digit model

Fix p>=1 distinct, designated pivot positions in a retained permutation v of length m>=p (for instance its first and last positions, p=2, m>=2). Their values are a_1,...,a_p; the inserted endpoint is x. Let t be the number of v-letters below x, so t ranges from 0 to m. For every fixed standardized v all m+1 relative insertion ranks occur once. All statements below are uniform over all retained lengths and possible relative orders of the designated pivots. The positions may be any prescribed distinct positions, since their ranks can be assigned arbitrarily.

Consider a digit D(v,x) of the following additive rank-dependent form:

    D(v,x) = B(std(a_1,...,a_p,x))
              + sum_(y in v outside pivots) sum_(i=1..p) A_i(std(a_i,y,x)).    (1)

Here B is an arbitrary real table on the (p+1)! order types, and every A_i is an arbitrary real table on the six triple order types. The nonpivot coefficient may equivalently include a separate constant depending only on the comparison y<x, absorbed into any A_i. No assumption of integer or positive coefficients. Assume the **conditional digit law**: for each fixed v, as x traverses its m+1 insertion ranks, the values of D are exactly 0,1,...,m, each once.

**Theorem A.** The only such digit functions are the eight A86 single-pivot rank codes applied to any one designated pivot. Two of these (t and m-t) are independent of the pivot, and each other mode genuinely depends on that pivot. Thus there are exactly 6p+2 distinct functions, for arbitrary p. In particular with two pivots there are exactly 14, not 48^2. The theorem is exact for all retained lengths m>=p and all real tables in (1). No conditional digit with genuine additive dependence on two different pivots exists.

For p=2, the exact length-three vocabulary contains the two additive tables in (1) (a=first(v), c=last(v)): the doubly anchored triples a,y,x and the right-anchored triples y,c,x with c,x adjacent, plus arbitrary doubly anchored contiguous-last-pair order corrections a,c,x. These original triples include the other pivot as y, so subtract its contribution into the arbitrary B table. Conversely (1) is represented by those triples with this B adjustment, for all m>=2. Theorem A classifies this entire conditional rank law, not arbitrary local-adjacency-dependent increments.

## 2. Interval rigidity without an enumeration

Fix the order sigma of the p pivots. Sort their ranks in v as k_1<...<k_p. The p+1 insertion intervals have respective lengths

    g_0=k_1, g_j=k_(j+1)-k_j (1<=j<p), g_p=m+1-k_p.

All g_j independently range over positive integers, with m+1=sum g_j. In interval j the insertion offset u ranges from 0 to g_j-1. Formula (1) is affine in (g_0,...,g_p,u): each nonpivot rank gap h contains g_h-1 nonpivot letters; in the insertion gap u of these lie below x and g_j-1-u above. Its u-slope is fixed for this sigma,j. For any g_j>=2 consecutive offsets give a nonzero integer difference by the conditional bijection. Take other gaps of length one and let g_j grow. The absolute difference across the whole interval is <=m=g_j+p-1, forcing the absolute slope <=1. Therefore the slope is +1 or -1.

Each interval's images are consequently consecutive integers, and the intervals partition the full integer interval 0..m. The lower endpoint L_j(g) of each image interval is affine in g. For every positive integer vector g it equals a subset sum of the other gap lengths. Thus

    product_(S subset of {0,...,p} minus {j}) (L_j(g)-sum_(h in S) g_h) = 0

on the entire positive integer grid. A real multivariate polynomial vanishing there is identically zero: successively fix every other coordinate at positive integers, and use the univariate infinite-root theorem, inducting on the number of coordinates. The polynomial ring is an integral domain, so L_j is one fixed subset sum identically. Choose g_h=2^h; all subset sums distinct. At this vector the image intervals occur in one linear order, and the fixed subsets are precisely the sets of preceding intervals. Hence this order works at every g. There is one fixed interval permutation and a fixed independent reversal flag for each interval, depending only on the pivot order sigma. This proves general chamber-wise affine digit rigidity (without even assuming the additivity between pivots).

Let C(a_1,...,a_p;x,y)=sum A_i(std(a_i,y,x)) denote the coefficient of a single nonpivot y. Compare the digit with and without that y, holding the relative order of x and all pivots unchanged. From the preceding exact interval formula:

* If y occupies a different rank gap from x, C is 1 iff the y-gap precedes the x-gap in the fixed image order.
* If they occupy the same gap, C is 1 iff y precedes x in that gap's chosen forward or reverse direction.

In particular C is always 0 or 1. For fixed pivots and any x,y, swapping x and y complements the coefficient. For y^- immediately below x and y^+ immediately above x in the same pivot gap, their two coefficients are complementary as well. These statements compare the same pivot-order chamber; the fixed interval order and flags are independent of m and gap sizes. No numerical experiment is used.

## 3. Additivity forces one pivot

Fix y<x. Each pivot independently lies in one of three regions: below both, between them, above both. Every vector of these three possibilities is realizable by choosing distinct pivot values; no order is imposed between different pivots inside a region. The binary coefficient is an additive function of these p independent ternary variables.

A binary additive function on a Cartesian product depends on at most one coordinate. Indeed, if two summands vary, hold all other coordinates fixed and choose two values in each varying coordinate. The four outputs a,b,c,d are binary and satisfy a+d=b+c. Variation along both axes would make a differ from b and c, so b=c=1-a and d=2-3a, outside {0,1}. This is impossible. The argument does not assume integral summands.

Apply the same argument for y>x. Each side is constant or depends on a single pivot. Suppose the below side depends nontrivially on pivot i and the above side nontrivially on a distinct pivot j. Write its three values as lo(0),lo(1),lo(2) and hi(0),hi(1),hi(2), with 0=below both, 1=between, 2=above both. Put y^- and y^+ immediately on either side of x, so no pivot is between x and either y. Since pivots i and j can lie independently below or above x, the same-gap complement relation says lo(u)+hi(v)=1 for every u,v in {0,2}. In particular hi(0)=hi(2)=1-lo(0).

Now choose actual pivot values a_i<x<a_j<y. In the coefficient C(x,y) the above-side pivot j is between; in C(y,x) the below-side pivot i is below both. The two letters are in distinct pivot gaps and coefficient complementarity says hi(1)+lo(0)=1. Thus hi(1)=hi(0)=hi(2), contradicting nontriviality. This works even if arbitrarily many other pivots are present. There is therefore at most one active pivot across both signs.

For this pivot a, use the three below-side values b_0,b_1,b_2. The above-side outer values are 1-b_0 and 1-b_2 by the same-gap argument; the middle value is 1-b_1 by swapping x and y across a. Hence there are exactly three independent bits. The two outer bits are the direction flags on the lower and upper a-intervals; the middle bit selects which interval comes first. They give exactly the familiar eight single-pivot codes, for k=rank(a in v):

    D_(s,l,h)(m,k,t) =
        s(m+1-k) + (l ? k-1-t : t),             t<k;
        (1-s)k + (h ? m-t : t-k),               t>=k.

For a fixed fine pivot chamber, the coefficient function determines each direction flag (take y in the same gap) and the relative order of every two distinct gaps (take y in the other gap). Thus it determines the entire image interval permutation and the affine lower endpoints, including their constant parts. There is no additional free B choice. The three-bit single-pivot code has exactly the same coefficient function even when the other p-1 pivots subdivide its two rank intervals; by this uniqueness the digit is exactly that single-pivot code. If both sides are constant, they are complementary and give t or m-t. Each remaining mode depends nontrivially on its chosen pivot, so independent placements distinguish it from every mode at another pivot. The count 6p+2 follows.

## 4. A genuinely two-sided simultaneous MAK subfamily

Let G be any of the 13 exact all-order natural-short-assignment Mahonian functions of [A17's left-only one-adjacency theorem](singly-anchored-mak-agent17.md), proof blob 20d771e5f64eb62d50b4cfa0fc048c4967c9e064. Their signed expressions have length <=3 and no right anchors; nine have nonnegative integral expressions of length <=3 and four length <=4 (possibly using both anchors). Let D be any of the 14 digits from Theorem A on the first or last pivot of v. Define

    F(w) = G(v)+D(v,x),    w=(v,x), n>=2;
    F(w) = 0,             n<=1.

For m=1 the first and last pivot coincide and the same one-pivot formula applies. For every retained v, its m+1 insertion ranks contribute q^G(v) [m+1]_q. Summing over S_m gives [n]_q!, proving all-order Mahonicity independently of the finite diagnostic. Conversely within the stipulated prefix-G plus conditionally bijective additive two-pivot digit model, Theorem A exhausts the possible digits. G is recoverable from F as the minimum over the insertion ranks of each fixed v, and D as the difference from that minimum. Hence all 13*14=182 functions are distinct, not merely coefficient tables. This family contains at least 118 functions outside A86's 64-member family by cardinality, without claiming their exact intersection or independent novelty of every member.

Signed length <=3: for each pattern P in G, P(v)=P(w)-P_R(w), where P_R imposes the right anchor on P. This uses the absence of right anchors in the signed G expression; deleting the last letter preserves internal adjacency and left flags. The one-pivot digit itself is nonnegative integral length <=3: select the pivot and inserted endpoint (adjacent if the pivot is last(v), both endpoints if the pivot is first(v)). For each orientation the offset unit is a corresponding pair pattern. The offset gap count and the forward/reverse rank count count third letters in specified order intervals. Sum the applicable flagged triples with unit coefficients, exactly as in A86's code. No occurrence is counted twice within a constituent. Thus F is in the actual simultaneous length-three correction class with leading quadratic core MAK; all additional terms are O(n), including the correction from truncating G.

For positive conversion of G(v), append the actual last letter x to each selected occurrence in v, with right anchor. Retain all original internal flags and the left flag. If the original positive constituent was right anchored in v, require the adjacency between its final selected letter and x; otherwise leave that adjacency unrequired. Sum over every order type extending the original occurrence. This bijectively represents G(v) on w by positive integral constituents of length one larger. Works on short words as well. Adding the positive digit proves uniform positive length <=5; for the nine G of positive length <=3 it proves <=4. Thus 126 distinct functions have upper bound four, and the other 56 have upper bound five. These are upper bounds, not asserted minimum lengths; no new Q33 lower bound is claimed here.

The conditional hypothesis is essential. The 13 prefix functions themselves include distributional identities not explained by simple deletion ranks. We have not proved that every Mahonian simultaneous correction has this conditional form. In particular A88's unconditional histogram classification remains a separate lane.

## 5. Reproduction and verification scope

[Python exact diagnostic](../sims/pivot_digit_rigidity17.py) independently enumerates the 48 interval-permutation/reversal modes for each of the two pivot orders (2304 pairs). Each of the 24 orders of four letters a,c,x,y supplies a literal binary coefficient equation A(std(a,y,x))+B(std(y,c,x))=C. They form two complete 3-by-3 components according to y<x; equality of duplicate edges and additive rectangles is sufficient and necessary. The exact integer gauges and six constant corrections are checked on all words through order 7. Exactly 14 survive, all with nonnegative length-three digit representations in that vocabulary; their S4 signatures are precisely the union of the two one-pivot families. The 182 compositions give 1,076,166 literal word/function evaluations through order 7, all inversion histograms equal, and distinct already through order 5. The diagnostic uses no numerical optimization and is not the proof of the all-p or all-order results.

[Lean core](../sims/PivotDigitRigidity17.lean), Lean 4.36.0-rc2 Std, kernel PASS: binary rectangle, independent-pivot contradiction, rank digit bound/injectivity/surjectivity, and complement arithmetic. All six named axiom reports are propext and/or Quot.sound only; no sorry, native_decide, or extra axioms. The polynomial chamber lemma, reduction from literal occurrence counts, and Mahonian prefix composition are analytic, not claimed end-to-end formalized.

Next: prove a rank-dependent reduction for broader simultaneous local increments or attack genuinely nonconditional survivors using exact local-state laws. Do not treat 182 as an exhaustive histogram classification of the full issue.
