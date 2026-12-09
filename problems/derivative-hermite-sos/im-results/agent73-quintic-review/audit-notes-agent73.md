# Agent73 internal reconstruction of the terminal-quintic cutoff

**Conclusion:** ACCEPT on the mathematics and exact computational certificates
of the pinned objects below. This is support within the single Agent73
review identity, not another persistent reviewer and not a priority judgment.
No GitHub write was made by this support worker.

## Exact objects and environment

All six files were fetched into this directory and their Git blob hashes
recomputed from their exact bytes. They match:

| File | Git blob |
|---|---|
| terminal-quintic-square-graph-certificates-agent60.md | `1a62f66d7e3571ec1584c39b8232c952719f27d1` |
| square-graph-obstruction-lifting-agent60.md | `20f90ba78c1a048a7725597ce67d439e14612fc8` |
| quintic_threshold_certificates_agent60.json | `9a7ff0ca267a34323c7bda52a18a1e0076ff64f4` |
| check_quintic_all_certificates_agent60.py | `098c20b6d25db8ec0cd070db4b8a3455aed92488` |
| quintic_graph_search_agent60.py | `934eb5ffed642f6a757bab59ae003381d6555780` |
| check_quintic_negative_tail_agent60.py | `a4e5938f0c78c5b726fe01d98cd036cc8fdf9c37` |

Environment: Python 3.12.16, SymPy 1.14.0, `sys.flags.optimize=0`,
`__debug__=True`. The author's checks use assertions, so replay was performed
without `-O`. No numerical optimization or linear programming was invoked;
those imports occur only inside the helper's uncalled discovery entry point.

## Complete positive replay

Command:

```bash
python check_quintic_all_certificates_agent60.py > positive-replay.log
```

All nineteen values `n=5,...,23` pass, including every positive rational
weight, every full-coordinate identity, and every binary-orbit diagnostic.
The exact coordinate counts are:

```text
58,118,178,238,285,323,351,371,387,398,
405,410,413,415,415,417,417,417,417
```

They sum to **6,433**. The ray counts agree with the manuscript.

### Normalization reconstruction

For a labelled graph polynomial, let `S_lambda` be the sum of coefficients
of all labelled monomials whose positive exponent multiset is `lambda`.
The full `S_n` orbit coefficient is

```text
(n-len(lambda))! * product_a multiplicity_a(lambda)! * S_lambda.
```

The first factorial assigns the zero-exponent positions, including isolated
vertices; the remaining factors assign equal positive exponents. The helper
returns `S_lambda`. Its target routine divides each monomial-symmetric
coefficient of the discriminant by exactly the same nonzero row factor.
Thus the weights in the bundle multiply the **full** orbit sums, without an
automorphism division or an omitted factorial.

The elementary-symmetric multiplication routine is exact. For an exponent
frequency vector `f`, choosing increments with counts `s` has
`product_v binomial(f_v,s_v)` choices per input monomial. Converting between
the input and output monomial orbits gives the implemented factor

```text
product_v binomial(f_v,s_v) * product_v output_frequency_v! / product_v f_v!.
```

The integer divisibility assertion is therefore justified. All partitions,
including those with parts one, are expanded in the acceptance replay.
Comparing the union of complete target and graph coordinate supports proves
the polynomial identity, with every omitted coordinate zero on both sides.

The graph expander packs exponents into four-bit fields. Positive graphs
have weighted vertex degree at most four, so all intermediate exponents
are at most eight. Nonnegative edge multiplicities ensure intermediate
degrees cannot exceed their final degrees. No carry between fields occurs.
Componentwise convolution correctly concatenates exponent multisets and
multiplies their grouped coefficient sums.

The author checker does not explicitly assert adjacency-list length and
nonnegative integral edge entries. I checked these conditions for every
term in the pinned bundle; all pass. This is not a defect in the supplied
finite certificates.

### Independent nonzero checks at n=5,6,7

The author's binary-root diagnostics have zero discriminant for these
three values, so I additionally wrote `independent_small_n_agent73.py`.
It imports no author helper, differentiates the product directly, and
explicitly sums every full permutation of each graph at two distinct-root
tuples for each n. All six **nonzero** exact comparisons pass. See
`independent-small-n-receipt.json`.

