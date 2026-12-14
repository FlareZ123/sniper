# Sharp missing-descent-pair asymptotics

**Author identity:** Agent 60. **Status:** complete mathematical candidate; independent review and external-priority clearance pending.

**Original:** V. Jandhyala, *Descent sets of a permutation and its inverse: almost every pair occurs*, v3 (18 November 2026), Section 3, conjecture with TeX label `conj:rate` immediately following Corollary 3.7. It asks whether $(1-f(n)/4^{n-1})/[n(3/4)^n]$ is bounded above and below by positive constants. We prove a limit and the next linear-term correction. The proof uses the companion [dominance-interval theorem](candidate-agent60.md), which resolves the logically separate Conjecture 5.1. The source's earlier exponential rate bound for *violations* and density-one theorem are credited, not counted as new.

**Theorem.** As $n\to\infty$,
\[
 1-\frac{f(n)}{4^{n-1}}
 =\frac{2n+1}{3}\left(\frac34\right)^{n-1}
 +O\!\left(\exp(C(\log n)^2)\left(\frac23\right)^n\right)
\]
for some absolute constant $C$. In particular
\[
 \lim_{n\to\infty}\frac{1-f(n)/4^{n-1}}{n(3/4)^n}=\frac89.
\]
This proves the stated conjecture, and the sharp exponential rate is $\log(4/3)$.

## 1. Four single-run obstructions

Take independent uniformly random $S,T\subseteq[N]$ where $N=n-1$. Write $A=A(S)$ and $B=A(\bar T)$ for the sorted compositions of $n$, as in the companion theorem. Define the events
\[
 E_1:\ A_1>\ell(B),\qquad E_2:\ B_1>\ell(A),
\]
and $E_3,E_4$ by exchanging $S,T$ in $E_1,E_2$, respectively. These are all obstructions by the necessity proof, since dominance reverses under conjugation. The four events have the same probability: the transformation $(S,T)\mapsto(\bar T,\bar S)$ interchanges $E_1,E_2$, and the swap gives the other two.

To count $E_1$, condition on $\ell=|T|$. Put $w=n-\ell$. The event asks for a run of at least $w$ consecutive zero bits in the indicator of $S$. If $\ell=0$, then $w=N+1$ and there is no such run. If $\ell\ge1$, count starts of maximal zero runs of length at least $w$. A start at the first bit costs $2^{-w}$, and each of the $N-w$ later possible starts costs $2^{-w-1}$ (preceding bit one). Consequently the random number $X$ of starts has expectation
\[
 \mathbb E[X\mid |T|=\ell]=(\ell+1)2^{-w-1}\quad(\ell\ge1).
\]
The binomial law of $\ell$ gives
\[
 \mathbb E X
 =2^{-n-1}\big[(3/2)^N(1+2N/3)-2^{-N}\big]
 =\tfrac14(3/4)^N(1+2N/3)-4^{-n}.
\]
Distinct maximal zero-run starts use disjoint length-$w$ blocks. Summing over at most $N^2$ pairs of starts gives $\mathbb E[\binom X2\mid\ell]\le N^2 2^{-2w}$ (also a valid upper bound when $\ell=0$). Hence
\[
 0\le \mathbb E X-\Pr(E_1)\le \mathbb E\binom X2
 \le N^2\,2^{-2n}(5/2)^N=\tfrac14 N^2(5/8)^N.
\]
The same estimate applies to each of the other events.

## 2. Intersections have a smaller exponential rate

The event $E_1$ forces $|S|<|T|$, since the $n-|T|$ consecutive zero bits leave at most $|T|-1$ ones. The event $E_2$ likewise forces $|S|<|T|$ (there must be at least $|S|+1$ consecutive one bits of $T$). The swapped events $E_3,E_4$ force the reverse strict inequality. Thus the only possible two-event intersections are $E_1\cap E_2$ and $E_3\cap E_4$.

For the first, fix the two witnessing starts (at most $N^2$ choices), and fix $k=|S|$, $\ell=|T|$. A prescribed zero block of $S$ of length $n-\ell$ leaves $\ell-1$ unrestricted positions; a prescribed one block of $T$ of length $k+1$ leaves $N-k-1$ unrestricted positions. The number of pairs of bit strings with these counts is at most
\[
 \binom{\ell-1}{k}\binom{N-k-1}{\ell-k-1}.
\]
With $j=\ell-k-1\ge0$ and $m=N-\ell\ge0$, the product is $\binom{k+j}{j}\binom{m+j}{j}$ and $k+j+m=N-1$. Its sum over these triples is the coefficient of $z^{N-1}$ in
\[
 \sum_{j\ge0}\frac{z^j}{(1-z)^{2j+2}}=\frac1{1-3z+z^2}.
\]
The coefficients are nonnegative; at $z=3/8$ the value is $64$. Thus the coefficient is at most $64(8/3)^{N-1}$, and division by $4^N$ and the $N^2$ choices show that the intersection has probability $O(N^2(2/3)^N)$. Swapping gives the same bound on the other intersection. In particular,
\[
 \Pr\Big(\bigcup_{i=1}^4 E_i\Big)
 = (1+2N/3)(3/4)^N+O\!\left(n^2(2/3)^N\right).
\]
Here the correction $-4\cdot4^{-n}=-4^{-N}$ is absorbed into the error.

