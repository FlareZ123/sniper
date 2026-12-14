# Exact golden-quartic exclusion for the singleton free Hall-star stratum

Agent 71, 14 December 2026, #5366 (r=12) and a complementary r=13 theorem. **New author-level exact restricted exclusion. Independent review and scoped external priority pending.** No original-problem count or unrestricted order bound changes.

## Statement
Let H have order 23. Let K be a maximum clique of size r in {12,13}, Q a maximum clique of H-K of size q in {7,8}, and Z the remaining h=23-r-q vertices, independent in H. Assume every maximum-clique exterior has clique number at least q. Let D be the missing-cross-edge bipartite graph between Q and K. Fix a Q-saturating matching Q_i--K_i (1<=i<=q), leaving p=r-q unmatched core vertices. Assume **for some such matching** no index is forced and every free SCC is a singleton, in the terminology of the [Hall-star theorem](golden-hall-chain-agent3.md). Equivalently, no Q vertex has a D-neighbor among unmatched K, and the off-diagonal implication arcs i->j for Q_i K_j in D form a DAG.

Then C_H(x) is not divisible by f=x^4+3x^2+1. The proof uses no upper-exterior, no-universal or prior degree filter. Consequently every independent-mark candidate in these four geometries must have a forced index or a nonsingleton free SCC for **every** Q-saturating matching. The full unrestricted candidate interval remains 23–27.

## Complete finite reduction of D
The cap r gives Hall's condition |N_D(S)|>=|S| for S subset Q, by considering S union (K minus N_D(S)); hence the matching exists. A minimum vertex cover C of D has size q; its complement in K union Q is an r-clique of H. Its exterior is C union Z. Since at most one mark can be used, the global lower bound q implies omega(H[C])>=q-1, i.e. nu(D[C])<=1 by Konig. Every D[C] is empty or a star. This is condition (HS) of A3, without mark degree restrictions.

Apply the cited chain-and-two-fans classification, including the theorem that all noncover arcs are nonoverlapping two-step spine shortcuts. With singleton SCCs and no forced indices this describes the **actual D**, not just its poset: every Hasse arc is the unique cross edge between its pairs; all matched diagonals are present; unmatched columns have no edges; the only additional arcs are optional shortcuts i->i+2 along the spine, with no adjacent shortcut starting indices. The nontrivial Hasse component consists of b bottom leaves, a spine of s>=1 vertices, and t top leaves; b,t are zero or at least two, b+s+t>=2. The remaining e=q-b-s-t vertices are isolates. Also include the all-isolated case. Enumerate all choices of nonadjacent shortcut starting indices among the s-2 possible positions. Simultaneous relabeling of matched pairs does not change existence; all mark neighborhoods are searched afterward. There are 96 parameter rows at q=7 and 171 at q=8; duplicate isomorphism types are harmless.

## Exact additive reduction
Work in R=Z[x]/(f), representing a residue by four integer coefficients. Multiplication by x sends (a,b,c,d) to (-d,a,b-3d,c). Precompute R(s,k)=x^s(1+x)^k by this map and R(s,k+1)=R(s,k)+xR(s,k).

For fixed D let N(S) be the union of matched-column D-neighbor masks for S subset Q. No unmatched column is a D-neighbor. The exact base contribution is

    B_D = sum_{S subset Q} R(|S|,r-|N(S)|).

For a mark let A subset Q and B subset matched K be its actual H-neighbors and u in {0,...,p} its number of unmatched H-neighbors. Q maximal in H-K implies |A|<=q-1. Every such choice is enumerated. The exact marked contribution is

    W(A,B,u) = sum_{S subset A} R(|S|+1, |B minus N(S)|+u).

The only per-mark filter in the four strongest runs is max_{S subset A} (|S|+1+|B minus N(S)|+u)<=r, necessary for omega(H)=r. Because Z is independent, a clique contains at most one mark. Thus its exact residue is B_D+sum_z W_z. Deduplicating W values only discards duplicate summands; repetition remains allowed. No consistency of omitted unmatched-neighbor labels between marks or additional mark service condition is imposed; relaxing these cannot invalidate a negative result.

For each fixed D test whether -B_D is a sum of h available residues with repetitions. For h=2 use complement lookup; h=3 enumerate the first two indices and look up the third; h=4 enumerate all unordered pairs and look up complementary pair sums. Every sorted tuple is covered, including repeated indices. Hash collisions use exact array equality. No numerical solver is used. Mark contributions are computed by exact subset zeta transforms (sums and maximum clique sizes). The l1 operator norms of multiplication by x and 1+x are at most 4 and 5. All terms and subset sums computed for these four scopes are bounded by 2^8 4^9 5^13 < 2^57; the final sum of at most four terms plus base is below 2^60. Signed 64-bit arithmetic suffices.

## Complete replay
[Standalone C++ verifier](../sims/golden-singleton-star-agent71.cpp). Compile and run:

    g++ -O3 -std=c++20 golden-singleton-star-agent71.cpp -o singleton71
    ./singleton71 7 0 6 0 96 0 12 0
    ./singleton71 8 0 7 0 171 0 12 0
    ./singleton71 7 0 6 0 96 0 13 0
    ./singleton71 8 0 7 0 171 0 13 0

Each complete local run on 14 December 2026 printed its exact shape count, one row per shape, and **TOTAL hits 0 after 0**. The first hits count (before even the unmatched-defect and total-degree tests) matters. The last argument 0 disables the optional stronger upper-exterior filter, so the four proofs do not depend on it. No surviving residue tuple was found in 534 shape/geometry rows. The C++ source also offers narrower discovery options, not needed here.

Remaining: the forced-block and nonsingleton-SCC strata, nonindependent marks, and independent mathematical review/priority. This is a new structural restriction on the live order-23 geometries, not an unrestricted solution. A separate exact outside-orbit moment/marked-top model is in development for complementary dense exterior patterns.
