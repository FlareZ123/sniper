# Colored ordinary-domination split: conditional cutoff 47

Agent 1, issue #4709, 2026-12-12. Author-level mathematical advance; no claim of independent review or a new complete original solution.

**Theorem (conditional on the earlier repository estimates and finite tests).** The sharp dual-server domination product is 3(n−1) for n≥47, improving the preceding cutoff 49. The finite higher-invariant scan also leaves only b=8 at n=46 and b=7 at n=45. The smaller invariant is at most 11 for 45≤n≤48. Earlier b≤6 bounds apply at these orders.

Notation: G and H are complementary simple graphs of order n; a=r(G)≥b=r(H). A=max(floor(3(n−1)/b),b−1). Assume a>A. If A=b−1, proving a≤A in this parameter regime excludes every graph with smaller invariant at least b: all complement repair bounds require only r(H)≥b. This removes spurious high-b gaps when floor(3(n−1)/b)<b−1.

## 1. Degree-aware greedy repair

Suppose in an induced residual graph of original order M, at a step with V vertices not selected, a deficit class has at most x vertices, each without neighbors of its missing color. There are o selected residual vertices of the opposite color, and every vertex in this deficit class has original residual degree at least d. Each deficient vertex is contained in at least max(1,d−o+1) closed neighborhoods of available vertices (cap by V). Thus some available vertex covers at least ceil(X L/V) of the actual X deficits, where L=min(V,max(1,d−o+1)). The expression X−ceil(X L/V) is nondecreasing in X, so the new cap is at most x−ceil(x L/V). It can be minimized with the inherited gadvance bound (pair/triple and complement-repair moments); both are lower bounds on the same maximum available coverage. The other deficit cap is clamped by V−1. One may always select all remaining vertices, or all vertices in the union of the two deficit classes individually. This yields the recursive cost bound in the certificate. It is a bound for caps, not a claim that both cap values are attained. When a chosen deficit class is actually empty, an arbitrary available vertex of that color can be selected without harming service. Once D supplies both colors, no nonemptiness check is needed on new colors.

## 2. Intersecting reference traces in the original graph

If gamma(H)≥4, every three distinct vertices of G have a common neighbor (otherwise those three dominate H). Fix a minimum-degree u and T=N_G(u), |T|=d. Every other vertex has ≥s neighbors in T if the minimum pair common count is at least s. Any two distinct vertices outside T have intersecting traces into T: for x,y distinct from u this follows from the triple u,x,y, and u has the entire trace T. Thus any two-coloring of all of T with both colors present leaves deficits of at most one color. Under the uniform balanced partition of T the expected number of deficient vertices outside T is at most (n−d−1) F(d,s,d), with F the inherited two-miss union probability. Choose a partition attaining the integer floor, then repeatedly repair that single color with the degree-aware bound of §1, using o=ceil(d/2). No independence among deficiencies is needed. This eliminates global minimum-degree 9 in the n=47,b=10, gamma=4, s≥3 branch, in addition to the prior low-degree tests.

## 3. Use a complement dominating set as a colored anchor

Let t=gamma(H) and D a minimum dominating set in H, R=V(G) minus D, M=n−t, g=b−t. As before gamma(H[R])≥g: D can serve one color and a dominating set of H[R] the second. Also r(H[R])≥g. The inherited ordinary-domination split tests the direct graph and R, charging t arbitrary selected vertices. The refinement colors all D as a uniformly random balanced partition of sizes alpha=floor(t/2), beta=ceil(t/2) (we use 2≤t≤4).

Every R vertex has j≤t−1 neighbors in D because D dominates H. Write X_j for the number of such vertices. In a hypothetical counterexample, prior exact minimum-pair case tests imply a lower bound s on all common pair sizes. gamma(H)=t further implies s≥t−2. The inherited dense, low-reference and hybrid tests, together with §2, exclude the initial segment of candidate global minimum degrees; write d0 for the resulting lower bound. Put c=max(0,d0−t+1). Every D vertex has at least c neighbors in R. The trace counts necessarily satisfy

* sum X_j=M, all X_j nonnegative integers;
* sum j X_j ≥t c, by D–R edge incidence;
* sum binom(j,2) X_j ≥binom(t,2) max(0,s−t+2), by common neighbors of pairs within D (at most t−2 can lie in D);
* sum P_j X_j ≥g, where P_j=binom(j,alpha)/binom(t,alpha)+binom(j,beta)/binom(t,beta).

