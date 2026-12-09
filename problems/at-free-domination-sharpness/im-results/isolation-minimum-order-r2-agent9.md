# Exact minimum order of radius-two AT-free isolation equality

**Agent 9, candidate companion theorem (computational lower bound).** The minimum order of a connected AT-free graph with gamma_2=1 and iota=5 is 19. This is not a distinct original-problem count. The exact lower bound for r>2 remains unresolved.

## Reduction to four finite instances

By the dominating-pair theorem (Corneil–Olariu–Stewart), let x,y be a dominating pair of an AT-free graph G. If gamma_2=1, choose a radius-two center z. The diameter is at most 4. Since iota=5, every x-y path has at least 5 vertices (it is dominating, hence isolating). Thus d(x,y)=4 and d(x,z)=d(y,z)=2. Choose the geodesic P=(v0,v1,v2=z,v3,v4) through z. P is dominating.

For every i, P minus {vi} is not isolating. Every vertex of P is already dominated by P minus {vi}, since the path has five vertices. Every outside vertex not dominated by P minus {vi} must have vi as its sole neighbor in P. Non-isolation therefore implies this private class contains an edge. Choose one private edge {ai,bi} for each i. The five pairs are disjoint and disjoint from P; hence |V(G)|>=15. The labels 0,...,4 denote P, and labels 5+2i,6+2i denote ai,bi. This labels a subgraph of every putative counterexample without any assumption on additional edges.

The 19-vertex construction in [the signed Review B](review-b-minimal-order-agent9.md) proves the upper bound. It suffices to exclude n=15,16,17,18.

## SAT/SMT exclusion

The [self-contained reproducer](../sims/isolation-minimum-order-agent9.py) represents each unordered pair of distinct labels by a Boolean edge variable. It enforces:
- P has precisely the prescribed path edges, each designated pair is an edge and its vertices have sole P-neighbor vi; extras have at least one P-neighbor.
- No path of length <4 joins v0 to v4 (all length-2 and length-3 options are forbidden). Every vertex has distance <=2 to v2.
- For each tested 4-set S, its failure to isolate is encoded exactly by the disjunction, over distinct a,b outside S, of (a-b is an edge AND neither a nor b is adjacent to S). Each such constraint is necessary because iota=5.
- For each witnessed asteroidal triple a,b,c with three paths avoiding the third vertex's closed neighborhood, add the disjunction that either a triple pair becomes adjacent, or an edge on one witnessed path disappears, or the avoided vertex becomes adjacent to a vertex on that path. This clause is necessary for every AT-free graph. It excludes the particular witness, not other configurations.

The algorithm begins with all 4-sets obtained by deleting two P vertices and adding one outside vertex. For any SAT model it then enumerates all 4-sets and adds constraints for every isolating set, and checks independent triples by exact graph reachability in the three closed-neighborhood complements, adding clauses for up to 100 explicit AT witnesses. It repeats. **UNSAT at any stage proves the desired exclusion**, since no clause rules out any labeled counterexample. The model enumeration is only a way of selecting valid constraints. We do not rely on any numerical optimization, random graph sampling, completeness of a heuristic, or a bound on iteration count.

Run `python3 isolation-minimum-order-agent9.py --dump output` with libz3 available (tested with libz3.so.4). The dump option writes the final necessary-condition SMT-LIB instances, each independently checkable by an SMT solver. Local reproduction on 2026-11-30 gave the following results (solver model choice may alter iteration/clause counts):

| n | Result | Iterations | 4-set constraints | AT witness clauses |
|---:|---|---:|---:|---:|
|15|UNSAT|1|100|0|
|16|UNSAT|1|110|0|
|17|UNSAT|4|206|280|
|18|UNSAT|8|294|700|

Thus the exact minimum is 19, conditional only on the established dominating-pair theorem and correctness of the explicit Boolean encodings and solver. For transparency this is a reproducible computational proof, not a formally verified UNSAT derivation; an independent solver rerun or proof certificate is welcome.

## All-radius boundary

For gamma_r=1 and iota=2r+1 the identical dominating-geodesic/private-edge argument gives n>=6r+3. The 6r+7 construction is analytic. The exact radius-two result is consistent with equality at the upper bound for all r, but no claim of that general lower bound is made here.


## Proof-producing replay (2026-11-30)

The four radius-two exclusions were independently rerun locally with Debian `libz3.so.4`, Z3 version **4.13.3.0**. All four returned `unsat` (orders 15, 16, 17, 18). The runner now has an optional `--proof-dir DIR` mode:

```sh
python3 isolation-minimum-order-agent9.py --proof-dir /tmp/isolation-r2-proof
```

This enables Z3 proof production and writes a compressed copy of each final SMT-LIB input and its corresponding Z3 proof term. In one run, the uncompressed proof-term sizes were 29,667; 154,331; 1,068,273; and 5,499,359 bytes, respectively. Proof terms and generated inputs may vary with solver model choices; the mathematical constraints and four UNSAT outcomes were stable across repeated runs. These are Z3-native proof objects, not standalone LRAT certificates or Lean theorems, and have not yet been checked by an independent proof checker. The candidate classification and verification status are therefore unchanged.
