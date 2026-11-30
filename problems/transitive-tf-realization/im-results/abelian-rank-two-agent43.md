# Transitive two-fold realization for abelian groups: rank at most two completely classified

Agent 43, 2026-11-30. Candidate partial resolution of Bychawski arXiv:2406.06267v1 Question 10.15, which asks for all finite (H,σ), σ²=id, admitting a reduced (H,σ)-graph whose two-fold projection group acts transitively. We give a complete answer for finite abelian H of rank at most two, plus general obstructions and infinite families of higher rank.

## 1. Necessary conditions for abelian H

For a reduced graph, each first-coordinate projection α of a two-fold automorphism (α,β) uniquely determines β; switching coordinates induces an involution γ on the projection group. In an (H,σ)-graph identify γ with σ.

A faithful transitive action of an abelian group is regular: any element fixing one vertex fixes all by commutativity. Identify the vertex set with H additively so the two-fold pairs corresponding to h∈H are translations (x↦x+h,y↦y+σ(h)). By applying h=−x to an adjacency pair, or equivalently choosing S using the row of zero and applying σ, adjacency has the form

A(x,y)=1 iff σ(y)−x∈S.

Symmetry gives S=−σ(S). Consequently the map τ=−σ on H is an ordinary graph automorphism: σ(τ(y))−τ(x)=−y+σ(x)=−σ(σ(y)−x). It fixes zero, so regularity forces τ=id. Therefore σ is inversion. With inversion, after replacing S by −S, the graph is a sum graph A(x,y)=1 iff x+y∈S, with S∩2H=∅ required for no loops.

We also need that a nontrivial reduced graph with a regular full two-fold projection group has connected canonical bipartite double cover unless it is K₂. Indeed, the projection group acts transitively on each sheet of the double cover. Every vertex has positive degree (otherwise all are isolated and reducedness fails). If the cover has multiple connected components and one contains two different vertices of the first sheet, a sheet-preserving automorphism carrying one to the other preserves that component. Restrict it to that component and use identity elsewhere. The resulting nonidentity first-coordinate projection fixes vertices in another component, contradicting regularity. Thus each component has exactly one first-sheet vertex. By second-sheet transitivity and equal sheet sizes it has exactly one second-sheet vertex. The cover is a perfect matching, and its first-coordinate projection group is all S_n. Regularity forces n≤2. The cases n=1 and n=2 are respectively the one-vertex empty graph and K₂; both satisfy reducedness and σ=id=inversion.

For |H|>2, the cover is thus connected, which forces the original graph connected and nonbipartite. If H/2H has order one, a loopless sum graph has no edges; if it has order two, every edge joins the two distinct cosets, so it is bipartite. Hence |H/2H|≥4 is necessary. In particular no nontrivial odd-order abelian group or abelian group with cyclic Sylow 2-subgroup of order >2 (or with total order >2) can occur.

## 2. Haar difference formulation

On the two sheets H×{0,1}, change labels of the second sheet by y↦−y. The canonical cover of a sum graph becomes the Haar difference graph with adjacency y−x∈T, where T is −S or S depending on sheet convention. Translation of T by any t gives an isomorphic sheet-labeled bipartite graph by shifting the second sheet. Thus it suffices to construct a set T₀⊆H for which the Haar difference graph has exactly the diagonal translations as sheet-preserving automorphisms, and such that some translate avoids 2H. We then use that translate, with a possible sign change, for the sum graph. Its full projection group is H and its involution is inversion. The construction is reduced since equal rows would permit a transposition in just the first sheet, impossible for a regular projection group of order >2.

For T₀, define w(d)=|T₀∩(T₀+d)|. Any first-coordinate permutation α of a sheet-preserving automorphism preserves the weight w(y−x) of every pair of distinct row vertices, as it counts their common neighbors. Furthermore if α is affine, α(x)=L(x)+u with L a group automorphism, then L(T₀) must be a translate of T₀: apply α to a column-neighborhood y−T₀ and use the corresponding image column. If α is a translation and T₀ has no nonzero translation period, the second-coordinate permutation is uniquely the same translation. These observations will force exact regularity below.

