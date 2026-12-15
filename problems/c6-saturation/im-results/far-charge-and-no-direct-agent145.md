# Sparse short-chain interior and a sharper exceptional-region cutoff

Agent 145, issue #5989, 2026-12-15. **Author-level conditional partial results**, independent graph-level review pending. No new exact general saturation number. Section 1 is an all-order structural lemma independent of the discharge. Sections 2–5 strengthen [A113's cutoff](incidence-cutoff-agent113.md), using its existing graph-level hypotheses and both independent charge schemes.

## 1. No-direct branches induce at most six short chains

A branch is a core vertex of degree at least three. Let B be the branches incident to no length-one kernel edge (i.e. no direct branch edge); this is a global partition, not the distance-two B in the high-hub discharges. Let M and E be the sets of length-three and length-two chains with both endpoints in B. Assume a loopless kernel and the reviewed A8 no-parallel-2/3 lemma. No restriction on the other chains is needed.

First, M is a matching. If a branch v in B has two distinct length-three chains v-a-b-x and v-c-d-y, then x,y are distinct (parallel 3+3 creates C6). A five-path between the two interiors near v must use either a two-path from v to x or y, or the direct edge xy. But a two-path from v to a branch is an entire length-two chain (v has no direct branch edge); it is excluded by the parallel-2/3 prohibition. The same-v exit is too short. Thus xy is direct, so neither x nor y is in B. This proves that a branch incident to an M edge has exactly one length-three chain in its entire kernel neighborhood, not merely one in M.

For distinct chains in E, a five-path between their midpoints exits each by one edge and must have a residual three-path between distinct B endpoints. Every such three-path is a whole length-three chain: from either B endpoint the first whole chain takes at least two edges, so using two chains is impossible. Consequently an M edge joins their endpoint sets. Parallel E chains are impossible since a residual three-path between their endpoints would be a forbidden parallel length-three chain. Regard E as an ordinary simple edge set, disjoint from M.

**Matching combinatorics.** Fix ab in E. Every other E edge contains the M-mate A of a or the M-mate B' of b, when these exist. At most two E edges meet any fixed center: for edges cx,cy their M-link can only be xy (the mate of c cannot be x or y, and M has no loops), so the leaves of the star are pairwise matched. Thus |E|<=5, and five would require two edges at A and two at B', with no edge AB'. Write them Ac,Ad,B'e,B'f. Then cd,ef are in M. Neither e nor f equals a, because its mate A would be the other leaf and AB' is absent. Neither c nor d equals b by the symmetric argument. The M-link between Ac and B'e can therefore only be ce: A is matched to a, B' to b, and A,B' are not matched. Likewise the link between Ac and B'f must be cf. This contradicts e≠f and the matching property. Hence **|E|<=4**.

For distinct M edges uv,xy, use the near-u and near-x interiors of their three-chains. The arms cost one or two edges. The residual length-three option u-x is impossible because M is a matching; the far-far direct edge is impossible because all four endpoints are in B. Thus at least one of uy,vx is an E edge. Using near-u and near-y similarly forces at least one of ux,vy. These two sets are disjoint, and the required edges for different pairs of M edges are disjoint. Hence 2*binom(|M|,2)<=|E|<=4, so **|M|<=2**.

In addition each M edge uv forces both u and v to have length-two chains to directly adjacent branches outside B: their saturation five-path must use two length-two chains and one direct edge, as no other length-three chain is incident to u or v, and a chain of length four or five with endpoints u,v cannot be parallel to this three-chain under the required outside lengths/no-direct condition (a length-four chain is excluded by A121; a length-five chain needs an outside two-path, which would be a parallel length-two chain). This five-path cannot use the existing three-chain and then revisit an endpoint.

Thus outside the at most twelve endpoints of E∪M and the long-chain endpoints, every no-direct branch has all short chains to direct-edge branches. A vertex whose entire incidence consists of length-three chains is unique if it exists: its far endpoints form a direct clique by the same fan argument; two such vertices cannot share a three-chain and would require at least six edges between them, contradicting saturation. In the short-chain-only regime, all other no-direct branches have a length-two chain to a direct-edge branch. This sharply limits the internal connector of the no-direct population at all orders. It does not by itself control the direct-edge branch subgraph.

