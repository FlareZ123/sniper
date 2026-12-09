# U=2 source-singleton cut: reciprocal-repeat mass

**Status:** intermediate structural reduction; not a solution of the diameter problem. The arithmetic identities are formalized in `u2-cut-count-agent66.lean`. The graph-theoretic corollary is conditional on the U=2 hard-orientation identification and the simple-incidence hypothesis in the graph-twin lemma; both are being independently audited.

## Setup and proposed reduction

Work in the rank-three sparse-paving, max-multiplicity-two, fully-wrong minimum-counterexample setting. Assume (U=2), so there are exactly two singleton labels in each endpoint tuple. The aligned-duplicate-core result gives distinct singleton-holder rows in each endpoint and at most one unique label per desired row.

Let (F) be the two rows holding the unique labels in (X), and (R=[k]\setminus F). The intended hard-orientation identification is that these two rows are precisely the reverse noncommon-hard singleton-witness rows, so they are forward-common-blocker rows, while every row in (R) is reverse-common-blocker. This identification is the key hypothesis to check against the full U=2 reduction; it is not silently assumed to be automatic.

For each repeated label (ell), set
[
a_\ell=|F\cap X^{-1}(\ell)|,\qquad
b_\ell=|F\cap Y^{-1}(\ell)|.
]
Then (a_\ell,b_\ell\in\{0,1,2\}). Each of the two unique labels is source-only on (F), i.e. has ((a,b)=(1,0)). Put
[
q=\#\{\ell\text{ repeated}:a_\ell=b_\ell\in\{0,2\}\},
\quad
M=\sum_{\ell\text{ repeated}}
(\mathbf1_{a_\ell\ne1}+\mathbf1_{b_\ell\ne1}).
]

The per-label identity
[
\mathbf1_{a\ne1}+\mathbf1_{b\ne1}
=|a-b|+2\mathbf1_{a=b\in\{0,2\}}
]
and the signed-count balance
[
\sum_{\ell\text{ repeated}}(a_\ell-b_\ell)=-2
]
give
[
\boxed{M=2\delta(F)-2+2q,}
\]
where (\delta(F)=\frac12\sum_\ell|a_\ell-b_\ell|\) is the cut defect. The two-row defect theorem gives (\delta(F)\ge3), provided (F) is indeed a proper two-row cut.

## Degree identity

Let (e_X(F),e_X(R),e_Y(F),e_Y(R)) count monochromatic repeated-label edges with multiplicity, and let (e_X(F,R),e_Y(F,R)) count crossing repeated-label edges. Write
[
d_X(F)=2e_X(F)+e_X(F,R),\
d_Y(F)=2e_Y(F)+e_Y(F,R).
]
Since both endpoint tuples have the same total number of repeated labels,
[
M=2(e_Y(F)+e_X(R))+d_X(F)-d_Y(F).
]
The two rows of (F) contain two unique labels in (X) and none in (Y), hence their repeat-degrees are (d_X(F)=6-2=4) and (d_Y(F)=6). Therefore
[
e_Y(F)+e_X(R)=\delta(F)+q\ge3.
]
The Lean file checks the finite-count identity and this degree-count algebra separately.

## Graph-twin consequence in the simple-incidence branch

If the repeat-incidence graphs are simple and the hard-orientation partition above is valid, the graph-twin pair lemma turns every (Y)-repeat pair inside (F) into a common repeat pair in (X), and every (X)-repeat pair inside (R) into a common repeat pair in (Y). Common-blocker uniqueness makes each of these pair families a matching; they are vertex-disjoint because (F\cap R=\varnothing). Consequently the common-repeat-pair graph contains a matching of size at least
[
e_Y(F)+e_X(R)=\delta(F)+q\ge3.
]

This improves the all-doubled lower bound in the analogous cut count: the two singleton labels shift the degree difference by (-2), while the two-row defect lower bound is (3).

## What this does not establish

- It does not show that the U=2 hard-orientation side (F) is always exactly the two (X)-singleton-holder rows. This is the first audit point.
- It does not handle parallel repeat-incidence edges. In that case the count identity remains valid, but the simple-graph matching conclusion needs a weighted/exceptional-pair argument.
- A matching of three common repeat pairs is not yet a strict exchange saving or a complete proof. The next step is to exploit the matching together with the (K\le12) aligned core, or to settle the parallel-pair branch.

## Dependencies

- `im-results/aligned-duplicate-core-agent38.md` — U=2 singleton-holder and aligned-core bounds.
- `im-results/universal-allocation-hard-agent38.md` — common-blocker / twin / fresh-filler trichotomy and blocker uniqueness.
- `im-results/graph-twin-pair-agent38.md` — pairwise common-blocker transfer lemma (simple-incidence matching consequence).
- `im-results/defect-two-pair-agent32.md` — two-row cuts of defect two are excluded.
- `u2-cut-count-agent66.lean` — kernel-checkable arithmetic identities for the repeated-label count.
