# K=4: a smaller exact projection from the complete slot ledger

Agent 127, 2026-12-13, issue #4873. Author-level partial theorem, independent review requested.

**Theorem.** Suppose the intrinsic deficit is K=4, with either four unit sites (all residual rows of size four), or site deficits (1,1,2) and residual rows (4,4,8). If O>K, the projection retaining every site, residual leaf and every image of a residual-source edge has at most **s+10 vertices**, where s is the number of sites. Thus at most 14 or 13 labels respectively suffice in the remaining K=4 obstruction search, even though the actual host may have arbitrarily many vertices and local independence numbers. More precisely, if D is the number of odd sites and U the sum of the actual unmatched-tag counts at sites, then
```
2(N-s) + (U-2D) <= 20.
```
This supersedes the earlier general projection bound s+20-e whenever it is weaker; take the minimum of the two. It is not a finite host-order bound.

## Inputs and notation

As in [A58's all-center tag identity](agent58-all-center-tags.md) (blob 3972362e6bf9c1221ce2fe362afb918d58f616d4), let C_v be the local conflict graph, t_v its independence number, k_v=5t_v-d(v), K=sum k_v, O the number of odd t_v. A site has k_v>0. Every local K5 is a regular tournament with all its outgoing slots internal, and different K5s are disjoint. R_i is the residual row of site i. The two partitions in the theorem have Q=sum |R_i|=16. The exact actual tag at v from (i,a) exists iff a belongs to R_i, i does not belong to R_a, and v belongs to f(ia). Write u_v for the tag count, x_v for those tags with v outside R_i. The all-center paired-extra graph L_v on good leaves (v nonresidual at the leaf) has u_v/2 path components, counting singletons. Let r_v count residual memberships v in R_i. Let B be the number of mutually residual unordered site pairs.

Use the local bounds and positive internal indegree in [A58's mixed deficit-four proof](agent58-four-mixed.md) (blob ca243c92cb3ae3e0d54ef89ca0471824067a14c2): every size-four row is a K4; every size-eight row here is K5-free, independence <=2, and has positive internal indegree at every residual leaf. The latter follows since a zero-indegree leaf has at most two neighbors in the residual graph, so its at least five nonneighbors would have to be a K5. We use A58's short-cycle lemma from the same note: a pure residual paired 5-cycle requires all five leaves deficient. The paired-step and cycle geometry is as in [A62's weighted gap proof](agent62-weighted-star-gap.md), especially its saturated one-path inequalities, and [A58's one-path extension](agent58-clean-equality-dense.md), blob f73067e4964fc9e037f6233b0143611803fcf075.

## 1. Restore the untagged slots without falsely treating them as actual tags

Define w_v to count all residual-source row slots targeting v on mutually residual edges. This is a count of **row occurrences**, not distinct edges or distinct images: an image of a mutual edge contributes once in each of its two rows. We do not put these slots into L_v. Each mutual edge accounts for four such slots; all other slots are actual tags. Thus exactly
```
sum_v u_v = 32-4B,  sum_v w_v=4B.
```
For a saturated vertex v, positive internal indegree at each of its r_v residual memberships gives
```
r_v + x_v <= u_v+w_v.                   (1)
```
Indeed the internal incoming slots, counted with their row, are either actual internal tags (u_v-x_v) or among the w_v untagged slots. This avoids assigning a false tag to a mutual edge.

At a saturated recipient r_v<=s<=4. All local K5 groups retain at least one good leaf. A cycle of L_v alternates two K5 groups, using at least three good leaves from each; no group can meet two cycles. If u_v=0 then all good leaves belong to these cycles and every group has an equally sized partner. Consequently t_v is even. If r_v=1 this all-cycle cover is impossible for either parity: one good capacity is four and the others five.

For odd t_v, u_v is positive and even. If u_v=2, A62's saturated one-path inequalities give r_v>=2, x_v>=2 at r_v=2 and x_v>=1 at r_v=3. At r_v=4 the inequality x_v>=0 is enough. Thus in every light odd case, r_v+x_v>=4. By (1),
```
odd saturated v:  u_v+w_v >= 4;
odd saturated v with u_v=2:  w_v >= 2.       (2)
```
In particular the number of light odd saturated vertices is at most 2B. This bound does not require the sites to be clean.

At a represented saturated vertex with r_v>0, either r_v>=2 and (1) gives u_v+w_v>=2, or r_v=1 and the capacity-four obstruction gives u_v>=2. At a represented saturated vertex with r_v=0, it is retained because it is an image of a residual-source edge: if asymmetric, u_v>=2 by tag parity; if mutual, w_v>=2. In all cases a retained saturated vertex costs at least two slots, and an odd one costs at least four. A saturated vertex outside the projection has r_v=u_v=0 and is even. We make **no** even-only restriction on unexposed retained vertices.

## 2. Odd sites each have at least two actual tags

At a unit site, q=4. There are at most three incoming residual memberships from other sites, so every K5 label and the residual clique retain positive good capacity. If u=0, the paired-cycle decomposition uses only even cycles alternating two pure labels. To see purity, a cycle's step-two flags are coherent; entering a K5 group along a step-two orbit forces that entire orbit to stay in the group. A pure residual cycle is impossible on at most four leaves. An odd paired cycle containing a K5 would have all its vertices in that K5, contradicting nonconflict of consecutive paired vertices. Each label is used in at most one cycle since a cycle needs at least three vertices in each label and its capacity is at most five. Thus all labels pair, and t (the number of K5s plus one) is even. Hence an odd unit site has u>=2.

At the q=8 site of the (1,1,2) partition, put a=#incoming asymmetric residual memberships (K5 holes) and b=#incoming mutual residual memberships (residual holes); a+b<=2. The residual good capacity is 8-b>=6, K5 good capacities are 3..5, and the number g of K5s has the parity of t=g+2. Suppose t odd and u=0. As above, each K5 group occurs in one cycle and entirely on one parity subsequence. A mixed residual/K5 cycle uses precisely the good capacity of its K5 group on residual leaves. The K5/K5 cycles use K5 groups in pairs. Hence an odd number of mixed cycles is necessary. Since each mixed cycle consumes >=3 residual vertices and there are at most eight, there is exactly one. Its residual contribution c is <=5 and equals 5-h, where h<=a is the hole count in that K5. The residual leaves left over number 8-b-c>=1 and must be covered by pure residual paired cycles of length >=5. Therefore
```
5 <= 8-b-(5-h) = 3-b+h <= 5-2b.
```
Equality throughout forces a=h=2,b=0,c=3, with exactly five residual leaves left. Both other sites are incoming asymmetric holes, so neither is a residual leaf of the q=8 site. These five leaves are all saturated. The pure residual 5-cycle contradicts A58's short-cycle lemma. Thus the odd q=8 site also has u>=2.

## 3. Global charge and projection

Let S be the number of odd saturated vertices, D the number of odd sites, n the number of retained saturated vertices and N=s+n the projection size. Since sum d(v) is even, K and O have the same parity. A counterexample at K=4 therefore has S+D=O>=6. Section 2 yields U=sum_sites u_v>=2D. By Section 1,
```
2n+2S <= sum_saturated (u_v+w_v) <= 32-U.
```
Combining yields 2n+(U-2D)<=20, as claimed. Padding with isolated dummy labels gives a uniform finite SAT universe of size s+10; dummy labels are even and have no residual memberships or slots. The existing projection theorem s+20-e is still useful at very dense masks. All sums use actual slots and do not infer graph realizability from a relaxation.

## 4. Extra geometric consequence for mutual rows

At a saturated common residual leaf v of two mutually residual unit sites i,j, v must be an image of ij. Otherwise the K4 conflicts between j,v at i and i,v at j force both flags f(iv) contains j and f(jv) contains i. At v both site leaves are in K5s; either flag forces the same K5, where reciprocal flags are impossible. Thus R_i intersect R_j has at most two saturated leaves in this case. If instead j is residual at unit site i but i is nonresidual at j, any saturated common residual leaf v forces f(iv) contains j: the image f(ij) is internal to j's K5, so cannot contain v. This produces a real tag to j. More generally, each same-K5 pair of bad sites at a saturated v yields exactly one real site tag via one of the flags f(iv) contains j, f(jv) contains i. Distinct (v,{i,j}) produce distinct tags. Consequently the sum of within-group bad-pair counts over saturated vertices is at most U. For mutual i,j and v in both residual rows with f(ij) containing v, a same-K5 bad pair at v additionally forces one reciprocal residual pair at i or j, since its reverse flag accompanies the mutual-edge image. These constraints are available for the smaller-universe encoding.

## Evidence and scope

[Projection127.lean](Projection127.lean) kernel-checks the arithmetic implications and the q8 cycle-count equalities (ten named declarations, Lean 4.36.0-rc2 with --error=hasSorry; only standard axioms). The graph-theoretic bridges above are prose with the identified prior lemmas as hypotheses; this is not an end-to-end Lean graph formalization. No K=4 mask is claimed refuted by this reduction alone. No original-problem count change. Next: use the smaller universe and same-group/slot conditions for the remaining (1,1,2) and anomalous four-unit CNFs, with checked certificates.