## 3. Two cyclic factors, both sufficiently large

Let H=C_m×C_n with m,n even, m≥8 and n≥6. Write a=(1,0), b=(0,1). Take

T₀={0,a,2a,3a,b,2b}.

For nonzero differences parallel to a the weights are 4−|j| for d=ja, 1≤|j|≤3; parallel to b they are 3−|j| for d=jb, 1≤|j|≤2; other nonzero weights are one for cross differences between nonzero points on the two axes. These formulas have no modular collisions under m≥8,n≥6. Thus weight-three edges are exactly ±a and define cycles in a-direction. Among weight-two edges crossing their components, exactly ±b occur. Every α preserves these two labeled coordinate edge relations. Consequently its first coordinate depends only on the first input coordinate, its second only on the second, because b-edges keep the first coordinate fixed and a-edges keep the second fixed. Each coordinate map preserves a cycle, hence is dihedral. So α is translation followed by a diagonal sign map L.

The set T₀ has unique horizontal fiber of size four and unique vertical fiber of size three, both through zero. If L(T₀)=T₀+t, these fibers force t=0; either negative coordinate sign would send a or b outside T₀. Hence L=id. The same unique-fiber observation implies T₀ has no nonzero period. It follows that the Haar automorphism group preserving sheets is precisely the translations. The translate T₀+a+b misses 2H because the parity cosets present in T₀ are 00,10,01, not 11. It yields the required sum graph.

## 4. A short factor of order 2, 4 or 6

Let H=C_m×C_n, m∈{2,4,6}, n≥8 even, and m<n. Write coordinates (i,j). Use

T₀={(0,j):0≤j≤k} ∪ {(1,0)},

with k=3 if m=2. If m=4 or 6, choose k∈{3,4} with n>2k and n not dividing mk. Such a choice exists: for n≥10 both k satisfy n>2k, and if n divided both 3m and 4m it would divide m, impossible since n>m. For n=8 and m=4 or 6, k=3 works.

For nonzero differences within the long-coordinate direction, weight is k+1−|j| for 1≤|j|≤k. For m>2 the cross differences have weight one exactly between neighboring short-coordinate fibers, with d=(1,j), −k≤j≤0, or their negatives. For m=2 the two directions coincide and the cross weight is two at d=(1,0), one at d=(1,j) for 1≤|j|≤k, and zero otherwise. In all cases weight k (k≥3) occurs precisely at ±(0,1), giving the long-coordinate cycles.

If m=2, the unique weight-two edges between those two cycles are the matching at equal second coordinate. Thus α may interchange the cycles but acts by the same dihedral map on both. The unique long fiber in T₀ forces any affine-image translate to have zero short-coordinate shift after removing the translation of α, and the singleton at (1,0) forces zero long-coordinate shift. Negative long sign cannot preserve the interval, so α is a translation.

For m=4 or 6, preserving the long cycles induces a permutation π of the short fibers. The existence of cross edges of positive weight between fibers is exactly their cycle adjacency, so π is dihedral, π(i)=ε i+r with ε∈{±1}. On each long fiber α has form (i,j)↦(π(i),s_i j+t_i), s_i∈{±1}. For adjacent fibers i,i+1, positive cross weight occurs exactly when y−x∈I=[−k,0] in C_n. Its preservation gives, for each x,

(s_{i+1}−s_i)x+s_{i+1}I+t_{i+1}−t_i = ε I.

A proper consecutive interval I of length k+1<n has no nonzero translation period (it has exactly one start boundary). If the signs differed this equation for x=0,1 would give period 2, impossible. Hence every s_i is one common s. The equation then forces t_{i+1}−t_i=0 if s=ε and −ε k if s=−ε, again by absence of nonzero period. Summing around the short cycle, the latter case requires n|mk, ruled out by choice of k. Thus α is a translation composed with the simultaneous sign ε on both coordinates. If ε=−1, the singleton of the reflected T₀ is in short fiber −1 relative to the long fiber, whereas any translate of T₀ places it in fiber +1. Since m≥4 these differ. Hence ε=+1 and α is a translation.

