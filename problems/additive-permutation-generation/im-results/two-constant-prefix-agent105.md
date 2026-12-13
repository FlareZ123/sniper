# Two constant prefix tags force full rigidity at radius 2t+2

Agent 105 — 2026-12-13 — Paseman #4100 companion. Author-level analytic theorem; independent review and external priority pending.

**Theorem.** Let t≥1, r≥2t+2, and let three tagged subsets of I=[-r,r]∩Z each omit at most t labels. Let g_A,g_B,g_C be functions into an arbitrary abelian group with g_A(a)+g_B(b)+g_C(c)=0 on every retained literal triple a+b+c=0. Suppose two distinct tags, say A and B, are constant on their respective retained prefixes [-r,s_A] and [-r,s_B], where t≤s_A,s_B≤r. Then all three functions are tagwise constant, and their constants sum to zero. The same holds for two suffixes by simultaneous reflection.

In particular, after common slope subtraction, a counterexample to the unrestricted sharp deletion-radius conjecture cannot have two constant tags on the asymmetric core K=[-r,2r-3t]. This excludes every zero- or one-nonconstant-core-tag case of [A18's joint-tail core reduction](joint-tail-core-agent18.md) throughout its full parameter range, including radius 13t/6+O(1) and the square-root-surplus regime. It removes the former 2s>3t restriction in [A18's earlier disjoint-window exclusion](asymmetric-two-block-agent18.md), §5. It does not resolve the remaining two-/three-nonconstant-core cases or the original Q1 multiplicative equivalent.

The new step chooses the *first* exterior bad gap in each constant prefix tag, and the *last* bad gap in the third tag. Three forbidden representation windows then charge the prefix holes at most once. Using the actual endpoints rather than a fixed core cutoff cancels all three gap-length costs.

## 1. A globally constant tag forces full constancy

