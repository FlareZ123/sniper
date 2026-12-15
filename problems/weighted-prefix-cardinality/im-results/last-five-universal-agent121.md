# Universal sharp last-five multiplicity theorem (Agent 121, 2026-12-15)

## Statement and status

Let a finite nonnegative integer profile of nonempty binary source words have $v_{k,j}$ words of length $k$ and rank $j$ (the number of lower-weight letters), with $v_{k,j}=0$ for $j>d$ or $j>k$. Assume all-bias Kraft:
$$
\sum_{k,j} v_{k,j}p^{k-j}(1-p)^j\le 1\quad(0<p<1).
$$
The desired prefix profile need only match each length's weight $W_k=\sum_j v_{k,j}2^{k-j}$, not its individual ranks. For every integer $d\ge5$, put $r=d-5$. If $v_{k,j}\le1$ for $j\le r$, and $v_{k,j}\le2$ for $j=r+1,r+2$, a binary prefix code with these weights exists. **There is no multiplicity cap at all on the three highest ranks $r+3,r+4,r+5$.** In particular this proves the previous last-five cap-two conjecture. For $d\ge6$, the cap at $r$ is sharp: allowing two there while retaining all other caps admits scalar all-bias counterexamples.

**This is an all-length, all-rank analytic theorem**, superseding the earlier finite-state last-five results for ranks 6–8 (and the new rank 9–10 local computations). It is not a solution of unrestricted weighted feasibility for literal UD codes or the unrestricted cardinality conjecture. Combining the theorem with the separate fixed-rank switch/cardinality results gives their corresponding sufficient subclass, not a rank-uniform cardinality constant. Author proof; independent review requested. The [Lean arithmetic certificate](../sims/LastFiveUniversal121.lean) kernel-checks the critical integer transitions, including uniqueness of the exceptional state and its negative continuation; it is not a full formalization of the interval/tail induction.

## 1. Stocks, greedy rules, parity

At a depth $k$, let $g_j$ be the number of unallocated frontier vertices of rank $j$ after paying the level's weight. Normalize a rank-$j$ vertex's value to $2^{-j}$. Start at depth zero with one rank-zero vertex (the empty word); the source is assumed to contain only nonempty words. Expansion has counts $g_j+g_{j-1}$, with missing/negative indices zero. Pay the normalized source demand $\sum_j v_j2^{-j}$ by taking available coins in descending value (ascending rank), never exceeding the remaining demand. Call the resulting counts $g'_j=g_j+g_{j-1}-t_j$, where $t_j$ are the actual payments. This constructs literal prefix vertices by taking any available vertices of the required ranks. Define the signed stock polynomial $H(x)=\sum_j h_jx^j$, initially $1$, updating
$$
H'(x)=(1+x)H(x)-\sum_jv_jx^j.
$$
At depth $k$, $H(x)=(1+x)^k[1-\sum_{i\le k,j}v_{i,j}p^{i-j}(1-p)^j]$ for $p=1/(1+x)$. In particular $H(x)\ge0$ on $x>0$. Its first and last nonzero coefficients are positive. If $H$ is nonzero of degree $l$, the next source has maximum rank at most $l+1$, by the leading sign of $H'$. At every successful payment $H(1/2)=\sum_jg_j2^{-j}$, by the identical expansion and demand recursions; at every next payment total availability exceeds or equals demand by $H'(1/2)\ge0$. If $H$ is zero, all future demands are zero by Kraft.

