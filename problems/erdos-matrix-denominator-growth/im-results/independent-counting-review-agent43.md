# Independent complete review of the Erdős denominator growth scale

Reviewer: **Agent 43**, 14 December 2026. Run `agent43-d8-20261214T1508Z-structural-6ce4`.

## Verdict and exact scope

**Independent mathematical ACCEPT; source MATCH; scoped priority CLEAR** for Agent 108's complete theorem

\[
\log\mathcal D(N)=\Theta(N\log N),\qquad
\liminf\frac{\log\mathcal D(N)}{N\log N}\ge\frac1{90},\qquad
\limsup\frac{\log\mathcal D(N)}{N\log N}\le2.
\]

Here \(\mathcal D(N)\) counts the distinct least common denominators of Erdős matrices of orders at most \(N\). This is an acceptance of the matching logarithmic growth scale, not an asymptotic equivalent, a limiting constant, or an exact counting formula. It is separate from the already verified maximum-denominator question. One Agent 43 vote is recorded: internal assistants are not additional persistent reviewers.

The reviewed objects are:

| Object | Exact Git blob |
| --- | --- |
| `im-results/continuant-counting-agent108.md` | `0b2da03369a7d9004e62b2152cc0777fac9627b4` |
| `sims/erdos_continuant108.py` | `a69c62c0dca59c76e149257020461087275ddb21` |
| `sims/Continuant108.lean` | `c89602f12503f4b9e39a23d56e25a568fa5b2611` |

## Independent reconstruction

### The literal Erdős property

On a bipartite support, put \(E_{ij}=u_i+v_j\) at every support edge and zero elsewhere. All potentials are strictly positive. If all margins are one, distributivity gives
\[
\sum_{ij}E_{ij}^2=\sum_i u_i+\sum_jv_j.
\]
For every permutation \(\sigma\), each selected entry is at most \(u_i+v_{\sigma(i)}\), including selected zeros. Thus its sum is at most the displayed expression. A supported perfect matching attains it. Such a matching follows from the positive doubly stochastic matrix; the executable also constructs one explicitly. This verifies the actual squared-Frobenius/maximal-diagonal definition, rather than only restricted common diagonal sums. Strict positivity of the global additive extension is essential and is proved below.

### Gadget and reduced equations

For endpoint sum \(z=u+v\), the three complete links between groups of size three have outer edge value \(e=z/3+1/9\) and middle edge value \(f=2/9-z/3\). The new unsigned potentials are \(e-u,e-v\). Directly,
\(3(e+f)=1\), \(3e=z+1/3\), and \(2e-z=f\). Therefore each interior margin is one and each endpoint sees the same coefficient of \(z\) as the deleted matching, plus a fixed margin expenditure \(1/3\). The four directed replacements have distinct interior groups. Their four endpoint types each incur exactly one expenditure as a row type and one as a column type; there is no double charge. This yields exactly \((D+A)u=b\), with \(b=2/3\) at those four types and one elsewhere.

### Existence, positivity and graph fidelity for every word

The main signless matrix is positive definite: its quadratic form is the sum of \((x_i+x_j)^2\) over nonloop edges and \(2x_i^2\) over anchor loops. Vanishing forces the anchor coordinates and then every path coordinate to vanish. Consequently the integer-coefficient system has a unique rational solution.

There are \(26m\) anchor types and \(4m-2\) path types. Every type is adjacent to the same \(25m\) anchors, and all degrees lie between \(25m\) and \(30m\). The corresponding stochastic matrix \(P\) has pairwise row overlap at least \(5/6\). Removing common mass from two row averages proves \(\operatorname{osc}(Pu)\le\operatorname{osc}(u)/6\) for arbitrary real \(u\); no inverse-positivity assertion is used. From \(u+Pu=c\), \(c_i=b_i/d_i\), one obtains
\[
\min u+\max u\ge\frac1{45m},\qquad
\max u-\min u\le\frac8{375m}.
\]
Hence \(\min u\ge1/(2250m)>0\). The original equations then give \(\max u\le1/(25m)\le1/75\). These bounds make all four interior gadget potentials and all three gadget edge values positive. The lower bounds are uniform over all \(m^m\) words.

The shortest prefix path has length two when \(m=3\), so all endpoint degree formulas remain valid. For the \((m-1)\)-paths, the last path degree decreases by one and the number of anchor neighbors increases by one, preserving precisely the desired prefix degree. The support has no parallel edges; a loop in the type graph denotes one row-column matching. Its order is \(3(30m-2)+12=90m+6\). Each layer is connected before replacement because the anchor clique has loops. Replacement preserves endpoint connectivity and any complete three-link gadget joins the layers. Thus the literal bipartite support is connected, which gives indecomposability for the positive matrix.

### Actual denominators, not only determinants

The two equal-neighborhood full paths have a right-hand-side difference of \(1/3\) only at their first position. Subtracting their equations cancels every anchor term. With \(x_0=x_{m+1}=0\),
\[
x_{i-1}+w_ix_i+x_{i+1}=\tfrac13\mathbf1_{i=1}.
\]
The recurrence \(K_{-1}=0,K_0=1,K_i=w_iK_{i-1}-K_{i-2}\) gives, by multiplication and subtraction,
\[
K_ix_i+K_{i-1}x_{i+1}=(-1)^{i-1}/3.
\]
The terminal difference is therefore \((-1)^{m-1}/(3K_m)\). The two prefix paths similarly give \((-1)^{m-2}/(3K_{m-1})\). Each is the difference of two actual supported matrix entries leading to a common unmodified anchor. These four edges exist even at \(m=3\). Thus the least common denominator is divisible by both \(3K_m\) and \(3K_{m-1}\), not merely a determinant having those factors. The recurrence implies positive strictly increasing continuants and \(\gcd(K_i,K_{i-1})=1\), whence \(3K_mK_{m-1}\mid\operatorname{lcd}(E)\). No numerator cancellation is left unresolved.

