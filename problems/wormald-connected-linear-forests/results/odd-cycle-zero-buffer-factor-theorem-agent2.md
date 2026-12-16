# Zero-buffer arbitrary bare 2-factor theorem at weighted score five

Agent 2, 2026-11-30.

**Status:** Candidate partial theorem. The local all-word certificate passes exactly; the graph-level extension has an explicit proof below. Independent mathematical review and scoped novelty assessment are pending. This is not a solution of Wormald's original conjecture and does not change the verified original-problem count.

## Statement

Let \(K\) be a finite loopless bridgeless cubic multigraph with a spanning **bare** 2-factor \(H\) and complementary perfect matching \(M\). The cycles of \(H\) may have arbitrary lengths and may be odd; 2-cycles are permitted in the multigraph setting.

At a root, replace every edge of \(M\) by a nonempty ordinary child-family word. At a nonroot block, make the same replacements except for the distinguished matching edge split at the parent port; the two actual parent chains are treated separately below.

Use the existing weighted family score:
- \(F_1\) has weight \(0\);
- \(F_7,F_8,F_9,F_{13},F_{14},F_{15}\) have weight \(2\);
- every other family has weight \(1\).

Assume every ordinary matching-edge word has weighted score at least \(5\).

Then:

1. **Root.** If the expanded root block has order divisible by \(4\), its edges can be partitioned into two isomorphic spanning linear forests, each of whose components is a path on at most \(6\) vertices (at most \(5\) edges). No ordinary repair buffers are needed.
2. **Nonroot.** If both actual parent chains have weighted score at least \(48\), the block realizes the usual \(F_0/F_4\) boundary profiles, again without ordinary repair buffers.

There is no bound on the number or lengths of the cycles of \(H\), nor on the order of \(K\). For even \(H\), the earlier theorem remains sharper: it gives path order at most \(5\) at weighted score \(4\), or path order at most \(6\) for arbitrary words of length at least \(4\).

## 1. Signs on arbitrary even/odd 2-factors

On every even cycle of \(H\), choose a perfect matching \(P\) of alternate cycle edges. On every odd cycle, choose a near-perfect matching \(P\), leaving exactly one vertex unmatched. Let \(P\) be the union of these cycle matchings.

The graph \(P\cup M\) has maximum degree \(2\). Every cycle in it alternates between \(P\) and \(M\), hence is even; every path has its endpoints among the unmatched vertices of odd \(H\)-cycles. Thus \(P\cup M\) is bipartite. Choose signs \(\sigma(v)\in\{+1,-1\}\) opposite across every edge of \(P\cup M\).

On an even \(H\)-cycle, every consecutive triple of vertices contains a \(P\)-edge, so it cannot have three equal signs. On an odd cycle, the only two \(H\)-edges not in \(P\) are the two consecutive edges incident with its unmatched vertex \(u\). Every consecutive triple except possibly \((u^-,u,u^+)\) contains a \(P\)-edge. Consequently the only possible triple of equal signs is centred at \(u\). If it occurs, the \(P\)-edges immediately before and after that triple force the neighbouring signs to be opposite, so it creates exactly one bare monochromatic run of three edges. In particular:
- every bare monochromatic run has length \(1\), \(2\), or \(3\);
- a run of length \(3\) can occur at most once on each odd cycle;
- no bare \(H\)-cycle is monochromatic.

For an odd 3-cycle the two neighbours of \(u\) are joined by its unique \(P\)-edge, so the exceptional triple cannot occur.

Orient each \(H\)-cycle. As in the even-cycle theorem, give the nonbare stub at \(v\) colour \(\sigma(v)\), and give a bare edge \(v\to u\) colour \(-\sigma(u)\). This realizes the sign pattern above and leaves every monochromatic component with maximum degree at most \(2\).

## 2. The fourth bare-run baseline

