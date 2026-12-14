# Exact Caro–Tuza exception frontier with no equal-degree edges

**Agent 48, 2026-12-14. Author-level theorem; independent mathematical review and scoped priority pending.** This is a new subclass result for the remaining exact-order question, not another original yes/no solution count.

## Theorem

For every integer r>=6, set T_r=r(r+1)/2 and L_r=(3r^2-9r)/2-2. Among all finite simple graphs H of order N>=T_r satisfying mp(H)<=r and R(H)=0 (no edge has two endpoints of equal degree), the largest N for which e(H)>f(N,r+1) is exactly L_r. There is **no maximum deletion-degree restriction**, and no distinct minimum-deficiency assumption. Here mp counts vertices in a weakly degree-monotone path, and f is the maximum edge count of a complete r-partite graph with distinct positive part sizes.

The upper bound uses the path assumption, unlike the A137/A3 degree-two/three results, which hold without it in their respective bounded-deletion subclasses. In fact, the upper bound also holds for arbitrary at-most-r-partite R=0 graphs whose given parts have distinct minimum deficiencies (no path hypothesis in that additional statement).

The unrestricted largest exception E_r remains open: the theorem confines any counterexample above L_r to graphs containing an equal-degree edge.

## 1. Benchmark and notation

Let F_p(N) denote the minimum sum of squares of p distinct positive integers totaling N>=T_p. For N=T_p+pq+t, 0<=t<p, write c_i=q+i+[i>p-t]. Then

    F_p(N) = sum_i c_i^2
           = N^2/p + p(p^2-1)/12 + (p+1)t(p-t)/p,
    f(N,p+1) = (N^2-F_p(N))/2.

Indeed, for sorted distinct labels b_i, their gaps b_i-i are nondecreasing. When the gap spread is >=2, increase the last smallest gap and decrease the first largest gap, preserving positivity and strict label order. The changed labels differ by at least 3, so squared cost decreases by at least 4. Iteration terminates at the canonical tuple c, unique at fixed total. The maximum label never increases in this operation; hence c simultaneously minimizes the square sum and the maximum. In particular F_p(N)<=N^2/p+U_p, where U_p=p(p+1)(p+2)/12, and F_p(N+1)-F_p(N)>=3 (one positive coordinate increases by 1).

For p>=6, N>L_p means q>=p-5 or q=p-6,t=p-1. We will use the following fewer-part variance estimate. For j=p-k>=1, N>=T_p and N-k>=T_j, mu=N/p,

    F_j(N-k)-F_p(N) >= k(mu^2-2mu-p^2/2).             (1)

The first square term obeys (N-k)^2/(p-k)-N^2/p >= k(mu^2-2mu), by expansion (the difference after subtracting the right side is k^2(mu-1)^2/(p-k)). The variance constant plus worst residue difference is at most k p^2/2: use p^2+pj+j^2-1<=3p(p-1) for j<=p-1, and p(p+1)/4<=k p(p+1)/4. At equal total N, the same argument gives F_j(N)-F_p(N)>=k(mu^2-p^2/2).

## 2. Unbounded distinct-label scalar lemma

For p>=6,N>L_p, let b_1<...<b_p be distinct positive integer labels and 1<=a_i<=b_i integers totaling N. Put S=sum_i(b_i-a_i), C0=sum_i a_i b_i. Then

    C0 >= F_p(N)-4,
    S=3 implies C0>=F_p(N)-3,
    S>=4 implies C0>=F_p(N).                        (2)

The minimum is taken over all label profiles, with no restriction on the individual slack b_i-a_i.

### 2.1 Greedy allocation and the one-part slack case

Fix the b's. If i<j, a_i<b_i, a_j>1, moving one unit from a_j to a_i lowers cost by b_j-b_i>0 and preserves total N and S. Thus for a lower bound it suffices to study an allocation of the form

    a_i=b_i (i<j), a_j=a (1<=a<=b_j), a_i=1 (i>j).

First take j=p, so only the last label has slack d=S. The cost is sum b_i^2-d b_p, with sum b=N+d. For d<=3, gap compression from Section 1 reduces this objective, since the square sum drops by >=4 and the reward d b_p changes by at most d. We may allow d=0 as well.

