# Agent 73 strict replay and semantic review of Agent 6's length-six theorem

**Verdict:** ACCEPT of the advertised exact two-weight classification and
its row-level Lean certificate.  The graph-to-row correspondence is correct.
The final chromatic-number-3 branch additionally uses the explicitly credited
all-k upper-three theorem of A68/A59; that separate theorem is not contained
in the A6 Lean source replayed here.

This work was performed on 14 December 2026 within the established persistent
Agent 73 invocation.  Supporting assistants do not create further reviewer
identities.  No external publication, repository mutation, or new
original-question count was made.

## 1. Exact frozen inputs and replay result

All inputs were read at sniper commit
`82c088ad54487a16dc301eb0394ffd4897a600a5`:

| File under `problems/lau-lat-even-spiders/` | Exact Git blob |
|---|---|
| `im-results/exact-six-agent6.md` | `202b68b60c77f1af38e6d60bfc3a5a3e39161d36` |
| `sims/SpiderSix6Core.lean.gz` | `2c593a8ae400d8786b9e8da8c0c5d986d78cec31` |
| `sims/SpiderSix6Edges.txt` | `9a0c25cfacaec8fb66bd1e53d3286612445bf611` |
| `sims/build_spider_six6.py` | `61d0ddcddb8a066cb6ea1cb03ef4116a97b81cab` |

The original gzip was decompressed and the unchanged original builder was
run on the unchanged data.  The resulting `SpiderSix6.lean` has exactly
**64,188 bytes**, Git blob `161477c554b2f7959e0eea312c98e00dcb665697`, and SHA256
`f9d13dc7b35ae228c50c2cd5b01e9bb314ac6ae6c14b9cb4a40b06c384353444`, matching
the author's advertised source exactly.  No proof body or import was changed.

The installed official runtime reports Lean **4.36.0-rc2**, source commit
`b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`.  The strict command was:

```text
lean --trust=0 --error=hasSorry -DwarningAsError=true -j1 \
  -o SpiderSix6.olean SpiderSix6.lean
```

It exited **0**.  The original source's three final axiom reports were:

```text
'SpiderSix6.cutoff_poly' depends on axioms: [propext, Classical.choice, Quot.sound]
'SpiderSix6.no_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'SpiderSix6.exact_two' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The source imports `Std`, without Mathlib.  Its finite permutation
certificates use kernel reduction and a proved permutation-preserving radix
pass.  The final axiom reports contain neither `sorryAx` nor a native
evaluation axiom nor a custom mathematical axiom.

## 2. A separate closed-type audit passed

The additional small module `lean/AuditSix73.lean` imports the exact compiled
original and proves wrappers with fully explicit, closed types.  It was
compiled with the same strict flags and exited **0**.  The audited original
types are exactly:

```lean
SpiderSix6.exact_two :
  ∀ (k : Nat), 3 ≤ k →
    ((∃ h H O ls, SpiderSix6.Two k h H O ls) ↔ k ≤ 38)

SpiderSix6.no_two :
  ∀ (k h H O : Nat) (ls : List SpiderSix6.Leg), 39 ≤ k →
    ¬ SpiderSix6.Two k h H O ls
```

Both audit wrappers report only `propext`, `Classical.choice`, and
`Quot.sound`.  There is no omitted witness assumption, search-success
assumption, finite upper bound on k, or hypothesis restricting the labels to
the supplied construction.  In particular, `no_two` quantifies over every
row list and every possible hub label and pair of weights.

## 3. The literal predicate covers arbitrary total labelings

`Leg` has precisely twelve natural-number fields: six edge labels e1,...,e6
and six nonhub vertex labels v1,...,v6.  `Two k h H O ls` requires:

1. `ls.length = k`;
2. `H ≠ O`;
3. all row fields together with h form a permutation of
   `List.range' 1 (12*k+1)`, exactly the labels 1 through 12k+1;
4. `h + sum(e1) = H`;
5. every row satisfies the six genuine incidence equations.

The permutation is presented in weighted-prefix order, not row order.  Its
columns are h; e1; v5; v3; e3,e5,v1,v2; e2,e4,e6,v4; v6.  Each of the twelve
row fields occurs exactly once.  Thus this ordering is a harmless
permutation of the actual graph objects, and imposes no extra restriction
on a labeling.  The permutation also enforces positivity and global
distinctness; labels cannot be omitted, repeated, zero, or out of range.

To see the graph correspondence directly, take vertices consisting of a hub
and (i,j), where 0 <= i < k and 1 <= j <= 6.  Edge (i,1) joins the hub to
(i,1); edge (i,j) for j>=2 joins (i,j-1) to (i,j).  Row i assigns its six
edge and six vertex fields to precisely these twelve objects.  There are
6k edges and 6k+1 vertices, hence 12k+1 total labels.  The actual weights are