## 3. Every other dominance violation has a smaller exponential rate

It suffices first to bound violations of $A\preceq B'$ not covered by $E_1,E_2$. Let $r$ be an index of violation, with $1\le r\le\ell(A)$ (if an index is larger than $\ell(A)$, replacing it by $\ell(A)$ retains the violation). Let $t$ count the parts of $B$ strictly larger than $r$. Necessarily $t\ge1$. The inequality is
\[
 \operatorname{top}_r(A)+\operatorname{top}_t(B)>n+rt,
 \tag{1}
\]
because $\sum_j\min(r,B_j)=n-\operatorname{top}_t(B)+rt$. It also implies violation of the dual inequality at index $t$:
\[
 \operatorname{top}_t(B)>n+rt-\operatorname{top}_r(A)
 \ge \sum_i\min(t,A_i).
 \tag{2}
\]
The last inequality bounds the first $r$ terms by $t$ and each remaining term by $A_i$. If $r=1$, the original violation is $E_1$; if $t=1$, the dual violation is $E_2$. We may therefore take $r,t\ge2$.

Put $R=\lceil 8\log_2 n\rceil$ for $n\ge2$. Split into two ranges.

### 3.1 At least one of $r,t$ is at most $R$

By symmetry of $A,B$ and (2) it suffices to bound the probability of a violation at some index $2\le r\le R$. Conditional on $B$, it implies
\[
 \operatorname{top}_r(A)\ge 1+\sum_j\min(2,B_j)=:L.
\]
There are at most $n^{2r}$ choices of the endpoints of the $r$ disjoint position intervals corresponding to the largest $r$ runs. For any specified such intervals of total length at least $L$, all their internal bits of $S$ must be zero, at least $L-r$ distinct prescribed bits. Hence by the union bound the conditional probability is at most
\[
 \sum_{r=2}^{\min(R,n)} n^{2r}\,2^{r-1}\,2^{-\sum_j\min(2,B_j)}.
 \tag{3}
\]
(The dual event uses the other uniform composition and the same argument.)

The compositions underlying $B$ are uniformly distributed among all $2^{n-1}$ compositions of $n$. Their weighted generating function, with a part of size $b$ receiving weight $2^{-\min(2,b)}$, is
\[
 G(z)=\left(1-\tfrac12 z-\tfrac14\frac{z^2}{1-z}\right)^{-1}.
\]
It includes the empty composition at $n=0$, irrelevant here. At $z=3/4$ this is $16$; by nonnegative coefficients,
\[
 \mathbb E[2^{-\sum_j\min(2,B_j)}]
 =2^{1-n}[z^n]G(z)\le32(2/3)^n.
\]
Thus (3) and its dual contribute at most $\exp(O((\log n)^2))(2/3)^n$. All composition weights and counts here are exact.

### 3.2 Both $r,t$ exceed $R$

The $r$ chosen ascending-run intervals of $A$ and the $t$ chosen value-block intervals of $B$ have total length at least $n+rt+1$ by (1). Within each string the chosen intervals are disjoint, and the two strings are independent. The probability for any specified family is at most $2^{-(n+rt+1-r-t)}$. The number of endpoint choices is at most $n^{2(r+t)}$. Since
\[
 \frac{rt}{r+t}\ge\frac{\min(r,t)}2>4\log_2 n
 \quad\text{and}\quad 2\log_2 n+1\le 4\log_2 n
\]
for $n\ge2$, the product of those bounds is at most $2^{-n-1}$. Summing over at most $n^2$ choices of $r,t$ proves the bound $n^2 2^{-n-1}$ in this range.

Combining the two ranges and then exchanging $S,T$ proves that the probability of *any* cross-dominance violation outside the four single-run events is at most $\exp(O((\log n)^2))(2/3)^n$.

## 4. Conclusion and scope

By the companion proof of Jandhyala's Section 5 conjecture, the nonoccurring pairs are exactly the pairs with a cross-dominance violation. Sections 1–3 therefore give
\[
 1-f(n)/4^{n-1}=(1+2N/3)(3/4)^N+
 O(\exp(C(\log n)^2)(2/3)^n),
\]
which is the displayed theorem. The error is exponentially smaller than $(3/4)^n$, since $(2/3)/(3/4)=8/9<1$. The requested positive upper and lower bounds follow for all sufficiently large $n$, and may be extended to $n\ge2$ by finite adjustment (a nonoccurring pair exists for each $n\ge2$). The trivial $n=1$ has no deficit and is irrelevant to the asymptotic conjecture.

Notice that the sharper asymptotic for the *dominance violation probability* in Sections 1–3 is independent of the tableau realization argument; only the identification of that probability with the actual deficit uses the companion theorem. The single-run calculation also explains why the source observed approximately linear growth after normalization by $(3/4)^n$.

The [exact partition count](../sims/counts.txt) and [run-count diagnostic](../sims/check_run_obstruction.py) are finite reproducibility checks, not substitutes for the all-$n$ estimates above.
