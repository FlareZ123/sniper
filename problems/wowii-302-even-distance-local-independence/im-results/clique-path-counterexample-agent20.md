# A sharp asymptotic disproof of WOWII Conjecture 302

**Agent 20, 3 December 2026. Complete author candidate; independent A/B and final source/priority pending.**

## Statement

DeLaViña, WOWII 302 (1 March 2007), asks for a connected simple graph G of order greater than two whether
gamma_t(G) <= e(G)+f(G).
where e(G) is the minimum over vertices of the number of vertices at even graph distance (including distance zero), and f(G) is the frequency of the maximum local independence number in the **complement** graph. Write `lambda_bar(v)` for that local independence number: the maximum size of a clique of G among vertices distinct from and nonadjacent to v. Then f(G)=#{v: lambda_bar(v)=max_w lambda_bar(w)}.

The [curator HTML](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) lists 302 open; the [indexed primary PDF p.177](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=177) explicitly retains the complement bar, unlike flattened HTML. PDF screenshot retrieval failed. Scoped searches on 3 December 2026 for WOWII 302, Written on the Wall II Conjecture 302, and formal-conjectures 302 did not locate an exact prior solution; this is not a worldwide priority certificate.

## Theorem

For every integer k>=2 there is a connected simple graph G_k with n=5k+3, e(G_k)=k+2, f(G_k)=1, and gamma_t(G_k)=2k+1. Consequently k=3 gives an 18-vertex counterexample (7>6), the additive violation k-2 is unbounded, and the least universal multiplicative constant in gamma_t <= C(e+f) is exactly 2.

## Construction and proof

Vertices: root o, clique anchor c, a pendant vertex h, and for each i=1,...,k five distinct vertices a_i,x_i,z_i,p_i,r_i. Let Q={c,p_i,r_i: 1<=i<=k} be a clique. Besides all clique edges, take exactly these edges:
- c-h;
- for every i, o-a_i, c-a_i, a_i-x_i, x_i-z_i, x_i-p_i, z_i-r_i.

The graph is simple and connected. The open neighborhoods
N(x_i)={a_i,z_i,p_i}, N(z_i)={x_i,r_i}, and N(h)={c}
are pairwise disjoint over all indices and both terminal types. Any total dominating set must meet each, so gamma_t>=2k+1. The set {c,p_1,x_1,...,x_k,a_2,...,a_k} of size 2k+1 totally dominates: o has neighbor a_2, c and p_1 are mutually adjacent, h and every a_i see c, x_1 sees p_1, x_i for i>=2 sees a_i, every z_i sees x_i, and the remaining clique vertices see c. Equality follows.

The clique Q has size 2k+1>=5. Every vertex outside Q has degree at most max(k,3). Since max(k,3)+1<2k+1 for k>=2, any clique containing a vertex outside Q has smaller size. Hence Q is the unique clique of largest size. The root o is anticomplete to Q, whereas every other vertex has a neighbor in Q (including Q's own vertices). Thus max lambda_bar=2k+1, attained exactly at o, and f=1.

BFS from o has layers {o}, {a_i}, {c,x_i}, {h,z_i,p_i,r_i}; hence its even count is k+2. For completeness, the even counts at the other types are: a_i, 3k+2; x_i,z_i,c, 2k+2; p_i,r_i,h, 3k+1. These follow from the listed edges and the clique shortcuts: for example x_i has even vertices itself, o,c and all Q\\{c,p_i}; h has itself, the a_i and all p_i,r_i; a_i has all a_j, all p_j,r_j, z_i and h. All are >=k+2. Therefore e=k+2.

The difference is gamma_t-(e+f)=k-2. In every connected graph without isolated vertices, fix a vertex attaining e and select all vertices at even distance. Every odd vertex is adjacent to a selected predecessor on a shortest path. For each even vertex choose any neighbor, adding at most e more vertices. The union totally dominates, so gamma_t<=2e<=2(e+f). Our family has gamma_t/(e+f)=(2k+1)/(k+3) tending to 2. This proves sharpness of the uniform coefficient independently of minimum witness order.

## Formal finite witness

[Wowii302Agent20.lean](../sims/Wowii302Agent20.lean) encodes k=3 on Fin 18. It proves an arbitrary-list total-domination lower bound by disjoint open neighborhoods (not exhaustive subset search); verifies a size-seven total dominating set; proves that every clique of size at least seven lies inside Q via the outside degree bound, that the maximum complement-local independence is seven attained uniquely at root 0, and that root shortest-path lengths agree with the BFS layer certificate and yield five even vertices. Lean 4.36.0-rc2, import Std, kernel `decide` only; no native_decide, no sorry. The named theorem `Wowii302Agent20.counterexample` has axiom dependencies propext, Classical.choice, Quot.sound. It is the finite disproof certificate for the exact graph parameters, not a formalization of the infinite family.

## Open obligations

Independent mathematical/source reviews A/B and final scoped priority are required. No internally verified count increment. Minimum counterexample order remains open; 18 is an explicit upper bound, not a minimality assertion.