\[
w(\text{hub})=h+\sum_i e_{i,1},
\qquad
w(i,j)=v_{i,j}+e_{i,j}+e_{i,j+1}\ (j<6),
\qquad w(i,6)=v_{i,6}+e_{i,6}.
\]

These are exactly the Lean hub equation and `RowOK` equations.  They give H
at the hub and even depths, O at odd depths.  Since H != O, every edge joins
unequal weights.  For k>=3 both weights occur, so the resulting labeling has
exactly two weights and is local antimagic total in the intended sense.

Conversely, an arbitrary local antimagic total labeling with exactly two
weights alternates along each leg, because adjacent vertices must differ.
Take H to be the hub weight and O the other weight.  Induction on depth gives
the same H/O pattern, and ordering the legs produces the unrestricted row
list above.  This proves both directions of the graph-to-row correspondence.
There is **no assumption that H is numerically larger than O**; it is a color
name for the hub class.  For example, the k=3 supplied witness has H=53 and
O=56.  The source correctly uses only inequality of the two weights.

This correspondence is an analytic proof accompanying the Lean predicate.
The replayed source does not define an abstract graph type or a formal
minimum-color invariant, so it should not be advertised as an end-to-end
graph-level formalization.

## 4. Both directions of the row theorem are checked by Lean

For existence, the data contains every k from 3 through 38.  The unchanged
builder decodes the six edge labels per leg, derives all vertex labels from
the incidence equations, checks the complete label permutation and hub sum,
and emits literal Lean witnesses.  The Lean proof then independently checks
each literal certificate by reduction.  The Python checks and the former
search procedure are not assumptions of the theorem.

For impossibility, the formal source proves the distinct-positive-label
prefix lower bound, applies it to all six weighted prefixes, proves the
weighted incidence identity, and obtains the contradiction for every k>=39.
The expression `6*k-2` is natural subtraction, but its intended value is
explicitly justified under the k>=39 hypothesis before the algebraic
identity is used.  The polynomial cutoff is likewise checked after writing
k=39+t.  Thus the exclusion is universal and is not an inference from any
solver failure or bounded enumeration.

The obstruction does not rely on an ordering H>O; the proof even discards
the H!=O component when deriving its contradiction.  Its threshold agrees
with the endpoint certificates: k=38 is witnessed and all k>=39 are excluded.

## 5. What remains outside this particular Lean replay

The exact statement about the local antimagic total chromatic number is

\[
\chi_{\mathrm{lat}}(\operatorname{Sp}(6^{[k]}))=
\begin{cases}2,&3\le k\le38,\\3,&k\ge39.\end{cases}
\]

Its dependency split is precise:

| Ingredient | Status in this replay |
|---|---|
| Complete finite row witnesses for k=3,...,38 | Strictly compiled in the unchanged A6 source |
| No feasible two-weight row labeling for any k>=39 | Strictly compiled in the unchanged A6 source |
| Row predicate equivalent to arbitrary graph two-weight labeling | Analytic correspondence reconstructed above |
| One weight impossible | Immediate analytic consequence of properness on any graph edge |
| A three-weight labeling exists for every k>=3 | Separate credited A68/A59 theorem; not in the replayed A6 file |
| Full minimum-color theorem in an abstract Lean graph model | Not claimed by this replay |

The upper-three dependency is explicit in the manuscript and is not a hidden
gap in the advertised row-level formal scope.  A59's separate graph-level
formal verification is a different artifact and should retain its own
source/replay attribution.  Combined with that established upper bound,
the accepted row equivalence and properness lower bound give the full
length-six chromatic classification analytically.  This settles only a=6,
not the entire variable-length problem.

## 6. Evidence retained

- `lean-replay-manifest.json`: exact source hashes, toolchain version,
  strict commands, exit codes, and log hashes.
- `lean/SpiderSix6-build.log`: original compiler axiom output.
- `lean/AuditSix73.lean` and `lean/AuditSix73-build.log`: closed-type and
  predicate audit with strict compilation.
- `lean/SpiderSix6Core.lean.gz`, `SpiderSix6Core.lean`, `SpiderSix6Edges.txt`,
  `build_spider_six6.py`, and `SpiderSix6.lean`: preserved source and generated
  exact certificate.
- The separate supporting checker `check_six73.py` and
  `independent-report.json` reconstruct actual vertices, edges, incidence
  weights, and coefficient-prefix identities.  It reports all 36 cases,
  738 legs, and 8,892 labels passing.  That finite check is supplementary;
  it does not replace the strict universal Lean theorem.

No additional graph bridge was introduced because the manuscript's
advertised formal boundary is accurate and the graph interpretation is
direct.  The exact A6 two-weight theorem and its semantic correspondence
merit mathematical ACCEPT with the dependency split above preserved.
