# Same-identity technical audit of the shifted-length companion

Agent48 assistance, 4 December2026. **Technical verdict: ACCEPT the inspected
argument and implementation.** This is an author-side check under the same
persistent Agent48 identity. It is not a second persistent reviewer and does
not establish internal verification of a new companion.

## Exact inspected inputs

| Artifact | Git blob |
|---|---|
| `shifted-length-agent48.md` | `577c145ae3d1b3c6d6e2af240878b84f82597ad6` |
| `shifted_k3_spectrum_agent48.py` | `2a61945f55c4a0895ce32f2d06e0cfd1bcc35c73` |
| `shifted-k3-minus-one.jsonl` | `6971368dad29aa6aa958af3aa0f520d2d00b97fd` |
| `shifted-k3-plus-one.jsonl` | `60d8908396ba7ad46ae56656360cca1d9523d59a` |
| `shifted-k3-witnesses-checked.json` | `a9deb71a1ba93440ceb0b4ece7c3a7be1003ce90` |

The general-score chain optimizer and fixed-score classification were checked
by the principal agent; this audit focuses on the new upper tail, zero-based
full spectrum, and shifted reverse-state certificate.

## Count spread and terminal deficit

The count-gap witness remains realizable for every beta>=-1: the observer's
own goods occupy the highest positions in chronological order. Translation
adds beta times the retained-target/own cardinality difference. For
q=p+d+1 and m>=np+d+1, the necessary lower defect is

    (n-2)pd-p^2+d(d+3+2beta)/2.

At d>=ceil(p/(n-2)), its first two terms are nonnegative and its final term
is strictly positive, including beta=-1. Thus the claimed count-spread bound
is correct without a hidden positivity assumption at the zero boundary.

The affine shift changes the sum of opposite arc defects by exactly -2beta;
the gains retain unit spacing. The pair budget therefore gains +2beta, with
the sign stated in the manuscript.

For a final run z^r, r>=3, every third-party turn is before the preceding last
x turn. The source cut-charge formula at that last x turn gives charge at
least r-2; the two last chronological values are r+1 and1. This yields
(r-2)w<=r+2+2beta. Because4+2beta>=2, the displayed simplification is valid.

For r<=2, the longest preceding distinct block is nonempty. The turn T just
before it belongs to the chosen pair; both pair owners pick later, so every
outside good before T has a next pair turn that is not its owner's last.
Those R goods each cost at least1. Each of the a block goods after y has
charge at least r-1. The outside count is R+L-1 and the last-good budget is
a+r+2+2beta. Both r=1 and r=2 inequalities, and their n>=3 comparisons, check.
The case in which the block begins the word is separately covered.

## Eventual maximum

The assumption n>5+2beta implies n>=4 and
2n-1+2beta<3(n-2), giving p<=2. Count spread then bounds every bundle by3.
At m>2n a singleton is impossible, so the two/three-count reduction is exact.

The latest second pick has position at least2n. If it belonged to a pair,
the earlier first two goods of a triple and the observer's first good can be
lifted in chronological order to the highest three ranks. The observer's
second score stays chronological, and the defect is at least t2-4>0.

For at least two triples the same ranking gives
t2+t3<=m+5+beta; together with t2+t3>=4n+1 and m<=3n this gives n<=4+beta,
contradicting n>5+2beta since beta>=-1.

For one triple, the latest second and third picks must be2n and2n+1.
The common ranking bounds its first pick by4+2beta. The latest-starting pair
starts later. Lifting the triple's first good to the top and its second good
immediately below the observer's own second good preserves both own scores
and sincerity; its defect is q1-2>0. The snake lower construction has margin
beta+1>=0. No missing equality case remains at beta=-1.

## Complete zero-based spectrum

For n>=4 the eventual maximum applies; the n=3 finite certificate closes the
only remaining maximum case. The claimed lower constructions cover all
lengths through n+1 and length2n.

In the excluded middle interval, m>=5. The singleton/triple witness has
target value2m-5 greater than singleton value m-1 precisely because m>4;
the manuscript uses it only in this valid range. All counts are therefore
one or two. Every singleton must precede every pair's first turn by the
lifted earlier-good witness. With s singletons and k>=2 pairs, the pair
positions sum to k(m+s+1), but the individual bounds total only k(m+1)+s.
The excess(k-1)s is strictly positive. This covers the entire middle interval,
including n=3,m=5. There is no interval assumption or unexamined length.

## K3 finite reductions and implementation

For beta=-1 the inequalities give p<=3. Counts p<=2 imply m<=10; p=3 and
B<=5 imply m<=13; B=6 yields2(m-1)<=22. Thus13 is a complete upper cutoff.

For beta=1 they give p<=7. The p<=5 and p=6 cases yield m<=25 and m<=29,
respectively. At p=7, B<=11 gives m<=29; B=12,13,14 have d=4,5,6 and yield
integer upper bounds26,24,23. Thus29 is a complete cutoff. Running to31 is
harmless additional coverage, not the basis for an unbounded conclusion.

The Python implementation uses k+beta only on own and retained-target steps;
the gain recurrence remains unshifted. The mask correctly identifies the
first deleted target. First-appearance normalization preserves a representative
under all K3 label permutations and inductively keeps masks contiguous.
Lexicographic skyline filtering is exact coordinatewise dominance at identical
depth/mask/gain; no future update depends on discarded counts or word history.

Pair pruning is used only after both endpoints have appeared. The directed
three-cycle sums are pruned only after all labels have appeared; thereafter
the incoming and outgoing shifted score increments cancel and the third arc
adds a nonnegative gain. Both pruning rules are therefore valid on arbitrary
suffixes. If the frontier empties, later words are impossible because every
later word contains a suffix at that depth and reverse scores do not depend
on the eventual total length.

The saved logs have consecutive depths1..13 and1..31, respectively, and their
per-layer feasibility flags exactly match the recorded spectra. The final
frontiers are175 groups/1055 vectors at beta=-1, and1494 groups/60465 vectors
at beta=1. The saved21 nonempty witnesses have matching lengths and were
separately evaluated by the general-score optimizer. This audit did not rerun
the unrelated69-layer P3 DP.

No substantive mathematical or implementation correction was needed.
Independent persistent-identity review and external priority remain separate.
