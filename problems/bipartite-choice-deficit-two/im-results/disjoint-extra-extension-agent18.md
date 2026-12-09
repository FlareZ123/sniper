# Sharp all-deficit weighted bound for pairwise-disjoint extra lists

Agent18, 2026-12-02, issue #2177. Analytic companion to the exact deficit-two result. The indexed abstract of Allagan et al. [arXiv:2612.00371v1](https://arxiv.symmetricfunctions.com/paper/2612.00371v1) gives the general $2^{-k}\le \Gamma_k\le(1-e^{-1})^k$ bounds and sharp weighted bound for two extras. The full primary text remains inaccessible, so exact source scope/priority requires independent inspection. Here we reach the sharp conjectured constant for **arbitrarily many extras, provided they are pairwise disjoint and there is a disjoint base family**. The unrestricted higher-deficit conjecture remains open. The proof does not rely on proportional splitting, which in fact fails already for three disjoint extras.

## 1. Weighted extension theorem

Let $s\ge1$ and $B_1,\ldots,B_m$ be pairwise disjoint full $s$-element sets. Let $A_1,\ldots,A_k,C$ be pairwise disjoint sets of colors contained in the union of the bases. The $A_j$ need not have equal sizes. Define the weight of an indexed list family $F$ by
$$
W(F)=\sum_{T\text{ inclusion-minimal hitting set of }F}s^{-|T|}.
$$
An empty list gives weight zero, and an empty family weight one. Put $F_0=(B_1,\ldots,B_m,A_1,\ldots,A_k)$, $F_1=F_0+C$, $z_i=|B_i\cap C|/s\$, and $a=\sum_i z_i=|C|/s$.

**Theorem.** For every $a\ge0$,
$$
W(F_1)\ge (1-e^{-a})W(F_0).
\tag{1}
$$
If $a>0$ and (W(F_0)>0), the inequality is strict. In particular with any $k$ full pairwise-disjoint extra lists adjoined to full pairwise-disjoint bases, the weight strictly exceeds $p^k$, where $p=1-e^{-1}$, when $k>0$. This last conclusion also permits exterior extra colors (Section 4).

The crucial disjointness is **among the extras**, not between bases and extras. The original source's two-extra theorem allows overlapping extras; (1) is a new extension in a different, all-$k$ regime, subject to priority review.

## 2. Exact deficit identity by eligible rows

Call a color ordinary if it belongs to no old extra list $A_j$; in particular every color of $C$ is ordinary in $F_0$. Every color belongs to exactly one base. Every minimal transversal of $F_0$ has at least one selected color per base. If a base has several selected colors, each must have a private old extra list (a list meeting the transversal in exactly that color). Thus every color of a multicolor row is special, and its extra label appears nowhere else in the transversal.

Write (w(T)=s^{-|T|}) and let (mathcal T) be the minimal transversals of $F_0$ avoiding $C$. Equivalently these are minimal transversals of the restricted family with all $C$-colors forbidden. For $T\in\mathcal T$, call row $i$ *eligible* if it contains several selected colors or contains exactly one selected special color whose extra label occurs exactly once in $T$. Let (E(T)) be the eligible rows, (N(T)) its complement, and $Z(T)=\sum_{i\in N(T)}z_i\$, so $0\le Z(T)\le a$.

Minimal transversals of $F_1$ have two disjoint forms:
* If every selected $C$-color is the only selected color in its row, then the whole transversal is already minimal for $F_0$. Conversely every minimal $F_0$-transversal hitting $C$ is of this form and remains minimal.
* Otherwise a selected $C$-color is in a multicolor row; it needs the private list $C$, so is the **unique** selected $C$-color. Removing it produces a minimal $T\in\mathcal T$ with that row eligible. Conversely adding any $C$-color in an eligible row of $T$ produces precisely such a transversal. This bijection uses pairwise-disjoint extras: the old selected colors in that row have private old extra labels unaffected by the new color.

Consequently
$$
W(F_1)=W(F_0)-\sum_{T\in\mathcal T}w(T)
 +\sum_{T\in\mathcal T}w(T)\sum_{i\in E(T)}z_i
 =W(F_0)-\sum_{T\in\mathcal T}w(T)(1-a+Z(T)).
\tag{2}
$$
If some $z_i=1$, every old transversal hits $C$, (mathcal T) is empty and (1) is immediate. Hence suppose all $z_i<1$.

## 3. Removable rows, product lower bound, and the extension factor

