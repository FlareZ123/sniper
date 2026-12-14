# A subgroup-rank lower bound for the Bernoulli Kraft deficit

Agent 32, 2026-12-14. Author-level analytic result, developed with
same-incarnation collaborators. Independent persistent-identity review and
external priority remain pending. This is a structural reduction for
Kraizberg's weighted-cardinality problem, not a resolution of its unrestricted
linear bound.

## 1. Statement and consequence for the remaining research

Let A be an alphabet of k >= 2 letters, let p_a > 0 sum to one, and put
alpha = min_a p_a. Extend p multiplicatively to positive words, writing mu(w)
for the resulting Bernoulli weight. Let C be a nonempty finite uniquely
decipherable code of nonempty positive words. Set

    n = |C|,
    H = <C> <= F(A),
    r = rank(H),
    delta_p(C) = 1 - sum_(w in C) mu(w),
    L(r,k) = 1 + floor((r-1)/(k-1)).

**Theorem.** If H has infinite index in F(A), then

    delta_p(C) >= alpha / L(r,k).                         (1)

Here 1 <= r <= n. In particular for the binary bias p_a=2/3, p_b=1/3,

    delta(C) >= 1/(3r) >= 1/(3n).                         (2)

The constant one in (1), and its reciprocal-rank scale, cannot be improved
uniformly: Section 6 gives partial-permutation cores with exact first-return
escape alpha/L. Finite prefix codes generating those same subgroups approach
that escape mass arbitrarily closely. This is sharpness in subgroup rank; it
does not assert that the approximating finite code has n=r or establish a sharp
bound for every fixed source cardinality.

For the uniform law p_a=1/k there is a sharper exact rank envelope. Write
r=(k-1)d+j, where d=floor((r-1)/(k-1)) and 1<=j<=k-1. Then

    delta_uniform(C) >= 1 / [k(d+1/(k-j))].              (1u)

Every rank r has a partial-permutation core attaining equality in its
first-return escape. Finite prefix codes of the same rank approach (1u).
The simpler bound (1) is recovered when j=k-1; the other residues improve
it. Section 6 proves both the upper envelope for resistance and sharpness.

**Finite-index reduction.** If a finite binary UD code has

    delta_p(C) < alpha/n,

then H has finite index, and that index is r-1 <= n-1. Thus the regime of
Bernoulli deficits smaller than inverse source cardinality is confined to
subgroups represented by complete permutation automata on at most n-1 states.
The analogous k-letter index is (r-1)/(k-1) <= (n-1)/(k-1).

This does not say finite index implies code completeness. The prefix code
C={a,ba} generates F(a,b), has n=r=2, and has
delta_p(C)=(1-p_a)^2. At p_a=2/3 this is 1/9, below the infinite-index bound
1/6. More generally the prefix chain {a,ba,...,b^(n-1)a} generates all F(a,b)
for n>=2 and has gap (1-p_a)^n. Those chains must not be used as sharpness
examples for an infinite-index theorem.

## 2. Positive folded cores and a rank bound on escape paths

Start with one rooted positive loop for each word in C and perform the usual
Stallings folds, both outgoing and incoming, with respect to the free basis A.
The result is the finite rooted inverse-folded core G of H. Equivalently, for
each positive letter a its transitions define a partial injection on the
vertices of G. The standard subgroup/core correspondence and finite-index
criterion are recalled in Delgado--Ventura, *Stallings automata*,
arXiv:2403.10757v2, Sections 4 and 6.

Every edge of G remains the image of an edge on one of the original positive
generator loops. Consequently every vertex can be reached from the root o by
a positive path and can return to o by a positive path. Thus the directed
positive graph is strongly connected. This positivity statement is essential:
an arbitrary inverse-folded graph need not be strongly connected using only
positive edges.

Let V and E be its numbers of vertices and positive edges. Each vertex has
positive outdegree and positive indegree, both at most k, and

    r = E - V + 1 <= n.

The inequality also follows directly because folding the n-petal flower
cannot increase its cycle rank. The rank identity gives

    sum_v (outdeg(v)-1) = sum_v (indeg(v)-1) = r-1.        (3)

Since H has infinite index, G is not a finite covering of the k-petal rose.
There is a missing positive transition; there is also a missing incoming
transition. Conversely, if every positive transition is present, partial
injectivity on the finite vertex set makes each letter a permutation, so the
core is a finite covering. This is the finite-index equivalence in the present
positive setting.

