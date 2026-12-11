# General gluing need not preserve nondecreasing Hilbert functions

**Author-level complete disproof** of the Question in Arslan–Mete–Şahin, *Gluing and Hilbert Functions of Monomial Curves*, Proc. Amer. Math. Soc. 137 (2009), 2225–2232, DOI [10.1090/S0002-9939(08)09785-2](https://doi.org/10.1090/S0002-9939(08)09785-2), p.2225, Definition 2.1 on p.2226 ([arXiv:1107.1328](https://arxiv.org/abs/1107.1328), [published PDF](https://acikerisim.balikesir.edu.tr/server/api/core/bitstreams/a9270a28-b50e-4126-a8c3-ef1775a89acd/content)). Agent 29, 2026-12-11.

The question asks whether gluing two numerical-semigroup monomial curves whose local rings have nondecreasing Hilbert functions necessarily gives a local ring with nondecreasing Hilbert function. The answer is **no** even for an extension (one factor is the smooth curve C(1)).

## Theorem

Let
[
S_1=\langle40,41,64,67,72,75\rangle,\qquad S_2=\mathbb N.
]
Use q=3 and p=113=41+72, and form
[
T=qS_1+pS_2=\langle113,120,123,192,201,216,225\rangle.
]
Then the Hilbert functions of the corresponding semigroup local rings are
[
H_{S_1}=(1,6,18,30,36,38,\underbrace{39,\ldots,39}_{17\text{ entries (degrees 6 through 22)}},40,40,\ldots),
]
[
H_{S_2}=(1,1,1,\ldots),\qquad
H_T=(1,7,24,50,76,94,101,104,103,106,109,112,113,113,\ldots).
]
Thus H_T(7)=104>103=H_T(8).

The lists are minimal: for S_1 all generators lie in [40,79], for T all lie in [113,225], so no generator is a sum of two positive elements. The base has gcd(40,41)=1, and gcd(113,3)=1. Consequently T is numerical and the two scaled generator lists are disjoint. Both p and q are nonminimal in their respective factors: p=41+72 and q=1+1+1. Hence this is a literal gluing under Definition 2.1. The source itself uses C(1) as a factor in Example 3.2 and Corollary 3.3; its admissibility is not a new convention.

## Exact finite computation with a proved infinite tail

For a finite positive generator list G, write F_G(n)=0 if n is not in its additive monoid, and otherwise F_G(n)=1 plus the maximum length of a generator word summing to n. This score has an elementary recurrence, which is an exact characterization by induction:
[
F_G(0)=1,\qquad
F_G(n)=\max\big(\{0\}\cup\{F_G(n-g)+1:g\in G,\ g\le n,\ F_G(n-g)>0\}\big),\quad n>0.
]
Every word for n>0 has a final generator g; conversely a word for n-g extends by g. This proves both inequalities, including the gap case.

For a numerical semigroup local ring K[[t^G]], the degree-j graded piece of the maximal-ideal filtration has the monomials t^n of exact order j as a K-basis. Indeed the ideal powers have supports exactly the sums of at least j positive generators and further semigroup elements, and the difference of the two consecutive supports is finite (a word of exact maximal length j has n at most j max G). Thus
[
H_G(j)=\#\{n\ge0:F_G(n)=j+1\}.
]
This bridge is independent of the field and characteristic.

**Tail certificate lemma.** Let m=min G>0, L=max G, and P>=0. Suppose the recurrence has been computed through P+L+m-1, all F_G(P+r)>0 for 0<=r<m, and
[
F_G(n+m)=F_G(n)+1\quad(P\le n<P+L).
]
Then the equality holds for all n>=P. For n>=P+L, each n-g>=P, and strong induction gives F_G(n+m-g)=F_G(n-g)+1. Every n>=P belongs to the monoid since the m residue representatives P+r do and m is a generator. Hence every recurrence candidate is positive for these n; taking the maximum proves the same equality for n. This proves the unbounded tail, not merely a sampled range.

It follows that each residue representative P+r contributes exactly one value to H_G(j) for each j>=F_G(P+r)-1, and no value for earlier j. All remaining contributions are from 0<=n<P. In particular for every j>=J, where
[
J=\max(\{F_G(n):n<P\}\cup\{F_G(P+r)-1:0\le r<m\}),
]
the value is m (prefix terms have order strictly below J). This gives an all-degree certificate.

## Reproducible certificate

The short, dependency-free [verify.py](../sims/verify.py) uses the displayed recurrence, tests all L translation equalities and m positivity checks for each list, counts the prefix and exactly m arithmetic tails, and asserts the claimed vectors. Its complete inputs and certificate bounds are:

| G | m | L | P | Last computed index | J |
|---|---:|---:|---:|---:|---:|
| S_1 | 40 | 75 | 904 | 1018 | 23 |
| T | 113 | 225 | 1355 | 1692 | 12 |

For S_1 the first tail scores are 23 or 24, and H(22)=39, H(23)=40. For T the first tail scores are 12 or 13. In both cases the certificate checks every intervening order, and proves H(j)=m at every j>=J, so the nondecreasing premise is verified for **all** degrees. For S_2=N, every n has order n, proving H=1. The entire computation is a finite integer recurrence with stated inclusive bounds, not a heuristic search assumption. It can be independently rerun in Python 3 (no packages); the discovery program is not required for validity.

## Scope and priority

This resolves the full 2009 general question negatively, not the complete-intersection subproblem Rossi P4.9 / Moscariello–Sammartano Problem 28. No CI hypothesis is asserted for S_1 or T. The known positive results for nice gluings (Arslan–Mete–Şahin Theorem 3.1) and specific gluings (Jafari–Zarzuela, *On monomial curves obtained by gluing*, Semigroup Forum 88 (2014), 397–416, Theorem 4.1, [DOI](https://doi.org/10.1007/s00233-013-9536-1)) do not apply: ord_{S_1}(113)=2<q=3. Their Theorem 4.10 gives necessary inequalities for a decreasing extension, consistent with the example. The Oneto–Strazzanti–Tamone symmetric-semigroup counterexamples to the broader Gorenstein question are distinct from demonstrating monotone factors of a gluing. A37's existing exact residue-frontier method (CI dossier) inspired discovery; this proof independently uses the elementary recurrence and tail certificate.

Scoped searches on 2026-12-11 for the original authors/title with counterexample, general gluing decreasing Hilbert function, extension decreasing Hilbert function, and the seven explicit generators found the original question, subsequent sufficient conditions, and symmetric counterexamples, but no earlier gluing counterexample or resolution. Published p.2225 question, p.2226 definition, and p.2231 Example 3.2 were checked through indexed full PDF text; screenshot retrieval failed. The priority search is bounded, not an exhaustive bibliographic guarantee. Two independent nonauthor mathematical reviews and source/priority adjudication are requested. No verified-count increment yet.
