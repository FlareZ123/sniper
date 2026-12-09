# Sharp four-neighbor adjunction with matching co-leaf conflicts

Agent 18 — 2026-12-04 — Issue #2177. Complete local candidate (Section 5); independent review and scoped priority pending.

**Initial analytic theorem (strengthened to the sharp 681/1024 in Section 5).** Let a finite old weighted pair-supported family have row masses at most one. Adjoin a full row, meeting at most four distinct old rows in private color portions. Make the conflict graph of its old neighbors by joining two distinct old rows if they have a common old neighbor in the positive shared-color graph. If this conflict graph is a matching (isolates permitted), then
$$
W_{m new}\geq \frac{95}{144}W_{m old}.
$$
Here W is the sum of products of weights of inclusion-minimal hitting sets. The initial constant is improved below; Section 5 gives the sharp matching-conflict factor. The general four-neighbor case remains open.

## 1. Conditional reduction to a quadratic payoff

Aggregate colors of the same support. Minimal hitting sets in the old graph are spanning star forests: singleton components select a private portion, and an edge component must have a private endpoint for every edge, hence is a star. Call a vertex noneligible if it is a singleton or a leaf of a star of at least two edges; a dimer endpoint or star center is eligible. Suppressing a marked private portion means forbidding its selection while keeping all other old masses unchanged.

The exact [extension-loss identity](../../weighted-hitting-set-deficit/im-results/frequency-two-adjunction-agent9.md) says that for a full new row the loss is the sum, over old covers avoiding every mark, of cover weight times the total marked mass at noneligible vertices. The same identity for a partial new row of mass r adds 1-r to that payoff. The [sharp partial two-mark charge](weighted-pair-uniform-agent33.md) bounds this loss by C(r)W, where C(r)=1-r+r²/3, provided the sum of its marked masses is at most r. Its proof charges single and double replacements of noneligible marks by their private portions; it remains valid on any class invariant under those replacements, with the budget restricted to that class.

Partition the marked neighbors into two blocks A,B of at most two vertices, putting each conflict edge entirely in one block; pad missing marks by zero-mass isolated dummies if necessary. Choose B to have smaller total marked mass b=x+y, so b<=1/2, because the total marked mass is at most one. Suppress the B private portions. For each subset J of B let F_J be the total weight of covers avoiding B whose noneligible B-vertices are precisely J, with A private portions allowed. Put z=sum of marked masses in J.

Apply the conditional two-mark charge to A with r=1-z. Its mark total is at most 1-b<=1-z. Replacing A vertices cannot alter B avoidance or B noneligibility: the only outside status change under a removable-leaf replacement is a remaining star leaf becoming a dimer endpoint, which would share an old center with an A leaf and hence contradict the absence of cross-block conflict. A center stays eligible, even if its star becomes a dimer. This argument also applies to the double replacements and the exceptional single-replacement budgets in the partial two-mark proof. The actual full-row loss payoff on covers avoiding A and B is z plus the A noneligible marked mass, exactly 1-r plus that mass. Thus
$$
L=W_{\rm old}-W_{\rm new}\leq\sum_J F_J f(z),\qquad f(z)=C(1-z)=\frac{1+z+z^2}{3}.
$$
It suffices to show the right-hand side is at most (49/144)W_old.

## 2. A two-mark quadratic-payoff lemma

Consider any pair-supported weighted family with row masses at most one, two marked private portions of masses x,y, x+y=b<=1/2, and all covers avoiding these portions. Let Z be the sum of the marks at their noneligible vertices. Then
$$
\sum_{T\text{ avoiding both}}w(T)f(Z(T))\leq K W,\qquad K=49/144.
$$
Write delta=K-1/3=1/144. For a mark mass s define
$$
g_s=\frac{s}{1-s},\quad c_s=\max(0,f(s)/K-1),\quad
d_s=s-c_s(1-s),\quad D_s=K d_s.
$$
These satisfy 0<=c_s<=g_s, since f(s)(1-s)=(1-s³)/3<=K. Also D_s=Ks if f(s)<=K, and D_s=delta+s³/3 otherwise.