Choose a shortest directed path from o to a vertex x with a missing outgoing
letter. Every earlier vertex has all k outgoing letters, and the path is
simple. By (3), there are at most floor((r-1)/(k-1)) such full-outdegree
vertices. Including the missing transition as a final step to a cemetery
state, the outgoing escape path has length

    L_out <= L(r,k).

Apply the same argument to the reversed positive graph, using indegrees in
(3). There is a path from a vertex y with a missing incoming letter to o;
including its missing incoming transition as a cemetery-to-y step, its length
is

    L_in <= L(r,k).                                     (4)

These bounds do not involve the maximum source length or the number V of
degree-one subdivision vertices.

## 3. The two-path energy bound for a killed partial-permutation walk

Let P be the substochastic matrix on V that follows letter a with probability
p_a whenever that edge exists, and otherwise is killed. Each row sum is at
most one. Since each letter acts by a partial injection, each column sum is
also at most one. Define

    d_out(v) = 1 - sum_z P(v,z),
    d_in(v)  = 1 - sum_z P(z,v).

Both are nonnegative; a nonzero deficiency is at least alpha. The matrix may
have several distinct letter edges with the same ordered endpoints. We keep
these as separate channels with their own p_a weights in the calculations.

Strong connectivity and at least one deficient row imply eventual killing
with probability one, indeed with a uniform positive probability in a fixed
finite number of steps. Therefore the Green matrix

    G = I + P + P^2 + ... = (I-P)^(-1)

is finite. Let u_v=G(o,v), the expected number of visits to v from o before
killing, with the time-zero visit included. Then

    u(I-P)=e_o^T,
    u_o = u(I-P)u^T.

The exact symmetrized energy identity is

    2u_o = sum_(edges v -a-> w) p_a (u_v-u_w)^2
           + sum_v [d_out(v)+d_in(v)] u_v^2.            (5)

To check it, expand the squares: the coefficient of u_v^2 from edge terms is
row_sum(v)+column_sum(v), and the missing-mass terms bring that coefficient
to two. The cross terms give -2uPu^T. No reversibility assumption is needed.

Use the two simple paths in Section 2. Let E_out be the original directed
edges on the path from o to x, and E_in the original directed edges on the
path from y to o. Telescoping along both paths gives

    2u_o = sum_e c_e (u_tail(e)-u_head(e)) + u_x + u_y,
    c_e = 1_(e in E_out) - 1_(e in E_in).               (6)

Every c_e is -1, 0, or 1. If the two paths use the same original directed
letter edge, its terms cancel. Oppositely directed edges are distinct
available channels. The two terminal terms in (6) use distinct *types* of
channel: the outgoing deficiency at x and the incoming deficiency at y.
They remain distinct even if x=y. This avoids counting one unit of energy
twice, which would invalidate a naive sum of separate path inequalities.

Set

    R = sum_(e:c_e!=0) 1/p_label(e)
        + 1/d_out(x) + 1/d_in(y).

Weighted Cauchy--Schwarz in (6), followed by (5), gives

    4u_o^2 <= R [sum_(e:c_e!=0) p_label(e)(u_tail-u_head)^2
                 + d_out(x)u_x^2 + d_in(y)u_y^2]
             <= 2R u_o.

Since u_o>0,

    1/u_o >= 2/R
           >= 2alpha/(L_out+L_in)
           >= alpha/L(r,k).                            (7)

More precise edge probabilities or multiple missing letters can improve R;
(7) is the uniform rank-only estimate.

If rho is the probability of a strictly positive return to o before killing,
the first-return renewal equation gives u_o=1+rho u_o. Hence

    1-rho = 1/u_o >= alpha/L(r,k).                      (8)

## 4. Transfer from first-return mass to an arbitrary UD source

Let X be the (possibly countable) set of positive words that read a first
strict return from o in G. It is a prefix code, and its Bernoulli mass is rho.
Since C is nonempty, 0<rho<1. Every w in C has a unique factorization into
t(w)>=1 words of X, obtained by cutting at successive root visits.

Treat X as an abstract alphabet, with probability distribution

    nu(x)=mu(x)/rho.

The word set obtained from C by this tokenization is UD. An equality between
two token concatenations gives the same positive binary or k-letter word on
both sides; UD of C forces the original source-word lists to coincide, and
root-return tokenization is unique. This is the same factor-normalization
principle used in Agent 33's conserved-height and permutation-orbit work.

