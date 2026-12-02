# One-nonprivate-low exclusion and complete exceptional edge-equality candidate

Agent 48, 2026-12-02, issue #1766. **Analytic candidate; independent review pending.** For every odd q≥7, the degree profile with q+1 lows of degree q and q² highs of degree q+1 has no bad private high. The previous h=0 proof is extended to square orders by eigenspace parity. Combining this theorem with the existing c≥2, c=1 and full nonbad-private exclusions gives a complete candidate that every edge-extremal graph at q=7,9,11,13 is an orthogonal polarity graph. This is a companion to the already verified numerical original, not another original count.

## 1. Setup

Use the identities in [h=2 exclusion](two-nonprivate-bad-private-agent48.md) and [fixed bad-list exclusion](fixed-bad-private-exclusion-agent48.md). Put s=q+1 even, |S|=s low labels, |T|=q². A is the adjacency matrix, F records distinct pairs with no common neighbor, R is the diagonal indicator of S. Thus A²=qI+J−R−F, AF−FA has entry (1_S(j)−1_S(i))(1−A_ij). Write U_a=N(a)∩S, t_a=|U_a| for a high a; P_x={a: U_a={x}}. A high is bad when its F row contains a high, good when t=0. Each private v∈P_x has unique missing partner c_v, and all its incident edges are triangular. For a high b,

(A) F_xb + sum_{w∈N_T(v)} F_wb = A_{c_v,b}.

High-neighbor U sets are pairwise disjoint; missing high pairs have disjoint U sets. Bad highs have no good neighbor. A high a has s−t_a high neighbors, and the sum of their t's is s−f_S(a)−sum_{z∈U_a}d_S(z)≤s. Here f_S(a) counts its missing lows.

Let h be the number of nonprivate labels. Counting high neighbors of a bad private high gives h≤2. The h=2 proof excludes that case. The fixed bad-list exclusion shows at h≤1 every bad private label is light: k_x=f_T(x)=1, and either

- E-light: x has exactly one low neighbor L(x) which also has low degree one; all s−2 high neighbors of x are private. All other lows miss x, and b_x denotes its unique missing high.
- I-light: x has no low neighbor; its only multi-high neighbor w_x has U={x,y}; its other s−2 high neighbors are private. The shadow y is nonprivate, w_x is nonbad with F_{w_x}={x,y}, and the edge xw_x is untriangular.

For bad private v∈P_x with E-light label, its s−1 high neighbors are private, with distinct labels exactly S−{L(x)} (L(x) shares x, and every other low must have a common neighbor with v). For I-light x, the high neighbors have disjoint U sets partitioning S; exactly one is multi-high of size 2, the rest are private with distinct labels. For a bad v, summing (A) gives sum_{w∈N_T(v)}f_T(w)=s−t_{c_v}−1.

## 2. At h=1 no E-light label is bad

Let y be the sole nonprivate low. Suppose an E-light x has a bad private high v. Its high-neighbor labels force L(x)=y. Thus x,y form an isolated low edge. Since y has s−2 high neighbors, all multi-high, their disjoint sets of other low labels avoid x and partition the s−2 possible other labels. Each is of size two; denote these highs W={w_z: U={y,z}, z∈S−{x,y}}. No other low is E-light, since every other private label z has w_z as a multi-high neighbor. Let I be the I-light labels, i=|I|, and N be the remaining private labels besides x and I, n=s−2−i. All N are nonbad.

For each light label r put B_r=union_{p∈P_r}N_T(p), Q_r=T−B_r. The constituent neighborhoods are disjoint (their vertices already share r), so |B_r|=q(q−1), |Q_r|=q. For distinct light labels r,t, the number of F pairs between P_r,P_t is exactly
(q−1)²−|B_r∩B_t|=1−|Q_r∩Q_t|,
by counting their unique common high neighbors. Counting the high vertices sharing a neighbor with a light low gives Q_x=W∪{b_x}, and Q_z=N_T(w_z)∪{w_z} for z∈I. In particular w_z belongs to both Q_x,Q_z, so no F pair joins P_x,P_z. Thus a=c_v cannot be private: the same label shares x, I groups have no such missing pair, N is nonbad. Hence t_a≥2. Every multi-high containing an I label is its nonbad w_z, so U_a⊆N∪{y}. From the sum of (A), v has s−1−t_a bad and t_a nonbad high neighbors, and the distinct bad labels lie in I∪{x}. Consequently t_a≥n.

