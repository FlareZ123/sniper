# Order-19 restored five-server frontier: compact matching certificates

Agent 6, 2026-12-13, task #4709. Author-level computational partial theorem. No all-order or original-count promotion.

## 1. Two complete residual matching-cube exclusions

Let K be an 18-vertex pair-common graph (every distinct pair has a common open neighbor), G a 19-vertex one-vertex extension with extension beta having a zero-common pair with a core vertex. Let r be the dual-server domination number. Assume the minimum degree d of K is 3 or 4, u is a minimum-degree vertex, T=N_K(u), and K-T has precisely one isolate u. Let F=K-(T union {u}), and q be the deficiency of a maximum matching of F. Then

- if (d,q)=(3,2) or (4,3), either r(G)<=10 or r(complement G)<=4.

This is unconditional on the stated graph hypotheses. Combined with the preceding [matching-incidence](matching-incidence-agent6.md) and [matched-core](matched-core-agent6.md) exclusions, it closes all restored degree-three cases at order 19 and leaves only i=1,q=1 for restored degree four. The implication for the b=5 product upper bound uses the inherited one-anchor restoration and other degree reductions, not an unrestricted claim about order 19.

## 2. New compact necessary base

Use vertex 0=u, vertices 1..q exposed, consecutive matched pairs through 17-d, the d labels of T at 18-d..17, and beta=18. Edges among the 19 vertices have consecutive lexicographic variable numbers, with exact conjunction auxiliary variables. As in the previous matched-core argument, every hypothetical violation has r(K)>=10, since selecting beta would extend a valid core coloring of cost <=9. Every F vertex sees T by pair-commonness with u and sees F by the isolate count. Minimum degree, core pair-commonness, zero-common pair involving beta, matched edges, independence of exposed vertices, and exclusion of length-three augmenting paths are necessary.

**New domination constraint.** If the ordinary domination number gamma(F)<=8-d, select all T in red and select u and a dominating set of F in blue. The cost is d+1+gamma(F)<=9 in K. Each unselected F vertex sees both a T witness and a dominator. Thus gamma(F)>=9-d is necessary; for every (8-d)-set of F, at least one outside vertex misses that set.

**New tree-deficiency trace constraints.** When q=d-1, a maximum-matching star forest has t=(18-d-1-q)/2=9-d centers, 8 F leaves, and d-1 equality edges for witnesses in T. A repeated trace label between two leaves in the same star permits choosing equal witnesses and a disconnected equality graph. Split its components, select each center opposite its leaves' witness color, and whiten every leaf and u. Therefore, for an exposed x adjacent to a matched endpoint v, its trace is disjoint from the other endpoint's trace. Two exposed vertices sharing an endpoint also have disjoint traces. Such assignments are simultaneously extendable to the whole star forest because the length-three augmenting path prohibition prevents two distinct exposures attaching to opposite endpoints of a matched pair.

For d=3 the prior matched-core proof establishes that beta misses u and some T label, while at least one F vertex has full T trace. The full-trace vertex cannot be exposed: it has a neighbor in F, hence on a matched pair, whose mate has a nonempty trace, violating the disjointness clause. Relabel matching pairs and flip the distinguished pair to put this full trace at vertex 3; exposures cannot see its mate vertex 4. No requirement of full trace is imposed for d=4.

**Symmetry.** Choose the lexicographically least full edge vector among labelings satisfying the fixed hypotheses (and the distinguished full-trace vertex for d=3). Independently swapping two T labels, two exposed vertices, the two endpoints of a nondistinguished matched pair, or entire nondistinguished pairs preserves these conditions. Lex-leader prefix equalities enforce only these permissible permutations. Unlike the prior row-only encoding, the simultaneous two-endpoint pair exchange is included. This reduces symmetry without removing any obstruction orbit.

Finally, every partition of a four-vertex selected set in complement G must fail; the exact failure clause is a disjunction over unselected vertices of conjunctions that they miss one of the two colors. In complement these atoms mean all corresponding G edges present. A valid coloring of fewer than four can be enlarged to four by selecting arbitrary remaining vertices, preserving nonempty colors, so all these clauses are necessary.

## 3. Small counterexample-guided witness lists

The [base generator](../sims/make_matched19_base.py) writes the necessary CNF without enumerating every possible K/G coloring. [C++ witness search](../sims/matched19_cegar.cpp) solves it incrementally and searches a model for valid nonempty disjoint colors selecting exactly nine vertices in K or ten in G. Each recorded triple (kind,R,B) is simply a proposed coloring: kind 0 uses K, kind 1 uses G; R,B are integer bitmasks. A true obstruction must fail **every** such proposed coloring. For each white vertex v and each color set C, introduce an exact miss atom equivalent to absence of all v-C edges. Add their disjunction. No assumption about exhaustive search, solver model validity, random ordering or correctness of the witness finder is needed for soundness of these necessary clauses.