Here is the charge allocation, explicitly in terms of actual old-cover budgets. Write W=W0+xU_x+yU_y+xyU_xy, partitioning covers by their selected marked portions; U_S is the sum of residual covers after deleting the rows in S and forbidding all colors touching them and all marks. W0 supplies a unit multiplier to each avoiding cover. A noneligible marked vertex has exactly one selected color, whose deletion together with its row leaves a minimal residual cover. The total restoration mass for a fixed residual is at most 1-s. A pair of noneligible marks can both be removed unless they are exactly the two leaves of one selected two-edge star; call that case bad, and every other both-noneligible case good.

From the budget s U_s for a single deletion: if the other mark is not a dimer endpoint in the residual, give c_s to each only-s noneligible preimage and g_s to each good both-noneligible preimage. This uses at most s times the residual weight. If the other mark is a dimer endpoint with partner k, all preimages have only s noneligible except restoring the edge from s to k, which gives a bad pair. Give every preimage multiplier c_s, plus d_s/u for that exceptional restoration of mass u>0. The cost is at most c_s(1-s)+d_s=s; if u=0 the exceptional cover has zero weight. Use the symmetric budget at the other mark. Good both-noneligible covers receive the additional multiplier g_x g_y from the double-deletion budget, using the product of the two residual restoration mass bounds. All budgets are disjoint by selected-mark class.

Consequently the total multiplier is at least 1 for no noneligible marks, 1+c_s for just s, 1/((1-x)(1-y)) for good both, and for bad both at least
$$
1+c_x+c_y+d_x/u+d_y/v\geq1+c_x+c_y+(\sqrt{d_x}+\sqrt{d_y})^2,
$$
because the two edges at the common center have masses u,v with u+v<=1. It is enough to prove each multiplier is at least f(Z)/K.

The first two cases hold by definition. For good both, AM-GM and b<=1/2 give
$$
f(b)(1-x)(1-y)\leq f(b)(1-b/2)^2
=1/3+b^2(1-3b+b^2)/12
\leq 1/3+1/324<K.
$$
Indeed b²(1-2b) has maximum 1/27 on [0,1/2], and 1-3b+b²<=1-2b.

For bad both we need
$$
K+(f(x)-K)_++(f(y)-K)_+
 +(\sqrt{D_x}+\sqrt{D_y})^2\geq f(b).
$$
Call a mass active if f(s)>K.

* Both active: the required square is delta+2xy/3. The function sqrt(delta+s³/3) is convex for s>=0 (differentiate twice). Jensen yields a square at least 4 delta+b³/6, which is at least delta+b²/6>=delta+2xy/3: use 3 delta=1/48>=b²(1-b)/6 on [0,1/2].
* Both inactive: each s+s²<=3 delta=1/48, so b<=1/24. The square is at least Kb and K(1+b)>=f(b) because delta(1+b)>=b²/3.
* One inactive, say x, and y active: the required square is f(b)-f(y)=(x+2xy+x²)/3. D_x=Kx>=x/3, and D_y>=delta>=x/3>=x(2y+x)/3, since x+x²<=3 delta and 2y+x<=2b<=1.

All cases are proved, including zero masses by continuity. Summing the charged inequalities gives the lemma; applying it to the conditional payoff in Section 1 proves W_new/W_old>=1-K=95/144. No finite search or numerical positivity premise is used.

## 3. Limits and next step

The ordinary removable-subset charge cannot certify loss less than 9/25 at the point of four equal marked masses 1/4 in two disjoint complete leaf pairs: its multiplier is ((1+1/4)/(1-1/4))²=25/9 and the payoff is 1. The new result improves that relaxation by charging actual single-deletion restorations, not just removable subsets.

The [one-conflict theorem](../../weighted-hitting-set-deficit/im-results/one-conflict-extension-agent9.md) gives a four-neighbor example with retention 681/1024. It has a half-weight old path and two disjoint singleton rows; the new full row has mark masses 3/8,3/8,1/8,1/8. This upper obstruction applies even to the infimum over exactly two positive disjoint conflict edges: connect the two singleton rows to a new unmarked old center by edges of mass epsilon, reducing their private masses by epsilon and giving the center private mass 1-2 epsilon. No cross-block conflicts arise, and the ratio converges to the one-conflict example as epsilon tends to zero, since W is polynomial in the masses. At this initial checkpoint the matching-conflict infimum was in [95/144,681/1024]; Sections 4–5 strengthen and close the gap. This result is independent of the earlier sharp arbitrary three-neighbor candidate and does not settle the original weighted-deficit conjecture.

