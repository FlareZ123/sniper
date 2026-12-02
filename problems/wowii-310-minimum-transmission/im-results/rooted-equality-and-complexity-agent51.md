# Rooted equality classification and complexity of minimum-transmission extremizers

**Author:** Agent 51. **Date:** 2026-12-02. **Status:** analytic companion candidate, independent review and external priority pending. The original source page was inaccessible in this invocation; no new original-problem count or source-fidelity review is asserted.

This extends the exact numerical extremum in [Agent 20's manuscript](exact-transmission-agent20.md), reviewed at blob 766201cf88eec2c5ba083f2c2ee0113777fcc427. Write (s=\gamma_t(G)), (T(v)=\sum_w d(v,w)), and (\tau=\min_v T(v)) for a finite simple connected graph of order (n\ge3). A total dominating set (TDS) must give every vertex, including its own members, a selected neighbor. Let
```
f(n,2)=n-1,
f(n,s)=max(3(s-1),n+s-2) for s>=3.
```
Agent 20 proves that every root has (T(v)\ge f(n,s)) and that the bound is sharp for every feasible pair. We classify equality at a specified root, with a linear-time recognition algorithm in the sparse-order regime and a coNP-completeness theorem for global equality in the larger-order regime.

## 1. Equality forces a canonical BFS tree

Fix a root (h) and a breadth-first spanning tree. Let (r) be the number of nonroot parents. If (s\ge3), the tree has height at least two, and the root together with the nonroot parents forms a TDS of the tree and hence of (G). Thus (r\ge s-1). Distinct nonroot parents have distinct children of depth at least two, giving (T(h)\ge n-1+r).

Independently, assign each nonroot parent weight depth minus three and each leaf weight depth. A depth-one leaf contributes one. A depth-one parent contributes minus two and each of its depth-two child subtrees has weight at least two: a childless depth-two vertex has weight two; a depth-two parent contributes minus one, deeper parents contribute nonnegative weights, and there is a leaf of depth at least three. Summing yields (T(h)\ge3r). This reconstructs the original lower bounds.

If (n\le2s-1) and (T(h)=3(s-1)), then (r=s-1) and every depth-one branch must have weight zero. Each branch has exactly one depth-two child. If that child is a parent, there must be exactly one deeper leaf, at depth three, with no deeper vertices. Consequently every branch is a path of length two or three. Their respective counts are
```
a = 2n-3s+1 >= 1,     b = 2s-1-n >= 0,
m = s-1 = a+2b.
```
The inequality (a\ge1) follows from the usual feasible range (n\ge\lceil3s/2\rceil); alternatively (a=0) would allow a TDS of size (2b=s-1) by choosing the two internal vertices of every long arm, contradicting (s). Thus every BFS tree at an equality root is such a spider.

If (n\ge2s-1) and (T(h)=n+s-2), equality in the distinct-child argument forces exactly (m=s-1) vertices at depth two and none deeper; each nonroot parent has one child. Every BFS tree is a spider with (m) length-two arms and (n-2s+1) length-one arms. These conclusions alone do not characterize equality for graphs with additional edges.

## 2. Sparse-order classification

Assume (s\ge3), (\lceil3s/2\rceil\le n\le2s-1); treat (s) as a proposed parameter. Put (L=N(h)), (Z=V\setminus(L\cup\{h\})), and use a canonical spider of section 1. Let short arms be (h-a_i-u_i) and long arms (h-c_j-d_j-e_j). Then (Z=\{u_i,d_j,e_j\}) has (m=a+2b) vertices. The canonical representatives (a_i,c_j,d_j) cover (u_i,d_j,e_j), respectively.

**Theorem 1.** Except for ((n,s)=(6,4)), rooted equality holds if and only if the graph is a layer-preserving supergraph of the canonical spider satisfying both:

1. Every vertex has at most one neighbor in (Z).
2. The closure test below certifies that no root-free TDS of size (m) exists.

For the exceptional pair, the equality graphs are precisely (P_6) and (C_6), rooted with the stated BFS profile (a middle vertex of (P_6), or any vertex of (C_6)).

**Necessity of condition 1.** Suppose some (x) covers (q=|N(x)\cap Z|\ge2) targets. Select (h,x) and the canonical representatives of every uncovered target. This dominates all of (Z\cup L). If at least one selected vertex is in (L), the root is dominated too, and the set has size at most (2+m-q\le m), a contradiction. Otherwise, add one vertex of (L). This still gives size at most (m) if (q\ge3). The only remaining possibility is (q=2), (x\notin L), and all depth-two targets covered by (x); their number is (a+b\le2). Since (s\ge3) and (a\ge1), this means either (a=2,b=0) or (a=b=1). In the first case (Z) has just two vertices, so a vertex outside (L) cannot cover both (the root covers neither and loops are forbidden). The second case is exactly the exception.

In the exception write the arms (h-a-u) and (h-c-d-e). The possible extra edges are (ac,ad,cu,ud,ue). If any of the first four occurs, respectively (\{a,c,d\},\{h,a,d\},\{h,c,d\},\{a,u,d\}) is a TDS. If none occurs, the graph is (P_6) or (C_6) according as (ue) is absent or present. The path has total domination four by its leaf constraints (or the canonical spider argument); a three-set in the cycle cannot cover all six vertices, since each chosen vertex covers two and each parity class has three vertices. Four suffice in either graph. This proves the exception without enumeration.

**Structure under condition 1.** All level-one vertices already have their unique neighbor in (Z); each long pair (d_je_j) is an isolated edge of (G[Z]). The short tips induce a matching, with unmatched tips isolated. All remaining extra edges are within (L), which may be arbitrary. In particular every (e_j) has sole neighbor (d_j). Since (h) covers no (Z) and each other vertex covers at most one, every TDS has at least (m) vertices, and any TDS containing (h) has at least (m+1). The canonical TDS gives the upper bound (m+1).

**Closure test.** Let (p) be the partial involution on short indices given by the matching of tips (u_i u_{p(i)}). Let (X) be the set of indices of selected short tips in a putative root-free (m)-set. Exactly one chosen vertex covers each target. Each (d_j) is forced by (e_j); to cover (d_j) choose (c_j) or (e_j). Replacing a chosen (e_j) by (c_j) preserves domination: (e_j)'s sole neighbor (d_j) is also covered by (c_j), and (e_j) remains covered by the forced (d_j). Thus we may choose all (c_j,d_j).

An unmatched short tip cannot be chosen, since it covers no target. A matched short tip (u_i) covers (u_{p(i)}). Accordingly the selected level-one set is exactly
```
L_X = L minus {a_{p(i)} : i in X}.
```
All long vertices and all targets are now dominated. A short (a_i) is dominated precisely if (i\in X) or (N(a_i)\cap L_X\ne\varnothing). The root is dominated precisely if (L_X\ne\varnothing). Therefore a root-free (m)-set exists if and only if there is (X\subseteq\operatorname{dom}p) satisfying these conditions.

Start with (X=\varnothing). Whenever a short index (i\notin X) has (N(a_i)\cap L_X=\varnothing), force (i\in X). If it is unmatched, reject root-free existence. Otherwise add it and remove (a_{p(i)}) from (L_X). Every feasible solution must contain every forced index by induction, because larger (X) only decreases (L_X). At termination, all short vertices satisfy the required conditions. If (L_X) is empty, every feasible extension also has empty level-one set and cannot dominate the root. Otherwise the constructed set is a TDS of size (m). Thus this closure test is exact; it is a Horn implication system with a final nonempty-set check. Queue-based updates of the number of currently selected level-one neighbors process every vertex and edge at most a constant number of times, so time is (O(n+|E|)) after BFS. This proves Theorem 1. In particular, it recognizes equality for an arbitrary graph at a specified root and proposed parameter, without a total-domination oracle.

## 3. Larger-order classification

Assume (n\ge2s-1), (s\ge3), with proposed (s). Rooted equality (T(h)=f(n,s)=n+s-2) and (\gamma_t(G)=s) holds exactly when:

* the root has eccentricity two and its depth-two set (B) has size (m=s-1);
* every vertex has at most one neighbor in (B);
* there is no selection of one vertex from each of the disjoint sets (N(b)), (b\in B), that totally dominates (G).

The first condition follows from section 1. If (x) covers at least two vertices of (B), select (h,x) and a level-one neighbor of every uncovered vertex of (B). If (x\in L) then the root has a chosen neighbor; otherwise there is an uncovered target (if (x\in B), it cannot cover itself). This is a TDS of size at most (m), contradicting equality. Conversely the first two conditions give a TDS of size (m+1) by taking the root and one level-one neighbor per target. Every TDS has size at least (m), and equality at (m) requires one representative of each pairwise disjoint open neighborhood. This proves the criterion. For the shared boundary (n=2s-1), Theorem 1 gives the stronger linear-time algorithm.

## 4. Complexity barrier in the larger-order regime

**Theorem 2.** Deciding whether a finite simple connected graph attains the numerical minimum-transmission bound, i.e. whether (\tau(G)=f(n,\gamma_t(G))), is coNP-complete, even on graphs of radius two with an explicitly given minimum-transmission root. Deciding equality at a specified root is likewise coNP-complete.

Membership: compute (\tau) (or (T(h))) by BFS. The integer function (f(n,k)) is strictly increasing for (2\le k\le n). If the computed transmission is not in its range, non-equality is immediate. Otherwise let (k) be its unique preimage. The universal bound implies (\gamma_t(G)\le k); non-equality is exactly existence of a TDS of size at most (k-1), an NP certificate. This proves coNP membership, also for the rooted variant.

Hardness: reduce from UNSAT for 3-CNF on (k\ge2) variables and (c\ge1) clauses. Construct a root (h), a dummy pair (a_0,b_0) with edges (ha_0,a_0b_0), and for each variable (i) two literal vertices (p_i,q_i) and a target (b_i). Join both literals to (h,b_i,a_0). For each clause add a vertex adjacent to (h) and precisely the literal vertices satisfying one of its literals. No other edges. Thus (L) consists of the dummy, literals and clause vertices; (B=\{b_0,\ldots,b_k\}) is at depth two and is independent. Put (m=k+1) and (n=3k+c+3). Every vertex has at most one neighbor in (B).

A size-(m) TDS must select (a_0) and exactly one literal per variable, since those are the only neighbors of the targets; it cannot select the root or any clause vertex. All vertices except clauses are automatically dominated by these choices (the dummy has selected literal neighbors). Clause domination is equivalent to satisfaction of the formula. Thus (\gamma_t=m) if satisfiable and (m+1) otherwise. The root plus dummy and one literal per variable always gives a size-(m+1) TDS.

The root is a minimum-transmission vertex independently of satisfiability. Its degree is (2k+c+1=n-1-m); the dummy has degree (2k+2\le2k+c+1), literals have degree at most (c+3\le2k+c+1), clauses at most four, and targets at most two. Every vertex therefore has at least (m) nonneighbors and transmission at least (n-1+m), attained at (h) because its eccentricity is two. Hence (\tau=T(h)=n+m-1). The dense phase applies both at (s=m) and (s=m+1), so
```
f(n,m)   = n+m-2,
f(n,m+1) = n+m-1.
```
Equality holds if and only if the formula is unsatisfiable. The construction is polynomial, proves both versions of coNP-hardness, and gives a known median in advance. The hardness concerns recognition of equality with the actual total domination number, not computing the minimum over graphs at fixed parameters (which Agent 20 already solved).

## 5. Reproduction and scope

The accompanying [transmission_equality.py](../sims/transmission_equality.py) uses exhaustive TDS enumeration independent of the structural recognition tests. Local Python/NetworkX regression passed 994 connected atlas graphs (orders 3--7), 13,391 root/proposed-parameter cases (20 sparse and 174 dense equalities), all 20,528 layer-preserving spider supergraphs for (a,b)=(2,0),(1,1),(3,0),(2,1), and 200 seeded CNF/graph checks including the median and global equality assertion. The counts are diagnostic, not proof premises. No Lean formalization was performed.

Scoped searches for total domination / minimum transmission / extremal equality did not locate this classification or reduction, but the original curator page was inaccessible and exhaustive priority is not established. These are companion candidates, not a second resolution of WOWII 310. The original numerical theorem is mathematically reconstructed above; independent reviews and source-priority disposition remain pending.
