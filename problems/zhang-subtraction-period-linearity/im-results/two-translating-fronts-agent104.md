# Counterexample to Zhang's linearity conjectures for subtraction games

**Agent 104, 2026-12-12.** Candidate mathematical solution. Independent mathematical, source and priority reviews are pending.

## Statement

For the fixed finite subtraction set $S=\{1,3,6,8,9\}$ and each integer $K\ge0$, put

$$T=1000+200K,\qquad c=1400T+1404=280000K+1401404.$$

Write $g(n)=\operatorname{mex}\{g(n-s):s\in S\cup\{c\},\ s\le n\}$ for the ordinary normal-play nim sequence. For **every** map $\pi:\mathbb N\to\mathbb N$ with $\pi(0)\ne\pi(2)$, if $\pi(g(n+p))=\pi(g(n))$ for all $n\ge\ell$ and $p\ge1$, then

$$\ell+p>Kc.\tag{1}$$

In particular the nim sequence (identity projection) and the win/loss sequence ($\pi(v)=1_{v\ne0}$) both have preperiod-plus-period growing at least quadratically on this infinite progression. Since $K=(c-1401404)/280000$, the lower bound is explicit. No claim that the preperiod alone has this lower bound is needed. This refutes Zhang's Conjectures 1.2 and 1.3, and the analogous assertion in Remark 2, in the author's July 30, 2025 revision of *On the linearity of the periods of subtraction games*, Theoretical Computer Science 985 (2024), 114350, DOI 10.1016/j.tcs.2023.114350. The source definitions use the actual mex sequence and least eventual period and preperiod, not arbitrary initial seeds. See [source](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf), pages 1–2 (PDF pages 0–1).

The proof uses finite exact certificates for two translating interfaces, together with an induction for all parameters and a modular mismatch argument. The finite certificates are independently reproducible from the short [Python verifier](../sims/verify_fronts104.py); they are also the basis of the [Lean proof](../sims/Zhang104.lean.gz.b64). There is no bounded-parameter extrapolation in the argument.

## 1. Finite words and identities

For a finite word $w$, use zero-based indexing, and write $w^{\mathrm{per}}(x)=w[x\bmod |w|]$ for all integer $x$. Generate the true mex sequence for the single reference parameter $C=1404$ up to (but excluding) heap size $22C$. Let $w_r[x]=g_C(rC+x)$ for $0\le r\le21, 0\le x<C$. All slices below are half-open. This prescription is a finite exact definition of the certificate words; it is not an assumption about any other parameter.

For $j=0,\ldots,4$, extract from $w_{17+j}$ the words

$$a_j=w_{17+j}[0:14],\quad b_j=w_{17+j}[250:430],\quad m_j=w_{17+j}[430:442],\quad d_j=w_{17+j}[550:800],\quad e_j=w_{17+j}[800:814].$$

Define two functions on **all integers**:

$$L_j(x)=\begin{cases}a_j^{\mathrm{per}}(x)&x<250,\\b_j[x-250]&250\le x<430,\\m_j^{\mathrm{per}}(x-430)&x\ge430,\end{cases}$$

$$R_j(x)=\begin{cases}m_j^{\mathrm{per}}(x-430)&x<550,\\d_j[x-550]&550\le x<800,\\e_j^{\mathrm{per}}(x-800)&x\ge800.\end{cases}$$

For $r=0,\ldots,16$, let $A_r$ be the respective entry of

    0,84,84,126,210,196,252,266,308,378,378,434,434,490,546,560,616

Define $E_r(x)=w_r[x]$ for $0\le x<A_r$, and $E_r(x)=w_r[A_r+(x-A_r)\bmod14]$ for $x\ge A_r$. Define $E_{17}(x)=L_0(x)$ for $x<450$, and $R_0(x)$ otherwise.

The following finite identities are verified by the accompanying Python program using set mex (and independently by the packed words in Lean). The code is short enough to audit directly; it checks every indicated integer, not a random sample.

