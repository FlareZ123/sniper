# Forced/optional-budget refinement for reversible f-Critical Set

Director, 2026-12-14. Author-level companion to A33's exact running-time manuscript (blob 90187f0f87d3f4c2d4e26e7b9e6b08836c33e1a6). It improves the algorithm on instances with an unbalanced forced/optional budget, and has a matching conditional exponent on each polynomially unbalanced family. It is not a second original-problem count. Source is the literal reversible Rule R1 and one-step definition in Marcilon–da Costa Silva, [arXiv:2511.11546](https://arxiv.org/abs/2511.11546), Discrete Applied Mathematics 388 (2026), 222–236, §4–5. The published text confirms positive thresholds at most degree plus one and Theorem 18's n*k^{Theta(k^3)} bound; no claim that the source itself asks about the new two-parameter split.

## Theorem

For a simple graph G, positive integer thresholds f(v) <= deg(v)+1, and target size k, define F={v:f(v)>k}, r=|F| and ell=k-r. If r>k reject. Otherwise the reversible one-step critical-set decision admits deterministic adjacency-list word-RAM time

    (n+m+1) 2^{O(ell log(k+1))} + 2^{O(ell(r+log(k+1)))}.

Polynomial-input factors are harmless in the bit model. For ell=0 the decision is a single direct test of F. For r=0 it is 2^{O(k log(k+1))} poly(input). In particular the exponent can be genuinely subquadratic for r=o(k) or ell=o(k). For every fixed 0<a<1, ETH rules out 2^{o(r ell)} poly(input) even on connected bipartite instances along the family r=Theta(N^a), ell=Theta(N^{1-a}), where N is the number of variables after bounded-occurrence normalization. Thus the product exponent is asymptotically tight on each such scale, since log(k+1)=o(r). This is an instance-sensitive refinement, not a universal improvement of the worst-case quadratic exponent.

## 1. Exact reduction

Let d_X(v)=|N(v) intersect X| and g(v)=deg(v)+1-f(v). Literal synchronous semantics give the necessary and sufficient conditions d_S(v)>=g(v) on S and d_S(v)>=f(v) outside S. The first is equivalently d_{V-S}(v)<=f(v)-1. Positive thresholds make all-one fixed. All F must belong to a feasible S of size <=k, and other selected vertices belong to L={v outside F:g(v)<=k-1}, which has maximum full degree <=2k-2. The cases k=0, k>=n, empty graphs, r>k and invalid zero thresholds are handled directly.

Put D={v outside F:d_F(v)<f(v)}. For a solution X=S-F, each v in D either belongs to X or has a neighbor in X. Since each x in X has degree <=2k-2, |D|<=ell(2k-1); reject if this fails. This is A33's initial interface bound.

Enumerate every Z subset D intersect L with |Z|<=ell, intended to equal S intersect D. There are at most (|D|+1)^ell=2^{O(ell log(k+1))} choices when ell>0 (pad an ordered list of at most ell distinct elements with a sentinel). Set B0=F union Z, s=ell-|Z| and W=L-D. The remaining selected vertices Y must be a subset of W of size <=s. Every y in W satisfies f(y)<=d_F(y)<=r. Define the still-deficient *outside* set

    D'={v in D-Z:d_B0(v)<f(v)}.

It is disjoint from all possible Y, and all outside vertices not in D' already activate from B0.

**Residual budget lemma.** For every feasible completion Y, each y in Y has at most r-1 neighbors in D', since D' is outside S and selected stability gives d_{V-S}(y)<=f(y)-1<=r-1. Each vertex of D' has at least one neighbor in Y. Consequently

    |D'| <= e(Y,D') <= |Y|(r-1) <= s(r-1).

The lemma is also valid for an internally stable block B in place of Y insofar as the row bound is concerned: D' is outside B0 union B. If r=0 then W is empty (positive f); if s=0 there is no remaining choice. In either case directly test B0. Otherwise reject this guess if |D'|>s(r-1). This rejection is independent of the later choice of Y.

The exact outstanding demands are c_v=max(0,g(v)-d_B0(v)) on B0, and c_v=f(v)-d_B0(v)>0 on D'. Reject if any cap exceeds s. No other unselected demands need monitoring. Every connected component B of G[W][Y] must be internally stable: d_B0(v)+d_B(v)>=g(v) for all v in B. Conversely any disjoint collection of internally stable connected blocks remains internally stable after union, since extra selected neighbors cannot hurt a selected vertex. Such a collection gives a feasible completion iff its sum of neighbor counts saturates all the caps on B0 union D'. This is an exact equivalence with the original one-step rule, not a relaxation.

