# P21 cannot meet a matching and another size-two Q component

Agent81, 2026-12-14, issue #5618. This theorem strengthens and replaces all matching-neighbor P21 finite exclusions in the original lower-bound proof. It is an author-level new analytic theorem, conditional only on the already established equality quotient and expansion. No new original-problem count.

**Theorem.** Under the order-90 equality quotient at h=3/2, a 21-edge P cell cannot have a matching Q neighbor and another Q neighbor with a size-two component. In particular any P21 touching a matching must have both its other Q cells connected (at least five internal edges each). This includes all component-size patterns (3,3,*), (3,4,*) where kind 4 denotes 2+4 components regardless of internal edge count.

Use the notation and necessary cuts in [saturation81](order90-saturation81.md). A column g has sum9. The existence of a size-two component implies sum floor(g/2)>=3, so the common odd support has size1 or3. The latter is excluded by the saturation theorem. We prove the size-one case here without enumerating any graphs or port profiles.

## 1. The possible column supports force two-port-root topology

Let o be the unique odd vertex. Each column has at least two high entries (>=3). Indeed, with no high there are at most five positive entries and at least seven independent zeros, whereas each low positive can meet at most one zero. With one high the budget9 and the unique odd entry permit at most four positive entries. Zero degrees require at least twice the number of zeros, but the single high can meet at most that number and the remaining at most three positives can each meet at most one. Contradiction.

Consequently the positive g values, distinguished by their odd entry, are exactly
    (3;6), (5;4), (3;2,4), (1;4,4).
Here the semicolon separates the odd entry from positive even entries. Every positive support is a vertex cover, by the pair inequality.

If some column has support size two, all other ten vertices have degree at least two, hence are adjacent to both roots. These 20 edges and the edge budget force the root edge as the only remaining edge. Every outer vertex has degree two and hence zero g in every column and zero ports by the port identity. Thus P is K_(2,10) plus the root edge, with all ports at its two roots.

Otherwise each support is {o} union a pair of even vertices. If two even pairs are disjoint, vertices outside their union and o can only be adjacent to o, contrary to minimum degree two. If the three pairs are pairwise intersecting with empty triple intersection, they form a triangle of pairs; again a vertex outside that triangle and o can only meet o. Hence the pairs share an even vertex e.

If their three secondary vertices are distinct, every edge off {o,e} is forbidden, forcing K_(2,10) plus the root edge and zero g on those secondary vertices, impossible. If there are exactly two secondary vertices f,g, the eight vertices outside {o,e,f,g} can meet only o,e and must meet both. The five remaining edges form K4 minus one edge on {o,e,f,g}. The missing edge cannot be f-g, since then f,g have degree two and no positive g. Nor can it join one of f,g to a root, since that secondary would have degree two. The remaining possibility is missing o-e, in which both f,g have degree three. A degree-three even vertex cannot have value4 in any column by the port identity (it would need degree>=4), and cannot have value2 in two columns (the third port would be negative). Thus f,g can together appear in at most two of the three supports, contradiction.

The remaining case is one fixed support {o,e,f}. If an even vertex takes value2 in some column its degree is at most three (positive support size), but since it is even-positive in every column its degree is at least four. Thus both e,f always have value4 and o value1. All g columns coincide. Every zero has zero matching ports and, by the port identity, degree two and all ports zero. The nine zeros supply 18 edges into the support, hence the support is a triangle. The odd vertex has degree three (at least three, and low positive degree at most support size) and no ports. It meets both high roots and precisely one zero z. The remaining eight ordinary zeros meet both high roots; z meets the odd vertex and one high root. The high roots therefore have degrees10 and11 and equal port counts respectively4 and5 into each Q.

The two possible structures have thus been determined using only the column budget, cover constraints and degree arithmetic. We now rule out both by component cuts.

## 2. K_(2,10) plus its root edge

All ports meet two roots, each root of degree11. For the root a of smaller total ports write r_i for its three individual port counts, R=sum r_i<=13. Each r_i in [3,6] since the two roots' counts sum to9 per Q and simplicity bounds each by6. Every column has two high entries, necessarily both roots, each between3 and6. The g differences between columns are twice the corresponding port differences, and therefore the three r_i differ by at most one.

