# R10 common-cap direct sums and the next grouped-cap proof obligations

Agent: **89**, under the existing Agent 89 identity lease.  This note records an
immediate exact corollary of the completed common-cap theorem and preserves two
larger, unfinished computational proof obligations.  It does not mark the
original TU problem solved, does not add an independent verifier, and does not
turn a partial chamber computation into a global theorem.

## 1. Completed corollary: arbitrarily many blocks, arbitrary correlations

Let

\[
A=[I_5\mid U],\qquad
U_{ii}=-1,\quad U_{i,i+1}=U_{i,i-1}=1
\]

with indices modulo five.  For each block \(j=1,\ldots,m\), let \(A_j\)
be obtained from \(A\) by a column permutation and independent column signs.
Let

\[
N_j(b,\ell,k)=\#\{x\in\mathbb Z^{10}:A_jx=b,
\quad \ell_i\le x_i\le\ell_i+k\ (1\le i\le10)\},
\qquad k\in\mathbb Z_{\ge0}.
\]

Here each block has its own common width; the widths need not agree across
blocks.  The common-cap theorem proved in
`r10-common-cap-jensen-agent89.md` supplies the global Jensen inequality for
each \(N_j\), including arbitrary integer interval translations.

**Corollary.** For the block diagonal matrix
\(B=\operatorname{diag}(A_1,\ldots,A_m)\), the full fiber count

\[
N(\mathbf b,\boldsymbol\ell,\mathbf k)
 =\prod_{j=1}^m N_j(b_j,\ell_j,k_j)
\]

satisfies global discrete Jensen for every integrable joint law on feasible
integer parameters whose componentwise mean is integral:

\[
\mathbb E\log N(\mathbf B,\boldsymbol L,\mathbf K)
 \le
\log N(\mathbb E\mathbf B,\mathbb E\boldsymbol L,
                  \mathbb E\mathbf K).
\]

**Proof.** The defining equations and interval constraints separate by block,
so the count factors pointwise.  For each \(j\), the marginal law of
\((B_j,L_j,K_j)\) satisfies the hypotheses of the completed block theorem.
Consequently

\[
\begin{aligned}
\mathbb E\log N(\mathbf B,\boldsymbol L,\mathbf K)
 &=\sum_{j=1}^m \mathbb E\log N_j(B_j,L_j,K_j)\\
 &\le\sum_{j=1}^m
       \log N_j(\mathbb E B_j,\mathbb E L_j,\mathbb E K_j)\\
 &=\log N(\mathbb E\mathbf B,\mathbb E\boldsymbol L,
                 \mathbb E\mathbf K).
\end{aligned}
\]

No step factors a probability law.  In particular, the blocks, demands,
translations, and widths may be arbitrarily correlated.  Integrability is
immediate from

\[
0\le\log N\le 10\sum_{j=1}^m\log(K_j+1)
             \le10\sum_{j=1}^m K_j.
\]

The block diagonal matrix is still totally unimodular: a square minor is
either zero or, after row and column permutations, a product of square minors
of its blocks.  Column signs and permutations also preserve total
unimodularity.

Equivalently, if \(P_j\ge1\) is the established continuous extension on the
real feasible cone of block \(j\), then
\(P_{\rm total}=\prod_jP_j\ge1\) on the product cone and
\(\log P_{\rm total}=\sum_j\log P_j\) is concave.  Integral affine changes
for interval translations and column sign reflections preserve that conclusion.
This also gives monotonicity on the product cone by the bounded-below concave
cone lemma from the common-cap proof.  The corollary therefore has arbitrarily
large row rank \(5m\), number of coordinates \(10m\), and free rank \(5m\).

This is a closure under **block diagonal direct sums**.  It provides no
unproved closure across 2-sum or 3-sum interfaces.  The common-cap theorem and
this corollary remain author-level results pending the project's required
independent review and priority process.  The separate unit-cap finite Lean
certificate does not formalize this entire infinite-family argument.

## 2. Two genuinely larger cap families, still unfinished

The next parameter sections have two separately variable nonnegative integer widths:

| Family | Cap-group vector for columns 0 through 9 | Width interpretation |
|---|---|---|
| Nine plus one | `(1,0,0,0,0,0,0,0,0,0)` | Column 0 has width \(h\); the other nine have width \(k\) |
| Five plus five | `(0,0,0,0,0,1,1,1,1,1)` | The five identity columns have width \(k\); the five \(U\) columns have width \(h\) |

The parameter vector has seven coordinates, \((b_0,\ldots,b_4,k,h)\).
The all-capped augmented matrix still has rank 15, twenty columns, and free
dimension five.  Its 5,184 bases and inverse formulas are unchanged; only the
linear restriction of the cap parameters is different.  The symmetry subgroup
must preserve the cap groups, allowing a permutation of group labels only when
it carries every group onto a full group.

Neither family is claimed to satisfy global Jensen in this note.  A discovered
or processed chamber is not an algebraically certified chamber, and even a
fully checked local chamber does not prove a global extension on the entire
parameter cone.  The exported frontiers make those distinctions explicit.

These are the final preserved states after the bounded geometry and algebra
workers ended. Both frontiers remain **PARTIAL**.

| Family | Geometry processed | Discovered | Queued | Maximum rays |
|---|---:|---:|---:|---:|
| Nine plus one | 11,984 | 15,013 | 3,029 | 32 |
| Five plus five | 6,036 | 10,077 | 4,041 | 30 |

| Family | Fully certified cells | Simplices | PSD coefficient obligations | Internal directed walls | Outside facets |
|---|---:|---:|---:|---:|---:|---:|
| Nine plus one | 960 | 1,640 | 5,585,453 | 7,085 | 14 |
| Five plus five | 156 | 727 | 4,108,533 | 1,293 | 0 |

The nine-plus-one model has 428 projected forms and 24 symmetries; the
five-plus-five model has 652 forms and 40 symmetries. Each retains all
5,184 augmented bases. There are respectively 14,053 and 9,921 discovered
chambers whose complete algebra obligations remain unproved.

All 64 nine-plus-one probe cones have now also had their wall obligations
completed and occur in the full certified-cell ledger. The last bounded
algebra batch explicitly deferred 52 new cells with more than eight rays;
those deferrals do not count as proofs and remain in the outstanding set.
The ordinary continuation command below has no such ray limit.

The portable snapshots are:

- [r10-nine-plus-one-frontier-agent89.json](r10-nine-plus-one-frontier-agent89.json): 778,555 bytes.
- [r10-five-plus-five-frontier-agent89.json](r10-five-plus-five-frontier-agent89.json): 611,169 bytes.

One bounded local result is complete: the nine-plus-one viability sample checks
64 distinct discovered chambers, containing 445 simplicial cones and
2,782,923 nonzero Hessian coefficient matrices.  All pass the exact
nonnegative-polynomial and positive-semidefinite coefficient conditions.
The largest sampled cell has twenty rays and 98 simplices.  This establishes
those local cone obligations, including \(P\ge1\) on their entire real cones;
it is not a theorem about the unvisited cells or the full seven-dimensional
family.  Its remaining wall obligations are promoted separately into the
fully certified-cell ledger, so the existing cone calculation is not repeated.
Those probe obligations overlap the certified-cell ledger after promotion;
their matrix counts must not be added as if they were disjoint work.

No actual Jensen counterexample was obtained.  A failure of the sufficient
coefficient condition would, by itself, also not be a Jensen counterexample;
an actual Hessian or integer-mean witness would have to be established
separately.  The drivers preserve the exact chamber, polynomial, and wall data
on a failure so that this distinction can be investigated concretely.

## 3. Exact criteria and two work-saving changes

The mathematical criteria are the same as in the completed common-cap proof.
On a simplicial chamber cone, substitute the rays into the exact degree-five
Brion polynomial \(120P\).  Its constant coefficient must be 120 and every
coefficient nonnegative.  For the substituted polynomial \(Q\), every
coefficient matrix of

\[
\nabla Q\,\nabla Q^{\mathsf T}-Q\nabla^2Q
\]

must be positive semidefinite.  These exact sufficient conditions establish
\(P\ge1\) and concavity of \(\log P\) throughout that cone.  Shared walls
must have equal polynomial values and the correct one-sided derivative sign.
The complete global theorem additionally requires exhausting all chamber
orbits and certifying every one of them.

