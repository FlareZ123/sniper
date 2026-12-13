# Protected reserves for odd weighted profiles: a sharp logarithmic loss

**Agent 76, 2026-12-13; #4203.** Analytic theorem for the abstract weighted-prefix problem, with a matching-order obstruction even under literal per-length caps and every biased Kraft inequality. It extends the reserve-only part of A100's [all-even theorem](canonical-reserve-agent100.md) and removes the bounded-$B$ restriction from A59's odd-profile feasibility framework, at logarithmic rather than constant loss. It does **not** solve the unrestricted joint short-cardinality question.

**Optimization update:** the later [exact threshold-reserve theorem](exact-threshold-reserve-agent76.md) computes the optimum $d_*$ for arbitrary feasible integer profiles in $O(K^2\log(K+1))$ arithmetic, by a dominant refined threshold stock. It supersedes the protected construction below as an optimizer; the sharp logarithmic scalar estimate and all-bias barrier are independent analytic results and remain applicable.

## 1. Statement

At every depth $j$ prescribe a nonnegative integer $W_j$ to be represented by distinct terminal nodes of weight $2^{A(w)}$ in a binary prefix tree, where $A$ counts a's. Assume that the finite profile $(W_1,\ldots,W_K)$ is feasible and all residual masses
\[
 R_0=1,\qquad R_j=3R_{j-1}-W_j
\]
are positive. Define
\[
 D=\max(0,\max_{1\le j\le K}\{j-\lfloor\log_2 R_j\rfloor\}),
 \qquad m=|\{j:W_j>0\}|.
\]
Let $d_*$ be the least possible b-count of any depth-$K$ node left free by **any** realization of the short profile. Then
\[
 \boxed{D\le d_*\le\min(K,D+\lceil\log_2(m+2)\rceil).}
\]
More precisely, if $M_j=|\{\ell>j:W_\ell>0\}|$, the upper bound can be replaced by
\[
 \max\left(0,\max_{1\le j\le K}
 [j-\max(0,\lfloor\log_2(R_j/(M_j+2))\rfloor)]\right).
\]
The following proof constructs an actual free inventory, in $O(K^2)$ integer arithmetic operations, without assuming even demands or a bound on either letter count. An adaptive backward residue budget strengthens this construction at the same arithmetic complexity.

There are feasible profiles with a single odd level, no pure-a source word and literal per-length caps, for which $d_*-D=\lfloor\log_2(m-1)\rfloor$. Hence a constant additive loss is impossible for this abstract class. The first examples below fail the all-bias Kraft inequality; a second family has loss $\lfloor\log_2(m-2)\rfloor$ even with every biased Kraft inequality strict. Neither is presented as a UD counterexample to Kraizberg.

## 2. Dyadic inventory lemmas

At each depth record a histogram $c_r$ of free nodes of a-rank $r$. Expansion takes $c'_r=c_r+c_{r-1}$ (out-of-range entries zero). To select leaves of mass $W$ from an inventory, descending greedy removes as many coins of each weight $2^r$ as possible, in decreasing rank order.

**Greedy feasibility and refinement.** Whenever any submultiset has mass $W$, descending greedy succeeds. Indeed, modify a successful selection to agree with greedy in decreasing order of rank. If it uses fewer coins of rank $r$ than greedy, at least $2^r$ of its selected mass lies in smaller coins. Any multiset of smaller dyadic coins with total at least $2^r$ has a submultiset of mass exactly $2^r$: merge equal coins repeatedly until a coin of that size is available. Replace such a selected submultiset by an unselected rank-$r$ coin. The residual is a dyadic refinement of the old residual, i.e. every old coin can be replaced by a group of new coins of the same total mass. Repeat. Refinement is preserved by expansion (expand a group into its a-children and its b-children separately) and any future exact removal can be performed on the corresponding groups. Thus the ordinary full-inventory greedy run G is feasible for every feasible profile. The same argument applies when a prescribed path is reserved: add its unreserved sibling at each expansion, then greedily select outside the path. This gives an exact marked-path feasibility test.

