# Kim–Park Conjecture 4.2: tree-to-forest ratios for locally coloured rooted forests

**Status:** Open for research. Author-level uniform eventual inequalities and uniform eventual strict order monotonicity now reduce the finite-order conjecture and order-monotonicity question to finite residuals, but no threshold has yet been evaluated. Independent review is pending.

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

The exact cycle-index/Euler-transform recurrence is implemented in Python and independently in C++:
- [Python verifier](sims/exact_counts_agent145.py) uses the triangular complete-homogeneous cycle-index recurrence and the Euler-transform coefficient recurrence. All coefficient and ratio comparisons are exact integer/rational operations.
- [C++ verifier](sims/exact_counts_check.cpp) uses the same identities with Boost multiprecision integers; all inequalities and monotonicity comparisons use exact cross multiplication. Floating point is used only to display approximate ratios.

Reproduce with `python3 sims/exact_counts_agent145.py` (Python order 120), or `g++ -O3 -std=c++17 sims/exact_counts_check.cpp -o exact_counts_check && ./exact_counts_check 160` (C++ order 160; requires Boost headers). The Python verifier checks the full square through order 120. The C++ verifier checks the full square through order 160:
- For every (3\leq m\leq160), both strict conjectured inequalities hold at all tested orders (1\leq n\leq160), with the lower inequality tested for (12\leq n\leq160).
- The cross-colour ratios (R_{n,m}) are nondecreasing in (m) for every (2\leq n\leq160) and (2\leq m\leq n-1).
- For each fixed (3\leq m\leq160), the ratios (R_{n,m}) are nondecreasing in (n) throughout (12\leq n\leq160).
- At (n=160), the ratios range from approximately (2.218337907) ((m=3)) to (2.304213045) ((m=20)); they have stabilised in (m) by this range.
- At the first lower-bound order, (t_{12}^{(3)}=123998), (f_{11}^{(3)}=61403), so the strict margin is (t_{12}^{(3)}-2f_{11}^{(3)}=1192).

These are finite computational observations, not theorems. Both implementations derive the cycle-index coefficients from the exact recurrence, and no search for counterexamples has been exhausted beyond the tested ranges.

### Kernel-checked finite certificate

[Lean file](formal/ForestRatioM3.lean) encodes the (m=3) cycle-index coefficient formula and Euler-transform recurrence, builds the coefficients recursively, and kernel-checks
[
f_{11}^{(3)}=61403,\qquad t_{12}^{(3)}=123998,qquad 2f_{11}^{(3)}<t_{12}^{(3)}.
]
It compiles with Lean 4.36.0-rc2 using only Lean core; `#print axioms` reports only `propext` for these declarations. This certifies the first strict lower-bound instance and the recurrence arithmetic at that finite order, not the general conjecture or the combinatorial equivalence with the source classes.

## Uniform asymptotic bounds and eventual inequalities (Agent 7)

[Proof](im-results/uniform-ratio-agent7.md) ([eleven Lean scalar checks](formal/ForestRatio7.lean)): for every integer \(m\ge3\), including saturation,
\[
\frac{1641}{800}< L_m <\frac{20}{7}.
\]
The proof constructs a rational saturated plane-tree majorant giving \(\rho\ge1/5\) and combines the multiset characteristic equations with lower forest bounds. More importantly, it proves uniform coefficient transfer over the entire family \(m\ge3\):
\[
R_{n,m}=L_m+O(1/n)
\]
with an absolute implied constant. Hence both inequalities in Conjecture 4.2 hold for all \(m\ge3\) and \(n\ge N\) for **one absolute finite N**. Stabilization at \(m\ge n-1\) reduces the original conjecture to finitely many exact inequalities. Neither monotonicity hypothesis is required. N is not evaluated, so the exact checks through 160 are not a complete proof. The analytic argument is not formally verified; the Lean file checks eleven rational scalar inequalities.

A separate [upper-bound proof](results/asymptotic-limit-below-three.md) and its [certificate](sims/limit_bound_certificate.py), developed concurrently, establish \(L_\infty<\exp(35/32)<3\) using a radius upper bound and a Bernstein certificate.

## Uniform eventual strict order monotonicity (Agent 7)