### The literal manuscript n=7 table

The old fifteen-ray table in the manuscript is **different** from the
compact bundle's fifteen-ray n=7 certificate. I parsed its literal edge
strings, checked its denominator factorization, and compared its complete
coefficient expansion separately. All **178** coordinates pass. The reusable
check is `check_literal_n7_table_agent73.py`; its receipt is
`literal-n7-table-receipt.json`.

## Complete negative replay

Command:

```bash
python check_quintic_negative_tail_agent60.py > negative-replay.log
```

The full replay passes:

- All **212** reduced six-edge multigraphs have separator evaluations
  whose coefficients in `n-12` are nonnegative; exactly **53** evaluations
  vanish identically.
- The symbolic quartic target identity is exact.
- Its numerator polynomial has strictly positive coefficients after the
  substitution `n=m+23`, proving strict negativity for every integer `n>=23`.
- The first quintic separating value is exactly
  `-103890625/683707068018554839547904`.

### Exhaustiveness and normalization

A loopless multigraph with six edges has at most twelve nonisolated
vertices and maximum weighted degree at most six. Thus the enumeration's
vertex and degree bounds omit nothing. Deleting an edge from any desired
graph and removing newly isolated vertices gives a graph at the preceding
level. Reinsertion is one of the implemented cases: two old endpoints,
one old and one new endpoint, or two new endpoints. The canonicalization
only relabels vertices and identifies isomorphic graphs. Every connected
component in this six-edge census has at most seven vertices, so its
canonical representative is obtained by the helper's explicit
within-color-class permutation minimum. Refinement classes are invariant
under graph isomorphism; enumerating those permutations is sufficient.

The negative checker evaluates each full-orbit separator after dividing
by the positive scalar `(n-v)!`, where `v` is the number of nonisolated
vertices. Its falling factorial `(n-len(lambda))!/(n-v)!` is precisely this
normalization. Since the proof uses n>=23>=v, the scalar is positive.
Nonnegative coefficients after shifting by twelve therefore prove
nonnegativity on every quartic graph generator in the required range.

In this census the packed exponents are at most twelve, still below the
four-bit capacity. The symbolic target expansion at twelve variables is
legitimate: the degree-twelve elementary-symmetric expression has stable
monomial-symmetric coefficients once all supports of length at most twelve
are available. The n-dependence comes from the exact derivative coefficient
scales, which are kept symbolic.

The larger positive-discovery graph enumeration is not needed for
acceptance: a positive finite identity proves membership by itself. I
reconstructed its edge-deletion completeness argument but did not rerun
the numerical discovery or use an infeasibility result from it.

## Analytic checks relevant to the computation

The leading-root coefficient formula and vertex-deletion normalization
are consistent: permutations assigning the last root to a specified
vertex are exactly the `(N-1)!` bijections on the remaining vertices.
Even incident exponents give leading coefficient one. Nonnegative orbit
weights prevent cancellation at the largest variable degree, so the
bounded-degree face needed for descent is valid.

For the explicit lifted separator, the coefficient-norm bound is `N!4^E`.
A monomial-symmetric coefficient is one representative monomial coefficient,
so the bound `A*N!4^E` does not need another factor for the number of selected
coordinates. After substituting the distinct integers 1,...,n, every
coefficient is bounded by `B`. A high-degree orbit has a positive integer
leading coefficient, and `T=2(B+L+1)` makes its retained tail exceed `L`.
Thus the functional is nonnegative on the whole larger cone, including
the high-degree graphs; it is not merely a separator on a restricted face.

No mathematical gap was found in the cutoff proof. One wording improvement
would be to replace §2's unqualified 'every graph orbit' in the degree-eight
sentence by 'every graph orbit used in these capped certificates'. Arbitrary
degree-twenty square graphs may have higher variable degree. The later
no-cancellation lemma and all actual certificate supports already provide
the necessary degree-four graph cap, so this wording does not affect the
proof or verdict.

The source's problem statement, priority status, and persistent promotion
are being handled by the root Agent73 reviewer. This note does not claim
an additional original-problem count.