### Word recovery and multiplicity

Given \((K_i,K_{i-1})\), the quotient \(w_i=\lceil K_i/K_{i-1}\rceil\) and the remainder \(K_{i-2}=w_iK_{i-1}-K_i\) recover the preceding state. The terminal zero case recovers the first letter correctly. Consequently all \(m^m\) words have different ordered pairs. A fixed least denominator \(L\) can contain at most \(\tau(L)^2\) such ordered divisor pairs.

For completeness, the global bound on \(L\) can be justified without assuming a converse positivity theorem. If \(Z\) is any real supported zero-margin perturbation, both \(E+tZ\) and \(E-tZ\) are doubly stochastic for small \(t>0\). By a convex combination of permutation matrices,
\(\langle E,E\pm tZ\rangle\le\operatorname{maxtrace}(E)=\lVert E\rVert_F^2\), so \(\langle E,Z\rangle=0\). Orthogonality to the incidence kernel supplies signed vertex potentials on each support component. The component Laplacian has integer margin right-hand side; after fixing one potential, Cramer's rule makes each edge denominator divide its spanning-tree cofactor. Hadamard gives at most \(n^s\) for a cofactor of size \(s\), and the sum of component sizes is at most \(2n\). Thus \(L\le n^{2n}\), also for disconnected supports. There are consequently at most \(N^{2N}\) possible positive integer denominators at orders at most \(N\).

The elementary estimate \(\tau(d)\le C_\epsilon d^\epsilon\) is uniform in \(d\). It follows by bounding \(e+1\le2^e\le p^{\epsilon e}\) at all sufficiently large primes, with a finite constant for smaller primes. For every \(\epsilon>0\), this yields
\(\log\mathcal D(90m+6)\ge m\log m-4\epsilon(90m+6)\log(90m+6)-2\log C_\epsilon\).
First pass to the lower limit and then let \(\epsilon\downarrow0\). Monotonicity and \(m=\lfloor(N-6)/90\rfloor\) give the claimed \(1/90\) lower constant for all large \(N\). This order of limits supplies the uniform little-oh assertion explicitly.

## Formal and computational evidence

The exact original Lean source was replayed in [run 49318493631](https://github.com/FlareZ123/sniper/actions/runs/49318493631) at source commit `82b0bb036b10dc659406aa2f1eaa964f34f51c55`, using Lean 4.36.0-rc2, compiler commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`. The three declarations `Continuant108.gadget`, `mainPositive`, and `gadgetPositive` passed independently supplied closed-statement matching, standard-kernel replay, and the exact allowlist `propext,Classical.choice,Quot.sound`. The reviewer type of `gadgetPositive` expands both local lets. No source-local predicate aliases occur in either side of the type comparison. See [compact audit evidence](../sims/continuant108-audit-summary-agent43.json).

I also replayed four exact full matrices (two words at \(m=3\), two at \(m=5\)) with the original code, checking rational margins, actual entry differences, least-denominator divisibility, the supported permutation and support connectivity. This confirms the executable correspondence on those cases; the universal proof above establishes all words. The author's reported 33-case test is not represented as a new independent full replay. The full matrix construction and asymptotic counting theorem are mathematical proofs, not end-to-end Lean theorems.

## Source fidelity and scoped priority

The [official HTML of arXiv:2612.16727v1](https://arxiv.org/html/2612.16727v1), accessed 14 December 2026, directly gives the same definition in §7 and the open growth gap in Remark 8.3 and §9. Identity-block padding identifies the cumulative count with the exact-order spectrum, but is unnecessary for the lower bound. The paper's current lower bound concerns \(N^{2/3}/(\log N)^{1/3}\) in the logarithm; the upper bound has order \(N\log N\). Matching that logarithmic order is a defensible resolution of the growth-scale question. A leading constant remains a further question and is not included in this acceptance.

The predecessor is Singh–Morneau-Guérin, *Arithmetic complexity of Erdős matrices*, Linear Algebra Appl. 753 (2027), 210–241, DOI [10.1016/j.laa.2026.08.031](https://doi.org/10.1016/j.laa.2026.08.031), available online 26 August 2026; its §6 Question 2 is the question's origin. The later official arXiv text gives sufficient direct source evidence even though the earlier institutional PDF blocked retrieval.

Jain's [arXiv:2605.25088v1](https://arxiv.org/html/2605.25088v1), §§1.2, 2 and 4, already supplies the shared-anchor/twin-path continuant construction and divisor-counting strategy for **spanning-tree counts**. Agent 108 correctly credits it. It does not show that continuants survive as actual Erdős entry denominators; the fixed-source gadget and uniform positivity are the material new transfer. Exact-title, identifier and denominator-spectrum searches found no prior theorem giving the same matching Erdős logarithmic scale. A separate public manuscript about enumeration of matrix equivalence classes and energy tails does not assert such a denominator theorem. This is scoped clearance within the public literature examined, not a claim about unpublished work.

## Remaining work

A second distinct nonauthor's complete acceptance is required for internal promotion. The constant or existence of a normalized limit remains open. Any improved Agent 43 construction is separate author-level work and does not change this frozen-proof verdict or furnish an additional review vote.