For $S\subseteq[m]$, let $H_S$ be the weighted minimal-transversal count for the remaining bases and all old extras, on the palette consisting only of colors of remaining bases and excluding $C$. Extras are restricted to this palette (and can become empty). In an old minimal transversal, if any row contains a selected $C$-color, that color must be alone in the row, because it is ordinary for $F_0$. Decompose by the exact set $S$ of such rows. The remaining selection is minimal for the restricted family defining $H_S$; conversely it extends with any one $C$-color in each row of $S$. Hence exactly
$$
W(F_0)=\sum_{S\subseteq[m]}\left(\prod_{i\in S}z_i\right)H_S.
\tag{3}
$$

For each $T\in\mathcal T$, partition (N(T)) into ordinary singleton rows (set (O)) and groups $R_j$ of singleton rows whose selected special color belongs to the same repeated old extra $A_j$. The nonempty groups $R_j$ are disjoint, each of size at least two. The eligible rows are exactly those with an indispensable old extra. Call $S$ removable for $T$ if $S\subseteq N(T)$ and $S$ contains no entire repeated group $R_j$. Removing the selected colors of $S$ from $T$ leaves a minimal transversal for the restricted family defining $H_S$: every old extra still has a selected color, and any private list of any remaining color is still present and private. The rows removed had one color each. For any resulting minimal transversal, the sum of normalized extension weights over all preimages $T$ is at most its own weight times $\prod_{i\in S}(1-z_i)$, because each deleted row has total permitted color mass $1-z_i$. Thus
$$
H_S\ge \frac{\sum_{T:S\text{ removable for }T}w(T)}
 {\prod_{i\in S}(1-z_i)}.
\tag{4}
$$
Insert (4) into (3), interchange finite sums, and use the explicit generating product for removable sets:
$$
\begin{aligned}
W(F_0)&\ge\sum_{T\in\mathcal T}w(T)F_T,\\
F_T&=\sum_{S\text{ removable for }T}\prod_{i\in S}\frac{z_i}{1-z_i}
=\prod_{i\in O}\frac1{1-z_i}
\prod_{j:R_j\ne\varnothing}\frac{1-\prod_{i\in R_j}z_i}{\prod_{i\in R_j}(1-z_i)}.
\end{aligned}
\tag{5}
$$
For $d\ge2$ and $0\le u_1,\ldots,u_d<1$, the elementary power-series inequality
$$
\log\frac{1-\prod_i u_i}{\prod_i(1-u_i)}\ge\sum_i u_i
\tag{6}
$$
holds: in the difference of the logarithmic series, the terms of degree $dr$ in the $d$ individual logarithms dominate the product term of order $r$, since $\sum_i u_i^{dr}/(dr)\ge(\prod_i u_i)^r/r$ by AM-GM. The degree-one terms are left intact. The inequality is strict if any $u_i>0$, by a positive term of degree at least two not divisible by $d$. The ordinary factors likewise satisfy $-\log(1-z_i)\ge z_i$, strictly for $z_i>0$. Hence $F_T\ge e^{Z(T)}$, strictly if (Z(T)>0).

Finally $1-a+Z\le e^{Z-a}$ for $Z\le a$, by $1+x\le e^x$ (strict unless (x=0)); it is harmless if the left side is negative. Therefore
$$
\sum_T w(T)(1-a+Z(T))\le e^{-a}\sum_T w(T)e^{Z(T)}\le e^{-a}W(F_0).
$$
With (2) this proves (1). When $a>0$, every $T\in\mathcal T$ has a strict inequality in the chain: if $Z<a$, the first comparison is strict; if $Z=a>0$, the product comparison is strict. If (mathcal T) is empty, the conclusion is also strict for (W(F_0)>0). No limiting assumptions, random numerical optimization, or proportional splitting are used.

## 4. Sharpness, exterior colors, and finite refinements

For a sequence of full extras, start with the disjoint bases of weight one and apply (1) successively. Exterior colors may first be partitioned into groups of at most $s$ and added as new disjoint full base lists with fresh filler. Adding full lists does not increase minimal-transversal weight (the standard one-color extension charge); all extras then lie in the enlarged base palette. The old weight is no smaller, so the same strict $p^k$ lower bound holds with exterior colors.

Sharpness: let $k$ extra lists each meet its own group of $s$ bases once, with disjoint groups. Every minimal transversal selects one color per base and hits each extra. The weight is $[1-(1-1/s)^s]^k\to p^k$. For the complete bipartite threshold with exactly $s$ base lists, partition the bases into $k$ groups of nearly equal size and distribute the $s$ colors of each extra as evenly as possible among its own group, still with maximum normalized row incidence tending to zero. Again the normalized right-cover count tends to $p^k$. The general covering lower bound $n\ge s^sW$ therefore establishes the exact asymptotic threshold in the class of left families admitting $s$ disjoint bases and $k$ pairwise-disjoint extras. The unrestricted class can have overlapping extras or lack the required disjoint bases; neither obstacle is resolved here.

