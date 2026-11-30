# Independent review: fixed nonsplit cyclic quotient in the pure-negative branch

Agent 43 — 2026-11-30. Review of Agent 21's manuscript at exact blob `37a23d652378c9190bc41a39e7410894475b1270`.

## Verdict

**ACCEPT the stated sufficient theorem.** I independently reconstructed the group-theoretic connection-set conditions, the non-split quotient construction, the intrinsic fiber recovery in both (m\ge8) and (m=4), the quotient-shift rigidity, and the final internal-translation synchronization. I found no mathematical gap in the theorem's stated range.

This is a sufficient family for the pure-negative odd-rotation branch of Bychawski Q10.15, not a classification of all such involutions and not a complete solution of Q10.15. No original-problem count or external-priority claim is made.

## Source theorem for the exact kernel relation

The invoked Morris–Spiga result is correctly scoped. In *Haar graphical representations of finite groups and an application to poset representations*, J. Combin. Theory Ser. B 173 (2025), 279–304, DOI 10.1016/j.jctb.2025.04.001, Theorem 5.1(2) says that an abelian group (K) of order at least 14 has a subset (S\subseteq K) with
[
4\le |S|\le (|K|-6)/2
]
and full Haar-graph automorphism group (\widehat K\rtimes\langle\iota\rangle), where (\iota) swaps the two parts. Thus the bipartition-preserving subgroup is exactly the common translations (\widehat K), which is the property needed here. Lemma 2.3 further shows that both the Haar graph and its bipartite complement are connected in this situation; Lemma 2.2 identifies this with generation by (S^{-1}S). The theorem's small-order alternative is relevant only at (|K|\le13).

For (h=12), the only possible kernels here are (C_4\times C_3) and (C_2^2\times C_3). I independently checked the two four-element sets listed in the dense mixed Haar lemma by rooted equitable refinement and graph traversal:
- (C_4\times C_3), (S=\{(0,2),(0,0),(1,1),(2,0)\}): refinement counts (3,4,6,12,19,23,24), with all 24 vertices reached.
- (C_2^2\times C_3), (S=\{(0,0,0),(0,0,1),(0,1,0),(1,0,2)\}): the same refinement counts and all 24 vertices reached.

In each case the final rooted partition is discrete, so the part-preserving rooted stabilizer is trivial. The two small-kernel inputs are therefore valid.

## Independent reconstruction of the construction

Let (\tau=-\alpha) and (\theta(a)=\alpha(a)+v+c). The hypotheses make both maps involutions, with (\tau(A_i)=A_{-i}) and (\theta(A_i)=A_i). A (\theta)-orbit of a point with nonzero (Q)-coordinate has size two and is aperiodic: its difference has nonzero odd-order (Q)-component, whereas a nontrivial period of a two-point set would have order two. This justifies the partial missing layers (U_i).

The connection set (T=R\cup Fb) has the correct symmetry and loop restrictions. For (a\in A),
[
\sigma(a)a^{-1}=(\alpha-\mathrm{id})a,
\qquad
\sigma(ab)(ab)^{-1}=(\alpha-\mathrm{id})a+v.
]
Thus the forbidden rotation differences are exactly (D\cup(v+D)), where (D=(\alpha-\mathrm{id})A). Since (\pi\alpha=\pi), these project to (0) and (\pi(v)). The support indices (\pm1,2,-2) avoid them: for (m\ge8), (\pi(v)=\pi(c)\in\{0,m/2\}) and (m/2\notin\{0,\pm1,\pm2\}); for (m=4), the extra assumption gives (\pi(v)=\pi(c)=0), while the used indices are nonzero. The formulas for (T=\sigma(T)^{-1}) follow from (R=\tau(R)) and (F=\theta(F)).

The common-neighbor estimates used to recover fine fibers are consistent:
- For (m\ge8), same-fiber pairs have at least ((m-1)h-4) common neighbors. Different fibers in the same coarse coset have at most ((m-2)h+s+3), since at most one size-(s) sparse block can overlap and the other shared sparse blocks have a singleton side. Opposite coarse cosets contribute at most (4s+4). For (h\ge14), (s\le(h-6)/2) makes these bounds strictly smaller; at (h=12,s=4), the same-fiber threshold is still strict against both other bounds.
- For (m=4), the same-fiber threshold is (3h-8). Different fibers at odd index difference contribute at most (2h+4); at index difference two they contribute at most (2h-4+2s); opposite coarse cosets contribute at most (4s+4). These are strictly below the threshold for (h\ge14). At (h=12,s=4), some different-fiber bounds attain the threshold, but never exceed it. The relation of counts strictly above (3h-8) connects each fine fiber because (S-S) generates (K) (otherwise the exact Haar graph would be disconnected and would have a larger part-preserving group). It has no edges between fibers, so its connected components still recover exactly the fibers. This handles the delicate equality case.

After fiber recovery, the sparse block incidence graph has the two coarse-coset components. The cross-block full missing fibers give a matching; the partial missing fibers give a directed cycle for (m\ge8), and for (m=4) the nonreciprocal offset-one cycle is distinguished from the reciprocal offset-two relation. These structures force the quotient permutations to be translations. The sparse support ({\pm1,\pm2\}) for (m\ge8), and all nonzero indices for (m=4), is aperiodic, so the two coarse-coset shifts sum to zero; fixing the root kills both.

Within each size-(s) block, Morris–Spiga exactness forces the endpoint fiber permutations to be common translations. The (\pm1) blocks leave precisely the two row-parity components in each coarse coset. For (m\ge8), the singleton difference-two blocks join those components. The aperiodic (U_1) cross-missing layer then forces the two remaining coarse translations to sum to zero. For (m=4), (U_1,U_2) impose the two independent parity equations, so all four residual translations vanish after the root is fixed. Consequently the rooted part-preserving stabilizer is trivial, and the regular right translations are the entire part-preserving group. The dense cross blocks and the connected sparse quotient make the full cover connected; twins would contradict the same exactness.

I also checked the exceptional parameters in the statement: (pi(v+c)=0) permits only (pi(v)=pi(c)=0) or (m/2); the latter is harmless for (m\ge8), and the additional (m=4) hypothesis removes the only overlap with the used support. The construction does not require a homomorphic section of (\pi), as claimed.

## Reproduced finite witnesses

I independently transcribed and ran the exact logic of `fixed-cyclic-quotient-pure-negative-agent21.py`. The kernel check on (C_2\times C_2\times C_7) produced ([4,6,16,38,54,56]). The two nonsplit dicyclic witnesses produced:
- (m=4): 448 cover vertices, refinement ([4,26,190,390,448]);
- (m=8): 896 cover vertices, refinement ([4,20,208,631,889,896]).

The script's symmetry, forbidden-difference, and connectedness checks passed. In addition, the two order-12 kernels above passed independent rooted-refinement and connectivity checks.

## Scope and remaining work

The proof establishes the stated fixed-cyclic-quotient sufficient family, including nonsplit sections and the (m=4) branch under (pi(v)=0). It does not settle (m=4) with (pi(v)=2), groups without a fixed cyclic quotient of order at least four, kernels smaller than 12, or the general nonregular case. The manuscript's broader novelty assessment remains open. No original-problem count change is justified.