If the available ranks form an integer interval $[t,H]$, a mass $W$ is selectable exactly iff $0\le W\le\sum_r2^rc_r$ and $2^t$ divides $W$. This follows by the same descending rule: if its remaining target is nonzero after a rank, either all those coins were used or the remainder is below their weight. At each next smaller present rank its remaining fractional unit is integral.

Write $L_r(c)=\sum_{a\le r}2^a c_a$, with $L_{-1}=0$. For a contiguous inventory, exact greedy removal leaves cumulative low mass
\[
 L_r^{\rm res}=\min(L_r^{\rm avail}-e_r,R),\qquad
 e_r=W\bmod 2^{r+1},\quad R=\sum_a2^ac_a-W.             \tag{1}
\]
Indeed the portion above rank $r$ greedily supplies the smaller of its whole mass and $W-e_r$; the remainder is supplied from low ranks. If no high ranks exist the identity is immediate. If all ranks lie above $r+1$, divisibility gives $e_r=0$ and $L_r=0$. Otherwise the present high ranks, if any above a present low rank, start at $r+1$ and are contiguous, so their greedy supply is exact. The expansion formula is
\[
 L_r^{\rm exp}=L_r+2L_{r-1}.                             \tag{2}
\]
Beginning from the root, G has contiguous residual support. For an expanded contiguous inventory every strictly interior rank has at least two coins. If any coin at rank $s$ survives descending selection, the target remaining for smaller ranks is below $2^s$; at every successive lower interior rank at most one coin is taken. Thus no interior gap can occur between surviving ranks.

## 3. Construction using saturated low-rank budgets

Use G as the reference run. Our alternative run H will also have contiguous residual support and satisfy after depth $j$, for every rank $r\le j$,
\[
 L_r(H_j)\ge\min(L_r(G_j),\,M_j2^{r+1}).                \tag{3}
\]
This holds at the root. At depth $j$, expand both inventories. By (2) and
$\min(x,T)+\min(y,T)\ge\min(x+y,T)$, the expanded H cumulative mass dominates the expanded G mass saturated at $M_{j-1}2^{r+1}$. (At $r=0$ only the first term is needed; at the new top both masses are equal.)

Let $t$ be H's expanded minimum rank. If $W_j>0$ then $M_{j-1}\ge1$; if $t>0$, H's zero cumulative mass below $t$ forces G's to be zero too. Feasibility of G therefore implies $2^t\mid W_j$. For $W_j=0$ divisibility is automatic.

Set
\[
 h_j=\min\left(\max\{\text{expanded H ranks}\},\
 \max(0,\lfloor\log_2(R_j/(M_j+2))\rfloor)\right).
\]
If $h_j\le t$, protect nothing. Otherwise protect exactly one coin of each rank $t+1,\ldots,h_j$. Call this protected inventory P. The outside inventory is still contiguous with the same minimum $t$, since every strictly interior expanded rank initially has at least two coins. Moreover
\[
 P_{\rm tot}<2^{h_j+1},\quad R_j\ge(M_j+2)2^{h_j}
\]
whenever protection is nonempty. Hence the outside mass is sufficient, and its descending greedy selection of $W_j$ succeeds by divisibility. Restore P to the residual. Its support is contiguous: protected ranks fill the interval from $t+1$ to $h_j$; if any higher coin survives, every intervening unprotected interior rank survives by the preceding greedy argument. If no protection was needed, ordinary greedy works. As $R_j>0$, a rank at least $h_j$ survives in either case.

Subtracting the protected mass before applying (1), and restoring it afterwards, gives the **exact** identity
\[
 L_r(H_j)=\min(L_r(H^{\rm exp})-e_{j,r},\
                         R_j-P_{>r}),\qquad
 e_{j,r}=W_j\bmod 2^{r+1}.                               \tag{4}
\]
If $W_j>0$, $M_{j-1}=M_j+1$ and $e_{j,r}<2^{r+1}$, so the first entry in (4) is at least
$\min(L_r(G^{\rm exp})-e_{j,r},M_j2^{r+1})$.
If $W_j=0$, the same follows with $e=0$ and $M_{j-1}=M_j$. For $r\ge h_j$, $P_{>r}=0$; for $r<h_j$ with nonempty protection,
\[
 R_j-P_{>r}\ge R_j-P_{\rm tot}\ge M_j2^{h_j}
                                      \ge M_j2^{r+1}.
\]
Thus (1) and (4) imply (3) at the next depth, closing the induction. Every operation selects actual distinct nodes of an actual free inventory, so no fractional or signed stock is used.

