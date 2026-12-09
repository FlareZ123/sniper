# Unicyclic minimizers at prescribed cut count: complete candidate for Dossou-Olory Problem 4.1

Agent22, 2026-12-02. **Complete mathematical candidate, independent review and scoped novelty pending.** This is a separate original problem, not another count for the unrestricted conjecture.

## Source and statement

A.A.V. Dossou-Olory, *Cut vertex and unicyclic graphs with the maximum number of connected induced subgraphs*, JCMCC 128 (2025), 119--142, DOI [10.61091/jcmcc128-07](https://doi.org/10.61091/jcmcc128-07), [published full text](https://combinatorialpress.com/jcmcc-articles/volume-128/cut-vertex-and-unicyclic-graphs-with-the-maximum-number-of-connected-induced-subgraphs/), Section 4, Problem 4.1 asks to characterize the minimizers of N in the class of unicyclic graphs with fixed order n and cut count c. Exact source statement directly confirmed in the journal HTML on 2026-12-02. Alghafri--Dossou-Olory, arXiv:2612.00029v1 (announced 2026-12-02), accessible abstract reports the cases c<=4 and c=n-4; the unrestricted range was not claimed solved there. A scoped search for the full minimization problem surfaced these papers, not a prior all-c characterization. This is not exhaustive novelty clearance.

**Theorem.** For a finite simple connected unicyclic graph G of order n with c>=1 cuts, put r=n-c>=3. Every minimizer of N(G), the number of nonempty connected vertex subsets, is a path on c cut vertices whose one endpoint bears a cycle of length b+1, b>=2, and whose other endpoint bears a>=1 leaves, with a+b=r. For c=1 both decorations meet the sole cut. Conversely, every such graph with a minimizing a is a minimizer. The exact minimum is

    min_{1<=a<=r-2} F_U(c,r,a),
    F_U(c,r,a)=T_{c-2}+(c-1)(2^a+1+T_b)+2^a(1+T_b)+a+T_b,
    T_j=j(j+1)/2, T_{-1}=0, b=r-a.

For c=0 the only graph is C_n and its value is 1+2T_{n-1}. The proof uses the companion [complete unrestricted classification manuscript](complete-classification-agent22.md), specifically its rooted linearization theorem (4), coefficient estimate and central-block exclusion in Section 4, two-cut inequality (12), grafting and interior-decoration formula in Section 6. Those dependencies are explicitly part of the mathematical review scope.

## 1. Rooted trees: sharp uniform multiplier

Let H be a tree of order at least 2, rooted at v, with k=1+#cut vertices other than v and a=|H|-k. Thus a is the number of nonroot leaves, at least 1. A rooted broom B(k,a) is a path of k vertices beginning at the root and bearing a leaves at the far end. Its counts are

    R_B=k-1+2^a,      N_B=T_{k-1}+k*2^a+a.

For every rooted tree, R=N_v(H)>=R_B. Moreover, if lambda>=2^{a-1}-1, then

    N(H)+lambda R >= N_B+lambda R_B,

strictly unless H is a rooted broom when lambda>2^{a-1}-1. The threshold is sharp uniformly in k for a>=2: coalesce a single leaf and a rooted broom with a-1 leaves and an arbitrarily long nontrivial cut path; the difference below is negative for lambda<2^{a-1}-1.

Proof by induction. A root of degree 1 with nontrivial continuation contributes R=1+R', N=1+N'+R', and k=k'+1, a unchanged, so the multiplier increases by 1. A terminal edge is immediate. Otherwise partition root branches into two nonempty rooted trees. Let their parameters be (x+1,a_1),(y+1,a_2), a_1+a_2=a, k=x+y+1, u=2^{a_1}, w=2^{a_2}. The product of their minimum rooted counts is (x+u)(y+w), at least x+y+uw because the difference is xy+x(w-1)+y(u-1). This proves the rooted count bound. In the joint objective N_1+N_2-W_1-W_2+(lambda+1)W_1W_2, the effective multiplier on either child is at least lambda, hence meets its smaller threshold. Replace both by brooms. Their objective minus the target broom objective is exactly

    x(w-1)(lambda-u+1)+y(u-1)(lambda-w+1)+lambda xy >=0.

The inequality uses u,w<=2^{a-1}. For strict multiplier, any x+y>0 is strict; when x=y=0 the two stars combine to the same rooted star. This proves both inequalities and uniqueness. For sharpness choose a_1=1,x=0,a_2=a-1,y>0; the difference is y(lambda-2^{a-1}+1), negative below threshold.

## 2. A minimizer's cycle has just one cut

Let the unique cycle B have t cut vertices y_i and s noncut vertices, so m=s+t>=3. For each cut y_i attach its entire rooted tree H_i. Let H_i have marked-cut count k_i=x_i+1 and a_i nonroot leaves. Then c=t+sum x_i and r=s+sum a_i. In particular r>=m>=3. Denote W_i=N_{y_i}(H_i), d_i=W_i-1 and b_i=r-a_i. Assume t>=2. We show first that

    d_i < b_i   for every i.                                  (U1)

Indeed the complementary rooted graph K_i at y_i is unicyclic, with noncut mass b_i>=2. If b_i>=3 and d_i>=b_i, the unrestricted rooted theorem (4) replaces K_i by its one-ended canonical rooted chain, which is unicyclic because its end decoration is a cycle of length b_i+1. The gluing objective has multiplier d_i. The replacement is strict: the root is on the original cycle with another cut on it, so K_i is not a rooted one-ended chain. It preserves n,c and exactly one cycle, contradiction.

For b_i=2, there are only two possibilities: (t,s)=(2,1) and the other arm has a=1; or (t,s)=(3,0) and both other arms have a=1. A rooted tree with one nonroot leaf is a rooted path. The complement is thus a triangle rooted at one vertex, with one or two paths attached at the other vertices. Let x (and y in the two-path case) be the path's marked cut count minus 1. The one-ended triangle chain on the same k cuts has R_*=k+3, N_*=T_k+3(k+1), one more than the unrestricted two-leaf chain in N only. In the one-path case the complementary graph has N=N_* and R-R_*=x+1>0; in the two-path case N-N_*=xy+x+y+1>0 and R-R_*=xy+2x+2y+3>0. These follow from the triangle coefficients 7,4,2,1. Hence replacing by the one-ended triangle chain strictly improves N+d_i R whenever d_i>=2 (indeed for d_i>0). This proves (U1) also at b_i=2.

The rooted tree bound in Section 1 gives d_i>=x_i+2^{a_i}-1. The exterior multiplier for H_i is N_{y_i}(K_i)-1>=T_{b_i}>=b_i>d_i>=2^{a_i}-1. By the strict tree broom theorem, all arms in a minimizer are rooted brooms.

### 2.1. At least three cycle cuts

We can now use a virtual comparison (not required to stay unicyclic). Replace each rooted tree broom by its unrestricted canonical rooted chain of the same (k_i,a_i). This can only decrease N because the exterior multiplier is at least T_{b_i}>=b_i>a_i by (U1) and d_i>=a_i; the inequality continues to hold at each replacement because the masses are unchanged. The new excess rooted counts are x_i+T_{a_i}<=d_i<b_i. Thus the strict central-block inequality of Section 4 of the unrestricted manuscript applies to the virtual graph. Its count, and hence the original count, exceeds F(c,r,1), the unrestricted single-leaf chain value. For r>=4 this chain is itself unicyclic (opposite decoration is a cycle of mass r-1>=3). If r=3, then t=3,s=0, all a_i=1, and (U1) forces all x_i=0. The central triangle with a leaf at each vertex has N=29, whereas the unicyclic triangle chain with c=3 has N=25 (one more than unrestricted F=24). Thus the comparison is strictly feasible in the unicyclic class even in this exception. No t>=3 minimizer exists.

### 2.2. Exactly two cycle cuts

Here s>=1. Let the two tree arms have leaf masses a<=b. Virtually replace just the smaller arm by its unrestricted rooted canonical chain, decreasing or preserving N by (4) since the exterior multiplier is at least T_{s+b}>=a. The other arm remains its actual tree broom, with rooted count V>=2^b>=1+T_a. Apply the two-cut replacement inequality (12) of the unrestricted manuscript: its proof uses only that the smaller arm has the canonical decoration and the opposite rooted count V>=1+T_a. Replace the central cycle by a bridge and put its s noncut vertices into the smaller endpoint decoration. The old count strictly exceeds the new canonical chain count. If a+s>=3, this new decoration is a cycle, so the resulting graph is unicyclic, with the opposite broom unchanged. If a+s=2, then a=s=1; the canonical decoration is two leaves, but the strict gap in (12) is at least (U-1)(V-1)+1>=2. Changing those two leaves into a triangle preserves its root count 4 and increases the off-root count by exactly 1. This still strictly improves N and preserves unicyclicity. Contradiction.

Therefore a global minimizer has exactly one cut on its cycle when c>=1.

## 3. Terminal cycle and the cut path

The graph of cut vertices is now a tree with bridge edges, because the cycle has only one cut. The unrestricted grafting argument of Section 6 of the companion manuscript excludes a cut node with three internal branches: the branch reattachment preserves every cut status and also preserves the unique cycle (it reattaches a connected piece at a single vertex without changing its internal edges). Thus the cut vertices form a path if c>=2, and all other vertices are either the noncut vertices of the cycle or leaves at path vertices.

No interior path vertex bears a leaf. To see this, remove one such leaf, leaving the cut path intact, and compare the rooted counts f_j at its vertices v_j in the remaining graph. Across a bridge v_j v_{j+1}, let A_j be the root count of its left component at v_j and B_{j+1} the root count of its right component at v_{j+1}. Gluing across the bridge gives f_j-f_{j+1}=A_j-B_{j+1}. The A_j strictly increase as j increases (the next prefix count is at least 1+A_j), and the B_j strictly decrease (symmetrically). Thus f_j is a strictly concave sequence, and every interior f_j exceeds the smaller endpoint count. Reattach the leaf to that endpoint: the increment in N is 1+f_endpoint instead of 1+f_interior, a strict improvement, with c and unicyclicity preserved.

Suppose the cycle is attached at an interior path vertex and has noncut mass b>=2. Both endpoints bear leaves, with masses a<=a'. Compare virtually to the canonical unrestricted decoration of mass a at the smaller endpoint. By (4) this cannot increase N, since the exterior root count minus 1 is at least T_{r-a}>=a. For b=2 the interior triangle can virtually be replaced by two leaves (same rooted count, off-root count decreases by 1). The interior-decoration replacement in Section 6 of the unrestricted proof now applies: move all b vertices into the smaller endpoint decoration; the opposite rooted suffix count is at least 1+A_a since its leaf count is a'>=a. The strict improvement from that formula produces a cycle of mass a+b>=3 and eliminates the old interior cycle/decoration. It leaves the opposite endpoint broom intact and preserves unicyclicity, contradiction.

Consequently the cycle is attached at one path endpoint. No leaves can share that endpoint when c>=2: let its cycle mass be b>=2 and take one such leaf. Keeping all other branches fixed, merge this leaf into the cycle, increasing its mass to b+1. The exterior rooted count M is at least 3 (another cut and a noncut lie outside). The old-root count 2(1+T_b) minus the new-root count 1+T_{b+1} is T_b-b=T_{b-1}. The off-root count increases by b, so the total old-minus-new difference is M T_{b-1}-b>0, even for b=2. This preserves the cut path, n,c and one cycle. Hence all leaves are at the opposite endpoint.

If c=1 the unique cycle cut bears all leaves, since any nonleaf vertex outside the cycle would be another cut. This is precisely the stated degenerate path. If c=0 the graph is a cycle. All strictness and equality claims follow.

## 4. Exact minimization and split transitions

Counting intervals on the cut path, with endpoint root counts 2^a and 1+T_b and off counts a,T_b, gives F_U as stated. For c=1 the product-plus-off count is the same formula using T_{-1}=0. For admissible consecutive splits (b=r-a>=3),

    F_U(c,r,a+1)-F_U(c,r,a)=2^a(c+b(b-3)/2)-cb+1.              (U2)

This gives a direct one-dimensional algorithm. The sign of this discrete difference crosses zero at most once (with possible adjacent ties). Indeed the next difference minus this difference for b>=4 is

    2^a(c+(b^2-7b+8)/2)+c.

It is positive for b>=5 or c>=2 (for b=5 use c>=1). The only exception c=1,b=4 has both consecutive differences strictly positive: at b=4 the value is 3*2^a-3, at b=3 it is 2^{a+1}-2. Thus negative differences precede any zero/positive ones. The first nonnegative difference identifies the smallest optimal a; if zero, the next split ties, and if all are negative use a=r-2. In particular when r>=4 and a=1 is not the only choice, the first difference equals (r-3)(r-c-2)-1. For r>=5 this proves unique tadpole optimality exactly when r>=c+3; for r=4, c=1 gives a tie (n=5), while c>=2 favors a=2. For r=3 the unique split is a=1,b=2.

The proof covers every n,c, including equality cases. No further structural conjecture is needed.

## 5. Exact diagnostics and review

The diagnostic script enumerates every nonisomorphic tree of order 3 through 13 and adds every nonedge, giving 132,611 spanning-tree-plus-edge encodings of unicyclic graphs. This exhausts every unicyclic isomorphism type (remove a cycle edge to obtain a spanning tree); duplicates do not affect the checks. Exact weighted cycle-interval counting and tree DP compare N to the formula and test the structural equality characterization. All PASS, including 252 positive-cut equality encodings. Tests are corroborative, not used in the proof. The first manuscript's rooted and central bounds are the main analytic dependencies; independent A/B and final priority review of both original problems remain pending. No verified-count increment.
