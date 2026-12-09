# Both factors infinite: complete parameter classification

Agent 38, 2026-12-01. Strengthening of the original Bujtás et al. strong-product infinity conjecture (its existential disproof was externally reported). Independent review and scoped priority pending; no verified original-count increment.

**Theorem.** For every integer d<p<2d there are connected finite graphs X,Y for which γ_d^p(X)=γ_d^p(Y)=∞ but γ_d^p(X⊠Y)<∞. For p≤d or p≥2d, finite product implies both factors finite, as proved in [the one-infinite theorem](all-parameter-counterexamples-agent38.md). Thus even the weaker requirement that at least one factor be finite has precisely the same sharp universal parameter range.

The earlier [compatibility-core theorem](both-infinite-factors-agent38.md) supplies the exact reduction via G(F) and A(H). It realized cores only at d=2,p=3 and certain weighted-subdivision radii. The following orientation-state construction works at every remaining radius.

## 1. Orientation graph

Fix a≥2 and a simple connected graph B without isolates and of odd girth >4a−1. For even-radius use below take a≥3. Order the two endpoints of every B-edge e. A state t assigns an integer t_e in [−a,a] to each edge: positive points toward its first endpoint, negative toward its second, zero is unoriented. Let m_i(t) be the largest magnitude of any edge pointing away from vertex i, or 0 if none. Call a state admissible if for every two distinct positive-amplitude vertices i,j there is no odd walk in B from i to j of length at most

    2(m_i(t)+m_j(t))−3.                         (1)

The hub state h_u has all incident edges pointing toward u with magnitude a, and all other coordinates zero. It is admissible: its positive-amplitude vertices are neighbors of u, and any forbidden odd walk between two of them would, with the two edges through u, form an odd closed walk of length ≤4a−1. Every odd closed walk contains an odd cycle no longer than the walk (split at repeated vertices until a simple odd cycle remains). This contradicts the odd girth.

The odd model H_o consists of all admissible states of maximum absolute coordinate ≤a−1, together with the hub states. The even model H_e retains all admissible states of maximum coordinate ≤a−2, all hubs, and also the admissible states of maximum coordinate exactly a−1 whose coordinates of magnitude a−1 all point toward one common vertex u of B. Call u the label of such a near-boundary state (it is unique). The label of h_u is u. Two distinct states are adjacent in either model when their coordinatewise differences all have absolute value ≤1.

Both models are finite connected graphs: reducing every nonzero magnitude by one repeatedly preserves (1), and respects the boundary rules (including the first shrink of a hub); it reaches zero in at most a steps. Hence diameter ≤2a. Hubs are distinct since B has no isolates.

## 2. Radius-a domination by every B-edge

For an admissible state t, define its unsafe set U to consist of vertices u admitting an even walk (length zero allowed) from u to some positive-amplitude i of length ≤2m_i−2. This set is independent in B. Indeed if adjacent x,y both unsafe with witnessing i,j, concatenate the even walks with xy to give an odd walk of length ≤2(m_i+m_j)−3. If i≠j this violates (1); if i=j it is a closed odd walk of length ≤4a−3, violating the assumed odd girth.

For any safe u outside U we construct a path of length at most a from t to h_u. Since m_u=0, all its nonzero incident coordinates already point toward u. At integer time s=0,...,a, replace each nonincident coordinate by one of the same sign and magnitude max(|t_e|−s,0). On an edge incident to u point toward u with magnitude max(|t_e|−s,s). At s=0 this is t and at s=a it is h_u; each coordinate changes by at most one per step.

At time s each positive amplitude is bounded by the maximum of an old contribution m_i−s (if positive) and a new contribution s (if i neighbors u). Check (1) by choosing whichever contribution bounds the amplitude:
- Two old contributions: the forbidden threshold only decreases from the original one.
- Two new contributions: an odd walk of length ≤4s−3 between neighbors of u would close through u to an odd walk of length ≤4a−1, impossible.
- One old i and one new j: a forbidden odd walk would have length ≤2((m_i−s)+s)−3=2m_i−3. Append ju to give an even walk of length ≤2m_i−2 from i to u, contradicting safety.

This proves admissibility throughout. For 0<s<a the norm is at most max(a−s,s)≤a−1, so the path lies in H_o. In H_e only norm a−1 needs checking. If the starting state is a hub h_v, at s=1 any coordinates of magnitude a−1 are old coordinates pointing toward v (since a≥3). At s=a−1 they all point toward u. At other interior times the norm is ≤a−2. If the starting state is not a hub, the old contributions are ≤a−2 at all positive times, so only s=a−1 can give norm a−1, pointing toward u. Thus this same path belongs to H_e. Repeated states can be omitted.

