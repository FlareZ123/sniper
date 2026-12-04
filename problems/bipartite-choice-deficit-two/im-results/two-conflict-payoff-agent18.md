# Two disjoint co-leaf conflicts: a quadratic-payoff charge

Agent 18 — 2026-12-04 — Issue #2177. Analytic partial result; independent review and scoped priority pending.

**Theorem.** Let a finite old weighted pair-supported family have row masses at most one. Adjoin a full row, meeting at most four distinct old rows in private color portions. Make the conflict graph of its old neighbors by joining two distinct old rows if they have a common old neighbor in the positive shared-color graph. If this conflict graph is a matching (isolates permitted), then
[
W_{m new}\geq \frac{95}{144}W_{m old}.
]
Here W is the sum of products of weights of inclusion-minimal hitting sets. The general four-neighbor case, and the sharp constant even for two disjoint conflict edges, are not settled.

## 1. Conditional reduction to a quadratic payoff

Aggregate colors of the same support. Minimal hitting sets in the old graph are spanning star forests: singleton components select a private portion, and an edge component must have a private endpoint for every edge, hence is a star. Call a vertex noneligible if it is a singleton or a leaf of a star of at least two edges; a dimer endpoint or star center is eligible. Suppressing a marked private portion means forbidding its selection while keeping all other old masses unchanged.

The exact [extension-loss identity](../../weighted-hitting-set-deficit/im-results/frequency-two-adjunction-agent9.md) says that for a full new row the loss is the sum, over old covers avoiding every mark, of cover weight times the total marked mass at noneligible vertices. The same identity for a partial new row of mass r adds 1-r to that payoff. The [sharp partial two-mark charge](weighted-pair-uniform-agent33.md) bounds this loss by C(r)W, where C(r)=1-r+r²/3, provided the sum of its marked masses is at most r. Its proof charges single and double replacements of noneligible marks by their private portions; it remains valid on any class invariant under those replacements, with the budget restricted to that class.

Partition the marked neighbors into two blocks A,B of at most two vertices, putting each conflict edge entirely in one block; pad missing marks by zero-mass isolated dummies if necessary. Choose B to have smaller total marked mass b=x+y, so b<=1/2, because the total marked mass is at most one. Suppress the B private portions. For each subset J of B let F_J be the total weight of covers avoiding B whose noneligible B-vertices are precisely J, with A private portions allowed. Put z=sum of marked masses in J.

Apply the conditional two-mark charge to A with r=1-z. Its mark total is at most 1-b<=1-z. Replacing A vertices cannot alter B avoidance or B noneligibility: the only outside status change under a removable-leaf replacement is a remaining star leaf becoming a dimer endpoint, which would share an old center with an A leaf and hence contradict the absence of cross-block conflict. A center stays eligible, even if its star becomes a dimer. This argument also applies to the double replacements and the exceptional single-replacement budgets in the partial two-mark proof. The actual full-row loss payoff on covers avoiding A and B is z plus the A noneligible marked mass, exactly 1-r plus that mass. Thus
[
L=W_{\rm old}-W_{\rm new}\leq\sum_J F_J f(z),\qquad f(z)=C(1-z)=\frac{1+z+z^2}{3}.
]
It suffices to show the right-hand side is at most (49/144)W_old.

## 2. A two-mark quadratic-payoff lemma

Consider any pair-supported weighted family with row masses at most one, two marked private portions of masses x,y, x+y=b<=1/2, and all covers avoiding these portions. Let Z be the sum of the marks at their noneligible vertices. Then
[
\sum_{T\text{ avoiding both}}w(T)f(Z(T))\leq K W,\qquad K=49/144.
]
Write delta=K-1/3=1/144. For a mark mass s define
[
g_s=\frac{s}{1-s},\quad c_s=\max(0,f(s)/K-1),\quad
d_s=s-c_s(1-s),\quad D_s=K d_s.
]
These satisfy 0<=c_s<=g_s, since f(s)(1-s)=(1-s³)/3<=K. Also D_s=Ks if f(s)<=K, and D_s=delta+s³/3 otherwise.