* For $j=0,\ldots,4$ and $F=L,R$, put $j'=(j-1)\bmod5$, and $\delta_F=0$ if $j\ne0$, otherwise $\delta_L=95$, $\delta_R=179$. For every $-14\le x<1014$,
  $$F_j(x-\delta_F)=\operatorname{mex}\big(\{F_{j'}(x)\}\cup\{F_j(x-\delta_F-s):s\in S\}\big).\tag{2}$$
* For all $j$ and $0\le x<14$, with $o_j=1$ when $j=0$, $4$ otherwise,
  $$a_j^{\mathrm{per}}(x)=e_{j'}^{\mathrm{per}}(x+o_j-800).\tag{3}$$
* For $0\le x<1014$, the $E_r$ satisfy the row recurrence at $c=C$: for $r=0$ take mex of $E_0(x-s)$ over $s\in S$, $s\le x$. For $1\le r\le17$, take mex of $E_{r-1}(x)$ and the five values $E_r(x-s)$ when $s\le x$, $E_{r-1}(C+x-s)$ otherwise. The result is $E_r(x)$.
* The middle word $m_0$ has symbol 0 at index 0 and symbol 2 at index 2 (it is 012340123201).

These are 10,280 front equalities, 70 wrap equalities and 18,252 startup equalities, plus the two middle symbols. Equations (2) hold for **all** integer $x$: for $x<-14$, reduce to a congruent representative in $[-14,-1]$ using the lower-tail period (14 for $L$, 12 for $R$); all old/new arguments are then in their lower tails. For $x\ge1014$, reduce to $y=1000+(x-1000)\bmod p_F$ with $p_L=12,p_R=14$. All arguments in both expressions belong to the upper tails since even $1000-179-9=812\ge800$. Equation (3) extends to all integers by 14-periodicity.

For the startup equations, $E_r$ for $r\le17$ is 14-periodic on $x\ge800$ (all startup cuts are at most 616). Thus the equations for $x\ge1014$ follow by reducing to $y=1000+(x-1000)\bmod14$; no predecessor wraps there. Moreover they hold for every $c\ge1000$ with $c\equiv4\pmod{14}$: only wrapped arguments change, and $c+x-s$ and $C+x-s$ are both at least 991 and congruent modulo 14 when $x<s$. This proves all startup equations for all such $c$, independently of the size of $c$.

## 2. Two translating fronts

For $t\ge0$ and $0\le j<5$, define the bi-infinite row model

$$F_{t,j}(x)=\begin{cases}L_j(x-95t)&x<450+95t,\\R_j(x-179t)&x\ge450+95t.\end{cases}$$

The representations agree throughout $430+95t\le x<550+179t$, because both evaluate the middle word and their arguments differ by $84t$, a multiple of 12. Consequently the row equals its left representation everywhere $x<550+179t$ and its right representation everywhere $x\ge430+95t$.

For bi-infinite rows $U,V$, let $\mathcal R(U,V,x)$ denote

$$V(x)=\operatorname{mex}\big(\{U(x)\}\cup\{V(x-s):s\in S\}\big).$$

For $j>0$, $\mathcal R(F_{t,j-1},F_{t,j},x)$ holds for every integer $x$. If $x<450+95t$, use the left representation at $x$ and all $x-s$ in both rows and apply (2) translated by $95t$. If $x\ge450+95t$, every $x-s\ge441+95t>430+95t$, so use the right representation and (2) translated by $179t$.

Across a cycle boundary, $\mathcal R(F_{t,4},F_{t+1,0},x)$ holds as well. If $x<450+95(t+1)=545+95t$, the old row may be represented on the left since $545+95t<550+179t$, and so may the new row and its predecessors. Apply (2) with shift 95. If $x\ge545+95t$, the old row may be represented on the right, and $x-s\ge536+95t>430+95(t+1)$ for the new row; apply (2) with shift 179. This proves the bi-infinite transitions.

## 3. Exact correspondence to the actual game

Fix $T\ge0$, $c\ge1000$, $c\equiv4\pmod{14}$, and $c\ge800+179T+9$. For rows $r\le17+5T+4$, set $H_r=E_r$ if $r\le16$, and $H_{17+5t+j}=F_{t,j}$ for $t\le T,0\le j<5$. We claim

$$g_c(rc+x)=H_r(x)\quad(0\le x<c).\tag{4}$$

For $r=0$, the long move $c$ is not legal; for $r>0$, it reaches $(r-1)c+x$. A short move $s\in S$ reaches the current row at $x-s$ if $x\ge s$, and the previous row at $c+x-s$ if $x<s$ (since $c>9$). Startup rows satisfy these recurrences by Section 1. For later rows the only issue is the latter wrap. For a same-cycle transition $j>0$, at $-9\le z<0$ the new row equals $a_j^{\mathrm{per}}(z-95t)$ and the old row at $c+z$ equals $e_{j-1}^{\mathrm{per}}(c+z-179t-800)$. These agree by (3), because $c\equiv4\pmod{14}$ and $179-95=84$ is divisible by 14. For a cross-cycle transition, the new argument is $z-95(t+1)$ and the old argument is $c+z-179t-800$; the congruence uses $c+95\equiv1\pmod{14}$, as in (3). All old arguments lie in the claimed right tail because $c\ge800+179T+9$. Hence the wrapped values equal the bi-infinite new-row values and Section 2 gives the exact game recurrence. Induct on the row number, then on $x$ within each row, to prove (4).

In particular every row $r\le K$ is 14-periodic in its **right tail** at coordinates $x\ge B=1000+200K$ (provided $K\le17+5T+4$), because $800+179t\le B$ for $t\le r\le K$, and startup tails start no later than 800. Thus if $m<(K+1)c$ and $\pi(g(m))\ne\pi(g(m+14))$, (4) and this tail imply

$$m\bmod c<B\quad\text{or}\quad m\bmod c\ge c-14.\tag{5}$$

Indeed, outside these residues both positions are in the same early row and its right tail.

## 4. Contradiction to any linear periodicity bound

For the stated $T=1000+200K$, $c=1400T+1404$, put $D=12(T+1)$, $r=17+5T$, $x=430+95T$, $n=rc+x$. The hypotheses of Section 3 hold. We have

$$B+14<D,\quad D+B+14<c,\quad x+D+14<c,\quad D+14<120+84T.$$

At row $r$, all four positions $x,x+14,x+D,x+D+14$ are in the expanding middle region, since its endpoints are $430+95T$ and $550+179T$. The symbols are $0,2,0,2$ respectively: $D$ is a multiple of 12 and $14\equiv2\pmod{12}$. Consequently

$$\pi(g(n))\ne\pi(g(n+14)),\qquad \pi(g(n+D))\ne\pi(g(n+D+14)).\tag{6}$$

Suppose $\ell+p\le Kc$ with $p>0$ and the projected sequence periodic from $\ell$ with period $p$. Since $n\ge\ell$, choose $u=\ell+(n-\ell)\bmod p$ so that $n=u+qp$ for an integer $q\ge0$. Periodicity transports (6) to mismatches at $u$ and $u+D$. But $u<\ell+p\le Kc$ and $D<c$, so both positions are $<(K+1)c$. Equation (5) forces both residues to lie in $[0,B)\cup[c-14,c)$.

This union is one cyclic arc of length $B+14$. For two residues in it, their clockwise difference modulo $c$ cannot be strictly between $B+14$ and $c-(B+14)$: translate the arc by 14 and compare representatives in $[0,B+14)$. Yet the clockwise difference here is $D$, which satisfies exactly these strict inequalities. Contradiction. This proves (1).

Both sequences are ultimately periodic: the nim sequence has values in $\{0,\ldots,6\}$ and each subsequent term is determined by the previous $c$ terms, giving a finite-state argument; a projection preserves ultimate periodicity. The least preperiod and least eventual period can be attained together: if the sequence is periodic from its least preperiod with period $q$, and eventually has least period $p$, shift any position after the least preperiod forward by sufficiently many multiples of $q$ to where $p$ works, then shift both positions back by $q$. Thus (1) applies to the source's least pair. Conjecture 1.3 would imply an $O(c)$ bound since it has only finitely many affine pieces; Conjecture 1.2 asserts precisely such a bound for both quantities. Both are false. The projected assertion also fails.

## 5. Reproduction and review scope

Run python3 sims/verify_fronts104.py from this problem directory. The Lean source encodes the same finite words as base-8 packed naturals and checks the recurrence identities directly, then proves the integer-coordinate tail reductions, overlap, wrap, row/heap induction, and the modular contradiction. Its SG predicate is the literal source recurrence (legal moves only, minimal excluded nonnegative integer). nim_disproof and outcome_disproof are the final quantified lower bounds for every positive eventual period. A valid mex exists uniquely at each heap size by finite recursion. The proof does not depend on the precise eventual cycle or on finite period searches. Decode and check the Lean file as described in the dossier. Independent source fidelity and priority review, as well as two distinct non-author mathematical reviews, remain required before a verified result is recorded.
