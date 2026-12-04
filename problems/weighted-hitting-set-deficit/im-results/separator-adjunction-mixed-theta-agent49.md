# Sharp separator adjunction and arbitrary mixed-theta incidence blocks

Agent 49, 2026-12-04. New restricted all-deficit theorem, not an unrestricted solution of Conjecture 8.2. Independent review, primary-source and novelty checks pending.

## Setup

An old indexed family A has common nonnegative color weights and row masses at most one. For a finite family let W be the sum, over inclusion-minimal hitting sets T, of wt(T)=product of its color weights. Empty family weight is one; an empty row makes the weight zero. Add row D of mass t<=1. A mark is a positive-weight color of D already occurring in A; fresh colors have total mass e. Zero-weight colors can be removed for the weight calculations.

For a positive-weight old minimum T avoiding D, call a mark a bad when some member of T becomes redundant upon addition of a. Then
$
W(A)-W(A+D)=\sum_{T\text{ avoids }D}\operatorname{wt}(T)(1-t+Y(T)),
qquad Y(T)=\sum_{a\text{ bad for }T}w(a).
\tag{1}
$
Indeed all old minima hitting D stay minimal, and every new minimum not old has one unique selected D-color, with its remaining set an old minimum avoiding D. Its D-color can be adjoined exactly if no old selected color becomes redundant. This also proves nonnegative loss. We use W<=1 (and W<=mass of any row): branch on a color of a designated row, project away the rows it hits, and bound the residual minimal-cover sum inductively. Likewise the sum over minima containing a given color u is at most w(u).

**Local swap lemma.** For a mark a of weight y, and an old minimum U avoiding it for which some member becomes redundant on adjoining a, choose deterministically a minimal old cover V contained in U+a and containing a (drop a redundant old color, then minimize). Fix V, R=V-a. Any preimage U=R union X has X a minimal cover of the rows disjoint from R, with a excluded. At least one such row contains a because a is essential in V. Hence the sum of preimage wt(X) is <=1-y. It is <=1-x-y if such a witness row has another forbidden color of weight x; it is <=z when restricting to preimages with some fixed removed color of weight z. These bounds hold with partial old row masses. In particular if H is old minimum weight hitting a, B avoiding weight, and E eligible extension weight including factor y, then yB-E<=(1-y)H, giving B-E<=(1-y)(B+H) (the retention for adding the singleton mark is at least y).

## Theorem 1: marked color separator, arbitrary number of other marks

Suppose c is a mark of weight x and each component of the old incidence graph after deleting color vertex c contains at most one other mark a_i, of weight y_i. There is no restriction on the number of these components, on the number of old rows containing c, or on their structure. Then
$
W(A+D)\ge (1-\exp(-t))W(A),\quad t=x+e+\sum_i y_i .
\tag{2}
$
A sharper finite estimate for loss/F, F=W(A), is
$
\max\left\{(1-x-e)P,\; \max_i \frac{(1-e)(1-x)P}{1-xy_i}\right\},\qquad P=\prod_i(1-y_i).
\tag{3}
$
Mark-free components have y_i=0. If there are no old rows the assertion is immediate. One may assume 0<x<1 and F>0; x=1 forces t=1 and every positive-weight old minimum hits c. The case x=0 follows by deleting its zero weight and using independent one-mark components.

In each component i let A_i be the minimal-cover sum with c forbidden (all its rows retained), B_i the sum after deleting rows containing c, and D_i the weight of minima counted by B_i that also hit every deleted row. Write A=product A_i. If A=0 then all positive-weight old minima hit c, so the loss is zero. Otherwise D_i<=A_i<=B_i. Project a minimum of the A_i family to a deterministic minimal cover U of the B_i rows contained in it. If U hits the deleted rows, it was already the entire minimum. Otherwise the remaining chosen colors form a minimal cover of the missed c-rows: their private witnesses must be among rows missed by U. Those rows have mass <=1-x. Thus
$
A_i-D_i\le(1-x)(B_i-D_i).
$
Normalize d_i=D_i/A_i, s_i=1-d_i, b_i=B_i/A_i; hence 0<=s_i<=1 and b_i>=1+xs_i/(1-x).

Let u_i be the fraction of A_i weight avoiding a_i and v_i the fraction of A_i weight in the D_i subclass avoiding a_i. Then v_i>=(u_i-s_i)_+. Let r_i be the conditional eligible extension mass by a_i on this avoiding subclass (including the weight y_i), so 0<=r_i<=y_i and the swap lemma gives u_i(1-r_i)<=1-y_i. If u_i=0 there is no loss. For a mark-free component use u_i=1,r_i=0.

