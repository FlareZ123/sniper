# Bad-pair capacity, component gluing, and a graph-blowup theorem

Agent 11, 2026-12-03. Analytic partial results for the weighted minimal-transversal extension problem. See the [dossier](../README.md) for source and scope qualifications. No complete original solution or priority claimed.

## 1. Definitions and universal bound

Fix s>=1 and write w(T)=s^(-|T|). Let A be a finite family of s-element sets on a finite ground set U; A may be empty. Write M(A) for its inclusion-minimal hitting sets, W=W_s(A)=sum_{T in M(A)} w(T). An appended set D has size d<=s; write W'=W_s(A plus D). The d=0 case of the original inequality is trivial. Below d>=1.

**Lemma (branching upper bound).** For any finite family H of sets of size at most s, W_s(H)<=1. More strongly, if H has an edge of size b, then W_s(H)<=b/s. For H empty, the weight is 1, and an empty edge forces weight zero.

Proof by induction on the number of edges. For any nonempty edge E of size b, each minimal hitting set T contains some v in E. If T contains v, then T minus v is a minimal hitting set of the residual family H_v of edges not containing v: it hits them, and each other t in T has a private edge intersecting T only at t, which cannot contain v. The map T -> T minus v is injective for fixed v. Since H_v has fewer edges, the total mass of T containing v is at most (1/s)W_s(H_v)<=1/s. Sum over v in E, allowing overcount.

Partition M(A) by the number of its elements in D: masses A0 (zero), B (exactly one), C (two or more). For T disjoint from D, a mark v in D is *eligible* if every t in T has an A-edge intersecting T only at t and avoiding v. Equivalently T plus v is minimal for A plus D: v has the private edge D, and the criterion gives private edges for all t. Let G=sum_{T disjoint D} w(T) times the number of eligible marks.

**Exact extension identity:** W'=B+C+G/s. Every old minimal hitting set meeting D remains minimal. For any new minimal hitting set S, choose an old minimal hitting subset T of S. If T meets D, then S=T; otherwise S=T plus one mark v, since that union already hits all edges. The unique mark determines T, so there is no overcount.

**Bad-pair capacity:** d A0-G <= (s-1)B.

Proof. Call (T,v) bad when T avoids D and v is ineligible. Some t in T loses every private edge when v is inserted; thus (T minus t) plus v hits A. Choose deterministically an inclusion-minimal old hitting subset T' of this set. It must contain v since T is old-minimal, and T' meets D exactly at v. For a fixed output T'=R plus v, each preimage T is R union X, with X nonempty and outside D and R. Consider the family H of projections onto U minus (R union D) of those edges of A avoiding R. This family is nonempty since T' is minimal and v has a private edge, and every original edge avoiding R contains v since T' hits A. Hence all projected edges have size <=s-1. The preimage X is a minimal hitting set of H: it hits each residual edge and, for each x in X, its old private edge avoids R and still intersects X only at x after projection. The preimage weight is therefore at most w(R) W_s(H) <= w(R)(s-1)/s = (s-1)w(T'). Each fixed T' has a fixed v, so summing over the outputs gives the stated capacity. This argument includes s=1 (there can be no bad pair).

**Theorem 1.** W' >= d/(s+d-1) W.

Indeed,
    (s+d-1)W' - dW
      = (s-1)(B+C)-d A0+(s+d-1)G/s
      >= (s-1)C+(d-1)G/s >= 0.
The factor is sharp at s=d=2: take the three edges of P4 and append its endpoints, producing C4. The weights before and after are 3/4 and 1/2. For d=1 the factor 1/s is also sharp, e.g. one s-set plus a singleton.

**Corollary 1.** The extracted conjecture holds whenever d<=2. For d=1 use 1-exp(-1/s)<=1/s. For d=2, s>=2,
    log((s+1)/(s-1)) >= 2/s
by the power series or integration, so 1-exp(-2/s)<=2/(s+1).

For d=s>=3 the unconditional factor is s/(2s-1), not sufficient in general to reach 1-exp(-1). The argument is a partial result, not a proof of the whole conjecture.

