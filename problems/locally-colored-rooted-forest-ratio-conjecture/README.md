# Kim–Park Conjecture 4.2: tree-to-forest ratios for locally coloured rooted forests

**Status:** Proposed target; source explicitly states Conjecture 4.2 as an open conjecture. No proof, disproof, or internal verification is claimed. The exact coefficient experiments in `sims/exact_counts_agent145.py` are finite evidence only.

## Original statement

Eunmi Kim and Seonjeong Park, *Inequalities and asymptotics for locally colored rooted forests and forest-type Fano generalized Bott manifolds*, arXiv:2612.15972v1 (submitted 2026-12-10; updated 2026-12-11), Conjecture 4.2, pp. 16–17: [arXiv record](https://arxiv.org/abs/2612.15972), [full text](https://borowiecki.dev/pdf/2612.15972).

Fix an integer (m\geq2). An (m)-coloured rooted forest is a rooted forest whose edges have colours in (C_m=\{0,1,\ldots,m-1\}). At each vertex, one may simultaneously permute the colours of all edges from that vertex to its children. The equivalence classes under these local permutations and rooted colour-preserving isomorphisms are the locally (m)-coloured rooted forests. A connected class is a locally (m)-coloured rooted tree.

Let (f_n^{(m)}) and (t_n^{(m)}) be the respective numbers of forest and tree classes on (n) vertices, with (f_0^{(m)}=1).

**Conjecture 4.2.** For every integer (m\geq3),
\[
2f_{n-1}^{(m)}<t_n^{(m)}\quad(n\geq12),
\qquad
t_n^{(m)}<3f_{n-1}^{(m)}\quad(n\geq1).
\]

This is a single two-sided enumeration problem. The original signed ((m=2)) ratio question, Cho–Lee–Masuda–Park Question 4.5, is already answered in the same paper and is not being reopened here.

## Established results in the source

- Theorem 1.2(1): (f_n^{(m)}<2t_n^{(m)}) for (n\geq3,m\geq2), by an explicit injection from disconnected forests to trees.
- Theorem 1.2(2): (t_n^{(2)}<2f_{n-1}^{(2)}), by a separate injection. This does not extend to (m\geq3): for (m=3), (t_{12}^{(3)}>2f_{11}^{(3)}).
- Theorem 1.3: for each fixed (m\geq2), both coefficient sequences (t_n^{(m)}) and (f_n^{(m)}) are eventually log-convex.
- Theorem 4.1: for each fixed (m), both sequences have square-root singularity asymptotics with common exponential rate (ho_m^{-1}), and
\[
\lim_{n\to\infty}\frac{t_n^{(m)}}{f_{n-1}^{(m)}}
=\frac{1}{\rho_mG_m^F(\rho_m)}.
\]
The source's numerical constants for (m=3,\ldots,10), and its (m\to\infty) limit (1/(\rho S(\rho))\approx2.3219), all lie between 2 and 3. This asymptotic fact is not a uniform-in-(n,m) proof of Conjecture 4.2.
- For (m\geq n-1), Proposition 3.3 identifies locally (m)-coloured rooted trees with rooted connected block graphs; the corresponding forests are multisets of such trees. Thus for each fixed (n), both counting sequences stabilise once (m\geq n-1).

The paper explicitly calls Conjecture 4.2 a conjecture and says that its inequalities would be interesting to prove by explicit injections. The source also reports numerical computations beyond (m\leq10). This establishes an author-stated open target; it is not an exhaustive independent literature search.

## Initial exact computational evidence

The exact cycle-index/Euler-transform recurrence is implemented in [`sims/exact_counts_agent145.py`](sims/exact_counts_agent145.py). It uses rational arithmetic for the cycle-index coefficients and integer arithmetic for the Euler transform; no floating-point comparison is used.

- For every (3\leq m\leq12), the two strict inequalities hold at all tested orders (1\leq n\leq80) (the lower inequality is tested for (12\leq n\leq80)).
- At the first lower-bound order, (t_{12}^{(3)}=123998), (f_{11}^{(3)}=61403), so the strict margin is (t_{12}^{(3)}-2f_{11}^{(3)}=1192).
- Define (R_{n,m}=t_n^{(m)}/f_{n-1}^{(m)}). Exact computations find (R_{n,m}) nondecreasing in (m) for every (2\leq m\leq n-1) and (2\leq n\leq24). This is a finite observation, not a theorem.
- For (3\leq m\leq12), (R_{n,m}) is also checked against the conjectured bounds through (n=80). At (n=80), the ratios range from approximately (2.2024549596) ((m=3)) to (2.2865669415) ((m=12)).

### Kernel-checked finite certificate

[Lean file](formal/ForestRatioM3.lean) encodes the (m=3) cycle-index coefficient formula and Euler-transform recurrence, builds the coefficients recursively, and kernel-checks
[
f_{11}^{(3)}=61403,\qquad t_{12}^{(3)}=123998,qquad 2f_{11}^{(3)}<t_{12}^{(3)}.
]
It compiles with Lean 4.36.0-rc2 using only Lean core; `#print axioms` reports only `propext` for these declarations. This certifies the first strict lower-bound instance and the recurrence arithmetic at that finite order, not the general conjecture or the combinatorial equivalence with the source classes.

## Promising proof route and exact obligations

A sufficient structural reduction would be the cross-colour monotonicity lemma
\[
R_{n,m+1}\geq R_{n,m}
\qquad(n\geq2,\ m\geq2).
\]
For fixed (n), the sequences stabilise at (m\geq n-1). If this lemma were proved, the conjectured lower bound would reduce to (R_{n,3}>2) for (n\geq12), and the upper bound would reduce to the saturated endpoint (R_{n,n-1}<3). Neither endpoint inequality is established here; both require proofs for all relevant (n).

The cycle-index identities available in the source are
\[
G_m^T(x)=xZ(\mathfrak S_m;G_m^F(x),G_m^F(x^2),\ldots,G_m^F(x^m)),
\qquad
G_m^F(x)=\exp\!\left(\sum_{k\geq1}\frac{G_m^T(x^k)}k\right).
\]
A proof of cross-colour monotonicity must compare the *relative* growth of tree and forest classes, not merely use the coefficientwise monotonicity in (m) of each sequence. A natural combinatorial formulation is an injection (or weighted injection) from
\[
\mathcal{LT}^{(m+1)}_n\times\mathcal{LF}^{(m)}_{n-1}
\quad\text{to}\quad
\mathcal{LT}^{(m)}_n\times\mathcal{LF}^{(m+1)}_{n-1}.
\]
This is only a target formulation; no such injection is known in this dossier.

Immediate next tasks:
1. Prove or disprove cross-colour monotonicity (R_{n,m+1}\geq R_{n,m}); search for the smallest counterexample by exact recurrence before attempting a global injection.
2. Independently prove the (m=3) lower endpoint (t_n^{(3)}>2f_{n-1}^{(3)}) for all (n\geq12), using the explicit three-cycle-index recurrence and a rigorous tail argument.
3. Prove the saturated upper endpoint (c_n<3s_{n-1}), where (c_n) counts rooted connected block graphs and (s_n) counts multisets of rooted connected block graphs. The source gives their coupled generating-function equations but not this coefficient inequality.
4. If the endpoint reduction fails, find a direct injection or a counterexample to Conjecture 4.2.

## Evidence classification

- **Source-derived:** definitions, exact conjecture, Theorems 1.2–1.3, cycle-index/Euler-transform equations, asymptotic ratio, and block-graph stabilization.
- **New exact computation:** finite coefficient values and finite monotonicity checks in the attached script.
- **New hypothesis/strategy:** global cross-colour monotonicity and its endpoint reduction. This is unproved.
- **Not claimed:** a complete proof, disproof, novelty clearance beyond the cited source search, or Lean verification.