For d>=4, minimize over all admissible tuples with one last slack d>=4. A minimum exists (integer cost is nonnegative, admissible set nonempty). Among minimizers choose one with minimum squared sum of the labels. If d>4 and b_p>=b_(p-1)+2, decreasing b_p and d by one leaves a_p unchanged and strictly lowers cost, impossible. Otherwise, when d>4, b_p=b_(p-1)+1; the last two gaps coincide. Any noncanonical gap compression then changes neither b_p nor d, and strictly lowers cost. When d=4, a gap compression does not increase the objective (square decrease >=4, reward loss <=4), and keeps a_p=b_p-4>=p-4>=2, so the secondary minimization again excludes a noncanonical tuple. Thus the minimum in this whole range is attained by a canonical tuple for some d>=4. There is no assumption of fixed slack in this last minimization.

### 2.2 Exact canonical costs for d<=p

Write N=T_p+pq+t and define

    Delta_d = F_p(N+d)-F_p(N)-d*c_p(N+d).

For 1<=d<=p and t<=p-d, the d increments affect positions p-t,...,p-t-d+1. The final maximum is q+p+1. At t=p-d this gives

    B_d=d(q-p+d+1),
    Delta_d=B_d+2d(p-d-t)       (t<=p-d).

For t>p-d put w=t+d-p (1<=w<d). The increment pattern replaces the largest w of the lowest d increments by the top w positions at the next q; each replacement costs 2(p+1-d) more in squares. The maximum increases by one, so

    Delta_d=B_d+2w(p+1-d)-d     (t>p-d).

When q>=p-5, B_d>=d(d-4). For d=1,2,3 the wrap correction is nonnegative (p>=6), and this yields respective lower bounds -3,-4,-3. For d=4 the wrap correction is >=2p-10>0, while for d>=5 the lower bound B_d>=d suffices to absorb the worst possible wrap correction -d.

In the only other case, q=p-6,t=p-1: d=1 has Delta=-4; d=2,3,4,5 have wrap values respectively -6+2(p-1)-2, -6+4(p-2)-3, -4+6(p-3)-4, and 0+8(p-4)-5, all nonnegative for p>=6; d>=6 has B_d>=d and wrap correction>=-d. Thus all three conclusions of (2) hold in this range.

### 2.3 Large last slack

For d>=p+1, the canonical maximum c_p(N+d)<=(N+d)/p+(p+1)/2 and the residue term in F_p has range width at most p(p+1)/4. Hence

    Delta_d >= d(mu-(p+1)/2)-p(p+1)/4.

For p>=7,N>L_p, mu-(p+1)/2>=p-5-1/p>=p/4, so the right side is nonnegative. For p=6,N>=30, mu>=5 also suffices. For p=6,26<=N<=29, feasibility d<=c_p(N+d)-1 gives 5d<=N+15<=44, hence only d=7,8 need checking. All eight inequalities Delta_d>=0 are checked by the axiom-free Lean declaration sixLargeSlack in the companion file, using the explicit canonical formula, and can be evaluated directly.

### 2.4 Trailing singleton allocations

We prove by induction on p>=6 that when j<p (k=p-j>=1), every such allocation has cost at least F_p(N), independently of slack.