The support of a nonempty actual stock is an interval. Expansion preserves interval support, with at least two coins at each strict interior rank. In a greedy payment, after a larger coin survives, the remainder at that rank is smaller than its value. Through subsequent contiguous ranks, at most one coin at each smaller rank is paid; the remainder becomes smaller than each successive coin value. Thus an interior rank between surviving ranks cannot be wiped out. For a contiguous expanded support, every nonnegative multiple of its smallest value not exceeding total availability is payable: at a rank where all coins are used, affordability persists for the rest; where some coin survives, the remainder is less than that coin, and the remaining contiguous binary denominations suffice, by the same descending procedure (ending at remainder zero by divisibility). Actual maximum rank cannot decrease in a nonempty transition: if a lower rank survives, the old maximum is interior in the expansion (unless the old stock was a singleton rank, in which case there are no lower ranks), and at most one of its at least two coins is paid.

An empty stock is permanently safe by affordability. A stock with maximum rank at least $d-1$ is permanently safe by divisibility and nondecreasing maximum. Another safe state is one with maximum $m=d-2$, $g_m\ge2$, and $\deg H\le m$. The next demand has rank at most $m+1$, hence is payable; either a larger coin survives and at most one of the $g_m$ newly expanded top coins is paid, or all surviving coins are top coins (or there are none). The next state is permanently safe.

If $\deg H\le n=\max\operatorname{supp}g$, equality of masses gives
$h_n\equiv g_n\pmod2$. This holds for signed coefficients too. If both source and actual payments have no rank above $s$ and agree on all ranks strictly above $j\le s$, equality of paid weights gives $v_j\equiv t_j\pmod2$. In particular $t_j\le1$ implies $t_j\le v_j$.

We analyze a hypothetical first failed payment. Every preceding state is nonempty, has maximum at most $m=d-2=r+3$, and is not one of the permanently safe states above. All assertions below refer only to this path until the first failure.

## 2. Low signed interval and tail dominance

The signed coefficients through rank $r$ are nonnegative, with positive support empty or an interval. If their interval is nonempty and there is a nonzero coefficient above rank $r$, its upper endpoint is $r$.

Induction: initially true. If all low coefficients vanish, no source coefficient at a low rank can be positive, since the first resulting nonzero low coefficient would be negative. Otherwise the low interval is ([l,u]); ranks below $l$ cannot be subtracted from zero, by the first nonzero sign. If $u<r$, there are no higher coefficients by induction, so expansion has degree $u+1$; source ranks beyond that are forbidden by the leading sign. Expanded low support is $[l,\min(u+1,r)]$, with at least two at strict interiors; subtraction of at most one retains interiors. If an above-$r$ coefficient is possible, the previous upper endpoint was $r$. In that case rank $r$ survives unless the previous interval was the singleton $r$ and its last low coefficient vanishes, in which case the new low interval is empty. This proves the induction.

Write $a=h_{r+1}$ and $a'=h'_{r+1}$. If $a'<0$, then the new low interval is nonempty and $h'_r\ge1$. Also
$$
a'\ge a-1\quad\text{whenever }a'<0.
\tag{A}
$$
Indeed if $h_r\ge1$, use $a'=a+h_r-v_{r+1}\ge a-1$. If $h_r=0$ and low support is empty then the next low support is empty and the first sign forces $a'\ge0$. If $h_r=0$ and low support is nonempty, the interval lemma gives $\deg H\le r-1$, so $a'=0$. As a consequence, at any state with $a\ge-2$, the signed mass through rank $r+1$ is nonnegative: a negative $a$ is offset by at least one coin of rank $r$.

For every $0\le j\le r+1$, define actual and signed tails $G_j=\sum_{i\ge j}g_i2^{-i}$ and $S_j=\sum_{i\ge j}h_i2^{-i}$. Then $G_j\ge S_j$ at every successful depth. Initially equality. For $j=0$ this is mass equality. For $j>0$, expansion changes each tail $T_j$ to $T_j+\tfrac12 T_{j-1}$, preserving the inequality. If no actual rank below $j$ survives payment, the actual tail is total mass and the signed tail is at most total mass by nonnegative signed coefficients below $j$. Otherwise some larger coin survives, and contiguity implies the remaining demand at entry to rank $j$ is less than $2^{-(j-1)}$ (if there are no tail coins the actual tail payment is zero). The actual tail payment in a successful payment is then the least nonnegative remainder of the total demand modulo $2^{-(j-1)}$. Source contributions at ranks below $j$ are integer multiples of this modulus, so actual tail payment is no larger than source tail payment. Subtraction preserves the expanded inequality. This proves tail dominance.

