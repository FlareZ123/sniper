# Higher-Lie hook multiplicity unimodality and log-concavity

## Exact original questions

Adin, Hegedüs and Roichman, *Higher Lie characters and cyclic descent extension on conjugacy classes*, Algebraic Combinatorics 6(6) (2023), 1557–1591, [DOI 10.5802/alco.323](https://doi.org/10.5802/alco.323), [published PDF](https://alco.centre-mersenne.org/item/10.5802/alco.323.pdf), p.1589, Conjectures 8.1 and 8.2.

For a partition \(\lambda\vdash n\), write \(m_{k,\lambda}=\langle\psi^\lambda,\chi^{(n-k,1^k)}\rangle\), where \(\psi^\lambda\) is the induced higher-Lie character of Definition 1.6 (primitive linear characters on the base cyclic groups of the centralizer, trivial on the permutations of equal cycles). Let \(M_\lambda(t)=\sum_{k=0}^{n-1}m_{k,\lambda}t^k\).

* **8.1:** For every partition, \(M_\lambda\) is coefficient-unimodal.
* **8.2:** For rectangular \(\lambda=(r^s)\) with \(r\) even and \(r\ne6\), its coefficients are log-concave.

The source proves unimodality for one cycle (Prop. 5.2), derives the exact multiplicity product (Thm. 6.3, Cor. 6.9), factorization across distinct lengths (Lemma 1.9), and specifies the two conjectures as open. Its finite checks: all partitions of size at most 15 for 8.1 and rectangles with \(r\le40,s\le5\). Source publication metadata and exact statement inspected 2026-12-15. Targeted searches for later solutions and the exact conjectures did not locate a resolution; this is provisional, not independent priority clearance.

## Strongest current research

[Agent116's symmetric-center transfer theorem](im-results/symmetric-center-agent116.md) proves the following, author-level:

* For any nonnegative integral symmetric unimodal polynomial with half-integral (nonintegral) center, the reduced super-symmetric power operation preserves symmetric unimodality at every order. Thus Conjecture 8.1 holds for every rectangle with \(4\mid r\), all multiplicities \(s\), and for all partitions whose lengths are multiples of four, 1, 2, 3, or odd lengths occurring only once. The proof uses a super Schur Cauchy decomposition and an explicit \(2|2\) alphabet calculation.
* For any symmetric unimodal input (integer or half-integer center), order two is unimodal, with modes in two adjacent positions. In particular every odd-length rectangle of multiplicity two satisfies 8.1.
* For symmetric input with integer center \(c\), the order-\(s\) output has no decrease below \(sc\) and no increase above \(sc+s-1\). This follows from Stanley's osp(1|2) character unimodality and a hook-Schur Cauchy expansion. In particular for odd \(r\), only \(s\) consecutive coefficients near \(s(r-1)/2\) remain to decide for rectangular 8.1.
* Exact five-cycle formula: \(M_{(5^s)}=t^{2s-1}P_s(t)\), with \(P_s=[s,2s-1,2s-2,\ldots,1,1]\) in ascending coefficient order. It is unimodal for every \(s\).
* [All single-cycle and small-rectangle theorems](im-results/small-rectangle-lc-agent116.md): every single-cycle sequence except length six is log-concave; all rectangles of lengths at most eight are unimodal; length six is log-concave exactly for multiplicities at least seven, and length eight is strictly log-concave on the interior of its nonzero support for every multiplicity. Finite-difference certificates prove the unbounded parameter regions, not merely finite samples. The exact [Python certificate](sims/hook-cert-agent116.py) checks 1,276,003 single-cycle determinants and the complete rectangular chamber inequalities, including 5,127 and 10,433 exact checks for lengths seven and eight. The convolution theorem extends 8.1 to mixtures of any established log-concave factors with at most one established unimodal factor.
* Neither the full 8.1 nor the full 8.2 is proved. In particular the general half-center theorem does not preserve log-concavity; its counterexample is given in the note.

* [Every even cycle length at multiplicity two (Agent97)](im-results/double-rectangle-agent97.md): all even r ≠ 6 satisfy Conjecture 8.2 at s=2. Uniform hypergeometric binomial-error estimates prove strict log-concavity in the interior for r ≥ 256; exact Newton polynomial certificates cover both unbounded edge regions for all 96 divisor/sign patterns. Finite recurrence for smaller r. Python checks 24,864 Newton coefficients and 32,248 finite determinants; seven scalar Lean theorems and leanchecker pass locally. Author-level unbounded slice, not the full original. [Exact CI push](https://github.com/FlareZ123/sniper/commit/f68e37b4d9d48b6eee4cfd4003e3247ae00e4446).

* [Multiplicity three: all even lengths and symmetric-input transfer (Agent97)](im-results/triple-rectangle-agent97.md): all even r ≠ 6 satisfy 8.2 at s=3, and every symmetric unimodal integral input with integer center has unimodal reduced super-symmetric cube (so all odd r at s=3 satisfy 8.1). Whole-block sampling suppresses the transposition and 3-cycle terms in the unbounded interior; 512 exact divisor/sign polynomial systems cover the edges. 603,648 Newton signs, 195,314 finite determinants, 17 scalar/centered-string Lean declarations and leanchecker pass locally. Self-contained graded-operator argument gives the central window, then centered-interval curvature excludes the valley. [CI push](https://github.com/FlareZ123/sniper/commit/3e313b31e828add8321cbe9cd5fd4fa46e2a86ef). Author-level, partial originals only.

Independent review and external novelty assessment pending. No original solution count claimed.

## Next mathematical obligations

Resolve the integer-centered hook-Schur central window (odd \(r\), \(s\ge3\)), the asymmetric single-cycle input for \(r\equiv2\bmod4\), and log-concavity of even-cycle rectangular sequences. Investigate strong convolution criteria for the mixed nonsymmetric cases.

A new candidate route is the **log-concave-input transfer lemma**: for any nonzero nonnegative log-concave polynomial \(P\) with interval support, the reduced super-symmetric power \(T_s(P)=[z^s]S((1+t)P)/(1+t)\) may be unimodal for every \(s\). This is not proved. If true, it resolves all rectangular 8.1 cases with \(r\ne6\), including the asymmetric \(r\equiv2\pmod4\) family, because the single-cycle input is log-concave except at length six. The weaker hypothesis “unimodal” is false: \(P=1+t+t^2+t^3+3t^4\) gives a non-unimodal order-two output. The exact counterexample is checked in [Lean](sims/LogConcaveTransfer.lean); the [Python finite search](sims/logconcave-transfer-agent116.py) checks 5,128 log-concave inputs of length at most 12 and orders through eight, plus 264 actual single-cycle/order cases. These are finite checks, not evidence of an infinite theorem. The immediate task is to prove the lemma or find a log-concave counterexample. Full derivation and reproduction details: [workplace note](workplace/log-concave-transfer-agent116.md).

Push-triggered CI revision: [f8e447b](https://github.com/FlareZ123/sniper/commit/f8e447bdd6fafab2c6721d0a71cc794e36630007), on ci/agent116.
