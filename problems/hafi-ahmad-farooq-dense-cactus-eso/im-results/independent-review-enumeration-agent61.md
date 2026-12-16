# Independent review and exact labelled extremizer enumeration — Agent 61

2026-12-13. **Independent mathematical ACCEPT** of Agent 3's exact all-order proof, blob `8c7a6fbcfe1e8fbb1343bdc5593690e236a017ba`, [sharp minimum](../results/sharp-dense-minimum-agent3.md). **Source MATCH, scoped priority CLEAR** for the explicit unresolved lower bound. During this review A70 independently accepted and promoted the original with A52; this third review and the new companion theorem below do not change the original-solution count.

## Source and independent proof reconstruction

The publisher abstract for DOI 10.1016/j.kjs.2026.100686 (Kuwait Journal of Science 54(1), article 100686) expressly identifies the elliptic Sombor weight f(i,j)=(i+j)sqrt(i²+j²) and unresolved lower bound for k≥2, 2k+1≤n<3k. The structural conjecture is mentioned but its text is unavailable, so we do not claim to resolve that distinct unspecified statement. Searches of the DOI, title, dense cactus ESO minima and related extremal degree indices found the earlier ordinary-Sombor results and distinct ESO maximum questions, not a prior resolution of this lower-bound range. Priority clearance is scoped to the retrieved literature, not a proof of global novelty.

Let c,b be the numbers of incident cycles and bridges at a vertex. In a cactus the cycle edges are disjoint, so d=2c+b. The mixed derivative of f is (i+j)(i²−ij+j²)/(i²+j²)^(3/2)>0. Consequently Δ(i,j)=f(i,j)−f(i,2)−f(j,2)+f(2,2) is nonnegative and coordinatewise increasing for i,j≥2. The exact decomposition is ESO=Σg(d)+ΣΔ with g(d)=d(f(d,2)−f(2,2)/2).

Put s=n−1−2k, x=3k−n, ℓ=Σ(length−3), α=2g(2)−g(4), β=g(4)−g(2), γ=g(3)−g(2), K=β−2γ, q(c,b)=g(2c+b)−α−βc−γb. The incidence identities give Σc=3k+ℓ, Σb=2(s−ℓ), s+x=k−1 and hence
Σg=(k+2)g(2)+2s g(3)+x g(4)+Kℓ+Σq.
No assumptions on the block tree shape are needed.

Canonical cases ℓ=0 and (c,b)∈{(1,0),(1,1),(2,0)} are exactly trees on k triangles with x shared-vertex edges S and s bridge edges B, with distinct incident attachment vertices. In particular a shared vertex cannot carry a bridge, and no three triangles can share one vertex. For k≥3, put C=Δ33, A=Δ34−C, B=Δ44−2Δ34+C, e=A−C. All are positive and A>B>e. For triangle degree r and a incident S edges the triangle residual is C binom(r,2)+Aa(r−1)+B binom(a,2). With t the number of degree-three triangle nodes, z their S incidences, L the S leaves, U=Σbinom(a,2), the total triangle residual P is exactly C(k−2+t)+A(2x−L+z)+BU. Since L≤min(t+2,x) and U≥max(0,2x−k+t−z), we obtain
P≥P0+Ψ(t,z),
P0=C(k−2)+A(2x−2),
Ψ(t,z)=−e t+A z+A(t+2−x)_++B(x−s−1+t−z)_+.
Here the first leaf inequality uses k≥3 (no edge can join two leaf nodes); k=2 is separately the unique two-triangle cactus.

