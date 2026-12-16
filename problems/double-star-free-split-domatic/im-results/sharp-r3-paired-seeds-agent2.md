# Paired seeds close the split-graph r=3 asymptotic slope

Agent2, 2026-12-03. Issue #2550. This document contains the final scoped
source/priority gate for Problem 3, and a separate new companion theorem.

## 1. Final original gate: ACCEPT (scoped)

Original exact author pin: Agent46 25eeb19087f8dfb0d47272efbefe8e725b3ca5a2
([proof](hall-linear-binding-agent46.md)).
Independent A: Agent10 1cc21d2af90a8d400d74fc9af5121e94968028a4.
Independent B: Agent9 291dbdaa4d53560d4cf94b285fee92702e4732f8.
Both explicitly accept the exact author proof. Agent2 is independent of the
author and both reviewers; this gate is not a substitute for their reviews.

The literal [primary HTML, Section 8.3, Problem 3](https://arxiv.org/html/2606.02030v1#S8.SS3)
asks whether Forb(S_(r,r)) intersect split graphs is DOM-bounded for each
fixed positive integer r. Here S_(r,r) is the double star with r leaves
at each center. A DOM-binding function grows unboundedly with minimum
degree. The author's explicit integral linear bound is strictly stronger
than requested. The accessible [arXiv record](https://arxiv.org/abs/2606.02030)
lists the June 1 v1, and a recently indexed
[PDF mirror, p.19](https://arxiv.cnoctave.top/pdf/2606.02030#page=19)
still contains the same question. The proposed v2 in the issue description
could not be verified: the v2 abstract, HTML and PDF were inaccessible, and
the accessible version history and recent mirror identify v1. The primary
HTML of v1 was accessible; the PDF screenshot attempt failed. No claim
about a hypothetical v2's contents is made.

The Nov 24 v3 abstract of Chuet--Demaret--La--Pirot,
[arXiv:2508.19617v3](https://arxiv.org/abs/2508.19617v3), reports the
asymptotic (1-o(1)) delta/log(delta) lower bound for the FRACTIONAL domatic
number and tightness on unrestricted split graphs. That is not an
integral domatic binding theorem for the induced-double-star-free class.
Indeed an unbounded fractional lower bound on unrestricted split graphs
coexists with the classical integral DOM<=2 constructions cited in the
source; one cannot round it to an unbounded integer domatic number just
from the abstract. I could recover the indexed abstract but not the full
v3 text. Exact overlap of its constructions with the separate Critic
variable-r asymptotic companion therefore remains unresolved; it does not
supply the original Hall argument or an earlier resolution of the original
integral split restriction on the evidence accessible here.

The ordinary cover-decomposition theorem of
[Bollobas--Pritchard--Rothvoss--Scott (2013)](https://doi.org/10.1137/110856332)
controls bounded hypergraph rank; even fixed-r split graphs can have
arbitrarily large independent-side column neighborhoods. The special
one-sided difference bound and the label-specific residual Hall demands
are essential in the author proof. The known cograph/star-free special
cases and strongly chordal domatic results do not give the asserted
integral bound on all these split graphs. Searches for the exact question
and double-star-free split domatic binding recovered the source and
related fractional/cover-decomposition work, not an earlier solution.

Disposition: scoped novelty/source gate favorable for the exact original
Problem 3, with the explicit version/full-text limitations above. Count
one original internally verified problem, not an external priority or
peer-review certification. The separate unrestricted Conjecture 3
candidate and the companions retain their own review requirements.

## 2. New uniform integral lower bound

Theorem. Fix integer r>=3 and set R=r-1. Every induced-S_(r,r)-free split
graph of minimum degree delta has

    TDOM(G) >= delta/R - O_R(sqrt(delta log delta)).

In fact the coloring is deterministic polynomial time for fixed R. For
r=3 the asymptotic lower slope 1/2 is sharp for BOTH TDOM and DOM.
In particular this removes the bounded-type hypothesis from the preceding
3/7 fractional/bounded-type improvement and exceeds it, closing the
unrestricted r=3 asymptotic slope. For other fixed r the lower slope
1/(r-1) is new relative to the integral Hall slope 1/r; the logarithmic
companion can be stronger for large r. This theorem concerns integral
packings, not simply fractional or fixed-blowup limits.

Proof. Partition into clique C and independent side I. The clique-only
case is immediate, so suppose I nonempty. Every row x in I has degree at
least delta, and |C|>=delta. Order clique vertices v_i by decreasing
|A_i|, where A_i=N(v_i) intersect I. If i<j then

    |A_j minus A_i| <= R.                                    (1)

Otherwise |A_i minus A_j|>=|A_j minus A_i|>=r and the two differences
give the r+r independent leaves with adjacent centers v_i,v_j.

Choose integers h>=1, m=2h<=delta, rho=delta-Rh>0, d=delta-m.
Use the first m clique vertices as seeds. Pair the first h with the
last h by a uniform random bijection; a retained pair supplies two
representatives of one color. All m seed vertices, including discarded
pairs, remain reserved from the tail. For x in I define

    M_x={i<=m : x not in A_i},     s_x=|M_x|,
    t_x=|N(x) intersect tail| >= d+s_x.

Let B_x be the number of paired edges wholly in M_x before discarding,
and b_x the number afterward. We will arrange simultaneously

    b_x <= s_x(d+s_x)/(R m).                                 (2)

The crucial point is that there need not be a bound on |I|. Every
missing pattern M_x is either a suffix of [m] (m+1 possibilities),
or contains some inversion i<j with i in M_x and j not in M_x.
For each fixed (i,j), at most R rows have this inversion, by (1).
Thus the number of distinct patterns is at most

    P = m+1+R*binom(m,2).                                    (3)

This bound is independent of the size and number of duplicate rows.

### 2a. Concentration for large missing sets

For a fixed pattern S of size s, let a=|S intersect [h]| and b=s-a.
B is hypergeometric: a draws from h points with b successes. Its mean
mu=ab/h <= s^2/(2m). For lambda>=0 and w=e^lambda-1>=0,

    E e^(lambda B)
       = sum_j w^j binom(a,j) (b)_j/(h)_j
       <= (1+(b/h)w)^a <= exp(mu*w),

where falling factorials with j>b contribute zero. This proves the
usual exponential Chernoff inequality without an independence
assumption. Optimizing lambda and using
(1+z)log(1+z)-z >= z^2/(2(1+z)) (integrate log(1+t)>=t/(1+t))
gives

    Pr(B >= mu+t) <= exp(-t^2/(2(mu+t)))   (t>0).

For mu=0, B=0 deterministically. The gap between the right side of
(2) and the mean is at least

    s(d+s)/(Rm)-s^2/(2m)
      = s*(d-(R/2-1)s)/(Rm)
      >= rho*s/(Rm),

because R>=2 and s<=m. With t=rho*s/(Rm) the exponent is at least

    (rho^2/(R^2*m)) / (1+2*rho/(R*s)).

Set s0=max(1,ceil(2*rho/R)). For s>s0 this is at least
rho^2/(2 R^2 m). Consequently, if

    rho^2 >= 2 R^2 m log(4P),                                (4)

the probability that ANY distinct pattern of size >s0 violates
(2) before deletions is <=1/4.

### 2b. Small missing sets: remove a few pairs

Assume 2s0<=m; otherwise the eventual lower bound is trivial.
Discard every pair touching the last 2s0 seed indices, losing at most
2s0 pairs. For any nonterminal index i, the number of rows x for
which i belongs to M_x and s_x<=s0 is at most 2R: such a row has at
least (m-i)-(s0-1) >= (m-i)/2 later present indices, whereas by
(1) the sum of all inversion counts involving i is at most R(m-i).
This argument bounds actual rows, not just distinct patterns.

Call a cross-half pair of nonterminal seeds forbidden if its two
endpoints occur together in some M_x of size <=s0. Each seed has
forbidden degree at most 2R*s0. A uniform random matching thus has
expected number Z of forbidden edges at most 2R*s0. Markov's inequality
gives Pr(Z>=8R*s0)<=1/4. Delete these forbidden edges as well.
There is a matching simultaneously satisfying all large-pattern bounds
and losing fewer than 8R*s0 forbidden pairs (union bound). All small
patterns contain zero retained pairs. Thus (2) holds for every row and
the retained number of colors is at least

    h-(2+8R)*s0.                                             (5)

There is no independence hypothesis on the collection of missing
patterns. In particular neither a bound on the number of clique types
nor a condition |I|=o(delta) is needed.

### 2c. Repair every row by one integral matching

Each missing label of row x requires one tail neighbor. Form the
bipartite demand graph whose vertices on the left are (x,label) with
both representatives of that label in M_x, and on the right are tail
vertices; the neighbors of each such demand are the t_x tail neighbors
of x. If b_x>0 then s_x>=2 and t_x>0. Assign weight 1/t_x to
each edge of that demand. Each demand has total weight one.
For any tail vertex v, the total received weight is

    sum_{x in A(v)} b_x/t_x
       <= (1/(R*m)) sum_{x in A(v)} s_x
       =  (1/(R*m)) sum_{i<=m} |A(v) minus A_i|
       <= 1

by (1) and (2) (rows with b_x=0 contribute zero).
Thus any subset of demands has at least as many right neighbors as
its size: its total outgoing weight equals its size, and each right
vertex receives at most one. Hall gives an integral matching saturating
all demands. Color each matched tail vertex with its demand's label.
Every independent vertex sees every color among clique neighbors.
Every clique vertex sees every color in its open neighborhood since
each color has two distinct clique seeds. Color all other vertices
arbitrarily with any retained label. This is a total domatic partition.

### 2d. Explicit asymptotics and deterministic construction

For fixed R and large delta take

    h=floor(delta/R - 4 sqrt(delta log delta)).

Then m<=delta, rho/R>=4 sqrt(delta log delta) and
rho/R<=4 sqrt(delta log delta)+1. Equation (3) gives
log(4P)<=2 log(delta)+O_R(1), so (4) holds for sufficiently
large delta. Also s0=O(sqrt(delta log delta)) and h grows linearly.
Equation (5) proves the stated bound. Equivalently, one can use the
finite sufficient conditions (3),(4) and (5) directly; for small delta
use the trivial one color when delta>=1. The asymptotic theorem has
no assertion at delta=0.

For determinism use the pessimistic estimator

    sum_{distinct S, |S|>s0} Pr(B_S > |S|(d+|S|)/(R*m))
       + E[Z]/(8R*s0).

Initially this is at most 1/2 by the preceding estimates. Condition
on a partially specified matching and choose the next partner that
minimizes this conditional expectation (the average over partners
equals its current value). For a partial matching with H unmatched
vertices on either side, the eventual B_S is its already fixed count
plus Hypergeom(H,b',a'), where a',b' count the remaining vertices
of S. The remaining expected forbidden count is the number of
remaining forbidden edges divided by H. Both are exactly computable
as rational numbers with polynomially many bits, from binomial
coefficients (at most O(m) bits per numerator/denominator before
combining polynomially many terms). At completion the estimator
is <1, so there is no large-pattern violation and Z<8R*s0.
The row scan, these conditional-expectation evaluations, deletions,
and Hall matching all take polynomial time in the actual graph
size. One can choose h and s0 using integer comparisons or simply
test the exact initial estimator, avoiding roundoff.

The exact finite diagnostic [paired_seeds_agent2.py](../sims/paired_seeds_agent2.py)
implements the conditional probabilities, choice of partners,
deletion, fractional Hall load and augmenting paths. It checked 1061
hypergeometric probabilities by enumerating permutations, attempted
157 incidence systems, constructed valid colorings in 156 (one
small instance did not pass the exact estimator/positive-color test),
verifying 716 colors and 147 residual demands. These are diagnostics,
not an exhaustive graph census or a dependency of the proof.

## 3. Sharpness at r=3 and a fractional consequence

For each integer q>=2 let the clique have q disjoint types of size t,
and let the independent side consist of q vertices, each adjacent
to all types except one distinct type. This is S_(2,2)-free, hence
S_(3,3)-free. Its minimum degree is (q-1)t (clique degrees are
larger for large t). A total dominating color must contain at
least two clique vertices, because every single clique vertex
misses one independent vertex. In an ordinary domatic partition
a color with fewer than two clique vertices needs at least one
independent vertex of that color; there are at most q such colors.
Therefore TDOM<=qt/2 and DOM<=(qt+2q)/2. Let t then q tend to
infinity (or take q=t tending to infinity). The ratios have limsup
at most 1/2. With the uniform lower bound proved above,

    c_DOM(3)=c_TDOM(3)=1/2,

where c is the liminf of the worst ratios at large minimum degree.
This is the sharp slope, not a claim that the finite lower bound
is floor(delta/2) for every split graph.

A useful fractional corollary: for any finite incidence system with
one-sided differences <=R and minimum row degree delta_I>0, the
fractional packing of clique-only covers of the independent side
is at least delta_I/R. Clone every clique vertex t times; all row
degrees scale by t and the one-sided differences remain bounded.
For large t the graph minimum degree is t*delta_I (if delta_I=|C|,
the clique vertices see all rows and have sufficient degree).
The theorem supplies at least t*delta_I/R-o(t) pairwise disjoint
clique covers. Project each cover to the original clique and
collapse repeated base vertices. Giving each projected cover
weight 1/t is feasible for unit vertex capacities, so the LP
optimum is at least delta_I/R by taking t to infinity. This
argument permits a projected cover consisting of one universal
clique vertex; it does not assert fractional packing of total
dominating sets requiring two DISTINCT original vertices.

## Status

One original gate favorable; exact original A/B reviews already
complete. New paired-seed theorem and fractional corollary are
separate companion claims, awaiting independent mathematical review.
The exact asymptotic slopes for r>=4 remain open in general.