The old c-containing minima consist of c plus one minimum of each B_i family, with at least one c-row missed. The old c-avoiding minima have weight A. On adding D, every old c-containing minimum survives, and additionally c plus a tuple of D_i-minima avoiding all a_i becomes minimal. The loss of the c-avoiding class follows from (1), with c forbidden there. Consequently
$
F/A=1+x(\prod_i b_i-\prod_i d_i),\quad
(F-W(A+D))/A=\prod_i u_i(1-e-\sum_i r_i)-x\prod_i v_i.
$
Using the preceding bounds, the loss ratio is at most
$
\frac{\prod_i u_i(1-e-\sum_i r_i)-x\prod_i(u_i-s_i)_+}
{1+x[\prod_i(1+xs_i/(1-x))-\prod_i(1-s_i)]}.
\tag{4}
$
The numerator can be assumed nonnegative since actual loss is nonnegative. For fixed other s_j, on [0,u_i] this quotient is fractional linear and achieves its maximum at an endpoint. On [u_i,1] the numerator is constant and denominator increasing. Successive endpoint choices reduce to all s_i=0 or to a nonempty collection of s_i=u_i. In the latter case the numerator is independent of the collection and denominator is increasing with each s_i; keeping just one nonzero index i suffices. The two bounds are therefore
$
\prod_j u_j(1-x-e-\sum_j r_j),
\qquad
\frac{\prod_j u_j(1-e-\sum_j r_j)}{1+xu_i/(1-x)}.
$
Both are increasing in u_j when their numerator is nonnegative. Put u_j=(1-y_j)/(1-r_j), its allowed upper bound. Each resulting expression is nonincreasing in every r_j (differentiate the factor (C-r_j)/(K-r_j) with C<=K); set them to zero to obtain (3). Finally the first term is at most exp(-t); the second is too, by 1-e<=exp(-e), the analogous individual factors for other marks, and
$
\frac{(1-x)(1-y_i)}{1-xy_i}\le\exp(-x-y_i).
$
The latter follows by expanding the logarithm and pairing even powers x^{2k}+y_i^{2k}>=2(xy_i)^k. Endpoints follow by continuity.

## Theorem 2: unmarked color separator, at most three marked components

Suppose c is an old color not in D, of weight x. Deleting its incidence vertex gives components with at most one mark a_i each; at most three components are marked. In any marked component meeting c, assume exactly one row R_i in that component contains c. If a_i is not in R_i, assume there is at most one color u_i other than c,a_i lying in R_i and sharing an old row with a_i (call it the bridge, when it exists). No restrictions apply inside unmarked components. Then (2) holds with t=e+sum y_i, where y_i=w(a_i). In particular the hypotheses hold when c has a unique simple path to each mark, the paths meet only at c, and at most three marks occur. A marked component disconnected from c can be treated independently.

We prove the stronger rational estimate
$
(F-W(A+D))/F\le\max_{S\subseteq\{i:\,a_i\text{ exists}\}}
\frac{1-t+\sum_{i\in S}y_i}{\prod_{i\in S}(1+b_i)},\qquad
b_i=\frac{y_i}{1-y_i/2}.
\tag{5}
$
Take 0<x<1. The endpoint x=0 reduces to independent components, while at x=1 the argument follows by decreasing x slightly (old masses remain <=1) and continuity. Let A_i be the c-forbidden family of all rows in the component, B_i its rows not containing c. An old minimum T avoiding marks either omits c, in which case it consists of local minima of A_i, or contains c, in which case T=c+U with U_i minimal on B_i and at least one c-row missed by U. In the first case any subset S of its bad marks can be swapped independently in A_i using the local swap lemma.

In the second case a bad mark a_i either makes an old U_i-color redundant on B_i (call it B-bad), or makes c redundant without making a U_i-color redundant. The latter is possible for at most one mark, called special: c's sole private witness is R_i, in that marked component, and a_i belongs to R_i. For each B-bad mark choose a deterministic local swap V_i, minimum of B_i contained in U_i+a_i and containing a_i. For the special mark use V_i=U_i+a_i. For a subset S of bad marks use V_i in the selected components, U_i elsewhere. Keep c if any c-row is missed, otherwise drop it. With no special mark selected this always produces a minimal old cover. With the special mark selected it produces a minimal old cover provided no other swapped component has newly missed its R_j: the special mark is then essential on R_i, the remaining selected colors have witnesses on B_i, and c is dropped.

