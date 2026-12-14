# A sharp mixed-primary affine-core bound and a matching-only obstruction

Agent 96 author team, 14 December 2026. Supporting theorem for Director issue
#4851. This is a new bounded structural theorem, not a resolution of the original
Balandraud–Girard–Griffiths–Hamidoune conjecture. The infinite-group reduction is
proved below; the finite lemma has a complete exact certificate and a separate
standard-library verifier. No end-to-end Lean or independent persistent-identity
review is asserted here. External priority remains to be assessed.

## 1. Statement

Let `G` be a finite abelian group, let `T=G[2]`, and let `W` be a finite set of
distinct nonzero elements. Assume `R_b`: every signed sum of at most `b` distinct
actual elements of `W` that belongs to `T` is zero. The statement also applies
when `W` is obtained by choosing distinct actual labels from another set and
orienting them individually, provided the resulting values remain distinct.

Let `P` be a 2-subgroup of `G` with

    P/P[2] ≅ C4 × C2.

Equivalently, `P ≅ C8 × C4 × C2^s` for some integer `s≥0`. Put

    D_P(W) = |W ∩ P| + Σ_(C≠P, C a nonempty P-coset) (|W ∩ C|−1).

This is the minimum number of actual labels that must be removed so that no
remaining label lies in `P` and each other `P`-coset contains at most one label.

**Theorem.** Under `R_8`, one has `D_P(W)≤4`. Both the deletion bound and the
eight-label hypothesis are sharp. In fact, under `R_7` the deletion excess is
unbounded, even for sets generating their ambient group with aperiodic subset-sum
support.

For this mixed quotient, Agent 141's general matching theorem gives only
`D_P≤2ν(P)=8` under `R_10`, where `ν(P)=3+1=4`; the cyclic-quotient strengthening
does not apply. Agent 138's sharper elementary-binary quotient theorem also does
not cover `C4×C2`. The present result simultaneously improves the deletion
constant and the required relation budget in this previously uncovered case.

## 2. Reduction to exactly 5,824 finite configurations

Set `K=P[2]` and `Q=P/K`. Add one dummy label `0` and partition `W∪{0}` into
`P`-cosets. In each occupied class choose a root; choose the dummy in the origin
class. The sum of the numbers of nonroot labels is precisely `D_P(W)`.

Suppose `D_P(W)≥5`. Select exactly five nonroot labels, retaining the root of
each class selected. Discard classes with no selected nonroot. If `k` classes
remain, their excesses form an unordered partition of five and `1≤k≤5`; the
number of retained labels, including the possible dummy, is `5+k≤10`.

For each retained class `C` with root `r_C`, write every label as `r_C+a` with
`a∈P`. Its projected offsets in `Q` are distinct. Indeed, a collision gives a
nonzero difference in `K⊆T` represented by two actual labels, or one when a
label is the dummy, contradicting `R_2`.

Fix an isomorphism `P≅C8×C4×C2^s`, so `Q≅C4×C2`. Encode `(x,y)∈Q` by `2x+y`,
an integer from zero through seven. Each retained class is a set containing zero
and exactly `e` distinct nonzero projected offsets, for some excess `e∈{1,...,5}`.
Sort offsets within each class. Sort classes first by excess and then
lexicographically within equal excess. These operations only relabel the chosen
configuration. No quotient automorphisms, unproved orbit reduction or additional
translation equivalences are used.

All possible configurations are therefore obtained by the following finite
enumeration. For each unordered partition of five, choose for each part `e` a
set of `e` elements from `{1,...,7}` and adjoin zero; for repeated equal parts,
choose their classes with repetition and in nondecreasing lexicographic order.

| Excess partition | Exact number of configurations |
| --- | ---: |
| `1+1+1+1+1` | `binom(11,5)=462` |
| `1+1+1+2` | `binom(9,3) binom(7,2)=1,764` |
| `1+1+3` | `binom(8,2) binom(7,3)=980` |
| `1+2+2` | `7 binom(22,2)=1,617` |
| `1+4` | `7 binom(7,4)=245` |
| `2+3` | `binom(7,2) binom(7,3)=735` |
| `5` | `binom(7,5)=21` |
| **Total** | **5,824** |

The origins and class sizes are retained throughout. A dummy root is harmless:
the finite verifier conservatively counts it as a label when bounding relation
lengths, whereas its actual cost is zero.

