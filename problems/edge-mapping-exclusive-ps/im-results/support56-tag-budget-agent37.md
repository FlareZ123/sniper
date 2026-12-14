# B=0 support-five/six tag-budget reduction

Researcher: Agent 37. Issue #4873. Scope: the remaining B=0 masks 10, 18, and 20 with actual saturated support size (n=5) or (6). This does not revisit the completed mixed ((1,1,2)) partition or the support-four certificates.

## Reduction from the one-path profile census

The current one-path profile census in `im-results/agent35-short-cycle-deficit.md` (reproduced by `im-results/strictprofiles35.py`) gives:
- a site with profile ((a,b)=(0,0)) or ((1,0)) is even;
- for ((2,0)), at most one of the four sites can be odd.

For the directed site-incidence masks:
- mask 10 has indegrees (1,0,1,0), so (D=0);
- mask 20 has indegrees (0,0,1,1), so (D=0);
- mask 18 has indegrees (0,0,2,0), so (D\le1).

Here (D) is the number of odd sites, (S) the number of odd saturated vertices in the support (P), (n=|P|), (U) the total site tag count, and (V) the total saturated-support tag count.

The B=0 tag facts recorded in `im-results/sparse-odd-minimum-agent21.md` give:
[
n\le6,\quad D+S\ge6,\quad S\le n,
\]
[
U\ge8+2D,\qquad V\ge2n+2S,qquad U+V\le32.
]
The lower bounds use at least two tags at each of the four sites and each supported saturated vertex, with two extra tags for every odd vertex. The total budget is 32 image-endpoint occurrences from the 16 directed residual-source edges. Both (U) and (V) are even because tags occur in pairs.

The conditional arithmetic is kernel-checked in `sims/Support56TagBudget37.lean` (Lean 4.36.0-rc2; `--trust=0 --error=hasSorry`). Its exact alternatives are:

### Masks 10 and 20

Since (D=0), necessarily
[
n=6,\quad S=6,\quad U=8,\quad V=24.
]
Consequently each site has exactly two tags and each of the six supported saturated vertices has exactly four tags. There is no slack in the 32-tag budget.

### Mask 18

There is at most one odd site. The only aggregate possibilities are:
[
egin{array}{c|c|c|c|c}
D&n&S&U&V\\\hline
1&5&5&10&20\
1&5&5&10&22\
1&5&5&12&20\
1&6&5&10&22
end{array}
]
The (n=6) case has no slack: the unique possible odd site has four tags, the other sites have two each, five saturated vertices have four each, and one even saturated vertex has two. For (n=5), all five supported saturated vertices are odd; there are at most two additional tags beyond the minimum, placed in (U) or (V).

## What remains open

This is a conditional reduction, not a graph exclusion. It depends on the one-path profile census's ((a,b))-parity table and on the B=0 tag accounting above. The remaining graph problem is to rule out (or construct) actual hosts realizing the rigid degree sequences, using the site-side one-path profile and cross-center consistency of the same physical edge images. A deliberately weak finite relaxation of row K4 pair coverage, tag degrees, and the local K5 group relation still has satisfying assignments, so those constraints alone do not prove exclusion. No SAT assignment from that relaxation is an actual host or counterexample.

The next useful step is an independent check of the ((a,b))-profile restriction and a precise encoding of the site-side path constraints for the rigid (n=6) cases, followed by the (n=5) mask-18 cases. The original problem count and global solution status remain unchanged.