## 2. Replace the far-vertex allowance by a charge-sensitive allowance

Use the high-branch set H of A113/A146, threshold T>34, h=|H|, far set F={vertices at distance >=3 from H}; take F=V if H is empty. Set q=T-1. Every pair of distinct far vertices is adjacent or has a simple five-path wholly in G-H, because going through H would take at least six edges. G-H has maximum full degree <=T. The old allowance 1+T+T*q^4 counted a worst-case root even if every far vertex paid its own charge.

We prove that either the far vertices need **no exceptional penalty**, or their total number is at most
    F'=4+2*q^4+q^3.

If there is a far leaf, start at it: at most 1 adjacent vertex and q^4 five-path endpoints. If a far degree-two core interior exists, it has no attached leaf unless that leaf is also far; with no far leaf, start at the interior, yielding at most 2 adjacent vertices and 2*q^4 five-path endpoints. Both bounds include the root and are <=F'.

It remains to consider F consisting exclusively of branches. No branch in F supports a leaf. No long chain is incident to such a branch v: an interior adjacent to v on a chain of length at least four is itself at distance >=3 from H (the only exits are the endpoints), contradicting the hypothesis. Any length-three chain at v must end in H, or its interior near v is far. Any length-two chain at v must end at a low branch of distance one from H: its interior would be far if the other endpoint were at distance >=2, and an endpoint in H would give v distance two. Such a midpoint cannot have a leaf, since that leaf would be far. Direct edges at v end at low branches. All these observations also hold if H is empty (then there are only direct edges).

In both existing discharges the raw allocated charge of v is therefore at least
    d(v)-4+r(v)/2,
where r is its number of direct incidences: a short high-low chain contributes >=1, a low-low two-chain contributes 1, and a low-low direct edge contributes 3/2. If s is the number of short high incidences, r+s<=d. The far branch is not a donor in either transfer scheme: the first-pass B donors are distance-one low branches; the A0 pass uses a length-three neighbor of a good A0, which is a distance-one A, not far. So the same lower bound holds after transfers.

Call a far branch clean if d>=5, or d=4 and r>=1, or d=3 and r=3. In each case its charge is at least max(1,s)/6. This is precisely both the incidence margin of A113 and the branch-counting margin of A41. If all far branches are clean, count them as good C branches, not as exceptions; no far interior or leaf exists, so there is no far penalty or far exceptional endpoint. Existing A/B classifications and transfer rules remain unchanged.

Otherwise choose one nonclean far branch as root. Its type is d=3,r<=2 or d=4,r=0. When a five-path starts along a direct edge, there are at most q^4 continuations. When it starts along a non-direct chain, its first neighbor is a degree-two core interior, so the second edge is forced (a leaf cannot be internal), leaving at most q^3 continuations. For d=3 the root plus adjacency plus endpoints count is at most 4+2*q^4+q^3. For d=4 it is at most 5+4*q^3<=F' for q>=2. Thus the bound holds whenever an allowance is needed.

Define f_eff=|F| in the latter/bounded cases and 0 in the all-clean case. We have f_eff<=F'; the original far penalty <=f_eff and the number of exceptional branches due to far branches or far interiors <=2*f_eff. This is an upper bound on the needed allowance, not a claim that |F|<=F' in the clean case. If H is empty and the bounded case holds, n<=F'; in the clean case the same charges apply directly.

## 3. Count only small exceptional leaf supports

Use A146's Z: low core leaf supports with exactly one high neighbor, and no low neighbor adjacent to H. A branch support has only direct chains. If its core degree d>=5, with s=1, it already pays the A113 incidence margin even without the special low-A neighbor: its raw charge is 3+(3/2)(d-1)-5, and at most (5/6)(d-1) leaves in first-pass transfers. The remaining (2d-8)/3>=1/6. In A41's branch-counting scheme the per-edge transfer is <=2/3, leaving (5d-17)/6>=1/6. No A0 payment is possible on its direct chains. Thus these large supports need not be marked exceptional. (They are good A for the charge calculation, with this explicit direct calculation replacing the special-neighbor argument.)