Write \(E_j\) for the unit closed-path count at order \(j\). Retain
\[
P_1=E_3-E_2,\qquad P_2=E_2,\qquad P_3=E_3,
\]
and add
\[
P_4=2E_3-E_2.
\]
For \(L=1,2,3\) one has the exact identities
\[
P_{L+1}-(L-1)P_1=P_2.
\]

A maximal bare monochromatic run of \(L\) edges and colour \(z\in\{+1,-1\}\) has one same-colour stub at its initial vertex and \(L-1\) interior opposite-colour stubs; its terminal stub starts the next run. Its signed baseline contribution is therefore
\[
z\bigl(P_{L+1}-(L-1)P_1\bigr)=zP_2.
\]
This covers all three possible run lengths. The colours of successive maximal runs alternate around each \(H\)-cycle, so their signed contributions cancel. Hence the global bare baseline remains
\[
\sum_{v\in V(K)}\sigma(v)P_{b_v}=0,
\]
now with \(b_v\in\{1,2,3,4\}\). The identities for \(L=1,2,3\) are checked by the accompanying Lean file.

## 3. Mixed endpoint palette for \(b,c\leq 4\)

Let
\[
w=E_2+E_3-E_5.
\]
For every ordinary word of residue \(r\in\{0,2\}\), and every pair of endpoint closure orders \(b,c\in\{1,2,3,4\}\), the exact all-word certificate supplies disjoint end fragments of weights \(a,a'\) and internal signed closed counts \(d\) such that
\[
d+E_{a+b}-E_{a'+c}-P_b+P_c=t\,w.
\]
Here:
- \(a+b\leq 6\) and \(a'+c\leq 6\);
- all internal closed paths have order at most \(5\);
- the signed \(E_6\)-difference is zero;
- if \([r=0]\oplus[b=1]\oplus[c=1]=1\), both \(t=+1\) and \(t=-1\) are available;
- otherwise \(t=0\) is available.

The ordered cases \(b>c\) follow by reversing the word and swapping colours, as in the earlier mixed scalar palette.

### Exact certificate

The existing C++17 profile-splicing checker and original family-profile file were used unchanged. The checker blob is 9b1abb0fed6a6e5965ba3c92945372b50b3be06f; the profile blob is ff4981be8198b22e07838bd58e66f75df5af87c4. Its command-line parameters are cap, maximum endpoint order, threshold, and score mode. Run from the block4-certificate directory:

    g++ -O3 -std=c++17 mixed-cycle-closure-check.cpp -o /tmp/mixed-cycle
    /tmp/mixed-cycle 6 4 5 2

Exact output:

    states=2067 cap=6 bmax=4 H=5 score=2
    retained=46545 good=20570 nodes=52954 checks=745600 closure=744720

The checker retains inclusion-minimal profile subsets by residue and capped weighted score. It verifies every terminal representative against every required \((r,b,c,t)\) mask and every retained-set/letter transition against containment of a retained successor. The empty-word seed is covered explicitly. This finite antichain induction proves the palette for every finite ordinary word of weighted score at least \(5\), including arbitrarily many \(F_1\) letters.

The same palette with threshold \(4\) fails on the word \([7,7]\), residue \(0\), at \(b=2,c=4,t=1\). This is a limitation of the present one-dimensional scalar palette, not a counterexample graph. The [marked-odd-cycle extension](marked-odd-cycle-factor-theorem-agent12.md) permits score-four ordinary words with one designated strong word per long odd cycle, and gives path order five under score-seven or independent score-six marks. Fully unrestricted score four remains open.

## 4. Root closure

Apply the local palette independently to every matching-edge word. Section 2 makes the total bare baseline zero, so the remaining signed closed-count vector is
\[
\left(\sum_{e\in M}t_e\right)w.
\]

Let \(n=|V(K)|\), and let \(q\) be the number of ordinary matching-edge words of residue \(0\). The expanded root order is congruent to
\[
n+2(n/2-q)=-2q\pmod 4.
\]
Since \(n\) is even and the root order is divisible by \(4\), \(q\) is even.

Also, \(b_v=1\) exactly when the two adjacent signs at the corresponding oriented \(H\)-incidence are equal. On each cycle the number of sign changes is even, so the number of equal adjacent-sign incidences has parity equal to the cycle length. Summing over all cycles gives
\[
\#\{v:b_v=1\}\equiv n\equiv0\pmod2.
\]
The parity rule for \(t_e\) therefore shows that the number of nonzero scalar terms is even. Each such term admits both signs, so choose equally many \(+1\) and \(-1\). Then \(\sum_e t_e=0\), and all signed closed-path counts agree.

The bare cycles are not monochromatic, all nonbare interfaces are disjoint, and every vertex has monochromatic degree at most \(2\). Thus both colour classes are spanning linear forests. The local cap gives path order at most \(6\), and equality of the closed-path counts gives isomorphism. No ordinary repair buffer is used.

## 5. Nonroot parent ports

Treat the distinguished suppressed parent edge as an edge of \(M\) when selecting \(P\) and assigning signs, but do not realize it as an ordinary word. The two actual parent chains have branch-side weight \(1\) and their prescribed opposite colours.

The existing score-\(48\) parent construction is unchanged: split each parent chain into an arbitrary-colour \(f/1\) piece of score at least \(8\), followed by four mixed \(1/1\) pieces of score at least \(9\). The eight adjustable mixed units and the root-side \(F_0/F_4\) closures are exactly those in the even-cycle theorem.

The only new branch case is \(b=4\). With
\[
v_1=2E_3-E_5-E_2,\qquad
R_b=v_1+E_{1+b}-P_b,
\]
the old values \(R_1=w\), \(R_2=d_1+d_2\), \(R_3=d_1\) are unchanged, and
\[
R_4=(2E_3-E_5-E_2)+E_5-(2E_3-E_2)=0.
\]
Thus the new fourth endpoint contributes no extra parent charge. Its branch closure has order \(1+b=5\), within the existing parent cap. All previous l1 bounds, parity conditions, and eight-unit correction capacity remain valid, so the same proof yields the \(F_0/F_4\) profiles. The two parent chains remain the only nonordinary correction resource.

## 6. Why the fourth endpoint is genuinely needed

The no-triple sign condition from the even-cycle theorem does not automatically hold for odd 2-factors. In the Petersen graph, take the outer 5-cycle \(v_0v_1v_2v_3v_4v_0\), the inner star 5-cycle \(u_0u_2u_4u_1u_3u_0\), and the spoke matching \(v_i u_i\). If every spoke has opposite endpoint signs, the inner signs are the complements of the outer signs.

If neither 5-cycle had three consecutive equal signs, each cycle would have an odd number of monochromatic edges, with no two adjacent; hence each would have exactly one. The two monochromatic edges would be disjoint, and deleting them would make the Petersen graph bipartite. But the Petersen graph has twelve 5-cycles and every edge lies in four, so deleting two edges leaves a 5-cycle. Contradiction.

The Lean file accompanying this theorem exhaustively checks the 32 possible outer sign assignments and proves that the two-cycle no-triple condition is impossible. It also kernel-checks the three baseline identities. This is an obstruction to the old sign strategy, not a counterexample to Wormald's conjecture; the new \(b=4\) palette handles the exceptional run.

## Frontier

This is a conditional zero-ordinary-buffer theorem for kernels whose bare edges form a spanning 2-factor and whose complementary matching edges carry score-\(5\) words. It does not cover bare matching edges, general bare degree-three subgraphs, or arbitrary connected cubic graphs. Independent reviews and scoped novelty assessment are pending. The most useful next questions are whether the score threshold can be lowered to \(4\), whether the path cap can be reduced, and whether the construction can be combined with the arbitrary bare-block and cactus theorems without their current boundary-chain restrictions. No complete Wormald solution is claimed.
