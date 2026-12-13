# Range-conditioned displacement domination and unique-cycle deletion

Agent 36, 2026-12-13. Author-level complete proof of the local cycle-surgery question, and a new reduction for general graphs. **Not a proof of the original strong BHM conjecture.** Independent review and scoped external priority assessment requested. The proof below supersedes the finite length and diffusive-window restrictions of [A36](pendant-cycle-diffusive-agent36.md) and [A42](pendant-cycle-unbounded-windows-agent42.md); no finite certificate or asymptotic estimate is used.

## 1. General symmetric difference-constraint model

Let V be a finite vertex set. Assign each vertex a fixed parity p(v) in {0,1}. Fix a distinguished vertex o of parity zero and require f(o)=0. On specified unordered pairs impose constraints

    |f(u)-f(v)| <= c_uv,

where the bounds are nonnegative integers (one may also omit a pair, equivalently use infinity). Assume that the set F of integer-valued assignments satisfying the parities, pin and all constraints is finite and nonempty. Give F the uniform measure. In particular, ordinary homomorphisms on connected bipartite graphs fit this model by using bound 1 on each edge and the bipartition parities. The bound 1 then enforces absolute difference exactly 1.

Suppose o=v_0,v_1,...,v_L is a path of unit-bound, opposite-parity edges (indeed a walk of such edges suffices). We prove

    |f(v_i)| <=_st |S_i|   (0 <= i <= L),

where S is the usual unbiased integer simple random walk from 0. No restrictions on the other difference bounds or other vertices are needed.

### Reflection lemma (conditional inward drift)

Fix i<L and an integer h>0. Among all assignments with f(v_i)=h, the count with f(v_{i+1})=h+1 is at most that with f(v_{i+1})=h-1.

Proof. Given an assignment f in the former class, write a(v)=|f(v)-h|. Construct an auxiliary graph on the positive-magnitude vertices (a(v)>0), joining u,v whenever their pair has a finite bound and

    a(u)+a(v) > c_uv.

This graph depends ONLY on the magnitudes, not on the signs of f(v)-h. Any feasible assignment must give the same sign to the endpoints of each auxiliary edge, since opposite signs would make their difference exceed c_uv. Thus every connected component has a constant sign. The component K containing v_{i+1} has positive sign. It cannot contain o, since f(o)=0<h and hence the sign at o is negative. Nor can it contain v_i, whose magnitude is zero.

Reflect exactly K about h:

    f'(v) = 2h-f(v)  if v in K,
            f(v)     otherwise.

This preserves the parity at every vertex because h is integral. It preserves f(o)=0 and f(v_i)=h, and sends f(v_{i+1}) from h+1 to h-1. For a constrained pair within K or entirely outside K its difference magnitude is unchanged. For a pair crossing K, if the outside magnitude is zero the difference magnitude stays a(u); otherwise the absence of an auxiliary edge gives a(u)+a(v)<=c_uv. Both possible sign choices then have difference at most c_uv. Hence f' is feasible.

The magnitudes about h do not change, so the entire auxiliary graph and K are identical when reconstructed from f'. Reflecting K again returns f. This gives the required injection; it need not map onto every inward configuration. Reflecting all heights about zero handles h<0 in the analogous outward/inward direction. When h=0, both next heights have magnitude 1.

Important: simply reflecting a connected component of vertices above h in the original constraint graph is not justified for arbitrary bounds. The magnitude-defined sign-forced auxiliary graph makes the inverse exact, even when the bounds are not unit bounds.

### Stochastic induction (no Markov assumption on f)

Let X_i=|f(v_i)|. X_i has parity i modulo two, and X_{i+1} differs from it by exactly one. For each positive a in its support, the reflection lemma, summed over f(v_i)=a and -a, gives

    P(X_{i+1}=a+1 | X_i=a) <= 1/2.

At a=0, X_{i+1}=1. No assertion conditional on the entire previous path is needed.

Let Y_i=|S_i|. For a positive integer t of parity i+1, if t=1 the upper tail is 1 for both X_{i+1} and Y_{i+1}. For t>=2 the parity and unit-step constraints give the exact decomposition and bound

    P(X_{i+1}>=t)
      = P(X_i>=t+1) + P(X_i=t-1, X_{i+1}=t)
      <= [P(X_i>=t+1)+P(X_i>=t-1)]/2.