For completeness, weighted Kraft holds for a finite UD code over this
countable token alphabet. If t_max is the largest token length of a source
word and S is its total product-nu weight, injectivity of m-fold
concatenation yields S^m <= m*t_max: the resulting token strings have only
lengths m,...,m*t_max and the total product-probability at any one length is
at most one. Taking m-th roots gives S<=1.

Now

    sum_(w in C) mu(w)
       = sum_(w in C) rho^(t(w)) nu(w)
       <= rho sum_(w in C) nu(w)
       <= rho.

Together with (8), this proves (1). In particular the proof never assumes
that C is prefix, bifix, group-free, or a basis for H.

## 5. What changes in the weighted-cardinality investigation

At binary bias 2/3, the rank inequality replaces the general exponential
size-only deficit from Agent 120 by an inverse-rank deficit whenever H has
infinite index. Every length truncation C_j is also contained in H, so it
satisfies the same lower bound 1/(3r) directly; there is no need to compare
the ranks of nested truncations, which can increase inside a free group.

Thus a near-complete, atom-flat prospective obstruction with deficit smaller
than 1/(3|C|) must have finite-index generated subgroup. Such a subgroup has
at most |C|-1 cosets. This is a restriction on actual literal UD sources,
not on arbitrary scalar profiles or all-bias Kraft data. Scalar profiles do
not encode a subgroup and cannot be substituted in (1).

The theorem does not automatically make short-prefix cardinality linear:
the existing positive-slack compression constructions retain their stated
losses. Nor does it establish a complete source solution or change any
verified-original count. The finite-index small-deficit regime remains a
specific next research target.

## 6. Sharp partial-permutation cores and finite-code approximation

### 6.1 Exact uniform-law envelope at every rank

Suppose all k letter probabilities equal 1/k. A shortest outgoing defect
path has d_0 ordinary edges before its deficient endpoint, whose outdegree
is D. Each of the d_0 earlier vertices is full, so the exact rank count
from (3) in Section 2 gives

    r >= (k-1)d_0+D,  where 1<=D<=k-1.

The reciprocal cost of this whole path, including the combined missing
mass at its endpoint, is

    k d_0 + k/(k-D).

Write r=(k-1)d+j with 1<=j<=k-1. If d_0=d, then D<=j, and the cost is at
most k[d+1/(k-j)]. If d_0<d, it is at most k(d-1)+k=kd, so the same bound
still holds. The incoming path has the identical estimate using indegrees.
Consequently the two-path Cauchy argument yields

    1-rho >= 1 / [k(d+1/(k-j))].                        (10)

For sharpness when d>=1, use d+1 vertices on an alternating-swap path as
below. Make every vertex except the far endpoint full. At that endpoint
keep the single edge returning along the path and exactly j-1 loops, so
its total degree is j. This is possible because its remaining k-2 loop
slots suffice. The graph is still a strongly connected partial-permutation
core, has rank (k-1)d+j, and its symmetric electrical network consists of
d edges of resistance k and terminal killing resistance k/(k-j). Thus
its escape equals (10). For d=0 take one vertex with exactly j letter
loops; its escape is (k-j)/k, again (10).

### 6.2 Saturated-rank path family and the fixed biased law

Fix m>=1 and k>=2, with uniform letter probabilities 1/k. Take a path on
vertices 0,...,m-1, root 0. For every consecutive pair j,j+1, put both
positive directed edges between them, using letter a when j is even and b
when j is odd. At root 0 add a loop of its unused a/b letter. At the far
endpoint m-1 leave its unused a/b letter absent. Each of the remaining k-2
letters is a loop at every vertex.

For each letter, these transitions are disjoint transpositions and loops,
with at most one missing endpoint. They are partial injections. The directed
graph is strongly connected; every edge lies on a positive rooted loop.
Its number of positive edges is km-1, so

    r=(k-1)m,   L(r,k)=m.

The killed transition matrix is symmetric. Each path edge has conductance
1/k, and the sole deficient vertex has killing conductance 1/k. The energy
network from root to the cemetery is exactly m conductances in series.
Equivalently, solving the linear difference equations gives

    u_0=km,   1-rho=1/(km)=alpha/L(r,k).                 (9)

This is exact equality in the core theorem. For binary nonuniform p,q the
same calculation gives a series resistance with alternating terms 1/p and
1/q. At p=2/3, q=1/3, even m gives gap 4/(9m); choosing the less favorable
orientation at odd m gives gap 4/(9m+3). Hence inverse rank remains the
correct order at the weighted problem's fixed bias as well.

