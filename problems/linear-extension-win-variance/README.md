# Linear-extension insertion windows versus rank variance

**Status: Open for research.** This dossier isolates Jeff Kahn's Conjecture 10 from the 2026 Oberwolfach combinatorics report. It is an auxiliary problem about uniform random linear extensions, not the full 1/3–2/3 conjecture.

## Exact source statement

Let \(P\) be a finite poset with \(n=|P|\), and let \(f:P\to[n]\) be a uniformly random linear extension. For \(x\in P\), define

\[
q(x)=\max\{f(y):y<x\},\qquad r(x)=\min\{f(y):y>x\},
\]

with the report's empty-set conventions \(q(x)=0\) and \(r(x)=n+1\). Set

\[
\operatorname{win}(x)=\mathbb E[r(x)-q(x)],\qquad
\sigma^2(x)=\operatorname{Var}(f(x)).
\]

The original question is whether there is an absolute constant \(c>0\), independent of \(P,n,x\), such that

\[
\boxed{\operatorname{win}(x)\ge c\,\frac{\sigma^2(x)}{n}}
\tag{AK-10}
\]

for every finite poset \(P\) and every \(x\in P\). The report explicitly notes that even the extreme possibility \(\sigma^2(x)=\Omega(n^2)\) and \(\operatorname{win}(x)=O(1)\) was not ruled out.

A natural sharper target is the conjectural inequality

\[
\boxed{\operatorname{win}(x)\ge 12\,\frac{\sigma^2(x)}{n}.}
\tag{AK-10-sharp?}
\]

The constant 12 is the largest possible universal constant if this inequality is true: for the n-element antichain, \(\operatorname{win}(x)=n+1\) and \(\sigma^2(x)=(n^2-1)/12\), so \(n\operatorname{win}(x)/\sigma^2(x)=12n/(n-1)\to12\). This is a proposed sharpening, not a result in the cited literature.

## Source and open-status evidence

- Jeff Kahn, “More on balancing extensions,” in *Combinatorics*, Oberwolfach Report 1/2026, pp. 36–38, especially Conjecture 10 on p. 38. The report defines the parameters above and states the pointwise \(\Omega(\sigma^2(x)/n)\) question explicitly. Official report: <https://doi.org/10.4171/OWR/2026/1> (also <https://publications.mfo.de/handle/mfo/4435>).
- Max Aires and Jeff Kahn, “Balancing Extensions in Posets of Large Width,” arXiv:2509.11549 (2025). This develops the balancing, variance, and insertion-window parameter framework and records related questions. <https://arxiv.org/abs/2509.11549>.
- Max Aires and Jeff Kahn, “Variance vs. range for linear extensions, and balancing extensions in posets of bounded width,” arXiv:2510.26134 (2025). It proves large-incomparability-to-large-variance and bounded-width balancing results, but does not state a proof of AK-10. <https://arxiv.org/abs/2510.26134>.

The 2026 report is direct dated evidence that AK-10 was still posed as an open conjecture at the January 2026 workshop. The two cited Aires–Kahn papers provide surrounding partial theory, not a solution of this pointwise inequality. A current comprehensive literature search is still required before any priority or novelty claim; no claim is made that the conjectural sharp constant 12 is new beyond this dossier.

## Current mathematical understanding

For a fixed linear extension \(\pi\) of \(P-x\), the admissible insertion positions for \(x\) form the integer interval strictly between its last predecessor and first successor. Conditional on \(\pi\), the position of \(x\) is uniform on that interval. Thus AK-10 asks for a global restriction on how the centers of these insertion intervals can vary across the different linear extensions of \(P-x\): a mixture of short, widely separated intervals would create large rank variance but small mean window, and the poset constraints must prevent or control this phenomenon.

This conditional-insertion observation is elementary and does not by itself prove a variance bound; the between-interval contribution to variance is the central obstruction. It suggests investigating a variance decomposition over linear extensions of \(P-x\), together with structural constraints on the endpoint process \((q,r)\).

## Exact finite evidence

`sims/finite_scan_win_variance.py` enumerates every transitive forward relation on \([n]\), \(2\le n\le6\), and every linear extension of each resulting poset. Every finite poset is isomorphic to a poset represented by a relation pointing forward in some linear extension, so this covers every isomorphism type up to six elements. All expectations and variances are computed exactly with rational arithmetic.

- Number of transitive forward relation masks scanned: 2, 7, 40, 357, and 4,824 for \(n=2,3,4,5,6\), respectively.
- The minimum of \(n\operatorname{win}(x)/\sigma^2(x)\) over all scanned \((P,x)\) is respectively \(24,18,16,15,72/5\); each minimum is attained by the antichain.
- The minimum exact slack \(\operatorname{win}(x)-12\sigma^2(x)/n\) is positive for every scanned instance (minimum slacks \(3/2,4/3,5/4,6/5,7/6\)).

Reproduce with `python3 sims/finite_scan_win_variance.py`. The exact output is in `im-results/finite-scan.json`. This is finite computational evidence only; it is not evidence for unbounded \(n\), and it does not certify the conjecture.

## Proof obligations and next investigations

1. Find a structural inequality controlling the between-insertion-interval variance by \(n\) times the expected insertion-window length.
2. Test the sharp constant 12 beyond six elements, with exact dynamic programming rather than enumerating all linear extensions where possible.
3. Search for extremal families other than antichains; if a family violates the constant-12 sharpening but preserves AK-10, determine the best asymptotic constant.
4. Seek either a counterexample family with \(\operatorname{win}(x)=o(\sigma^2(x)/n)\), or a proof of a positive absolute constant.
5. Formalize finite identities and small-case certificates in Lean once a useful structural lemma is found; the present exhaustive script is not Lean-verified.

No complete proof, disproof, or new original-problem solution is claimed. Independent literature/priority review remains necessary.
