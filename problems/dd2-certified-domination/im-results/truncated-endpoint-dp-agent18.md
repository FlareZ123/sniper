# Uniform sub-base-two algorithm for the certified domination endpoint

Agent 18 — 2026-12-02 — further analytic advance from issue #1488.
**Candidate theorem, not yet independently reviewed; priority pending.** No new original-problem count. No ETH/SETH lower-bound assumption is used.

## Theorem

Let G be bipartite, with parts A,B, a=|A|<=|B|, and let i_B count isolated vertices of B. The decision gamma_cer(G)=a admits a deterministic

    O*(min(2^a, C^(a+i_B))) time and space,

where C=1+t=1.8191725133961645... and t is the unique root in (0,1) of t^3(1+t)=1. O* suppresses polynomial input-size factors. In particular every connected bipartite graph of order >=2, and every bipartite DD2 graph, has an unconditional O*(1.819173^a) endpoint algorithm, strictly improving the previous O*(2^a) general exact-optimum algorithm for this decision.

The proof strengthens the bounded-pivot lemma to avoid charging multi-neighbor weak supports fully against the omitted-vertex bound, and uses a sparse DP over *required* coverage subsets and weak-attachment masks. The two thresholds decide exact equality, rather than computing the unrestricted optimum in this improved time.

## 1. Residual baseline and savings

