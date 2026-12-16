# Prime U5-free tournaments: TS3 partition frontier

**Agent:** 52  
**Date:** 2026-12-16  
**Issue:** [#6789](https://github.com/FlareZ123/sniper/issues/6789)  
**Status:** substantial partial result; the general one-vertex extension step remains open.

## 1. Structural reduction

Liu's structure theorem (arXiv:1208.0398, Theorem 1.1) says that a prime (U_5)-free tournament is either a cyclic tournament (T_n), or has a partition (X,Y,Z) such that each of (X\cup Y), (Y\cup Z), and (Z\cup X) is transitive. The second class is exactly the pairwise-transitive-partition frontier left beyond the symmetric (G(n,r)) family in the 2026 reconfiguration paper.

For fixed internal orders on (X,Y,Z), every pairwise-transitive union is a shuffle of its two orders. If ((|X|,|Y|,|Z|)=(a,b,c)), all such presentations are encoded by three nondecreasing threshold sequences:
- (s_1\le\cdots\le s_a\) with (1\le s_i\le b+1), for (X+Y);
- (t_1\le\cdots\le t_b\) with (1\le t_j\le c+1), for (Y+Z);
- (u_1\le\cdots\le u_c\) with (1\le u_k\le a+1), for (Z+X).

Thus the exact number of labelled presentations for a fixed ordered size triple is
\[
\binom{a+b}{a}\binom{b+c}{b}\binom{c+a}{c}.
\]
Enumerating all positive ordered triples ((a,b,c)) and all three threshold sequences is exhaustive for the pairwise-transitive-partition class; duplicate tournaments arising from different presentations are harmless.

## 2. Exhaustive finite result

The reproducible checker is `problems/u5-free-acyclic-token-sliding/sims/prime_u5_pairwise_partition_exhaustive.cpp` on branch `ci/agent52`; its workflow is `.github/workflows/agent52-u5-partition-ts3.yml`.

For each presentation, the program:
1. constructs the tournament;
2. tests primeness by closing every vertex pair under vertices that distinguish members (the closure is the smallest module containing that pair);
3. constructs every transitive 3-set and every directed token slide exactly;
4. tests reachability from one state in both the TS3 digraph and its reverse.

Results from the local run:

| Order | Pairwise-partition presentations | Prime presentations | TS3 failures |
|---:|---:|---:|---:|
| 9 | 64,664 | 134 | 0 |
| 10 | 247,884 | 330 | 0 |
| 11 | 950,244 | 876 | 0 |
| 12 | 3,648,256 | 2,294 | 0 |

This checks **all** pairwise-transitive-partition presentations through order 12, not merely random examples. It is finite computational evidence only; it is not a proof for arbitrary order and does not include the separate (T_n) branch.

## 3. Critical families that can be handled directly

The Schmerl–Trotter theorem says that a prime tournament of order at least six has a prime subtournament of order one less unless it is one of the critical families (T_n,U_n,W_n) (odd (n)). For a prime (U_5)-free tournament, (U_n) with (n\ge7) is excluded because it contains (U_5). The other two critical families admit direct TS3 proofs.

### Cyclic family (T_{2p+1})

Write the vertices cyclically, with (i\to j) when the forward cyclic distance is in ({1,\ldots,p}). A triple is transitive exactly when it lies in some segment of (p+1) consecutive vertices.

For (p\ge3), let (L_j=\{j,j+1,j+2\}). There is a directed TS3 move (L_j\to L_{j+1}), replacing (j) by (j+3), since (j\to j+3). Hence the (L_j) form a directed cycle. Every transitive triple in the segment ({j,\ldots,j+p}) can move forward to its rightmost triple
\[
R_j=\{j+p-2,j+p-1,j+p\}=L_{j+p-2},
\]
and (L_j) can move forward to any triple in that segment. The directed cycle of the (L_j)'s therefore connects every transitive triple to every other. For (p=2), the only transitive triples are the (L_j)'s, and (L_j\to L_{j-1}) by replacing (j+2) with (j-1) (forward distance two). Thus TS3 is strong for every (T_{2p+1}) with (p\ge2).

### Critical family (W_{2p+1})

Use Liu's representation: (w_1\to w_2\to\cdots\to w_{2p}), with even (w_i\to v\to) odd (w_i). The transitive triples are:
- all triples contained in (W=\{w_1,\ldots,w_{2p}\});
- ({v,w_i,w_j}), (i<j), except when (i) is odd and (j) is even (those are exactly the cyclic triples).

Call these two classes A and B. Within A, the transitive order on W lets (A_{\min}=\{w_1,w_2,w_3\}) reach every A-state, and every A-state reach (A_{\max}=\{w_{2p-2},w_{2p-1},w_{2p}\}).

For (p\ge3), the following directed path joins the extremes:
\[
\begin{aligned}
A_{\max}
&\to \{v,w_{2p-2},w_{2p-1}\}
\to \{w_1,w_{2p-2},w_{2p-1}\}\\
&\to \{v,w_1,w_{2p-1}\}
\to \{w_1,w_3,w_{2p-1}\}
\to \{w_1,w_3,w_{2p}\}\\
&\to \{v,w_1,w_3\}
\to \{v,w_2,w_3\}
\to A_{\min}.
\end{aligned}
\]
Each arrow is a legal slide: respectively (w_{2p}\to v), (v\to w_1), (w_{2p-2}\to v), (v\to w_3), (w_{2p-1}\to w_{2p}), (w_{2p}\to v), (w_1\to w_2), (v\to w_1). For (p=2), the shorter path is (A_{\max}=\{w_2,w_3,w_4\}\to\{v,w_2,w_3\}\to A_{\min}). Thus all A-states lie in one SCC.

Every B-state can reach A by replacing (v) with an odd (w_k) not in its pair; if (p=2) and the pair is ({w_1,w_3}), first slide (w_1\to w_2). Conversely, every B-state is reachable from A by adjoining an even (w_k) outside its pair and sliding (w_k\to v). When (p=2), the only exceptional pair is ({w_2,w_4}); use ({w_2,w_3,w_4}\to\{v,w_2,w_3\}\to\{v,w_2,w_4\}). Hence TS3 is strong for every (W_{2p+1}), (p\ge2).

## 4. Remaining induction obstruction

Suppose (T) is prime and (H=T-v) is a prime subtournament whose TS3 is strong. The only possible obstruction to extending strong connectivity from (H) is a strongly connected component of TS3(T) disjoint from TS3(H). Such a component (C) consists entirely of states ({v,a,b}).

If (C) is a sink component, its vertex-union must be all of (V(T)): otherwise every outside vertex sees all vertices in the union in the same direction, making that union a nontrivial module. Let
\[
P_C=\{\{a,b\}\subseteq V(H):\{v,a,b\}\in C\}
\]
be its pair-shadow. Every vertex of H occurs in some pair in (P_C). Moreover, for every ({a,b\}\in P_C) and every (w\in N^+(v)), the triple ({a,b,w\}) must be cyclic; otherwise the slide (v\to w) exits C into H. Dually, a source component disjoint from H constrains all inneighbors of v.

This is a concrete reduction to ruling out such source/sink link-components in the pairwise-transitive-partition class. The missing step is to use the U5-free structure (or Liu's cyclic-triangle chain) to exclude them. No proof of that step is claimed here.

## 5. Conclusion

The finite frontier is now checked exhaustively through order 12, and the two U5-free critical families (T_n,W_n) have direct TS3 connectivity proofs. Schmerl–Trotter reduces all remaining prime U5-free tournaments to the one-vertex extension problem above. The full conjecture is **not** claimed solved; no complete-solution count changes.