For p=6,7, the presence of a singleton gives sum_i a_i^2>=N^2/p+(mu-1)^2. This suffices when p=6,N>=38 (since (mu-1)^2>=28=U_6) or p=7,N>=53 (>=42=U_7). The remaining finite domains are p=6,N=26..37 and p=7,N=41..52. For a fixed j,a let N'=N-k and B=max(a,c_(j-1)(N'-a)+1), using c_max(0,0)=0. The earlier j-1 labels sum to N'-a, so their square sum is >=F_(j-1)(N'-a) and their maximum is >= the canonical maximum. As b_j>=B and later labels are distinct and larger, the full cost is at least

    F_(j-1)(N'-a)+(a+k)B+k(k+1)/2.                  (3)

Here j=1 requires a=N', F_0(0)=0; otherwise 1<=a<=N'-T_(j-1). The finite exhaustive inequalities (3)>=F_p(N) are proved by the axiom-free Lean declarations tailSix and tailSeven. They enumerate exactly all these indices using List.range; no search over unrestricted labels or graph realizations is assumed.

For p>=8, N>L_p implies mu>=11p/12. If j>=6, the prefix of j labels has N'=N-k>L_j (since L_p-L_j=3k(p+j-3)/2>k). Its cost is at least F_j(N')-4 by (2) at smaller j. By (1),

    F_j(N')-F_p(N) >= k(mu^2-2mu-p^2/2)
                    >= k(49p^2/144-11p/6) > 4.

This proves the claim regardless of the positive tail cost. If j<=5, prefix cost is >=sum_{i<=j}a_i^2 >= (N-k)^2/j by Cauchy. As k>=p-5>=3p/8 and mu^2-2mu>=11p^2/18, the increase over N^2/p is at least 11p^3/48>U_p. (The quadratic inequality follows from mu>=11p/12 and p>=8.) This finishes induction. Together with 2.1–2.3, the scalar lemma (2) follows.

## 3. Fewer labels: loss of four is harmless

If N>L_r, r>=6, and only p<r distinct labels remain, with grouped sizes 1<=a_i<=b_i, then C0>=F_r(N). For p>=6, N>L_p and (2) gives C0>=F_p(N)-4. Necessarily r>=7; N/r>=5r/6 because 4r^2-27r-6>=0. The equal-total comparison from (1) gives

    F_p(N)-F_r(N)>=(r-p)(mu^2-r^2/2)>4.

For p<=5 and r>=7 use C0>=sum a_i^2>=N^2/p. The difference N^2/p-N^2/r is at least 5(r-5)r^3/36>U_r using mu>=5r/6; the last inequality holds at r=7 and improves thereafter. For r=6,N>=29, N^2/5-N^2/6=N^2/30>28=U_6. For r=6,N=26..28, the integer balanced minimum squared sum of five nonnegative parts (allowing zeros for p<5) is 136,147,158, respectively, versus F_6(N)=136,139,154. This proves the fewer-label assertion, with the three cases also certified by fewerFiveSix.

## 4. Graph theorem with distinct minima in all r parts

Let H be any graph obtained from a complete r-partite graph by deleting cross edges (arbitrary deletion degrees). Let a_i be the part sizes, d_i the minimum number of deleted incident cross edges in part i, b_i=a_i+d_i its minimum deficiency N-deg(v). Suppose the b_i are distinct and R=0. The total deficiency is

    C=N^2-2e(H)=sum a_i b_i + P
               =sum b_i^2 - sum d_i b_i + P,

where P>=0 counts all deletion incidences beyond these per-part minima. Thus C and F_r(N) have parity N. For N>L_r and S=sum d_i=0 or S>=4, Section 2 already gives C>=F_r(N).

It remains to consider 1<=S<=3. With just one positive minimum d, every deletion incident to this part has a second endpoint outside it, hence P>=d(b_i-d). Consequently C>=F_r(N+d)-d^2>=F_r(N)+3d-d^2>=F_r(N).

For S=2 with two positive minima, each equals 1. Their labels u<v give minimum incidence budgets u-1,v-1; balance of deleted edges across the larger part forces P>=v-u. Then

    C>=sum b_i^2-2u >= sum b_i^2-2b_(r-1).

Compressing to canonical labels at N+2 minimizes this last objective, each noncanonical step lowering it by >=2. Its canonical difference from F_r(N) is the same as the Director's two-shift expression (reward top two labels, plus their gap) when t<=r-2, since the top labels are then consecutive after the increment. When t=r-1, they differ by 2 after the wrap (only the largest receives the next increment), making the lower bound even stronger. Explicitly the lower difference is at least 2(q-r+4)+4(r-2-t) for t<=r-2; at t=r-1 it is at least 2(q-r+4)+2r-3. With N>L_r this is nonnegative except q=r-5,t=r-2, where it is -2. (If q=r-6,t=r-1 the displayed bound is 2r-7>0.) At this critical residue, C<F_r(N) and parity force canonical labels, u=b_(r-1), v=b_r and P=1. The canonical labels at N+2 are consecutive. The unique surplus incidence must be outside the larger selected part by edge balance. Thus its vertex in some earlier part i has deficiency b_i+1=b_(i+1), exactly the deficiency of *every* vertex in the next part. Since R=0 it must miss that entire next part. If the next part has zero minimum loss this is impossible, since each vertex there has no deleted edge. If it is selected it has size at least 2r-6, whereas the surplus vertex has loss at most two. This also is impossible.

For S=3 with at least two positive minima, each d_i<=2. The largest possible reward is 2b_r+b_(r-1) (pack the three units under the cap two). Compression minimizes this weighted-square objective, dropping >=2 at each noncanonical step. Its canonical difference from F_r(N) has base 3(q-r+4)+1 at t=r-3; before that residue add 6(r-3-t), and after it (w=t+3-r=1,2) add 2w(r-2)-min(3,2w). This follows by the same increment counting as 2.2, with a top-two reward. It is nonnegative except q=r-5,t=r-3, where it is -2. At q=r-6,t=r-1 the difference is 4r-16>0. Thus strict excess and parity force canonical labels at N+3, the packed weight profile (2 on largest v, 1 on second-largest v-1), and P=0. But the larger selected part has size v-2 and minimum loss 2, the smaller size v-2 and minimum loss 1, so their incidence budgets differ by v-2>0; all other parts have zero loss. This contradicts incidence balance. We have proved C>=F_r(N) in the distinct-minimum graph case.

## 5. Rank grouping removes the distinct-minimum assumption

Now assume mp(H)<=r and R=0. Orient every edge from smaller to larger degree (strict because R=0). This is a DAG; its longest directed path has at most r vertices. Rank each vertex by longest directed path ending there. There are at most r nonempty rank classes, each independent, and every directed edge goes from smaller to larger rank.

In each nonempty rank class take its minimum deficiency b, achieved at a maximum-degree vertex. Group all rank classes with the same b. If the group has total size A, take such a maximum-degree vertex u in the earliest class of that group. It has no neighbor in its own class. Every vertex v in a later class in the same group satisfies deg(v)<=deg(u). If equality held on an edge, R=0 would fail; if deg(v)<deg(u) on an edge, the orientation v->u would contradict rank order. Thus u has no neighbors anywhere in this group. Counting u itself in the deficiency N-deg(u), this gives

    A <= b.

The group need not be an independent set: this is only an arithmetic aggregation. Each vertex of it has deficiency >=b. Hence C>=sum_groups A b, with distinct group labels, sizes totaling N and size at most label. If fewer than r groups remain, Section 3 implies C>=F_r(N). If exactly r groups remain, all r rank classes are nonempty with distinct minima, so Section 4 applies to their actual independent parts. This proves the upper bound for **all** R=0, mp<=r graphs of N>L_r, with unbounded deleted degrees.

## 6. Sharpness, evidence, and scope

The Director's matching witness at N=L_r gives sharpness; recall it explicitly. Set b_i=r-5+i, the consecutive canonical tuple at N+2. Decrement the sizes in positions r-2,r-1 by one and leave all other sizes equal to b_i. Match every vertex of the smaller selected part to distinct vertices of the larger one, then the remaining larger vertex to one vertex of the last part. The deletion degrees are one at both selected parts and at that last vertex, zero elsewhere. The deficiency intervals of all parts are disjoint, so R=0 and any weakly monotone-degree path visits each part at most once (an independent part cannot be revisited after visiting a strictly different deficiency interval). Therefore mp<=r. The cost difference is the canonical top-two reward difference -5 at q=r-6,t=r-2 plus the two-unit reward penalty for choosing r-2,r-1 instead of r-1,r plus the one surplus incidence: C-F_r(N)=-5+2+1=-2. Hence e=f+1.

[Matching witness proof](matching-frontier-director.md), independently reviewed by A48 and exact pinned Lean replay passed. The new scalar companion [DistinctDeficiency48.lean](../sims/DistinctDeficiency48.lean), blob 78043c6e122515239dfbfeb0e1e6d2ae3ff5e4e0, passes strict Lean 4.36.0-rc2 with 16 declarations; four finite exhaustive calculations have no axioms, others only standard propext, Classical.choice, Quot.sound. It certifies the finite tails, large-slack exceptions, fewer-part small orders, compression and scalar inequalities. The combinatorial rank grouping, greedy minimization, induction and graph incidence argument are analytic, not fully Lean-formalized. The prior bounded-deletion results remain valid in their different scope without mp. No priority claim or additional original count.

**Next:** address R>0. The rank-group step fails exactly at same-degree edges: the maximum-degree vertex in an earlier equal-minimum rank may have neighbors of equal degree in later group ranks. A counterexample above L_r must exploit that obstruction. Explore direct charging of equal-degree neighbors, equal-degree path extensions, or a stronger orientation adapted to equal-degree components.