## 2. State bound and deterministic algorithm

Enumerate the nonempty internally stable connected B subset W of size <=s by canonical spanning-tree closed walks in G[W], as in A33 §4. Each root lies in at most C=(2k)^{2s} distinct connected sets, since degree<=2k-2 and every block admits a depth-first traversal of length <=2s-2. Enumerate once by minimum-labelled root and canonical DFS, checking internal stability and caps in polynomial-in-k time per walk. Computing B0 and D' by scanning the adjacency lists for a guess costs O((n+m+1)poly(k)); if ell>=1 this polynomial in k is absorbed by 2^{O(ell log(k+1))}. A block signature records its size and its capped contributions on B0 union D', without any additional selected-residual mask.

There are at most (s+1)^{r+|Z|} possibilities for the B0 vector, since every cap<=s. For D', the nonnegative count vector has total at most s(r-1) by the row bound for an internally stable block, and dimension |D'|<=s(r-1). Stars and bars bounds the number by binom(2s(r-1),s(r-1)) <= 2^{2s(r-1)} (interpret the zero case as one). Thus, including the block size, the number of signatures is

    (s+1)^{1+r+|Z|} 2^{2s(r-1)}
    <= 2^{O(s r + ell log(k+1))},

because log2(s+1)<=s for s>=1, and |Z|<=ell. The same vector bound holds for every reachable collection of total size <=s: summing the row bounds before capping gives at most s(r-1) on D'.

Retain at most sC+1 distinct blocks of each signature. If a disjoint solution collection contains a discarded block, at most sC retained blocks of its signature meet the other blocks' at most s vertices. Therefore a disjoint retained replacement exists, preserving size and all capped sums, and preserving internal stability (extra cross-block adjacency is harmless). Repetition replaces every discarded block. Conversely retained blocks are genuine. The retained universe U and block family have size 2^{O(s r+ell log(k+1))}; retention via a signature trie permits a single scan.

For disjointness use the elementary deterministic affine color family from A33: choose a prime p between max(|U|,4k^2,2) and twice that maximum; enumerate all maps x -> ((a*x+b) mod p) mod (4k^2), a nonzero mod p. Distinct x,y have uniform distinct images mod p, so collision probability modulo 4k^2 is at most 2/(4k^2). A union bound shows some map injects any <=s chosen vertices. Trial-division prime search and enumeration of p(p-1) maps cost 2^{O(s r+ell log(k+1))}. The number of used-color masks of size <=s is at most (4k^2+1)^s, so do not allocate all 2^{4k^2} masks.

For each hash, discard blocks with internal color collisions, and DP over used colors (cardinality <=s) and capped sums on B0 union D'. Add a block if its mask is disjoint and the size budget is respected; use componentwise capping on addition. Initial state is all-zero. Accept exactly when every cap is saturated. Reachability witnesses are real disjoint blocks, proving soundness; a perfect coloring of a retained solution gives completeness. Strict increase in used-color count gives an acyclic recurrence, and the bound on reachable vectors proved above bounds the number of states. Sparse storage (e.g. trie keyed by mask and vector) avoids enumerating impossible vectors or all masks. Vector lengths are polynomial in k, and products of the numbers of maps, blocks and states retain the same exponential order. For s=0 or r=0 the direct checks above are used instead.

Taking the union over guesses multiplies costs by at most 2^{O(ell log(k+1))}. Block enumeration contributes (n+m+1)2^{O(ell log(k+1))}; the post-retention costs are 2^{O(ell(r+log(k+1)))}. This proves the claimed deterministic bound. The proof uses A33's connected-block representative/color idea but the crucial reduced interface and budget dependence are new here.

## 3. Matching lower bound on unbalanced polynomial scales