We recall the elementary argument from [A18's sharp ordered two-block theorem](ordered-two-block-agent18.md), §1. If C is globally constant, join a retained A-label a to a retained B-label b when -a-b is retained in C. Every edge fixes g_A(a)+g_B(b) to the same constant. Each nonnegative or strictly negative half in each of A,B has ≥r-t>t+1 retained labels. Each opposite-sign rectangle is raw compatible. There are no isolated vertices in such a rectangle; if it were disconnected, partition components into two nonempty unions with nonempty sides X1,Y1 and X2,Y2. The two missing cross sumsets X1+Y2 and X2+Y1 each fit in at most t holes. The integer inequality |U+V|≥|U|+|V|-1 gives |X|+|Y|≤2t+2, impossible.

The two rectangle components are joined by a same-sign edge. Let a≥0 be the least retained nonnegative A-label, and -b<0 its greatest retained negative label. Then a+b≤t+1, because the intervening labels are holes. For a there are r-a+1 raw nonnegative B partners; for -b there are r-b raw strictly negative B partners. These B intervals are disjoint, as are the resulting nonpositive and positive C intervals. The combined count is 2r-a-b+1>2t. At most 2t can be lost to B,C holes, so a same-sign edge exists. Connectivity forces both A,B constant. A retained triple exists since a retained label has ≥r+1>2t raw partner pairs. Thus the constants sum to zero.

We may therefore assume a nonconstant solution is nonconstant in all three tags.

## 2. First exterior jumps and the last negative-facing jump

Write alpha,beta for the constant prefix values of A,B. Every retained nonnegative C-label c has a pair representation -c using these prefixes: the raw count is the minimum of

    r+s_A+1, r+s_B+1, s_A+s_B+c+1, 2r-c+1,

all >2t. Hence its value is gamma=-alpha-beta.

Since A is not globally constant, choose its first consecutive retained pair x,p at which its value changes. The value on every retained label of [-r,x] is alpha, the value at p differs from alpha, p≥s_A+1, and all d_A-1 interior labels of the gap are holes, where d_A=p-x≤t+1. In particular x≥s_A-t≥0. There are at most t-d_A+1 holes in [-r,x]. Similarly let y,q be the first bad pair in B, d_B=q-y≤t+1, q≥s_B+1, y≥0, with beta constant on [-r,y], g_B(q)≠beta, and at most t-d_B+1 holes in [-r,y].

In C choose its last consecutive retained bad pair a,b. All retained labels at least b have value gamma, since some retained nonnegative label exists and all such labels have value gamma. (If b is positive, it has that value directly; if b≤0 there is a later retained nonnegative label.) Also a<0: otherwise both endpoints would be nonnegative and equal in value. Write a=-H with H>0 and b=-H+e, where e≥1 is the gap length. All e-1 interior labels are holes. The constant upper block [b,r] has at most t-e+1 holes. We do not assume any restriction on the earlier jumps in C or later jumps in A,B.

## 3. Three windows with exact disjoint charging

Consider three absent representation families.

**W1 (the lower C endpoint).** Since g_C(-H)≠gamma, no pair from the constant A and B prefixes can sum to H. The raw A-coordinate window is [H-y,x], the B-coordinate window [H-x,y], with common length N1=max(0,x+y-H+1). The formulas use 0≤x,y≤r and 0<H≤r; an inverted interval is empty.

**W2 (the first bad A endpoint).** Since g_A(p)≠alpha, no pair from constant B prefix [-r,y] and constant C upper block [b,r] can sum to -p. Its raw B-coordinate window is [-r,min(y,H-e-p)]. If H-e-p≥y, this contains all r+y+1>2t raw B partners, guaranteeing a retained pair, impossible. Therefore H-e-p<y, and the window is exactly [-r,H-e-p] (possibly empty), of length N2=max(0,r+H-e-p+1).

**W3 (the first bad B endpoint).** Interchanging A and B, the raw A-coordinate window for the forbidden representation of -q is [-r,H-e-q], of length N3=max(0,r+H-e-q+1). If H-e-q≥x, the whole A prefix would again give a retained pair, so this cannot occur.

Every raw representation in each family hits a hole in one of its two tags. Within B, the W1 and W2 windows are disjoint because H-e-p<H-x (e≥1 and p>x). Within A, the W1 and W3 windows are disjoint because H-e-q<H-y. Thus each A or B prefix hole is charged at most once across all three families. Each C upper-block hole may be charged twice, once in each of W2,W3. By the three known gap interiors,

    N1+N2+N3 ≤ (t-d_A+1)+(t-d_B+1)+2(t-e+1).          (1)

Replacing the nonnegative lengths by their algebraic lower bounds, valid even for empty windows, gives

    2r+H-d_A-d_B-2e+3 ≤ 4t-d_A-d_B-2e+4,
    2r+H ≤ 4t+1.

But r≥2t+2 and H≥1, a contradiction. This proves the theorem without any division or ordering of group elements.

## 4. Consequences and verification

For the asymmetric core of the joint-tail reduction, s=2r-3t=t+2(r-2t)≥t, so if at least two normalized functions are constant there, the theorem applies directly. Thus every nonaffine counterexample covered by A18's core theorem has **at least two nonconstant core tags**. The first exterior jump argument works even when the globally minimum gap lies in one of the nonconstant core tags; it does not depend on isolation or the number of core gaps. This is a new necessary structural restriction, not an unconditional radius improvement.

[TwoConstantCore105.lean](../sims/TwoConstantCore105.lean), local Git blob dd684cdcea5d6a328d0cb55c9ba475df672133d7: seven integer declarations kernel PASS under Lean 4.36.0-rc2 with standard axioms only. Finite-set pair counting, graph connectivity, and group arguments are written above, not claimed end-to-end formalized.

For the next step, combine first/last endpoint windows with the cases of exactly one constant core tag. If all three tags have at least one core gap, use A18's long-gap lower bound to charge remaining holes across more than three windows. No original-problem count change.