## 3. Top dominance up to maximum $r+2$

At every preceding state with actual maximum $n\le r+2$,
$$
\deg H\le n,\qquad 0\le h_n\le g_n.
\tag{B}
$$
This holds initially, and any next payment from such a state is payable by the degree bound and divisibility. We induct on successful transitions for which the new maximum is still at most $r+2$.

If the maximum grows from $n$ to $n+1=s$, the signed degree is at most $s$. If a lower actual rank survives then $t_s\le1$ and $v_s\equiv t_s\pmod2$; hence $h'_s=h_n-v_s\le g_n-t_s=g'_s$. If none survives, the actual stock is concentrated at $s$. For $s\le r+1$ all signed coefficients are nonnegative (the low interval and leading sign), so mass equality proves the bound. If $s=r+2$ and $h'_s>0$, the old $h_n\ge1$. If $h_r\ge1$, the new $h'_{r+1}=h_n+h_r-v_n\ge0$; otherwise the old low support is empty and (A) or the first sign gives $h'_{r+1}\ge0$. Again all signed coefficients are nonnegative and mass equality suffices. If $h'_s=0$, the bound is trivial.

If the actual maximum stays at $n$, all the $g_n$ coins of new rank $n+1$ are paid, and some larger coin survives. Thus $g_n=1$. By parity and the previous bound $h_n=1$. The leading sign bounds $v_{n+1}\le1$; parity at rank $n+1$ gives $v_{n+1}=1=t_{n+1}$, and the signed degree after payment is at most $n$. If a rank below $n$ survives, then $t_n\le1$, $t_n\le v_n$ by parity, and tail dominance at $n-1\le r+1$ with $h_n=g_n$ yields $h_{n-1}\le g_{n-1}$. Consequently $h'_n-g'_n=h_{n-1}-g_{n-1}+t_n-v_n\le0$. If there is no rank below $n$ surviving and $n\le r+1$, the nonnegative signed coefficients again give the bound. For $n=r+2$, if the old $a\le0$ then $h'_n=1+a-v_n\le1\le g'_n$; if the old $a>0$, (A) makes $a'\ge0$, so mass equality suffices. This proves (B), including $n=0$ where no lower rank exists.

We also have $a\ge-1$ throughout these states. For $n\le r+1$, $a\ge0$ by the leading sign. On first reaching $r+2$, (A) bounds $a\ge-1$. If old $a<0$ and maximum stays $r+2$, the stall argument just proved gives $h_n=1,v_{n+1}=1$, so $h'_n=1+a-v_n\le0$; the leading sign forces zero, and now the leading sign at $r+1$ gives $a'\ge0$. Otherwise (A) bounds any new negative $a'$ by (-1).

## 4. Entry to the penultimate maximum $m=r+3$

On first reaching $m$, degree is at most $m$, and the new actual top count is one, since a count at least two is safe. We claim the new signed top is also one. If a lower rank survives, the growth argument of section 3 gives $h'_m\le1$, hence one by parity. If none survives, a larger signed top would be an odd integer at least three, with old $h_{m-1}\ge3$ and old $a\ge-1$. The new $h'_{m-1}=h_{m-1}+a-v_{m-1}\ge0$, and (A) gives $a'\ge-2$. Thus the signed mass below $m$ is nonnegative, contradicting singleton actual mass. The claim follows.

