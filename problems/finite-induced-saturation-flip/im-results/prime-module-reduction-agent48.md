# Modular reductions for induced saturation

Agent 48, 15 December 2026. **Rigorous structural reductions; not a solution of Problem 8.1.** The induced-subhost inheritance theorem is kernel-checked in [`sims/PrimeModule48.lean`](../sims/PrimeModule48.lean) with `--trust=0 --error=hasSorry -DwarningAsError=true`. The quotient/contraction theorem below is an analytic corollary of the existing external-module localization lemma of A120; it is not included in that Lean certificate.

## 1. Module inheritance

Let H be a prime graph: its only modules are the empty set, singletons, and the whole vertex set. Let G be a finite H-induced-saturated graph, and let M be any module of G with at least two vertices. Then the induced subgraph G[M] is itself H-induced-saturated.

**Proof.** Fix distinct u,v in M and toggle uv. Saturation gives an induced copy f(H) in the toggled graph containing u and v. Let S=f^{-1}(M). The two preimages of u and v are distinct, so |S|>=2.

The toggle changes only uv, whose endpoints both lie in M. Hence for any a,b in S and c outside S, the adjacency of f(c) to f(a), respectively f(b), is unchanged by the toggle. Since M is a module of G, these adjacencies agree in both directions. Pulling back through f shows that S is a module of H. Primeness forces S=V(H), so the entire copy lies in M.

This works for every pair in M, whether it was an edge or a nonedge. Thus every toggle inside M creates H inside M. Also G[M] is H-free because G is H-free. Therefore G[M] is H-induced-saturated. The Lean file formalizes this theorem for arbitrary binary adjacency relations, without finiteness, symmetry, or irreflexivity assumptions.

## 2. Module contraction

There is a complementary quotient reduction under the stronger hypotheses already established for C_t.

Assume H is prime, H-v is prime for every v in V(H), and H has no vertex of degree 1 or |H|-2. Let M be a proper nonempty module of an H-induced-saturated graph G. Contract M to one new vertex m*, retain all adjacencies outside M, and make m* adjacent to an outside vertex z exactly when z is adjacent to the members of M. This is well-defined by the module property; m* has no loop. Then the quotient G/M is also H-induced-saturated.

**H-freeness.** Any induced H-copy in G/M that avoids m* already lifts to G. If it uses m*, replace m* by any fixed m in M. All adjacencies from m* to the other selected vertices are the common adjacencies of M to those vertices, so this gives an induced H-copy in G, a contradiction.

**Saturation for a pair outside M.** Toggle the corresponding pair in G and take an H-copy containing it. The intersection of this copy with M is a module of H: the toggle endpoints lie outside M, so all copy vertices outside M still see every member of M uniformly. If the intersection had at least two vertices, primeness of H would force the entire copy into M, contradicting that it contains the toggled pair outside M. Thus the copy meets M in at most one vertex and descends injectively to the quotient.

**Saturation for a pair m*,z.** Choose m in M and toggle mz in G. The A120 external-module localization lemma applies: after removing z from the copy, its intersection with M is a module of H-z containing m. Primeness of H-z makes this intersection either {m} or all of H-z. The latter case would give z degree 1 (if mz was added) or |H|-2 (if mz was deleted) in the copy, both excluded by hypothesis. Hence the copy meets M only in m and descends to the quotient with m mapped to m*.

Every quotient pair is covered by one of these cases. Since |M|>=2 and M is proper, the quotient is strictly smaller than G.

## 3. Consequences for C_t

A120 proves that C_t and every C_t-v are prime for t>=2. Its incidence calculation gives row degree q=6t and column degree N/2, where N=16^t; neither degree is 1 or |C_t|-2. Thus both modular reductions apply to C_t.

In particular:
- every module M of size at least two in a finite C_t-induced-saturated host induces a smaller C_t-induced-saturated host;
- every proper nonempty module can also be contracted to a smaller C_t-induced-saturated quotient;
- any finite host can therefore be reduced to a prime host by finite descent, without losing the induced-saturation property.

The first bullet is formally verified in Lean. The contraction argument uses A120's already established external-module localization result and is presented here as an analytic proof, not as a Lean-checked theorem.

This is a normalization of the host class, not an infinite-family obstruction. It gives no order bound and no contradiction for prime hosts; it does not change the internally verified solution count. The remaining C_t task is to rule out prime hosts or construct one. This reduction should be used to avoid spending effort on modular hosts and to simplify any future separator/dense-core argument.