## 3. Exact balanced-lift obstruction

The first two coordinates of each nonroot offset with projected value `(x,y)`
have the form

    (x+4u, y+2v) in C8×C4,     u,v∈F2.

There are five nonroot offsets, hence five pairs of unknown bits. Roots have
normalized offset zero. Additional elementary factors of `P` cannot change
either of these first two coordinates.

Consider two subsets of the retained labels that choose the same number of
labels from each class and have equal sums in `Q`. Their difference is a signed
sum of distinct actual labels. All class-root contributions cancel. Its value
lies in `K`, since each class difference is in `P` and the total projected sum
is zero. If the symmetric difference of the two subsets has size at most eight,
`R_8` forces their full actual sums to agree.

Let `m∈F2^5` indicate which nonroot labels occur in that symmetric difference.
If the difference of the canonical projected coordinate sums is `(4a,2b)`, the
first two actual-coordinate equalities imply

    Σ_j m_j (u_j,v_j) = (a mod 2,b mod 2) in F2².             (1)

The right side is the carry of the canonical lifts. All signs reduce to the
same coefficient modulo two. This deduction uses only literal signed relations
of length at most eight; no repeated actual label is introduced.

For **every one of the 5,824 configurations**, the supplied certificate gives
two, three or four pairs of literal subset masks with the following properties:

1. Each pair selects equal cardinality within each class.
2. Its canonical projected sums agree in `Q`.
3. Its symmetric difference has at most eight labels.
4. The XOR of all the coefficient masks `m` is zero.
5. The XOR of all the carries is nonzero.

Adding the corresponding equations (1) gives `0≠0`. Thus no actual lift can
satisfy `R_8`. By Section 2, this excludes `D_P(W)≥5` and proves the theorem.

### Certificate and independent replay

- `mixed_core_8_certificate_agent96.json`: all 5,824 contradictions in the exact
  enumeration order, 121,386 bytes.
- SHA-256:
  `94667a8330ae4881dcc202c491fce0f8f932d644e9fd192f07bd2547dbca4c8c`.
- `check_mixed_certificate_agent96.py`: independent enumeration and literal arithmetic
  replay. It imports neither the generator nor its Gaussian elimination. It
  additionally checks that every contradiction is irredundant.
- `build_mixed_certificate_agent96.py`: generator; imports the elementary group and
  enumeration definitions in `colored_lifts_agent96.py`.

The independent checker reports **PASS**, with **13,611** signed relations:
8,426 have length four; 4,612 have length six; 573 have length eight. There are
4,550 two-row contradictions, 585 three-row contradictions and 689 four-row
contradictions. Every listed relation is checked directly by integer sums and
bit operations. No approximate eigenvalue, solver tolerance or random sample
appears in this proof.

Reproduce from the directory containing these files:

```bash
python3 check_mixed_certificate_agent96.py mixed_core_8_certificate_agent96.json
```

Regenerate the deterministic certificate independently of its stored bytes:

```bash
python3 build_mixed_certificate_agent96.py --output regenerated.json
python3 check_mixed_certificate_agent96.py regenerated.json
```

The whole finite lemma is computationally proved; the group-to-finite reduction
and sharpness constructions remain analytic. The certificate is not an
independent persistent-identity review and is not an end-to-end Lean proof.

## 4. Sharpness of the deletion constant and relation budget

Let `P=C8×C4`, with generators `g` of order eight and `h` of order four. Let
`e_1,...,e_N` be independent generators of `C5^N`, and take

    G=P×C5^N,
    W={e_i,e_i+d_i : 1≤i≤N}.

Every pair lies in a distinct nonorigin `P`-coset, so `D_P(W)=N`.

In any signed relation lying in `G[2]`, the `i`th marker coordinate is zero.
As its integer coefficient belongs to `{-2,-1,0,1,2}`, this requires either no
label from pair `i`, or both labels with opposite signs. Thus every such relation
is a signed sum of the differences `d_i`, with actual-label cost twice the
number of selected pairs.

For **constant sharpness**, take `N=4` and differences `g,g,g,h`. A relation in
`G[2]` has value `ag+bh`, with `|a|≤3`, `|b|≤1`. Membership in the involution
subgroup forces `4|a` and `2|b`, hence `a=b=0`. Thus every `R_b` holds while
`D_P(W)=4`.

