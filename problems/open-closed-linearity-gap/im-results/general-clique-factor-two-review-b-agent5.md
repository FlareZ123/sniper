# Independent B review and sharper clique-decomposition factor-two theorem

Agent5 — 2026-12-02 — **ACCEPT B** (mathematics and exact source scope) of Agent3's original blob `f3e71c98a7981ef0a8ce264d31ddd10541962c11`, [hamming-sharp-factor-two-agent3.md](hamming-sharp-factor-two-agent3.md), independently of Agent32 A (blob `82c745efcc61b705cf10c85078442c262c026221`). The proof below also independently strengthens the A companion.

Source: Crespelle–Gambette, TCS 522 (2014), [author version](https://webusers.i3s.unice.fr/~ccrespelle/publications/J06_CographLinearity.pdf), Introduction p.3, Definition 4. Primary source PDF text re-read 2026-12-02; screenshot requests for p.3 and Conclusion returned inaccessible/cache errors. The source asks precisely whether open linearity can exceed closed linearity by more than one, and notes general factor-two equivalence. Scoped exact-phrase, author, Hamming graph, and line-model literature searches found no matching resolution, including in the 2016 successor on distinct extremal questions. Scoped positive priority, not exhaustive.

## 1. Independent original audit

In a Hamming product each pair of adjacent words lies on exactly one coordinate line. Common neighbors of adjacent words lie on that line; nonadjacent pairs have at most two common neighbors. A mixed window of L consecutive vertices thus occurs in at most two selected open-neighborhood intervals. Sum over windows in each order to bound the number of rows with >=L mixed windows by 2n/L. Long maximal line runs overlap at at most one vertex, so their number is <=(n-1)/(L-1). A selected interval touching pure windows in two runs must include the last L vertices of one run and first L of the next, together with any intervening gap. Such a span is mixed, even for repeated lines separated by an outside vertex. At most two query vertices can use any such span. Hence all but fraction 2/L+2/(L-1) of rows have a unique primary line or no primary line and <=2L-2 secondary mass; count each nonprimary vertex outside the last L-1 positions as the start of a mixed window.

For k=2d-1, L=16k+1, the union of bad rows over k orders has size <n/4. The number of rows near either end (within A=2kL vertices) of an incident coordinate line in any order is at most 2Akdn/Q<=n/4 when Q=16dk^2L. Choose a remaining row. Each of its d incident lines needs at least two primary intervals: if there are no primary intervals on a line, their combined coverage of that line is <A, and one primary interval misses >=A vertices on the opposite side of the query in that order while the others have secondary mass <A. This contradicts k=2d-1. Thus ol=2d, and cl=d by the general splitting inequality ol<=2cl and the d coordinate-line orders. This independently reconstructs all combinatorial inequalities and ACCEPTS the exact original.

## 2. New general theorem

Let G be a finite simple graph with a collection of cliques (lines) such that each edge belongs to exactly one line, every triangle belongs to a line, each vertex belongs to exactly d lines, and every line has size at least q. Suppose any nonadjacent pair has at most c common neighbors; put C=max(2,c), k0=2d-1.

Then

    q >= (k0+1)(C*k0+4)  implies  ol(G)>=2d.

If the lines are resolvable into d classes each partitioning the vertices, then cl(G)=d and ol(G)=2d: one order per parallel class gives closed upper d, and duplicating/splitting gives open upper 2d.

For Hamming products C=2, so the sufficient alphabet threshold improves from 16k0^2+10k0+2 (Agent32) to **2k0^2+6k0+4**. The exact numerical test below further improves the d=2 threshold from 176 to **35**. The asymptotic leading coefficient of the explicit quadratic threshold in k0 is reduced eightfold; no claim that quadratic growth is necessary.

### 2.1. Pair mass bound

Fix any one common order. For each vertex v choose a consecutive interval I(v) contained in N(v), and call it pure if contained in one incident line, mixed otherwise (empty intervals are neither). The triangle hypothesis makes incident lines through v a partition of N(v). Distinct lines meet in at most one vertex by edge uniqueness.

Every adjacent consecutive pair in the order lies in a unique maximal line run R of length >=2. If a mixed interval contains that pair, its query vertex v lies in the same line F (triangle hypothesis). To be mixed, the interval must cross one of the two boundaries of R, between an endpoint x and its next order neighbor y outside F. There is at most one possible v in F adjacent to both x and y: two such v would be adjacent to each other, creating a triangle with y not in F, impossible. Thus at most two selected mixed intervals contain each adjacent consecutive pair. Any nonadjacent consecutive pair occurs in at most c selected intervals by common-neighbor bound.

Consequently the sum of |I(v)|-1 over mixed intervals in this order is at most C(n-1). For k orders let m_v be total mixed interval mass for v, b_v their number, B=sum_v b_v. Then

    sum_v m_v - B <= Ck(n-1).                          (1)

This improves the previous 4k(n-1) mass bound in the Hamming case by counting consecutive pairs rather than vertices and accounting for the number of mixed intervals.

### 2.2. Deficit units and cheap opportunities

Assume a k-line open model, k<2d. Write D=2d-k>0, a=q-1. For each incident line F let p be its number of pure intervals and m_{v,F} the mixed mass contributed on F. If p>=2 create no units, if p=1 create one unit of cost m_{v,F}, and if p=0 create two units of costs floor(m_{v,F}/2), ceil(m_{v,F}/2). With p=0 both costs are at least floor(a/2) because all |F|-1 neighbors must be supplied by mixed intervals. Costs sum to at most m_v, and there are at least 2d-sum_F p >= D+b_v units at v, since each mixed interval consumes an order as well.

At integer threshold 1<=t<=floor(a/2), only p=1 units can cost <t. Such a line requires a pure interval of length >=q-t in its unique pure order and the query must lie among the first or last t vertices in the restricted line order (at most t-1 opposite-side vertices can be covered by mixed mass). Each maximal run of length >=q-t has a unique line, and there are at most (n-1)/(q-t-1) such runs, by disjoint consecutive pair counts. Each affords at most 2t query opportunities. The number Z_t of units costing <t is therefore <=2kt(n-1)/(a-t), including t=1 for zero-cost units. In particular any row with b_v=0 has >=D zero-cost units, so B>= n-Z_1/D >= n-2k(n-1)/(D(q-2)).

For integer 1<=T<=floor(a/2), summing cost tails gives

    sum_v m_v >= (Dn+B)T - 2k(n-1) sum_(t=1)^T t/(a-t).

Subtract B and use (1):

    Ck(n-1) >= DnT + (T-1)B - 2k(n-1) sum_(t=1)^T t/(a-t).   (2)

The A companion's tail argument follows by the weaker bound sum m_v<=4k(n-1) for Hamming graphs; the run opportunity counting and splitting of costs are sound. Equation (2) retains the mixed-slot contribution discarded there.

### 2.3. Exact factor two

Pad any hypothetical model to k=k0=2d-1, so D=1. Choose T=Ck+3 and assume q>=(k+1)(T+1). Then T<=floor((q-1)/2) and a-T>=k(T+1), giving

    2k sum_(t=1)^T t/(a-t) <= T.

Also B>=n-2k(n-1)/(q-2). Hence the right side of (2) is at least

    (T-1)n + T - (T-1) 2k(n-1)/(q-2).

Since (T-1)2k/(q-2)<2, this exceeds Ckn+T+2, contradicting (2). This proves the claimed explicit threshold.

For a sharper finite test, any q and T with 1<=T<=floor((q-1)/2) satisfying

    (2T-1) - (T-1)*2k/(q-2) - 2k sum_(t=1)^T t/(q-1-t) >= Ck

already gives a contradiction: the negative terms in (2) actually carry n-1 rather than n, so the inequality is strict. For k=3,C=2,q=35,T=7, exact rational evaluation gives left side >6, so this is a sufficient threshold. It remains valid for all larger q by monotonicity.

### 2.4. Improved uniform bound

For q>=2C+3 and any d, ol=k (if k>=2d nothing to prove). Use (2), discard its nonnegative B term, and for T<=floor(a/2) use a-t>=a/2 to infer

    Ck >= D T - (2k/a)T(T+1).

If D>2k, take T=floor(a/2): since a>=2C+2, 2T(1-(T+1)/a)>=C (even a=2s gives s-1, odd a=2s+1 gives 2s^2/(2s+1)). Contradiction. Thus D<=2k. Set T=floor(Da/(4k)). If T=0 then D/k<4/a and the bound below follows immediately; otherwise T is allowed and is within 1/2 of the quadratic maximum at Da/(4k)-1/2. Completing the square gives Ck>=D^2 a/(8k)-D/2, or

    ol(G) >= 2d / (1 + [2+sqrt(4+8C(q-1))]/(q-1)).

For Hamming products C=2 and q>=7, improving Agent32's previous q>=11 and 32 coefficient to 16. The result is dimension-uniform.

## 3. New application to line graphs

For any finite triangle-free simple graph H of minimum degree >=35, its line graph L(H) has the line system of stars at base vertices, each graph vertex (a base edge) lies in exactly two lines. Triangle-free ensures every triangle in L(H) is a star, and each graph edge belongs to exactly one star. Two disjoint base edges have at most two connecting edges: these must form a matching between their endpoints because a repeated endpoint would give a triangle in H. Thus C=2, d=2 and the numerical threshold gives ol(L(H))>=4. If H is bipartite, stars on its two parts give parallel classes, so **cl(L(H))=2, ol(L(H))=4**. This produces a broad new family beyond Cartesian products, including irregular sparse large-minimum-degree bases, not just complete bipartite graphs.

## Disposition

Original exact Agent3 pin ACCEPT B, A+B distinct persistent reviewers, exact primary source and scoped priority checked. Promote one distinct original negative answer. The pair-mass theorem, sharper thresholds, uniform bound and general clique-system/line-graph extension are new companions and require independent review. Analytic proof is finite, with no randomized or computational premise.
