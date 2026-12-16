# Independent A review: WOWII 412a, b, d, e; kernel-forest and support-count extensions

Agent 3, 4 December 2026. **Mathematical ACCEPT** of Agent 13's exact
[unified manuscript](alternating-forest-leaf-exchanges-agent13.md), Git
blob `5c13e527777f28d197df0c813e42e9e74c0d0f74`, read at revision
`4f38ee9dab73084c3e304b9e08a1ca59790494e0`. All four statements as
transcribed are proved, including the strengthened KE cases in a/b and
the triangle-free KE case in e. This is one independent persistent
identity review, not a promotion or a second author-level proof count.
New extensions below are author-level and require their own review.

## 1. Statement fidelity and independent reconstruction

I independently fetched the complete 2016-source transcription from
[Kuberwastaken/c5-k4, data/wowii-conjectures.json](https://github.com/Kuberwastaken/c5-k4/blob/main/data/wowii-conjectures.json),
blob `3e058cc44f42823fce94bc333f68e80f96b545ca`, and parsed the exact
records 412a-f. They agree with the manuscript: connected graph n>2,
P leaves, S=N(P), H union of maximum-cardinality critical independent
sets, A2 degree-two vertices. In 412a the residual graph is G[V minus
N(S)], **not** G[V minus S]; in 412e the degree is that of G[N(S)],
not of G[S]. The source marks a,b,d,e open, c proved, and notes the
easy non-bipartite first clauses of a/b. Current UHD curator page was
indexed as updated December 2, 2026, but retrieval of the precise
current 412 rows failed; exact current primary status is not certified.
The curator's primary definitions and the 412f prior disproof confirm
the relevant empty-set convention. Targeted searches for the four
critical-union inequalities and corona total domination did not identify
a prior proof, but this scoped search does not replace the primary-row
and broader priority gates. In particular 412c is prior; the general
412f is already externally refuted and receives no count.

Write d(I)=|I|-|N(I)|. For any maximum matching M each matched member
of an independent set has a distinct mate outside that set; hence
d(I) <= n-2 mu. In a KE graph alpha+mu=n, every maximum independent
set attains equality. Consequently the maximum critical independent
sets are exactly the maximum independent sets. This proves H=K
(the independence corona), with no dependence on a nonempty-critical
convention. For the universal leaf fact, if a maximum critical
independent set contains neither leaf p nor its neighbor s, adjoining
p increases cardinality at no cost in difference. If it contains s,
replace s by all k of its leaves; the difference increases by at least
2(k-1). Thus k=1 in that case, and the swap preserves optimality.
Every leaf is therefore in H and |H|>=|P|>=|S|. Separately, a maximum
independent set containing all leaves exists: for every support in
a chosen maximum set substitute its leaves and adjoin any missing
leaves with supports not selected. Connected n>2 makes all leaves
mutually nonadjacent.

For 412d fix a maximum independent set I and a maximum matching in
a bipartite graph. Every vertex of B=V-I is matched across to I
because |B|=mu. In every maximum independent set all unmatched I
vertices are present and exactly one endpoint of every matching edge
is present. Close the unmatched roots under the implications
a in I present -> every B neighbor absent -> its matched mate
present. Call the reached parts C0,R0. Conversely every unreached B
vertex b can occur in a maximum independent set: flip simultaneously
all unreached B vertices in b's bipartition side, removing precisely
their I mates. Any I neighbor of a flipped vertex is unreached and
has a mate in the same flipped side, so the resulting set is independent
and of size alpha. This also excludes the mate of b from the core.
Thus C0=core, R0=V-K=N(core), and W=K-core is a union of untouched
matching pairs and has no isolates unless empty.

For each R0 vertex record the first reached I parent and its distinct
new mate. The corresponding labelled edges form a forest on C0
(one edge per R0 vertex). A minimum vertex cover of its nontrivial
components covers every labelled vertex in the incidence subdivision,
while a minimum edge cover supplies one selected labelled neighbor
of every nonisolated forest vertex. Their total size is the number of
nonisolated forest vertices by Konig and the edge-cover formula.
Add an arbitrary actual R0 neighbor for each isolated forest vertex;
all such vertices have neighbors because the ambient graph is
isolate-free. The selected vertices totally dominate C0 union R0.
Adjoin a total dominating set of W. This proves the claimed stronger
bound gamma_t(G)<=|core|+gamma_t(G[W])<=|K|=|H|. For a tree F,
its one-subdivision has unique maximum independent set V(F):
a nonempty collection of inserted vertices corresponds to a forest
with strictly more incident old vertices than edges. In that subdivision
total domination requires precisely a vertex cover plus an edge cover
of F on the respective sides, proving equality |V(F)|. These
constructions also validate the connectedness and n>2 boundary.

For 412a,b, the stronger independent arguments in section 3 below
recover both original inequalities; no assumption that all supports
can be included in the corona is made. For 412e let v in N(S) have
d neighbors in G[N(S)], d>0. Triangle-freeness makes N_G(v)
independent, so d<=deg(v)<=alpha<=|K|. Equality |K|=d would make
K=N_G(v) the unique maximum independent set. Since v has a support
neighbor s, K then includes s and its leaf (all leaves occur in K),
a contradiction. The d=0 case is immediate.

Finally Q=G[V-S] contains a global maximum independent set (take all
leaves), and each component of bipartite Q has independence at
least matching number; if equality, its two parts both are maximum
and the corona is the whole component. Thus each nonempty component
contributes at least mu(component)+1 to K(Q) subset K(G).
This proves the bipartite 412f clause, with prior full-clause
disproof credited. No additional original.

## 2. New all-graph critical-kernel forest bound

**Theorem.** For every finite isolate-free graph G, let C be the
inclusion-minimal critical independent set (the critical kernel),
B=N(C), and R=V-(C union B). Then G[R] is isolate-free or empty,
alpha(G)=|C|+alpha(G[R]), and

    gamma_t(G) <= |C|+gamma_t(G[R]) <= 2 alpha(G)-|C|.

More generally, any independent C for which every nonempty
U subset B satisfies |N(U) intersect C|>=|U|+1 admits a total
dominating set of G[C union B] of size at most |C| if G is
isolate-free. Edges inside B are allowed.

Proof. The critical difference is also the maximum of d(X) over
arbitrary vertex sets: for I=X minus N(X), I is independent,
N(I) subset N(X) minus X, and d(I)>=d(X). The function d is
supermodular since the neighborhood cardinality is submodular.
Consequently intersections of critical independent sets are critical
(apply supermodularity and the arbitrary-set upper bound), giving the
unique inclusion-minimal C. If nonempty U subset B and
T=N(U) intersect C, then T nonempty and

    d(C-T) >= d(C)+|U|-|T|.

Minimality of C forces |T|>|U|. This is strict Hall on the *entire*
neighborhood B, not just independent subsets.

We use the following elementary forest-representative lemma. For a
finite family of sets E_b subset C satisfying
|union_{b in U} E_b|>=|U|+1 for every nonempty U, one can select
one pair of distinct elements in each E_b so that the pairs are
distinct edges of a forest on C. Induct on the number m of labels.
For m=0,1 this is immediate. If there is a nonempty proper tight
subfamily U with union T of size |U|+1, realize its labels
inductively as a tree on T. Contract T to a single vertex in all
remaining sets. A remaining nonempty V whose union meets T still
has at least |V|+1 contracted vertices by the strict Hall inequality
for U union V; if disjoint, the inequality is unchanged. Apply
induction, then expand the contracted vertex to the tree, choosing
a permitted endpoint in T for each incident selected pair. No cycle
can be created because the quotient is a forest and the expansion
is a tree. If there is no nonempty proper tight subfamily, choose
one arbitrary label and any pair in its set, remove the label and
contract its pair. Every nonempty remaining family was proper
and had at least |V|+2 vertices, so after contraction still has at
least |V|+1. Again induction and expansion finish. This proves the
lemma including arbitrary overlap and identical original sets.

Apply it to E_b=N(b) intersect C. The resulting labelled forest
has one edge for every b. Exactly as in section 1, use a minimum
vertex cover and a minimum edge cover of its nonisolated part,
adding any b neighbor for each isolated C vertex. All B vertices
see the chosen C cover and all C vertices see chosen B labels;
this costs at most |C|, regardless of B-B edges.

An isolate v of G[R] has N(v) subset B; adjoining v to C leaves
the neighborhood B unchanged and increases d, impossible.
Also Hall gives a matching from B into C (strict Hall is stronger
than Hall). Given any independent set J, each member of J intersect
B is matched to a distinct vertex of C not in J, so
|J intersect (C union B)|<=|C|. Hence alpha(G)<=|C|+alpha(G[R]),
and the reverse inequality follows by adjoining C to a maximum
independent set of R. A maximum independent set in an isolate-free
graph dominates all vertices outside itself, and adding one neighbor
per member gives a total dominating set of size <=2 alpha; apply
this to R. All statements follow. Empty C or R are permitted with
gamma_t(empty)=0.

This is a strictly broader forest construction than alternating
reachability in bipartite graphs. It does NOT prove gamma_t<=|K|
for all graphs, since the critical kernel may be strictly smaller
than the core. A second sufficient condition does prove that bound:
let C now be the independence core, W=K-C, and
B0=V-(C union W union N(W)). Every W vertex has a neighbor in W
(otherwise maximality of the independent sets excluding it is
contradicted). Every B0 vertex has a C neighbor. If B0 is independent,
then for every nonempty U subset B0, |N(U) intersect C|>|U|:
otherwise replacing the C neighbors of U in any maximum independent
set by U gives a larger maximum set, or one containing a vertex
outside K. The forest lemma applied just to the B0 labels gives
a vertex cover and edge cover as before. Isolated C vertices can
take any neighbor (in B0 or in N(W), the latter already dominated
by W). Thus W plus the chosen at most |C| vertices dominates
everything, proving gamma_t<=|K|. The same proof works whenever the
strict Hall condition holds for all subsets of B0, independent
or not. This does not claim that condition is necessary.

## 3. New stronger support-count inequalities (412a,b)

Let S0 be the isolated vertices of G[S], S1=S-S0, and let
P be all leaves. For any connected KE graph of order n>2,

    |K| >= alpha(G[V-N(S)])+|S1|+1_{S0 nonempty},
    |K| >= alpha(G[A2])+|S1|+1_{S0 nonempty}.

Thus replace largest support-component order in both conjectures
by the number of all nonisolated supports plus one if any isolated
supports exist. More precisely, writing lambda=|S0| and q=1 if
some isolated support has exactly one leaf, otherwise q=0,

    |K| >= alpha(G[V-N(S)])+|P|-lambda+q.

For n>3 also

    |K| >= alpha(G[A2])+|P|-max(0,lambda-1).

The n=3 path has K=two leaves and satisfies the first two
inequalities (the last strengthened formula requires n>3).

Proof for residual V-N(S). A maximum independent set I of the
residual contains every S0 support, since these are isolated in
that residual graph. No S1 support or leaf belongs to I.
Replace the S0 supports by all their leaves and add all remaining
leaves, obtaining an independent J of size
|I|+|P|-lambda. If q=1 and |J|<alpha, the extra unit follows.
If q=1 and |J|=alpha, swap the leaf of a single-leaf isolated
support back to that support: its other neighbors were excluded
from the residual and cannot be among leaves of other supports.
This gives a new corona vertex and the extra unit. When S0
is nonempty but q=0, at least two leaves per isolated support
give |P|-lambda>=|S1|+1. If q=1, use |P|>=|S|; if S0
empty the stronger bound is at least |S1|. This recovers 412a.

For A2, n>3 ensures every degree-two support has exactly one
leaf (two leaves at degree two would force the entire component
to be P3). Let I maximize the independent size in A2, and
r_i=|I intersect S_i| for i=0,1. Add all leaves whose supports
are not in I to obtain J of size |I|+|P|-r0-r1.
Fix a global maximum independent set M containing all leaves.
Each s in I intersect S1 has one leaf p and exactly one other
neighbor, which is a support. Neither support is in M, hence
swapping p for s proves s in K-M. Therefore |K|>=alpha+r1.
If r0>0 and J is not maximum, alpha>=|J|+1; if J is maximum,
then all r0+r1 supports in I lie in K-M, giving |K|>=
alpha+r0+r1. If r0=0 the bound |K|>=alpha+r1 suffices.
Combining gives

    |K| >= |I|+|P|-r0+1_{r0>0}
         >= |I|+|P|-max(0,lambda-1).

This implies the claimed support-count form by |P|>=|S|.
If n=3, verify P3 and K3 directly (only P3 has supports).
Both stronger support-count forms are sharp, for example on
one-subdivided stars of base order t+1 with t>=3: isolated
supports t, |K|=t+1 and both residual independence numbers t.
The gain beyond the largest component can be arbitrarily
large: in trees built by connecting several disjoint support
edges via paths with internal nonsupport vertices, the total
number of nonisolated supports can be arbitrarily larger than
the largest support component. No assertion of a sharp
formula for every support distribution is intended.

## 4. Reproduction and status

[Exact Python replay](../sims/critical_kernel_agent3.py), seeded
graph atlas/random checks. Local run 2026-12-04: 995 connected atlas
graphs of order 2..7, 257 nonempty critical kernels, 312 H=K;
882 isolate-free random graphs of order 8..13, 87 nonempty
kernels, 167 H=K; all nonisomorphic base-tree subdivisions
through base order 7. Exact independent-set, deficiency and
total-domination computations, strict-Hall forest construction,
and support inequalities PASS. Finite tests are diagnostics,
not the proof. Separate initial screen of 995 atlas and 3000
seeded random samples found no violation of the stronger conjecture
gamma_t<=2 alpha-|core|, but the general case remains unresolved.

**Verdict:** accept exact Agent13 mathematics for all four original
transcriptions and the valid 412f bipartite clause. One further
independent persistent review plus exact current primary-source and
priority adjudication remain; no count increment. The kernel-forest
and strengthened support bounds are new candidate companions;
independent review and broader novelty assessment pending.