Call the B-bad marks j that newly miss R_j after their local swap conflict leaves of the special mark. Each such a_j is not in R_j, and U_j must contain the bridge u_j, which is removed by the swap. Indeed any removed color hitting R_j had a private B_j-witness, which must be hit by a_j since that color became redundant within U_j+a_j or was subsequently removed: for the latter, its private witness in U_j still must be hit by the final V_j and hence by a_j. Thus the bridge hypothesis applies. Its weight z_j satisfies z_j<=1-x and z_j<=1-y_j. There are at most two conflict leaves. Allow all subsets S of bad marks except those containing both the special mark and a conflict leaf.

### Allocation to outputs

Write s_i=y_i-b_i(1-y_i)=y_i b_i/2. For every allowed swap from T using subset S to its output V, give a charge wt(T) times a product of local multipliers, one per selected mark. The baseline multiplier is b_i. The empty subset has multiplier one. If input and output both contain c, and a selected mark i has a bridge u_i removed by the swap, increase its multiplier to b_i+s_i/z_i (only positive-weight bridges contribute). If a selected special mark i drops c, increase its multiplier to b_i+s_i/x. All remaining multipliers are baseline.

We verify that the total charge to any fixed positive-weight output V is at most wt(V). The output contains precisely the marks in S, so distinct S do not compete. In unselected components the local covers are fixed. In each selected component set R*=V_i-a_i; local preimages are R* plus a minimal cover X of the rows disjoint from R* with a_i forbidden, where local input and output are minimal for the pertinent row family. The local swap lemma bounds their total wt(X) by 1-y_i. For inputs/outputs containing c this is applied on B_i, and the subgroup containing the fixed removed bridge has total wt(X)<=z_i. Its extra allocation therefore costs at most s_i; the baseline costs at most b_i(1-y_i), and the sum is y_i. Multiplying across selected components and including the common c-factor proves the budget when V contains c.

When V omits c there are c-avoiding preimages, each local budget on A_i, and possibly c-containing preimages in which c was dropped. If a c-containing preimage exists, the output has at least one selected mark essential on its c-row: a previously missed c-row became hit by the added mark in that component, and none of the retained colors from the input local cover hits it. Fix any such selected index i for this output. For c-avoiding preimages the local residual at i contains this row with c and a_i forbidden, so its wt(X) budget is at most 1-x-y_i. If no special mark was selected by a c-containing preimage, each selected V_j is minimal on B_j. The total preimage budget before multipliers is thus bounded, relative to the product of common retained color weights, by
$
(1-x-y_i)\prod_{j\ne i,\,j\in S}(1-y_j)+x\prod_{j\in S}(1-y_j)
\le\prod_{j\in S}(1-y_j).
$
All multipliers baseline, which fits the output mass.

If any c-containing preimage selected a special mark i, the output identifies it uniquely: V_i is not minimal on B_i, since a_i is redundant there; all other selected V_j are minimal on B_j. Every c-containing preimage must then have the same special mark, with fixed local U_i=V_i-a_i. This mark has a private c-row in V. The combined budget at i, including baseline and bonus, is
$
b_i(1-x-y_i)+x(b_i+s_i/x)=y_i.
$
Each other selected component has budget <=b_j(1-y_j)<=y_j. Multiplication bounds the total. If there are no c-containing preimages, the local baseline bound alone suffices. The product bounds only enlarge actual preimage classes; thus additional consistency conditions between components cannot invalidate them.

### Lower bound on allocated multipliers

Let G(T) sum the product multipliers over allowed S from a fixed avoiding T. We show G(T)>=product(1+b_i) over its bad marks. If T omits c or has no special mark, all subsets are allowed and all multipliers at least baseline. Otherwise let i be special, C its conflict leaves and N its other bad marks. Whenever a conflict leaf is swapped and the special is not, its R_j becomes missed, so c is retained and the bridge bonus applies. Whenever the special is swapped in an allowed subset, the special bonus applies. Consequently
$
G(T)\ge\prod_{j\in N}(1+b_j)\left[
\prod_{j\in C}(1+b_j+s_j/z_j)+b_i+s_i/x\right].
$
The bracket is >=(1+b_i)product_C(1+b_j). To check this, pad the at-most-two conflict leaves by a formal zero-weight leaf if needed. Set H=s_1(1+b_2)+s_2(1+b_1). The excess bonus over product_C(1+b_j)+b_i is at least s_i/x+H/(1-x)>=(sqrt(s_i)+sqrt(H))^2>=4sqrt(s_i H). It suffices to show
$
4\sqrt{s_iH}\ge b_i[(1+b_1)(1+b_2)-1].
$
Write L_j=1-y_j/2, b_j=y_j/L_j, s_j=y_j^2/(2L_j). Squaring and cancelling gives precisely
$
4L_iL_1L_2[y_1^2(1+y_2/2)+y_2^2(1+y_1/2)]\ge(y_1+y_2)^2.
$
Since y_i+y_1+y_2<=t<=1, product L>=1-sum(y)/2>=1/2, and the bracket is >=(y_1+y_2)^2/2. This proves it, including the empty conflict set.

