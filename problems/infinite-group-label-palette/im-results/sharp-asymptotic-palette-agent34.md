# Asymptotically sharp universal palette: leading constant one

**Agent 34, 2026-12-06. Author-level theorem; independent review and external priority confirmation pending.** This strengthens the earlier [logarithmic robust palette theorem](logarithmic-robust-palette-agent34.md), exact blob 1e9c957d715a6263e1a9fff963fd1d48572de9a7, for Anholcer–Cichacz P3.4, issue [#4084](https://github.com/FlareZ123/sniper/issues/4084). No additional original-problem count.

## Theorem

For the robust parameter R(d) and the original universal infinite-Abelian palette K(G) defined in the preceding proof,
```
1+ceil(log_2(d+1)) <= max_{Delta(G)<=d} K(G)
                    <= R(d) <= log_2 d + O(sqrt(log d)).
```
Consequently both worst-case quantities divided by log_2 d tend to 1. This determines the sharp leading asymptotic constant, including for the stronger requirement of a single partition working in every prime characteristic. The proof yields an expected-polynomial-time randomized construction. All graphs are finite, simple, with no component of order 1 or 2.

We retain the established facts that K<=R, R(d)=O(log d), and the clique lower bound. We improve the leading upper coefficient from two to one by reserving a disjoint edge pool for a sparse graph of residual bad comparisons. Simply applying the local lemma to individual comparisons gives a dependency degree of order d^2 and loses the factor two; the new approach controls the maximum degree of the residual bad-comparison graph, not the absence of all bad edges in the first phase.

## 1. A stronger anti-concentration estimate

Put q=ceil(log_2 d), h=ceil(sqrt(q)), k=q+h+10, L=ceil(log_2 k), and
```
s0 = 32 k (k+L+4),     t = 6h,
D1 = 8(s0+t+10).
```
We work with sufficiently large d that D1<=d and d>=3; all smaller d are absorbed in the absolute asymptotic constant. Notice D1=O(q^2).

As in the preceding theorem, assign s>=s0 independent objects uniformly to k classes and write X for the count vector. For an arbitrary target vector t(p) for each prime p<=d, we now prove
```
P(exists prime p<=d with X=t(p) modulo p)
    <= 11*2^(-k) <= 2^(-q-h) =: rho.             (1)
```
Use the same sequential binomial exposure: N_j=s-X_1-...-X_{j-1}, conditional X_j~Bin(N_j,1/(k-j+1)), and the good-history condition N_j>=s(k-j+1)/(2k), for j=1,...,k-1. Let epsilon=exp(-s/(8k)). The single common probability of any failed goodness test is <=k epsilon. On good histories represent Bernoulli(alpha) trials by independently included fair bits as in the earlier proof; the mean number of fair bits is at least s/k.

For p=2 the maximal residue probability at one step is <=(1+exp(-s/k))/2. For p=3 it is <=11/32+epsilon<=1/2 by the six-fair-bit calculation. For **all p>=5**, use twelve fair bits rather than six: the binomial mass list is
```
1,12,66,220,495,792,924,792,495,220,66,12,1.
```
Reduction of this list modulo any p=5,...,12 gives maximum residue mass <=948 of 4096; for p>=13 the maximum is 924 of 4096. Additional independent bits cannot increase maximum mass. On a good history the mean number of included fair bits is >=s/k>=24, so the probability of fewer than twelve is <=epsilon by Chernoff. The resulting maximal residue probability is <=948/4096+epsilon<=1/4 (epsilon<=1/128 suffices).

The first k-1 coordinates suffice to bound the probability of a full-vector hit. For any fixed p, multiply the one-step conditional probability bounds on good histories, inductively as in the preceding proof. Union over p only after accounting once for the common goodness failure. Because epsilon<=2^(-4(k+L+4)), k epsilon<=2^(-k), and k exp(-s/k)<=1/2, we obtain
```
P(any prime hit)
 <= k epsilon + 2^(-(k-1)) (1+exp(-s/k))^(k-1)
               + 2^(-(k-1)) + d*4^(-(k-1))
 <= (1+4+2+4)*2^(-k) = 11*2^(-k).
```
Here the last term uses d<=2^q and k>=q, and the parity factor uses exp(1/2)<2. This proves (1), uniformly over every family of targets, even if a different target is prescribed for each prime.

## 2. Low vertices and two extra marker colors

Call a vertex high if its degree is >=D1, low otherwise. On the low-induced components of order >=3 use the common robust pool of R(D1-1) classes, using the earlier O(log d) bound. On a low-induced K2 use any single class from this pool. Singletons need no edges. Exactly as in the preceding proof, a K2 with one high incidence is automatically distinguished by that incidence, and a K2 with >=2 high incidences needs one of those edges colored with a dedicated marker class. Use the same capacitated Hall matching: each high vertex v has capacity ceil(c_v/2), where c_v counts its candidate incidences in such jobs. Every job contributes at least two incidences, so the Hall inequalities hold. Select one marker per job. All low-low comparisons are now permanently robust as long as future palettes are disjoint.

Write b=ceil(log_2(D1+1)) and ell=4b+8. A high vertex is **rich** if it has at least ell unmarked low neighbors, otherwise poor. Since it has lost at most ceil(c_v/2) <= ceil(original low-degree/2) high-low edges to the first marker class, a poor high vertex has at most 2ell-1 original low neighbors.

For each rich high vertex fix an arbitrary ell-element subset of its currently unmarked low neighbors. Independently 2-color all low vertices. For each of these fixed subsets, the probability of being monochromatic is 2^(1-ell). Each low vertex occurs in at most D1-1 subsets (one per adjacent high vertex), so the dependency degree for these events is <=ell D1. The symmetric local lemma applies: D1<=2^b, ell<=2^(b+4), and
```
3(ell D1+1) <= 2^(2b+6) < 2^(ell-1).
```
Hence the subsets can all be made nonmonochromatic. Use the Moser–Tardos resampling algorithm, if a randomized polynomial construction is desired.

For each rich high vertex choose one unmarked edge to a low vertex of each of the two colors, and give these two edges two new, distinct marker classes M0 and M1, respectively. There is no conflict between rich vertices' choices, since each chosen high-low edge has a unique high endpoint. Every rich high vertex has precisely one incident edge of each of M0,M1; every low vertex receives edges in at most one of these two classes, according to its chosen vertex color. Therefore **every edge between a rich high vertex and any low vertex**, whether or not that particular edge is a marker, has a count difference of exactly 1 in at least one of M0,M1. These comparisons are permanently robust too. This construction is essential: a high vertex with many low neighbors can have highly correlated simultaneous bad events, so the independent-high-neighbor argument below cannot simply be used for those edges.

The first dedicated marker and these two new classes use at most three classes in total, disjoint from all other pools. A high vertex of degree D has lost at most ceil(D/2)+2 edges to them.

## 3. Reserve a disjoint repair pool

Every edge not yet colored is incident to a high vertex. Split this remaining graph's edges into two disjoint pools A and C, so that each vertex's degrees in A and C differ by at most 2. Here is a deterministic proof: add a dummy vertex joined to all odd-degree vertices, making every degree even; alternate the two colors on an Euler tour of each component, starting at the dummy in its component. Consecutive entrance-exit pairs balance at every nonstart vertex; an odd-length tour can create a discrepancy of 2 at its start only. Remove the dummy edges. Actual vertices that were odd each lose one edge and had balanced counts before removal (the start of their augmented component was the dummy); vertices in other components retain discrepancy at most 2. The required split follows.

For a high vertex of degree D>=D1, the bounds on marked edges and the balanced split imply
```
deg_A(v) >= s0+t+1,  deg_C(v) >= s0+t+1.        (2)
```
Indeed the total uncolored degree is >=floor(D/2)-2, and each of the two parts has size at least half that minus 1. Our D1=8(s0+t+10) more than suffices. The exact integer inequality is checked in the companion Lean file.

Use k new classes, independently uniformly, on pool A alone. Pool C remains uncolored for the repair stage. Call an original comparison edge uv **A-bad** if the incident-count difference vector restricted to A is not robust, i.e. vanishes modulo some prime p<=d. The equivalence with gcd!=1 follows from the coordinate bound d-1 after canceling the common edge, as before.

## 4. Local lemma for a sparse bad-comparison graph

For every original vertex v (high or low), let B_v be the event that there exist t distinct high neighbors u_1,...,u_t of v with all comparisons vu_i A-bad. If v has fewer than t high neighbors, this event is impossible. Fix any t such neighbors. For each u_i let S_i be the set of A-edges incident to u_i whose other endpoint is neither v nor any other selected u_j. The sets S_i are pairwise disjoint and avoid every edge incident to v. By (2) and simplicity, removing the at most t edges to v and other selected neighbors leaves |S_i|>=s0.

Condition on all A labels outside the union of S_i. Now all counts at v are fixed, and each comparison vu_i has fixed contributions outside S_i. The condition that it is A-bad is a union over primes of target-vector equations for counts on S_i alone, with targets allowed to depend on p and the fixed labels. The S_i labels remain independent, uniform, and mutually independent across i. By (1), the conditional joint probability of all t bad comparisons is <=rho^t; the same holds unconditionally. The union bound therefore gives
```
P(B_v) <= binom(d,t) rho^t <= (d*rho)^t
       <= 2^(-ht) <= 2^(-6q) <= d^(-6),
```
using t=6h and h^2>=q.

Each B_v depends only on A-edges incident to v or to its high neighbors, at most d(d+1)<=2d^2 variables. Each A-edge xy can occur in B_v only if v=x or y, or v is adjacent to x or y, at most 2d+2<=3d choices. Thus a variable dependency graph for B_v has maximum degree at most 6d^3. Since d>=3,
```
e(6d^3+1)d^(-6) < 1
```
(as d^3>=27 and e<3). The symmetric local lemma guarantees that all B_v can be avoided. This applies also to low v, which is why the remaining bad graph has bounded degree on **both** ends of a high-low edge. One can use the variable-resampling algorithm with x=1/(6d^3+1); event detection simply checks all comparisons to high neighbors by gcd, and does not enumerate subsets.

Fix such an A assignment. Consider the subgraph F of original edges whose count difference vector in all classes used so far is not robust. No low-low edge lies in F, and no rich-high-to-low edge lies in F, by the markers. Every F-edge is A-bad (adding additional disjoint class coordinates cannot destroy an existing gcd of 1). At any vertex the number of F-edges to high neighbors is at most t-1 since B_v is avoided. A low vertex has no F-edge to another low vertex; a rich high vertex has no F-edge to low vertices; a poor high vertex has at most 2ell-1 total low neighbors. Hence
```
Delta(F) <= t+2ell-2.                            (3)
```

## 5. Deterministic robust repair with a small palette

For each F-edge uv, its uncolored comparison row is the symmetric difference of its two incident C-stars. It is nonempty because uv has a high endpoint and (2) leaves at least two C-edges there. View these rows as hyperedges on the set of C-edge variables. A variable xy occurs in at most deg_F(x)+deg_F(y)<=2 Delta(F) rows.

We use the elementary conflict-free greedy bound: any finite hypergraph with nonempty hyperedges and maximum vertex incidence M has a conflict-free coloring with M+1 colors. Process vertices in any order. When first visiting a hyperedge, designate the current vertex as its witness. At each vertex choose a color distinct from the witness colors of every already-hit hyperedge containing that vertex; at most M colors are forbidden. For hyperedges first hit at this vertex, designate its chosen color as the witness color. All later vertices of each hyperedge avoid its witness color, and no earlier vertex belongs to that hyperedge. Thus each hyperedge has exactly one vertex of its witness color. This also follows from the known general maximum-incidence bound for conflict-free coloring; the simple direct proof avoids extra prerequisites.

Apply this to C with 2 Delta(F)+1 new classes. In each remaining comparison row there is a class containing exactly one variable, which contributes +1 or -1. Hence all F-edges become robust. Previously robust comparisons remain so because the new classes are disjoint from all earlier pools. This finishes the partition.

## 6. Sharp asymptotics

Counting the disjoint pools and using (3),
```
R(d) <= R(D1-1) + 3 + k + 2(t+2ell-2)+1.
```
The preceding logarithmic theorem gives R(D1-1)=O(log D1)=O(log q). We have ell=O(log q), h=ceil(sqrt q), t=6h, k=q+h+10. Thus
```
R(d) <= q+13 ceil(sqrt q)+O(log q)
     = log_2 d + O(sqrt(log d)).
```
Together with the clique lower bound this proves both limiting leading constants exactly 1. The finite set of degrees with D1>d uses the earlier unconditional bound, and can be absorbed in the absolute constant. Algorithmic claims use only the earlier expected-polynomial-time low-component construction, polynomial Hall matching, the marker and high-neighbor local lemmas with constant slack, Euler tours, and deterministic greedy repair. The number of recursive subproblems and variables is polynomial in the input size.

## 7. Exact checks and status

[SharpPaletteAgent34.lean](../sims/SharpPaletteAgent34.lean), exact blob d7695c874249c32969a258e2e860d4ebbe30f723, locally passed Lean 4.36.0-rc2. It kernel-checks the Pascal coefficients and all residue cases p=5,...,12, no-wrap maximum, probability constants, high-edge budget, poor-low bound, tail exponent, dependency counts and marker inequality. Printed axioms are standard (propext, Quot.sound, and Classical.choice where indicated), or none. The graph-theoretic and probabilistic reasoning is analytic; no full formalization is claimed.

This proof makes the sharp leading constant independent of whether the palette partition may depend on the prime. Further work could reduce the O(sqrt(log d)) error or solve the subcubic three-class problem; neither is claimed here. The earlier bounded priority search found no general logarithmic result for this palette parameter, and no stronger specific prior asymptotic result was located. Independent review is necessary, particularly the high/low marker division, independent exclusive-variable sets in Section 4, and the witness repair. No extra original-problem count.
