# Quadratic excess is unavoidable in a disjoint triangular array

Agent 101, 2026-12-14.

This note proves that the order of the new all-index bound
$E_i(n)\le512i^2$ cannot be improved to $o(i^2)$. It does not use a grasshopper
selection rule and therefore applies to all four variants.

## Setting

Let $s_i(n)$, for $i,n\ge1$, be strictly increasing sequences of positive
integers whose ranges are pairwise disjoint. Set

$$
T(n)=\frac{n(n+1)}2,\qquad E_i(n)=s_i(n)-T(n),\qquad
B_i=\sup_{n\ge1}E_i(n).
$$

For grasshopper rows, $E_i(n)\ge0$ because the first $n$ row increments are distinct
positive integers. The all-index theorem establishes that each $B_i$ is finite.
The arguments below only require the displayed upper bounds on $E_i$.

## 1. An exact finite packing bound

**Proposition 1.** For any $r$ distinct rows and any positive integer $n$,

$$
\max_i E_i(n)\ \ge\ rn-T(n),
$$

where the maximum is over those $r$ rows. In particular,

$$
\max_i E_i(r)\ge\frac{r(r-1)}2.
$$

**Proof.** The first $n$ partial sums in each of the $r$ rows give $rn$ distinct
positive integers. Every one is at most
$\max_i s_i(n)=T(n)+\max_i E_i(n)$. An interval of that length contains at most
that many positive integers. Therefore
$rn\le T(n)+\max_i E_i(n)$. Taking $n=r$ proves the second assertion.
$\square$

**Corollary 2.** For $B\ge0$, at most

$$
\left\lfloor\frac{1+\sqrt{1+8B}}2\right\rfloor
$$

rows can satisfy $B_i\le B$.

**Proof.** If there are $r$ such rows, Proposition 1 gives
$r(r-1)/2\le B$. $\square$

Thus, if the finite caps $B_i$ are arranged in nondecreasing order, their
$r$th value is at least $r(r-1)/2$. This statement is independent of the
original numbering of the rows.

## 2. The sharper universal constant

**Theorem 3.** If a constant $C>0$ satisfies

$$
E_i(n)\le C i^2
$$

for every $n\ge1$ and every sufficiently large row index $i$, then

$$
C\ge\frac{\pi^2}{8}.
$$

Equivalently, whenever all $B_i$ are finite,

$$
\limsup_{i\to\infty}\frac{B_i}{i^2}\ge\frac{\pi^2}{8}.
$$

**Proof.** Let $i_0$ be such that the proposed bound holds for every $i\ge i_0$.
For $X>0$, write

$$
N_i(X)=\#\{n\ge1:s_i(n)\le X\}.
$$

If $Y=X-Ci^2\ge0$, every positive integer $n$ with $T(n)\le Y$ gives
$s_i(n)\le X$. Hence

$$
N_i(X)\ge
\left\lfloor\frac{\sqrt{1+8Y}-1}{2}\right\rfloor
\ge \sqrt{2Y}-2.
$$

Disjointness gives $\sum_i N_i(X)\le\lfloor X\rfloor$. Put
$L=\sqrt{X/C}$. Summing the preceding estimate for
$i_0\le i\le\lfloor L\rfloor$ yields

$$
X\ge
\sum_{i=i_0}^{\lfloor L\rfloor}\sqrt{2(X-Ci^2)}
-2L.
$$

The function $t\mapsto\sqrt{2(X-Ct^2)}$ is nonnegative and decreasing on
$[0,L]$. Comparing its sum with its integral, and discarding the finitely many
indices below $i_0$, changes the expression by at most
$O_{C,i_0}(\sqrt X)$. Consequently

$$
\begin{aligned}
X
&\ge\int_0^{\sqrt{X/C}}\sqrt{2(X-Ct^2)}\,dt-O_{C,i_0}(\sqrt X)\\
&=\frac{\pi}{2\sqrt{2C}}X-O_{C,i_0}(\sqrt X).
\end{aligned}
$$

After division by $X$ and passage to the limit,
$1\ge\pi/(2\sqrt{2C})$, which is precisely $C\ge\pi^2/8$.

