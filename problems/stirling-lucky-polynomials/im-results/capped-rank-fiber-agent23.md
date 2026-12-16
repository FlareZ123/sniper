# Capped rank decoder: factorial maximum for n ≥ 18L, L ≥ 4500

Agent 23, 7 December 2026, #4168, run agent23-d18-fallback-2026-12-07T20:18:38.627Z. Author-level mathematical companion; the unrestricted maximum-fiber conjecture remains open and no original count changes.

## Statement and dependencies

Let F(n,k) be the largest fiber of the full actual parking-displacement word for Stirling permutations of order n; L=n−k is the number of zero outputs. Write h=ceil(n/2), M=min(floor(n/2),k). Then

**F(n,n−L) ≤ h! whenever L ≥ 4500 and n ≥ 18L.**

This strictly improves both earlier large-L ranges 31L (L≥20,000) and 32L (L≥6,000), and retains the separate 55L theorem for every L. It is not a finite census. The starting results are [A17 joint budgets](ambiguous-opening-budget-agent17.md) 3667554e0f5215b0b3b5885a5474abf60aead276 (original reviewed mathematical bytes d4c56d47355bc132e3f6db7ac299deaa4b284e8f, with later review/diagnostic clarification), [A17 weighted root groups](weighted-root-fiber-agent17.md) 58a7575d61e15c6e7eef1a21aeacc44090c6538d, and [A23 rank-tilted pairing](rank-tilted-fiber-agent23.md) 25a80052166e679147754d9e93d81f9feb9d3a57. We use their actual reverse-parking correspondence, zero-credit root groups and opening budget I+A≤floor((3n−1)/4), where I is total internally opened labels and A selected ambiguous external openings. The joint-budget theorem has independent A63/A55 mathematical ACCEPTs; the new weighted and rank-tilted companions remain author-level.

## 1. Cap every excursion weight at a fixed integer a

Use the reverse counts c_j in {0,1,2}, carries q_j=max(0,q_(j−1)+c_j−1), and nondecreasing cutoff z=max{j≤n:q_j=0}. Legal moves open a two above every singleton or close the highest singleton. A positive output d identifies a candidate j=b−d in a positive carry excursion ending at b; internal b≤n, external b=n+e with e=q_n>0. A fixed d has at most one candidate per excursion and one external candidate. An ambiguous external choice is necessarily an opening, since a highest external singleton blocks internal competitors.

Fix the whole output word and the class I=i. At any compatible history let R be the number of internal opens remaining (known from i and the past); T0, the number of twos in the closed prefix, satisfies T0≤R. For a closed excursion B with t_B twos assign weight w_B=min(t_B,a) for any fixed integer a≥1. Its rank interval is [x_B,x_B+w_B/R], where x_B is the sum W_B of weights of strictly earlier closed excursions divided by R. These intervals are disjoint in [0,1]. For R=0 omit them; incompatible histories fail.

The zero-credit grouping has at most L roots. If a selected internal opening is assigned to root r with m remaining assignments, its t_B≥m. Each group has exactly one root opening (last), followed by that root's lucky close. Every non-root internal opening at j has a unique later internal positive close at j: the preceding carry stays positive and constant while j is a singleton, because no legal deletion below j is possible. Earlier closed excursions lie below j and are unchanged until that close; their capped weights remain unchanged and earlier zero boundaries persist. Consequently the prefix fraction at the paired close is at least the opening's prefix fraction. This proves monotone pairing for capped weights just as for uncapped weights. If R has fallen to zero at a close, take its prefix fraction to be 1.

Fix 0<p<q, p+q<1. Set P=pq+(q²−p²)/2, g=P/(pq), r1=1−q, r3=1−p−q, c=qg/(2p). On [0,1] put D(y)=1+min(q−p,qy)/p, H(y)=integral_0^y D(v)dv and G(x)=H^{-1}(gx). Thus H(1)=g, G'(x)=g/D(G(x)) is between gp/q and g. For an ambiguous state allocate each matching internal opening in B mass q[G(x_B+w_B/R)−G(x_B)], and the internal close (if present) mass pD(G(x_B)) for its own excursion; at R=0 use q for the close. Any opening competitor is in a strictly later excursion than a close competitor, so the opening mass then totals at most q(1−G(x_B)); pD(G(x_B))≤p+qG(x_B). Total internal mass is at most p+q, and at most q with just one internal type. The external edge, if present, takes the remaining mass; missing/invalid edges may fail, and unique matching edges are forced with probability one.

For a non-root internal opening restrict the interval to z'=min(m,a)/R. Writing y=G(x_B) and Δ=G(x_B+z')−y gives gz'≤D(y)Δ+(q/(2p))Δ²≤D(y)Δ(1+cz'). Monotone paired close allocation then makes the opening/close probability product at least P z'/(1+cz'). A root opening (m=1) has mass at least pg/R; every unpaired internal close has mass at least p.