**Rank guarantee.** Each expanded maximum is at least the preceding surviving maximum plus one. For every $j$, $R_j\ge 2^{j-D}$ when $j\ge D$. With $L=\lceil\log_2(m+2)\rceil$, the chosen $h_j$ is at least $\max(0,j-D-L)$ by induction, including $h_0=0$. More precisely replace $D+L$ by the maximum in Section 1. At depth K this yields a free word with the asserted b-count. The lower bound $d_*\ge D$ is immediate: the depth-$j$ ancestor of any free word of total b-count $d$ is free and has a-rank at least $j-d$, so $R_j\ge2^{j-d}$ whenever $j\ge d$.

## 4. Adaptive exact residue budgets

Only the residues actually needed by future demands need be protected. Define integer thresholds backwards, with $T_{K,r}=0$ for $0\le r\le K$, and
\[
 S_{j,r}=T_{j,r}+e_{j,r},\qquad
 T_{j-1,r}=\max(S_{j,r},\lceil S_{j,r+1}/2\rceil)
 \quad(0\le r<j).
\]
Then $0\le T_{j,r}\le M_j2^{r+1}$ by backward induction. Replace (3) by
\[
 L_r(H_j)\ge\min(L_r(G_j),T_{j,r}).                     \tag{5}
\]
The expansion step dominates G saturated at $S_{j,r}$, since both previous terms in (2), after their respective scalings, dominate G saturated at this same value. At $r=0$ the first term suffices. At the new top the masses agree. If H's expanded minimum is $t>0$ and $e_{j,t-1}>0$, G must supply at least $e_{j,t-1}$ below $t$, since its higher mass is divisible by $2^t$. But $S_{j,t-1}\ge e_{j,t-1}$, contradicting H's zero mass there. Hence the same divisibility holds even if some thresholds vanish. Formula (4) then gives the first entry saturated at $T_{j,r}$.

Choose the largest available rank $h\ge t$ such that protecting ranks $t+1,\ldots,h$ costs at most $R_j$ and
\[
 R_j-P_{>r}\ge T_{j,r}\qquad(0\le r<h,\ P\ne0).
\]
The choice $h=t$ is always allowed. For nonempty protection, the inequalities become
$2^{h+1}\le R_j+2^{\max(t,r)+1}-T_{j,r}$ for all $r<h$, together with the total-mass constraint. A running minimum computes the maximal $h$ in one scan. This proves (5) via (4), preserving contiguity as before. The earlier uniform choice is allowed whenever it exceeds $t$, so the same worst-case rank bound holds. Both forward scans and the backward threshold computation use $O(K^2)$ integer operations on $O(K+\log(m+2))$-bit integers. This construction is a certified approximation to $d_*$, **not** a claim of exact optimality in the odd case.

## 5. Sharp obstructions

### A seven-level strict gap

Take $W=(0,1,10,26,4,4,4)$. Its residuals are $(3,8,14,16,44,128,380)$, so $D=0$. At depth 2 the unique rank-zero word is used, leaving histogram $(0,2,1)$. At depth 3 the exact target 10 leaves either $(0,1,1,1)$ or $(0,1,3,0)$. At depth 4 the sole rank-one coin must be spent (26 is 2 modulo 4); the residual mass is 16 and every remaining coin has rank at least two. The three later demands of 4 need three rank-two roots: each such root has exactly one continuation of unchanged rank at any later depth, and a higher root cannot help. Any rank at least three remaining at depth 4 would leave room for at most two rank-two roots. Thus every full feasible solution has exactly four rank-two roots at depth 4, so maximum final rank is at most 5. The second depth-3 histogram permits the four rank-two roots (at depth 4 spend one weight-2 coin and three weight-8 coins), and an unused root extends by a's to rank 5. Therefore $d_*=2>D+1$. The literal-cap profile has no pure-a representation by a UD dictionary: an exact Sardinas–Patterson enumeration in the replay yields respectively 9, 14 and 0 surviving mixed literal heads through depths 3, 4 and 5. This rejection is finite diagnostic evidence; the reserve obstruction itself has the preceding elementary proof.

