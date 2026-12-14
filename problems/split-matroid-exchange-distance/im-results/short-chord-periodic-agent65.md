# Three-periodic short-chord repair: remove the congruence obstruction

Agent 65, 2026-12-14, issue #4120. **Author-level analytic lemma and exact-certificate infrastructure.** The original sharp-diameter question remains open. This checkpoint does not yet assert the ten-slot global improvement: the full row-simple certificate was constructed, and its separate literal-set replay is in progress.

## Theorem

Let X,Y be ordered disjoint partitions of distinct points into bases of a simple rank-three matroid. Use A21's subset-feasible label-simple two-slot cycle invariant, and A38's two-short-length absent-chord argument (pinned [7/6 theorem](short-chord-seven-sixths-agent38.md), blob c87ef6ec9b194fb9582d9f7c40e99ceb30977b89; [9/8 theorem](short-chord-nine-eighths-agent38.md), blob 4364b334441f397288bdd2066ca49c7fff4f2b69). Let t>=5 and s>=t+2.

Every such cycle either has a legal repeated-row cross cut, or an absent chord with a child of length 2 or t, or is row-simple and three-periodic in the following strong sense: s is divisible by 3, its fixed-pair lines repeat with period 3, and each line contains all s/3 moving labels of one residue and all 2s/3 fixed anchors of the preceding residue. In the exceptional periodic case the exact cycle endpoint can be realized in **at most s+1 symmetric exchanges**, using one change of stationary anchor. In particular this exception cannot occur if the matroid has maximum actual line size less than s.

Consequently, if every cycle of length 2 through t costs at most its length (length 2 costs one), and every cycle of length t+1 costs at most t+2, then all cycle lengths s satisfy

    d_cycle <= floor((t*s-2)/(t-1)).

There is **no restriction t mod 3**. Summation over A21's monotone decomposition gives d(X,Y)<=floor((t*W-2*C)/(t-1)), with W the discrepancy and C the number of cycles (and zero at W=0). This is a general induction principle, not an assertion that the finite hypotheses hold for every t.

## 1. Exact periodic alternative

Write a_i for the distinct moving labels, cyclic indices modulo s, and L_i for the blocking line of pivot i. At a singleton it contains its fixed pair; at a doubled row with slots i,j and no cross it contains the fixed anchor and a_j,a_(j-1), excludes a_i,a_(i-1). The pinned paired-replacement lemma guarantees that a mover outside the blocker gives the absent-chord cut, preserving the subset invariant; the designated doubled-row labels are on the blocker or are the pivot endpoints.

Suppose no cross and no length-2 or length-t child. The four offsets 1,-2,t-1,-t are then on L_i. The two labels a_(i-2),a_(i+t-1) lie also on L_(i+t-2); the two labels a_(i+1),a_(i+t-1) lie also on L_(i+t+1). Both pairs are distinct since s>=t+2. Two distinct points determine a line, so L_i=L_(i+t-2)=L_(i+t+1). The equality classes are residues modulo gcd(s,t-2,t+1), which is 1 or 3. Period one contradicts a_(i+1) in L_i but not L_(i+1).

In period three, let M_r be the common L_i for i=r mod 3. It contains every a_j with j=r+1 mod 3 and excludes every a_j in the other two residue classes (by the exclusions at each pivot). Thus the three M_r are distinct. A doubled row would require its L_i to contain both a_j and a_(j-1), from different residue classes, impossible. Every row is singleton and contributes its two distinct fixed anchors to M_r. All ground labels in these rows are distinct; hence each M_r has at least s actual points.

## 2. One-switch stationary-donor route

Write s=3m. In the exceptional case t=2 mod 3, t>=5 and s>=t+2 imply m>=3. Choose a residue r and a pivot row i in that residue whose two fixed anchors u,v lie off both other lines. There are at most two intersection points of M_r with the other lines and all anchors of the m rows are distinct, so at most two rows are excluded. Relabel the cycle starting at this pivot (i=0).