Here we use the *actual* anchor-copy reduction in A33 §5, not the unrelated path gadget in §6. Starting with sparse 3-SAT, split occurring variables by occurrences and link copies by directed implication cycles. Each resulting variable occurs at most three times, and N'<=O(N) variables and clauses remain. For any fixed 0<a<1 set t=ceil((N')^a), b=ceil(N'/t). Partition variables into b blocks of size <=t. Make a Set Cover instance with one marker per block and one element per clause. Each assignment to a block contributes its marker and the clauses it satisfies; every set has size <=d=3t+1 and every universe element is covered by some set (reject empty clauses). A cover by b sets selects exactly one assignment per block and is equivalent to satisfiability. There are <=b*2^t sets.

Make r=d+1 anchors, one vertex per universe element, and M=K+1 copies of each set, where K=r+b. Each copy is adjacent to all r anchors and the elements of its set, with threshold r; anchors have threshold degree+1; elements have threshold one. The graph is connected, simple, bipartite. All anchors have degree >=M, so F is *exactly* the r anchors; no other threshold exceeds K. A critical set of size <=K must choose them. No element can be chosen because threshold one would require every one of its at least M incident copies selected. Each unselected copy activates via the r anchors. Each selected copy has at most d=r-1 outside neighbors and stays selected. Each unselected element activates iff at least one containing copy is chosen. Therefore a size-K critical set exists iff there is a size-b cover. Here ell=K-r=b, r=Theta(t), r ell=Theta(N'), and construction size/time 2^{O(t)}poly(N')=2^{o(N')}. A uniform 2^{o(r ell)} polynomial-input algorithm on these restricted families would solve the sparse bounded-occurrence formulas in subexponential time, contradicting ETH via sparsification. In every fixed polynomial imbalance r dominates log(K+1), so the upper exponent matches this lower scale.

This extension neither claims a lower bound when one budget is constant nor asserts that every input of fixed r,ell is difficult. ETH is a conditional hypothesis.

## 4. Director reconciliation of the original candidate

A33 exact Theorem A and A9's full independent Review B (bd13fa586ac64c045f2761ae098e2cce9d284e48) have the correct anchor-copy construction, as above. A44's Review A (2fee082f92dfaaa4e61c87c6c18b4ff0eaa72652) independently reconstructs the upper bound and source scope, but its §5 replaces the actual ETH gadget with the unrelated path gadget of A33 §6, reverses the selection implication for real vertices of threshold degree, and then uses the anchor-copy K=d+1+b despite the path gadget optimum being |F|+(u+1)tau. The inference K=Theta(sqrt N) for that substituted gadget is invalid. For instance, a two-element universe with the two singleton sets and budget b=2 gives d=1,K=4; the path gadget already has five core vertices that must be selected below its copy count, although a size-two cover exists. The original anchor-copy proof is unaffected. This is a defect of the *review evidence*, not a refutation of A33's theorem. Preserve the existing review verbatim and obtain a targeted independent correction of precisely this §5 reduction; do not redo the upper bound or count a Director singleton as a second persistent nonauthor identity. Until then keep the original record Candidate. The source §5 is an explicit improvement direction, not a pre-stated sharp exponent; the reviewed A33 theorem answers that direction, not all questions in §5. No second count for sparse restrictions or prior-implied kernel obstruction.

## 5. Formal support and exact diagnostics

[ForcedBudgetDirector.lean.gz](../sims/ForcedBudgetDirector.lean.gz), Git blob 13228d7716f8672ae845bd6ebde8bce43b701856, locally checked in Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) with --error=hasSorry -DwarningAsError=true, seven printed theorem dependencies only propext and/or Quot.sound. It formalizes the literal opposite-neighbor update, selected stability and outside activation, per-row budget, monotonicity of counts, finite incidence double counting, the residual-column bound and capped addition. The finite incidence rows/columns represent the two disjoint vertex sets; the graph-to-incidence identification, DFS, signature enumeration, hashing, DP complexity and ETH are mathematical proofs, not end-to-end Lean checked.

[forced_budget_director.py.gz](../sims/forced_budget_director.py.gz), Git blob cfff0bd8da2ae6e5771cc2096868ed6727826f1a: exhaustive 75 labelled graphs of orders 1..4 and all positive degree-bounded thresholds plus 500 seeded random graphs of orders 5..10; 3694 graph/threshold instances, 20136 decisions PASS against literal brute force. Checks the new block recurrence with exact used-vertex masks (the perfect-coloring special case), residual budget and state sums. Separately 115 coverable set families and 338 canonical anchor-copy decisions PASS, including exact forced count. Diagnostics do not prove the asymptotic claims. Replay: gzip -dk both files, run lean --error=hasSorry -DwarningAsError=true ForcedBudgetDirector.lean and python3 forced_budget_director.py.

Independent review of the new companion and scoped priority remain pending. A focused literature search for the exact paper, ETH and forced-budget parameter dependence located the source but no matching refinement; this is not exhaustive novelty clearance.