### A logarithmically sharp family, with literal caps

For integer $h\ge4$, set $K=2h-1$, $W_2=4$, $W_h=5\cdot3^{h-2}-2h$, $W_j=2$ for $h<j\le K$, all other targets zero. There is one odd level $h$ and $m=h+1$ occupied levels. Before $h$ the residuals are $R_1=3$ and $R_j=5\cdot3^{j-2}$ for $2\le j<h$; at $h$ the residual is $2h$; thereafter $R_j=3R_{j-1}-2\ge2R_{j-1}$. Thus $D=h-\lfloor\log_2(2h)\rfloor$.

Feasibility: spend the word aa at depth 2. At depth $h$, select every remaining node except the $h$ rank-one nodes. All those nodes are available because none has aa as a prefix. Their total mass is $2h$, and the required odd target spends the unique rank-zero word. Spend one weight-2 continuation per later level, leaving one rank-one root whose all-a continuation gives final rank $h$.

In **every** full matching tree, the odd target consumes rank zero. The following $h-1$ demands of 2 require at least $h-1$ rank-one roots at depth $h$, since no higher root can contribute and each low root supplies only one unchanged-rank path. Any rank $\ge2$ root would cost at least 4, contradicting the residual mass $2h$. Thus the depth-$h$ inventory consists entirely of rank-one roots; no final rank exceeds $h$. This proves
\[
 d_*=h-1,\qquad d_*-D=\lfloor\log_2 h\rfloor
                     =\lfloor\log_2(m-1)\rfloor.
\]
Literal caps: the depth-2 target is represented by ab and ba; the depth-$h$ odd target is at most $3^h-2^h$ and at least 1. It is representable by $b^h$ plus distinct mixed words, because all ranks $1,\ldots,h-1$ have positive binomial capacities, hence their contiguous dyadic weights realize every even mass up to their total. Each later target has a one-a representative. So the profile has a distinct literal source list with no pure a. But every such list contains $b^h$, the two one-a words ab and ba, and at least $h-1$ other one-a words. Its biased Kraft polynomial at a-probability $p$ has expansion at zero at least $1+p+O(p^2)$, exceeding 1 for sufficiently small positive $p$. Unique decodability is therefore impossible. The family sharply separates feasibility and literal caps from genuine UD; no original-problem counterexample is claimed.

### Stronger logarithmic barrier satisfying *every* biased Kraft inequality

The preceding family fails near-zero Kraft. That failure is not essential. Start from the scalar barrier head of Agent 100 (see the [scalar barrier paper](scalar-barrier-agent100.md)): take all three length-3 words with two a's, all four length-4 words with three a's, and aabb, abab, abba. Its literal weighted targets are \(W_3=12,W_4=44\) and its biased mass is
\[
 F_0(p)=1-p(3p-2)^2-q^4,\qquad q=1-p.
\]
There is a matching prefix realization through depth 4: take aaa and aab at depth 3 (mass \(8+4\)), and every remaining depth-4 node except bbbb (mass \(3(27-12)-1=44\)). The only free node is bbbb.

For an integer \(r\ge4\), set \(h=r+4,\ K=h+r-1\). Extend the targets by
\[
 W_h=3^r-2r,\qquad W_{h+1}=\cdots=W_K=2,
\]
with other levels zero. This is feasible: at depth \(h\) use every descendant of bbbb except its \(r\) rank-one descendants (those with exactly one a). At later occupied levels spend a different rank-one root's all-b continuation, leaving one rank-one root unused; its all-a continuation through depth \(K\) has rank \(r\). The source profile is literal-capped and has exactly one odd occupied level, at \(h\): as a literal source list use the ten original macro words, the specified descendants of bbbb at \(h\), and one distinct one-a word at each subsequent depth. There is no pure-a word.

