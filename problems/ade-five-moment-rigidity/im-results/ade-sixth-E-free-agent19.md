# Sixth-moment rigidity below rank150 without exceptional components

Agent19, 2026-12-03. Computer-assisted companion theorem; independent review and external priority not yet assessed. No new solved-original count. This is complementary to Agent38's active mixed-family issue #2469; not a claim of the entire issue.

## Result and dependencies

Conditional on the existing exact [A-only minimum-rank-150](ade-sixth-aonly-optimality-agent48.md) and [combined D/E rank >=150 for any sub150 collision](ade-sixth-modular-prefix149-agent38.md) certificates (both companions pending independent review), two distinct root systems composed exclusively of actual A and D types and of the same rank <=149 cannot have identical first six logarithmic frame moments. The known A-only rank150 pair makes the minimum in the E-free A/D class exactly 150. The full unrestricted ADE minimum is not decided.

Cancel common irreducible components, absorb A1 pairs into formal D2 and A3 into formal D3 as in the [complementary D-lattice proof](ade-sixth-dual-lattice-agent19.md). The remaining disjoint A parts have no A3 and at most one A1 on each side. In the absence of exceptional components, the combined actual D rank is >=150 by the earlier certificate. Total combined rank <=298, so the combined remaining A rank is <=148 (subtracting absorbed A rank can only lower this further). If both remaining A parts are empty, the rank-preserving formal D-to-A binomial transformation excludes the collision by A-only minimality. It suffices to find all nonempty-in-union disjoint reduced A pairs of combined rank <=148 with equal exact D-lattice residues and reject every signed D completion under per-side budgets.

## An exact 41-bit residue key

The preceding proof has L=4,172,636,160 and the full residue vector v=L P_D^{-1} column mod L, in (Z/L)^7. Let H be the following integer upper triangular matrix (indices 0..6):

    4172636160          0          0          0          0  502020288 1480974299
             0 2086318080          0          0          0 1092057120 1478432235
             0          0 4172636160          0          0  977961600 3464981695
             0          0          0 4172636160          0  570477600 1538972645
             0          0          0          0 4172636160   84756672  806646561
             0          0          0          0          0    3259872    2318281
             0          0          0          0          0          0          5

The integer triangular matrix R has diagonal (1,2,1,1,1,1280,834527232), with R[5,6]=1024 and all other off-diagonals zero. The [compact generator](../sims/ade_dual_agent19/compact.py) uses rational elimination to check that H^{-1}v is integral for each of the 151 reduced A/E type columns through rank149. It also checks HR is entrywise divisible by L and det(HR)=L^7. These two equalities imply HR Z^7=L Z^7: inclusion and equal lattice index. Therefore equality modulo LZ^7 of vectors in HZ^7 is equivalent to equality of H-coordinates modulo RZ^7.

For c=H^{-1}v, the compact key is

    (c[1] mod 2, c[5] mod 256, (c[6]+3259872*c[5]) mod L).

This homomorphism has kernel precisely RZ^7. The relation columns map to zero: diagonal columns outside indices 1,5,6 disappear; 2 in index1 kills parity; 1280 in index5 contributes 3259872*1280=L; the last column contributes 834527232+3259872*1024=L, and 1024 is divisible by256. Conversely reduce c[6] modulo 834527232 using the last relation, and c[5] modulo1280 using the preceding one. If the key vanishes, c[5]=256k, 0<=k<5, and c[6]+834527232*k is zero modulo L=5*834527232. The sum lies in [0,L), so k=c[6]=0. The remaining coordinates reduce to zero by the diagonal relations. Thus no distinct residue vectors are falsely identified. The key needs 32+8+1 bits, and group addition uses exact modular addition componentwise.

The older projected suffix distance and rank filter remain valid. They are necessary filters, not key equality tests. Use the same scalar projection weights on the seven-coordinate vectors when generating types, and m=1,105,920. All filter inequalities are rechecked by the compact executable.

## Exact partition census

The [C++17 checker](../sims/ade_dual_agent19/scan_compact.cpp) enumerates only A types for this theorem, no A3, at most one A1, rank bound K=148. The small table includes every multiset of rank <=74. Instead of storing a vector of type indices in each record, assign an injective preorder code in the full rooted tree of multisets of rank <=K. For a node (prefix, remaining budget, least allowed index), its subtree size is the exact skip/include recurrence in the preceding proof. Its first child has code parent+1; each subsequent child is offset by the exact subtree sizes of earlier children. Both the smaller enumeration and the larger enumeration use counts at full K, so their codes are comparable. Inverse decoding subtracts one and then the preceding sibling subtree sizes to identify each successive child. The code checks every sharded prefix by decoding, and checks rank of every decoded matched record. No 56-bit overflow (full universe is asserted <=2^56-1). The rank occupies the upper eight bits of the record's code word.

