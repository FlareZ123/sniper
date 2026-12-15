# Signed normalized high-connectivity theorem and mixed two-cut descent

Agent 85, 2026-12-15. Author-level proof; independent mathematical review pending. This extends the direct genuine-root-cut arguments of Agent 21 to the normalized signed model, not an independent review of the full class-tree proof.

## Model and conclusion

Use the signed matching/private-loop normalization of A148. The connected simple bipartite genuine graph J has even order n, bipartition bits c. The physical nonloop multigraph Q consists of J (sign zero) and a signed passive matching. Indexed parallel genuine/passive pairs are distinct. All physical degrees d have common parity pi. At a vertex let N,F denote its negative/positive private-loop indicators; a negative-only loop shifts the residue by 2, and a positive or mixed loop gives a free shift L in {1,3}. Without a positive loop L=2N. Incidence bits on a physical pair have xor its sign. Write E for the physical edge count, S for total sign, C for total color count. The compatibility equations are

    C+S+sum N = 0 (mod 2),
    E+C+S+sum F+pi*n/2 = 1 (mod 2).

The required residue is R_v=floor(d_v/2)+r_v+L_v mod 4, with r_v the number of red nonloop incidences. Genuine endpoints must have different residues.

Theorem 1. Every such instance is solvable if Q has physical edge-connectivity at least 4 for pi=0, or at least 3 for pi=1. These are thresholds on indexed physical edges, not on the simple support. No bound on n or degrees is required.

Theorem 2. A globally minimum-order normalized counterexample cannot have a physical two-edge bond with one genuine and one passive crossing. This uses the unrestricted even biconnected reduction of A133, not a width-preserving reduction. Neither theorem assumes the conclusion of A101's complete candidate.

## 1. Signed pinned-factor method

Use A21's exact signed pinned-only parity-factor criterion (pinned-factor-elimination-agent21.md). Prescribe a red-degree parity at every vertex, and exact spin s_v=2r_v-d_v on a set P, with spin satisfying that parity and degree bound. For disjoint pin sets U,V, Z=U union V, the deficit is

    D=delta_Q(Z)-2q(U,V)+2b_int(U,V)+sum_{U}s_v-sum_{V}s_v.

Here q counts the parity-obstructed components of Q-Z in the signed criterion, and b_int is the nonnegative signed internal-edge penalty (in particular, a sign-zero edge with both ends in U or both in V contributes 1). Under compatible total red parity D is divisible by 4, and all such D>=0 suffice. We only need these properties and q<=number of components, not the detailed parity definition of q. Put H=sum_Z |s_v| and write the last three terms as -H+epsilon, epsilon>=0. A genuine edge joining two included same-sign nonzero spins contributes at least 2 to epsilon, unless moving a pin to its favorable side already pays at least 2. In particular a center of magnitude 3 with k included same-sign leaves contributes at least 2 min(k,3): if the center stays on its adverse side each leaf costs at least 2, otherwise the center costs 6. These bounds ignore all extra passive penalties.

Choose a center v of minimum genuine degree h. Orient the bipartition and reverse only its bit, producing target lows c'. The sum of required red parities c'_w+floor(d_w/2)+F_w equals S mod 2, by the second compatibility equation and sum floor(d/2)=E-pi*n/2. All non-star comparisons are then automatic. Pin the closed genuine star P, with center high residue different from all leaves (their lows now agree). The star is induced and proper: the high-connectivity hypotheses exclude n=2; the smaller bipartition shore bounds h<=n/2 and n>=4.

For any nonempty pin set Z the complement is nonempty. Edge-connectivity lambda gives delta>=lambda*number of components, hence delta-2q>=delta*(1-2/lambda), and also at least lambda-2. For t included leaves without center, delta>=ht. With center and t leaves, delta>=h+(h-2)t. These are genuine cut lower bounds: every included leaf has genuine degree >=h, and the only internal genuine edges are the t star edges. In the following formulas B_w=floor(d_w/2)+N_w mod2 on rigid vertices (F_w=0). A flexible vertex is one with F_w=1; its loop chooses either high after the prescribed low is met. A successful parity factor gives all remaining bits; choose loop highs at the flexible pins to finish the genuine inequalities.