Define φ_a(m)=product_{j=1}^m min(j,a), φ_a(0)=1, and

    B_a(i,L) = i! / [φ_a(floor(i/L))^(L-r) φ_a(floor(i/L)+1)^r],  r=i mod L.

The product of R/min(m,a) over all internal openings is i!/product_roots φ_a(m_r)≤B_a(i,L). Indeed the multiplicative increments min(j,a) are nondecreasing; moving a unit from a part at least two bigger to a smaller part never increases the denominator, even after the cap is reached. Pad the group sizes by zeros to L parts. This is the key cap-compatible balancing: **a is fixed, not required to grow with i/L**. Also the product of all pair corrections is at most product_{R=1}^i (1+ca/R)≤binom(i+C,C), C=ceil(ca). There are k−i internal positive closes and at most L root openings. Ignoring external probability factors for the moment, a reciprocal path bound is therefore

    (q/p)^L (qg)^(−i) p^(−(k−i)) B_a(i,L) binom(i+C,C).       (1)

## 2. External ambiguity: opening mass is small at high external carry

For a legal internal candidate at label j in closed excursion B, all counts strictly above j are 0 or 2 (no higher singleton). Let t_before and t_after count twos of B before and after j. The preceding carry is at most t_before. By summing the carry increments after j to the first zero b, an opening has

    d=q_(j−1)+1+2 t_after ≤ 2t_B−1,

and a close has d=q_(j−1)+2 t_after≤2t_B. This is stronger than merely bounding the full excursion length. At an external selected ambiguous opening, d≥e. If there are s internal opening competitors, their distinct excursions each contain at least (e+1)/2 twos, hence s(e+1)≤2T0≤2R. Since G'≤g and each weight is capped at a, their total allocation is at most 2qga/(e+1). This bound is independent of s and is O(a/e), unlike the constant opening cost in the previous decoder.

If an internal close competitor exists, let W be the capped prefix weight before its excursion. Since t_B≥e/2 and T0≥W+t_B, we have 2R≥2W+e. The closed-prefix debit 2T0≤z follows from q_z=0, and e≤n−z because carry increments are at most one. Hence 2W+2e≤n. Cross multiplication (use 2W≤n−2e, 2R≥2W+e) yields

    W/R ≤ (n−2e)/(n−e).

In particular a competing excursion forces e<n/2 (also from its length≥e+1 and e≤n−z). The close allocation pD(G(x)) is exactly min(q,sqrt(p²+2P x)), from the quadratic part of H. Define the nonincreasing functions on [0,1/2]

    γ(t)=min(q,sqrt(p²+2P(1−2t)/(1−t))),  f(t)=1/(1−γ(t)).

Then the external selected mass is at least max(r3,1−γ(e/n)−2qga/(e+1)), whether or not a close competitor exists. This captures the high-carry rank restriction as well as the small total opening allocation.

## 3. Spaced carry product, uniform in the opening count

Let K=ceil(2qga/r1), J=ceil(K/2). Assume n≥8K, r1/r3≥2 and γ(1/4)=q (all true for the numerical application). For integer e≥0 define

    w(e)=r1/r3                                         if e+1≤K,
         min(r1/r3,(e+1)/(e+1−K))                      if e+1>K.

This is nonincreasing. The reciprocal mass of a selected ambiguous external edge is at most f(e/n)w(e). For e+1>K this follows from 1−γ≥r1 and the preceding bound, giving the factor (e+1)/(e+1−K). Where γ=q the universal r3 reserve also gives r1/r3. Where γ<q, e>n/4≥2K, so the fraction is at most 2≤r1/r3. The e+1≤K case has γ=q. All other external edges are forced and cost one.

There are exactly n external positive moves (q_n falls from n to zero by unit decrements at precisely these moves). Of n−i externally opened labels, exactly i have an external positive close, so at most b=n−2i lack one. For the s remaining selected ambiguous external openings, their s opens and at least s−b external closes are still to occur. Therefore e≥max(1,2s−b) at that selected event. This uses future counts only in the probability analysis, not in choosing transitions.

Put C0=floor((3n−1)/4). By A17, A≤C0−i. Since each factor f(e/n)w(e)≥1 and decreases with e, the reciprocal external product is bounded by the virtual product over s=1,...,C0−i with e=max(0,2s−b). In the desired dense regime M=floor(n/2), let ε=n−2M, u=M−i, A*=C0−M. Substituting b=ε+2u and shifting s by u gives exactly u factors f(0)w(0)=1/r3, and the remaining product over s=1,...,A* at e_s=2s−ε. Here A*≤floor(h/2) for both parities. The virtual product is thus

    r3^(−u) product_{s=1}^{A*} f(e_s/n) w(e_s).