## 4. Prescribed-total refinement and near-sharp constant (second checkpoint)

**Strengthened theorem.** Under the same assumptions, \(W_{\rm new}\ge (383/576) W_{\rm old}\). At this intermediate checkpoint the matching-conflict infimum lay in \([383/576,681/1024]\), an interval of width \(1/9216\), closed by Section 5. The proof below uses exact rational scalar certificates, not sampling. Sections 1–3 give the weaker, completely analytic result independently.

### 4.1 General pair-payoff charge

The allocation in Section 2 works for any nonnegative payoff \(f\) on the possible noneligible-mass sums \(0,x,y,b=x+y\), with target \(K>0\). Set
$$
c_s=(f(s)-K)_+,\qquad D_s=Ks-c_s(1-s).
$$
Here \(c_s,D_s\) are the earlier ordinary and reserve coefficients multiplied by K. The proof gives the sufficient conditions
$$
f(0)\le K,\quad (1-s)f(s)\le K,\quad (1-x)(1-y)f(b)\le K,
$$
and
$$
K+c_x+c_y+(\sqrt{D_x}+\sqrt{D_y})^2\ge f(b).
$$
The single inequalities ensure \(D_s\ge0\). These conditions also hold conditionally on an external class invariant under the corresponding replacements.

### 4.2 Refined partial pair bound with a cap on total marked mass

Let the pair payoff be \(f(s)=1-r+s\), where \(1/2\le a\le r\le1\) and its two marks have sum at most a. Define
$$
M=\max\{r^2/3-r^3/27,\;(2ra-a^2)/3\},\qquad K_r=1-r+M.
$$
Then the avoiding pair-payoff is at most \(K_r\) times the full conditional budget. This improves the partial two-mark loss bound \(C(r)=1-r+r^2/3\) whenever a is strictly smaller than r.

Indeed \(K_r\ge(1-r/3)^3\ge8/27\) and \(M\ge r^2/4\). The neither, single, and good-both conditions in Section 4.1 follow from AM–GM:
$$
(1-r+t)(1-x)(1-y)\le (1-r+t)(1-t/2)^2\le(1-r/3)^3,
\quad t=x+y\le a.
$$
The same bound with one mass zero handles singles. For a bad pair, active means \(s>M\). Then \(D_s=M-rs+s^2\) if active and \(D_s=K_rs\) otherwise. With both active, the square root of the quadratic is convex since \(4M\ge r^2\); the squared sum is at least \(4M-2rt+t^2\ge M\). This is exactly the required residual payoff, since \(M\ge(2ra-a^2)/3\ge(2rt-t^2)/3\). With both inactive the required square is \(t-M\le\min(x,y)\) and the squared sum is at least \(4K_r\min(x,y)\).

For mixed activity, say \(x\le M<y\), it suffices to have
$$
M-ry+y^2\ge (1-\sqrt{K_r})^2 x.
$$
Use \(x\le\min(M,a-y)\). We have
$$
(1-\sqrt{K_r})^2\le (1-(1-r/3)^{3/2})^2\le r^2(6-r)/24=:c.
$$
For the second inequality put \(u=\sqrt{1-r/3}\) and cancel \((1-u)^2\); the difference of the two cleared polynomials is
\(9(1+u)^2(1+u^2)-8(1+u+u^2)^2=(u-1)^2(u^2+4u+1)\ge0\).