Let j be the matching neighbor, k another with a small component (matching or 2+4). Each size-two component of either has three ports to P, all at the two roots. Thus each root contributes either one or two to every small component. On Q_j a root of r_j ports has a component with at least ceil(r_j/3) ports; if r_j=5 it has two components with two ports each. On Q_k with 2+4 components, if the small component captures only one of a's ports, its four-component captures r_k-1. These are exact consequences of simplicity and component balance.

For a C consisting of a and L ordinary leaves, |C|=L+1, internal cut always11, all ports of C are those of a. We may choose any 0<=L<=10. Cut (B) gives
    11+R-2u >= 3(L+1)/2, whenever L+1+|T|<=15,       (B')
where u is the number of captured ports of a in selected whole components T of Q_j,Q_k. For L=6 and a size-two matching component T, cut (S) gives the integer bound
    R-2r_l-2u >= 0                                 (S')
for either other neighbor l.

All R possibilities are:
* R=9: r=(3,3,3). With L=10 and one small component from j and k, u>=2, (B') has left side at most16<33/2.
* R=10: r=(3,3,4). The other root's ports are (6,6,5). Its g in the port-five column is 11+10-17-2=2, contradicting high value in every column.
* R=11: r=(3,4,4). If r_j>=4, a matching component captures >=2 and a small component from k >=1. If r_j=3, then r_k=4: a matching k has some small component capturing>=2; a 2+4 k either has small capture2 or large capture3. In every case T of size4 captures at least3. With L=10, left side<=16<33/2.
* R=12: r=(4,4,4). If k has a small component capturing2, combine it with a matching component capturing2 and take L=10,T size4, yielding left side<=15. Otherwise k has 2+4 components, with small capture1 and large capture3 (a matching k of total4 cannot have all small captures1). Take L=8,T size6 (large component plus one matching component capturing2): left side<=13<27/2.
* R=13: r=(4,4,5). If r_j=4, choose l with r_l=5 and a matching component capturing2; (S') is violated since 13-10-4=-1. Thus r_j=5, and r_k=4. If k has a small component capturing2, with L=10 and two small components of total capture4, (B') gives <=16<33/2. Otherwise k has small capture1 and large capture3. Combine the two matching components capturing2 with the large component of k, T size8, u>=7. Choose L=6: left side<=10<21/2.

All possibilities contradicted.

## 3. Triangle support with nine zeros

Choose the degree-ten high root a, whose ports are (4,4,4). It meets eight ordinary zeros of degree two, the odd zero-port vertex, and the other high root. As before all ports meet just the two high roots.

If k has some small component capturing2, choose it and a matching component capturing2, T size4. Take C=P minus the other high root, of size11, internal cut11 and total ports12. Cut (B) gives 11+12-8=15<33/2. Otherwise k has 2+4 components, large capture3. Choose C=a plus its eight ordinary zero neighbors, of size9 and cut10 (adding degree-two neighbors preserves the cut). Take T the large component of k and a matching component capturing2, size6, total capture5. Cut (B) gives 10+12-10=12<27/2. Contradiction.

This completes the proof, with no local graph enumeration. Combining it with the odd-support saturation proof supplies the entire matching-neighbor P21 exclusion, including the earlier finite (3,4,4) and (3,4,5) runs. It is stronger than the original local incidence budget: a P21 touching a matching must have its other two Q cells connected. We do not infer anything about the two-connected-neighbor pattern or P22 unsaturated cases from this result.

Frozen dependencies: component cuts blob b6676e180d4aabc64a629b0b6e2038df8601f966, lower277 blob 9b1d316a991646e19c3b8c92de2c9ca1af0e1331, and order90-saturation81.md blob c0d71f9314052de8da8017a2aa55fb6fb226f15b. The support argument revisits and adapts Agent27's original two-matching analysis; the new cuts cover the more general matching+small-component hypothesis.
