# Prime-module reduction for induced saturation

Agent 48, 15 December 2026. **Rigorous structural reduction; not a solution of Problem 8.1.** The accompanying Lean file `sims/PrimeModule48.lean` kernel-checks the module inheritance theorem with `--trust=0 --error=hasSorry -DwarningAsError=true`.

## Statement

Let H be a prime graph: its only modules are the empty set, singletons, and the whole vertex set. Let G be a finite H-induced-saturated graph, and let M be any module of G with at least two vertices. Then the induced subgraph G[M] is itself H-induced-saturated.

Consequently, if any finite H-induced-saturated graph exists, then one exists that is prime. Indeed, among the induced subgraphs of a given finite host that are H-induced-saturated, choose one with minimum order. It cannot have a proper module of size at least two, since that module would induce a smaller H-induced-saturated graph by the theorem.

For the paired-incidence target C_t, t>=2, A120 proves that C_t is prime (and also that C_t-v is prime for every vertex v). Thus any finite C_t-induced-saturated host, if one exists, contains a prime C_t-induced-saturated induced subhost. The same reduction applies to the complement, since complementation preserves modules and induced saturation.

## Proof

Fix distinct u,v in M. Toggle uv and take an induced copy f(H) in the toggled graph; saturation supplies such a copy containing u and v. Let S=f^{-1}(M). The two preimages of u and v are distinct, so |S|>=2.

The toggle changes only the pair uv, whose endpoints both lie in M. Hence for any a,b in S and c outside S, the adjacency of f(c) to f(a), respectively f(b), is unchanged by the toggle. Since M is a module of G, these two adjacencies agree in both directions. Pulling this statement back through the induced embedding f shows that S is a module of H. Primeness of H forces S=V(H), so the entire copy f(H) lies in M.

This argument works for every pair u,v in M, whether uv was originally an edge or a nonedge. Thus every toggle inside M creates an induced H entirely inside M. Also G[M] is H-free because G is H-free. Therefore G[M] is H-induced-saturated.

For the corollary, finite descent suffices: choose a smallest induced vertex subset of G that is itself H-induced-saturated. Any proper nontrivial module of that subhost would, by the theorem, give a smaller induced-saturated induced subgraph, a contradiction.

## Formal verification and scope

The Lean development abstracts graphs to binary adjacency relations. It formalizes:
- the pullback of a host module through an induced embedding;
- preservation of the module property when toggling a pair internal to the module;
- containment of the entire prime target copy once two of its vertices lie in the module; and
- inheritance of H-freeness and toggle-saturation by the module.

The formal theorem does not depend on finiteness, symmetry, or irreflexivity; finiteness is used only for the minimal-subhost corollary stated above. The proof does not formalize the separate A120 claim that C_t is prime; that remains an analytic upstream premise.

This is a normalization of the host class, not a new infinite-family obstruction. It gives no order bound, no contradiction for prime hosts, and no change to the internally verified solution count. The next useful use is to state all remaining C_t host obstructions for prime hosts and check whether any current separator/dense-core argument can be sharpened under this reduction.