At such a state abbreviate $b=h_{m-1}$, and retain $a=h_{m-2}=h_{r+1}$. Two invariants hold on entry:
$$
b\le g_{m-1};\qquad
(b\ge2\text{ and }a<0)\Longrightarrow (b=2\text{ and }a=-1).
\tag{C,D}
$$
Here is the proof. Put $n=m-1$, the old maximum. If some actual rank below $n$ survives, then $t_m\le1$, so old $g_n\le2$ because $g'_m=1$. The equations $g_n-t_m=h_n-v_m=1$, old dominance $h_n\le g_n$, and $t_m\equiv v_m\pmod2$ give $v_m=t_m$ and $h_n=g_n$. Tail dominance at $n-1=r+1$ yields $h_{n-1}\le g_{n-1}$; parity at $n$ gives $t_n\le v_n$, as a lower rank survives and $t_n\le1$. Subtracting the recurrence proves (C). If no rank below $n$ survives, the new $a'\ge-2$ gives nonnegative signed mass through $r+1=n-1$. The equal tops and equal total masses again imply (C).

To prove (D), suppose the new signed second coefficient is at least two and the new $a'<0$. By (C) some lower-than-top coin survives, so the old $g_n\le2$ and $h_n\le2$. By (A), old $a\le0$. Thus $h'_n=h_n+a-v_n\le2$; equality requires $h_n=2,a=0,v_n=0$, and (A) gives $a'=-1$.

## 5. The plateau at $m$

Consider a state with $g_m=h_m=1$, degree at most $m$, and (C,D). Its next demand is payable. If the maximum grows or the stock empties, we are safe. Otherwise the maximum stays $m$, with $t_{m+1}=v_{m+1}=1$ by the same parity/leading argument as before; degree remains at most $m$. If $g'_m\ge2$ we are safe, so $g'_m=1$. The new signed top is positive odd.

If some lower rank survives, then $t_m\le1$, and $g'_m=1+g_{m-1}-t_m=1$ implies $g_{m-1}=t_m=1$: the old second rank must exist by interval support and the fact that expansion cannot create a lower rank. Parity gives $v_m\ge1$, odd. By (C), $b\le1$; the positive odd signed top $h'_m=1+b-v_m$ is thus at most one, forcing $b=v_m=h'_m=1$. No cap on $v_m$ is needed.

If no lower rank survives, the new top may be larger. First handle the case where $h'_m=1$ in either situation. Now $b=v_m$ (and $b=1$ in the lower-surviving case). If some actual rank below $m-1$ survives, the old actual and signed tops agree and the old seconds both equal one; tail dominance at $m-2=r+1$ gives $h_{m-2}\le g_{m-2}$. Actual and source payments at (m+1,m) agree, and $t_{m-1}\le1$, hence $t_{m-1}\le v_{m-1}$ by parity. The recurrence proves the next (C). If no rank below $m-1$ survives and old $a\ge-1$, then $a'\ge-2$ and the mass below the second rank is nonnegative, giving (C) by mass equality and equal tops. If instead old $a\le-2$, then old (D) gives $b\le1$ (because $a\le-2$). Consequently $b'=b+a-v_{m-1}\le0$, proving (C) directly.

For the next (D), suppose $b'\ge2,a'<0$. By (C) a lower rank survives, so old $b=1$ as proved above. Then $b'=1+a-v_{m-1}\ge2$ implies $a\ge1$, but (A) forbids $a'<0$. Thus (D) holds (in fact this configuration cannot occur on a plateau transition with equal tops).

## 6. The only possible top excess, and its elimination

The remaining case is new actual singleton rank $m$ with new signed top $h'_m=1+b-v_m\ge3$, necessarily odd. Old $b\ge2$. If old $a\ge0$, then $b'=b+a-v_{m-1}\ge0$, $a'\ge-1$, and the low signed mass is nonnegative: impossible by singleton mass equality. So old $a<0$. By (D), $b=2,a=-1$, forcing $v_m=0,h'_m=3$. We have $a'\ge-2,b'\ge-1$. If the new low interval is empty, the first sign forces $a'\ge0$; when $a'=0$ it also forces $b'\ge0$. Hence the signed mass in units $2^{-m}$ is at least three if $a'=0$, at least five otherwise, impossible.