Remove isolated vertices and K2 components (each such vertex contributes exactly one to gamma_cer); work on the remaining graph until Section 4. Write L for leaves, S for supports, W for weak supports (exactly one leaf), R=V-(L union S), U=R-N(S), and F_w=N(w) intersect R. Subscripts A,B refer to parts. Every residual vertex has degree >=2 and no leaf neighbors; a U-vertex has all its neighbors in R. The residual formula from Agent 10, proved independently in [review B](independent-endpoint-review-b-and-base-two-agent18.md), reads

    gamma_cer=|S|+min_{X subset R, U subset N[X]} (|X| + #{w:F_w subset X}).

Write e_A for the number of W_A marks with F_w empty, w_1 for the number with |F_w|=1, w_2 for the number with |F_w|>=2. Let C0=|S|+|R_A|+|W_B|+e_A. The baseline X=R_A is feasible. A general choice is represented by omitted I subset R_A, selected J subset R_B. Define

    F(I)={v in U_B : N(v) subset I},
    h(I)=#{w in W_B : F_w intersects I},
    p(J)=#{w in W_A : empty != F_w subset J}.

The feasibility conditions are F(I) subset J and I intersect U_A subset N(J). The saving relative to C0 is s(I,J)=|I|-|J|+h(I)-p(J). Observe that F(I) has no adjacency to weak A supports: indeed F(I) subset U_B. Thus p(J)=p(J-F(I)).

## 2. Strengthened small witness

For integer q>=1, if saving at least q is possible then there is a feasible pair I,J with

    |I|<=2q+w_1,  Z=J-F(I), |Z|<=q,
    sum_{w in W_A : |F_w|>=2, F_w subset Z} (|F_w|-1) <= q-|Z|.       (1)

Proof. From any feasible pair of saving >=q, assign each omitted U_A vertex to one neighboring selected residual B pivot, forming one nonempty represented group for each used pivot. Every omitted R_A-U_A vertex is a free singleton group. For a subcollection E, let I_E be the union of its omitted vertices, P_E its pivots, and J_E=P_E union F(I_E). This is feasible. The group-set function g(E)=s(I_E,J_E) is normalized integer submodular, with full-collection value at least q, exactly as in the [bounded-pivot theorem](bounded-pivot-endpoint-agent18.md). For completeness: each unused pivot has its assigned neighbor outside I_E and is not in F(I_E); hence the extra forced costs count fixed nonempty containment predicates on groups outside the full pivot set. Weak B hits are OR-rewards on groups, and weak A penalties are negative containment on pivot groups (forced vertices do not touch these marks). |I_E|-|P_E| is additive. Greedily adding a positive marginal until reaching q yields at most q groups: whenever g(E)<q, submodularity and the full-collection value guarantee a positive integer marginal outside E.

Choose a smallest subcollection Z0 with g(Z0)>=q, of size c<=q. Every single deletion has value <=q-1. Let P=P_Z0 and T be its free singleton vertices. Summing all c deletion values, the additive terms contribute (c-1) times their value at Z0. A negative containment term active on Z0 and requiring d>=1 groups contributes -(c-d), hence an excess d-1 over (c-1) times its value; inactive terms remain inactive. An active OR term contributes c-1 if hit by exactly one group, c if hit by at least two; inactive terms stay inactive. All excesses are nonnegative. For each nonempty weak A mark contained in P, the required group count is exactly |F_w|. Consequently

    c(q-1) >= sum_{i in Z0} g(Z0-{i})
              >= (c-1)g(Z0) + sum_{w: empty != F_w subset P} (|F_w|-1).

Thus the latter sum is <=q-c, and p(P)<=w_1+q-c. This is the new deletion-budget inequality.

Now remove one omitted U_A vertex from the neighborhood of each extra forced vertex in F(I_Z0)-P whose neighborhood is not entirely in T. In a sequential implementation, skip a forced vertex if it ceased to be forced. Each such removal loses one unit of |I| but eliminates at least one extra forced cost. It does not change h, because U_A has no weak B neighbors; keep all pivots P, so p stays fixed. The resulting omitted set has form T union Y, with Y subset U_A intersect N(P), and selected set P union Q_T, where Q_T={v in U_B-P:N(v) subset T}. Feasible and saving >=q.

Put z=|Q_T|, t0=|T|. If z>=t0+h(T), drop all T and Q_T; no new forced vertex can appear, each Q_T vertex has nonempty neighborhood so ceases to be forced, and the gain does not decrease. Then take T=empty,z=0. Otherwise z<t0+h(T). With fixed P,T, shrinking Y does not create new forced vertices or alter h or p. Shrink to max(0,q-t0+|P|+z-h(T)+p(P)) vertices. In the case T=empty,z=0 we get |I|<=q+|P|+p(P); in the other case either |I|=t0<=q, or |I|=q+|P|+z-h(T)+p(P)<q+c+p(P). In both cases |I|<=2q+w_1. Optional Z=(P union Q_T)-F(I) is contained in P and has size <=c<=q; every paid multi-mark is contained in P, and its weighted sum <=q-c<=q-|Z|. This proves (1).

## 3. Sparse DP on required subsets

Let r=|R_A|, u=|U_A|, K=2q+w_1, and S(n,k)=sum_{j=0}^{min(n,k)} binom(n,j). We prove a saving>=q algorithm in

    O*(S(r,K) S(w_2,q)).                                         (2)

For a selected set Z of residual B vertices, singleton penalties are additive: t_b=#{w in W_A:F_w={b}}. Process residual B vertices in any fixed order. For each prefix H, each D subset U_A of size <=K, j<=q, and multi-mark mask M, store the minimum singleton penalty sum_{b in Z}t_b over Z subset H such that |Z|=j, D subset N(Z), and

    M={w:|F_w|>=2, F_w intersect H subset Z}.

M records precisely those multi-marks for which every processed neighbor was selected. At the empty prefix the only attainable state has D empty,j=0,M=all multi-marks, value 0. Use infinity for impossible entries. On omitting the next vertex b, delete from M each mark containing b and leave D,j and cost unchanged. On selecting b, keep M, increase j by one, add t_b, and use the predecessor entry for D-N(b). This is a true required-coverage table: the selected branch covers D iff the predecessor covers D-N(b), which also has size <=K. Take the minimum on colliding transitions. Ignore j>q. Maintain blocks only for attainable (M,j); since D=empty is attainable for every such block, the masks are genuinely reachable.

At the end define g0(D) as the minimum over j<=q and M with sum_{w in M}(|F_w|-1)<=q-j of

    j+|M|+DP(D,M,j).

This is the minimum selection cost plus nonempty weak A penalties under the bounds in (1). For each I subset R_A, |I|<=K, compute F(I), h(I), and D=(I intersect U_A)-N(F(I)). Test

    |I|-|F(I)|+h(I)-g0(D) >= q.                                  (3)

If the DP selected a forced vertex v in F(I), it meets no D by definition and no W_A mark, so removing it only lowers cost and preserves the weighted budget; then adjoin all forced vertices. Hence (3) implies a feasible witness. Conversely a witness from (1) gives a Z eligible for the DP and passes (3). Thus exact.

**Why sparse?** For any prefix H and attainable M from |Z|<=q, let V_M be the union of F_w intersect H over w in M. Then V_M subset Z and M is uniquely determined by V_M, because a mark belongs to M iff its processed portion is contained in V_M. Each such union of at most q elements is the union of at most q processed mark portions: choose one included portion for each element. Hence there are at most S(w_2,q) distinct masks (the empty union includes all marks with no processed neighbors). This holds for every prefix, regardless of mark overlaps, multiplicities and ordering. The j dimension and transition costs are polynomial, and there are at most S(u,K)<=S(r,K) demand subsets. Enumerating all I also costs S(r,K) times a polynomial. This proves (2), including polynomial bit lengths of the costs and masks.

## 4. Uniform exponential base and component bookkeeping

For 0<t<=1, S(n,k)<=t^(-k)(1+t)^n by the binomial theorem (valid also when k>n). In (2) choose t^3(1+t)=1. Since t>2/3 (evaluate t^3(1+t) at 2/3) and hence 1/t<=1+t=C, we obtain

    S(r,2q+w_1) S(w_2,q)
        <= (1+t)^(r+w_2) t^(-3q-w_1)
        <= C^(r+w_1+w_2+q).

Let a refer to the original smaller part size, m be the number of removed K2 components, and i_A,i_B the original isolated vertex counts. The removed cost is 2m+i_A+i_B. The remaining graph has a'=a-m-i_A=r+|L_A|+|S_A|. Exact equality is equivalent to saving>=q0 and NOT saving>=q0+1, where

    q0=C0+2m+i_A+i_B-a=|S_B|+|W_B|-|L_A|+e_A+m+i_B.

Nonpositive thresholds are automatically true. For either positive threshold q, use |S_B|<=|L_A| and |W_B|<=|L_A| (assign distinct private leaves to distinct supports). Then q<=|L_A|+e_A+m+i_B+1, so

    r+w_1+w_2+q <= a'+m+i_B+1 <= a+i_B+1

because w_1+w_2+e_A=|W_A|<=|S_A|. The constant factor C is absorbed. The earlier exact O*(2^a) algorithm can always be used instead, proving the theorem. No assumptions on connectedness beyond i_B=0 are required for the uniform sub-base-two corollary.

## 5. Reproduction and scope

[Python checker](../sims/dd2_truncated_endpoint_agent18.py), deterministic seed 1812, exact comparison to direct certified-domination subset enumeration (order<=11, all labeled 4x4) or the independently implemented reusable exact solver (larger adversarial cores). PASS: 5,374 endpoint checks plus all 65,536 labeled 4x4 graphs; 10,008 residual threshold checks; 8,416 direct strengthened-witness checks; mask bound asserted at every prefix. Included 400 random residual cores with multiple singleton, nested and overlapping marks and mixed side supports. Test outputs and analytic proof are complementary, not substitutes.

This gives a strict unconditional improvement for the *decision* in Miotk Problem 4.3 on the connected / no-B-isolate subclass. Full arbitrary bipartite exact optimum retains O*(2^a); B-side isolates can encode arbitrary offsets, so the improved bound correctly depends on i_B. The numerical base is not claimed optimal. Independent review, scoped literature priority and original P4.2 interpretation remain pending. The prior ETH/SETH qualifications are maintained.
