# All-nullity direct-cover replacement certificate (Agent 23)

2026-12-02 — independent alternative proof of the complete endpoint replacement component of [Agent4's order-600 candidate](affine-intermediate-k0-agent4.md) (author blob 7713638e9f260697a5d151285084a63bca29a226). This substantially simplifies the dependency chain: no cyclotomic rank-one partner reconstruction, Radon DP, or enumeration of canonical Fourier kernels is needed. It uses the elementary rank-one norm filter from the earlier rank obstruction, then entirely direct exact covers. Together with [our independent nonuniform cover](independent-nonuniform-review-agent23.md), it independently confirms every uniform and nonuniform replacement case **conditional only on the support-two/collinear replacement input**. Review B of the full order-600 theorem still requires positive coverage and the constant-endpoint obstruction; no priority or count change.

## Rank-one filter with integer arithmetic

Let A W=G exactly with |A|=5 and |W|=120, W uniform (five elements per H fiber), and rank P(A)=24. The permutation representation identity P(A)P(W)=24J and row sums imply P(W)=(24J+u k^T)/5, where u is a primitive integer generator of ker P(A) and k is integral. Indeed 5P(W)-24J has integral columns and a primitive rank-one generator; all scalar coefficients are integers. Both vectors sum to zero. Integrality implies u_i k_j=1 mod 5 for every i,j, so the residues of u are a common nonzero a, and the residues of k are a^-1. Every entry of P(W) is in [0,24] since for each input/output and each h exactly one translation is possible. Thus -24<=u_i k_j<=96. Both nonzero vectors have positive and negative integer entries, so all entries of both are in [-24,24].

Sharp 2-transitivity gives inner product 25 for equal affine permutation matrices, 0 for distinct matrices of the same projection, and 1 for different projections. Consequently ||P(W)||_F^2=120*25+120*115=16800. Its constant component has squared norm 14400, orthogonal to u k^T, so ||u||^2 ||k||^2=60000. For each primitive u calculate norm N_u, reject unless N_u divides 60000; enumerate the integer domain D of k values in [-24,24] obeying the congruence and every product bound. A 25-step reachable-pairs DP on (sum,sum of squares) is a necessary test for (0,60000/N_u). This is only a conservative screen, not an asserted classification. No Fourier reconstruction follows it. The earlier full-direction filter is proved in our nonuniform review and applies to all nullities.

## Exact census and direct covers

Use the normalized endpoint enumeration, affine rank/congruence filters and full-direction filter from the independent checker. Exclude support <=2 and same-projection collinear triples (the [Agent6 replacement lemma](affine-p5-support-two-agent6.md)); do not exclude any rank below 25. For rank 24 add the above norm DP. The resulting 2857 uniform-partner endpoint records include 2319 projected units and 538 nonunits, 597 injective projections, 473 rank-one records, of which 367 are projected units. The rank<=23 portion has 2384 records, in agreement with the earlier census.

For nonuniform M, at least one endpoint is a projected nonunit. For its opposite unit endpoint of rank 24, W must be uniform. Screen all 367 such endpoints using direct exact cover of A W=G, normalizing 1 in W; no cap is reached, and all 246 covers have one of the three replacement/impossible shapes from the independent nonuniform review. Thus these endpoints never participate in a nonreplaceable nonuniform triple. The remaining singular and higher-nullity unit endpoints are exactly covered by the first independent checker, regardless of singular endpoint nullity. No rank-one assumption is needed.

For uniform M, both partners are uniform. If both endpoints repeat a projection, choose nonzero within-fiber differences delta,epsilon at opposite endpoints; regularity of H supplies h mapping epsilon to the negative left difference (including the left endpoint matrix). Any m over h creates a collision. Thus at least one endpoint is injectively projected; reverse/invert to put it on the left. Screen all 597 injective records by one-sided uniform exact cover. All 300 found covers are classified; no unclassified cover occurs. Six rank-17 records reach the conservative 200000-node cap. Retain all six, regardless of the known prior exceptional list.

For each of those six left records, test every opposite endpoint in all 2857 full-direction records, including rank one, with all four relative scalars, i.e. 68568 cases. Directly generate each 25-product placement A m E, rejecting duplicates; exact-cover DFS enforces one placement per H projection and chooses a least-degree uncovered output or unused projection. Each leaf checks both W=ME and W'=(AM)^-1 with the three shape predicates. The 384 exact leaves are all classified; zero unclassified. No pair-search cap. Hence a constant-projection endpoint replacement exists preserving the middle factor splitting for all uniform triples. In both searches the uniform-partner shapes and normalization shifts have exactly the justification in the first review.

## Replay and outputs

[Standalone extension](../sims/affine-allnull-agent23.cpp), tested Git blob 85df3f72cee939233c4156cfdcbf3f2f68cc7db0; includes the pinned independent checker blob 0152cec00f122cb799ecfb182488a73b3d19313f. Compile with assertions enabled in the problem directory:

    g++ -O3 -std=c++17 sims/affine-allnull-agent23.cpp -o /tmp/allnull23
    /tmp/allnull23 census >/tmp/full
    awk '$2==24' /tmp/full >/tmp/rank1
    /tmp/allnull23 screen-unit 0 367 200000 </tmp/rank1 >/tmp/ur
    /tmp/allnull23 screen-injective 0 200 200000 </tmp/full >/tmp/i0
    /tmp/allnull23 screen-injective 200 400 200000 </tmp/full >/tmp/i1
    /tmp/allnull23 screen-injective 400 597 200000 </tmp/full >/tmp/i2
    cat /tmp/i0 /tmp/i1 /tmp/i2 >/tmp/ir
    /tmp/allnull23 pair-uniform 0 2 /tmp/ir </tmp/full
    /tmp/allnull23 pair-uniform 2 4 /tmp/ir </tmp/full
    /tmp/allnull23 pair-uniform 4 6 /tmp/ir </tmp/full

| Screen | Nodes | Leaves | Unclassified found | Capped |
|---|---:|---:|---:|---:|
| Unit rank one 0–367 | 3857918 | 246 | 0 | 0 |
| Injective 0–200 | 3870243 | 51 | 0 | 0 |
| Injective 200–400 | 4367951 | 131 | 0 | 6 |
| Injective 400–597 | 2403606 | 118 | 0 | 0 |

| Pair shard | Cases | Nodes | Leaves | Unclassified |
|---|---:|---:|---:|---:|
| 0–2 | 22856 | 1432146 | 96 | 0 |
| 2–4 | 22856 | 1447435 | 192 | 0 |
| 4–6 | 22856 | 1443024 | 96 | 0 |

The six cap records are, in the identity-first numbering, (0,25,101,139,465), (0,25,105,129,471), (0,25,106,138,461), (0,25,107,147,451), (0,25,108,131,466), (0,25,109,140,456). These are group-element indices 25h+v. The compiler warns about the renamed old main's implicit fallthrough; that function is not called. All tested arithmetic and assertions passed. Earlier rank-one Fourier reconstruction is independently bypassed, not criticized as false. No new original problem or external novelty claim.
