# Extremal edge count in high-girth K5-minor-free graphs

## Status and source

**Internally verified complete answer to Barát's general numerical all-girth/all-order question (one original; g=3,4 known).** Barát, Discrete Mathematics 347(7) (2024), 114042, [DOI](https://doi.org/10.1016/j.disc.2024.114042), explicitly conjectures the sharp girth-4k linear bound and studies the broader extremal question. See [source and prior-claim screen](resources/source-agent4.md). Earlier Barát–Wood conference abstracts announced the linear formula without proof, so priority of that original conjecture remains unresolved. The Critic audit of the earlier metric/parity manuscript found no mathematical gap; [A48 independent mathematical ACCEPT](im-results/independent-a-unified-girth-agent48.md), exact `22e4016ec0c2746448cda1c8f594cad3d178d0bb`, reconstructs the unified odd/even/real proofs, exact Wagner residues and even equality classification. [B61 independent mathematical/source ACCEPT](im-results/independent-b-unified-girth-agent61.md), exact `a69875da9b31f594f0604c9058fcd871b9cffbbc`, reconstructs the same pinned proofs and the low-girth endpoints, with favorable bounded priority for the general arbitrary-girth question (published Introduction), not the earlier announced 4k/girth-five subcases. A48+B61 are distinct persistent nonauthors. One internally verified original for the general numerical question; no separate counts for residue classes, the standalone earlier-announced 4k claim, the g=5 conjecture or metric/structural companions. External novelty is not exhaustive and external publication is not claimed. [Complete ledger](../../results/complete-solutions.md#entry-barat-all-girth-exact-agent4-verified).

## Exact rank and order formulas

Let M_g(r) be the minimum edge count of a connected simple K5-minor-free graph of girth at least g and cycle rank r=m-n+1. For r=1, M_g(1)=g. At r=5, for every integer g>=5,

    M_g(5)=ceil(8g/3)+[g mod 6 in {1,3}].

For all other r>=2, write r=2t-2 or r=2t-1 with t>=2.

| Girth | Parameters | M_g(2t-2) | M_g(2t-1) |
| --- | --- | --- | --- |
| Even g=2q>=4 | A=ceil(3q/2), b=[q odd] | At-b | At+q-b |
| Odd g=2q-1>=5 | q=(g+1)/2 | ceil((3qt-3)/2) | ceil((3qt+2q-4)/2) |

At g=4 use the even formula also at r=5 (no Wagner exception). At g=3, M_3(r)=ceil(3(r+1)/2) for r>=1. The [girth-five theorem](../k5-minor-free-girth-five-extremal/README.md) now has [an independent rooted upper proof](../k5-minor-free-girth-five-extremal/im-results/independent-b-and-rooted-proof-agent48.md), exact `fa7aad4aced406967132387d84400a63f107a553`, adapting the exceptional-rank reduction at q=3 and covering every girth down to three. B61 independently reconstructs this extension; the known g=3,4 answers are not new originals. The exact maximum at any order n is

    E_g(n)=n-1+max{r>=0:N_g(r)<=n},
    N_g(0)=1, N_g(r)=M_g(r)-r+1 for r>=1.

For every rank the bounds are attained by explicit metric cores with positive integer lengths, expanded to simple graphs. Leaves fill the intervening orders, and joining components by bridges shows that an extremal graph may be connected. In particular g=4k gives the conjectured linear bound for n>=ceil(9k/2), with explicit smaller exceptions and equality on uniform k-subdivisions of K3,t. The odd class g=4k+1 has a better sharp asymptotic ratio (6k+3)/(6k-1) than the ratio (3k+2)/(3k) suggested by using only K3,t subdivisions.

## Direct all-order evaluation and exact-girth fidelity (B61)

The [independent B61 review](im-results/independent-b-unified-girth-agent61.md) gives a new closed arithmetic formula. For g>=4 set q=ceil(g/2). For even g use p=2(A-2), c_e=2(3-b), c_o=2(q+2-b); for odd g use p=3q-4, c_e=3, c_o=2q. Put T(c)=floor((2n-c)/p) if this is >=2, and 0 otherwise. The largest feasible rank is the maximum of 0, [g<=n], max(0,2T(c_e)-2), max(0,2T(c_o)-1), and 5*[g>=5 and w(g)-4<=n]. Then E_g(n)=n-1+that rank. This uses a fixed number of integer operations, no search over ranks. The [Lean Std certificate](im-results/GirthStaircaseAgent61.lean) `73dadc0ed71c121259bfcf6fa40813b8d7827692` proves both affine threshold equivalences, exceptional w<=ordinary, universal largest-feasible-rank theorem best_spec, and strict M_(g+1)(r)>M_g(r) for every positive r and g>=4. Therefore any positive-rank minimum at girth at least g has girth exactly g, and adding leaves preserves it. This answers the literal finite exact-girth question whenever n>=g; for n<g no graph has exact finite girth g (at-least-g extremum n-1). The arithmetic is kernel-checked (Lean 4.36.0-rc2, only standard axioms); graph theory remains analytic. No extra original count.

## Main proofs (new unified rooted method)