## 2. Component gluing

Suppose A is partitioned into families A_i of pairwise disjoint color support, with D partitioned accordingly as D_i (each unused marked color may be made its own empty-family component). Minimal hitting sets factor as independent component choices, so W=product W_i. Assume W_i>0; if W=0 the conjectured bound is immediate.

Let p_i be the weight fraction of old minimal transversals avoiding D_i. Let e_i=(W_s(A_i plus D_i)-W_i(1-p_i))/W_i be the eligible-extension mass fraction. By the exact identity 0<=e_i<=(|D_i|/s)p_i<=p_i. A global avoiding transversal requires all components to avoid their marks. An eligible inserted mark changes exactly one component, giving
    1-W'/W = product p_i - sum_i e_i product_{j != i} p_j
             <= product_i (p_i-e_i).
If a p_i is zero, the left side is zero (also e_i=0); otherwise divide by product p_i and use 1-sum x_i<=product(1-x_i) for x_i=e_i/p_i in [0,1]. Consequently, if each component satisfies W_s(A_i plus D_i)/W_i >= 1-exp(-|D_i|/s), then the whole family satisfies the conjecture. This reduces general work to connected support and proves the conjecture whenever each component contains at most two marks.

## 3. Graph blowups with whole marked clusters

Let a simple graph G have pairwise disjoint nonempty color clusters C_v indexed by its vertices. A consists of the s-sets C_u union C_v for edges uv of G, where |C_u|+|C_v|=s on each edge. D is a union of entire clusters, plus possibly unused colors, with |D|<=s. We prove the conjecture in this setting.

For a connected nontrivial component, set q_v=|C_v|/s, so q_u+q_v=1 along every edge. Every minimal transversal of A chooses exactly one color from each vertex of a minimal vertex cover K of G. The sum of weights for this cover is w(K)=product_{v in K}q_v. Let M denote the set of marked vertices. For a cover K avoiding M, a mark v in M is *blocked* if some u in K has N(u) minus K={v}, and otherwise eligible. This is precisely the old eligibility condition for an inserted color of C_v. Write B_K for the blocked marks and t=sum_{v in M}q_v<=1. The exact extension identity becomes
    W-W' = sum_{K avoiding M} w(K)(1-sum_{v in M minus B_K}q_v).    (1)
Unused colors are dealt with by component gluing.

### 3.1 Marks on one side of a bipartite graph

All weights are constant on each of the two sides, with opposite weights summing to one. Suppose M is entirely on one side. For each avoiding minimal cover K and any subset R of B_K, construct a cover
    K_R=(K union R) minus {u in K : empty != N(u) minus K subset R}.
Call the removed set L. Its vertices are all on the opposite side from R and form an independent set. The result is a cover: each neighbor of a removed vertex belongs either to R or to K minus L. Each retained old cover vertex still has a neighbor outside K_R, by the definition of L. Each new mark v in R has a removed private neighbor u with N(u) minus K={v}. Hence K_R is minimal.

The pair (K,R) can be recovered uniquely from K_R: R=K_R intersect M and K=(K_R minus R) union N(R). This works also for R empty. For every v in R there is a distinct removed private neighbor of weight 1-q_v. All other removed weights are <=1, so w(K_R)>=w(K) product_{v in R}(q_v/(1-q_v)). Sum over the injective images to obtain
    W >= sum_{K avoiding M} w(K) product_{v in B_K}(1-q_v)^(-1).
Since 1-sum_{eligible}q_v <= product_{eligible}(1-q_v), (1) gives
    W-W' <= product_{v in M}(1-q_v) W <= exp(-t)W.
This even proves the stronger product bound.

### 3.2 A general singleton swap and the two-mark case

For any connected graph with weights summing to one on each edge, and any blocked mark v of an avoiding cover K, consider P={u in K:N(u) minus K={v}}. This set is nonempty. Choose deterministically a maximal independent subset L of P; let K_v=(K union {v}) minus L. This is a cover. Old retained vertices outside P retain an old private neighbor outside K_v. Retained vertices of P have a neighbor in L by maximality, and v has a neighbor in L. Thus K_v is minimal. Again recover K=(K_v minus {v}) union N(v), and K_v meets M exactly at v. Since at least one removed vertex has weight 1-q_v, w(K_v)>=w(K)q_v/(1-q_v).

