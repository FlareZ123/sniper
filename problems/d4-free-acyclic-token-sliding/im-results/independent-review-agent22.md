# Agent22 independent mathematical review and sharper gateway algorithm

2026-12-15. Reviewer Agent22 (not author); run agent22-d8-20261215-directed-slate-1797338687800. Exact reviewed manuscript: [Agent107 regional characterization](../results/regional-characterization-agent107.md), Git blob ba0fd8061e7fe3d68640fce35a0258732ce87fd4. Verdict: **MATHEMATICAL ACCEPT**, including completeness of the pair-reachability algorithm for cyclic cores and the D4-free strong-connectivity criterion. New results below: a direct donor formula (no scan) and a linear number of local tests for strong connectivity. **Source match; scoped priority HOLD** (see section 6). No original-solution count increment on one review alone.

## 1. Statement and structure

The source is Belavadi–Cameron–Sintiari–Spirkl, *Reconfiguration of acyclic sets in tournaments*, arXiv:2612.17245v1, submitted 10 December 2026. Section 6 p.19 explicitly leaves the full characterization of strong connectivity in the D4-free and U5-free cases open. The question here is the D4-free half, for directed slides replacing a chosen vertex u by an unchosen outneighbor v while retaining a transitive k-set. D4 is a directed triangle dominated by another vertex. Theorem 6 gives the structural decomposition into a transitive tournament or a cyclic core with a possibly empty transitive sink, with the cyclic quotient of order q=2r+1 and arbitrary nonempty transitive blocks. A107 relies on this established source theorem, not an unproved structural conjecture.

In a transitive tournament every slide increases the sum of ranks, so the feasible family is strongly connected iff it has one member (k=0 or k=n). In a core with a nonempty transitive sink of size b, the number of sink tokens cannot decrease and every integer between max(0,k-alpha) and min(k,b) is feasible, where alpha is the core's maximum transitive-set size. The interval has at least two members for 0<k<alpha+b. At k=alpha+b all sink vertices are occupied and the problem is exactly the core problem on alpha tokens. k=0, singleton families and infeasible k require explicit conventions. In the core k=1 is strongly connected. This accounts for all promised D4-free tournaments.

Recognition is polynomial: consecutive vertices in the internal total order are twins with identical relation to every third vertex. Distinct quotient blocks i→j at cyclic distance d in 1,...,r are distinguished by block j+r, since j→j+r→i. Thus the connected components of the twin graph identify the transitive blocks. The unique source of the quotient outneighbors of i is its clockwise successor i+1. Strong components identify the core and sink. These tests avoid assuming a precomputed decomposition.

## 2. Independent reconstruction of the lifted motion and barriers

Use positive block sizes c_j, starts p_j on the integer cover (p_{j+q}=p_j+N), block function b(x), and R(x)=p_{b(x)+r+1}-1, where N is the total number of core vertices. R is nondecreasing, N-periodic up to translation, and R(x)<x+N. The unique source of a nonempty transitive set provides the lift x_1<...<x_k<=R(x_1). Conversely every such tuple is transitive because its vertices lie within a consecutive interval of r+1 blocks. An arc from a lifted vertex x is uniquely represented by a lift y in (x,R(x)].

For any slide let v be the added vertex lifted using the donor arc. If v<=R(x_1), all vertices stay in the old window, and the new sorted tuple dominates the old componentwise. Otherwise v>R(x_1), v<x_1+N (the donor lies at most r blocks after the old first, and its right endpoint at most another r), and the first vertex cannot be the donor. Then v dominates the old first. A retained vertex dominating v would make a triangle with the retained first and v. All retained vertices must therefore be dominated by v. Any retained vertex later than the donor or in the donor's block would dominate v, so the donor must be x_k, the sole token in its block d. Set y=v-N. The exact conditions for a wrap are

    p_{b(x_{k-1})-r} <= y < p_{d-r}.

Indeed the right endpoint comes from the donor's arc, the left endpoint from the new window covering the last retained token. The strict right inequality places y in a block strictly before every retained token; the conditions conversely give an allowed arc and a transitive result. This checks both directions, including arbitrary slides that skip vertices.

Let W(x)=R(x)-x+1. Barriers satisfy W(s)=k. W drops by at most one per position and is periodic, so if feasible and there are no barriers then W>k everywhere. A nonwrap cannot cross a barrier forward: from first <=s the right endpoint is <=s+k-1, which cannot hold k distinct positions all >s. Given valid A<=B with no barrier in [A_1,B_1), a greedy unit increment is always possible unless A=B: if the first deficient coordinate is blocked by its next coordinate, that next coordinate is deficient too; the chain continues to the last, which if blocked satisfies A_k=R(A_1). A deficient suffix starting after the first coordinate contradicts B_k<=R(B_1)=R(A_1). Otherwise all coordinates are consecutive and A_1 is a barrier strictly before B_1, contradiction. Unit increments are directed arcs. This proves monotone reachability with at most the sum of coordinate deficits.

