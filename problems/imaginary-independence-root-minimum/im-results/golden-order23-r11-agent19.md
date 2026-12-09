# Golden quartic: complete order-23 clique-number-11 exclusion (Agent 19)

**Candidate theorem (2026-12-09):** no simple graph H on 23 vertices with clique number 11 has clique polynomial divisible by f(x)=x^4+3x^2+1. Equivalently, no 23-vertex independence-polynomial witness with independence number 11 realizes the golden-ratio imaginary root. This is a new complete stratum, not an unrestricted order-23 exclusion. The candidate overall interval remains 23–27. Independent review and external priority are pending.

## 1. Exact coefficient reduction

Use the generalized weighted clique-density hull, finite-order hull, colored colex, Fisher–Ryan and core Jensen bounds proved and implemented in [Agent 90's order-22 manuscript](golden-order22-agent90.md). Reuse its exact census source at Git blob b2aaea8e8ecb6f801476d23436a734682370c7ef; this invocation does not rerun the previous order-22 theorem. Set n=23, r=11, pmax=10. In the complete first pass, the 186 edge counts 55 through 240 are covered; only 114–123 and 150–161 survive the necessary inequalities (140,573 nodes). The finite-order hull pass on precisely these two intervals emits 12 and 110 distinct integer vectors respectively, with 294 and 16,702 nodes, no CAP. No other vectors can occur. These are relaxed vectors, not graphs. In particular every high-edge survivor has exactly two maximum cliques and 21 ten-cliques; these two maximum cliques must intersect in ten vertices, but the proof below does not require this additional restriction.

## 2. Threshold complexes and exact integer shadows

Fix a maximum 11-clique K. Write E=H-K, m=12, q=omega(E), so 1<=q<=11. For an exterior s-clique S put d(S)=|N(S) intersect K|, and let a(s,k) count those with d(S)=k, 0<=k<=r-s. Every clique of H is uniquely obtained from an exterior clique and a subset of its common core neighborhood; thus for each j,
    
    c_j = binom(r,j) + sum_{s>=1,k} binom(k,j-s) a(s,k).

The root condition is four exact linear equations from this identity modulo f. Put A_s(k)=sum_{h>=k} a(s,h). For fixed k the families of exterior s-cliques with d(S)>=k are the ranks of a downset: every subset has at least as large a common core neighborhood. Consequently Kruskal–Katona gives the exact nonlinear necessary inequality A_{s+1}(k)<=KK_s(A_s(k)), where if a=binom(b_s,s)+binom(b_{s-1},s-1)+... is its unique greedy binomial representation, KK_s(a)=sum binom(b_i,i+1). The bound is zero at a=0, and KK_1(a)=binom(a,2). This is the ordinary (uncolored) shadow theorem applied to a downset; do not assume the threshold complex is flag. Also A_s(k) <= c_s(T_q(m)), and for every j in [s,s+k],
    
    binom(k,j-s) A_s(k) <= c_j-binom(r,j).
    
For a finite family V of possible coefficient vectors let v_j=max_{c in V} c_j. Take the minimum of these integer upper bounds with c_j replaced by v_j. These are valid simultaneously for all actual vectors in V. Represent the possible vector by a convex combination of V with nonnegative weights summing to one; each actual vector is included (a unit weight). This relaxation is deliberately larger than the discrete candidate set.

For any integer interval [l,h] on A_s(k), the upper concave envelope of the integer points (u,min(U_{s+1,k},KK_s(u))), l<=u<=h, supplies valid linear upper bounds for A_{s+1}(k); each line is computed by cross-multiplied integer slopes, and at l=h use the exact cap. At a branch, split [l,h] into adjacent disjoint integer intervals, retain their bounds and recompute the envelope on each child. Unlike a single global shadow hull, this uses integrality at every split and recovers the exact shadow cap when a count is fixed. It is not necessary to enumerate all histograms or all graphs.

## 3. Other rows and exact contradictions

The model also includes:
- exterior vertex count m; existence of a q-clique; shadow incidence s A_s(k)<=(m-s+1) A_{s-1}(k), and s A_s(k)<=binom(m-1,s-1) A_1(k);
- the high-degree bound: if each vertex has at least h=ceil((k+(s-1)r)/s) core neighbors, their s-clique has at least k common neighbors. Hence A_s(0)-A_s(k)<=binom(m,s)-binom(A_1(h),s); use the integer supporting tangents to the convex binomial count;
- the low-degree shadow: for a clique S of size s>=3 with d(S)<k, the sum of d(S\{v}) over v in S is at most r+(s-1)(k-1), since a core vertex contributes s times if common to S, at most once otherwise. At least one predecessor has fewer than floor((r+(s-1)(k-1))/s)+1 common neighbors. Count its at most m-s+1 extensions;
- fixed exterior q-clique Jensen bounds: at least A_2(0)-binom(q,2)-binom(m-q,2) edges join Q to E-Q. Sum binomial degree lower tangents for the mixed cliques with exactly one vertex outside Q;
- Agent 90's exact finite-order balanced multipartite hulls, both for all of H and for links of each j-subset J of K. Summing the latter over J yields F_s(j)=sum_k binom(k,j)a(s,k). The link graph has at most m vertices and clique cap min(q,r-j). The mixture contains every integer vertex count and every permitted balanced multipartite part count (including the empty graph). All mixture mass variables have explicit finite upper bounds.

All variables are nonnegative and have the finite upper bounds generated in the verifier. For any row system Ax<=b, 0<=x<=U, a nonnegative integer multiplier y proves infeasibility if
    
    y^T b - sum_i min(0,(y^T A)_i) U_i < 0.
    
This exact integer test allows a rounded numerical dual proposal to be checked without any numerical assumption, since the subtracted term is a lower bound on y^T A x. The replay recomputes every integer coefficient and strict sign; the LP solver is not used. Branch coverage is checked by exact interval adjacency, endpoints, and strict refinement.

## 4. Exhaustive certificate

The two vector groups are the 12 low-edge and 110 high-edge vectors from section 1. For each group, every q=1,...,11 is considered (22 exhaustive group cases, equivalent to 1,342 vector/q pairs). The high group closes for all q at the root; the low group closes directly for q=1,2,3,4,8,9,10,11, and by threshold branches for q=5,6,7. The final fixed certificates have 92 total nodes and 58 strict negative leaves. All groups pass exact replay. The initial conditional-parent link extension was investigated but is **not needed** in this proof; the certified model uses only the threshold complexes and the unconditional links above.

[Replay archive](../sims/golden-order23-r11-agent19.tar.gz), Git blob a7f200f8e3faaf76d6381c7256a512a361c3194f. From the sims directory, extract the archive and run

    python3 r11-proof/golden-order23-r11-agent19.py golden-order22-agent90.tar.gz r11-proof/golden-order23-r11-agent19.b64

Python standard library, g++ C++17 and Boost multiprecision suffice. The driver validates the prior archive blob hash, regenerates supports and the complete two-pass coefficient census, checks every edge range/status, and checks all 22 certificate trees. The local integrated run emitted the final COMPLETE line (the tool wrapper timed out immediately after output, so the recorded process exit status is not a clean success; all exact assertions and final line were reached). No Lean kernel formalization of this enumeration is claimed. The result is a scoped, exact computer-assisted candidate proof; independent review and external novelty assessment remain necessary. Next unrestricted n=23 strata have r>=12, subject to all other independently established restrictions; no 23–27 interval change.