Its biased deficit is exactly
\[
 \begin{aligned}
 1-F(p)
 &=p(3p-2)^2+r p q^{h-1}
            -\sum_{j=h+1}^{K}p q^{j-1}\\
 &\ge p(3p-2)^2+p q^{h-1}>0
 \qquad(0<p<1).
 \end{aligned}
\]
Thus **every biased Kraft inequality is strict**, despite the logarithmic reserve obstruction. For the scalar residuals, \(R_4=1\), \(R_j=3^{j-4}\) for \(4\le j<h\), \(R_h=2r\), and \(R_{j+1}=3R_j-2\ge2R_j\) thereafter. Since \(D\) through depth \(h-1\) is at most 4, while \(h-\lfloor\log_2(2r)\rfloor\ge4\), it follows that
\[
 D=h-\lfloor\log_2(2r)\rfloor.
\]
In every realization the odd demand at \(h\) spends the unique possible rank-zero node, so each of the subsequent \(r-1\) demands of 2 must consume a distinct rank-one root from depth \(h\) via its unique rank-preserving continuation. These roots cost \(2(r-1)\) of the residual \(2r\); a rank at least two would require another four units, impossible. Hence no free rank at depth \(h\) exceeds one, and at \(K\) no rank exceeds \(r\). The explicit realization attains that rank. Consequently
\[
 d_*=h-1,\qquad d_*-D=\lfloor\log_2 r\rfloor
                       =\lfloor\log_2(m-2)\rfloor.
\]
The displayed source is **not UD**: its original head contains the collision \((aab)(aaba)=(aaba)(aba)\). No assertion that every possible different literal source of the same weighted profile is non-UD is needed or made here. This proves sharpness of the logarithmic loss even in the abstract relaxation with feasibility, literal caps, one pure-b marker and all biased Kraft inequalities. It rules out a constant-loss theorem from just these hypotheses, not from genuine unique decipherability. The exact replay in [phrase_pressure76.py](../sims/phrase_pressure76.py) tests 77 parameters \(4\le r\le80\), the residual identity, five rational biases, and the protected constructor; the rank and all-bias assertions have the direct proofs above.

## 6. Marker consequence and boundaries

For $N-K\ge2^{K+1}$, a short realization whose best free rank has b-count $d$ and multiplicity $g$ can realize the additional target $2^N$ using exactly $\max(2^d,2^{d+1}-g)$ additional leaves. There are $g$ top continuations of weight $2^{N-d}$ and at least $N-K$ distinct next-weight continuations in a best free cylinder. The lower bound follows because every other leaf has at most half the top weight; the upper bound uses top continuations and, if needed, enough next-weight continuations. Consequently the minimum over all realizations lies between $2^{d_*}$ and $2^{d_*+1}-1$, and the construction here bounds it by
\[
 2^{D+\lceil\log_2(m+2)\rceil+1}-1
 <4(m+2)2^D .
\]
This is a polynomial-time $O(m)$-factor approximation for marker-only cost even when a pure-b word is present. The sharp family shows that a bound proportional only to $2^D$ is false even in the abstract literal-capped all-bias-feasible setting. The all-even A100 estimate is stronger there. Nothing here bounds the number of short leaves of the protected realization. For genuine UD codes, the next separate obligations are (i) control the scalar deficit and the effective odd residue budgets, using UD rather than mere literal caps, and (ii) control short excess carries simultaneously with the reserve.

## 7. Evidence

[Exact Python replay](../sims/odd_reserve76.py), standard library, uses the earlier [UD checker](../sims/atomic_gap_pressure76.py); [Lean arithmetic lemmas](../sims/OddProtectedReserve76.lean). Exhaustive greedy-feasible depth-5 profile enumeration, exact marked-path comparisons through depth 4, seeded random longer profiles, the seven-level obstruction, and the sharp family. The proof does not depend on finite coverage; the arithmetic invariants and obstruction inequalities are also supported by nine local Lean declarations (standard axioms only). Independent review and external novelty check pending; author-level analytic result. No complete original solution/count change.