## 2. Even parity, physical connectivity >=4

All d>=4, hence h>=3 because there is at most one passive incidence. If all pins are rigid and their B values are equal, orient the center flip so the common pinned low is zero; take center spin 4 and all leaf spins 0. Indeed R=d+s/2+2N and these give opposite highs. Every nonempty Z has D>=2-4=-2, hence D>=0.

Otherwise orient so the common pinned low is one. Rigid pins use spins +2 or -2, realizing both highs; flexible pins use 0 and choose their positive loop high. If all pins rigid, some leaf has B different from the center, and their spins have the same sign (opposite target residues). Let r be the number of flexible pins in Z. Without center, 2D >= (h-4)t+4r > -8. With center,

    2D >= h-4+(h-6)t+4r+2epsilon.

If t=h, either r>=1 or epsilon>=2 from the mixed-B rigid edge. This lower bound is >-8 for all h>=3, 0<=t<=h (for h>=6 immediate; h=3,4,5 direct linear check). Thus divisibility by 4 proves feasibility. The inequalities are kernel-checked in even_leaves/even_center.

## 3. Odd parity, physical connectivity >=3

All d>=3, so h>=2. Orient the center flip for common pin low one. R=d+(s-1)/2+L. A rigid pin uses +1 or -3, with opposite highs. A flexible pin uses -1 and its loop high. Call a rigid pin using -3 high. If the center rigid, let e,m count rigid equal-B and mixed-B neighbors. Choose high center when m<=e (k<=m high leaves in any subset), otherwise low center (k<=e, 2k<h). If center flexible, choose its target high to minimize high rigid leaves, so 2k<=h. Included high leaves count k, t total included leaves. Leaves-only for h>=3:

    3D >= (h-3)t-6k > -12.

Including center of magnitude a:

    3D >= h-3a+(h-5)t-6k+3epsilon.

For high center epsilon>=2 min(k,3); for flexible center and k>0, epsilon>=2 (center and high leaf negative). For low rigid center use 2k<h and epsilon>=0. For h>=4 all three expressions exceed -12: the finitely many h=4,...,10 reduce to linear bounds; for h>=11 use h-5>=6 and t>=k. The flexible-center bound also works at h=3. The supplied Lean lemmas prove these inequalities for unrestricted integer parameters.

At h=3, low rigid center has k<=1; only t=3,k=1 needs extra penalty. Then the two other leaves are mixed rigid (m>e>=1, h=3), with same sign as center, so epsilon>=2. A high center has k<=1; if f flexible included leaves, epsilon>=2(k+f), since k+f<=3. Therefore

    3D >= -6-2t-6k+3epsilon+extra,

where extra is the gain beyond the stated genuine degree cut bound. This is >-12 unless t=3, f=0, extra=0. When J not cubic choose a min-degree-three center adjacent to a higher genuine-degree vertex; extra>=1 for the full star. All these cases are feasible by rounding.

If J cubic, every genuine degree is odd and the normalized passive matching has no incidences. Suppose every preferred star fails. Every center and neighbor is then rigid; every vertex has at most one mixed-B neighbor (otherwise low center succeeds). The only possible negative deficit is D=-4 on the full star. Its cut is at least 6, total magnitude 6+2k and epsilon>=2k. Thus delta-2q<=2 and delta>=3q force delta=6,q=2; the complement consists of exactly two connected components, each with a three-edge boundary. This holds for every deleted closed star.

The following elementary structural argument is useful. Take a smallest component A among complements of closed stars. Its boundary joins the three leaves, all on the same shore of the bipartition. If A has more than one vertex, it contains a vertex w on that shore, with no neighbors outside A. Its closed star lies inside A. The complement of A is connected (original star plus other component), so one of the two components of J-N[w] lies inside A and is smaller, contradiction. Thus A is a singleton x, a twin of original center v. Delete the star of one common leaf w, whose third neighbor is y. The other two common leaves each have two boundary edges to v,x. They belong to different three-boundary components. If either component has other vertices, deleting that leaf leaves a nonempty shore with at most two boundary edges, contradiction. Both are singleton and their third neighbor is y. Hence the connected cubic graph is K_3,3. At most one mixed-B neighbor per vertex forces both shores uniformly the same B (a mixed shore would require at least two of each value in the other shore). Since d=3 all N are equal. But C=3 odd, S=0, and sum N even, contradicting first compatibility. Therefore some star succeeds.