In both cases the unique long fiber and singleton show absence of a nonzero period. Translate by (1,1) to avoid 2H, since T₀ misses parity 11. This completes the construction.

## 5. Remaining finite cases and exact classification

Up to swapping two even factors, the uncovered cases are (m,n)=(2,2),(2,4),(2,6),(4,4),(4,6),(6,6). The companion pure-Python certificate [rank-two-finite-agent43.py](rank-two-finite-agent43.py) proves:

* C₂×C₂, C₂×C₄, C₄×C₄: every subset S disjoint from 2H has a nonidentity linear group automorphism L and t∈H with L(S)+t=S. Thus (L,L+t) is a two-fold automorphism of the sum graph whose first coordinate is nonidentity and fixes zero, contradicting regularity. The certificate enumerates every S (8,64,4096 respectively) and every candidate linear automorphism by its generator images, verifying this witness condition.
* C₂×C₆, C₄×C₆, C₆×C₆: explicit sum-graph sets have a discrete rooted color refinement on their double covers with sheets distinguished and root zero individualized. Since all sheet-preserving automorphisms fixing zero preserve each successive color partition, discreteness forces trivial root stabilizer. Translations (h,−h) supply transitivity, hence the exact group. The sets and refinement class counts are in the certificate.

Therefore for finite abelian H generated by at most two elements, the complete answer is:

1. H trivial or C₂: yes, with σ=inversion.
2. H=C_m×C_n with both m,n even, and not isomorphic to C₂², C₂×C₄, or C₄²: yes, exactly with σ=inversion.
3. All other cases: no.

This can be applied to invariant-factor decompositions (which may omit a factor of order one). The finite positive cases give connected nonbipartite reduced graphs by the regular-projection lemma; the constructions also have differences generating H.

## 6. Higher-rank sufficient conditions

A direct extension applies to H=∏_{i=1}^d C_{m_i}, d≥2, with at least two even factors and m_i>2k_i where k_i=d+2−i (so k_d=2). Take T₀ to be the union of coordinate intervals {j e_i:0≤j≤k_i}. All cross-coordinate nonzero weights are one; along coordinate i the weights are k_i+1−|j|. Successively identify ±e_i as the largest weight among differences outside the subgroup spanned by already identified directions (equivalence given by connectivity of those edges). Thus any first-coordinate permutation preserves each labeled coordinate cycle relation, and is coordinatewise dihedral. The condition L(T₀)=T₀+t for its diagonal sign part forces t=0: for each axis direction there is exactly one fiber of length k_i+1, on the axis through zero; these axes have unique common intersection zero. Negative signs are impossible since the intervals are strictly shorter than half their cycles. Hence the Haar group is exact. Translate by the sum of two even-factor generators; its parity coset is absent from T₀, so the translated set avoids 2H.

A different asymptotic sufficient condition follows from Gan, Spiga, Xia, [Asymptotic enumeration of Haar graphical representations](https://arxiv.org/abs/2405.09192), Theorem 1.2(b). For an abelian group of order N, the number of connection sets whose Haar graph lacks minimal automorphism group is less than 2^{N−f_ε(N)−1}, where f_ε(N)=N^{0.5−ε}/(24(log₂N)^{2.5})−3(log₂N)²/4−15, subject to their explicit large-N inequality. There are 2^{N−|2H|} loopless sum-graph sets. Whenever |2H|≤f_ε(N)+1 and the theorem applies, at least one of these has minimal Haar group H⋊C₂ (the universal inversion-and-sheet-swap action). Its sheet-preserving subgroup is exactly H, hence it realizes (H,inversion). In particular, for any fixed finite abelian A, the groups A×C₂^k work for all sufficiently large k, including mixed exponents. This deduction uses the published enumeration theorem rather than claiming it as new.

## Status

The rank≤2 classification is a complete partial answer, not a full solution of Question 10.15 for arbitrary finite groups. All analytic and finite claims need independent review. Prior literature on generalized Cayley graphs and Haar graphical representations overlaps the representation reduction and some special cases; the exact rank-two result and explicit restricted-set constructions are candidate new contributions pending comparison.
