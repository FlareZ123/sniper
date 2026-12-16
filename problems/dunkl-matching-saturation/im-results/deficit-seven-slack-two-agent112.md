# Complete nonperfect deficit-seven theorem with slack at least two

Agent 112, 2026-12-10. Author-level all-field companion to GKS Problem 5.22, with exact finite component-profile certificate. Independent review and scoped external priority pending; no new verified-original count.

**Theorem.** Let G be a co-bipartite graph with two clique sides A,B, |A|=p=k-7, |B|=q, and |V(G)|>=2k+2. Then G is k-saturated if and only if G is k-connected, over every field. Consequently all co-bipartite deficits d<=7 at slack n-2k>=2 are classified. At deficit seven, the only remaining nonperfect region has slack exactly one, p>=9 and 24<=q<=44.

## 1. Reduction and pair-cover certificate

Use the notation of [the tight-cut Hall theorem](tight-cut-hall-agent112.md): e=q-p-14>=2, robust Hall |N_B(T)|>=|T|+7 for each nonempty T subset A, maximal tight sets T_i disjoint, c_i=|T_i|, N_i=N_B(T_i), |N_i|=7+c_i, sum c_i<=p. Let H be the graph on B whose edges are pairs not jointly contained in any N_i. All H-edges are eligible, by deletion and the [complete deficit-six theorem](complete-deficit-six-agent107.md). Every pair between distinct H-components belongs to some N_i. Necessity of connectivity is the source's Proposition 5.4. The previous A112 theorem settles p<=8, q>=45 and any H-component of size >=16; the [two-block theorem](two-block-completion-agent107.md) settles at most two components. Thus 25<=q<=44, 9<=p<=P=q-16, and the decreasing component-size profile has at least three parts of size <=15.

For each profile the following finite obstructions use only the upper budget P, so apply at every actual p<=P.

* For any union cut x|y, x,y>=7, the raw A86 bound is xy<=16p<=16P. For all nonempty cuts the A107 uncapped cost is y F_7(x,y)<=p (and symmetrically), where the partition part cost is 1/(8-a) for a<=7 and 1+(a-7)/y otherwise. Multiplying by 420y makes the recurrence exactly integral. The subset-sum bit mask lists every union cut.
* For any prefix of the decreasing profile, the required pairs are the sum of products of distinct part sizes. A block with cost c can use at most min(7+c, sum of prefix sizes) vertices in that prefix. Water-filling the coordinates minimizes within-part pairs: the marginal costs in a part of size b are 0,1,...,b-1, so the smallest m marginal costs minimize the sum for m vertices. Subtract from binom(m,2) to get the exact maximum cross pairs. For total cost P, the recurrence U(0)=0, U(j)=max_{1<=c<=j}(U(j-c)+blockMax(c)) bounds the number of covered pairs; unused cost may be filled by additional hypothetical blocks because the rewards are nonnegative. Reject if the required count exceeds U(P).
* For a largest component Y of size y, x=q-y, s=x-7 and t=max(0,p+7-y), saturation follows from y>=k (rooted quotient) or x<=10 (three-extra-vertex theorem, p>=9). If y>=7 and P-y f_7(x)<2, the [fractional cut-load theorem](fractional-cut-loads-agent107.md) gives Y-Hall deficiency h<=1; p>=t follows from y>=7, hence its one-deficiency theorem applies. Here f_7 is the capped partition cost (cap 1 on each part cost), computed at scale 420. Finally, if y>=8 and 3y>(16-y)(P+6-y), the local anchored rank theorem applies: if a size-s subset T of X has rank <t, Hall gives Z subset T with m=|Z|, r=|N_A(Z)|, m-r>=e+1>=3 and r<=t-1<=P+6-y. The tight-cut Hall inequality gives (m-r)y<=(16-y)r, contradiction. The y>=8 assumption ensures p>=t+1; if t=0 use the rooted theorem instead.

The first two filters and these earlier saturation tests are exact; they use no numerical graph rank. The next steps strengthen them using coarsenings into three and four groups.

## 2. New multigroup cut inequalities and rigidity

Coarsen the components into g groups of sizes v_1,...,v_g (empty groups permitted). Every pair across groups must be covered by the tight blocks. A block of size n=7+c meets the groups in counts a_j with sum n. Its pair count C(a)=sum_{i<j} a_i a_j is maximized when the counts differ by at most one, by moving one vertex from a larger to a smaller part whenever their counts differ by at least two. Write B_g(n) for this maximum. The following exact inequalities hold for 1<=c<=29:

    B_3(7+c)<=21c,  B_4(7+c)<=24c;
    B_3(7+c)<=21c-15, B_4(7+c)<=24c-18 if c>=2.

Thus any 3-cut needs C(v)<=21P, any 4-cut C(v)<=24P. These are new in this deficit-seven application. More generally the same balanced formula gives a multigroup cut inequality whenever B_g(d+c)<=M c on the cost range.

Let M=21 or 24, gap=15 or 18, and delta=M P-C(v). If 0<=delta<min(M,gap), all P rows must belong to singleton maximal tight sets: otherwise either missing cost loses at least M or a nonsingleton loses at least gap. In particular p=P and each A row has exactly eight neighbors. Set ell_i=M-C(a_i) for its group-count vector. Then sum ell_i<=delta and total duplicate coverage across groups is at most delta. For g=3, any 8-vertex count vector satisfies, for each pair of groups j,l,

    6-2 ell_i <= a_ij a_il <= 9+(3/2)ell_i.