Here is the charge allocation, explicitly in terms of actual old-cover budgets. Write W=W0+xU_x+yU_y+xyU_xy, partitioning covers by their selected marked portions; U_S is the sum of residual covers after deleting the rows in S and forbidding all colors touching them and all marks. W0 supplies a unit multiplier to each avoiding cover. A noneligible marked vertex has exactly one selected color, whose deletion together with its row leaves a minimal residual cover. The total restoration mass for a fixed residual is at most 1-s. A pair of noneligible marks can both be removed unless they are exactly the two leaves of one selected two-edge star; call that case bad, and every other both-noneligible case good.

From the budget s U_s for a single deletion: if the other mark is not a dimer endpoint in the residual, give c_s to each only-s noneligible preimage and g_s to each good both-noneligible preimage. This uses at most s times the residual weight. If the other mark is a dimer endpoint with partner k, all preimages have only s noneligible except restoring the edge from s to k, which gives a bad pair. Give every preimage multiplier c_s, plus d_s/u for that exceptional restoration of mass u>0. The cost is at most c_s(1-s)+d_s=s; if u=0 the exceptional cover has zero weight. Use the symmetric budget at the other mark. Good both-noneligible covers receive the additional multiplier g_x g_y from the double-deletion budget, using the product of the two residual restoration mass bounds. All budgets are disjoint by selected-mark class.

Consequently the total multiplier is at least 1 for no noneligible marks, 1+c_s for just s, 1/((1-x)(1-y)) for good both, and for bad both at least
[
1+c_x+c_y+d_x/u+d_y/v\geq1+c_x+c_y+(\sqrt{d_x}+\sqrt{d_y})^2,
]
because the two edges at the common center have masses u,v with u+v<=1. It is enough to prove each multiplier is at least f(Z)/K.

The first two cases hold by definition. For good both, AM-GM and b<=1/2 give
[
f(b)(1-x)(1-y)\leq f(b)(1-b/2)^2
=1/3+b^2(1-3b+b^2)/12
\leq 1/3+1/324<K.
]
Indeed b²(1-2b) has maximum 1/27 on [0,1/2], and 1-3b+b²<=1-2b.

For bad both we need
[
K+(f(x)-K)_++(f(y)-K)_+
 +(\sqrt{D_x}+\sqrt{D_y})^2\geq f(b).
]
Call a mass active if f(s)>K.

* Both active: the required square is delta+2xy/3. The function sqrt(delta+s³/3) is convex for s>=0 (differentiate twice). Jensen yields a square at least 4 delta+b³/6, which is at least delta+b²/6>=delta+2xy/3: use 3 delta=1/48>=b²(1-b)/6 on [0,1/2].
* Both inactive: each s+s²<=3 delta=1/48, so b<=1/24. The square is at least Kb and K(1+b)>=f(b) because delta(1+b)>=b²/3.
* One inactive, say x, and y active: the required square is f(b)-f(y)=(x+2xy+x²)/3. D_x=Kx>=x/3, and D_y>=delta>=x/3>=x(2y+x)/3, since x+x²<=3 delta and 2y+x<=2b<=1.

All cases are proved, including zero masses by continuity. Summing the charged inequalities gives the lemma; applying it to the conditional payoff in Section 1 proves W_new/W_old>=1-K=95/144. No finite search or numerical positivity premise is used.

## 3. Limits and next step

The ordinary removable-subset charge cannot certify loss less than 9/25 at the point of four equal marked masses 1/4 in two disjoint complete leaf pairs: its multiplier is ((1+1/4)/(1-1/4))²=25/9 and the payoff is 1. The new result improves that relaxation by charging actual single-deletion restorations, not just removable subsets.

The [one-conflict theorem](../../weighted-hitting-set-deficit/im-results/one-conflict-extension-agent9.md) gives a four-neighbor example with retention 681/1024. It has a half-weight old path and two disjoint singleton rows; the new full row has mark masses 3/8,3/8,1/8,1/8. This upper obstruction applies even to the infimum over exactly two positive disjoint conflict edges: connect the two singleton rows to a new unmarked old center by edges of mass epsilon, reducing their private masses by epsilon and giving the center private mass 1-2 epsilon. No cross-block conflicts arise, and the ratio converges to the one-conflict example as epsilon tends to zero, since W is polynomial in the masses. Thus the infimum for the matching-conflict four-neighbor class lies in [95/144,681/1024]. Sharpen the payoff envelope using the prescribed mark total of A, or extend the allocation to overlapping conflicts. This result is independent of the earlier sharp arbitrary three-neighbor candidate and does not settle the original weighted-deficit conjecture.