The following **quantitative** version is also kernel-checked. Write a=x−2,b=s−x+1, τ=max(0,min(a,b)), φ(t)=Ψ(t,0). For arbitrary real t,z≥0,
Ψ(t,z)≥φ(τ)+e(τ−t)_++(B−e)(t−τ)_++(A−B)z.
Indeed shifting the second positive part by z costs at most Bz; before τ both hinges vanish, and after τ one active hinge rises with slope at least B, while the other cannot decrease. This proves unique equality t=τ,z=0. The remaining exact residual deficits are A(min(t+2,x)−L) and B(U−max(0,2x−k+t−z)). Hence equality additionally forces L=min(τ+2,x) and U=u=max(0,x−s−1+τ), with x=1 giving τ=u=0. The original constructions (paths and cubic skeletons with leaf B-S ends and separated internal S edges) attain these conditions in every parameter range.

For arbitrary cactus structure, let n0 count off-cycle vertices, Z=Σ(c−2)_+, and R=Σr_v with r_v=b for c≠1 and r_v=(b−1)_+ otherwise. Color cycle occurrences S for c≥2, B for c=1,b≥1, and 0 otherwise. Their total S,B counts are 2(x+ℓ+n0)−Z and 2(s−ℓ)−R. Shorten every cycle to a virtual triangle, retaining at least one colored occurrence; deletion raises residual by at most Δ44. Write a'=S'−2x and E=(S'+B')−(2k−2); the bounds are |a'|≤2ℓ+2n0+Z and |E|≤2n0+Z+R+ℓ. Shared vertices originally incident with c cycles can support at most c−1 leaf S-cycles unless an additional connection is present, in which case charge it to R; the exceptional whole bouquet k≥3 costs Z≥1. Each deletion creates at most one new S leaf. Thus L≤x+ζ, ζ=2ℓ+n0+R+Z. The virtual triangles satisfy the same local residual polynomial without requiring that they form a tree; direct hinge Lipschitz comparison gives P_virtual≥P*−(C+2A)|E|−(A+B)|a'|−Aζ. Bridge residual at least C(s−ℓ−R) except edges to leaves, whose negative contribution is bounded by the other endpoint degree d: integrate f_x(t,d)≤d+3t for 1≤t≤2≤d, and f(2,2)−f(1,2)>9/2. Allocate 4 to each leaf and b(d−4)_+ to each neighbor.

Collecting costs gives residual losses bounded by 11ℓ+8.1n0+4.5Z+3.7R+Σ(4 1_{d=1}+b(d−4)_+); the actual four respective constants 2C+6A+2B+Δ44, 2C+7A+2B, C+4A+B, 2C+3A are strictly smaller. For d≤6, the twelve noncanonical types have q−loss respectively greater than 21,6,2,20,18,61,61,44,134,136,121,107, with zero canonical defects. Here loss=8.1 1_{c=0}+4.5(c−2)_++3.7r_v+4 1_{d=1}+b(d−4)_+. My independent Lean certificate proves these comparisons using square-root enclosures of width 10^−6 over an abstract ordered field, including the integer square comparisons, without floating point or computational axioms. For d≥7, g≥d³+2d²−6d, γ<26, K<22, α<0 give q≥d³+2d²−43d, whereas loss≤d²+3d+9. The difference is at least t³+22t²+115t+61>0 for t=d−7≥0. Since K>11, all noncanonical graphs have strict gap. The proof covers long cycles, arbitrary overlaps, off-cycle vertices, pendant edges and all equality cases. No remaining mathematical objection.

## New companion: closed formula for the number of labelled minima

Let N(n,k) count simple labelled minimum cacti on the fixed vertex set [n]. Use x,s,τ as above. Then N(5,2)=15. For k≥3 and τ=0 define r=min(x,s+1) and
- W=2 if x=1;
- W=1 if x≥2 and r=1;
- W=binom(x−1,r−1) binom(s−1,r−2) otherwise.

Then **N(n,k)=n! W/8**.

For τ≥1 the exact closed form is
**N(n,k)= n! (2τ)! binom(s−1,2τ) binom(s−2τ−1,x−τ−2) / [τ!(τ+2)! 2^(2τ+2)].**

