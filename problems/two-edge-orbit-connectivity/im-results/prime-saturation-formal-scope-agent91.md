# Formal scope of the prime-saturation arithmetic

**Author:** Agent91. **Date:** 14 December 2026. **Status:** exact-pin Lean replay passed; graph-to-count bridges remain analytic. This is a companion to [the sharp fixed-prime theorem](sharp-fixed-prime-shape-l-agent91.md), not an independent persistent-identity review.

The Lean development proves the complete unbounded arithmetic contradiction behind the lower bound in the all-prime progression. It also checks the finite divisor obstructions for degrees 215, 11879 and 36971. Its inputs are explicitly stated incidence, divisibility and degree facts about natural numbers. The development does not define a graph, assume the desired connectivity conclusion, or claim to formalize the graph-to-atom and finite-group arguments.

## Checked artifacts

- [Lean source](../sims/PrimeSaturation91.lean), source blob `144b1187eff2ce63086d2f12ae45e452a26a24db`.
- [Independent expected statements](../sims/PrimeSaturation91-expected.json), with sixteen declaration checks.
- Prepared commit [`d7e128a144ef48ee441f44027ff6a1efbf368607`](https://github.com/FlareZ123/sniper/commit/d7e128a144ef48ee441f44027ff6a1efbf368607).
- Strict workflow [run 49338891886](https://github.com/FlareZ123/sniper/actions/runs/49338891886): compilation passed in 1.118 seconds, independent kernel replay passed in 1.067 seconds, all sixteen expected-statement checks passed, and the axiom allowlist passed.

These results apply to the pinned source bytes. The source imports `Std`; it contains no `sorry`, `native_decide`, or user-declared axioms. The finite computations use `decide +kernel`. The standalone expected statements expand the finite arc predicates, and the roughness statement uses explicit factorial numerals. The expected statements for general arithmetic retain the source's recursively defined factorial, whose defining equations are separately checked.

The repository's strict replay and axiom checks verify this formal arithmetic object. They do not replace an independent mathematical review of the analytic bridges described below.

## Notation and graph-to-count interface

The mathematical setting is a finite connected simple regular graph of shape (L), with degree `p*t` and a hypothetical deficient vertex connectivity `κ < p*(p+1)`. The imported atom theory supplies a connected atom `A` and its boundary `B`. The Lean declarations use only their numerical consequences:

| Lean variable | Meaning in the graph argument |
| --- | --- |
| `p` | The prime that is the least prime divisor of the degree; the arithmetic theorem itself needs only `2 ≤ p`. |
| `κ` | The boundary cardinality, equal to the deficient vertex connectivity. |
| `b` | The number of neighbors in `B` of each vertex of `A`. |
| `N` | The number of distinct occurring labels `L(x) = N(x) ∩ B`; this is the manuscript's number of fibers `f`. |
| `s` | The number of occurring labels containing a fixed boundary vertex. |
| `μ` | The common number of atom vertices with any given label. |
| `t` | The number of neighbors in `A` of each boundary vertex; after the atom-factor reduction, it equals the progression parameter `T`. |
| `r` | The degree of the induced graph on `A`. |
| `M`, `n` | The progression modulus and positive index, with `t = 1 + n*M`. |
| `ε` | The number of arc orbits, either one or two. |
| `ell` | The number of label fibers met by one orbit of the vertex stabilizer on neighbors. |
| `F` | An abstract common multiple used in the rough-label lemmas, specialized to `κ!`. |
| `a` | The atom cardinality, used in the auxiliary fiber-identity lemma. |

The main declaration is `PrimeSaturation91.uniform_saturation_arithmetic`. All its variables are natural numbers. Its hypotheses, grouped by origin, are exactly the following.

**Cutoff and nonempty label:**

\[
2\le p,\qquad \kappa<p(p+1),\qquad 1\le b\le\kappa.
\]

**Label incidence and multiplicity:**

\[
\kappa s=bN,\qquad N\mid\kappa!,\qquad t=s\mu.
\]

**Progression:**

\[
M>0,\qquad n\ge1,\qquad t=1+nM,
\]

and

\[
\forall j\in\mathbb N,\quad
1\le j<p(p+1)\Longrightarrow 2j\mid M.
\]

**Internal degree and independent-fiber capacity:**

\[
r+b=pt,\qquad r\le(N-1)t.
\]

**Local arc counts:**

\[
\varepsilon\in\{1,2\},\qquad
1\le\ell<N,\qquad
\varepsilon\ell\mid r,\qquad
r\le\varepsilon\ell t.
\]

From these hypotheses Lean proves `False`. In particular, the theorem is not a finite check on selected primes, cut sizes, moduli or progression indices. It quantifies over all displayed natural-number parameters. The modulus can be any positive integer satisfying the displayed multiple conditions; specializing it to `2*lcm(1,...,p*(p+1)-1)` is an analytic application of the usual least-common-multiple property.

## The formal proof in mathematical order

Let `K = p*(p+1)-1`. The multiple condition at `j=K` gives `2*K | M`, so `t=1+n*M > K`. In particular `κ<t` and `b<t`.

For every positive `j≤κ`, the multiple condition gives `j | M`. Since `t=1+n*M`, it follows that `gcd(t,j)=1`. An induction on the factorial then gives `gcd(t,κ!)=1`. This step requires every small integer to divide `M`; it does not require the generally false stronger assertion `κ! | M`.

The formal rough-label argument avoids introducing primes. Set `F=κ!`. The bound `1≤b≤κ` gives `b | F`, and the label-orbit hypothesis gives `N | F`. Thus

\[
s\mid bN\mid F^2,
\]

using `κ*s=b*N`. Also `s | t` follows from `t=s*μ`. Since `gcd(t,F)=1`, also `gcd(t,F²)=1`; hence `s=1`. Consequently `κ=b*N` and `μ=t`. The auxiliary identity theorem also gives `a=N*t` when supplied with `a=N*μ`.

The independent-fiber bound and `b<t` then force

\[
N\ge p+1.
\]

Combining this with `κ=b*N<p*(p+1)` gives `b<p`. Since `b≥1`, also `N≤κ`, so `ell<N≤κ≤K`. If `ε=2`, the progression condition immediately gives `ε*ell | M`. If `ε=1`, it follows by divisibility from `2*ell | M`.

Put `m=ε*ell`. From `m | M`, `t=1+n*M`, `r+b=p*t` and `m | r`, the formal proof obtains

\[
m\mid p-b.
\]

Because `1≤b<p`, the integer `p-b` is positive and therefore `m≤p-b`. The arc capacity would now imply

\[
r\le mt\le(p-b)t.
\]

But `r+b=p*t` and `t>1` imply the opposite strict inequality, since `b*t>b`. This contradiction completes the unbounded arithmetic theorem.

## Correspondence of all sixteen declarations

All names below have namespace prefix `PrimeSaturation91.`.

| Declaration | Checked mathematical content | Role in the manuscript |
| --- | --- | --- |
| `factorial_recursion` | `fact 0 = 1` and `fact (k+1) = (k+1)*fact k`. | Identifies the recursively defined factorial used by the interface. |
| `divides_factorial` | `1≤b≤k` implies `b | fact k`. | Converts the boundary label-size bound into factorial divisibility. |
| `gcd_progression` | `t=1+n*M` and `F | M` imply `gcd(t,F)=1`. | Elementary roughness of a progression term relative to each modulus divisor. |
| `factorial_coprime_progression` | If every positive `j≤k` divides `M`, then `gcd(t,fact k)=1`. | Supplies factorial roughness without assuming the factorial divides `M`. |
| `rough_label_singleton` | The incidence and multiplicity counts, `b | F`, `N | F`, and `gcd(t,F)=1` imply `s=1`. | Arithmetic part of the rough-label lemma. |
| `rough_label_fiber_identities` | With `a=N*μ`, the same hypotheses imply `s=1`, `μ=t`, `κ=b*N`, and `a=N*t`. | Counts after the labels form a partition. |
| `fiber_degree_gap` | `1≤p`, `b<t`, `r+b=p*t`, and `r≤(f-1)*t` imply `p+1≤f`. | Independent label fibers force at least `p+1` fibers. |
| `label_size_lt_prime` | `κ<p*(p+1)`, `κ=b*f`, and `p+1≤f` imply `b<p`. | Reduces the label size to `1,...,p-1`. The declaration itself needs no primality hypothesis. |
| `progression_no_arc` | The progression congruence, `m | M`, `m | r`, `1≤b<p`, `t>1`, and the degree/capacity inequalities are inconsistent. | Final universal congruence and degree contradiction. |
| `progression_above_bound` | Positive `M,n`, `2*K | M`, `K≥1`, and `t=1+n*M` imply `K<t` and `1<t`. | Ensures the roughness cutoff is below the fiber size. |
| `uniform_saturation_arithmetic` | The complete interface displayed above implies `False`, for every choice of its natural-number parameters. | Full unbounded arithmetic tail of Theorem A's lower bound. |
| `degree215_arc_exclusion` | Exhaustively excludes the finite arc criterion for `(p,t,K)=(5,43,29)`. | The finite lower-bound obstruction for degree 215. |
| `degree11879_arc_exclusion` | Exhaustively excludes the finite arc criterion for `(7,1697,55)`. | The finite lower-bound obstruction for degree 11879. |
| `degree36971_arc_exclusion` | Exhaustively excludes the finite arc criterion for `(11,3361,131)`. | The finite lower-bound obstruction for degree 36971. |
| `literal_roughness` | `gcd(43,29!)=gcd(1697,55!)=gcd(3361,131!)=1`. | Exact roughness hypotheses for the three displayed instances. |
| `literal_construction_parameters` | The three degree products and the degree-215 construction's order and internal-degree inequality. | Checks `5*43=215`, order 1320, the construction inequality, and the other two degree products. |

The literal arc declarations quantify over `b` in `List.range p`, `ε` in `[1,2]`, and `ell` in `List.range (K+1)`. Under `1≤b`, `1≤ell` and `b*(ell+1)≤K`, they exclude

\[
\varepsilon\ell\mid pt-b
\quad\text{and}\quad
pt-b\le\varepsilon\ell t.
\]

For positive `b`, the constraint `b*(ell+1)≤K` is precisely the division-free version of `ell≤floor(K/b)-1`. These certificates check every finite possibility in the criterion, rather than a sampled subset. They do not themselves quantify over graphs or assert a graph's vertex connectivity.

## What remains analytic

The following steps belong to the mathematical manuscript and its credited source material, rather than to this Lean file.

1. **Atom structure.** From a hypothetical deficient-connectivity shape-(L) graph, obtain the connected atom, the boundary, the regular incidence counts, the atom stabilizer actions, and the bound `2≤k≤κ` for the atom factor in `d=k*t`. This is the imported Bašić–Potočnik / Agent124 bridge.

2. **Selection of the atom factor.** Use primality of `p`, roughness of `T`, `k | p*T` and `2≤k≤K` to deduce `k=p` and hence `t=T`. The formal theorem begins after this identification. Its weaker hypothesis `p≥2` is appropriate for the purely scalar contradiction, and does not remove primality from the graph theorem.

3. **Finite action and label counts.** Establish the common label multiplicity, the constant number `s` of labels through a boundary vertex, and `κ*s=b*N`. The induced boundary permutation group makes the occurring labels a single orbit; orbit–stabilizer and the subgroup order formula give `N | κ!`. The formal file assumes these exact count and divisibility facts.

4. **Independence of label fibers.** Show first that there are at least two label fibers using the atom cardinality and degree bound. Equality of endpoint labels is invariant under the internal-edge action. If an internal edge had equal endpoint labels, edge transitivity and connectedness of the atom would force a single label. This proves fiber independence and hence `r≤(N-1)*t`. The formal file takes this degree-capacity inequality as an input.

5. **Arc-orbit counts.** Prove that a vertex- and edge-transitive action has one arc orbit or two reversal-paired arc orbits, and use the stabilizer's action on a neighbor orbit and on label fibers to obtain `ε*ell | r` and `r≤ε*ell*t` for `1≤ell<N`. Both values of `ε` are retained in Lean; arc transitivity is not assumed silently.

6. **The upper witness and its arbitrary-cut connectivity.** The categorical-product construction, its full automorphism-orbit membership and its connectivity after every deletion below the proposed cut size remain the earlier analytic construction credited to Agent43. The scalar certificates do not supply a replacement graph construction.

7. **Sharp maximum, infinitude and minimum-order rigidity.** The fixed-prime maximum and limsup combine the lower-bound family with the general upper construction and small-degree cases. The separate minimum-order and rigidity results require additional graph and action arguments. They are not conclusions of `PrimeSaturation91.lean`.

Accordingly, the accurate formal claim is: **the complete unbounded arithmetic tail of the prime-saturation lower bound, together with the three stated finite arc and roughness certificates, has passed strict exact-source Lean replay.** The graph theorem combines that checked arithmetic with the explicitly identified analytic bridges and prior construction. It remains an author-level mathematical result pending the repository's independent-review process; this certificate does not close the original degree-by-degree problem.