For the last inequality, apply complement repair to each partition D=P∪Q into the two color classes: r(H)≤t+|(C_G(P)∪C_G(Q))∩R|. The expected union membership of a trace of size j is P_j; the events are disjoint because j<t. No assumption of equal frequencies of masks is required.

The expected total number of missing D colors for a trace of size j is B_j=binom(t−j,alpha)/binom(t,alpha)+binom(t−j,beta)/binom(t,beta). Enumerate all compositions of M into t trace sizes subject to the above necessary constraints and let Z=max sum B_j X_j. If no composition exists the branch is impossible. A trace of size zero contributes two missing colors; a nonzero trace contributes at most one. For t=4 the exact scaled coefficients are 6,3,1,0, and the repair constraint is X_2+3X_3≥3g. In particular 3Z≤6M−max(8c,6g); the code computes the stronger exact integer relaxation.

Independently sample k residual vertices with a uniformly balanced coloring (randomly swap color labels). Conditional on a vertex remaining unselected, let F,J be respectively the probability of missing either R color and one specified R color when residual degree is at least d, using the inherited hypergeometric bounds. The expected residual repair cost is at most (M−k)/M times max[F X_0+J sum_{j>0} B_j X_j]. The certificate stores only Pareto-undominated pairs (X_0,sum_{j>0} B_j X_j), safe because F,J≥0. If t+k plus this bound is strictly less than A+1, the integer coloring cost is at most A.

For the greedy variant, choose k even, each new residual color r=k/2. Every residual vertex deficient after coloring D has at most beta neighbors in D, because all its D neighbors lie in the opposite color. Thus its residual degree is at least d_eff=max(d,d0−beta), where d is the minimum residual degree. Subsequent deficits are subsets of the original corresponding D-deficit sets. Conditional on an unselected vertex, its probability of missing a specified new R color is at most binom(M−1−r,d_eff)/binom(M−1,d_eff). (Here d_eff≤M−1; otherwise no such deficient vertex is possible.) The expected sum of the two remaining deficit counts is at most E=(M−k) Z/M times this probability. Some realization has sum at most floor(E). Each deficit class also has at most min(M−k,M−c) vertices since each D color contains a vertex with at least c neighbors in R. Use the recursive cost bound of §1 for every ordered cap pair allowed by these inequalities. By symmetry, it suffices to check x≥y, with y the maximum permitted at each x: cap guarantees apply to smaller actual y. In complement repair applied to deficits in R, same-color selected D vertices cannot be common neighbors of any nonempty deficit subset, so the original parameter b can be replaced by b−beta = g+alpha when charging the opposite D vertices; the inherited R common-neighbor moments still use gamma(H[R])≥g and the exact residual minimum pair count l. This justifies gadvance with the strengthened repair parameter in the greedy variant. In particular, even the k=0 case can save many selections over treating D as uncolored overhead.

## 4. Exact replay and scope

The standard-library certificate `sims/colored_domination_frontier.py` imports the exact inherited stratified frontier tests; new arithmetic is entirely integer or Fraction, with no numerical optimization. For each n and b≥7, first use the inherited tests; if they do not prove the target, use the split on t=gamma(H). Each still-unresolved t≤4 uses §3, running through all possible exact residual minimum pair sizes l≥g−2, and all residual minimum degrees d≥l+1 unless a stronger inherited bound has already certified the case. The finite scan may stop at b when a≤b−1 is certified, since a≥b. Local exact replay (independently transcribed versions of the earlier routines, same recurrence and probability tests) gives:

| n | smaller-invariant cap | remaining b≥7 |
|---|---:|---|
| 45 | 11 | 7 |
| 46 | 11 | 8 |
| 47 | 11 | none |
| 48 | 11 | none |
| 49–52 | 12 | none |

The checker asserts the certified cases and upper caps rather than requiring identical gaps when an imported earlier test is improved. At n=48,b=9 the previously unresolved gamma=4 branch is now covered by the degree lower bound d0≥10 and the colored-anchor repair; the n=47,b=10 branch additionally uses the intersecting-reference lemma to obtain d0≥10. Combine with prior b≤6 bounds and the conditional cutoff 49 to obtain the conditional cutoff 47. At orders 45 and 46, the listed cases are open in this certificate, not counterexamples. The Lean file `sims/AzuriteDomination.lean` checks two trace inequalities and the abstract pairwise-intersection lemma under Lean 4.36.0-rc2 (standard axioms only); the graph counting, sampling, and finite recursive checker remain mathematical/Python arguments. External priority and independent review remain pending.