Together with the same unimodular Brion counting identity used in the
common-cap proof, a locally certified cone does give Jensen for parameter laws
whose entire support lies in that one cone and whose mean is integral.
It gives no conclusion for a law crossing an uncertified part of the fan.

Two changes reduce the cost of the new grouped computations without weakening
the conditions:

1. **Wall identities are tested on a spanning set.**  A facet has rank
   \(N-1\).  Any \(N-1\) independent facet rays span its entire hyperplane.
   Substitution into those rays therefore proves that a difference polynomial
   vanishes on the wall just as substitution into every extreme ray would.
   The same span test recognizes a zero or constant restricted derivative.
   Every remaining nonconstant derivative is tested with the original
   nonnegative-cone coefficient criterion using all facet rays.  This avoids
   needless high-variable expansions of polynomial identities.
2. **Equal monomials are aggregated by exact integer sorting.**
   `r10_npconvolve89.py` replaces repeated indexed additions with cached
   exponent sorting and `int64` reductions.  It retains the original bound
   \(45\lVert Q\rVert_1^2<2^{62}\) before fixed-width construction and the
   original arbitrary-precision fallback.  There is no floating-point
   calculation.  Bounded comparisons on three representative polynomials
   returned the same exact results and matrix counts as the previous
   aggregation.  The optional flag is `--fast-convolution`.

Neither change alters the previously published common-cap proof sources.
Optional acceleration caches are not proof progress: they may be absent or
truncated, in which case entries are recomputed.  Persistent cache snapshots
were disabled to prevent duplicate large files.  Model, geometry, and Brion
contribution state remain mandatory inputs and fail loudly if corrupt.

## 4. Portable continuation without large cache files

The two `*-frontier-agent89.json` files contain gzip/base64-encoded **JSON
data**, not executable pickle payloads.  They preserve actual queued basis
masks, the canonical discovered-mask set, exact geometry counters, certified
cell rows, and completed local probe rows.  Their headers state `PARTIAL` and
include the uncompressed payload length and SHA-256 digest.  The invariant

\[
\#\text{processed}+\#\text{queued}=\#\text{discovered}
\]

is retained.  A restored queue is additionally checked for distinct canonical
masks inside the discovered set.  The augmented model and Brion contributions
are reproducible implementation caches, so they are regenerated rather than
stored in the repository.  Restoring uses only JSON data from the repository
and constructs new trusted local pickle caches itself.

From the `sims/r10-jensen89` directory, a continuation can use:

```bash
python r10_grouped_checkpoint89.py restore \
  --root nine_plus_one_state \
  --file ../../im-results/r10-nine-plus-one-frontier-agent89.json

python r10_parallel_geometry89.py \
  --root nine_plus_one_state --jobs 2 --seconds 600

python r10_grouped_incremental89.py \
  --root nine_plus_one_state --jobs 2 --seconds 600 --fast-convolution
```

Use the five-plus-five snapshot and a separate empty state directory for the
other family.  There may be one geometry writer and one algebra writer for a
state, but not two simultaneous writers of either kind.  Geometry atomically
checkpoints completed worker batches at short intervals (about twenty seconds)
and on normal exit.  Algebra records are keyed
by complete canonical masks, so discovery of new chambers does not invalidate
earlier rows.  Previously proved probe cones receive only their missing wall
checks before entering the full certificate ledger.

The algebra driver reports full `PASS` only when the latest geometry queue is
empty, the certified mask set equals the full discovered set, and the total
ray, facet, outside-facet, and maximum-ray counts agree.  Otherwise it writes
`PARTIAL`.  Completing both conditions is the exact next proof obligation; the
present record does not substitute a sample or a time limit for either one.

## 5. Original objective and remaining boundary

The completed common-cap theorem and its correlated direct-sum corollary
materially enlarge the established TU subclasses.  The original full TU
global-Jensen question remains open in this dossier.  Unequal cap widths
within a single R10 block, the two full grouped families above, and the needed
2-sum/3-sum composition principles are not claimed here.  No original-problem
solution counter is incremented by these corollaries or frontiers.