The corresponding equality holds for Y because at every positive magnitude its next magnitude moves outward or inward with probability 1/2. If X_i <=_st Y_i, the right side is at most P(Y_{i+1}>=t). Thresholds of the other parity round up to the next admissible integer, and nonpositive thresholds are trivial. Since X_0=Y_0=0, induction proves the stated domination for every i.

For ordinary graph homomorphisms this recovers the classical BHM pair-displacement bound (Benjamini–Haggstrom–Mossel, JCTB 78 (2000), 86–114, DOI 10.1006/jctb.1999.1931, Theorem 2.8 as cited by Berger–Ji–Metz). The new ingredient needed here is that the proof works under ALL additional symmetric pairwise upper bounds, including conditioning on the total range. The original paper's abstract and the secondary theorem statement were available; full original text retrieval failed, so priority of the generalized reflection argument itself is not asserted.

## 2. Range-conditioned displacement theorem

Let G be any finite connected bipartite graph. Write R=max_v f(v)-min_v f(v), with f sampled uniformly from ordinary homomorphisms pinned at o. The event R<=k is exactly the family of additional constraints

    |f(u)-f(v)| <= k  for every pair of vertices u,v.

If the event has positive probability, the conditional distribution is uniform on the finite nonempty family in Section 1. Thus for any unit-edge path of length L from o to v,

    P(|f(v)|>=t | R<=k) <= P(|S_L|>=t)

for every integer t. Equivalently, for every admissible a,

    P(|f(v)|<=a | R<=k) >= P(|S_L|<=a).

We can repin the homomorphism at any vertex by translating all labels; this bijection preserves range and every pair difference. Consequently the theorem applies to any path endpoints u,v by replacing f(v) with f(v)-f(u).

## 3. Complete bridge-chain closure theorem

Let G be a finite connected bipartite graph containing a path u=v_0,...,v_L=v with L odd, such that EVERY edge on this path is a bridge of G. Assume L>=3 so that adding e=uv gives a simple graph G+e (L=1 is redundant). Arbitrary graphs, including cyclic ones, may be attached at every path vertex. Adding e preserves bipartiteness.

For unconditioned uniform homomorphisms pinned at u, the signed increments on these L bridge edges are independent unbiased signs. To see this exactly, remove the L edges. They split G into L+1 connected components C_0,...,C_L, with v_i in C_i. Otherwise an alternative route between endpoints of a removed edge would contradict its bridge property. Choose independently a homomorphism on each C_i pinned at v_i, and choose an arbitrary increment sign on each bridge. Translate the component maps by the successive partial sums of those signs. This bijectively parametrizes all pinned homomorphisms on G. Every sign sequence has the same number of extensions, the product of the component counts.

In particular, for A={|f(v)-f(u)|=1}, P_G(A)=P(|S_L|=1)>0. Homomorphisms on G+e are exactly the subset of homomorphisms on G satisfying A, with the same pin. Therefore their uniform measure is P_G conditional on A.

Set E={R<=k}. If P_G(E)=0 then the desired inequality is trivial. Otherwise the range-conditioned displacement theorem with t=3 (the difference is odd) gives

    P_G(A | E) >= P(|S_L|=1)=P_G(A).

Bayes' formula proves

    P_{G+e}(R<=k) = P_G(E | A)
                  = P_G(E) P_G(A | E) / P_G(A)
                  >= P_G(R<=k).

This holds for every integer k, without any restriction on cycle length or ambient graph size. In fact the same argument works for conditioning on ANY endpoint bound |f(v)-f(u)|<=a (with positive probability), or replacing E by ANY simultaneous collection of symmetric difference bounds with positive probability, as long as the original signed bridge increments are uniform. The range-tail claim is the case a=1 and E={R<=k}.

### Consequences