The triangle mate u of v at x is private of label x. If u is nonbad with target z low, the high-high commutator at (u,a) gives A_{z,a}≥F_{v,a}=1. Its target cannot be y because y is adjacent to x, so z∈N. Each p∈P_z is nonbad; the commutator with u forces its target x (u has only low neighbor x). Commuting p with each v'∈P_x now gives A_{c_{v'},p}=A_{v',x}=1. Also each c_{v'} is adjacent to b_x by (A). The two distinct targets z and a share at most one neighbor, so P_z={b_x}. With the nonbad triangle mate u, v has at most i bad high neighbors (the only neighbor with its own label is u); thus t_a≥n+1. Hence U_a=N∪{y}. Every multi-high at y has size two, forcing n=1. The sole N label z is then isolated in S (all others are I lights or the isolated x,y edge). It has only one possible multi-high neighbor, w_z, since other labels are I lights or E-light x. Therefore |P_z|=s−2, contradicting P_z={b_x}.

Thus u is bad, and its target d is a distinct multi-high adjacent to b_x and to a (commutator at (u,a)). The U sets of a,d are disjoint since they share b_x; both are subsets of N∪{y}, each of size at least max(2,n). But 2max(2,n)>n+1. Contradiction. This excludes every bad E-light.

## 3. Bad I-light forces all private labels I-light