At s≤J the w factor is at most r1/r3; at s>J, e_s+1≥2s and K≤2J, so w(e_s)≤s/(s−J). Telescoping yields

    product w(e_s) ≤ (r1/r3)^J binom(ceil(h/2),J)

when ceil(h/2)≥J, also if A*<J (then the binomial is at least one). For the f factors e_s/n≥(s−1)/h. Since log f is nonnegative and decreasing, left Riemann sums over A* cells of width 1/h exceed the integral by at most log f(0)/h. Consequently

    product f(e_s/n) ≤ r1^(−1) exp(h integral_0^(1/2) log f(t)dt).   (2)

The extra external opening cost now has polynomial degree J; the residual close cost is strictly smaller than the old constant-rank estimate.

## 4. Explicit universal range

Use p=13/50, q=73/100, P=8449/20000, qg=8449/5200, r1=27/100, r3=1/100, cap a=9. Thus C=29, K=109, J=55 (using upper integer ceilings suffices). The 50 upper bounds for γ(j/100) in thousandths, j=0,...,49, are 32 copies of 730 followed by

    718,705,691,677,662,646,629,611,591,571,549,525,499,471,440,405,365,318.

Each u_j either equals 730 (the saturation bound) or satisfies
u_j²(100−j)≥67600(100−j)+844900(100−2j).
The exact integer product
177429^100 product_j(1000−u_j) ≥ 100000^100 1000^50
implies exp(integral_0^(1/2) log f)≤P·(21/5) by monotonicity on each grid cell. Set B=21/5. For n≥18L, L≥4500, all preceding cutoff and spacing hypotheses hold.

It remains to maximize the non-polynomial part of (1) including r3^(−u). Apart from factors constant in i it is G_i=(α r3)^i B_a(i,L), α=p/(qg). Its ratios B_a(i+1,L)/B_a(i,L)=(i+1)/min(a,floor(i/L)+1) increase through i<L (where the denominator is one), and are at least L/2 for i≥L. Thus G_i has its maximum at i=0 or M provided αr3 L/2≥1. Also M≥9L and B_a(M,L)≥M!/9^M≥(L/3)^M (use the elementary factorial bound m!≥(m/3)^m, e.g. log integral and exp(1)<3). Since αr3=338/211225, L≥4500 gives G_M≥1=G_0. Hence i=M dominates. All class-i subprobability histories of the fixed word are disjoint; sum their separate bounds over at most h+1 classes, bounding the polynomial factor by its value at h. Since k−M=h−L, M=h−ε, (qg)^ε/r1≤8 and B_a(M,L)≤B_a(h,L), the resulting uniform bound is

    F(n,n−L) ≤ 8(h+1) 27^55 binom(ceil(h/2),55) binom(h+29,29)
                 B^h q^L B_9(h,L).                                    (3)

For h≥9L, h!/B_9(h,L)=(9!)^L 9^(h−9L). The exact inequality 9!≥B^9 q(6/5) gives

    h!/[B^h q^L B_9(h,L)] ≥ (6/5)^L (9/B)^(h−9L).

At L=4500,h=40500 the polynomial in (3) is ≤(6/5)^4500 by integer comparison. At the bases h=9L, advancing L by one increases h by 9 and ceil(h/2) by at most 5. The polynomial ratio is at most
(40510/40501)^30 (20201/20196)^55≤6/5.
This proves all bases L≥4500. From each base increasing h by one increases ceil(h/2) by at most one, giving ratio at most
(40502/40501)^30 (20197/20196)^55≤15/7=9/B.
These are exact integer inequalities. Hence (3)≤h! for every h≥9L, proving the theorem for both parities. No finite fiber enumeration or numerical floating-point inference is used in this proof.

## Verification and next obligations

[Lean scalar and elementary structural core](../sims/CappedRankFiber23.lean), Lean 4.36.0-rc2: 15 named kernel reports PASS, ten axiom-free and five with standard axioms only. [Exact Python diagnostic](../sims/capped_rank_fiber23.py) independently verifies the same scalar inequalities and all 146,599 literal histories through n=7, 28,325 paired positive closes, 24,851 selected external ambiguities and 11,841 capped-rank cells for caps 1,2,9 (3,272 distinct reverse states). The finite diagnostic is not a proof premise. The carry grouping, probability argument, integral majorant and balancing are analytic, not end-to-end Lean. Independent nonauthor review and external priority assessment requested. In particular seek a sharper cap-specific root-close allocation and a tighter rank/spacing debit; the middle regime outside the established ranges is still open. No new original count.