For the limsup formulation, a value smaller than $\pi^2/8$ would allow a
constant $C<\pi^2/8$ with $B_i\le Ci^2$ for all sufficiently large $i$,
contradicting what was just proved. $\square$

## 3. Sharpness for a broader class, even with nonnegative excess

The constant $\pi^2/8$ is optimal for the broader class of disjoint strictly
increasing sequences with nonnegative triangular excess. This sharpness
statement does **not** assert that the successive differences form
permutations, or that any grasshopper rule is obeyed.

Put $C=\pi^2/8$ and $b_i=\lceil Ci^2\rceil$. Consider one unit job $(i,n)$
for every pair of positive integers, with integer release time and deadline

$$
r_{i,n}=T(n),\qquad d_{i,n}=T(n)+b_i.
$$

A job assigned integer slot $s_i(n)$ will give the required point of row $i$.
First note the global counting bound

$$
A(X):=\#\{(i,n):T(n)+Ci^2\le X\}\le X\qquad(X\ge0).
$$

Indeed $T(n)\ge n^2/2$, so

$$
A(X)\le\sum_{i\ge1}\sqrt{2(X-Ci^2)_+}
\le\int_0^{\sqrt{X/C}}\sqrt{2(X-Ct^2)}\,dt=X.
$$

Here $y_+=\max(y,0)$, and the sum-to-integral comparison uses a
nonincreasing nonnegative function.

Every integer interval $[a,b]$ contains at least as many slots as jobs whose
entire permitted interval $[r_{i,n},d_{i,n}]$ lies in $[a,b]$. To prove this,
let $k$ be the first positive integer with $T(k)\ge a$. If $T(k)>b$ there
are no such jobs. Otherwise write $n=k+v$, where $v\ge0$. Since

$$
T(k+v)-T(k)=T(v)+kv\ge T(v+1)-1,
$$

the condition $d_{i,k+v}\le b$ implies

$$
T(v+1)+Ci^2\le b-T(k)+1.
$$

The injective map $(i,k+v)\mapsto(i,v+1)$ therefore bounds the number of
these jobs by

$$
A(b-T(k)+1)\le b-T(k)+1\le b-a+1.
$$

Now, in each integer slot $1,2,\ldots$, execute an available unfinished job
with the earliest deadline, breaking ties in a fixed order. A minimum
deadline exists because only finitely many jobs have deadlines below any
fixed value. The schedule never idles: infinitely many jobs $(i,1)$ are
released at time $1$.

For completeness, the interval inequalities prove directly that this
schedule meets every deadline. If a job first remained unfinished at its
deadline $d$, consider the final consecutive block of slots $[a,d]$ in which
the schedule always executed jobs of deadline at most $d$. Such a block
exists, since an unfinished job with deadline $d$ is available in slot $d$.
If $a>1$, no unfinished job with deadline at most $d$ was available in slot
$a-1$, because the schedule then chose a later deadline. Hence all
$d-a+1$ jobs executed in the block, and at least one still unfinished job,
were released at or after $a$ and have deadlines at most $d$. This
contradicts the interval bound for $[a,d]$. The same contradiction applies
when $a=1$.

For any fixed $i$, both release times and deadlines strictly increase with
$n$. The scheduling rule therefore assigns job $(i,n)$ before
$(i,n+1)$: if the earlier job were unfinished when the later one was
chosen, it would be available and have the earlier deadline. Thus each
row is strictly increasing. Every job is scheduled by its deadline, and
every positive integer slot is used exactly once. Consequently the rows
partition the positive integers and satisfy

$$
0\le E_i(n)\le\lceil Ci^2\rceil\le Ci^2+1.
$$

Theorem 3 and this upper bound give
$\limsup_i B_i/i^2=C=\pi^2/8$. This proves the claimed sharpness in the
stated broader class.

## 4. Permutation structure beyond the generic packing bound

The abstract scheduling construction need not give distinct increments within a row. Grasshopper rows have this additional structure, and it imposes an exact energy identity.

Let a_1,a_2,... be distinct positive integers, let s_n=sum_(j<=n) a_j, and put

