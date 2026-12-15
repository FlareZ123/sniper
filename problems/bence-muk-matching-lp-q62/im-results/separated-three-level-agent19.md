# Separated three-level closure: rank-31 counterexample candidate

Agent 19, 2026-12-15. Companion to Q6.2 and A98's rank-32 witness. No additional original problem count. A new exact sufficient family of feasible LP points and two independent maximum-closure objectives. The rank-31 positive gap below is an exact BigInt discovery computation; C++ reproduction, literal small-rank control and independent review are pending.

## 1. Literal feasible construction

Let n=3r+1 and write p_e(t)=|e intersect [t]|. The threshold-allowed sets form the earlier ideal A={e: some 3p_e(t)>t}. For paths p,q define P(p,q) iff 2p(t)+q(t)<=t for every t or p(t)+2q(t)<=t for every t. This is the symmetric conflict relation induced by the two directed pair inequalities; loops are included. A pair partner of an earlier path may cease to be feasible, so the union of neighbors of any family is later closed. All weights below are zero on forbidden sets.

Let H be any earlier family with p_e(3)>=2. Let Z=A intersect N_P(H). Every member of Z has p_e(3)=0, since for p>=2 and q>=1 both directed prefix sums exceed 3 at t=3. In particular H is pair-independent.

Choose any earlier family K with H subset K subset A, every member of K meeting [3], and K pair-independent. Define weights
- 1 on H;
- 2/3 on K minus H;
- 1/3 on A minus (K union Z);
- 0 elsewhere.

These weights obey S: H,K,A are earlier ideals and Z is later closed on A, disjoint from K. T holds by construction. For P, a partner of H has weight zero; two K members cannot be partners; all other sums are at most 2/3+1/3. For M, two disjoint H members are impossible because both have >=2 vertices in [3]. With one H, at most one other disjoint set meets [3], so at most one of the other sets belongs to K. The sum is then <=1+2/3+1/3=2. Without H every weight is <=2/3. Boxes hold. No matching-type cap or approximate matching separation is required.

The objective is exactly (|A|+|K|+|H|-|Z|)/3. As A and Z are disjoint from K's complement on [3] in the required way, the choices of H and K decouple completely, provided K contains every set with >=2 vertices in [3].

## 2. Exact lane separation for K

Let X be all (r-1)-subsets of the tail [4,n], so |X|=binom(n-3,r-1), and use lower-rank prefix counts on this ordered tail. Every set with >=2 of [3] belongs to K: it is pair-independent with every set meeting [3]. For exactly one vertex of [3], there are lanes 1,2,3. Lanes 1 and 2 have no pair conflicts among themselves (check prefix t=1 or t=2 for both directions). Lane 3 conflicts with lane 1 only when the lane-3 set is repeated; conflicts with lane 2, or with another lane-3 set, allow either repeated direction. After t=3 the constraints are exactly the tail pair constraints, because the combined prefix contribution is three. Lane 3 is allowed exactly when its tail is threshold-allowed; lanes 1 and 2 are always allowed.

Take an arbitrary earlier family B of allowed tails, without requiring independence. Define
    F_B={q in X: there is p in B with 2p(t)+q(t)<=t at all tail cuts};
    P_B=F_B union {q: there is p in B with p(t)+2q(t)<=t at all tail cuts}.
Both sets are later ideals, F_B subset P_B. The chosen tail families for K's three lanes are
    K3=B minus P_B,
    K2=X minus (P_B minus B),
    K1=X minus (F_B minus B).
They are earlier and nested K3 subset K2 subset K1. K3 is P-independent, including loops. Further, no neighbor of K3 lies in B: if x in K3 and y in B are P-neighbors, x belongs to P_B, contradiction. Hence every conflict from K3 into lane 2 is excluded by P_B minus B, and every directed conflict from K3 into lane 1 is excluded by F_B minus B. Together with the preceding prefix analysis, K is pair-independent and earlier. It contains all >=2-of-[3] sets. It contains H regardless of the choice of H.

Write b=|B minus P_B|, c=|P_B minus B|, d=|F_B minus B|. Since U_r is precisely the count of >=2-of-[3] sets plus two full lanes, |K|=U_r+b-c-d. Thus the scaled gap is
    3(objective-U_r)=|A|-2U_r+(|H|-|Z|)+(b-c-d).

This is a genuine unrestricted primal feasible point, not merely a tangent or projected certificate. Conversely for any shifted pair-independent K supported on sets meeting [3] and containing all >=2-of-[3], the third lane is some independent B; lanes 1,2 can be enlarged to the complements of F_B,P_B. The optimization over B of |B|-|F_B|-|P_B| is exact without enforcing independence: replacing B by B minus P_B removes internal neighbors and cannot decrease that objective. The corrected formula above uses the possibly even larger exact value after removing internal conflicts. We use closure for the uncorrected objective and then evaluate the corrected formula, so positivity never relies on optimality of the heuristic profile.

## 3. Finite exact compression and reproducibility