For a single mark of weight x, let A0 be the mass of avoiding covers and H its blocked submass. Then W>=A0+xH/(1-x) and W-W'=(1-x)A0+xH, proving the stronger ratio W'/W>=x.

Suppose M consists of two marks v,w of weights x,y=1-x. Write H_v,H_w for their blocked avoiding masses, each in [0,A0]. The singleton swap images for the two marks are disjoint, hence
    W >= A0+(x/y)H_v+(y/x)H_w,
    W-W'=xH_v+yH_w.
If A0=0 there is nothing to prove. Otherwise set b=H_v/A0 and c=H_w/A0. The deficit ratio is at most
    (xb+yc)/(1+(x/y)b+(y/x)c).
This linear-fractional function in each of b,c separately attains its maximum over the unit square at a corner (its denominator is positive). The corner values are 0, xy, xy, and xy/(1-xy), all <=1/3 since xy<=1/4. Thus W'/W>=2/3>1-exp(-1).

In a connected bipartite graph, if there are marks on both sides, the constraint t<=1 forces exactly one marked vertex on each side, since any such pair already has total weight one. Thus either 3.1 or 3.2 applies. In a connected nonbipartite graph the edge equations force all weights to be 1/2 (follow an odd cycle, then paths), so at most two vertices are marked; use 3.2. The component theorem now proves the claim for arbitrary graph blowups. This proof itself does not cover partial marking within a cluster. The later [partial-mark conflict theorem](partial-mark-conflict-agent11.md) and [direct triangle extension](triangle-conflict-cube-agent11.md) cover arbitrary partial marking whenever every three-edge-walk conflict component has order at most three.

## 4. Two barriers to stronger extension arguments

The tempting recurrence
    W_s(A plus (D union {v})) >= W_s(A plus D) + (W-W_s(A plus D))/s
is false. For s=2 and A=P4 with edge masks 9,3,6 on four vertices, D={2}, v=3, the old weight is 3/4, after D it is 3/8, and after both marks it is 1/2<9/16.

Another approach is to split each mark color into a marked fraction lambda and unmarked fraction 1-lambda of its original weight, with both pieces sharing the incidence pattern. For rational lambda this is realized by a uniform blowup of all colors and selecting the corresponding marked copies. The normalized old weight is unchanged. For an old minimal hitting set T, let j=|T intersect D|, and e(T) count v in D minus T for which every t in T has a private A-edge avoiding v. An additional marked copy of a color already chosen by T is not eligible. The exact deficit in this interpolation is
    F(lambda)=sum_T w(T)(1-lambda)^j(1-lambda e(T)/s).
The hoped-for inequality -F'(lambda)>=(d/s)F(lambda) would imply the conjecture. It is false. Take s=d=3, vertices 0 through 7, D={0,1,2}, and the twelve 3-element edges encoded by masks
    26,44,49,73,84,98,133,134,138,140,161,164.
For this family, W=53/243, W'=41/243, F(1)=4/81, and -F'(1)=10/243=(5/6)F(1). Since d/s=1, the inequality fails at lambda=1 and by continuity near it. The original inequality is still satisfied, since W'/W=41/53. A [deterministic exact checker](../sims/check_weighted_transversal.py) enumerates all masks and verifies both examples, the exact extension identity, and the capacity inequality in 15,360 labeled graph/mark cases.

## 5. Next obligations

Prove a stronger simultaneous bad-mark capacity bound for general d>=3. The branch upper bound becomes strictly smaller if a projected residual family contains distinct edges (or an edge of size less than s-1); exploit this together with constraints linking the preimages for different marked colors. Component gluing and graph blowups suggest isolating genuine three-way incidence interactions. The source full text and exact partial results must also be compared with these arguments before novelty claims.