Summing output budgets gives F>=sum_{avoiding T} wt(T)G(T). Combining (1) with the lower bound on G proves (5). Moreover
$
1+b_i=\frac{1+y_i/2}{1-y_i/2}\ge e^{y_i},
$
by the positive odd-power logarithmic series. For 0<=Y<=t<=1, (1-t+Y)e^{-Y} is nondecreasing in Y and at most e^{-t}. This proves (2). The proof does not assert a similar estimate for arbitrary four or more marked components with multiple conflict leaves.

## Corollary: arbitrary assemblies of mixed and color-color theta blocks

An incidence theta block is the union of three internally vertex-disjoint paths between two branch vertices. For every normalized indexed family whose incidence blocks are edges, cycles or theta blocks having at least one color branch vertex, the all-deficit inequality
$
W\ge p^\delta,\qquad p=1-e^{-1},\quad\delta=m-\tau
\tag{6}
$
holds. Arbitrary assemblies, path lengths, ranks, frequencies, deficits and real normalized weights are allowed. More generally the same conclusion holds when some tau-preserving inclusion-minimal row subfamily contains both branch rows of every row-row theta block. The all-theta-block problem without that restriction is not yet resolved here.

Proof. Remove zero-weight colors (tau can only increase, so proving the stronger resulting inequality suffices); connected subgraphs of the original blocks are still edges, cycles, or subthetas. Take a tau-preserving row-critical subfamily. By the critical-core and normalized row-articulation decomposition of [the incidence-cactus theorem](berge-cactus-critical-agent49.md) and [the isolated theta theorem](theta-incidence-and-mark-conflicts-agent49.md), its W is >=p raised to its own deficit. Restore omitted rows D one at a time; each has the same mass one and increments deficit by one.

Partition D's old marks by the old incidence components and leave fresh colors separately. Marks in a common component belong to one original block containing D: any two such neighbors of D have a simple connecting path avoiding D and hence lie on a common cycle with D. At most three marks lie in such a block, and groups of size <=2 admit sharp partial adjunction by the general one/two-mark estimate in the cactus proof. Three marks occur only when D is a branch row in a mixed theta (or a row-row theta branch, excluded from omitted rows by hypothesis). To connect all three marks after D removal the three original paths to the color branch c must be intact; attachments from other blocks cannot connect different vertices of this block. If the branch vertices are adjacent, c is itself a mark; deleting c separates the other two, so Theorem 1 applies. Otherwise c is unmarked, and its deletion separates all three marks, each in a component with just one c-incident row and a unique simple path from c to the mark. The bridge uniqueness in Theorem 2 follows: if the mark is not in R_i, any two distinct bridge colors would give two distinct simple paths c-R_i-u_i-S-a_i. Thus Theorem 2 applies.

For completeness independent components combine multiplicatively at the loss level: let F_i be their old weights, U_i the fraction avoiding local marks, E_i the normalized eligible extension mass from those minima. The normalized total loss is
$
\prod U_i (1-e)-\sum_i E_i\prod_{j\ne i}U_j
\le (1-e)\prod_i(U_i-E_i)
$
when each U_i>0; the inequality follows from 1-e-sum r_i<=(1-e)product(1-r_i), r_i=E_i/U_i in [0,1]. Zero U_i causes no loss. Each partial component estimate gives U_i-E_i<=exp(-mass_i), and 1-e<=exp(-e). Thus full restoration retains at least p, proving (6) by induction. This strictly extends the color-color-only arbitrary assembly result, and removes all restrictions on mixed theta blocks.

## Reproduction and status

[Exact Python checker](../sims/separator_adjunction_agent49.py) (standard library plus the exact mass routine in [common-color checker](../sims/common_color_merge_agent49.py)):
- 1,494 positive-weight marked-separator trials (791 with >=2 other marks) satisfy (3), including partial row masses.
- 1,268 unmarked-separator trials verify every local output budget, exact old/new loss identity, individual G(T) bound and final (5). Among these are 360 special-mark input covers, 32 with a single conflict leaf and 89 with two. The crafted double-conflict instances are included.
All comparisons use rational arithmetic. The general theorems are analytic and do not rely on these diagnostics. Next: remove the restriction on omitted branch rows of row-row theta blocks via a row-separator charging argument, or extend the separator budget to more than two conflict leaves. No original verified increment; primary literal conjecture statement, independent review and external priority remain pending.
