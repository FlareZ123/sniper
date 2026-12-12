# Exact pathwidth of the known order-24 and order-26 cubic examples

## Result

The four order-24 and 23 order-26 graph6 records in the Markström lists are connected cubic graphs with no 4-cycle or 8-cycle. Every one of the 27 contains a 16-cycle and avoids 4- and 8-cycles, so its shortest dyadic cycle is exactly 16.

Their exact pathwidths are:

| Order | Pathwidths by graph6 record order | Distribution |
|---:|---|---|
| 24 | 5, 5, 6, 6 | two width 5; two width 6 |
| 26 | 5, 5, 6, 6, 5, 5, 6, 5, 6, 5, 5, 6, 6, 6, 6, 6, 6, 5, 6, 6, 6, 6, 6 | eight width 5; fifteen width 6 |

Consequently, all 27 known small cubic graphs avoiding (C_4) and (C_8) have pathwidth at least five. None tests the proposed pathwidth-four case.

## Exact method

For a vertex subset (S\subseteq V(G)), define its processed boundary by
[
\partial(S)=\{v\in S: N(v)\cap(V(G)\setminus S)\ne\varnothing\}.
]
The vertex-separation characterization gives
[
\operatorname{pw}(G)=\min_{(v_1,\ldots,v_n)}
\max_i |\partial(\{v_1,\ldots,v_i\})|.
]

For each integer (k), breadth-first search starts at the empty set and adds one vertex only when the new prefix has boundary size at most (k). The full set is reachable exactly when an ordering of width at most (k) exists. Thus:
- a successful search at (k), together with its predecessor chain, gives an explicit ordering of width at most (k);
- an exhaustive search that cannot reach the full set at (k-1) proves pathwidth at least (k).

The verifier uses an incremental boundary update: adding (v) can only change boundary membership for (v) and its already-processed neighbors. It also independently checks connectedness, 3-regularity, absence of (C_4,C_8), and existence of (C_{16}).

Run from the problem directory with:

```bash
python3 sims/verify_pathwidth_census.py
```

This is a finite exact computation, not a proof of the pathwidth-four conjecture.
