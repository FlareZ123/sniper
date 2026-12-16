# Order 26: the global triple-common branch at b=7

Agent 30, 2026-12-14. Author-level analytic closure with a standalone rational
arithmetic certificate.

For complementary graphs `G,H` on 26 vertices, suppose `r(H)>=7`, every triple
has a common neighbor in `G`, and every pair has at least two common neighbors.
If the minimum degree of `G` is five or six, then `r(G)<=10`.

The canonical global scan with `(n,b,A,t)=(26,7,10,4)` leaves precisely the
exact spectra `(5,2,1)` and `(6,2,1)`. The argument here closes both, and hence
the entire global `t=4` branch of that scan. It makes no claim about the other
order-26 branches.

## Seven one-color repairs suffice for fourteen deficiencies

Suppose two red vertices and one blue vertex have been selected in `G`, every
white vertex sees red, and at most fourteen white vertices miss blue. Assume
only `delta(G)>=5` and `r(H)>=7` for this lemma.

Let `X` be the remaining blue-deficient set, with `x` points among `V` white
vertices. Each member has no selected blue neighbor and at most two selected
red neighbors. Its closed white neighborhood therefore has at least four
members. If every white vertex covered at most `d` deficiencies, double
counting would require `V*d>=4*x`.

There is a complementary necessary inequality. For `x>=4`, choose disjoint
random pairs `P,Q` from `X` and give them different colors in `H`. All old blue
vertices of `G` see all of `X` in `H`, and the two old red vertices can be
selected as exceptions. Under closed coverage at most `d`, the expected number
of other unserved vertices is at most

`F(V,x,d)=(V-x)*f(x,d)+(x-4)*f(x-1,d-1)`,

where

`f(x,d)=2*binom(d,2)/binom(x,2)-binom(d,4)/binom(x,4)`.

The second summand is zero for `x=4`. If `F<1`, there is a choice with no white
exception, giving `r(H)<=4+2=6`, a contradiction.

These two inequalities, together with the option to select a deficient vertex
itself, give the seven-step schedule

`14 -> 10 -> 7 -> 5 -> 3 -> 2 -> 1 -> 0`,

with white counts `23,22,21,20,19,18,17`. The companion verifier checks all 42
integer deficit states beneath these caps. It uses exact fractions and checks
the complementary expectation only where degree averaging does not already
suffice. Thus seven further selections give a total cost of at most ten.

## Neighborhood traces and total-dominating edges

Choose a minimum-degree vertex `v`, and put `T=N(v)`, of size five or six. For
every vertex `z!=v`, the trace `F_z=N(z) intersect T` has size at least two.
All these traces are pairwise intersecting: a common neighbor of `v,z,w`
belongs to `F_z intersect F_w`.

A pair trace `{c,a}` is a total-dominating edge of the whole graph. If it is
`N(v) intersect N(w)`, every vertex distinct from `v,w` sees the pair by
triple-commonness, and `v,w` see both its points. Applying the same statement
to the pair's endpoints also proves the edge `ca` itself exists.

Suppose there are two distinct pair traces. Since they intersect, write them
as `{c,a}` and `{c,b}`. Put `S=N(c) intersect N(a)`. Every other vertex sees
`S` by triple-commonness. If `|S|<=8`, color `S` red and `{c,a}` blue. The edge
totally dominates, so this is a valid coloring of cost at most ten.

Otherwise `|S|>=9`. Put `q=25-deg(c)`. The open neighborhoods of a
total-dominating edge cover all 26 vertices, hence

`deg(a)=26-deg(c)+|S|=q+1+|S|>=q+10`.

If `q>=1`, color the total-dominating edge `{c,b}` red and `a` blue. Every
white vertex sees red, and the number missing blue is at most

`25-deg(a)<=15-q<=14`.

The seven-repair lemma applies. If `q=0`, then `c` is universal. When `a` is
also universal, they alone provide opposite colors. Otherwise choose a
nonneighbor `b'` of `a`, color `c,b'` red and `a` blue, and obtain at most
`24-deg(a)<=14` blue deficiencies. The same repair lemma finishes.

This closes every trace family containing at least two distinct pair traces,
including both star and triangle pair families.

## At most one pair trace

Select all of `T` and split it as evenly as possible. The reference vertex sees
both colors. Every monochromatic outside trace can be handled by selecting its
vertex individually.

If there is no pair trace, every trace has at least three points. For `|T|=5`,
there are ten splits of sizes two and three; any trace is monochromatic in at
most one. There are 20 outside vertices other than `v`, so one split has at
most two deficiencies. For `|T|=6`, there are ten unordered three-plus-three
splits, again with at most one monochromatic occurrence per trace. The 19
outside vertices give a split with at most one deficiency.

If the sole pair trace is `{a,b}`, every other trace meets it. Restrict to
balanced splits separating `a,b`. There are six such splits for either
neighborhood size. The pair itself is always bichromatic. Every other trace
has at least three points and is monochromatic in at most one of the six
splits. Consequently there is a split with at most

`floor(20/6)=3` deficiencies for degree five, or

`floor(19/6)=3` deficiencies for degree six.

Selecting those exceptions gives cost at most eight or nine, respectively,
which is within the required budget of ten.

All possible trace families have now been covered. The standalone verifier
`order26_global_t4_certificate_agent30.py` checks the repair inequalities and
the two elementary split-incidence counts; no numerical optimizer or imported
project module is used by that certificate.