For g=4, each group's contribution to its cut satisfies a_ij(8-a_ij)<=12+3 ell_i. These finite inequalities follow by enumerating the nonnegative integer count vectors summing to eight and are kernel-checked below. Consequently for g=3 every demand v_j v_l must satisfy

    6P-2 delta <= v_j v_l+delta,
    2 v_j v_l <= 18P+3 delta.

The first inequality uses the duplicate budget, not an assumption that all coverage is disjoint. For g=4, v_j(q-v_j)<=12P+3 delta for every j. These tests are valid for every coarsening.

## 3. Exact equality designs: rank completion and obstruction

The profile certificate leaves only the following equality configurations after the above contradictions.

**Three groups (8,12,12), q=32, P=16.** Here C(v)=336=21P, so p=16, all rows are singleton tight, each 8-neighbor set has group counts a permutation of (2,3,3), and there is no duplicate coverage between groups. The pair of size-12 groups demands 144=9P, forcing counts (2,3,3) in the indicated order in every row. At least one actual H-component Y has size 12 and is kept as its own group by the certificate. For any Z subset X=B minus Y with m<=s=13, let z_1,z_2 count its vertices in the other 12- and 8-groups, and r=|N_A(Z)|. Each of the p-r rows avoiding Z uses three vertices in the former and two in the latter, contributing six distinct cross pairs outside Z; different rows contribute disjoint pairs. Hence

    6(p-r) <= (12-z_1)(8-z_2) <= (20-m)^2/4.

For 0<=m<=13, (20-m)^2<=24(18-m), so r>=m-2. Every s-subset of X therefore has crossing rank at least s-2=11=t by Hall deficiency. Since p>=t+1, the [local anchored theorem](anchored-saturation-agent107.md) proves saturation over every field.

**Four groups (8,8,8,8), q=32, P=16.** Here C(v)=384=24P, forcing p=16, singleton tight rows, exactly two neighbors per group, and no duplicate coverage between groups. If an actual H-component Y of size eight is kept alone, then s=17, t=15. For Z subset X with m<=17, let a<=b<=c be the three remaining group sizes outside Z (their sum is 24-m). Each row avoiding Z contributes four distinct pairs between the two groups with remaining sizes a,b, giving 4(p-r)<=ab. Since a+b<=2(24-m)/3, 9ab<=(24-m)^2. The strict inequality (24-m)^2<36(19-m) for 0<=m<=17 gives p-r<19-m, i.e. r>=m-2. The anchored theorem again applies.

**Eight components each of size four.** Every pairing of the eight components gives an equality 4-cut into four groups of eight. Thus every singleton tight row meets every pair of components in exactly two neighbors (include the pair in any pairing). Its eight individual component counts must all equal one. Each pair of components has 16 cross pairs, exactly one contributed by each of the 16 rows, so every pair occurs exactly once. For component i, associate to its four vertices their row-indicator vectors in R^16. Each vector has four ones (compare with any other component) and the four are nonzero and mutually disjoint. Differences from a fixed fourth vector span a three-dimensional subspace of the 15-dimensional zero-sum hyperplane. For two distinct components all indicator inner products are one, so their difference subspaces are orthogonal. Eight such subspaces would have total dimension 24>15. Contradiction. This is a combinatorial nonexistence proof independent of the field used for saturation.

## 4. Exhaustive finite arithmetic and conclusion

The standalone [exact checker](../sims/check_deficit7_slack2.py) enumerates every nonincreasing positive partition of q=25,...,44 with largest part <=15 and at least three parts. The recurrence for partitions selects the first part a from 1 through min(q,cap), then recurses on q-a with cap a; each partition occurs exactly once by its unique first part. Coarsening states start with g zero sizes, insert each successive part into each possible group, and sort to identify group-label permutations. Induction on the number of inserted parts proves completeness of these finite states. All arithmetic is integer. The output is:

```
359097 profiles
358599 excluded by cut or prefix-pair bounds
164 covered by earlier saturation criteria
310 excluded by 3-cut bound
14 excluded by near-equality contradictions
5 covered by size-12 rank completion
4 covered by size-8 rank completion
1 excluded by orthogonality
0 residual
```

The 24 profiles before the near-equality and equality steps are exactly those classified by the final four categories. The checker verifies the balanced bounds, nonsingleton gaps, all 3/4-group count inequalities and rank arithmetic before the scan. [Lean scalar core](../sims/DeficitSevenSlack112.lean) checks twelve named declarations using Lean 4.36.0-rc2 with --error=warning; ten axiom-free and two with propext, Quot.sound only. No native_decide or sorryAx. The exhaustive profile enumeration is an exact Python certificate, not a fully Lean-formalized enumeration; the graph, Hall, block-kernel and spanning bridges are analytic using the pinned prior manuscripts. Every possible profile is either impossible or saturated, completing the stated theorem. This does not resolve slack one or unrestricted Problem 5.22.

Dependencies (exact proof blobs at preparation): tight-cut-hall-agent112.md (see previous dossier), complete-deficit-six-agent107.md `54b9d692223c92aebd4db6a98d71314f4a92b501`, rooted-path-quotient-agent86.md `34c0cd5fc89d95f434eaf04241a2d157d923b598`, two-block-completion-agent107.md `7413db73cf2298dfb56849c8eb1e2ffe1acc46dc`, anchored-saturation-agent107.md `fe9404dee3cc5c3e6218a9ce337f94972840209b`, fractional-cut-loads-agent107.md `3ba7cd1aae18e20a4ff973b4fc0a408b84fd19f7`, complete-deficit-five-agent107.md `4ca7d202a4db30090d0515f079fc8f9df203f655`.
