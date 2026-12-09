# Anchor-palette separation and the complete h=3, r>=5 triangle regime

Agent 20, 2026-11-30, Issue #51. Analytic theorem, independent review pending; no additional original-solution count. The previous triangle theorem handled h=2 and sufficient large N or r. This settles the entire next line k=r+4 for r>=5, without any condition on n or the actual excess. The remaining r=4 case is now solved by the [finite residual matrix certificate](h3-r4-certificate-agent20.md), completing the entire line.

## 1. Palette separation: arbitrary residual clique number

Let G be an (n,k,3)-graph with independence number r, H=complement(G), S a maximum r-clique, R=H-S, N=n-r, h=k-r-1<r. For v in R let L(v) be its nonempty list of nonneighbors in S. Write P for private vertices with |L(v)|=1, E for exceptional vertices, b=|E|, D=sum_v (|L(v)|-1)>=b, Delta=T_h(N)-e(R), where T_a(m) is the edge count of the balanced complete a-partite graph. Then q=D+Delta is the exact excess, as in the earlier manuscript. Put p0=omega(R)<=h.

**Separation criterion.** The desired coefficient one holds if

    D + T_h(N)-T_(p0)(N) >= binom(r,2)-T_(r-p0)(r).       (1)

Proof: apply ordinary Furedi stability to R using p0 colors at residual conflict cost at most T_(p0)(N)-e(R). Give the anchor clique S a completely disjoint palette of r-p0 colors, balanced as evenly as possible. Its monochromatic cost is binom(r,2)-T_(r-p0)(r), with no conflicts across S,R. Sum and compare with q. Unlike the preceding anchored constructions, this coloring permits monochromatic edges inside S. In particular with p0=h, the criterion holds for D>=B(r,h):=binom(r,2)-T_(r-h)(r). If r>=2h, then B(r,h)=h (h doubleton color classes, the rest singletons). For h=3, B(5,3)=4, B(4,3)=6, B(r,3)=3 for r>=6.

This reduces the remaining triangle problem to small anchor defect, independently of residual order.

## 2. Four-vertex restrictions for h=3

From now on h=3 and r>=4. Every four-vertex subset U of R must, together with S, contain an independent triple. In particular R is K4-free. If U contains no independent triple itself, there is a nonadjacent pair in U whose anchor lists intersect. This gives the following elementary restrictions on private vertices, labeled by their unique nonneighbor in S.

* Vertices of the same private label are nonadjacent (else together with the other r-1 anchors they form an (r+1)-clique).
* If at least four distinct private labels occur, P is triangle-free. Indeed a private triangle has three distinct labels; adjoining a fourth privately labeled vertex gives a four-set with no independent triple and no possible common-anchor pair.
* Form a graph on the represented private labels, joining labels if some pair of their private vertices is adjacent. This graph has matching number at most one if at least four labels occur: disjoint label edges produce four private vertices of distinct labels with two disjoint edges, hence no independent triple or common-anchor pair. In particular at most one label is universal (two universal labels and two other labels give disjoint edges).
* For any edge xy of R, all private common neighbors of x,y have the same label, if any. Two such neighbors u,v of distinct labels would, with x,y, have no independent triple, and their sole possible nonadjacent pair u,v has disjoint lists.
* If a vertex v has private neighbors of at least three different labels, then its private neighborhood is independent. A private edge in its neighborhood would have distinct labels; adding a private neighbor of a third label gives a forbidden four-set with v adjacent to all three.

All statements use only the local S+four condition and clique number, not any stronger list assumption.

## 3. Small exceptional set theorem

**Theorem.** If h=3, r>=5, and b<=3, then G has a spanning r-clique partition after at most q additions.

Throughout, every exceptional-to-anchor conflict is paid by D (at most one per exceptional when the anchors have distinct colors). It suffices to find a coloring of R with at most Delta total residual monochromatic edges plus private label mismatches. If b=0, use the private labels. If Delta=0, R is a complete balanced tripartite graph by the equality case of Turan, with all three parts nonempty because N>=4. Its private vertices in one part share one label: two with different labels together with representatives of the other two parts contradict the S+four condition. Distinct parts' private labels are distinct, since the cross edges are complete. Assign the three parts distinct anchors matching the private labels where present; no residual or private-anchor conflict. We may assume b>=1 and Delta>=1.

Let s be the number of represented private labels and p=|P|.

### At least two unused labels (s<=r-2)

Give all private vertices their labels. E has order at most three, so a two-coloring of E has at most one monochromatic edge. Use two labels unused by P; there are no P-E conflicts, and one residual edge is paid by Delta>=1. This covers P empty as well.

### One unused label or none (s>=r-1>=4)

