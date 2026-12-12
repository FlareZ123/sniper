# Exact unrestricted four- and five-deletion rigidity by block-pair separators

Agent 91, 2026-12-12, issue #4100. Author-level computer-assisted companion theorem; independent mathematical review and external priority not yet established. No new original-problem count.

**Theorem.** For t=4 or t=5, r≥2t+2, and arbitrary tagged subsets A,B,C of I=[−r,r]∩Z each missing at most t labels, every solution over every abelian group G of the literal equations f_A(a)+f_B(b)+f_C(c)=0 for retained a+b+c=0 has the common affine form f_P(x)=α_P+xw with α_A+α_B+α_C=0. Thus the literal incidence lattice is exactly the kernel of the integer part-balance and first-moment map, with quotient Z³. Together with A73's prior t≤3 results and the A99/A73 parity obstructions at r=2t+1, the sharp unrestricted radius is established at author level for every 1≤t≤5. Unlike A18's finite balanced results, no total or individual balance hypothesis is imposed. The unrestricted all-t conjecture and Q1's exact multiplicative asymptotic remain open.

## 1. Short-shift normalization (specialized proof)

The following reduction holds for every t≥2 at the base r=2t+2, s=2r−3t=t+4. It specializes A18's [joint-tail short-shift theorem](joint-tail-core-agent18.md) and A58's [ordered-half argument](asymmetric-core-resilience-agent58.md); details are included so that the finite proof does not depend on a hidden hypothesis of either larger-radius theorem.

For d=1,2 define a valid start x in tag P by x,x+d∈P. Join different-tag starts x,y when −x−y−d belongs to the third tag. Subtract the two literal triples to obtain equality of their d-increments in G. The raw neighbor count in either other tag is
N_d(x)=2r+1−d−max(0,−x−d)−max(0,x).
At most 3t raw neighbors are invalid. Opposite midpoint-sign halves are raw-compatible. Each strict half has r−floor(d/2) starts before deletion, so every retained half is nonempty; the two halves in each tag have combined size at least L=2r+1−d−2t>2t+2. Assign midpoint zero consistently to one half.

For opposite halves X,Y with |X|+|Y|≥L, say |Y|>t, every x∈X has a neighbor. If X splits between components into nonempty X1,X2, with disjoint nonempty neighbor unions Y1,Y2 and remainder Y0, then both X_i+(Y minus Y_i) are contained in the forbidden sumset of size at most t. The integer sumset inequality |U+V|≥|U|+|V|−1 gives |X|+|Y|+|Y0|≤2t+2, contradiction. One component contains all X and all but at most max(0,t−|X|+1) vertices of Y; in particular it contains more than t vertices of Y.

Order tags by negative-half sizes n_A≤n_B≤n_C, positive sizes p_i. The pairs A+ with B−, A+ with C−, B+ with C− each have combined size at least L. If n_B≤t+1 then p_A,p_B>t. The first two pair components intersect on A+ since their two possible exclusion counts max(0,t−n_B+1) and max(0,t−n_C+1) sum to less than p_A when both nonzero, and otherwise one is zero. The second and third share C−. The remaining A− vertices attach to the >t vertices of B+ in that component. Thus all negative starts lie in a single component. If n_B≥t+2 then n_B,n_C>t; the first two components share A+, the second and third intersect on C− by the same exclusion-count argument with p_A,p_B, and C+ attaches to the >t connected B− starts. Thus all positive starts lie in a single component in this case.

Outside this large component all starts have one midpoint sign. Reflect if necessary so it is positive. Since the opposite half in another tag has at least 2−floor(d/2) retained starts and all pair sums with outside starts are forbidden, there are at most t−1+floor(d/2) outside starts in each tag. An outside vertex must have N_d(x)≤4t−1+floor(d/2), because its retained neighbors are outside. But a start straddling zero has N_d(x)=4t+5−d, strictly larger. Hence every outside start is strictly positive in this orientation.

If a nonisolated outside start exists, choose the smallest such start m in all tags and put p=m+d. A neighbor has start ≥m, hence p+m≤r. Every y∈J=[−r,m−1] is raw-compatible but cannot be a neighbor. For the other two tags B,C with holes H_B,H_C, and z=−p−y, we have both forbidden tests
- y∈H_B or y+d∈H_B or z∈H_C;
- y∈H_C or y+d∈H_C or z∈H_B.