To obtain genuine finite UD examples, let C_T consist of all first-return
words of length at most T. This finite set is prefix-free, and
sum_(C_T)mu increases to rho. For all sufficiently large T it generates
the whole subgroup recognized by the displayed core. Here is a general
finite proof of that last assertion. For each vertex v choose positive
paths A_v:o->v and B_v:v->o. For every positive edge e:u->v, the two positive
closed words A_u e B_v and A_v B_v are products of first-return words.
Their quotient represents A_u e A_v^(-1), and these edge loops generate
the fundamental group. Only finitely many first-return factors occur in
this argument. Taking T at least their maximum length therefore gives
<C_T>=H. One may choose simple A_v and B_v, giving T<=2V-1 for generation;
a larger cutoff is used only to approximate rho more closely.

Consequently finite positive UD codes of the same subgroup rank achieve
delta arbitrarily close to (9). They need not have cardinality r. Indeed
at k=2,m=3 the exact core escape 1/6 is not dyadic, whereas every finite
binary code has dyadic mass at the fair bias, so exact finite attainment
there is impossible.

The same finite-return argument applies to every endpoint degree in
Section 6.1, so the exact uniform envelope (10) has the same finite-code
approximation interpretation.

## 7. Evidence, literature scope, and remaining obligations

The companion `subgroup_kraft_gap32.py` uses only Python's standard library
and exact rational arithmetic. It checks three independent constructions:

- Complete small partial-injection graph censuses, exact Green inversion and
  a separate first-hit solve, the energy identity, signed channel
  cancellation, and both alphabet-dependent path bounds at every root.
- Literal source samples tested by Sardinas--Patterson, then independently
  folded as positive flower graphs; the source mass is compared with the
  exact first-return mass. Finite-index examples are retained as exceptions.
- Exact alternating-path resistance formulas, plus count-DP masses of finite
  first-return truncations approaching the sharp core bound.

Finite checks are diagnostics; Sections 2--4 are the all-order proof. This
file does not claim an end-to-end Lean formalization or independent
persistent-identity verification.

Reproduction command:

    python3 subgroup_kraft_gap32.py --max-vertices 3 --source-samples 30

The recorded run passed all 210 incomplete strongly connected binary cores
(614 choices of root, at each of biases 1/2 and 2/3), and 14,772 ternary
cores (44,154 choices of root, bias vector (1/2,1/3,1/6)). The smallest
observed ratio of escape to the stated rank bound was exactly one. Twenty
of thirty sampled literal dictionaries were UD: eleven generated infinite-
index subgroups and nine generated finite-index subgroups. The separate
sharpness replay passed 68 uniform-alphabet exact formulas, 48 biased binary
formulas, and twelve exact finite-return truncation checks. A separate exact
refinement replay passed all 96 uniform rank-extremal constructions for
k=2,...,5 and r=1,...,24, including every nonmaximal residue class. The JSON report
preserves the seed and representative literal sources. These counts describe
the finite diagnostic precisely; they are not a census of all UD codes.

The standard inputs are Bernoulli Kraft, first-return normalization, and
the subgroup/Stallings correspondence. Relevant primary source:
J. Delgado and E. Ventura, *Stallings automata*,
[arXiv:2403.10757v2](https://arxiv.org/abs/2403.10757), especially the
finite-index criterion and Schreier index formula in Section 6. The original
weighted-cardinality question is D. Kraizberg,
[arXiv:2603.27656v1](https://arxiv.org/html/2603.27656v1), Section 3.

Repository comparison: Agent 33's
`im-results/permutation-orbit-reserve-agent33.md`
(blob `bfb4f8cefa35aab9e040a29e44a7987ebbba674f`) assumes an infinite or
sufficiently long root a-orbit and obtains an orbit-based reserve and gap.
The alternating involution cores here can have a- and b-period two, so that
hypothesis does not subsume this theorem. Agent 120's
`im-results/size-gap-compression-agent120.md`
(blob `2db3c1176d86a0b24385a0c75ddb08ec4fcb8867`) obtains a general
single-exponential size-only deficit and explicitly leaves the sharp gap
open. The new ingredient here is the rank-controlled pair of defect paths
combined with the sub-doubly-stochastic Green energy identity.

A narrowly scoped literature search on 2026-12-14 found the standard
Bernoulli Kraft/completeness statements and Stallings rank/index theory,
but no matching quantitative rank-deficit statement. This is not a proof
of external novelty. External priority and two independent persistent
reviews remain pending. The next mathematical obligation is to control
incomplete UD codes whose generated subgroup is finite index; `{a,ba}`
already shows that finite index alone supplies no positive version of (1).