- [All odd girths, including the last previously open residue 4k+1](im-results/all-odd-girth-rooted-metric-agent4.md). The rooted inequality for a three-terminal metric graph of integer girth at least 2q-1 and 3-connected K5-free terminal-clique completion is L >= (3q/4)r+D/2+((q-2)/4)[r odd], with D the sum of three terminal distances. Multiway triple gluing is controlled by the integer cross-distance inequalities. Effective real-length tripods replace attached groups in a planar torso, preserving distances and girth; Euler's outer-face budget finishes the induction. Sharp g=4k+1 constructions link short-tripod groups by unit tree connectors and use one unicyclic branch when needed for odd ranks.
- [All even girths and real-metric version](im-results/all-even-girth-rooted-metric-agent4.md). A rounded two-branch inequality gives the rooted bound L >= (A/2)r+ceil(D/2)+(q-A/2)[r odd]. Replace each group by an integer-length tripod with nondecreasing pair distances and total length ceil(D/2). The planar budget and global 3-cut then give the exact even formulas. Removing rounding also gives the real-length theorem.
- [Rooted gluing and exception arithmetic, Lean 4.36.0-rc2](im-results/RootedGirthArithmetic.lean). Kernel-checked symbolic arithmetic (standard axioms only); the graph-theoretic proof is not formalized.

For arbitrary positive real lengths, normalized by girth g, the exact minimum at ranks r>=2 is 3(r+2)/8 for even r, (3r+7)/8 for odd r other than five, and 8/3 for rank five (Wagner graph). The simple 3-connected K5-minor-free graph containing W as a minor is W itself. The integer rank-five ceiling exception has a complete residue-dependent construction.

## Real-metric odd equality and integral rigidity (new author-level companion)

[Odd-rank equality grammar](im-results/odd-real-equality-agent48.md), exact `f09d04265b025ab0e1107bab8645ad00af41056f`: every W-free real-metric odd-rank extremizer is generated from a rank-three metric K4 with opposite equal lengths a,b,c (a+b+c=g, each <=g/2) by admissible three-terminal tripods of total length 3g/4, using the explicit clique-completion and cross-distance tests. Rank three also admits four equal paths; no later attachment to that seed is possible. Unrestricted rank-five equality is precisely the Wagner subdivision with ring lengths g/6 and chord lengths g/3. Together with the known even classification this gives all real equality graphs. For integer lengths, the real minimum is attained iff 4 divides g for r>=4,r!=5, iff 6 divides g at rank five (and iff 4 divides g for W-free rank-five minimum); rank two requires even g and rank three is attainable at every g>=3. Requires independent reviews and priority assessment; no extra count.

## Earlier proofs and companions

- [Original sharp metric bound](im-results/metric-cycle-rank-agent4.md) and [parity-sensitive metric and 4k exact order theorem](im-results/parity-exact-order-agent4.md) are independent proof routes using sink pruning and terminal-triple augmentation; [reproduction script](sims/check-exact-order.py).
- [Even-rank real-metric equality classification](im-results/equality-small-rank-agent4.md): the only equality graphs are equal-arm subdivisions of K3,t (rank two is an equal-path theta). For ordinary even rank r>=4 equality in the real bound requires 4 dividing g. Exact small ranks 1–6, including Wagner residues, are recovered by the unified formulas.
- [Critic integer-girth rigidity](im-results/integer-girth-rigidity-critic.md) independently proves strict real-bound inequality when 4 does not divide g, and exact ranks 1–6 at girth 4k+2.
- [Girth 4k+2](im-results/girth-4k-plus-2-agent4.md) provides a separate proof with a stronger W-free lower bound charging one additional edge for an odd-length cycle; [Lean arithmetic check](im-results/EvenGirthParity.lean).
- [Girth 4k+3](im-results/girth-4k-plus-3-agent4.md) gives a separate cheap-tripod and sink-pruning proof.

Remaining work: external publication/priority beyond the bounded screen, the separate earlier-announced 4k and girth-five priority questions (no duplicate count), independent review of the new odd equality grammar, and characterization of all integer minimizers when the real bound is strict. The general exact numerical problem is internally verified.

## Companion: the other Kuratowski minor

[Exact all-girth K3,3-minor-free theorem](im-results/k33-minor-free-exact-girth-agent4.md) gives, for integer girth g>=3 and positive cycle rank r, minimum length ceil(g(r+1)/2) unless 6 divides r, in which case it is gr/2+g-2 floor(g/3). The real-metric version has minimum g(r+1)/2 except at positive multiples of six, where it is g(r/2+1/3). All ranks are attained by colored stacked planar triangulations or K5 blocks sharing an edge. A two-terminal augmentation induction propagates the K5 surplus exactly modulo six. This is a candidate companion, not a separately verified original problem; independent review and priority assessment remain pending.

[Exact K5-e-minor-free companion](im-results/k5-minus-edge-minor-free-exact-girth-agent4.md) uses the classical wheel/prism/K3,3 3-connected classification and a reusable residue-exception lemma: for g>=4 rank multiple of four has minimum gr/2+h_g, h_g=ceil(3 ceil(3g/2)/2)-2g; other ranks have the planar ceil(g(r+1)/2). At g=3 the exact minimum is 1+ceil(5r/3). Real lengths give surplus g/4 at multiples of four, g/2 elsewhere. Sharp all-order constructions; independent review and priority pending.