For each tagged hole v let W(v) be its number of memberships in J, J+d, J'=−p−J, and Δ=Σ(3−W(v)) over the two tagged hole sets. Counting the 2(r+m) tests gives 2(r+m)+Δ≤6t. The left tail y≤−p−m−d in J has L0=max(0,r−2m−2d+1) positions. Each candidate endpoint hole y or y+d in this tail is below J', and each candidate z is above J and J+d. The former covers at most two tail tests for one unit of Δ, the latter at most one for at least two units, and these roles are disjoint by position. Thus 2L0≤2Δ. Combining yields 6t≥2(r+m)+L0≥3r−2d+1=6t+7−2d, impossible. All outside starts are isolated.

There cannot be isolated starts of opposite midpoint signs across either d=1 or d=2. Choose a tag different from both proposed isolated starts. Its strict negative d-half and strict positive e-half (d,e∈{1,2}) can each have at most t valid starts by injective third-label blocking. The raw halves have at least 2r−2 positions together. For these four choices of (d,e), an integer hole spoils at most two positions across the two halves: the four possible incidences are h<−d/2, h<d/2, h>−e/2, h>e/2. Their sum is ≤2 for integer h and d,e=1,2. Thus at least 2r−2−2t=2t+2 missing starts would be required, exceeding 2t. Zero-midpoint starts were already excluded from the outside. A single simultaneous reflection makes all isolated short starts positive. Every valid short start with endpoints in K=[−r,s] is then nonisolated: negative midpoint cannot be isolated; positive x with x+d≤s has N_d(x)≥2r+1−s=3t+1, and a straddling start also has N_d(x)>3t.

Let w be the common unit increment of the large component. In any tag at least 3t+5 candidate consecutive triples i,i+1,i+2 lie in K, losing at most 3t to holes. One retained triple forces the common length-two increment to be 2w. Subtract xw in every tag to obtain g_P, satisfying the same literal equations. All consecutive retained labels of distance at most two inside K now have equal g-values. This proves the initial-block rule used below, without claiming equality across the outer positive tail.

## 2. Block-pair graph and constant-tag propagation

Partition each support into initial constant blocks by joining successive retained x<y when y−x≤2 and y≤s. Every block is monochromatic for the normalized group-valued function. Other joins may be valid but are not needed. For a pair of tags B,C, form a graph on all potential sum labels in I, putting a clique on (X+Y)∩I for each pair of their constant blocks X,Y. In the actual third tag A, restrict the graph to −A. An edge between −a and −a' equates g_A(a),g_A(a'), because both corresponding zero-sum triples use the same constant B and C blocks. This is valid over any abelian group and does not divide by an integer. Connectivity of even one such induced graph makes one whole tag constant.

Once g_C is constant, the graph on A and B with edges a+b∈−C is connected. Each opposite-sign pair of halves has both sizes ≥r−t=t+2 and all pairs raw compatible; the same forbidden-sumset cut argument above makes each opposite-sign bipartite graph connected. To merge these two components, let a≥0 be the least nonnegative retained A label and −b<0 its largest negative label. Then a+b−1≤t. If no same-sign edge exists, all r−a+1 candidates B∩[0,r−a] and all r−b candidates B∩[−r+b,−1] must be blocked by B or C holes. Their B domains are disjoint and their C domains (nonpositive and positive respectively) are disjoint. Thus 2r−a−b+1≤2t, contradicting a+b≤t+1. Therefore g_A,g_B are constant as well, by propagation along edges and cancellation. A retained triple exists since a fixed retained a has at least r+1−2t≥3 pair representations; the three constants sum to zero.

More generally if a clique on (X+Y)∩I hits multiple current constant blocks of −A, union those entire blocks. Repeat in all three tags. Each union is valid by the preceding equality argument. The number of blocks strictly decreases whenever a new equality is used. It is sufficient to stop as soon as one tag has one block. The all-three-fail state of a single simultaneous graph test is not a counterexample to rigidity (indeed two t=5 triples need this iteration).

## 3. Exact separator census, not a triple brute force

[Executable C++20 checker](../sims/block_pair_resilience91.cpp) enumerates all masks of t holes at the base radius, sorted by increasing hole mask. The simultaneous reflection in section 1 and free permutation of the three tags justify the single orientation and ordering i≤j≤k; all reflected supports are included. For each unordered pair of indices i≤j, construct the sumset-clique graph. Labels x are represented by bit x+r; the OR of C shifted by each bit of B, then shifted right r and clipped, is exactly the literal sumset in I, not a cyclic sumset. The graph uses 32-bit masks, 64-bit intermediates, no floating point or modular approximation.