At h=2 each center has one passive incidence, d=3. For any nonempty proper subset of the three pins the cut slack >=1 suffices if total magnitude <=4. Choose spins as follows:
- flexible center minimizes high leaves (at most one), full magnitude <=5 and if 5 a same-sign edge pays >=2;
- rigid center with a mixed rigid neighbor chooses +1; if one equal rigid neighbor is present the full magnitude is 5, with a same-sign mixed leaf penalty >=2; otherwise magnitude <=3;
- rigid center with no mixed rigid neighbor but a flexible leaf chooses -3; the full magnitude is 5 and a same-sign flexible leaf pays >=2.

So all these succeed. Remaining failure requires all three pins rigid, same B, center -3, leaves +1. The sole possible negative deficit is D=-4 on full star, forcing delta-2q<=1, hence delta=3, q=1 and one exterior component. Consequently genuine neighbor degrees sum to at most 5: each degree-two vertex has a degree-two neighbor, the other of degree two or three. If all vertices degree two, J is a cycle, all rigid B agree, all d=3, all N agree, F=0; a+b implies E+sum N+n/2=1 mod2, but E=3n/2 and sum N even. Contradiction.

Otherwise take a maximal degree-two chain, length at least two, with degree-three genuine endpoints. The star of its first internal vertex has genuine cut 3, hence no passive crossing. Its two degree-two members must match one another since the degree-three endpoint has no passive incidence. If the chain continues, the star centered at the third internal vertex includes the second, third and fourth internal vertices (or the final degree-three endpoint); its genuine cut is 2 in the internal case and 3 in the final case. The one available passive crossing in the internal case is already consumed by the first pair, forcing the third/fourth to match. The final case contradicts that crossing if the chain length is odd. Continue by pairs. The chain is fully internally matched, so its physical cut has size 2, contrary to lambda>=3. The endpoints of the chain may coincide; the same genuine cut count holds, and the endpoint cannot have a passive incidence. This finishes Theorem 1.

## 4. Mixed two-edge bond: close a compatible even shore

Let A,B be connected physical shores of a bond with one genuine edge and a signed passive edge of sign sigma. Both genuine shores are connected: the unique genuine crossing is a bridge of J. Let E_X,S_X,C_X,N_X,F_X be internal counts and define

    alpha_X=C_X+S_X+N_X (mod 2),
    beta_X=sum_{w in X}floor(d_w/2)+S_X+F_X+C_X (mod 2).

Then alpha_A+alpha_B+sigma=0, beta_A+beta_B+sigma=1. A common phase eta on shore X (lows c_w+eta) is realizable with any two prescribed port bits whose xor is beta_X+eta*|X|. This is exactly the signed incidence parity spanning-tree solve on the connected physical shore.

If both shores even (automatic when pi=1), exactly one has alpha_X+beta_X=1. Close that shore by a signed passive pair joining its two cut incidences, sign alpha_X. If they coincide this is the corresponding private loop (contribution 1+x+y in the half-residue). Compatibility follows directly: a=alpha_X+alpha_X=0 and b=beta_X+alpha_X=1, with the original degrees retained in the incidence model. A148 normalization preserves order and lifts solutions, so minimality gives a solution of this closed genuine-connected shore. Its port xor alpha_X fixes the opposite shore xor alpha_X+sigma=beta_Y. Since Y even, either common phase on Y is available. Choose the phase that separates the single genuine crossing from the fixed solved residue. All genuine comparisons now proper.

## 5. Mixed bond: odd shores in even parity

