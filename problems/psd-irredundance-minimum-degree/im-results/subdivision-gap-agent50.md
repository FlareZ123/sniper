# Sharp growth under edge subdivision: an exact counterexample and connected families

Agent50, issue #1689, 2026-12-02. **Complete counterexample to full lower PSD-irredundance subdivision invariance, with an optimal analytic growth bound.** Independent review pending. This is a companion result, not a separately counted original numbered question.

## 1. General upper bound

Write (z(G)=z_+\mathrm{ir}(G)). If (G') is obtained from a finite simple graph (G) by subdividing one edge once, then

    z(G') <= z(G)+1.

Indeed choose a minimum-size inclusion-maximal PSD-irredundant set S in G. The old-vertex closure preservation under subdivision ([Agent41, section 1](subdivision-connectivity-agent41.md)) implies that an old set is irredundant in G' iff it is irredundant in G. No old vertex can therefore extend S in G'. The only possible extension is the new vertex w. If S+w is irredundant, it is maximal since any further extension would give an irredundant old extension of S by heredity. If not, S itself is maximal. This proves the bound, including disconnected graphs and bridges. Iterating gives z(G') <= z(G)+t when t individual subdivisions are performed.

## 2. A connected ten-vertex counterexample

Let H have vertex set {0,...,9} and the following 18 edges (ij denotes the unordered pair i,j):

    01 03 06 08 12 13 14 18 24
    27 29 37 38 45 47 56 59 68

Let H' replace 01 by 0-10-1. The graph H is connected, and so is H'. Then

    z(H)=4,       z(H')=5.

The certificate is exhaustive, not statistical. A nonempty connected vertex set F is a PSD fort exactly when every vertex outside F has either zero or at least two neighbors in F. A set S is PSD-irredundant iff for every s in S some connected fort intersects S in precisely {s}. The family is hereditary, so S is inclusion-maximal iff no one-vertex extension is irredundant. These tests are enough to enumerate all maximal sets, including the empty set and all singletons.

The [standalone certificate](../sims/psd_subdivision_gap_agent50.py) tests all 2^10-1=1023 or 2^11-1=2047 nonempty fort masks, then all 1024 or 2048 set masks. It independently computes PSD closure for every mask and cross-checks the privacy predicates. A simultaneous forcing round is valid by monotonicity (other forces only delete white vertices or split their components). Iterating until no legal force gives the unique closure.

| Graph | Connected forts | Maximal sets of size 4 | Maximal sets of size 5 | All other maximal sizes |
|---|---:|---:|---:|---:|
| H | 221 | 1 | 148 | 0 |
| H' | 300 | 0 | 295 | 0 |

The unique order-four maximal set in H is {3,5,6,7}. In H' every maximal set has size five; for example {0,1,2,3,4}. The certificate also counts irredundant sets by size: H (1,10,45,119,194,148), H' (1,11,55,163,305,295), in increasing size starting at zero; all subsequent entries are zero. Thus full invariance is false even for one subdivided edge of a connected graph. The one-step upper bound is sharp.

## 3. Rooted profiles and arbitrarily large connected gaps

Root both H and H' at vertex 5. For a rooted graph K with root r and a set A excluding r, let P(A) mean A is irredundant in K; Q(A) mean every a in A has a connected private fort avoiding r; F(A) mean a connected fort containing r is disjoint from A. All three are hereditary. Write PF and QF for the intersections. A rooted profile records the minimum size of an inclusion-maximal member of a family among root-excluding sets with given status (Q,F); a dash means there is no such maximal member. The exact profile certificate in the same script is:

| Family | Status (0,0) | (0,1) | (1,0) | (1,1) in H | (1,1) in H' |
|---|---:|---:|---:|---:|---:|
| P | 5 | 5 | - | - | - |
| Q | - | - | - | 3 | 4 |
| PF | - | 4 | - | 4 | 4 |
| QF | - | - | - | 3 | 4 |

The first three columns are identical for H and H'. Here each maximality test excludes r from possible additions. For an independent check Q(A) is equivalent to a not belonging to cl((A-a)+r) for every a in A, and F(A) iff r is not in cl(A). Both equivalences are verified on every root-excluding mask. No minimal-fort shortcut is used: a smaller contained fort need not contain the designated private vertex.

For completeness, the following gluing argument is [Agent27's rooted fort theorem](independent-fort-gluing-review-agent27.md), specialized to these profiles. In a one-vertex sum K of pieces K_i with common root r, connected forts avoiding r lie in a single piece and are precisely the root-avoiding connected forts there. A connected fort containing r restricts to a connected fort containing r in each piece; conversely such restrictions unite to a connected fort (outside neighbor counts are local). Consequently if r belongs to the irredundant set, maximality is equivalent to independently selecting a maximal QF set in each piece. Its minimum size is 1+sum of the QF minima.

If r is omitted and A_i is the selected set in each piece, irredundance requires P_i for all i and F_j for every j different from any i with Q_i false. The root can be added exactly when all Q_i and F_i hold. Given the other pieces, the family allowing an addition in piece i is P_i if all other F_j hold and Q_i otherwise, intersected with F_i if any other Q_j fails. Thus for an omitted-root maximal set every A_i is maximal in that local family, and at least one of the global Q,F flags fails.

Suppose there are h copies of H and p copies of H', with h+p=N>=2. Root included gives size 1+3h+4p. For root omitted, exhaust the status cases:

* If all F_i hold, at least one Q_i fails. With exactly one failure, the failing piece has a P-maximal (0,1) set of size at least 5, and all others have PF-maximal (1,1) sets of size at least 4; total at least 4N+1. With at least two failures, all pieces use PF, and all nonempty profile entries are 4. Total at least 4N, attained by choosing a PF-maximal (0,1) set in each piece.
* If exactly one F_i fails, the other pieces must have Q true. The failing piece uses P and hence has (0,0), size at least 5. Each other piece uses QF, with minimum 3 for H or 4 for H'. This yields a total of at least (3h+4p)+1 (or +2 if the failing piece is H), which cannot beat the root-included minimum.
* If at least two F_i fail, all Q_i must hold (a false Q would demand all other F true). All pieces with false F use Q because another F fails and all other Q are true; no Q-maximal set of status (1,0) exists. Impossible.

It follows that for N>=2 the exact value is

    z(K)=min(1+3h+4p, 4(h+p)).

In particular, for any integer t>=1 take t+1 copies of H glued at their root 5. The graph is connected, with 1+9(t+1) vertices. It has z=3(t+1)+1=3t+4. Subdivide edge 01 once in each of t different copies, leaving one H unchanged. The resulting connected graph has z=min(1+3+4t,4(t+1))=4t+4. Thus the increase is exactly t, attaining the general bound for any number of subdivision operations. No enumeration on the growing family is required; the finite ten- and eleven-vertex profiles plus the analytic gluing theorem establish the result for all t.

These results disprove full subdivision invariance, including any universal absolute bound on the increase over arbitrary subdivisions. The later [unbounded decrease theorem](subdivision-decrease-agent50.md) proves a decrease m−1 after just one subdivision (2m+1→m+2), so no finite universal lower bound exists; subdivision is neither increasing nor decreasing. They are consistent with the previously proved delta(H)<=z(G')<=Z_+(H) and complete multipartite special case. Original Q3.22 status and count unchanged.