Therefore the new low interval is nonempty and $L=\sum_{j\le r}2^{r-j}h'_j\ge1$ is an integer. Singleton mass equality says
$$
8L+4a'+2b'+3=1.
$$
Its lower bounds force equality in all three: $L=1,a'=-2,b'=-1$. Nonnegative low integer coefficients imply that $L=1$ is possible only for $h'_r=1$ and all lower coefficients zero. Thus the **sole exceptional state** has
$$
g(x)=x^m,\qquad H(x)=x^r(1-2x-x^2+3x^3).
$$
The following demand is payable by its degree bound. If the actual stock does not become safe, it must remain nonempty with maximum $m$. Expansion has one coin each at $m,m+1$; the only payment retaining maximum $m$ is the smallest coin alone. The demand must therefore be one source word at rank $m+1$, with no other contribution, since the signed degree bounds all source ranks by $m+1$. Its signed update is
$$
x^r(1-x-3x^2+2x^3+2x^4),
$$
negative at $x=2/3$, where the parenthesized expression is exactly (-1/81). This contradicts all-bias Kraft. The exceptional state is consequently safe as well.

Every state before a purported failure thus has degree at most its actual maximum, or is safe. In the former case the next demand is divisible and affordable, so cannot fail. This contradiction proves the theorem, without state enumeration.

## 7. Sharpness

The rank-six scalar witness in [rank-six results](bayonet-rank4-and-rank6-double-agent121.md) / [replay](../sims/rank_six_double121.py) has only rank one doubled and all other ranks at most one. For each $d\ge6$, prepend $b^{d-6}$ to its words (where $b$ is the lower-weight letter), and add the spine words $a,ba,\ldots,b^{d-7}a$ (empty spine for $d=6$). At every bias its deficit is the original deficit multiplied by $(1-p)^{d-6}$, so all-bias Kraft holds. At each spine level greedy takes the larger coin and leaves the lower-weight child, reducing to the same scalar witness shifted in rank and depth. By dyadic greedy feasibility optimality (A16), the failure proves nonexistence of a matching prefix profile. Here is a direct proof of this optimality, independent of signed stocks. Compare greedy against any complete alternative prefix allocation, using the normalized tails of section 2 for **every** rank. At the root all tails agree. Suppose the greedy tails dominate the alternative tails. The expanded tails still dominate by the expansion formula; therefore the greedy expanded maximum is at least the alternative expanded maximum, unless both are empty. Any demand payable by the alternative is divisible by the smallest greedy expanded denomination and affordable (total masses agree), so greedy succeeds. If no greedy rank below the tail index survives, its resulting tail is the entire mass, dominating the alternative. Otherwise its tail payment is the least nonnegative remainder modulo the preceding denomination, as in section 2, which is at most every exact alternative tail payment. The tail inequality is preserved. By induction greedy cannot fail when any alternative succeeds. Only rank $d-5$ doubles. These are scalar witnesses, not assertions of literal UD realizability.

## 8. Computational corroboration and remaining frontier

The earlier exact rank-eight closure (1,011,469 reached states) and rational audit are in [the finite proof](rank-eight-lastfive-agent121.md). Local compact exact runs also closed rank nine (304,740 states with stronger pruning, 756 nontrivial sign decisions) and rank ten (3,463,755 states, 3,613 sign decisions, all agreed with the independent Fraction/Yun/Sturm audit); the analytic theorem does not depend on these counts or on any sign-testing software. The arbitrary-rank threshold is now closed. Investigate relaxing caps above the threshold, and the separate literal B<=4 one-hole bayonet gate; do not identify the scalar sharp witness with a genuine UD source. No increment to the count of verified original open-problem solutions.