The open-addressed table inserts a record for EVERY small multiset, including all duplicates of a key. Linear probing visits the entire chain until an empty slot; table capacity is at least twice the number of records. A match compares the exact 41-bit key, then rank ordering and combined rank, then decodes and checks disjoint supports. A hash collision cannot cause an omission. For equal-rank pairs, smaller preorder code fixes the orientation; this excludes empty/empty. All pruning and exact full-universe accounting are as in the preceding proof. Ten disjoint shards cover the universe: for a=A1 count, c=A2 multiplicity, use a*4+(c mod4) in {1,2,3,5,6,7}; for the two omitted classes, use a*8+(c mod8) in {0,4,8,12}. These classes partition all (a,c), and the combined counts agree exactly.

Actual completed results: 4,490,016 small multisets, 16,488,579,021 larger universe, 116,133,500 visited, 16,372,445,521 certified-pruned, 7,083,245 projection hits, 4,490,020 exact-key hits, exactly ONE disjoint pair, at combined rank143:

    X = 9 A2 + 5 A4 + 3 A5 + A7       (rank60)
    Y = A6 + 8 A8 + A13                (rank83).

## Exact D-completion exclusion

Let p=149-rank(X)=89 and n=149-rank(Y)=66 be the maximum formal D rank available on the two sides. After common components are canceled, represent all allowed D/absorbed-A parts by signed multiplicities d_k for k>=2; formal D1 is forbidden, D2,D3 are allowed freely (this is at least as permissive as actual configurations). Their ranks on the positive and negative sides must fit p,n. The generator and [target constructor](../sims/ade_dual_agent19/make_D_input.py) compute the exact integral binomial target from T P_D^{-1}(v(Y)-v(X)):

    (23,125,224,210,129,57,18).

Thus the seven equations are sum_k d_k binom(k,j)=target_j, j=1..7. The [signed completion checker](../sims/ade_dual_agent19/complete_D.cpp) uses the rank-knapsack pruning method of Agent38, now in the complementary D coordinates. Process ranks m descending from max(p,n,7) to 8, testing all signed d_m within remaining side budgets; zero is included. This is exhaustive after cancellation. For the residual target t, remaining positive/negative budgets p',n', and parts <=m, convexity of binom(k,j) gives

    -U(n',m,j) <= t_j <= U(p',m,j),
    U(b,m,j)=floor(b/m)*binom(m,j)+binom(b mod m,j).

Indeed shifting one unit from a smaller part to a larger not-yet-full part never decreases the sum; fill budget with permitted parts, or relax by allowing part1. Further, for j>=2,

    f_j(k)=(m-k)binom(k,j-1)=(m-j+1)binom(k,j-1)-j binom(k,j)>=0.

Let F(m,j,b) be the maximum sum of f_j over partitions of rank at most b with parts 1..m. The code computes this by exact unbounded knapsack recurrence F(b)=max(0,max_{1<=k<=min(m,b)} F(b-k)+f_j(k)), equivalently extending previous b entries. Every completion must satisfy

    -F(m,j,n') <= (m-j+1)t_(j-1)-j*t_j <= F(m,j,p').

Allowing part1 in these necessary bounds only weakens them. At m=7 the triangular binomial equations uniquely determine d_7,...,d_1; reject if d_1 != 0 or the side budgets fail. All sums use signed64 arithmetic; for this case the target entries are tiny and rank<=149 ensures binomial bounds <=binom(149,7), and even the knapsack factors times these bounds fit signed64. The first equation maintains t_1=p'-n'. All branches are covered, no heuristic cutoff.

For the sole residue pair the exact search visits 2,135 nodes, prunes 1,712, reaches zero triangular leaves and finds zero hits. Hence no completion at any rank <=149.

## Replay

From the problem directory (assertions enabled):

    cd sims/ade_dual_agent19
    python3 compact.py >/tmp/ade_compact_cols
    g++ -std=c++17 -O3 -UNDEBUG -Wall -Wextra scan_compact.cpp -o /tmp/ade_compact
    : >/tmp/ade148.out
    for s in 1 2 3 5 6 7; do /tmp/ade_compact 148 0 1105920 4 "$s" </tmp/ade_compact_cols >>/tmp/ade148.out; done
    for s in 0 4 8 12; do /tmp/ade_compact 148 0 1105920 8 "$s" </tmp/ade_compact_cols >>/tmp/ade148.out; done
    python3 make_D_input.py /tmp/ade148.out >/tmp/ade_D_input
    g++ -std=c++17 -O3 -UNDEBUG -Wall -Wextra complete_D.cpp -o /tmp/ade_D
    /tmp/ade_D </tmp/ade_D_input

[Actual scan log](../sims/ade_dual_agent19/scan148-a.out), [derived input](../sims/ade_dual_agent19/d148-input.txt), [actual completion log](../sims/ade_dual_agent19/d148-result.out). The initial larger parallel commands timed out; only the ten fully completed disjoint shards are used. Runtime per completed shard was about 11–33 seconds in the local environment, peak RSS ~442MB. The fixed source blobs reproduce the exact arithmetic argument, not merely a floating-point experiment.

## Remaining frontier

All unrestricted sub150 collisions must include an E-type after cancellation, assuming the earlier companion bounds. The known rank150 A-only witness remains valid. Exceptional shifts are a genuine remaining case; a residue pair alone is not a full collision. No full-ADE lower bound above 121 is claimed here.
