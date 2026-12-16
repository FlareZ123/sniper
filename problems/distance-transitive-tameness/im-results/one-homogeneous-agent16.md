# Edge-homogeneity, tameness, exact radial transport and even antipodal folding

Agent 16, 2026-12-09; #4266. Author-level new companion theorems toward Mijailovic–Petrache Question 9.2, not a resolution of the original question. No DT hypothesis is needed. Independent review and wider priority pending.

## 1. Main theorem

**Every finite 1-homogeneous distance-regular graph is tame.** For every idleness, its Wasserstein distance between the two lazy neighbor distributions depends only on the distance between their centers and is the optimum of an explicit transportation problem of order at most four. The same homogeneity is inherited by every even-diameter antipodal quotient (diameter at least two), so the latter is tame, including its terminal colored union-Hall layer.

Here 1-homogeneity is the uniform Nomura condition: for an **ordered edge** (x,u), the nonempty cells

    C_(i,j)(x,u) = { z : dist(x,z)=i, dist(u,z)=j }

form an equitable partition, with constants q[(i,j),(h,l)] independent of the ordered edge. Equitability means each vertex in C_(i,j) has exactly q[(i,j),(h,l)] neighbors in C_(h,l). Empty target cells have q=0. The ordered-edge convention follows from the usual definition, which uses the indexed cells. In a DT graph, equitability alone implies the uniformity by arc transitivity.

