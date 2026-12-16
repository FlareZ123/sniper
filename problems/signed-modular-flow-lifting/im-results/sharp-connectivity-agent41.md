# Exact congruent-lift magnitude versus support edge-connectivity

Agent 41, 5 December 2026. Complete analytic companion, author-level.
Not an additional resolution of the original Problem 3.14. Classical
Tutte f-factor theorem is the only external theorem used in the upper
bound. The unrestricted 2k-2 upper bound has prior overlap (see §6).

## 1. Statement

Let G be any finite signed graph, loops and parallel edges allowed,
with fixed half-edge incidence signs +1 or -1. A negative edge has
equal signs, a positive edge opposite signs. Let B be its signed
incidence matrix, and k>=2 an integer. Let f be a prescribed modulo
k-flow, choose residues 0<=f_e<k, and let G_f be the spanning support
subgraph retaining exactly edges of nonzero residue. We seek an
integer flow g in the same orientation, g_e=f_e (mod k), with
exactly that support. All bounds below concern |g_e|, so a magnitude
bound M is an integer (M+1)-flow bound in standard terminology.

For each connected component C of G_f, define S_C as the sum of f_e
on negative edges weighted by their common incidence sign. Then the
following are equivalent:
(1) some support-preserving congruent integer lift exists;
(2) S_C=0 (mod k) for every C;
(3) a support-preserving congruent integer lift exists with
|g_e|<=2k-2 for all e.

More sharply, suppose every support component has edge-connectivity
at least lambda>=1, meaning every nonempty proper vertex cut has at
least lambda retained edges (vacuous for a one-vertex component).
Put a=floor((k-2)/lambda). Under (2), a lift exists with

    M(k,lambda) = k-1          if a=0,
                  k+a          if a>=1.

For every pair of positive integers k>=2, lambda>=1, this bound is
sharp even among connected simple signed graphs of edge-connectivity
at least lambda with all residues nonzero. Thus the exact universal
bound for arbitrary graphs is 2k-2; for (k-1)-edge-connected support
the usual strict k-flow bound k-1 is always possible under parity.

Further, irrespective of edge-connectivity, condition (2) suffices
for M=k-1 if no support component contains THREE pairwise vertex-
disjoint unbalanced circuits. This strengthens the no-long-barbell
condition in the original problem for parity-good prescribed flows.
There is no claim of a converse for an individual graph.

## 2. Bounded signed equations as ordinary f-factors

Delete zero-residue edges, since g must be zero there. Set z=f/k
and b=Bz, an integer vector. For x integer put g=f-kx. The equations
Bg=0 are equivalent to Bx=b. Necessity of (2) follows by summing
integer flow conservation: every positive column has sum zero,
and a negative column has sum twice its common sign. Equivalently
sum_{v in C} b_v=2 S_C/k must be even. This argument also proves
nonexistence of a support-preserving lift of any magnitude if (2)
fails.

For M>=k-1 the allowed interval for x_e is
l_e=ceil((f_e-M)/k) <= x_e <= u_e=floor((f_e+M)/k).
It contains 0 and 1, so c_e=u_e-l_e>=1 and z_e lies strictly inside.
At a half-edge with incidence sign + use the shifted variable
x_e-l_e; at one with sign - use u_e-x_e. These are complementary
when the signs differ, equal when they agree. The new degree
demand at each original vertex is the integer

    d_v = b_v - sum_{h at v, sign +} l_e
               + sum_{h at v, sign -} u_e.

Construct an ordinary multigraph H. For each negative edge use
c_e parallel ordinary edges (ordinary loops for a negative loop).
For each positive edge introduce its own auxiliary vertex and
c_e parallel edges from each original endpoint to that auxiliary
vertex; give it demand d=c_e. The two bundles remain distinct for
a positive loop. For a negative edge the number selected in its
bundle determines x_e using either common sign; for a positive
edge, the auxiliary degree forces the two selected counts to sum
to c_e. Consequently a spanning subgraph of H with exact degrees
d exists if and only if the bounded integer signed system is
feasible. This is constructive and polynomial time using standard
f-factor algorithms; here c_e<=3.