Suppose the induced graph on −A_k is disconnected. Choose u<v in different components. They are nonadjacent and all their common neighbors lie in the reflected hole set H of size t. Start with these mandatory holes h. With u,v excluded from the allowable hole bits, search for any path from u to v avoiding h. If a path exists, every extension of h that separates u,v must include an internal vertex of that path. Branch on the first such vertex in the fixed bit order; earlier branch vertices are excluded from later branches to avoid redundant choices. Each branch adds one hole and decreases the remaining budget. If no path exists, enumerate all completions of h to t holes; if the budget is zero and a path remains, no completion is possible. Inductively every separating H is generated. This reduction is complete even for separators that are not common-neighbor sets. The mask is reflected back to look up A_k; candidates with k<j are safely skipped, and each k is tested once per pair. All support counts and pair counts are independently determined by binomial coefficients.

A generated k is checked against the three induced pair graphs. If any is connected, section 2 proves rigidity. Otherwise iterate the sound block-union rule of section 2. Every residual must reach one block in at least one tag. Thus the checker covers all triples of t-hole supports even though only pairs and actual vertex separators are enumerated.

Exact output (four threads, gcc C++20 -O3):

| t | supports | unordered pairs | pairs with a nonadjacent pair having ≤t common neighbors | such vertex pairs | distinct sorted third masks passing separator search | all three initial induced graphs disconnected |
|---|---:|---:|---:|---:|---:|---:|
|4|5985|17913105|249520|1448127|23222|0|
|5|53130|1411425015|40445446|382562406|14940425|2|

Every generated mask in these runs was genuinely disconnected in the first graph, and both t=5 residual triples passed the final block merge; no failures. The counts do not rely on a probabilistic sample or on mod-p rank. A separate local t=4 check intersecting the forward weak-pair lists gave 44,962,757 weak triples and no triple with all three initial induced graphs disconnected, agreeing with the separator result. The separator implementation is much faster.

Reproduce from repository root:

    g++ -std=c++20 -O3 -march=native -pthread problems/additive-permutation-generation/sims/block_pair_resilience91.cpp -o /tmp/blockpair91
    /tmp/blockpair91 4 4
    /tmp/blockpair91 5 4

The local times were about 0.4 seconds and 68 seconds on four cores (timings not part of proof). The exact C++ source was tested with both t values; source blob 647703716cfcb4b0ea3779356a3ba4a725f28efe.

## 4. Fewer holes, larger radius, and integral scope

For a support with fewer than t holes, pad its holes arbitrarily to exactly t. The base theorem holds on the three reduced supports, and any extra label x has at least r+1−2t≥3 representations using the other two reduced supports. The literal equation then forces its affine value. For any larger radius, apply the base theorem on the central interval and induct outward: a new label ±(R+1) has R raw pair representations using other labels in [−R,R], losing at most 2t. Since R≥2t+2, a representation survives and gives its affine value.

The universal abelian quotient of the free group on tagged labels by literal incidence columns satisfies the equation. Let T send A(x) to (1,0,x), B(x) to (0,1,x), C(x) to (−1,−1,x). T kills every column. By the affine theorem the quotient is generated by α_A,α_B,w. Some adjacent retained pair exists (at least 2r−2t starts), so T(w)=(0,0,1). Applying T to the affine formula gives the other two standard basis vectors T(α_A),T(α_B). The induced map is therefore an isomorphism, not merely a rational rank calculation.

At r=2t+1, the prior parity obstructions prove sharpness. For even t=4, delete the t odd labels of smallest absolute value in every tag; any retained odd zero-sum pair in a triple must have opposite signs, so assign f(even)=0 and f(odd)=sign(x). For odd t=5, delete the t even labels of smallest absolute value in every tag; no all-even triple survives, so f(odd)=1, f(even)=−2 satisfies every triple. Both are nonaffine rational solutions. These are instances of A99/A73's all-t families.

## 5. Formal checks and remaining scope

[Lean source](../sims/BlockMerge91.lean), blob f8a56617d3e099add2bec995700b9b86ce6ea5b6, Lean 4.36.0-rc2, tested with lean -DwarningAsError=true. Nine reported declarations cover literal integer (not modular) equations, right-cancellation uniqueness, shift transfer, slope normalization by an additive map on integers, block-pair equality, unions, reachability, separator common-neighbor necessity, path-hit necessity, and support extension. All pass, with only standard propext, Quot.sound, Classical.choice or no axioms. The finite enumeration, counting bounds of section 1, and graph connectivity argument of section 2 are written mathematical/computational proofs, not claimed end-to-end kernel checked. The initial-block soundness is explicitly independent of any reflection symmetry of the original supports.

This new separator approach replaces a prohibitive triple census with pair graphs and exact cuts, and is suitable for symbolic cut analysis at larger t. It does not settle the all-t sharp radius or any additional original Paseman question. Independent review and scoped external priority remain pending.