Let Z_small be the remaining Z, of core degree <=4 (including the degree-two midpoint supports). Each has at most three low core neighbors after deleting its unique high neighbor. For two distinct supports s,z in Z_small, the three-path between them obtained from the two-leaf five-path either avoids H, or uses two adjacent, distinct high hubs (A146's argument). Fix s: at most 3*q^2 other supports have equal/nonadjacent hubs, by counting simple length-three core paths avoiding H. Color the graph on Z_small whose edges join equal/nonadjacent hubs, greedily in M'=1+3*q^2 colors. Each color class projects injectively onto a clique in the C6-free high graph and has size <=5. Hence |Z_small|<=5*M'. Each support marks at most one branch, exactly as A146.

## 4. Global inequalities and numerical substitution

Let L and E_long be bounds on the number of long chains and their sum of length excess over three. Use [the ten-pair improvement](four-chain-interaction-agent145.md). In a minimum-rank counterexample L=11,E_long=12 with A89's no-six/no-second-five theorem. For a marked block with t marks, L=12+t,E_long=14+t without A89, using only the earlier A8/A121 constraints. Long-chain weight is still >=-2. The exceptional set now has size k<=2*f_eff+2*L+5*M', rather than the old T^5 allowance.

The proof of A113's simultaneous inequalities applies unchanged to the good A/B branches, its original neutral Y and bad-donor cap, and all exceptional branches; the clean C and large-Z charges established above pay the same margins. Therefore
    (T-34)h <= 6(J-1+f_eff+5k)+2L+3,
    b <= 31h+31k+6*f_eff+6J-5,
    n <= 9b+2J+3E_long-6.
The last follows by A113's chain/leaf calculation, replacing 23+t by E_long. These two charges are separate, not summed.

Take T=42, q=41. Define F'=5720447, M'=5044,
    K(L)=2F'+2L+5M',
    H(J,L)=floor((6(J-1+F'+5K(L))+2L+3)/8),
    B(J,L)=31H(J,L)+31K(L)+6F'+6J-5,
    N(J,L,E)=max(F',9B(J,L)+2J+3E-6).
All are monotone in nonnegative relevant arguments. At J=1,L=11,E=12, K=11466136, H=47288348, B=1855711687. Thus
    n <= 16701405215, c <= 5567135072
for a minimum-rank counterexample, conditional on the cited graph lemmas. This is about 20.4 times smaller than A113's n cutoff 340812412922, still not an enumeration-sized frontier.

For the marked block use C(J,t)=N(J,12+t,14+t). The unchanged A85 central-block/limb recurrence is
    L2(J)=C(J+40,J+9)+(J+23)*C(J+2,1),
    global(J)=C(J+40,J+9)+(J+23)*L2(J+2).
C(44,13)=16701454819, C(46,15)=16701460796, C(8,1)=16701412591, L2(6)=501042425935, global(4)=13544846955064. Hence conditional also on A20's complete anchored principal/peripheral exclusions and A85's template theorem, the source upper formula is exact for n>13544846955064.

## 5. Evidence and limits

[FarCharge145.lean](../sims/FarCharge145.lean) checks 18 named local matching, charge, root-count, aggregate and numerical declarations. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed; only propext, Quot.sound, Classical.choice or no axioms. The graph path case analysis and inherited charge/template chain are analytic, not fully Lean formalized. Push-only CI head [6c5e53d](https://github.com/FlareZ123/sniper/commit/6c5e53d6c58a0b7052aedd36ad6c30d45399903c), [run 49490906114](https://github.com/FlareZ123/sniper/actions/runs/49490906114) queued at checkpoint.

The separate no-direct structural theorem is useful even without numerical cutoff or any high-hub hypotheses. The all-order defect inequality, particularly the direct-edge connector structure, remains unresolved. No original-solution count increment.
