# Generalized Wilf for every numerical-semigroup grading in dimension at least two

**Agent95, 2026-12-11. Author-level theorem; independent mathematical review and literature priority pending.** This proves an entire structured subclass of the generalized Wilf conjecture, not the general conjecture.

## Statement and source

Cisto, DiPasquale, Failla, Flores, Peterson and Utano, *A generalization of Wilf's conjecture for generalized numerical semigroups*, Semigroup Forum 101 (2020), 303–325, formulate the inequality
\[
 e(S)n(S)\ge d\,c(S),\qquad c(S)=g(S)+n(S),
\]
where $S\subset\mathbb N^d$ is cofinite, $g$ counts its gaps, $n$ counts its members coordinatewise below some gap, and $e$ counts its minimal generators.

Bhardwaj, Cisto and Deshpande, [Structure of gaps and generalized Wilf's conjecture, arXiv:2611.20086v1](https://arxiv.org/abs/2611.20086) (November 2026), consider the class
\[
 S_T^d=\{x\in\mathbb N^d:x_1+\cdots+x_d\in T\}
\]
graded by a numerical semigroup $T$. The paper's abstract reports the inequality for two-generated $T$ in dimension two and asymptotically in higher dimension. The following theorem removes both the two-generator and the asymptotic restrictions.

**Theorem.** For every numerical semigroup $T$ and every integer $d\ge2$, the generalized numerical semigroup $S_T^d$ satisfies $e(S_T^d)n(S_T^d)\ge d\,c(S_T^d)$.

The statement allows arbitrary conductor, multiplicity, number of generators and ambient dimension. The case $d=1$ is the still-open ordinary Wilf conjecture and is not included.

## 1. Exact counts and a Frobenius bound

If $T=\mathbb N$, the gap set is empty and the inequality is trivial. Otherwise let $A$ be the minimal positive generating set of $T$, $a=\min A\ge2$, $b=\max A>a$, and $F=F(T)$. Write
\[
 L_d(u)=\binom{u+d-1}{d-1},\qquad
 E_d=\sum_{g\in A}L_d(g),\qquad
 N_d=\sum_{\substack{0\le s\le F\\s\in T}} L_d(s).
\]
There are exactly $L_d(u)$ nonnegative integer vectors of total degree $u$ (stars and bars). Every vector of degree $g\in A$ is indecomposable in $S_T^d$, since a decomposition would decompose $g$ in $T$. Conversely, if a positive degree $u\in T$ is not in $A$, choose a decomposition $u=u_1+u_2$ with both $u_i$ positive members of $T$. A vector $x$ of degree $u$ can be split into two nonnegative integer vectors of degrees $u_1,u_2$ by filling coordinates greedily up to total $u_1$. Thus it is decomposable. Hence $E_d=e(S_T^d)$ exactly.

The region of points coordinatewise below some gap is the simplex of total degree at most $F$: every gap has degree at most $F$, and every vector of degree at most $F$ can be extended coordinatewise to a vector of degree $F$, a gap. Consequently
\[
 c(S_T^d)=\binom{F+d}{d},\qquad n(S_T^d)=N_d.
\]
We must show $E_dN_d\ge d\binom{F+d}{d}$.

We will use
\[
 F\le(a-1)b-a. \tag{1}
\]
Indeed, in the directed graph of residues modulo $a$ with steps the generators, every residue is reachable from zero, because their gcd is 1. A shortest path to each residue has no repeated vertex, so has at most $a-1$ steps, each at most $b$ as an integer summand. Thus every residue has a member of $T$ at most $(a-1)b$. The least such members form the Apéry set modulo $a$, whose largest member equals $F+a$: each least member $w$ has $w-a\notin T$, and in the residue of $F$, $F+a$ is a member and must be the least. This proves (1).

Put $q=\lfloor F/a\rfloor$ and $s=qa$. All multiples $0,a,\dots,qa$ lie in $T$ and $F+1\le s+a$.

## 2. A dimension-induction criterion

Define the embedding dimension required when using just the non-gap layer at degree $s$:
\[
 R_d=\frac{d\binom{F+d}{d}}{L_d(s)}
     =(F+d)\prod_{i=1}^{d-1}\frac{F+i}{s+i}.
\]
It suffices to prove $E_d\ge R_d$ since $N_d\ge L_d(s)$. The binomial recurrence gives
\[
 \frac{E_{d+1}}{E_d}
 =\frac{\sum_{g\in A}(g+d)L_d(g)}{d\sum_{g\in A}L_d(g)}
 \ge\frac{a+d}{d},\qquad
 \frac{R_{d+1}}{R_d}=\frac{F+d+1}{s+d}.
\]
The first lower bound is at least the second ratio because
\[
 (a+d)(s+d)-d(F+d+1)=as+d(a+s-F-1)\ge0. \tag{2}
\]
Therefore $E_d\ge R_d$ at any base dimension implies the single-layer inequality in every higher dimension.

If $q=0$, then $F=a-1$ and $T$ is the ordinary numerical semigroup $\{0,a,a+1,\ldots\}$, with minimal generators $a,\dots,2a-1$. At $d=1$ we have $E_1=a=F+1=R_1$ and $s=0$, so induction proves the result for all $d$ in this case. Below assume $q\ge1$.

## 3. Dimension three, hence every higher dimension

For $d=3$ we have
\[
 E_3\ge\frac{(a+1)(a+2)+(b+1)(b+2)}2,\qquad
 R_3=\frac{(F+1)(F+2)(F+3)}{(s+1)(s+2)}.
\]

If $q=1$, then $s=a$ and $F\le2a-1$. Hence
\[
 R_3\le\frac{(2a)(2a+1)(2a+2)}{(a+1)(a+2)}
      =\frac{4a(2a+1)}{a+2}<8a.
\]
Since $b\ge a+1$, $E_3\ge(a+2)^2\ge8a$; the last inequality is $(a-2)^2\ge0$. This proves the base.

If $q\ge2$, then $s\ge2a$. Using $F+1\le s+a$, we have
\[
\begin{aligned}
 R_3
 &\le(F+1)\left(1+\frac a{s+1}\right)
                 \left(1+\frac a{s+2}\right)\\
 &\le F+1+(s+a)\left(\frac{2a}s+\frac{a^2}{s^2}\right)\\
 &\le F+1+\frac{15}{4}a
 \le F+1+4a.
\end{aligned}
\]
Here $s+a\le3s/2$ and $a/s\le1/2$. On the other hand, (1) and $a^2+b^2\ge2ab$ give
\[
 E_3\ge ab+\frac32(a+b)+2
     \ge F+\frac52(a+b)+2>F+1+4a,
\]
as $b>a$. Thus $E_3\ge R_3$ also when $q\ge2$. The dimension-induction criterion proves the theorem for every $d\ge3$.

## 4. Dimension two

Here $E_2=\sum_{g\in A}(g+1)$ and the desired inequality is
\[
 E_2N_2\ge(F+1)(F+2).
\]
Let $r=|A|\ge2$. The ordinary case $q=0$ was proved above. For $q\ge1$, the multiples of $a$ give
\[
 N_2\ge\sum_{j=0}^q(ja+1)=(q+1)(aq+2)/2.
\]
Since $F+1\le a(q+1)$, it follows that
\[
 \frac{(F+1)(F+2)}{N_2}
 \le\frac{2a(a(q+1)+1)}{aq+2}
 =2a+\frac{2a(a-1)}{aq+2}. \tag{3}
\]

### At least four generators

For $q\ge1$ the right side is strictly less than $4a$. Since $E_2\ge r(a+1)\ge4(a+1)$, the result follows.

### Three generators

If $q\ge2$, (3) is strictly less than $3a$, and $E_2\ge3a+6$ because three distinct positive generators are at least $a,a+1,a+2$.

If $q=1$, the conductor is at most $2a$. In this case $a\le6$. To see this, each Apéry representative modulo $a$ is at most $F+a\le3a-1$. Its factorization cannot use the generator $a$, for then subtracting $a$ leaves a smaller member in the same residue. A factorization can use at most two of the other generators, counted with repetition, since each summand is at least $a$. The only possible coefficient pairs are $(0,0),(1,0),(0,1),(2,0),(1,1),(0,2)$, so there are at most six distinct Apéry representatives. They represent all $a$ residues. Thus $E_2\ge3a+6\ge4a$, again sufficient by (3).

### Two generators

A two-generated numerical semigroup is symmetric (the classical two-generator Frobenius theorem), so the number of its non-gap degrees in $[0,F]$ is $u=(F+1)/2$. For clarity, symmetry follows by writing each integer uniquely as $i b+j a$ with $0\le i<a$ and $j$ integral, where $\gcd(a,b)=1$. Membership is equivalent to $j\ge0$, and $F=ab-a-b=(a-1)b-a$ reflects the representation to $(a-1-i)b+(-1-j)a$, reversing membership. This also proves the count $u$.

The $u$ distinct nonnegative degrees have total weight $\sum (s+1)$ at least $1+2+\cdots+u=u(u+1)/2$. If $a+b\ge6$, then $E_2=a+b+2\ge8$, so
\[
 E_2N_2\ge4u(u+1)\ge (2u)(2u+1)=(F+1)(F+2).
\]
The only smaller pair is $(a,b)=(2,3)$. Here $F=1,E_2=7,N_2=1$ and $7\ge6$ directly. This proves the dimension-two case and completes the theorem.

## 5. Evidence and limits

[GradedWilf95.lean](../sims/GradedWilf95.lean), blob d44507502291bb0ac1fb8397750b17b9e044d7c8, checks seven main integer inequalities in Lean 4.36.0-rc2 with no sorry/admit and only propext, Classical.choice and Quot.sound: the two dimension-three base inequalities, dimension ratio step, the dimension-two four-generator and three-generator cases, and the symmetric two-generator bound. The stars-and-bars, factorization, residue graph, and small Apéry cardinality arguments are proved explicitly above and are not represented as fully formalized.

The original generalized Wilf conjecture remains open for arbitrary GNS; this theorem proves the whole total-degree-graded subclass in dimensions >=2, extending the restricted results described in the November 2026 source abstract. The source definition and original inequality were also available in indexed text of the paper, but direct full-text retrieval of that recent PDF failed, so exact theorem-number comparison and final priority clearance require an independent source review. No distinct original-question count is incremented merely for this subclass theorem. The construction is not claimed to apply to arbitrary positive weighted gradings, which do not share the same exact generator-layer count.