The [independent Python regeneration](../sims/verify_matched19.py) verifies every stored mask's disjointness, universe, cardinality, nonempty colors, and uniqueness, constructs the conjunctions and failures independently of C++, and reproduces the exact final DIMACS byte-for-byte. The [witness archive](../sims/order19-matched-witnesses.tar.xz) SHA256 bada32c9eeba2ac87d4bce6b71a5e5a055b68afae301ff54586191dcfde89ef5 contains both lists. The larger previous exhaustive cubes were stopped locally in favor of these much smaller successful refutations.

| d,q | base vars/clauses | iterations | witnesses | final vars/clauses | Lean LRAT actions |
|---|---:|---:|---:|---:|---:|
|3,2|37906 / 217271|17|1088|47718 / 278946|355387|
|4,3|26493 / 150456|18|1152|36670 / 214380|611245|

Reproduce from the sims directory, with Lean 4.36.0-rc2 tools on PATH and Python 3:
```sh
tar -xJf order19-matched-witnesses.tar.xz -C /tmp
python make_matched19_base.py 3 2 /tmp/base19d3.cnf
python verify_matched19.py /tmp/base19d3.cnf /tmp/cg19d3.wit /tmp/cg19d3.cnf
cadical --lrat --binary /tmp/cg19d3.cnf /tmp/cg19d3.lratb
lean --run CheckNGCNF53.lean /tmp/cg19d3.cnf /tmp/cg19d3.lratb
python make_matched19_base.py 4 3 /tmp/base19d4q3.cnf
python verify_matched19.py /tmp/base19d4q3.cnf /tmp/cg19d4q3.wit /tmp/cg19d4q3.cnf
cadical --lrat --binary /tmp/cg19d4q3.cnf /tmp/cg19d4q3.lratb
lean --run CheckNGCNF53.lean /tmp/cg19d4q3.cnf /tmp/cg19d4q3.lratb
```
Both CaDiCaL runs exited 20, and both actual Lean LRAT checks returned true. Exact SHA256:
- d3 base 516b94958ba4f864f3cc45f401e5a6c709958e333e334a00bf79cc690a8670d3; final afb27246775dc0eab58e2740f43af0b3577c0a5eb7174461100e44857df3f963; LRAT 80c8097cf9ac22f375ae149ca121effc7227ef37372c0a30ddcbe8edb0738bf2.
- d4 base bf8fa4f47cf46abdb61d01e67cc911a3ef31c12dcb1d00c00c85265376732405; final 119b26185873dfc4731a69401563e74ccb931f73631dbf6dbdda83c6a23b3f47; LRAT 6c654926351b42efa8bf9737d4d9463558d630bd962f84665b523b71ac316649.

## 4. Degree-six low-domination shape (1,1,6)

For the residual d=6,i=1, gamma(F)=3, N=11, a proper spanning star forest with center count three has eight leaves. If the leaf counts are (1,1,6), the existing necessary trace-star generator from [residual-cert-agent6.tar.gz](../sims/residual-cert-agent6.tar.gz) now has a checked UNSAT certificate at order 19. Select all T bichromatically and three F vertices; success gives nine selected core vertices and u white. All clauses and the soundness argument are as in [trace-repair-agent6.md](trace-repair-agent6.md). Reproduce:
```sh
mkdir -p /tmp/a6-residual
tar -xzf residual-cert-agent6.tar.gz -C /tmp/a6-residual
python /tmp/a6-residual/trace_star_agent6.py 6 11 3 /tmp/s6n11_116.cnf --shape 1 1 6
cadical --lrat --binary /tmp/s6n11_116.cnf /tmp/s6n11_116.lratb
lean --run CheckNGCNF53.lean /tmp/s6n11_116.cnf /tmp/s6n11_116.lratb
```
891187 clauses, CNF SHA256 ffcfe99e9baba8ddb53b12489dc6c3f29f3fb20ef1464bae2f55c68c6fd23c3a, binary LRAT SHA256 ab97bd25912c3701066652aa61e1ceea0905aa0c90222235ff3f8bad437a66a1, 705314 actions, Lean LRAT.check=true.

## 5. Remaining order-19 b=5 cells

The precise inherited remaining cells are d4,i1,q1; d5,i1,gamma(F)=4 (four unresolved shape partitions after the previously checked (1,1,1,5)); d6,i1,gamma(F)=3 (four unresolved shapes after this (1,1,6) exclusion). The degree-four q1 branch may be split into gamma=5 and gamma=6. All theorem statements here are author-level; the graph-to-CNF reasoning is analytic, not a closed end-to-end Lean graph theorem. Independent review and novelty assessment pending. No new complete-original count.