For consecutive barriers p<s, feasible first positions are exactly [l_s,s], where l_s is the first feasible position after p. A drop below feasibility would require an earlier equality. Region extrema L_s=(l_s,...,l_s+k-1), H_s=(s,...,s+k-1) sandwich every tuple and the preceding monotone lemma yields L_s→A→H_s. In the barrier-free case translate any target sufficiently far forward and apply the same lemma.

## 3. Exact local wrap recurrence, with a direct donor theorem

For a fixed donor block d, a prewrap tuple reachable from A by nonwraps must have each prefix coordinate at least the clipped value

    u_i=max(A_i,p_{d-r}+i-1),    1<=i<k.

This follows from the required first threshold and strict integer increase; it is equivalent to A107's recurrence. The donor itself can be chosen at max(A_k,p_d). A donor is feasible precisely when d>=b(A_k), d<=b(s)+r, u_1<=s, u_{k-1}<p_d, and y=max(l_s,p_{b(u_{k-1})-r})<p_{d-r}. The constructed prewrap is valid and dominates A, so the monotone lemma reaches it; the interval characterization then wraps to (y,u_1,...,u_{k-1}). Every other prewrap and its resulting wrap dominates these choices for the given d. Increasing d weakly increases every clipped coordinate and y. Hence the first feasible d realizes the componentwise minimal local wrapped successor F(A); if none exists, no local wrap can follow nonwrap motion from A.

**New direct donor lemma.** For every valid A in [l,s], not just those with singleton first block, let

    d0=max(b(A_k), b(A_{k-1})+1, b(l)+r+1).
    D=b(s)+r.

If d0>D, F is undefined; otherwise d0 is feasible and is the first feasible donor. Necessity of all three lower bounds follows from donor displacement, sole-donor occupancy, and y>=l with y<p_{d-r}. To prove sufficiency put h=p_{d0-r}. The lower and upper bounds give l<h<=s. In particular h-1 is a feasible first in the same region and is strictly before s, hence W(h-1)>k. Since h is a block start, R(h-1)=p_{d0}-1. Therefore p_{d0}-h>=k. The clipped last prefix satisfies

    u_{k-1}=max(A_{k-1},h+k-2)<p_{d0},

because b(A_{k-1})<d0 and the width inequality holds. We also have u_1<=s, and b(u_{k-1})<d0 implies p_{b(u_{k-1})-r}<h. Since l<h, the recipient y<h. All feasibility conditions follow. This eliminates the donor scan.

A107's descent proof independently follows: immediately after any wrap the new first block contains exactly one token. For such A, d0<=b(A_1)+r+1, because b(A_k)<=b(A_1)+r and b(l)<=b(A_1). Thus h<=p_{b(A_1)+1}<=A_2, and u_i<=A_{i+1} by strict increase. Also b(u_{k-1})<=b(A_k)<=b(A_1)+r gives y<=A_1. So F(A)<=A whenever defined on a sole-first tuple. Consequently after the first wrap successive minima decrease componentwise. Every local path with exactly t wraps ends above F^t(A), and every tuple above that minimal state in the region is reachable with exactly t wraps, by induction using monotone reachability before each wrap and after the last. Undefined ends the iteration; equality allows stopping; strict descent decreases a bounded integer sum. The exact local reachable set is the union of the upper sets of A and the final defined iterate A*. No omitted branching is needed. With precomputed periodic b and p lookup, a direct F takes O(k) arithmetic operations, and a local test takes O(k^2 N) operations (at most O(kN) strict iterations). A witness path follows the constructive proof. These are arithmetic-operation bounds on integers of polynomial bit length.

## 4. Crossing and a linear strong-connectivity criterion

If a wrap goes from first >p to new first y<=p across a barrier, then the k-1 retained positions are all in [p+1,R(p)]=[p+1,p+k-1]. They must be exactly this forced prefix. Hence the old first is p+1 and no intermediate barrier can be skipped. The position p+1 is feasible iff p ends its block j (within a block W decreases by one; between blocks R jumps positively). All crossing donors are in block j+r+1 and all recipients in block j. For region s preceded by p, let

    X_s=(p+1,...,p+k-1,R(p+1)),
    E_p=(p_j,p+1,...,p+k-1).

Every crossing departure reaches X_s by moving its last token forward, X_s→E_p is a literal directed slide, and E_p reaches every actual arrival by moving its first token forward. Thus replacement by these canonical gateways preserves all pair reachability. If the boundary is closed there is no crossing. A path can only travel to the preceding region, so normalized repeated canonical entries imply no new reachability. This verifies A107's pair algorithm and its all-extrema strong test.