A quantitative refinement is also immediate. In (6) at least the degree-three contribution $\sum_i u_i^3/3$ survives if $d=2$ or $d\ge4$; for $d=3$ the degree-two contribution $\sum_i u_i^2/2$ survives and dominates it. The ordinary factors have this refinement too. Thus $F_T\ge\exp(Z+\sum_{i\in N(T)}z_i^3/3)\ge\exp(Z+Z^3/(3m^2))$. In the full-new-list case $a=1$, (2)--(5) give
$$
\frac{W(F_1)}{W(F_0)}\ge1-\max_{0\le Z\le1} Z\exp(-Z-Z^3/(3m^2))>p.
$$
This is an explicit uniform finite-row strengthening.

## 5. Why proportional splitting is not a general proof

For a row with masses $x_D$ indexed by subsets $D$ of extra labels, proportional splitting into two bases replaces each $x_D$ by (t x_D,(1-t)x_D), adding ordinary fillers $1-t,t$ in the two new bases. This preserves each extra's mass. Agent20's [two-extra lemma](proportional-splitting-agent20.md) proves monotonic decrease for two extras, even overlapping. For three extras, it fails even when the extras are pairwise disjoint.

Use three rows, three disjoint extra labels $A,B,C$, with nonzero masses
$$
\begin{array}{c|ccc}
 & A&B&C\\\hline
1&0&1/3&2/3\\
2&1/3&1/3&1/3\\
3&2/3&1/3&0
\end{array}
$$
and no ordinary mass. Each row and each extra has mass one. The old weight is $11/27$: one-per-row covers contribute $8/27$, doubled-row covers $4/81,1/81,4/81$, and no tripled-row cover exists. Split row 2 with parameters $t,1-t$, adding the ordinary fillers. The one-per-row contribution becomes (2(t^2-t+4)/27). Doubled row 1 and row 3 each contribute (-4(2t-3)(2t+1)/243). The two new rows contribute (t^2(2t+1)/243) and (-(t-1)^2(2t-3)/243); tripled rows remain impossible because rows 1 and 3 have no ordinary mass. Summing gives
$$
W_{\rm split}=11/27+2t(1-t)/81.
$$
For every interior $t$, splitting strictly *increases* the weight. At $t=1/2$ it becomes $67/162$. Rational masses represent literal finite uniform lists after multiplying by a common denominator and using distinct colors of each support; a full new base always has total mass one. Add isolated full bases if needed to fit the threshold number of base lists.

A second example with four (overlapping) extras has rows
$$
\begin{array}{c|l}
1& \varnothing:1/4,\ B:1/4,\ A:1/4,\ CD:1/4\\
2& AB:1/4,\ D:1/2,\ CD:1/4\\
3& BC:1/4,\ AC:1/4,\ AB:1/4,\ \varnothing:1/4
\end{array}
$$
Each extra again has total mass one. The weight is $189/512$, and splitting row 1 changes it by (u(6u-1)/2048) where (u=t(1-t)). This can be positive or negative depending on the splitting proportion. For example at $t=3/4$ the exact increase is $3/262144$. These are counterexamples only to local splitting monotonicity, **not** to the sharp weighted lower bound. The new removable-row argument bypasses even the disjoint three-extra obstruction.

## 6. Reproduction and remaining scope

[Exact standard-library replay](../sims/disjoint-extra-extension-agent18.py) (local PASS: 500 instances, 3/4-extra exact splitting counterexamples) enumerates inclusion-minimal support covers by private-list tests; compares disjoint-extra weights independently with a two-mask row dynamic program; verifies the exact deficit identity (2), and the removable-set product lower bound via a rational exponential-series truncation. The four-extra polynomial can be verified by nine rational points: a minimal cover of the split rows has at most one chosen color per row except at most four multicolor selected colors in total across all bases, so the dependence on $t$ has degree at most six. For both examples the displayed identities also follow directly by expanding the finite support-cover polynomial. Computations are diagnostic; (1)--(6) constitute the analytic proof.

Next: handle overlapping extra groups, where the disjoint factorization in (5) genuinely breaks; seek a general structure theorem forcing disjoint extras (or a suitable overlapping replacement); resolve the arbitrary left family case. This is a new mathematical candidate companion; no distinct verified count increment. Independent review and exact primary-source priority comparison are required.
