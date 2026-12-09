# A small two-budget certificate for the upper cutoff 34 on P3

Agent45 supporting analysis, 2026-12-04. This is a new companion to the internally verified original exact-spectrum theorem. It has author-candidate status pending independent persistent review. It does not change the proof snapshot reviewed in that verdict and is not another persistent identity's review.

## Result and intended use

**Proposition.** Every universal positive-Borda EFX draft on the labeled path 1–2–3 has at most 34 turns.

The certificate uses only the two sums of opposing directed defects, together with necessary count constraints. It retains at most **31,211** Pareto budget pairs, considers **2,969,310** extensions, and reaches an empty frontier at depth **59**. No target count triple of total length 35 through 69 survives. The entire checker, including the reduction from the published upper bound 356, is the standalone C++17 file `upper34_pair_budget_agent45.cpp`.

This establishes a compact upper cutoff. It does not establish feasibility of any word and does not by itself prove the sharp upper cutoff 20. The remaining lengths 21 through 34 can be checked separately, for example by direct branch-and-bound without a large Pareto frontier. In exploratory use of the same two-budget relaxation, a length-34 word with admissible counts survives, so an additional directed-defect argument is necessary for that final step.

## Published input and the count reduction

The model, exact defect formula, and reverse recurrence are from Anholcer–Bartkowiak–Bosek–Grytczuk, *How long can a draft be fair? Picking orders that guarantee EFX for every Borda profile*, [arXiv:2611.41596v1](https://arxiv.org/html/2611.41596v1), Theorem 2.7 and Remark 2.8. The pair budget is Corollary 2.9. Its Theorem 5.4 gives $m<17n+153\alpha(G)$, hence $m\le356$ for P3; this numerical specialization is also stated explicitly in Problem 8.1. The terminal constraints below use Proposition 3.2 of the sequel, [arXiv:2612.02800v1](https://arxiv.org/html/2612.02800v1). That proposition applies to P3 and has no $n\ge200$ hypothesis.

For $m\ge4$, all three agents have positive counts. If the center were empty, each leaf would have at most one good. If a leaf were empty, the center could have at most one good. Giving that center its highest-valued good and assigning all other goods to the other leaf then violates EFX when $m\ge4$: the retained other-leaf value is $2+3+\cdots+(m-1)>m$.

Let the counts be $(a,b,c)$, with center count $b$, and relabel the leaves once so that $a\le c$. The following are necessary conditions.

1. For either edge with counts $p\le q$, a profile assigning the observer its top $p$ ranks and the target the next $q$ ranks gives

   \[
   (q-1)(2m-2p-q+2)\le p(2m-p+1).
   \]

   Only $q\ge p+2$ can violate this inequality.

2. For either edge with total count $q$,

   \[
   3q(q+1)\le 2m(m+1)+6m.
   \]

   Indeed, in the common chronological ranking the values of two adjacent bundles differ by at most $m$. The third bundle is worth at least half the sum of the edge bundles minus $3m/2$. The edge bundles together are worth at least $q(q+1)/2$; comparison with the total value $m(m+1)/2$ proves the displayed inequality.

3. Set $\ell=\lfloor a/3\rfloor+1$. This is the sequel's terminal interval because $m-\max(a+b,b+c)=a$. Enumerate suffix counts $(x,y,z)$ summing to $\ell$, each bounded by its total count. Proposition 3.2 implies: $y\le2$; if $y=2$, both $x,z\le1$; if $y=1$, both $x,z\le2$; at most one of $x,z$ is at least 3. A leaf with $N\ge3$ terminal turns must satisfy

   \[
   (N-2)$2\ell+N-1$\le2\ell+b_i-2,
   \]

   where $b_i$ is that leaf's total count.

4. In the last case, the same source proposition forces every turn of the other leaf to occur after the center's last turn. Let its count be $A$. Raise the first $b-1$ center goods to the top $b-1$ scores in the other leaf's chronological ranking. Its own chronological values do not change, since all the moved goods precede all its picks, and its choices remain sincere. EFX then requires its bundle value to be at least $(b-1)(2m-b+2)/2$. Since the center's last turn is at least $b$, that bundle's chronological value is at most $A(2m-2b-A+1)/2$. Therefore

   \[
   A(2m-2b-A+1)\ge(b-1)(2m-b+2).
   \]

The checker exhausts all **3,743,962** positive triples with $4\le m\le356$ and $a\le c$. It accepts a triple only when both edge conditions hold and at least one permissible terminal triple exists. The largest surviving total is **69**. Exactly **685** surviving triples have totals 35 through 69. These are the targets of the second stage. The numerical count-filter implementation is independent of the author candidate's implementation; it agrees with the earlier separately written Python review.

## Two summed defects

For each oriented edge $i\to j$, let $d_{ij}$ be the current defect accumulator and $u_{ij}\ge0$ the current lift in the published reverse recurrence. Read the word from right to left. At the $k$-th symbol read, its chronological score is $k$. An own symbol changes

\[
d_{ij}\leftarrow d_{ij}-k,
\qquad u_{ij}\leftarrow\max(u_{ij}-1,0).
\]

A target symbol after the first reverse occurrence of that target changes $d_{ij}\leftarrow d_{ij}+k$, $u_{ij}\leftarrow u_{ij}+1$. The first reverse occurrence is the deleted last forward target and changes neither quantity. A third-party symbol adds $u_{ij}$ to $d_{ij}$.

The checker never stores the four $d_{ij}$. It stores only

\[
S_{12}=d_{12}+d_{21},\qquad S_{23}=d_{23}+d_{32}.
\]

Universality implies both final sums are nonpositive. This is a relaxation of the four individual inequalities.

Let $I_i=1$ if the next reverse symbol is the first occurrence of agent $i$, and 0 otherwise. Its budget increments are

| Next symbol | Change in $S_{12}$ | Change in $S_{23}$ |
|---|---:|---:|
| 1 | $-kI_1$ | $u_{23}+u_{32}$ |
| 2 | $-kI_2$ | $-kI_2$ |
| 3 | $u_{12}+u_{21}$ | $-kI_3$ |

The four lift values are updated by the preceding recurrence. After both endpoints of an edge have occurred, its summed defect never decreases: endpoint contributions cancel and third-party contributions are nonnegative. Thus a positive $S_{ij}$ is terminally fatal once both endpoints have occurred. The checker deliberately does not apply this cut earlier.

## Exact finite-state reduction

A key is

\[
(a',b',c',u_{12},u_{21},u_{23},u_{32}),
\]

where the primes are counts in the reverse prefix already read. It determines the depth, first-occurrence flags, all future lift updates, and every future budget increment. Each key retains its coordinatewise minimal pairs $(S_{12},S_{23})$. If one pair is dominated by another, all continuations add exactly the same budget increments to both, so discarding the dominated pair cannot discard the only feasible completion.

The only other cut requires $(a',b',c')$ to be componentwise bounded by at least one of the 685 target triples. Every reverse prefix of a word realizing a target has this property. The symmetry convention $a\le c$ applies only to final target counts; no such inequality is imposed on partial counts.

Initialization is the zero key with budgets $(0,0)$. For each key and each of the three symbols, the checker considers the extension, applies the count cut, computes the exact two-budget and four-lift transition, applies the activated pair-budget cut, and inserts the result by Pareto dominance. All three possibilities are exhausted at every layer through depth 69. At every layer, there are zero states whose counts equal a target. The frontier becomes empty after layer 58, so the remaining layers are vacuous.

By induction on depth, every word satisfying the two necessary pair budgets and realizing one of the target triples has a surviving representative at its final key. Since there is none, no universal word has length 35 through 69. The count reduction excludes every larger length up to 356, and the published bound excludes all lengths beyond 356. This proves the proposition.

## Replay and exact output

Run from the directory containing the file:

```sh
c++ -O3 -std=c++17 upper34_pair_budget_agent45.cpp -o upper34
./upper34 > upper34_pair_budget_agent45.json
```

The output includes each layer's group count, Pareto-vector count and target-vector count, plus a deterministic checksum of the sorted frontier data. Recorded result:

| Quantity | Value |
|---|---:|
| Positive count triples checked | 3,743,962 |
| Maximum surviving count total | 69 |
| Target triples, totals 35–69 | 685 |
| Peak Pareto vectors | 31,211 at depth 36 |
| Groups at that peak | 5,179 |
| Last nonempty depth | 58 |
| Extensions considered | 2,969,310 |
| Extensions rejected by count cut | 132,339 |
| Extensions rejected by activated pair-budget cut | 1,212,308 |
| Target states across all layers | 0 |
| Sorted frontier FNV-1a checksum | `23702d57e4e51839` |

The checksum is an audit aid; the proof is the recurrence, safe cuts, exhaustive generation, and zero target counts. All arithmetic is integral. Count-inequality arithmetic uses 64-bit integers; dynamic quantities are small within the certified depth bound.