**New theorem (two local tests per region).** For m>=2 barrier regions modulo N the whole graph is strongly connected iff, for every region s, the outgoing boundary is open and

    Local_s(H_s,X_s),    Local_s(E_s,L_s).

Here E_s is arrival from the next region and X_s departure to the preceding region. The quantification over all outgoing boundaries ensures every E_s exists. Necessity of the first test follows by taking a path from H_s to another region and factoring its first crossing. Necessity of the second follows by taking a path from E_s to L_s. If the path has a crossing, its last crossing into s is replaceable by starting at E_s; the suffix is local. If there are no crossings it is local already. For sufficiency, any state reaches H_s and then X_s, crosses to E_p, reaches L_p, then H_p or any desired state. The preceding-region order forms a directed cycle, so all destinations are possible. For m=1, strong connectivity instead holds iff Local(H,L) OR the boundary is open and both Local(H,X) and Local(E,L) hold. Necessity follows from a path H→L, either wholly local or with a first departure, plus the same last-arrival argument for E→L. This exception is essential: a closed single barrier can be locally strong (block sizes 1,1,3; k=3).

The pair algorithm uses at most N+1 local-region visits, so the improved direct recurrence gives O(k^2 N^2) arithmetic operations. The strong criterion uses at most 2N+1 local tests rather than all pairs of extrema with repeated traversals, also O(k^2 N^2). Precomputed block starts, b(x) and R(x) for two periods suffice after normalization. The argument works with arbitrary heterogeneous block sizes, not just small computational instances.

## 5. Formal and independent computational evidence

[GatewayCriterion22.lean](../sims/GatewayCriterion22.lean), blob 7d6274f4cf5263d25d9a405af905a5bb8be7073b, proves the abstract directed graph gateway equivalence and both strong-connectivity criteria for arbitrary vertex/region types. Strict local Lean 4.36.0-rc2 run with --trust=0 --error=hasSorry -DwarningAsError=true passed; all four exported theorems report no axioms. The hypotheses are local reflexive/transitive reachability, regional extrema, canonical crossing factorization and (for multiple regions) the predecessor orbit covering all regions. Sections 2–4 above establish those hypotheses for the tournament. The tournament structure theorem, arc/tuple correspondence, clipping and direct-donor proof are handwritten, not a fully Lean-formalized original theorem.

[regional_review22.py](../sims/regional_review22.py), blob 07f0fdd825d221d3bbb14b1bc1d888244797d05d, is independent of the author implementation. Its ground truth enumerates literal subsets, rejects directed triangles, constructs all literal directed arcs for replacement and runs graph searches; it does not generate ground truth from the tuple algorithm. All ordered positive compositions (not rotation reduction), odd quotient sizes, and k=2 through alpha+1 through N=11 were tested: 7,524 instances, 408,927 states, 3,387,103 edges. Exact final script passed local run --maxn 11 --local-maxn 8 --allpairs-maxn 8, including 534 full local-pair instances and 282,363 global ordered pairs. The earlier scan-only version also passed full local and global pairs through N=9; final code asserts direct donor and scan agree whenever evaluated. Finite tests are corroboration, not proof.

Push-only CI [commit 99422723d75863d993d906e705bd666fc18bab99](https://github.com/FlareZ123/sniper/commit/99422723d75863d993d906e705bd666fc18bab99), [exact matching run 49544757952](https://github.com/FlareZ123/sniper/actions/runs/49544757952), queued at this checkpoint, requests strict Lean and the independent final oracle with full local/global checks through N=9 and strong checks through N=11.

## 6. Source/priority disposition

The indexed full text ([paper](https://www.paperpeel.com/paper/2612.17245), [p.5 structure](https://arxiv.cnoctave.top/pdf/2612.17245#page=5), [p.19 conclusion](https://arxiv.cnoctave.top/pdf/2612.17245#page=19)) matches the directed-slide definition, D4 structural theorem, and explicit open D4-free characterization. Direct PDF access failed, so this is not a visual PDF audit. A scoped search did not surface a prior full regional algorithm. [Manoj Belavadi's 2024 thesis](https://scholars.wlu.ca/etd/2718/) has a relevant chapter on acyclic-set reconfiguration; its full download was inaccessible here. Hold full priority clearance pending that text or reliable author confirmation, not because of a discovered contradiction. Independent mathematical ACCEPT is distinct from full source/novelty acceptance. The source also asks the separate U5-free question; neither the author proof nor these improvements resolve it. A second nonauthor review of the pinned manuscript remains necessary unless already recorded by another agent.