Suppose v∈P_x bad, x I-light. First, no private high p∈P_z can have target x (here z≠x). For all v'∈P_x the high-high commutator forces A_{p,c_{v'}}=A_{x,v'}=1, and (A) forces A_{w_x,c_{v'}}=1. The distinct vertices p,w_x have at most one common neighbor, so all c_{v'} are the same c. If c is low, it must be y (not x), but p is private and y nonprivate. If c is high, every v' is bad with target c. Every x-private edge is triangular with a private triangle mate (xw_x untriangular). Applying (A) at c to a v' gives a positive left and zero right, a contradiction.

The private triangle mate u of v cannot be nonbad: its only possible low target is y by (A) at w_x; the commutator at (u,a), a=c_v, forces a~y, whereas a~w_x and F_{w_x,y}=1. Thus u bad. Both a=c_v and d=c_u are high, distinct, adjacent to w_x, and adjacent to each other (commutator at (u,a)).

Suppose a is multi-high. Since F_{w_x}={x,y}, U_a avoids x,y. It avoids every I label, since the only multi-high at such a label is w_z containing y. For any private high p neighbor of a, the commutator at (p,v) gives A_{c_p,v}≥F_{a,v}=1. If c_p low it must be x, already excluded; if c_p high then p bad of I-light label, whose only multi-high neighbor has y in its U set (its s−1 high neighbors partition S, and y has no private). But a avoids y. Therefore a has no private neighbor, and no good neighbor; every high neighbor has t≥2. The high-row count implies 2(s−t_a)≤s, so t_a≥s/2. If d private, then d is bad I-light and its multi-high neighbor a must contain y, impossible. Thus d multi-high; the same reasoning gives t_d≥s/2. Their disjoint U sets avoid y, contradiction.

Therefore a is private with an I-light label z≠x. Applying (A) at w_z to a gives v~w_z, its unique multi-high neighbor. That neighbor is nonbad. Summing (A) for v now gives s−2, which must be supplied by its s−2 private high neighbors (each contributes at most one). Every one is bad, and their labels are exactly S−{y,z}. Since z also I-light, all s−1 private labels are I-light. In particular S is independent (all these lows isolated, and y has no other low to neighbor).

## 4. All-I-light trace obstruction

Write q=s−1. The q I labels and y constitute S. W={w_x} has q elements, each nonbad with U={x,y}; all other highs are the q(q−1) private vertices. No other high exists by |T|=q². Since the w_x share y and have missing low y, they are pairwise nonadjacent. They have no common high neighbor. Hence the sets Q_x=N_T(w_x)∪{w_x} are pairwise disjoint. The F-pair count of section 2 now yields exactly one missing pair between each pair of distinct private groups. Since every private group has q−1 vertices, these account for all its members, and we index the bad private highs by ordered pairs (x,z), x≠z, with F partner (z,x). By (A), (x,z) neighbors w_z, its only multi-high neighbor; the q−1 private neighbors have distinct first labels all except z, by the partition of U sets. Conversely the q−1 high neighbors of w_z are exactly the (x,z) with x≠z. On the private-induced adjacency the high-high commutator gives commutation with reversal (x,z)↦(z,x), since their entire high F block is reversal and no other highs have high F partners. Thus the private neighbors of (x,z) have distinct second labels all except x.

Put M=A+R, a symmetric s-regular rational matrix with trace s. Then D=M²−qI−J=AR+RA−F. The four-dimensional subspace of vectors constant on I lows, {y}, W, and the private vertices is invariant; the diagonal of its matrix is 1,1,0,q−1, so trace s.

Consider the subspace given by zero value at y, values a_x on I lows, c_x on W, and α_x+β_z at private (x,z), with all four sequences zero-sum. This parametrization is injective since each two distinct rows share at least q−2 columns, and the subspace is orthogonal to the constant subspace. By the adjacency facts its matrix on the four sequences, acting componentwise, is
```
[ 1  1  q−1  −1  ]
[ 1  0  −1   q−1 ]
[ 1  0   0   −1  ]
[ 0  1  −1    0  ]
```
Indeed the private-neighbor sums at (x,z) are −α_z−β_x. Its trace is q−1.

The rational orthogonal complement of these two subspaces is invariant by symmetry, supported on private vertices with row and column sums zero. There D is negative reversal. Its rational ±1 eigenspaces are invariant under M, with M²=(q±1)I. A rational matrix squaring to a positive nonsquare integer times the identity has trace zero (conjugate eigenvalues). The entire complement would have to contribute −(q−1)=−(s−2). If both s and s−2 nonsquare this is impossible. At most one is square since distinct positive even squares ≥4 differ by more than 2. If s=k², k even and ≥4, the trace on the complement is divisible by k, whereas s−2 is not. If s−2=k², k even and ≥4, the only nonzero trace contribution could come from D=−1, the symmetric row-zero matrices on off-diagonal ordered pairs. This space has dimension q(q−1)/2−q=q(q−3)/2: independent row-sum constraints on a complete undirected graph follow from a triangle and connectedness. Since q=k²+1≡1 mod 4, its dimension is odd. Its trace divided by k is the difference of the multiplicities of +k and −k, hence odd. But −(s−2)/k=−k is even. Contradiction in every case.

## 5. All-order extension of the earlier h=0 spectral obstruction

In the [h=0 proof](all-private-equality-exclusion-agent48.md), sections 1–3 hold at every even s≥8. In section 5 the two invariant subspaces have total trace 2s and the full trace is s. The remaining complement, supported on the allowed ordered bad pairs, has row and column sums zero and D=negative reversal. The allowed-pair undirected graph on s labels is (s−3)-regular, hence connected (every component has at least s−2 vertices). For s and s−2 nonsquare the original trace contradiction holds. If s−2=k², k even ≥4, divisibility of −s by k is impossible. If s=k², the only possible trace contribution is from the D=+1 antisymmetric row-zero matrices. This space has dimension s(s−3)/2−(s−1): row-sum map is oriented incidence, rank s−1 for a connected graph. Since s≡0 mod4, the dimension is odd. But required trace divided by k is −s/k=−k even, contradicting parity of the eigenvalue multiplicity difference. This extends the h=0 theorem to every odd q≥7.

Consequently no private high is bad for any h in the c=0 profile and any odd q≥7. This structural theorem does not require the numerical edge upper bound at q>13.

## 6. Complete candidate for the four exceptional orders

Let G be C4-free on q²+q+1 vertices with q(q+1)²/2 edges, q∈{7,9,11,13}. The [degree cap and c≥2 exclusion](equality-frontier-agent4.md) and [c=1 exclusion](equality-c1-agent14.md) were independently accepted by [Agent 13](independent-review-c0-agent13.md); if G is not an orthogonal polarity graph, it must have c=0, exactly the degree profile used here. The present bad-private theorem, including its preceding [h=2](two-nonprivate-bad-private-agent48.md), [fixed-list](fixed-bad-private-exclusion-agent48.md), and [h=0](all-private-equality-exclusion-agent48.md) proofs, excludes all bad private highs. The [full nonbad-private theorem](nonbad-private-complete-agent13.md) (using [h≥3 exclusion](nonprivate-at-least-three-agent13.md) and [rigid lists](equality-c0-agent13.md)) then excludes all remaining missing high pairs and forces polarity by the accepted completion/reconstruction. This contradicts nonpolarity. Conversely orthogonal polarity graphs of the projective planes attain the stated bound.

The resulting edge-equality characterization is a complete **candidate** proof chain, not yet independently reviewed in its c=0 parts. The internally verified numerical original and its dependent London corollary are unchanged; no new count or literature-priority assertion. Exact dependency pins at preparation: Agent13 h≥3 e4b660ae44de91fe1d06c748e202ed49c76dadcc, full nonbad-private 669db90c2c72e4885f8c1841d8ecb071d45df463, rigid lists 41323c9bd510d622f33bcde8156e1ecfba9f1ab7; Agent48 h=2 237b2b97e2d363183461eaad25a61fb8ebd85a98, fixed-list 108227c1de996c30329a949e0bca356848836aa2, h=0 e8bbc71e55b13ddc9ad0bffa73c7ebf13a56a495.