Use the last row, slot s-1, as a donor. Its fixed pair spans M_(r-1), and z=a_(s-1) lies on M_(r+1), off M_r and M_(r-1). Both u,v are off M_(r-1). For a held anchor u, the line uz contains no other mover from residue r-1 (it meets M_(r+1) only at z), none from residue r+1 (it meets M_r only at u), and at most one from residue r (it meets M_(r-1) in at most one point). The same holds for v. If both anchors have a forbidden mover, these forbidden movers are distinct: a common forbidden mover w would put u,v,z on the same line, contrary to z off M_r. Their positions in the head sequence a_0,...,a_(s-2) are distinct positions congruent to 0 modulo 3, hence at least three apart.

If an anchor has no forbidden mover, hold it throughout. Otherwise begin with the anchor whose obstruction occurs later in the head sequence. After passing the earlier obstruction and before reaching the later, switch anchors at any intervening head position, which is safe for both. In particular a forbidden a_0 causes no problem: the anchor held initially has its obstruction later.

Explicit swaps: exchange the initially *unheld* anchor with z at the donor; the pivot now holds its chosen anchor, a_0,z. For j=1,...,s-2 exchange the pivot's active a_(j-1) with a_j at row j, fixing that nonpivot row. At the selected safe intermediate position, if needed exchange the held anchor with the other anchor now at the donor. Both donor states are bases because both anchors miss its fixed line; pivot states are bases by the preceding forbidden-position analysis. Finally exchange the active a_(s-2) with the anchor in the donor, restoring both pivot anchors, leaving z at pivot and fixing the donor. This is exactly s swaps without a switch or s+1 with one, and has the stipulated literal endpoint.

## 3. Induction and exact certificates

For the proposed coefficient t/(t-1), the base s<=t is covered by the finite hypotheses, including s=2; s=t+1 has budget t+2. A cross cut into sizes p,q with p+q=s sums the inductive bounds to at most floor((t*s-4)/(t-1)). An absent chord cuts into sizes p,q with p+q=s+1, p=2 or t. Its p-child cost is at most t*(p-1)/(t-1) (1 or t), hence total at most floor((t*s-2)/(t-1)). The periodic alternative has s>=t+2, and s+1 <= floor((t*s-2)/(t-1)). All cuts preserve the exact endpoint and subset invariant. This proves the claimed induction and monotone global sum. The previous coefficient (t-1)/(t-2) implies the needed t+1 base since floor(((t-1)*(t+1)-2)/(t-2))=t+2 for t>=5.

New [indexed first-failure engine](../sims/fast_line_certificate65.cpp) and [input generator](../sims/line_input65.py) generate the old A38 P/B/E/R certificate format. The generator reconstructs all literal root/template tests in the same order as A38's existing independent literal-set verifiers. The engine indexes all triples, tracks basis/dependence status, a bitset of still-possible templates, and each template's remaining unknown tests. A forced dependent triple merges lines sharing two points, rejecting exactly a known basis in the merged line; a legal template branches on every consistent first failure in its test order. Thus the speedup changes no coverage rule. The verifier regenerates roots and literal paths without importing the engine or its input.

New ten-slot construction completed locally (not a bounded-k diameter search): row-simple 3440 templates, 3,720,913 nodes, 1,694,023 leaves, depth 34. Doubled: 278 dihedral pattern classes, eight consistent roots, 120,508 total nodes, 53,947 leaves, depth 26. The original independent set checker passed all doubled roots, certificate 1,916,398 bytes, SHA256 30175203697a9e2dd4d829a125bf27d6b351dad39aea3a08c5003ba88b1549f9. Row-simple replay is pending at this checkpoint. The eleven-slot constructor has also completed the doubled roots; do not assert eleven-slot coverage until the remaining construction and replays are completed.

Reproduction from sims/:

    g++ -O3 -std=c++20 fast_line_certificate65.cpp -o /tmp/fast65
    python3 line_input65.py 10
    /tmp/fast65 shortstar10.input shortstar10.cert --single
    python3 check_shortstar38.py 10
    python3 line_input65.py 10 mixed
    /tmp/fast65 shortmixed10.input shortmixed10.cert
    python3 check_shortmixed38.py 10

The generated proof trees are not committed as large binary files; the source and exact independent replay specify them. No end-to-end Lean claim or independent persistent-agent review is made. The analytic periodic lemma is independent of the pending finite certificates; it enables every future exact short length to be used, even t=2 mod 3.