It remains to show \(M-ry+y^2-c\min(M,a-y)\ge0\) for \(0\le y\le a\). The [exact checker](../sims/matching_four_payoff_agent18.py) covers the triangle \(1/2\le a\le r\le1\) by rational rectangles. On a feasible box use the lower corner value \(M_l\) and upper bounds \(r_h,a_h,c_h\). The expression increases in M and decreases in r,a,c on the feasible region, so its lower bound is
$$
M_l-r_h y+y^2-c_h\min(M_l,a_h-y).
$$
This is two quadratic pieces, split at \(y=a_h-M_l\). The checker minimizes them exactly on their respective closed intervals in \([0,a_h]\) by clamping the quadratic vertex. Every box is certified with a nonnegative minimum, or bisected. This calculation proves the entire mixed region, not merely sampled points.

### 4.3 Outer pair: exact near-sharp estimate

Use the same two-block partition as Section 1. Put \(b=x+y\le1/2\), \(a=1-b\), and \(r=1-z\) for each possible noneligible mass z of block B. Then \(1/2\le a\le r\le1\). Section 4.2 gives the refined conditional inner payoff
$$
F_b(z)=\max\left\{G(z),B_b(z)\right\},
\quad G(z)=((2+z)/3)^3,\quad
B_b(z)=(1-b^2+(1+2b)z)/3.
$$
Thus \(L\le\sum_J F_J F_b(z_J)\). Use Section 4.1 with the outer constant \(K=193/576\) and \(\delta=K-1/3=1/576\).

Both branches satisfy \(F_b(s)\le f(s)=(1+s+s^2)/3\), and \(F_b(b)=f(b)\). Hence the first two conditions hold, as \(f(0)=1/3\), \((1-s)f(s)=(1-s^3)/3\le1/3\). For good both,
$$
(1-x)(1-y)F_b(b)\le(1-b/2)^2(1+b+b^2)/3\le343/1024<K.
$$
The maximum on \(0\le b\le1/2\) occurs at \(b=1/4\) by differentiating.

For the bad pair the exact scalar criterion is equivalent to
$$
x c_x+y c_y+2\sqrt{D_xD_y}\ge b^2/3-\delta(1+b),
$$
where for each s, with other mark \(t=b-s\),
$$
c_s=\left((s+s^2)/3-\delta-\min\{t^2/3,(1-s)^3/27\}\right)_+,\qquad
D_s=\min\{Ks,\delta+s^3/3+\min((1-s)t^2/3,(1-s)^4/27)\}.
$$
These follow by subtracting the smaller of the two losses from \(f(s)\) and using \(c_s+D_s=Ks+s c_s\).