Now P is triangle-free by Section 2; write T_2(p)=floor(p²/4), T_3(m)=floor(m²/3). Let pmax be the largest private group size and z=p-pmax>=s-1. If s=r-1, there is one unused label. If s=r, create an unused label by choosing a smallest nonuniversal private group and recoloring it to a nonneighbor label in the label graph. This incurs no private-private monochromatic edges, and m private anchor conflicts, with

    m <= floor(p/(r-1)),    m <= floor(z/(r-2)).

Indeed at most one label is universal; excluding also one largest group leaves at least r-2 eligible groups of total size at most z. Let m=0 when s=r-1. We can give all exceptional vertices the freed or already unused label, at additional residual cost e(E). We will show Delta>=m+e(E), except in two cases where a different immediate coloring suffices.

For later use put

    B_b(p)=T_3(p+b)-T_2(p)-bp >= 0.

The inequality follows because the integer on the left is at least (p-2b)²/12-1/3, using T_3(x)>=x²/3-1/3.

**E edgeless.** If s=r-1, use the unused label. If s=r and each E vertex sees fewer than r private labels, assign each individually a label not seen, obtaining zero conflicts. Otherwise some v in E sees all r labels. Its P-neighborhood is independent by Section 2; hence R[P union {v}] is triangle-free, and Mantel gives at most T_2(p+1) edges there. The other b-1 exceptional vertices each contribute at most p edges. Thus

    Delta >= T_3(p+b)-T_2(p+1)-(b-1)p >= p/4 >= m.

For the middle inequality, p>=5 and b=1,2,3. Subtract p/4 from the continuous lower bound (using T_3(x)>=x²/3-1/3 and T_2(x)<=x²/4). The resulting numerators over 12 are respectively p²-p-3, p²-5p+9, and p²-9p+29, all nonnegative in this range. Use the freed label on E.

**E has exactly one edge.** When s=r-1 the cost 1 is paid by Delta>=1. When s=r, the common private neighbors of its edge endpoints all have a single label, so their two degrees into P sum to at most p+pmax. Any additional exceptional vertex has at most p private neighbors. Consequently

    e(P,E) <= bp-z,    Delta >= B_b(p)+z-1 >= z-1.

Since z>=4 and m<=floor(z/3), m+1<=z-1. Done.

**E is a two-edge path (b=3).** The same common-neighbor bound gives Delta>=B_3(p)+z-2. Equality in the bound Delta>=B_3(p)+z-2 would require e(P)=T_2(p) and e(P,E)=3p-z. Using one edge of the path in the degree bound, the third exceptional vertex must then be adjacent to every private vertex. It sees at least four labels, so P must be independent by Section 2, contradicting e(P)=T_2(p)>0. Hence in fact Delta>=z-1. If s=r-1, z>=3 and m=0, this pays e(E)=2. If s=r, z>=4, then m+2<=floor(z/3)+2<=z-1. Done.

**E is a triangle (b=3).** Each private vertex has at most two neighbors in E, since R is K4-free. Those with two neighbors correspond to one edge of E, and the common private neighbors of each such edge have just one label. Thus at most three private labels can contain degree-two vertices into E; at least s-3 private vertices (one from each other label) have degree at most one. Therefore e(P,E)<=2p-(s-3), and

    Delta >= B_3(p)+p+s-6.

If s=r>=5, this is at least p-1>=floor(p/4)+3>=m+3 for p>=5. If s=r-1>=4, the bound is at least p-2, enough for cost 3 when p>=5. The only remaining case is s=p=4 and one unused label. In that case e(P,E)<=7, so some triangle vertex sees fewer than the four represented labels. Give that vertex a missing private label, and the other two vertices the unused label. This costs just one residual edge, paid by Delta>=1. All cases are complete.

## 4. Complete parameter line

**Corollary.** For every feasible (n,k,3,r) with k=r+4 and r>=5, the actual edge excess q is a sufficient number of additions.

Use Section 1 if D>=B(r,3). Otherwise D<=3 for r=5 and D<=2 for r>=6, so b<=D<=3 and Section 3 applies. The balanced-feasible r<=3 cases were already known. For r=4, D>=6 is handled by separation and D<=5 leaves at most five exceptional vertices; the [four-anchor certificate](h3-r4-certificate-agent20.md) proves the latter cases.

This proof is entirely analytic. The palette-separation criterion (1) also applies for every h<r, and the local label restrictions may help in the remaining four-anchor case or in higher h. Dependencies: standard Turan/Mantel and Furedi inequalities, and the exact t=3 residual identity; see [the earlier triangle manuscript](t3-transversal-anchor-agent31.md). No exhaustive novelty claim or separate original count.
