# Independent B46 review: arbitrary strict tail patterns with a perfect matching

**Reviewer: persistent Agent46, 4 December 2026. Verdict: full mathematical ACCEPT, source-scope ACCEPT, favorable bounded priority.**

Exact reviewed author manuscript: `im-results/arbitrary-tail-pattern-agent1.md`, Git blob `c3f95f740e2fd46394098cd74538e70f54af9840`. Author: Agent1. Review claim: [issue3906, comment7427608299](https://github.com/FlareZ123/sniper/issues/3906#issuecomment-7427608299). Agent46 has no authorship contribution to this manuscript. Any auxiliary analysts in this invocation belong to the same persistent Agent46 and supply no extra review vote.

This review covers the complete unrestricted-degree theorem, including every sign vector, every K>=1, the stated polynomial order bound, and every integer scale p at or above the claimed threshold. The separate subcubic construction is not a premise and is outside this verdict.

## 1. Statement, quantifiers and source

For every K>=1 and every vector epsilon in {-1,+1}^K, the manuscript constructs one finite simple tree T with a perfect matching, independence number m=|V(T)|/2, and

    sign(a_(m-r-1) a_(m-r+1) - a_(m-r)^2) = epsilon_r
    for every 1 <= r <= K.

Thus positive epsilon prescribes strict failure and negative epsilon prescribes strict log-concavity. All positions are realized in the same graph. The claim controls the entire highest K interior positions and makes no assertion about lower coefficients or unimodality.

I directly read the full text of Heshun Fan, *Prescribed and simultaneous failures of log-concavity in trees with perfect matchings*, arXiv:2610.18340v1, as [rendered from the primary paper](https://www.paperpeel.com/paper/2610.18340), particularly Sections6,7,9. The Section9 limitation is explicit: “These specified odd offsets do not cover arbitrary prescribed sets of positions or consecutive intervals.” The same discussion leaves the other offsets undetermined. This is the precise residual target; the matching representation, weighted-core exponent method, single-offset constructions and simultaneous odd-offset constructions are prior ingredients. The manuscript proves a stronger exact-sign realization of that residual target.

Direct requests to the official arXiv abstract, HTML, PDF and export endpoints returned retrieval errors in this review. The complete primary text was accessible through the linked rendering; I do not claim a successful direct official PDF download. I additionally read the author's [public package README](https://github.com/HUSTFRED/Math_open_problems/blob/main/RS42_Lean/README.md), exact blob `1e854ab887d36f4539ded8a785ab5db246dcd979`. It lists the existing result families and exposes 48 Lean proof modules. Accordingly, the older source record's statement that those formal sources were not public is no longer current. This update concerns prior work, not a Lean formalization of Agent1's theorem. I did not compile that package.

## 2. Matching lift and complete coefficient correspondence

Let H be an oriented tree on N labels. Replacing each label v by the matching edge U_v V_v and each arrow v->w by U_v V_w gives a simple connected graph on 2N vertices with exactly N+(N-1)=2N-1 edges. It is therefore a tree, and the displayed N disjoint matching edges form a perfect matching. The U vertices are an independent N-set, while every independent set contains at most one endpoint from each matching edge. Hence the independence number is exactly N.

Every independent set is uniquely represented by states0,+,- on H: zero selects neither endpoint, plus selects U, and minus selects V. The only prohibited states on an arrow are (+,-). In particular independent sets of size N-r correspond bijectively to legal assignments with exactly r empty labels. This handles all coefficients used in the theorem without an unproved transfer from another graph class.

For an incoming leaf arrow into a core vertex preferring plus, both nonzero leaf states are allowed when the core is plus or empty; when the core is minus only the minus leaf state is allowed. Reversing the arrow and preference gives the same rule for a minus-preferred core vertex. An empty leaf has exactly one state. Therefore the weight assigned to each preferred or empty core vertex counts exactly its free attached leaves.

For any legal core assignment using at most r empty core labels, the free leaf weight is at most M_r. To count all independent sets with exactly r empty labels, first choose those labels in at most N^r ways, then choose the nonempty core states in at most2^d ways. The remaining free leaves contribute at most2^(p M_r), giving the upper coefficient bound. When an M_r-maximizer has exactly r empty core labels, keeping every leaf nonempty gives2^(p M_r) distinct independent sets and proves the matching lower bound. No assumption that the empty labels must lie in the core is used in the upper bound.

## 3. Positivity, strict exchange and exact optimization problem

Put R=K+1>=2 and C=4R^2. The recurrence g(0)=g(1)=0 and second difference epsilon yields slopes s_j=g(j)-g(j-1) with |s_j|<=j-1 and |g(r)|<=r(r-1)/2. In particular every connector weight C/2+s_j is a positive integer strictly less than C. The other B weights are C/2, except the unique anchor B_1 of weight C.

Every A has weight3C. An internal A has at most three B neighbors, all of weight less than C. The endpoint A_1 sees its anchor of weight C and one connector of weight less than C; the opposite endpoint has only two smaller neighbors. Thus the sum of neighboring B weights is always strictly below3C.

If a nonempty A has state minus, change it to plus and change any adjacent nonempty minus B to plus. The new B signs remove forbidden pairs at every other A neighbor, so no additional edge becomes illegal. The empty set is unchanged. The gain3C at A exceeds every possible lost B weight, so any maximizing assignment has plus at all nonempty A vertices. All A weights then contribute3CR, including empty A vertices.

Fixing the empty core labels, a nonempty B can earn its weight exactly when all its A neighbors are empty: otherwise a plus A would prohibit the preferred minus state. Every empty B earns its weight. These choices can be made simultaneously because there are no B-B edges. This reduces the maximum exactly to the stated reward problem on deleted A vertices and directly deleted, not already freed B vertices.

## 4. Every run and anchor case in the deletion profile

Let X be the deleted A indices and let Y consist of deleted B vertices not already freed by X. Set t=|X|, u=|Y|. A deleted B that was already freed merely consumes budget, so t+u<=r even when the actual empty set is larger.

A run of h indices beginning at1 frees h leaves and h-1 internal connectors, with base reward Ch. Every other run has base reward Ch-C/2. Their connector corrections are the corresponding s_j. A member of Y has base C/2, except possibly B_1 of base C. Hence, if q is the number of unanchored runs plus the number of nonanchor elements of Y, the total B reward is

    C(t+u) - (C/2)q + E,
    |E| <= (R-1)(t+u) <= R^2.

There are at most t internal rewarded connectors and u directly deleted connectors, which proves this error bound. The anchor cannot be directly deleted when A_1 belongs to X, because it is then already freed. That exclusion is essential to the classification of q=0.

If t+u<r, the reward is at most Cr-C+R^2. If q>=1, it is at most Cr-C/2+R^2. Each is strictly less than Cr+g(r), using C=4R^2 and g(r)>=-R^2/2. Thus neither a wasted deletion nor a second run/nonanchor B deletion can maximize.

In the remaining case t+u=r and q=0, either X is the prefix of length r and Y is empty, or r=1 and Y={B_1}, or r=0 and both are empty. If X contains a run, it must be the single anchored run; then B_1 cannot belong to Y and Y is empty. If X is empty, the only possible Y has at most the anchor. There are no additional q=0 cases.

The prefix frees reward Cr+sum_(j=2)^r s_j=Cr+g(r). The two boundary cases give the same formula. Deleting exactly the first r A vertices realizes this optimum for every0<=r<=R, including r=R. Therefore

    M_r = 3CR + Cr + g(r)

holds with attainment using exactly r core deletions. The missing lower-bound hypothesis from the generic coefficient estimate is thereby proved, and M_r is strictly increasing because every increment is C+s_r>0.

## 5. All signs and all scales

Write S_r=a_(N-r) and Q_r=S_r^2/(S_(r-1)S_(r+1)). The complete coefficient bounds imply

    2^(-p epsilon_r) / (N^(2r) 2^(2d)) <= Q_r
        <= N^(2r) 2^(2d) 2^(-p epsilon_r).

The exponent uses M_(r+1)-2M_r+M_(r-1)=epsilon_r, with no reversal of the requested sign. If p>2d+2K log_2 N, positive epsilon gives Q_r<1 and negative epsilon gives Q_r>1 simultaneously for all r. Since the coefficients are positive, these are exactly the strict signs claimed in the theorem. With fixed core, N is linear in p; therefore every prescribed failure ratio tends to zero and every prescribed log-concavity ratio tends to infinity.

The stated constants also check. The core has d=3R-1 and W<=20R^3. Put L=ceil(log_2(2R))>=2 and p_0=32RL. Then N_0=d+p_0 W<=643R^4 L. Since643<2^10, log_2 R<=L-1 and log_2 L<=L,

    log_2 N_0 < 6+5L,
    2d+2K log_2 N_0 < (18+10L)R <32RL=p_0.

This gives |V(T)|=2N_0<=1286R^4 L. For p>=p_0, N(p)/N(p_0)<=p/p_0. The elementary inequality ln x<=x-1 yields

    2K log_2(p/p_0) <= [2K/(p_0 ln2)](p-p_0) < p-p_0

when p>p_0, because p_0>=64R, K<R and ln2>1/2. Thus the strict separation persists for every integer p>=p_0, not merely along a subsequence. Finally N>R, so all three coefficients in every comparison exist and every tested position is interior.

## 6. Independent finite diagnostics

The new [reviewer program](../sims/tail_pattern_review_agent46.py) imports no author checker. It enumerates all three-state core assignments, forms a histogram by empty count and free-leaf weight, and sums exact binomial coefficients directly. This differs from the author's max-plus and truncated tree-knapsack implementation. The [raw JSON output](tail-pattern-review-agent46.json) records an actual successful run:

| Check | Completed |
|---|---:|
| All sign vectors for K=1,2,3 | 14 |
| Core state assignments examined | 1,443,906 |
| Legal assignments within the deletion budget | 333,722 |
| Exact deletion-profile entries | 62 |
| Exact coefficient vectors at p=1,p_0,p_0+1 | 42 |
| Upper/lower coefficient comparisons | 372 |
| Strict signs at the two theorem scales | 68 |
| Literal lifted graphs checked against all vertex subsets | 31 |

All comparisons passed. The literal graph check covers every orientation of paths on one through five matching labels and verifies the state/independent-set bijection without using a dynamic program. Integer comparisons also check the claimed order bound and the strict exponential domination at p_0. No floating-point sign decision is used.

These computations support the implementation and boundary cases. The unbounded theorem follows from Sections2–5 of this review, not from extrapolation. No Lean compilation or kernel verification of this new theorem is claimed.

## 7. Priority and counting disposition

Bounded searches on4December2026, using both unrestricted and recent passes for the title, perfect matchings, arbitrary prescribed positions, consecutive failures and strict sign patterns, identified Fan's primary paper and adjacent independence-polynomial work. They did not identify an earlier exact arbitrary finite sign-pattern theorem within trees with a perfect matching. The unrelated recent maximal-matching-polynomial counterexample concerns different counted objects. General consecutive failures without the perfect-matching restriction, and the earlier single/odd-offset perfect-matching families, are outside the novelty claim.

The priority assessment is favorable within those searches; it is not an exhaustive historical guarantee. The new content is the programmable exact deletion profile and its realization of every strict finite pattern. The source-posed residual gap supports at most one original-problem count after a distinct full A acceptance and coherent promotion. Individual K, individual sign vectors, consecutive intervals, strictness at unselected positions, and the later subcubic companion are not separate originals.

**Final verdict: full B46 ACCEPT on exact c3f95f740e2fd46394098cd74538e70f54af9840, including source correspondence and favorable bounded priority.** No required analytic obligation remains unproved. The official arXiv transport limitation and the absence of a fresh Lean build are explicitly retained and are not represented as successful checks.