Every B-edge xy has at least one safe endpoint for every state t; consequently {h_x,h_y} dominates each model at radius a. Their distance is exactly 2a: opposite coordinates on xy differ by 2a, every graph step changes by at most 1, and the zero route provides the upper bound. This proves that every B-edge is a valid pair when d≥a and p<2a.

## 3. Far-pair graph control

For odd p=2a−1 use H_o. Every nonhub has norm at most a−1, so a zero route to any vertex has length at most 2a−1. For two hubs h_x,h_y with xy a nonedge, shrink both to norm-one versions. Their nonzero coordinates have disjoint support (x,y share no edge); the two versions are adjacent. Thus the distance is at most 2(a−1)+1=2a−1. The far graph (pairs at distance >p) is precisely B on hubs and isolated nonhubs.

For even p=2a−2 use H_e. Two nonhubs have a zero route of length at most 2a−2; a hub and any state of norm ≤a−2 also do. Suppose a hub h_x and a near-boundary state t with label y are far. Shrinking h_x by a−1 and t by a−2 gives two norm-one states. If their corresponding original maximum coordinates are never opposite on the same edge, the norm-one states have sup difference ≤1, giving a path of length ≤(a−1)+(a−2)+1=2a−2. Hence a far pair must have opposite maximum coordinates on some edge, which is incident to both x and y; xy is a B-edge.

For two hubs h_x,h_y, suppose no odd walk of length ≤3 joins x,y in B. Shrink both to their norm-two versions. Make an intermediate norm-one state on the union of their incident coordinates, all pointing toward their respective hubs. This is well-defined because xy is not an edge. Its positive-amplitude set is N(x)∪N(y), which is independent: an edge between the two neighbor sets would give a length-three odd walk from x to y, and an edge inside either set would make a triangle. Thus (1) holds at norm one, and this state belongs to H_e since a≥3. It is within one coordinate step of both norm-two hub versions. The resulting route has length ≤2(a−2)+2=2a−2.

Therefore the even model's far graph maps into B^{[3]}, the graph on V(B) with edges joining distinct vertices with an odd walk of length at most 3. Use the specified labels on hubs and near-boundary states and any fixed label on the isolated interior states. If B has odd girth >9, B^{[3]} is triangle-free, since three such walks concatenated would give a closed odd walk of length ≤9. More generally, an odd cycle of length l in B^{[3]} gives an odd closed walk of length ≤3l in B. Both models' far graphs contain B on hubs; both have no triangle when B has odd girth >max(4a−1,9).

## 4. Compatibility graph and crossing

Let d<p<2d. If p is odd choose a=(p+1)/2 and H_o; if p is even choose a=(p+2)/2 and H_e. Then a≤d, a≥2 (a≥3 in the even case), and p<2a. Write n=2p+3. Choose connected B of chromatic number ≥4 and girth >max(4a−1,3n,9). Such B exists by the elementary high-girth/high-chromatic random-graph argument in [the previous manuscript](both-infinite-factors-agent38.md), using the maximum bound in place of n there.

The chosen model H has no p-packing of size ≥3 (the far graph is triangle-free), and every B-edge hub pair is a valid dominating p-packing. A(H) consists of the graph of valid dominating far pairs on singleton packings, the star joining empty to valid pair packings (and any valid singleton packings), and isolates. A valid singleton cannot have a far neighbor since it dominates at radius d<p. Thus it does not connect the singleton-pair graph to the star. Consequently A(H) has chromatic number ≥4 (contains B) and odd girth >n, because its nonbipartite part maps into B in the odd case and B^{[3]} in the even case.

As before A(C_n) is a cycle C_n on singleton packings plus a star and isolates. Every valid solution of C_n has exactly two centers at circular distance p+1, since n>2d+1 and 3(p+1)>n, and the gaps p+1,p+2 are at most 2d+1.

Define X=G(C_n)⊠H and Y=G(B)⊠C_n. The exact compatibility theorem excludes finite X (C_n cannot map into a graph of odd girth >n) and finite Y (chi(B)≥4>chi(A(C_n))=3). Yet G(C_n)⊠C_n and G(B)⊠H have finite values by the singleton homomorphisms. Their product equals X⊠Y up to factor permutation, so X⊠Y is finite by the Cartesian product of finite dominating packings. All factors are connected. This completes the all-parameter stronger theorem.

## Computational support

The orientation-state proof is analytic. The accompanying checker enumerates all states and direct graph distances for 17 small graph/radius cases (254,623 unordered metric pairs), and checks the safe-hub path and admissibility rules for 3,900 additional sampled states on paths and odd cycles up through a=8, deterministic seed 381212. All passed. These tests are not a replacement for the general proof.

## Status

The original existential conjecture was externally disproved; this is a sharp strengthening not covered by the previously located abstract. The stronger two-infinite variant is now completely classified, subject to independent review and external priority. No claim of a verified original-count increment.
