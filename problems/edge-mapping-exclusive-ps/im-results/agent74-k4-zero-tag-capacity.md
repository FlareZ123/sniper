# K=4 zero-tag capacity bound

**Status:** proved local graph lemma and Lean arithmetic certificate; this does not yet solve the four-unit tight branch.

## Definitions and exact charge identity

Let (S) be the deficient sites. For a site (i), let (R_i) be its residual conflict graph and let (alpha_i=alpha(R_i)). A recipient (v) is *saturated* when its own residual set is empty. For a saturated (vin R_i), write (j_{i,v}) for the number of internal incoming arcs from (R_i) that are actual tags (equivalently, whose source (a) has (i\notin R_a)). Let (x_v) count tags at (v) from sites whose residual row does not contain (v). In the A62 notation,

[
u_v=x_v+\sum_{i:v\in R_i}j_{i,v},\qquad
c_v=x_v+\sum_{i:v\in R_i}\max(1,j_{i,v}).
]

Consequently,

[
c_v-u_v=\#\{i:v\in R_i,\ j_{i,v}=0\}.
]

The identity is formalized in `agent74-k4-zero-tag-capacity.lean`.

## Zero-tag independence lemma

For each site (i), define

[
Z_i=\{v\in R_i: v\text{ is saturated and }j_{i,v}=0\}.
]

Then **(Z_i) is an independent set in (R_i)**. Indeed, suppose distinct (v,w\in Z_i) are adjacent in (R_i). The conflict edge has at least one orientation, say (v\to w). Since (v) is saturated, (R_v=\varnothing), so (i\notin R_v). Thus this arc is an actual tag at (w), contradicting (j_{i,w}=0). The reverse orientation similarly contradicts (j_{i,v}=0).

It follows that

[
|Z_i|\leq \alpha_i.
]

This argument is independent of residual multiplicity: it applies whether a recipient lies in one, two, three, or four site rows, and whether the row has four or eight residual vertices.

## Consequence for both K=4 partitions

Call a saturated odd recipient *light* if (u_v=2), and let (L) be the number of such recipients. The A62 charge bound (c_v\geq4) gives

[
\#\{i:v\in R_i,\ j_{i,v}=0\}=c_v-u_v\geq2
]

for every light odd recipient. Double-counting these zero-tag incidences gives

[
2L\leq\sum_i |Z_i|\leq\sum_i\alpha_i.
]

For the two K=4 site partitions:

- ((1,1,2)): the residual independence numbers are ((1,1,2)), so (sum_i\alpha_i=4).
- Four unit sites: the residual independence numbers are ((1,1,1,1)), again giving (sum_i\alpha_i=4).

Therefore **(L\leq2) in both branches**. The two corresponding arithmetic bounds are formalized in the Lean file.

This is a graph-theoretic capacity bound, not a finite mask experiment. It closes any branch whose tag budget requires three or more light odd saturated recipients.

## Anomalous multiplicities

The bound also gives a clean description of the four-row light frontier. If (v) lies in all four unit-site residual rows, then (x_v=0). If it is light, then

[
\sum_{i=1}^4 j_{i,v}=2,qquad
\#\{i:j_{i,v}=0\}\geq2.
]

Thus the positive internal-tag counts have multiset either ({2}) or ({1,1}), with the other entries zero. In particular, the charge identity does **not** imply that all four (j_{i,v}) vanish. A zero-tag row must obtain every incoming residual arc at (v) from a site source that is itself residual at that row; otherwise that arc would be a tag. For a unit row, the residual graph is a (K_4) tournament, so (v) has positive internal indegree and such a mutual site source is necessary.

For the ((1,1,2)) branch, A62 also says that a three-row recipient with (u_v=2) must have (x_v\geq1). Hence a light odd recipient cannot lie in all three site rows (there (x_v=0)); it must be supported by a proper subcollection of the rows.

## What remains

Let (D) denote the number of odd sites and (H) the number of heavy odd recipients in the existing tag-budget notation. Combining (2O+2H\leq16) with (O\geq6) leaves the familiar tight case (O=6,H=2). The zero-tag bound shows that no case requiring (L\geq3) can occur.

If the A58 odd-site transport lemma (two distinct even site targets for every odd site) is applicable without a cleanliness hypothesis, then (D\leq1) for three sites, and the ((1,1,2)) branch is eliminated by (L=O-D-H\geq3). For four sites, the only case not eliminated by this count is (O=6,H=2,D=2,L=2): the two odd sites must use the same two even targets. Excluding that shared-target configuration still requires the outstanding even-transport path embedding; this note does not claim that final step.

The next useful task is therefore not another general multiplicity census. It is to embed (or refute) the two odd-site paths simultaneously at their two common even recipients, using the seven even-transport words and the four unit residual (K_4) tournaments.