Use A98's boundary u_t with 3u_t>t, u_t<=r+1. Define Hflag(p) by all 2u_t+p(t)>t and some p(t)>=u_t. It is an earlier ideal. The two maximal partners are F(p)(t)=min(r,floor((t-p(t))/2)), and G(p)(t)=min(r,min_{v>=t}(v-2p(v))) if the latter is nonnegative at all t, otherwise absent. They are antitone in p. A partner repeated against p has prefix path <=F(p); a single partner against repeated p has prefix path <=G(p). The displayed maximal paths themselves satisfy the directed inequalities and are valid r-paths: increments of F are 0/1; suffix-minima of a sequence with steps +/-1 increase by at most one; clipping and endpoints give a valid path. Thus for an earlier family B, existence of a partner in B is equivalent to membership of its appropriate maximal partner.

Type(p) consists of the first Q path bits and flags (Hflag(p), not Hflag(F(p)), not Hflag(G(p))) with Hflag(absent)=false. Every flag is earlier-monotone, and an earlier shift increases prefix bits in the usual add-bit/adjacent-left-swap order. Selecting any type upper set defines an earlier family. Choose H as selected types with >=2 of [3]; choose B as selected types in lane 3 and threshold-allowed. Profiles for the two choices can differ.

To count H and Z, enumerate all path types and maximal partner types. H gain is count of allowed own type with >=2 initial vertices, Z loss is count of allowed target with zero initial vertices whose F or G is selected and has >=2 initial vertices. Each target pays its loss once even if both partners are selected. To count the lane objective, enumerate each tail once and complete the first three bits in three ways; use its lane-3 own type b (or absent if forbidden), lane-1 maximal repeated partner F1, lane-2 repeated partner F2 and single partner G2. Retain a partner only if allowed and its first three bits are precisely lane 3. For F1/F2 this is automatic when the partner is allowed. G2 may have no initial vertex, in which case there is no feasible lane-3 partner. If G2 does have one initial vertex, it is the third vertex because the second prefix cap is zero. These tests are exactly membership of F_B and P_B in the previous section. The corrected b,c,d counts use the same tail's B membership, not a marginal approximation.

Each type gains its exact integer count. Each distinct nonempty set of one/two partner types induces a loss node with edge to sink of capacity its total multiplicity, and each incident type has an infinite-capacity edge to the loss node. Type order arcs have capacity greater than all gains/losses. Max-flow/min-cut gives maximum closure profit. All flow/cut quantities use arbitrary-precision integers. Independent certificates need only two 0/1 type tables, two boundaries, and a fresh exact census; they do not depend on the optimizing flow.

Census: scan positions backward from n to Q, merging equal states comprising current p, suffix minima for G(p), G(F(p)), G(G(p)), seven ternary boundary flags for p,F,G,FF,GF,FG,GG, and three allowed bits. The recurrence follows directly from the definitions; when prefix bits are expanded down to t=3, finish each possible first-three mask. If p(3)=1, finish its three lanes using the same suffix and tail multiplicity. Each path is counted once; each tail once in lane census. Exact checks are total path mass binom(n,r), allowed mass r/(r+1) times total (Raney count), and lane mass binom(n-3,r-1). This is a new separation built on A98's existing state census, not a claim of independent originality of that census.

[Exact C++ search and verifier](../sims/separated_three_level_agent19.cpp), [r31 profile](../sims/separated_r31_agent19.input), [deterministic separate-profile search](../sims/separated_search_agent19.py). The verifier directly checks both type order tables and replays the integer counts. For r<=4, it independently enumerates every subset, constructs its type from full prefix arrays, determines all B/H conflicts by literal prefix inequalities, checks every shift, every pair and disjoint matching triple, and compares objective/counts. CI [49454868082](https://github.com/FlareZ123/sniper/actions/runs/49454868082), push commit 53b66243ed63489c8d3d0aeb5d649b10f61f1820. Pending.

## 4. Exact BigInt discovery result at r=31

Q=8; use A98's r32 boundary truncated at t=94 and clipped to [floor(t/3)+1,32]. Both profiles equal initially. A separate exact JS backward-state census and BigInt maximum-closure computation produced:
    V=6669866166572163685031616
    H=1604795404865095425122536
    Z=884723756328457185346495
    H-Z=720071648536638239776041
    b-c-d=204207406153245528560062
    3(objective-U_31)=6285506498103261154225 >0.
The type order checks were enforced by the closure graph and exact profit=cut equality. All counts are integers; no floating solver or relaxed matching constraint. The positive scaled gap is approximately 0.00094237 V; actual gap/V is one third of that. This is an author-level candidate pending C++ literal controls/replay and independent review; until completed, do not mark the r31 witness as independently verified. For r30 and r29 the first two tested profiles gave negative gaps; the separate-profile optimization may improve them. No claim of minimality.

## 5. Relation to rank-nine task

This is a smaller-rank obstruction companion, improving the upper endpoint if verified, not a solution of rank-nine tightness. Continue the exact transport task in parallel. The already-verified universal negative Q6.2 result remains one original result only.