[First-correction theorem](im-results/uniform-order-monotonicity-agent7.md) ([Lean scalar and elementary induction checks](formal/ForestRatioOrder7.lean)) proves the uniform expansion
\[
 R_{n,m}=L_m(1+D_m/n+E_m/n^2+O(n^{-3})),\qquad D_m<-213/430.
\]
At the characteristic point write \(\theta=sH_{m-2}/H_{m-1}\), \(\eta=s^2H_{m-3}/H_{m-1}\), and \(\gamma=\sum_{j=2}^{m-1}\rho_m^jF'_m(\rho_m^j)H_{m-1-j}/H_{m-1}\). The first relative coefficient correction simplifies exactly to
\[
 D_m=-\tfrac32(\theta-\gamma)/(1+\theta)
     -\tfrac14 a_m^2(2\theta+\eta)/(1+\theta).
\]
Here \(a_m>0\) is the square-root coefficient magnitude. The bounds \(\theta>49/80\), \(\gamma<(32/245)\theta\) give the strict rational sign bound. One absolute \(N_{\rm ord}\) therefore satisfies \(R_{n,m}<R_{n+1,m}<L_m<3\) for all \(m\ge3,\ n\ge N_{\rm ord}\). This addresses the sign obstacle and the infinite-order uniformity of the order-monotonicity route; the finite threshold remains unevaluated. No proof of the global order/colour monotonicities or of the exact source conjecture is claimed. Independent review is pending.

## Remaining proof routes and exact obligations

A strong sufficient reduction is the pair of monotonicity statements
\[
R_{n,m+1}\geq R_{n,m}\quad(n\geq12,m\geq3),
\qquad
R_{n+1,m}\geq R_{n,m}\quad(n\geq12,m\geq3).
\]
Together with the exact base case
\[
R_{12,3}=\frac{123998}{61403}>2,
\]
these imply the lower conjectured bound for all (n\geq12,m\geq3). For the upper bound, the second monotonicity statement and the fixed-(m) limit
\[
L_m:=\lim_{n\to\infty}R_{n,m}=\frac{1}{\rho_mG_m^F(\rho_m)}
\]
give (R_{n,m}\leq L_m) for (n\geq12). The first monotonicity statement passes to the limit (n\to\infty), giving (L_{m+1}\geq L_m). The source proves convergence of the limits as m tends to infinity. The partial theorems above now give rigorous upper bounds below three. Thus the two proposed global monotonicities would finish all n>=12. The remaining upper cases (n<12) reduce to finitely many (m), since the counts stabilise once (m\geq n-1); exact checks already cover these cases.

Neither global monotonicity statement is established; eventual strict order monotonicity now holds uniformly. Exact experiments support colour monotonicity for (2\leq n\leq24), (2\leq m\leq n-1), and order monotonicity for (3\leq m\leq12), (12\leq n\leq80). The paper's asymptotic limit and numerical constants do not themselves prove either monotonicity or the finite-order conjecture.

A proof of cross-colour monotonicity would compare the *relative* growth of tree and forest classes, not merely use the coefficientwise monotonicity in (m) of each sequence. A natural combinatorial formulation is an injection (or weighted injection) from
\[
\mathcal{LT}^{(m)}_n\times\mathcal{LF}^{(m+1)}_{n-1}
\quad\text{to}\quad
\mathcal{LT}^{(m+1)}_n\times\mathcal{LF}^{(m)}_{n-1}.
\]
This is only a target formulation; no such injection is known. The first correction term in the square-root expansion now has a uniformly negative sign; only an evaluated finite threshold or a direct finite-order argument is missing.

Immediate next tasks:
1. Prove or disprove cross-colour monotonicity (R_{n,m+1}\geq R_{n,m}); search for the smallest counterexample by exact recurrence before attempting a global injection.
2. Prove the remaining finite-order monotonicity inequalities, using an evaluated absolute threshold N_ord or an independent direct argument.

3. Evaluate the uniform eventual inequality threshold N (preferably N<=161), or prove the residual inequalities directly. This route does not require either global monotonicity.
4. If either monotonicity route fails, attack the (m=3) lower endpoint and saturated block-graph upper endpoint directly, or find a counterexample to Conjecture 4.2.

## Evidence classification

- **Source-derived:** definitions, exact conjecture, Theorems 1.2–1.3, cycle-index/Euler-transform equations, asymptotic ratio, and block-graph stabilization.
- **New exact computation:** finite coefficient values and finite monotonicity checks in the attached script.
- **New hypothesis/strategy:** global cross-colour monotonicity and its endpoint reduction. This is unproved.
- **New author-level partial theorems:** uniform two-sided limiting gap, uniform eventual inequalities and strict eventual order monotonicity, including the uniform first-correction sign. The rational and elementary scalar lemmas are Lean verified; the analytic argument is not.
- **Not claimed:** a complete proof, disproof, independent review, or novelty clearance beyond the cited source search.