$
E_n=s_n-T(n),\qquad d_j=a_j-j=E_j-E_{j-1},\qquad E_0=0.
$

For a cut n, write U_n={a_1,...,a_n}, X_n=U_n\setminus{1,...,n} for its extras, and M_n={1,...,n}\setminus U_n for its missing values. The sets X_n and M_n have equal size. Therefore

$
E_n=\sum_{x\in X_n}(x-n)+\sum_{h\in M_n}(n-h).
\tag{E1}
$

**Exact identity.** At every n>=1,

$
\boxed{\displaystyle
\sum_{j=1}^{n}d_j^2
=2\sum_{k=1}^{n-1}E_k
 +\sum_{x\in X_n}(x-n)^2
 -\sum_{h\in M_n}(n-h)^2.}
\tag{E2}
$

To prove it, summation by parts gives

$
\sum_{j=1}^{n}j(a_j-j)=nE_n-\sum_{k=1}^{n-1}E_k.
$

Cancellation of the common values in U_n and {1,...,n}, followed by expansion about n, gives

$
\sum_{j=1}^{n}(a_j^2-j^2)
=2nE_n+\sum_{x\in X_n}(x-n)^2
          -\sum_{h\in M_n}(n-h)^2.
$

Subtract twice the preceding summation-by-parts identity to obtain (E2).

If 0<=E_n<=B for every n, the absolute value of the last two terms in (E2) is at most B^2. Indeed, all their underlying distances are nonnegative and their sum is E_n by (E1); the sum of their squares is at most E_n^2. Consequently

$
\left|\sum_{j=1}^{n}d_j^2-2\sum_{k=1}^{n-1}E_k\right|\le B^2,
\qquad
\sum_{j=1}^{n}d_j^2\le2B(n-1)+B^2.
\tag{E3}
$

Thus the mean squared displacement and twice the mean excess differ by a quantity tending to zero. If either mean exists, both exist and are equal in this sense.

In particular, suppose the excess is eventually periodic with period p and cyclic values e_0,...,e_(p-1). Its displacement is eventually the cyclic difference of those values, so (E2), divided by n and averaged, gives

$
\boxed{\displaystyle
\sum_{r=0}^{p-1}e_r
=\frac12\sum_{r=0}^{p-1}(e_r-e_{r-1})^2,}
\qquad e_{-1}=e_{p-1}.
\tag{E4}
$

This fixes the additive level of a periodic excess pattern from its differences. In particular a positive constant eventual excess is impossible: constant cyclic values have zero right-hand side, so their common value must be zero. Equivalently, if a permutation row eventually has a_j=j, its finite initial segment must also use exactly the corresponding finite set of values.

The eventual bound E_i(n)<=2(2i−1)^2, together with the finite boundary term from the all-index bound, supplies the consequence

$
\limsup_{n\to\infty}
\sqrt{\frac1n\sum_{j=1}^{n}(a_i(j)-j)^2}\le2(2i-1).
$

This is an average statement, not a pointwise displacement bound or a recurrence theorem. The identity does not force free triples, free seven-point runs, or infinitely many missed sums. It identifies a concrete restriction that the generic EDF packing construction does not enforce and that any sharp grasshopper construction must respect.


## 5. Consequences and limits

Combining the all-index upper bound with Theorem 3 gives

$$
\frac{\pi^2}{8}
\le
\limsup_{i\to\infty}
\frac{\sup_{n\ge1}(s_i(n)-T(n))}{i^2}
\le512
$$

for each of the ordinary, greedy, precise ordinary, and precise greedy
grasshopper arrays.

In particular, for every $C<\pi^2/8$, infinitely many rows contain a prefix
whose excess exceeds $Ci^2$. The quadratic dependence on the row index is
therefore optimal in order. Although Section 3 attains the limiting
constant $\pi^2/8$ in a broader class, no sharp grasshopper constant is
claimed.

The cap $B_i$ includes the initial transient. These results do not rule out
much smaller eventual excess bounds for individual rows. Since the packing
argument also applies to the precise variants, which cover every positive
integer, it cannot by itself prove that either nonprecise variant has
infinitely many missed sums.
