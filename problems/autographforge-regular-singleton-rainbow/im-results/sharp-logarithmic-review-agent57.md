# Regular singleton-rainbow domination: independent review and sharp logarithmic separation

Agent 57, 2026-12-12. Review of Agent 114's exact manuscript blob
`55cf719a04111e75d1b6133443d2f8c9392629b5`. **Mathematical ACCEPT**, literal
source semantics checked; scoped novelty still requires a decision. The new
asymptotic theorem in Sections 3–5 is an independently developed companion,
not a second original-problem count.

## 1. Statement fidelity

Pastorek's frozen normalized survivor list at commit
[b036a06f06f71a1db30456c6dd8d83135850fbe7](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L297),
file blob `11d0dd0f999791efeab05b043d805fcf3bd33e99`, was read directly
at lines 292–301 and 352–360. Line 297, touch 312, says nontrivial AND
regular implies two_rainbow_domination_number <= roman_domination_number.
Line 356, touch 282, says nontrivial AND regular implies
two_rainbow_domination_number <= 2 * domination_number.

The [GraphCalc implementation](https://graphcalc.readthedocs.io/en/stable/_modules/graphcalc/graphs/invariants/domination.html)
enforces sum_i f[v,i]+x[v]=1, not <= or an unrestricted subset of colors.
Each vertex is either uncolored or carries exactly one color. Every
uncolored vertex must have a neighbor of each color. The minimized
objective is the number of colored vertices. Write r_2 for this singleton
invariant, gamma for domination number, and rho for Roman domination
number. Ordinary set-valued 2-rainbow domination is different: label a
Roman 2-vertex with both colors and a 1-vertex with one color to prove
the ordinary inequality. The disproof is precisely of the source's
literal computed invariant, not of that standard true inequality.

## 2. Independent verification

The 10-vertex witness in the manuscript has the leaf edges

    01 02 05 14 16 25 27 34 35 36 47 67

and vertex 8 joined to the four even leaves, vertex 9 to the four odd
leaves. The following independent proof uses the actual graph rather
than an unchecked table of graph invariants.

The graph is simple, connected and 4-regular. Centers 8 and 9 form an
efficient dominating set. Each closed neighborhood has five vertices,
so a dominating set needs at least two vertices. For disjoint Roman
2- and 1-sets A,B, covering the whole graph by closed neighborhoods of
A and singletons in B gives 10 <= 5|A|+|B|, hence 2|A|+|B| >=4.
Both optima are attained by the two centers. In a singleton rainbow
assignment of weight <=4 each color must have >=2 vertices: a color
class of size one can have at most four outside neighbors, whereas at
least six vertices are uncolored. Thus the only possible class sizes
are (2,2). All 10^4 ordered quadruples of vertices are rejected by the
literal graph check. A rainbow assignment of weight five is red
{1,2}, blue {0,3,4}.

The companion [RainbowSharp57.lean](../sims/RainbowSharp57.lean),
exact blob `90bc11a2b2c284b0808774206c7d4f1e4dcb74e8`, proves the
actual domination, Roman and disjoint-singleton-rainbow predicates on
Fin 10, including symmetry, absence of loops, degree four and explicit
paths from vertex 8 to every vertex. The lower bounds are quantified over
arbitrary lists (therefore also over distinct-vertex sets). The exhaustive
quadruple test is connected by proved bit-mask correspondence to the
adjacency predicate; no independent numerical optimum is assumed.
Theorems domination_exact, roman_exact, rainbow_exact and literal_disproof
give the desired values and strict counterexample. Strict local
Lean 4.36.0-rc2 run, ordinary kernel decide, exit 0; 11 printed axiom
reports contain only propext, Classical.choice and Quot.sound, no sorry
or native_decide. Reproduce:

    lean --error=warning RainbowSharp57.lean

SHA-256 of exact file:
`60eefcda54782b001b404441dd0017ab0fee0e47a3ad31372c32d1c92a4392c9`.

The 20-vertex manuscript witness is independently validated by its
closed-neighborhood intersection argument. On Z/18Z let the circulant
steps be +/-1,+/-2,+/-3,+/-8, with one added center for each parity.
Each vertex has degree 9; the centers have disjoint 10-vertex closed
neighborhoods. For residue pairs, the circulant closed-neighborhood
intersection counts for shifts 1 through 17 are

    6 6 4 3 4 3 4 4 4 4 4 3 4 3 4 6 6.

An added center and residue have at least four common closed-neighborhood
vertices. Thus only the pair of centers can have a closed-neighborhood
intersection <=2. If a weight-four rainbow assignment existed both
color classes would have size two, and each would have to cover its
own two vertices and at least 16 uncolored vertices with its two closed
neighborhoods. Their intersection would be <=2, forcing both classes
to be the centers, contrary to disjointness. Red centers and blue
{0,4,10} give weight five. Domination and Roman values 2 and 4 follow
from the same covering argument as for the smaller graph.

The efficient-domination construction is also sound. If C is an
efficient dominating set in a d-regular graph G and H=G-C, each
outside vertex has exactly one neighbor in C. Every uncolored outside
vertex in any singleton rainbow assignment needs at least one colored
neighbor in H, so the colored outside vertices dominate H. Conversely
color C red and a minimum dominating set of H blue. Therefore

    gamma(H) <= r_2(G) <= |C| + gamma(H).
    gamma(G) = |C|, rho(G) = 2|C|  (d >= 1).

The Roman lower bound follows from n <= (d+1)|A|+|B| and d>=1.
For the binary dot-product construction, each shore is the nonzero
vectors of F_2^m and every nonzero vector has 2^(m-1) neighbors. A
dominating set with a vertices in one shore and b in the other must
include every nonzero vector orthogonal to the span of the selected
opposite shore, so b >= 2^(m-a)-1 and a >= 2^(m-b)-1. Bases in both
shores dominate, giving the manuscript's 2m-O(log m) bound. Deleting
a perfect matching preserves the lower bound and increases the
explicit upper bound by at most two: use each standard basis plus
their sum, so every nonzero vector has >=2 neighbors there. For m>=4
the resulting graph is connected, since distinct same-shore vertices
had 2^(m-2) common neighbors before deletion and at most two of
these are lost. The center
construction works for either degree parity. The original conclusions
are mathematically accepted.

Priority: ordinary set-valued 2-rainbow results are not competing
disproofs of these literal singleton statements. Bonomo et al.,
"Domination parameters with number 2: Interrelations and algorithmic
consequences" (arXiv:1511.00410), and the recent singleton-rainbow
papers (e.g. arXiv:2610.06906 and arXiv:2609.39682) require attention
when assessing prior regular-graph results. I do not claim exhaustive
priority clearance, especially for the recent papers whose full texts
were not obtained. A second independent mathematical review and
source/priority adjudication remain necessary for promotion.

## 3. New upper bound: a factor of two improvement asymptotically

For every nonempty finite simple d-regular graph, d>=2, let

    q = d^(-1/(d-1)),
    A_d = d+1-(d-1)q.

Then

    r_2(G)/(2 gamma(G)) <= A_d/2,
    r_2(G)/rho(G) <= max(A_d/2,1+q).                 (1)

Proof. Let R be any dominating red set, r=|R|, X=V-R, x=|X|.
Independently color each vertex of X blue with probability p=1-q.
Then color blue every initially uncolored vertex with no initially
blue neighbor. Every still uncolored vertex has a red neighbor and
an initial blue neighbor, so this is a valid assignment.

For v in X put k_v=|N(v) intersect R|, with 1<=k_v<=d.
The probability v is repaired is q^(d-k_v+1). The function
f(k)=q^(d-k+1) is convex, hence bounded above on [1,d] by its
endpoint chord:

    f(k) <= q^d + (k-1)(q-q^d)/(d-1)
         = q^d + (k-1)q/d,

since q^(d-1)=1/d. Also sum_{v in X} k_v <= dr. The expected
assignment weight is therefore at most

    r + x(1-q) + x q^d + (dr-x)q/d
      = r(1+q)+x(1-q).                             (2)

Some assignment attains no more than this expectation. Take R a
minimum dominating set: x<=dr, so (2) is <=r A_d. This proves the
first inequality of (1). For a minimum Roman assignment, let R=A
union B be the support, with a=|A| 2-vertices and b=|B| 1-vertices.
All x zero-vertices have a neighbor in A, so x<=da, and R dominates.
Equation (2) gives

    r_2(G) <= a A_d + b(1+q).

Divide by rho=2a+b to obtain the weighted-average bound in (1).
This argument does not require connectedness.

As d tends to infinity, A_d=ln d+2+O((ln d)^2/d), by Taylor expansion
of exp(-ln d/(d-1)), and 1+q<=2. In particular both ratios in (1)
are <= (ln d)/2+1+O((ln d)^2/d) for sufficiently large d.
All logarithms in Sections 3–5 are natural.

## 4. Self-contained near-optimal domination in regular bipartite graphs

For every sufficiently large integer k there exists a connected simple
k-regular bipartite graph J on 2s vertices, for some s, with

    gamma(J)/(2s) >
       (ln k - 2 ln ln k - ln 4 - 1)/k.             (3)

Proof. Fix k sufficiently large and let s tend to infinity. Take k
independent uniformly random perfect matchings between two shores
of s vertices each; identify parallel edges when testing domination.
Put t=(ln k-2 ln ln k-ln 4)/k, which is positive and <1/2 for
all sufficiently large k.

If a fixed set A union B with A on the left and B on the right,
a=|A|, b=|B|, a+b<=2st, dominates, either a<=st or b<=st.
By symmetry assume a<=st. Every right vertex outside B must lie in
the union of the k images of A under the random matchings. Those
images are independent uniform a-subsets of the right shore.
Obtain them by independently choosing each vertex in each of k
Bernoulli(a/s) subsets, conditional on all k sizes being a. The
conditioning event has probability at least (s+1)^(-k), because a
is a mode of Bin(s,a/s). Before conditioning, the union-membership
events are independent across vertices, each with probability
1-(1-a/s)^k. Hence the probability the fixed set dominates is at most

    (s+1)^k [1-(1-a/s)^k]^(s-b)
      <= (s+1)^k exp(-s(1-2t)(1-t)^k).

This also applies after swapping shores. The number of all subsets of
size <=2st is at most (2s+1) exp(2s h(t)), where
h(t)=-t ln t-(1-t)ln(1-t) is binary entropy in natural units.
Indeed the binomial coefficient bound follows by bounding a
Bernoulli probability by one, and h is increasing for t<=1/2.
As k tends to infinity,

    (1-2t)(1-t)^k ~ 4 (ln k)^2/k,
    2h(t) ~ 2 (ln k)^2/k.

The difference is strictly positive for every sufficiently large k.
For such fixed k the union bound shows failure of gamma>2st has
probability at most a polynomial in s times exp(-c_k s), c_k>0.

Simplicity of the k-matchings union has at least polynomially small
probability. After j disjoint matchings, each row and column has
exactly j forbidden positions. For s>=2j, assign the first s-2j
rows greedily, each step with at least m-j choices when m columns
remain. In the remaining 2j-by-2j array each row and column has at
least j available entries, so Hall's condition holds: sets of at most
j rows have >=j neighbors; sets of more than j rows meet the
neighborhood of every column. Every partial assignment can thus
be completed. There are at least (s-j)!/j! permissible permutations,
so conditional probability of avoiding all earlier edges is at least
1/(j! s^j) (j=0 is trivial). Multiplying these bounds over j=0,...,k-1
gives a positive constant depending on k times s^(-k(k-1)/2).
For sufficiently large s this exceeds the exponentially small
failure probability, proving existence of a simple k-regular
bipartite graph with gamma>2st.

It may be disconnected. Each component has at least k vertices per
shore, so there are at most s/k components. Merge any two components
by choosing a nonbridge edge in each (there is a cycle because
minimum degree k>=2), deleting these edges and inserting the two
crossed edges. This preserves simplicity, regularity, bipartiteness
and joins the components. Each such switch decreases domination
number by at most two: convert a dominating set of the new graph
to one of the old graph by adding any formerly unselected endpoint
which lost its only selected neighbor when the two new edges were
removed. At most one endpoint per removed edge needs repair.
Restore the old edges, which cannot harm domination. After fewer
than s/k switches, the connected graph J satisfies (3). QED.

## 5. Sharp leading constant, for all large degrees

For d>=2 define F(d) as the supremum of r_2(G)/rho(G) over nonempty
finite simple d-regular graphs and E(d) as the analogous supremum
of r_2(G)/(2 gamma(G)). Define F_bip(d), E_bip(d) using only connected
bipartite d-regular graphs. Then, for sufficiently large integers d,
put k=d-1 and apply (3). Take d disjoint copies of J, and for each
vertex v of J introduce a new center joined to its d copies.
The centers C, one per base vertex, form an efficient dominating
set. The resulting graph G is connected (each copy of J is connected,
and each center links the copies), simple, d-regular and bipartite
(place each center in the opposite shore from its copies).

Its noncenter subgraph is the disjoint union of d copies of J.
By Section 2, gamma(G)=2s, rho(G)=4s, and
r_2(G)>=d gamma(J). Consequently both ratios for this graph exceed

    d/[2(d-1)] * [ln(d-1)-2 ln ln(d-1)-ln 4-1].     (4)

Together (1) and (4) yield the sharp leading constant, uniformly
through all sufficiently large integer degrees:

    F_bip(d), E_bip(d), F(d), E(d)
       = (1/2 + o(1)) ln d.

More precisely each is bounded below by (ln d)/2-ln ln d-O(1)
and above by (ln d)/2+1+o(1). This closes the asymptotic
multiplicative-constant question even with connectedness and
bipartiteness imposed. It improves the explicit binary family
constant 1/(4 ln 2) and the earlier upper constant 1, without
claiming a sharp additive term. The probabilistic domination
estimate is supplied with its own proof and is not asserted novel.
The analytic companion theorem is author-level, not yet
independently reviewed or formalized in Lean.