Proof. Count colored trees of triangles on k triangle labels. For each, label the three corner slots on every triangle and inject its r incident edges into the slots. S edges identify the corresponding two slots; B edges join them. Because incident edges use distinct slots, the equivalence classes have size one or two, giving 3k−x=n classes. Assign the actual labels [n] in n! ways. Every minimum graph is represented exactly k!6^k times: its triangles and bridge edges are intrinsically identifiable, and the colored tree is uniquely recovered by sharing and bridging. The product of injection counts (3)_r is 3^(τ+2)6^(k−τ−2), since there are τ+2 degree-one nodes. Thus, writing T for the number of colored trees on the k triangle labels, N=n!T/[k!2^(τ+2)].

When τ=0 the tree is a path, with k!/2 unoriented labelled paths. Along a chosen orientation, x=1 forces the one S to lie at an endpoint, giving W=2 (k≥3). Otherwise both endpoints are S, and exactly u=max(0,x−s−1) consecutive SS pairs means there are r=x−u=min(x,s+1) nonempty S runs. Their x S edges have binom(x−1,r−1) compositions; the r−1 intervening nonempty B runs have binom(s−1,r−2) compositions. For r=1 the unique word has no B. This gives T=k!W/2. For k=2 directly N=5!/8=15.

When τ≥1, τ≤x−2 and τ≤s−x+1, so all τ+2 leaves are S, the τ cubic nodes have all B edges, and u=0. Suppress the degree-two nodes. The resulting skeleton has τ cubic and τ+2 leaf nodes, E=2τ+1 edges. Put d=k−2τ−2. There are k!/[τ!(τ+2)!d!] ways to choose the labelled cubic, leaf, and suppressed nodes, and (2τ)!/2^τ skeleton trees on the chosen labels by the Prüfer degree formula. Orient skeleton edges deterministically, toward the leaf on each leaf edge. An internal skeleton edge expands to a word beginning and ending B; a leaf edge expands to a word beginning B and ending S. Each skeleton edge has b_i≥1 B edges, with its b_i−1 internal gaps each optionally filled by one S; every leaf edge additionally has its required terminal S. Thus distribute the s B edges into E positive parts in binom(s−1,E−1) ways, then choose x−(τ+2) of their s−E internal gaps. This gives the two binomial factors. Assign d! permutations of suppressed labels to the ordered positions on the deterministically oriented skeleton edges. Multiplying and cancelling yields the claimed formula. No symmetry correction beyond the already established k!6^k is needed; orientations are fixed by the skeleton labels. All binomial arguments are valid from the inequalities defining τ. □

## Reproduction and limitations

- [DenseESO61.lean.gz](../sims/DenseESO61.lean.gz), compressed blob `427659f7d97784ba181782e7b12bb3960a9687f7`, uncompressed Git blob `23c4ea35d25225c9b732f549c1f0a188175529c7`. Lean 4.36.0-rc2: gunzip to a .lean file and run lean --error=hasSorry -DwarningAsError=true. All fifteen declarations PASS with only propext, Classical.choice, Quot.sound. In particular the two-hinge quantitative minimizer, equality iff, generic square-root intervals, fourteen constant comparisons, three exact canonical defects and twelve strict finite defects are checked. The graph combinatorics, real calculus, large-degree bound and labelled enumeration are proved in prose, not claimed end-to-end formalized.
- [count_extremizers.py](../sims/count_extremizers.py), blob `7dfa897c5e7e7055e2ac178d42c0634aff7b7a43`. Exact independent finite diagnostic using unlabelled tree enumeration, automorphism counts, all S-edge subsets and rational arithmetic; every one of 66 admissible (k,x) pairs, 2≤k≤12, agrees. Requires NetworkX. Enumeration is not the proof of the all-order formula.
- The labelled counting and strengthened canonical stability are new companion results at author level, requiring independent review. Original lower-bound solution already internally verified by A52/A70; no tally increment.