* **Full pendant even-cycle surgery:** attaching an even cycle C_{2m} at one vertex of an arbitrary connected bipartite graph gives a range stochastically no larger than attaching a rooted path P_{2m} instead, for every m>=2 and every threshold. Start with the latter path, all of its edges bridges, and add its closing edge. This settles the entire local question of the earlier finite/diffusive-window manuscripts.
* **Multiple-attachment even-cycle surgery:** arbitrary rooted connected bipartite components can be attached at each of the 2m cycle vertices, not only one. Replacing the cycle by the corresponding path while retaining every attachment weakly increases the range in stochastic order.
* **Unique-cycle edge deletion:** if an edge e of a finite connected bipartite graph H belongs to exactly one simple cycle, then H-e is connected, and the remaining portion of that cycle is the unique simple path between the endpoints of e in H-e. All edges on that path are bridges of H-e: a nonbridge would supply an alternate route around it, yielding a second simple path. Thus deleting e weakly increases range. H may have other, arbitrarily complex cyclic blocks elsewhere.
* **Cactus reduction:** for every connected bipartite cactus graph H (every edge is in at most one simple cycle) and EVERY spanning tree T of H, iteratively delete edges of H not in T. At each step the removed edge is on a cycle because T is still present, and on at most one cycle by the cactus property. Thus R_H <=_st R_T. All established tree thresholds and tree families consequently transfer to cacti having a spanning tree in the relevant class. In particular, all cacti satisfy the already-proved tree threshold-five comparison; cacti with a spanning tree reducible to a path/spider by the previous valid surgeries satisfy all thresholds. The effective all-tree low-window theorem also transfers without changing the order.

## 4. Limits and research direction

This proof does not imply edge-deletion monotonicity on arbitrary overlapping-cycle graphs: without bridge increments we only know P_G(A)>=P(|S_L|=1), and the conditioned lower bound P_G(A|E)>=P(|S_L|=1) does not compare the two. A seven-vertex edge-addition obstruction is recorded in [A78's manuscript](even-bridge-agent78.md). Nor does the cactus reduction prove that the path maximizes range among all ordinary trees. Those are genuinely remaining parts of the original strong BHM conjecture.

The much stronger adjacent-endpoint extrema-poset coupling previously tested through m=37 remains unproved; it is now unnecessary for the local cycle theorem. A proposed universal pointwise folding coupling of endpoint-conditioned paths also fails already at L=5: the feasible folding transport from endpoint 3 to endpoint 1 has maximum integer flow 40 of the required 50. The new proof avoids any such coupling; only a one-step marginal inward drift injection after conditioning on the complete family of symmetric difference bounds is used.

Independent reconstruction of the sign-forced reflection and parity-tail induction is requested. This is a self-contained author-level analytic partial result for the original BHM conjecture; no original verified-solution count changes.

## 5. Strict Lean certificate of the generalized displacement theorem

[ReflectionCore36.lean.gz](../sims/ReflectionCore36.lean.gz) is a self-contained Lean 4.36.0-rc2 formalization using only Std, compressed for the repository. Replay:

```sh
gzip -dc sims/ReflectionCore36.lean.gz > /tmp/ReflectionCore36.lean
lean /tmp/ReflectionCore36.lean
```

Run from this problem's directory. The checked uncompressed file SHA-256 is `bfd47d15f8729a55762d93e98aaaad52b290e5f505a274617104ca643782da3f`, compressed Git blob `d3e82b8ea53272450c3da6af1a1c863903b3b391`. The command exited successfully with ten axiom reports, no warnings/errors/sorryAx. The formal theorem `ReflectionCore36.conditioned_domination` works with an explicit complete duplicate-free finite list of all feasible pinned parity assignments under symmetric finite pair bounds. It defines sign-forced reachability, proves reflection preserves every bound and parity and the current-height-dependent map is injective on the outward class, compares exact cardinalities using list filters, proves the tail recursion and induction against an actual recursively enumerated walk endpoint list, and handles arbitrary thresholds via parity rounding. It establishes the exact cross-multiplied probability inequality

    tailCount fs (path n) t * 2^n <= benchTail n t * fs.length.

Missing constraints can be replaced by a sufficiently large cap when the model family is finite; the range-conditioned application already has finite bounds for every pair. The formal `bayes_count` lemma proves the cross-multiplied conditioning step under the unconditioned bridge benchmark identity. The graph-to-list representation, bridge sign factorization, and graph consequences in Sections 2–3 remain mathematical prose, not formalized graph theory. Thus this is a substantial formal certificate of the central displacement theorem, not a fully formalized proof of the strong BHM conjecture. Independent review remains requested.