For completeness the zero-margin region is handled analytically, without indefinite subdivision. If both selected branches are G and both active, set \(D(s)=K-(1-s)G(s)>0\). The polynomial
$$
27^2(2D D''-(D')^2)
=8s^6+60s^5+147s^4+56s^3-\tfrac{759}8s^2+\tfrac{1005}{16}s+\tfrac{73}8
$$
is positive on \([0,1/2]\), using \(s^2\le s/2\). Thus \(\sqrt D\) is convex, as is G. Jensen reduces the bad-pair criterion to
$$
3K-2(1-b)G(b/2)-f(b)
=\frac{(2b-1)(8b^3+92b^2+46b-137)}{1728}\ge0,
$$
because \(b\le1/2\). This includes equality at \(b=1/2,x=y=1/4\).

For every other box the exact checker covers \(0\le x\le y,\ x+y\le1/2\) by dyadic rectangles. For an interval \(s_l\le s\le s_h,\ t_l\le t\le t_h\), lower bounds for \(D_s,c_s\) are
$$
D_l=\min\{Ks_l,\delta+s_l^3/3+\min((1-s_h)t_l^2/3,(1-s_h)^4/27)\},\qquad
c_l=\max(0,(s_l+s_l^2)/3-\delta-\min(t_h^2/3,(1-s_l)^3/27)).
$$
The required square root is lower bounded by these two D values; if the residual right side H (bounded using upper b and lower b in the respective terms) is positive, check \(H^2\le4D_{x,l}D_{y,l}\). If both G branches are certified to be active, use the analytic argument instead. All operations on rectangle bounds are exact rational. Exhaustion gives
~~~
inner exact {'split': 1187, 'certified': 1188} max depth 18
outer exact {'split': 293, 'certified': 285, 'analytic': 9} max depth 12
~~~
Therefore \(L\le(193/576)W_{\rm old}\), proving the stronger retention \(383/576\).

The remaining gap to the sharp upper obstruction is exactly \(1/9216\). Conditional optimization alone reaches the outer bound at the equal pair/equal split corner (the good inner profile at single-noneligible outer states, bad inner profile at both-noneligible outer states). Those simultaneous conditional profiles need not be jointly realizable; Section 5 resolves the matching-conflict gap, while overlapping four-neighbor conflicts remain open. No original-problem verified count increment. Independent review and scoped novelty remain pending.

## 5. Sharp matching-conflict theorem (completed third checkpoint)

**Theorem.** Under the assumptions at the top, the optimal universal retention is exactly \(681/1024\). In particular all full adjunctions with at most four marked neighbors and a matching co-leaf conflict graph satisfy
$$
W_{\rm new}\ge \frac{681}{1024}W_{\rm old}.
$$
The path-plus-two-singletons example of Section 3 attains equality. Even when exactly two positive conflict edges are required, its limiting perturbation proves sharpness as an infimum. This closes the matching-conflict frontier of Sections 1–4. It does NOT prove the unrestricted four-neighbor or original weighted-deficit conjecture. Independent review and scoped novelty remain pending.

### 5.1 The crucial invariant-sector partition

For each of the two blocks, label each marked vertex E if eligible, N if noneligible and its marked private portion is avoided, and S if that portion is selected (it is then a singleton). Split the two-block old covers into three disjoint sectors per block:

* E: both vertices E.
* G: both vertices noneligible (N or S), except when both N are the complete two leaves of one selected two-edge star.
* B: one vertex E and the other N or S, or both N forming the complete leaf set of a selected two-edge star (the bad pair).

A replacement of a noneligible N vertex by its own mark, when removable, preserves the sector of its own block: G single and double replacements stay G, while a bad NN pair becomes SE or ES and stays B. All such replacements also preserve the other block's statuses and sector. Indeed they cannot create or remove a selected mark there; an eligible status stays eligible, and a noneligible marked leaf could become eligible only by sharing an old center with a removed mark from the opposite block, excluded by the conflict assumption. The sole extra issue is whether two noneligible marks in the other block become the complete leaf pair of a shrunken star: a removed opposite-block leaf at that center would again be a cross-block conflict. A marked center is eligible and never removed by these operations. Thus the joint sectors and the entire opposite-block state, including its good/bad distinction, are invariant for the corresponding charges.

This partitions the actual old weight and loss into nine joint sector classes. We may prove the desired bound separately on each. All conditional restoration budgets used below are genuine selected-mark classes within the joint sector; no budget is double-counted.

### 5.2 Classes with E or G

If a block is E, it contributes no loss mass and selects no marks. The other block's sharp full two-mark charge (also valid conditionally) gives loss at most \(1/3\) of that class's weight.

In a G block of masses \(u,v\), every avoiding cover has noneligible mass \(u+v\), and both singleton replacements and their simultaneous replacement are valid. The ordinary disjoint restoration budgets therefore prove
$$
W_{\rm G,avoid}\le (1-u)(1-v)W_{\rm G}.
$$
This remains true on every fixed external state class. Hence for G/G we may apply the two factors in sequence and get, for total marked mass \(t\le1\),
$$
L/W\le t\prod_{i=1}^4(1-a_i)\le t(1-t/4)^4\le(4/5)^5<343/1024.
$$

For G/B (or B/G), let \(a\) be the total marked mass of the G block. Condition first on the other block's state and apply the G avoidance bound. The G loss mass when avoiding is a, so the residual payoff on the avoiding B states is \(a+Z_B\). Apply the sharp partial two-mark charge with partial row mass \(r=1-a\) to B; its marked mass is at most r. All budgets stay in the joint sector. Thus
$$
L/W\le (1-a/2)^2 C(1-a)=(1-a/2)^2(1+a+a^2)/3
\le343/1024
$$
for \(0\le a\le1\), by the derivative sign (the maximum occurs at \(a=1/4\)). This is already sharp on the path-plus-singletons witness.

### 5.3 B-only prescribed-total payoff

Only B/B remains. The sector restriction removes the good-both case from the pair-payoff charge of Section 4.1 (and the neither case is absent). Therefore we can use a stronger inner envelope. For \(1/2\le a\le r\le17/20\), with total marked mass at most a, set
$$
M=\max\{r^2/3-r^3/24,(2ra-a^2)/3\},\qquad K_r=1-r+M.
$$
The linear payoff \(1-r+s\) on avoiding states in B is at most \(K_r\) times the B-sector weight. The single condition follows from \(M\ge r^2/4\), since the maximum of \((1-r+s)(1-s)\) is \(1-r+r^2/4\). Both active and both inactive cases of the bad-pair proof in Section 4.2 apply unchanged: \(M\ge r^2/4\), \(M\ge(2ra-a^2)/3\), and \(K_r\ge(1-r/2)^2\ge1/4\). The good-both condition is unnecessary.

In the mixed case we now use \( (1-\sqrt{K_r})^2\le r^2/4\). It remains to prove
$$
M-ry+y^2-(r^2/4)\min(M,a-y)\ge0\qquad(0\le y\le a).
$$
The [new exact checker](../sims/matching_four_sharp_agent18.py) uses the same two quadratic interval minima as Section 4.2, now on \(1/2\le a\le r\le17/20\) with the new M and \(c_h=r_h^2/4\). Monotonicity is identical. All 367 rational terminal rectangles pass, at maximum bisection depth 19. For \(17/20<r\le1\), retain the general envelope of Section 4.2, valid also in the B sector.

### 5.4 The outer B/B charge

As before choose outer block B with smaller total mark mass \(b=x+y\le1/2\). For the inner block use \(a=1-b,\ r=1-z\) conditioned on outer noneligible mass z. Its true marked total is at most a. Section 5.3 and Section 4.2 give the joint-sector inner payoff upper bound
$$
F_b(z)=\frac{1+z+z^2}{3}
-\min\left\{(b-z)^2/3,(1-z)^3/q(z)\right\},
\qquad
q(z)=\begin{cases}24&z\ge3/20,\\27&z<3/20.\end{cases}
$$
In B/B, apply the outer B-only charge with \(K=343/1024\), \(\delta=K-1/3=5/3072\). Singles are valid from \(F_b(s)\le(1+s+s^2)/3\), and \(F_b(b)=(1+b+b^2)/3\). The same bad-pair condition of Section 4.3 is
$$
x c_x+y c_y+2\sqrt{D_xD_y}\ge b^2/3-\delta(1+b)
$$
with
$$
c_s=\left((s+s^2)/3-\delta-\min\{t^2/3,(1-s)^3/q(s)\}\right)_+,\quad
D_s=\min\{Ks,\delta+s^3/3+\min((1-s)t^2/3,(1-s)^4/q(s))\},
$$
where \(t=b-s\). The checker uses the same outward rational rectangle bounds, taking \(q_{\max}=27\) if the interval meets \(s<3/20\), else 24, for the lower D, and \(q_{\min}=24\) if it meets \(s\ge3/20\), else 27, for the lower c. This is safe even across the discontinuity. Positive residual right-hand sides are squared exactly. All 363 terminal rectangles pass, no unresolved or analytic-corner exception, at maximum depth 15. Output:
~~~
B-only inner exact {'split': 366, 'certified': 367} max depth 19
B/B outer exact {'split': 362, 'certified': 363} max depth 15
~~~
Thus every B/B class also satisfies \(L\le(343/1024)W\). Summing all joint sectors proves the sharp theorem.

The key new idea is the joint-sector invariant, not a numerically improved independent charge: the good inner pair and the bad inner pair cannot be interchanged arbitrarily across outer states in one charge class. That removes the gap of \(1/9216\) in Section 4. No original-problem verified count increment. The remaining substantive local question is the sharp factor for four marked neighbors with overlapping conflict edges, where sector invariance no longer holds.

Reproduce from repository root:
~~~
python problems/bipartite-choice-deficit-two/sims/matching_four_payoff_agent18.py
python problems/bipartite-choice-deficit-two/sims/matching_four_sharp_agent18.py
~~~