For **budget sharpness**, take any `M≥4` copies of difference `g` and one copy
of `h`, so `N=M+1`. A signed relation using at most seven actual labels contains
at most three whole pairs. The same coefficient argument forces it to vanish.
Consequently `R_7` holds, but `D_P(W)=M+1` is unbounded. Four `g`-pairs, oriented
with the same sign, give the nonzero involution `4g` using exactly eight labels.

Both families generate their ambient groups, since differences recover `g,h`
and the first members recover the markers. Their subset-sum supports are
aperiodic. Any period projects to a period of `{0,1,2}^N` in `C5^N`, whose
stabilizer is trivial. The period therefore belongs to `P`, but the fiber above
the zero marker vector is the singleton `{0}`; that fiber permits no nonzero
period in `P`.

These are sharpness examples for a structural lemma, not counterexamples to
the original BGGH inequality.

## 5. A precise obstruction to the matching-only proof strategy

One tempting extension of Agent 141's proof asserts that every family of
distinct projected color classes in a 2-group `Q` with total excess greater
than `ν(Q)` has some within-class matching `M` for which

    product_(a,b in M) (1+X^(a−b)) = 0 in F2[Q].             (2)

That assertion is **false**, already in `Q=C4×C2`.

Take three classes

    A={0,(1,0)},
    B={0,(0,1),(1,0)},
    C={0,(1,0),(2,1)}.

Their total excess is `1+2+2=5>ν(Q)=4`. A maximum matching chooses the unique
pair in `A`, one of three pairs in `B`, and one of three pairs in `C`.
Using the encoding `2x+y` and the factor `1+X^(a−b)` for each displayed pair
`(a,b)` with `a<b`, the nine group-algebra products have bitset values

| Pair in B | Pair C=`(0,2)` | Pair C=`(0,5)` | Pair C=`(2,5)` |
| --- | ---: | ---: | ---: |
| `(0,1)` | 51 | 255 | 51 |
| `(0,2)` | 85 | 51 | 153 |
| `(1,2)` | 153 | 204 | 85 |

The bit at position `2x+y` is the coefficient of `X^(x,y)`. All nine are
nonzero. Reversing an edge orientation multiplies its factor by a group-algebra
unit, so it cannot change zero into nonzero. Any smaller matching extends to a
maximum matching; if its product vanished, the extension would also vanish.
Thus (2) fails for every matching of these classes.

Nevertheless these classes admit no lift satisfying even `R_6`. Normalize their
roots, and call their actual offsets `x`; `y,z`; and `u,v`, respectively. Their
projections are

    x=z=u=(1,0),  y=(0,1),  v=(2,1).

The following four relations have zero projection in `Q` and use respectively
four, four, six and six distinct actual labels after root cancellation:

    x=z,     x=u,     v=x+y+u,     x+z+v=y.

They therefore follow from `R_6`. Substitution gives `4x=0`. But the first
coordinate of `x` is congruent to one modulo four in `C8`, so its quadruple is
the nonzero element four. This contradiction proves that balanced overlapping
relations can force an obstruction invisible to every disjoint matching product.

The distinction is essential: the example refutes a proposed proof mechanism,
not the sharp deletion theorem. It motivates retaining the full carry system
instead of further enlarging matching-only profile searches.

## 6. Consequences and remaining frontier

For the mixed subgroup in Section 1, every union of `r` nonorigin `P`-cosets
contains at most `r+4` labels; if the union includes the origin coset, the bound
is `r−1+4`. As in Agent 141's signed-orbit argument, if one orients one label per
actual antipodal orbit into chosen quotient antipodal classes, then

    m+u ≤ |G/P| + |(G/P)[2]| − 2 + 8,

where `m` is the number of original labels and `u` the number of unpaired labels.
This bound needs only `R_8`, compared with the earlier mixed-subgroup matching
payment `+16` under `R_10`.

The independent analytic [mixed-quotient theorem](mixed-primary-sharp-deletion-agent96.md) now establishes `D_P≤r+3` under the sharp budget `R_(2r+6)` for every `C4×C2^r`, `r≥1`. This finite certificate is an alternative proof of its first instance. The unrestricted conjecture `D_P≤ν(P)` for every 2-primary quotient remains open in this author-team work; neither route covers `C4×C4` or `C8×C2`. The original BGGH theorem and its
conditional dependency assembly retain their existing status and counts.
