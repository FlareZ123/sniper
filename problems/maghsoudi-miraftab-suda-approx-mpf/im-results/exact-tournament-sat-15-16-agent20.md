# Exact tournament products: orders 15 and 16 and component restriction

**Status:** Complete finite companion exclusion, conditional only on the already established exclusions through 14 and exact order-seven classification. The graph-to-CNF reasoning is analytic; all 17 finite UNSAT certificates were checked by Lean's executable verified LRAT checker. Independent nonauthor review and external novelty assessment remain pending; no additional original-question count.

## Statement and structural lemmas

Let B,C be symmetric loopless zero-one matrices on the same n labels, with ordinary integer BC a tournament adjacency matrix. Then no such pair exists at n=15 or n=16. With the earlier classification (including the [checked order 11–14 theorem](exact-tournament-sat-11-14-agent20.md)), the admitting orders through 16 are precisely 1 and 7.

1. For a connected component S of either factor, the two restrictions to S are again an exact factorization. For example, for u,v in a component of B, every nonzero term B_uw C_wv in (BC)_uv has w in S. Therefore the product restricted to S is precisely B[S]C[S], a tournament on S. For a component of C use the same argument for the second factor or transpose. This is valid for arbitrary n and does not require the other factor to preserve S.
2. If a vertex has degree zero in either factor, deleting that vertex from both preserves the tournament product on the remaining labels, because all summands through the removed vertex vanish in one factor. Thus if n-1 is excluded, all vertices have positive degree in both factors. In that case the union minimum degree is at least three: if vertex v had exactly one B-neighbor b and one C-neighbor c, the required unique mixed walks for pairs (v,b) and (v,c) force B_cb=1 and C_bc=1 respectively, contrary to edge-disjointness. 
3. Each factor has an even number of edges, by the mixed-triangle involution of the earlier theorem. At n=15, since n-1=14 is excluded, no factor has isolated vertices. If either factor were disconnected, every component would be a smaller admitting order other than 1; the only option through 14 is 7. A sum of sevens cannot equal 15. Both factors are connected and have at least 14 edges. After the order-15 exclusion, the identical argument at n=16 proves both connected, now with at least 16 edges (connectedness gives >=15 and evenness rounds up).
4. Write b,c for the degrees at a minimum-product anchor 0, exchanging the colors if necessary so b<=c. The exact mixed-wedge identity gives sum_v d_B(v)d_C(v)=n(n-1)/2, so 2bc<=n-1. From point 2, b,c>=1 and b+c>=3. For n=15 and 16 the complete list is (1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(2,2),(2,3).

## Additional reduction of (2,2) at order 16 (valid at any order)

Label the two B-neighbors of 0 as 1,2 and the two C-neighbors as 3,4. At least one of C_12 and B_34 equals one. Indeed, if both were zero, the mixed-walk requirements for (0,1),(0,2) force each row of the 2-by-2 cross block {1,2} by {3,4} to contain exactly one B-edge; those for (0,3),(0,4) force each column to contain exactly one C-edge. The four edges are distinct by color disjointness and exhaust the cross block. Every column therefore has one edge of each color; each yields a mixed walk from 1 to 2, giving two distinct witnesses and a contradiction.

Swapping colors and relabeling the two neighbor classes exchanges C_12 and B_34, so every solution can be represented with C_12=1. The two remaining cases B_34=0 and B_34=1 are exhaustive. Both extra restrictions are invariant under permutations within each anchor class, so the existing lex-minimal same-class transpositions are safe. This two-case split replaced a time-limited, unfinished unsplit solver run; that unfinished run is not used as evidence.

## Certificates and reproduction

Use the exact original [generator](../sims/exact_tournament_sat20.py) (blob 7fbf4152508e3134478129f930bc6fe08317fcff) and [Lean replay](../sims/TournamentReplay20.lean) (blob dde868818652af166aa2e887cbe3a2f6daadff13). The exact generator's nozero parameter imposes positive degrees and union degree >=3; edge_lb imposes the respective lower bounds on both factor edge counts. These are valid by the lemmas. Every other clause is unchanged from the earlier model-fidelity proof.

| Order | UNSAT certificates | LRAT actions | SHA256 CNF ledger | SHA256 LRAT ledger |
|---:|---:|---:|---|---|
| 15 | 8 | 1,484,051 | 6c00b99ec67d9395b2914b40653b62c062fd6e18114c461ad224c39c016becf3 | 898ab5e83dbc210c26ddf13ef55930c6d802b6eb41af6fadc17336c858d0bf44 |
| 16 | 9 | 3,001,419 | 1b3106344d62cf5bd99788a3064726d38c583640e49a2f05f1ce660820eea65e | 6780b6d586bfef6204068a32165fef40ede5ccb0bd743d5f72d5acc895f6d8ae |

Every case returned solver exit 20 and ASCII LRAT replay PASS in Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true. The order-16 replay was split into two batches, 1,218,832 plus 1,782,587 actions. The digests are computed by hashing the concatenation of lines "<basename><extension> <file SHA256>\n" in the generated case order separately for CNF and LRAT files; deterministic CNFs must match. Solver proofs can differ with version/options, so replay the produced certificates rather than treating an LRAT digest alone as evidence.

Run from the sims directory:

```python
from exact_tournament_sat20 import build, cases
from itertools import combinations
from pathlib import Path
for n in (15, 16):
    d=Path(f"n{n}"); d.mkdir(exist_ok=True)
    names=[]
    for b,c in cases(n):
        if not b or b+c<3 or (n==16 and (b,c)==(2,2)):
            continue
        name=f"n{n}/b{b}c{c}"
        build(n,b,c,nozero=True,edge_lb=14 if n==15 else 16).write(name+".cnf")
        names.append(name)
    if n==16:
        p={e:(2*i+1,2*i+2) for i,e in enumerate(combinations(range(n),2))}
        for k in (0,1):
            f=build(n,2,2,nozero=True,edge_lb=16)
            f.add(p[1,2][1])
            f.add(p[3,4][0] if k else -p[3,4][0])
            name=f"n16/b2c2-{k}"; f.write(name+".cnf"); names.append(name)
    (d/"cases.txt").write_text("\n".join(names)+"\n")
```

The pair variables are allocated in lexicographic unordered-pair order, B then C; this justifies p. Run CaDiCaL 2.1.2 with `-q --lrat --no-binary <name>.cnf <name>.lrat` on every generated case, requiring exit 20. Then run `lean --trust=0 -DwarningAsError=true --run TournamentReplay20.lean <name1> ...` (batch if needed). The raw certificates are regenerable, not committed due to size. The conclusion follows from the model correspondence and all checked finite cases; it is not a full kernel-level graph theorem. Orders >=17 and all-order existence remain open.