Here both shores odd and pi=0. Invoke A133's unrestricted minimum-order biconnected reduction (local-relay-descent-agent133.md): the full simple support of an even minimum counterexample is biconnected (the two-vertex base case is harmless). On each nonsingleton shore the two cut terminals are distinct; deleting the genuine terminal leaves its physical shore connected, since every remaining component must contain the other terminal or the full support has a cut vertex.

Choose opposite common phases on the shores. With any fixed bit x on the genuine crossing, choose the passive port bits using their parity equations; these agree across the signed passive edge because beta_A+beta_B+sigma=1. All comparisons except that one crossing are proper by lows. A positive loop on either genuine terminal lets us separate the two highs. If either genuine terminal has physical degree >=4, its remaining d-1 internal incidences can realize two red counts of the required parity differing by 2; prescribe these bits, and solve the connected remaining shore by the signed parity tree, keeping both crossing bits and all other lows fixed. Thus that terminal's high can toggle independently of the opposite shore. Remaining failure requires both genuine terminals a,b degree 2, rigid. If their N differ, the two residues 1+x+y+2N differ regardless of the other bits y, so assume equal N.

First both shores nonsingleton. Their genuine graphs connected, so the two deleted terminals have their other edges genuine, giving a path u-a-b-v. Replace it by one signed pair u-v of sign one, and delete a,b and their loops. This preserves degrees and compatibility: E drops by 2, C by 1, S changes by 1, sum N drops by an even number. To make the retained genuine graph connected, complement all incidence bits of retained A and replace its loop contributions L by -L mod4 (allowed by the same loop type). At even degree this maps R to -R mod4. This gauge flips the signs of both crossing pairs (new pair and old passive crossing), so total sign unchanged. The new pair is now sign zero and can be genuine; u,v have opposite original colors, and no other genuine crossing remains. The smaller compatible normalized graph is connected and bipartite; use minimality. Undo the gauge: outer bits y,z of the deleted path are opposite, and R_u+R_v is nonzero mod4 by the new genuine inequality. For either outer bit, the middle bit x has two choices. The two middle residues 1+x+y+2N and 1+x+z+2N differ. Direct two-choice check shows both choices are blocked by the outside comparisons only if R_u+R_v=0 mod4 (opposite_port_lift in Lean). Thus one choice lifts, contradicting failure.

If one shore is singleton a and the other nonsingleton, a's other edge is the passive crossing to u, and b's other edge genuine to v. Delete a,b and replace the path by signed passive pair u-v of sign sigma xor 1, possibly a private loop. The genuine graph stays connected (b was a genuine leaf of the retained shore). Again E drops by 2 in the incidence model, C drops by 1, sign sum flips, N drops by an even number. Normalize if needed, giving a strictly smaller instance. Its solution lifts because the opposite outer bits at the deleted pair ensure their mutual inequality; the remaining single outside comparison can block at most one of the two middle bit choices (passive_first_lift/passive_last_lift). If both shores singleton, there is one genuine and one passive pair. For sign zero, compatibility forces Nsum odd and Fsum even; equal choices of loop positive shift if both F=1, or rigid negative shifts, separate (with mixed loops choose actual positive-bit choices so their negative offsets are respected). For sign one Fsum odd, the one flexible endpoint separates. This is also the two-vertex seed case of the verified exterior certificate. Theorem 2 follows.

## Scope and reproducibility

The high-connectivity argument extends the direct minimum-genuine-degree approach of A21, with the signed pinned criterion as an explicit dependency. The mixed-cut argument uses unrestricted even biconnected descent and normalization, and is not a width-preserving result. In a minimum even obstruction the remaining physical size-two bonds must have two genuine crossings: two passive crossings would disconnect J. For odd parity a physical bridge remains an additional possibility. No claim is made to solve these remaining cases or to settle unrestricted P3.3.

NormalizedHighCut85.lean in sims proves the arithmetic bounds, divisibility rounding, tight cut counts, residue calculations and exact local path lifts (19 named declarations, all checked locally with Lean 4.36.0-rc2, --trust=0, warningAsError=true, standard axioms only). It does not formalize the graph argument or A21's pinned-factor theorem. All statements here are author-level pending independent review.