There is an exact fractional solution: at the + half use aggregate
bundle weight z_e-l_e, at the - half use u_e-z_e. Distribute each
aggregate uniformly across the c_e parallel edges. Write w for
these fractional per-edge weights. Every weight lies strictly
between 0 and 1 and every weighted degree equals d. Loops count
twice. Demands are therefore nonnegative and at most graph degree.
Each component of H corresponding to C has total degree demand
even under (2): a negative edge contributes -2l_e or 2u_e to the
shift from sum b; a positive edge contributes u_e-l_e at its
endpoints plus c_e at its auxiliary vertex, also even. Isolated
original vertices have demand zero.

## 3. Paying Tutte's odd-component inequalities

Use Tutte's f-factor theorem for finite multigraphs, loops counted
twice (e.g. W.T. Tutte, *Graph factors*, Combinatorica 1 (1981),
79–97; [text](https://ftp.eecs.umich.edu/~pettie/matching/Tutte-graph-factor-survey-Combinatorica-1981.pdf)).
For any disjoint vertex sets S,T, put R=V(H) minus (S union T).
A component Q of H[R] is bad if d(Q)+e(Q,T) is odd. The theorem
requires D>=q, where q counts bad components and

    D = d(S) + sum_{v in T}(deg_{H-S}(v)-d_v).

By the exact fractional solution,

    D = 2 w(E(S)) + 2(1-w)(E(T))
        + w(E(S,R)) + (1-w)(E(T,R)).

Here each term is a sum over edges, including internal loops once.
All terms are nonnegative. For each bad Q let its payment P_Q
be k times its boundary contributions: aggregate k w on bundles
from Q to S, k(c_e - aggregate w) on bundles to T, with aggregate
notation meaning the sum across a bundle. Equivalently use
per-edge k w and k(1-w) and sum. Each bundle payment is an integer,
since the possible aggregates are z_e-l_e or u_e-z_e. Summing
fractional degrees on Q gives the key parity identity

    P_Q = k[d(Q)+e(Q,T)]
          - 2k[w(E(Q)) + w(E(Q,T))].

The bracket on the right multiplied by k is integral, because
internal edges and crossing edges consist of complete bundles.
Thus P_Q = k (mod 2) for a bad Q. A total payment >=k-1 must
therefore actually be >=k.

### 3.1. The connectivity bound

If lambda>=2, a=floor((k-2)/lambda) <= (k-2)/2. If a=0,
take M=k-1, l=0,u=1; each boundary bundle pays >=1=a+1.
If a>=1, take M=k+a. By the symmetry f_e -> k-f_e and
x_e -> 1-x_e (which exchanges the two slacks), assume
r=f_e<=k/2 for purposes of bounding their minimum.
If r<=a, l=-1,u=1; the scaled slacks k+r and k-r are
both >=a+1. If r>a, l=0,u=1; the scaled slacks r and k-r
are both >=a+1. Hence each boundary bundle pays >=a+1,
and lambda(a+1)>=k-1.

For lambda=1, k>=3, take M=2k-2. At f=1 the interval
is [-1,1] with minimum scaled slack k-1; at f=k-1
it is [0,2] with the same minimum; at 2<=f<=k-2 it
is [-1,2] with both scaled slacks >=k+2.
Thus all payments are >=k-1. For k=2 take M=1,
l=0,u=1, minimum scaled slack 1=k-1.

It remains to show that each bad component is paid. If Q contains
a nonempty proper subset A of the original vertices of its support
component C, every retained original edge crossing A yields at
least one boundary bundle of Q. For a negative edge it is the edge
itself; for a subdivided positive edge, follow its two-edge path
until it leaves Q (it cannot go directly to another component of
H[R]). Distinct original edges give distinct bundles. Thus the
payment is >=lambda(a+1)>=k-1 (for lambda=1 use the bound above)
and parity improves this to >=k.

If Q contains all original vertices of C and omits some auxiliary
vertex, that auxiliary vertex is in S or T and its two complete
bundles contribute exactly k c_e>=k, by complementarity of their
weights. If it omits none, Q is the entire H component and cannot
be bad, by evenness of total d. If Q contains no original vertex,
it is a single auxiliary vertex with demand c_e, both ends in
S or T. Badness is possible only when c_e is odd and both
endpoints lie in S or both in T. In this case the two payments
sum to k c_e>=k. This also covers positive loops.

All bad components thus individually pay >=1 in the unscaled D
identity, proving D>=q. Tutte gives the desired integer factor
and hence the lift. Taking lambda=1 gives (2) implies (3); (3)
implies (1) is immediate. The proof uses no graph-size bound.

### 3.2. A structural strengthening: at most two unbalanced circuits

Now take M=k-1, with all c_e=1. Work separately in a connected
support component, hence an H component of even total demand.
For any bipartite bad Q (including a singleton auxiliary), use
a bipartition sign chi_v in {+1,-1}. Every internal ordinary
edge has opposite signs so cancels from the signed degree sum.
The integer

    I_Q = sum_{v in Q} chi_v d_v
          - sum_{edge e from Q to T} chi_{v(e)}

has the same odd parity as d(Q)+e(Q,T). Replacing d_v by the
weighted degree expresses I_Q as signed contributions of weights
w on the Q-to-S edges and of -(1-w) on the Q-to-T edges.
Therefore P_Q/k >= |I_Q|>=1. In a bad nonbipartite Q, at
least one boundary edge exists (otherwise total demand even);
every boundary contribution is strictly positive, so P_Q>0.
An odd circuit in H[Q] contracts its subdivided positive edges
to an unbalanced closed circuit in the signed original graph:
its length parity equals the number of negative original edges
modulo 2. An odd ordinary circuit can be taken simple, including
a loop, so contraction gives an unbalanced signed circuit
(including digons). Distinct Q are vertex-disjoint and give
vertex-disjoint original circuits. Hence if no three
vertex-disjoint unbalanced circuits exist, at most two bad
components are nonbipartite. All others fully pay and the two
exceptional ones each pay positively. The displayed expression
gives D>q-2 (also if fewer than two exceptional components).
Finally

    D-q = d(V(H)) (mod 2) = 0 (mod 2),

because q=d(R)+e(R,T) mod 2 and degrees in T count internal
edges twice. Since D-q is an even integer strictly greater
than -2, it is nonnegative. Tutte again gives a lift. Strict
positivity is why this does not assert the stronger all-boxes
property with two disjoint unbalanced circuits.

## 4. Sharpness for connected simple signed graphs

First let a>=1. Set r_1=...=r_lambda=a and D0=lambda*a<=k-2.
If D0 has different parity from k, increase r_1 by one; in
that case D0<=k-3. Write D0 for the resulting sum. Then
D0<=k-2, D0 has parity k, all r_i>=a and all r_i<k.
Set s=(k+D0)/2, an integer strictly between 0 and k.
Use t=2k leaf clusters and one center cluster. Each cluster
is a disjoint copy of the complete simple graph K_N for an
odd N>=lambda+2 and N>=3. In the center, orient all edges
as a balanced ordinary Eulerian digraph and give each edge
residue 1. In each leaf choose a root and a triangle through
it. The rest of the edges (K_N minus that triangle) form
an even-degree ordinary graph; orient along Euler circuits
and give residue 1. On the triangle use two positive
directed edges on the path from the root and a negative
return edge, with the two root half-edges both +. Give all
three edges residue s; the triangle contributes +2s at its
root and zero at its other two vertices.

Choose lambda distinct center vertices v_i. From each v_i
to the root of each leaf cluster put one positive edge with
sign + at the center and - at the leaf; give its residue r_i.
The graph is simple and connected. Any cut splitting a cluster
contains at least N-1>=lambda internal edges; any proper cut
that is a union of clusters contains at least lambda links.
The edge-connectivity is at least lambda (indeed exactly
lambda by detaching a leaf).

All residues are nonzero. Each leaf root has boundary
2s-D0=k and all other leaf vertices have zero boundary.
The center vertices v_i have boundary t r_i, divisible by k;
the remaining vertices have zero. Thus Bf=k b with
sum b=t+tD0/k=2k+2D0 even, satisfying (2).
For any congruent integer lift define x=(f-g)/k. If
|g|<=k+a-1, all link variables x are nonnegative: x<=-1
would give g>=k+r_i>=k+a. Sum Bx=b on each leaf:
the internal signed columns contribute an even integer, and
the link contributions are negative, while the RHS is 1.
Therefore the sum of link variables at that leaf is odd,
hence >=1. Summing on the center, all its internal edges
are positive and cancel, so the sum of all link variables
is exactly tD0/k<t. This contradicts the t leaf lower
bounds. Thus M>=k+a is necessary, and §3 gives equality.

For a=0, take an unsigned complete bipartite K_{h,h} with
h a positive multiple of k, h>=lambda, orient all edges
from one side to the other, and give every edge residue 1.
It is h-edge-connected and parity-good. An integer
congruent lift must have a negative value on some edge
at each vertex on the first side, since nonzero positive
values cannot sum to zero. A negative integer congruent
to 1 modulo k has absolute value >=k-1. This proves sharpness
also in this case, including k=2.

## 5. A useful more general criterion

The same proof shows that for any admissible integer M>=k-1
one may assign each original retained edge its minimum scaled
slack

    p_e=min(f_e-k*l_e, k*u_e-f_e).

If every nontrivial original cut has sum p_e >= k-1, the
bound M follows. The cut argument works with these individual
weights; bipartite bad components already pay 1 without a
cut hypothesis. Moreover it suffices that any three
vertex-disjoint connected unbalanced signed subgraphs cannot
all have their vertex-set cut weight <k-1. Indeed a bad
nonbipartite Q with payment <k has original vertex set A
which is connected (contract included auxiliary paths) and
contains an unbalanced circuit. A is proper, and its cut
weight <=P_Q<k-1 (the parity step rules out k-1).
At most two such components can occur; all others fully pay.
The parity/strict-slack argument of §3.2 completes the proof.
This gives a sufficient weighted-cut condition finer than
ordinary edge-connectivity. It is not asserted necessary.

## 6. Prior overlap and reproducibility

Bouchet's earlier general congruent integer-flow bound is
<2k. Chen–Fan, *Bidirected trails and integral flows on
bidirected graphs*, Discrete Mathematics 349 (2026) 115148,
[DOI 10.1016/j.disc.2026.115148](https://doi.org/10.1016/j.disc.2026.115148),
Theorems 1.2 and 1.3 (accessible primary introduction), prove
<=2k-2 for any integer flow modulo k and for any odd-modulus
flow. The unrestricted upper bound therefore has substantial
prior overlap. In particular it is not claimed new merely
because the proof here uses factors. Our distinct claims for
review are the exact support-wise parity and connectivity-
dependent optimal magnitude formula, the all-k simple
sharpness construction, and the no-three/weighted-cut
strengthenings. The full Chen–Fan paper was not accessible
beyond its introduction and section snippets; bounded title
and congruence/edge-connectivity searches did not recover
the exact formula, but external priority remains pending.

The independent finite checker check-rounding-agent41.py
uses exhaustive signed graphs on four labeled vertices and
seeded signed multigraphs with loops, enumerating all
nonzero residue vectors and independent bounded integer
preimages. PASS 95,176 modular flows; 94,459 no-long-barbell
checks; 198 explicit unrestricted sharp witnesses, using a
simpler k-triangle bridge-star construction. This supports
the algebra, not the general proof. The connectivity
theorem and sharpness argument above are analytic.