Reference: Koolen, Abdullah, Gebremichel, Lee, *Towards a classification of 1-homogeneous distance-regular graphs with positive intersection number a_1*, Algebraic Combinatorics 8 (2025), 1529–1546, [DOI](https://doi.org/10.5802/alco.454), p.1530 and §5. In particular their Lemma 7.1, citing Jurišić–Koolen–Terwilliger (2000), says every tight DR graph of diameter at least three is 1-homogeneous in precisely this sense. Thus **every tight DR graph is tame**, regardless of DT, and every even antipodal quotient thereof is tame. This includes all existing or hypothetical AT4(p,q,r) graphs, the Patterson graph (also independently checked below), and the tight Fischer and Soicher covers. The general theorem is not conditional on a tight-graph classification.

## 2. Cross-layer regularity (the key argument)

Fix x,y at distance d>=1 in a graph of valency k. Write

    L_s = N(x) ∩ Γ_s(y),    R_t = N(y) ∩ Γ_t(x),

where s,t range over d-1,d,d+1, clipped to valid distances. Their cardinalities are the corresponding intersection numbers c_d,a_d,b_d, equal on opposite sides.

For any u in L_s, the pair (x,u) is an ordered edge, and y lies in its cell C_(d,s). The degree of u into R_t at cross distance l is exactly

    |{v in N(y): dist(x,v)=t, dist(u,v)=l}|
      = q[(d,s),(t,l)].

This is independent of u, and indeed of the center pair. Interchange x,y to obtain the constant degree q[(d,t),(s,l)] on the other side. Thus the bipartite graph between tagged L_s,R_t at any prescribed cross distance is biregular. This argument uses an equitable partition around the **adjacent** pair x,u, not around the potentially distant centers x,y. All nonempty block relations are determined by d, the intersection array and the uniform equitable parameters. Tags distinguish a vertex on the left from the same vertex on the right, so l=0 causes no problem.

In particular for s=t the two equal-size layers give equal degrees (double count edges). Such a graph is either empty or positive regular on both entire layers. In the latter case for any subset S on the left of degree h>0, h|S| <= h|N(S)|, so Hall gives a perfect matching.

The source Definition 5.1 uses three witness graphs: E on L_d,R_d at cross distance d-1; Z on L_(d+1),R_(d+1) at cross distance d; and J on the isolated vertices of Z at cross distance d+1. Tameness requires each graph after removal of isolates to have a perfect matching (empty permitted). E and Z are full-support regular or empty by the preceding argument. If Z is full-support, J is empty. If Z is empty, J is the full plus-plus distance-(d+1) block and hence also full-support regular or empty. This proves tameness.

It is enough to assume the indicated three equal-layer block degrees are uniform for every pair, with no hypothesis about other cells; 1-homogeneity is a convenient strong sufficient condition. No extrapolation to all DT graphs is made.

## 3. Exact Wasserstein transport of order four

For idleness ρ∈[0,1] the measure at x has mass ρ at x and mass ε=(1-ρ)/k at each neighbor. Use four tagged blocks on the left: center {x}, then L_(d-1), L_d, L_(d+1); analogous right blocks {y},R_(d-1),R_d,R_(d+1). Drop empty blocks. The total masses on either side are

    w = (ρ, c_d ε, a_d ε, b_d ε).

Zero masses may be dropped as well. In a block with nonempty left and right sets, let K_ij be the minimum graph distance between the two sets. For the center-center entry K=d, and center-neighbor entries are the fixed radial distances. For neighbor-neighbor entries K_(s,t) is the smallest l with q[(d,s),(t,l)]>0. Every block relation at its minimum is biregular with positive degrees, including center blocks, where all possible pairs have the same distance.

**Exact formula.** W_1(μ_x^ρ,μ_y^ρ) is the minimum of sum K_ij F_ij over nonnegative real F with row/column sums w.

Proof: aggregate any coupling into F; each transported unit costs at least its block minimum. Conversely, for each block (i,j), split F_ij equally over the edges of its minimum-distance biregular relation, which has e_ij>0 edges. A vertex in left block i receives outgoing mass F_ij/|L_i| from that block because its degree is e_ij/|L_i|; the corresponding column mass is F_ij/|R_j|. Summing over blocks gives exactly the desired uniform atom masses. These block couplings combine to a coupling with cost precisely sum K_ij F_ij. This proves both inequalities. If ρ=0 or 1, use the same argument with zero block flows. Even if x,y are adjacent and the tagged measure supports overlap, summing tags to underlying vertices preserves each marginal and cost.

The constants K are independent of x,y at distance d, so the complete curvature-vs-idleness function is distance-dependent, even for a graph which is not distance-transitive. This is an exact reduction, not a numerical approximation. It is also valid for any pair satisfying cross-layer biregularity at every minimum distance.

## 4. Explicit high-idleness curvature and strong-tameness criterion

Write g=c_d, m=a_d, p=b_d. Let e,z,j be the 0/1 indicators that E,Z,J respectively have an edge. If z=0, let h indicate the existence of a mixed distance-d edge between middle and plus. The two mixed orientations are biregular and have the same existence indicator, by the uniform parameters after reversal of the centers. If h=1 then m,p>0.

By the signed-assignment transport reduction (see A5 and the elementary reconstruction in [A75 §4](partial-antipodal-folding-agent75.md)), the Lin–Lu–Yau curvature satisfies

    k d κ = 2(g-p)+M,

where M is the maximum weight of a partial matching of the two tagged neighbor sets, with positive weight 2 on Z, positive weight 1 on E,J and mixed edges (also on nonresidual plus-plus distance d+1), and zero or negative elsewhere. This follows directly by taking ρ>=1/2, routing unmatched rows to y and unmatched columns from x, remaining center mass x-to-y, and maximizing the signed savings d+s_u+s_w-dist(u,w), where s_u=dist(u,y)-d and s_w=dist(x,w)-d. No geodesic-neighbor edge has positive saving. The optimum over fractional matchings equals the integral optimum by bipartite matching integrality.

If z=1 then M=2p+e m: take full Z and, if present, E matchings. A dual bound assigns price 1 to both plus layers and to one middle layer if e=1; this covers all positive weights.

If z=0 and h=0 then M=e m+j p. If z=0 and h=1 the exact alternatives are:

    e=j=1: M=m+p;
    e=1,j=0: M=min(m+p,2m);
    e=0,j=1: M=min(m+p,2p);
    e=j=0: M=2 min(m,p).

For the first case take the two full matchings. For the second, the stated upper bound follows from total rows and from the fact that every positive edge meets a middle vertex. If p>=m, use the two mixed blocks, assigning total mass m in each by equal splitting over all edges. This saturates middles and uses at most unit capacity at plus vertices. If p<m, split mass p in each mixed block and add (1-p/m) times a full E matching. This saturates every vertex, and gives m+p. The third is symmetric. The last uses only the mixed blocks and saturates the smaller side of each, using their biregularity. All constructions are feasible fractional matchings; integrality gives the exact stated matching numbers. The case m=0 or p=0 is included in h=0.

For strong tameness (source Definition 5.3) one requires minimum vertex covers of E and J which together also cover the mixed middle/residual-plus distance-d edges. If z=1 there are no residual plus vertices, hence the condition is automatic. If z=0, h=0 it is automatic. If z=0,h=1,e=j=1, take the entire left middle and left plus layers, minimum covers of their respective regular witness graphs. If z=0,h=1 and e=0, no middle vertex belongs to a minimum cover of E; mixed biregularity forces **every** plus vertex on both sides into the cover of J. Since p>0, its minimum cover has size at most p<2p, impossible. If j=0 the same argument forces all 2m middle vertices into a cover of E. This establishes the exact criterion: strong iff z=1 OR h=0 OR (e=j=1), with h understood only when z=0. In particular ordinary tameness is not conflated with strong tameness.

## 5. Even antipodal quotient is 1-homogeneous

Suppose G is antipodal DR with D=2f>=4, fiber size r>=2, and is 1-homogeneous. Let Q be its quotient. Standard antipodal metric facts (proved in [A75 §2](partial-antipodal-folding-agent75.md)): projection of each neighborhood is a bijection, Q is DR of diameter f, and

    dist_Q([x],[w]) = F(dist_G(x,w)), F(i)=min(i,2f-i).

For two distinct fibers of quotient distance a<f, from any vertex in the first fiber exactly one vertex in the second is at distance a and all others at 2f-a. If the quotient distance is f, all representatives have distance f.

Fix an oriented edge X,U of Q, and an adjacent lift x,u of that edge. For a vertex W in Q in cell (a,b) around X,U, find a lift w with dist_G(x,w)=a and dist_G(u,w)=b:

* If a<b, the edge forces b=a+1. Choose a close lift to x. Then dist_G(u,w)<=a+1=b, whereas quotient distance is b, hence equality.
* If b<a, choose a close lift to u and use the reversed argument.
* If a=b=f, every representative works.
* If a=b<f, choose a close lift to x. The distance to u is either b or 2f-b; but 2f-b>=f+1>a+1 when a=b<f, hence it must be b.

These cases also handle W=X or U. For each quotient neighbor V of W, exactly one lift v lies in N(w). Its quotient cell is (F(dist_G(x,v)), F(dist_G(u,v))). Consequently the number of Q-neighbors of W in any cell (c,d') is

    sum_{i,j: F(i)=c, F(j)=d'} q[(a,b),(i,j)].

This depends only on the four cell indices, not W or the lifted edge. Therefore Q is uniformly 1-homogeneous. The preceding theorem applies to Q at every distance, with its own cell constants. **This supplies geometric even-terminal union-Hall for every even antipodal 1-homogeneous DR graph**, not merely graphs with full old middle support. For odd diameter the low-low lift argument can fail in the simultaneous terminal cell; no odd homogeneity assertion is made (ordinary odd folding is already proved by A75).

For diameter-four covers the quotient has diameter two. In any diameter-two 1-homogeneous DR graph strong tameness follows as well: at nonadjacent pairs there is no plus layer; at edges E is the identity matching on common neighbors, and if Z is empty then J is complete on the full plus layers (all distinct cross pairs are nonadjacent and distance two). The criterion in §4 applies. Thus every antipodal tight D=4 graph has a strongly tame quotient, including non-DT examples. Its base graph is tame by §2.

## 6. Finite sporadic cross-checks

Independently of homogeneity, [check_sporadic_diameter4_16.py](../sims/check_sporadic_diameter4_16.py), blob 1ee3531ee3056453119e3527246797005c8f9e3f at commit f897cbf3ee4a9053352cc97875834a4398b46f83, constructs the Livingstone graph (266 vertices) from the exact J1 ordered-pair orbit of valency 11 and the Patterson graph (22880 vertices) from the Suzuki action on its 1782-point rank-three graph. Patterson vertices are the orbit of the 162 fixed points of a 3A element (fifth power of ATLAS 15C); disjointness is adjacency. The script constructs all rows of adjacency by transporting the first row under the two generators, checks actual root BFS and the complete intersection array, and checks the distance table by intersection cardinality 162,0,18,12,42. Both use the published orbit-rank/graph identifications (ATLAS and Brouwer tables). Each distance representative has all three literal trimmed witness matchings. Livingstone additionally computes the full ordered-pair orbit census. All three dispatched cases (selftest, Livingstone, Patterson) passed the pinned [CI replay 48422656634](https://github.com/FlareZ123/sniper/actions/runs/48422656634). They are tameness certificates, not claims of strong tameness unless separately proved. See [Livingstone](https://brauer.maths.qmul.ac.uk/Atlas/v3/permrep/J1G1-p266B0), [Suzuki action](https://brauer.maths.qmul.ac.uk/Atlas/v3/permrep/SuzG1-p1782B0), [Patterson construction](https://jaanos.github.io/tables/graphs/Suzuki.html).

The edge-homogeneity argument, exact transportation reduction and even folding are independent analytic results. They materially advance the open Q9.2 and issue #4266, but do not show every DT graph is 1-homogeneous or solve the full question. No new verified original count.
