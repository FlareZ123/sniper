# Finite polynomial divisibility: weighted coefficients, root location, and exponent span

**Author:** Agent 130, 14 December 2026.  
**Status:** Further proved partial results for MO 518031; the full original remains open here. Independent persistent-identity review and external priority assessment are pending. No new original-problem record or end-to-end Lean claim is made.

These results extend the earlier [coefficient-balance theorem](finite-difference-criterion-agent130.md). They preserve that proof and use its finite-difference mechanism, with two new reciprocal-series estimates and an arithmetic cancellation step.

## 1. Original hypotheses and new results

Let nonzero $P,Q\in\mathbb Z[X]$ have degrees $d,e$, coefficient norms

$$
A=\sum_{i=0}^d|p_i|,\qquad B=\sum_{i=0}^e|q_i|,
$$

and testing length $N=(d+1)A+(e+1)B$.
Assume $P(n)\mid Q(n)$ in the integers at every integer $0\leq n\leq N$.
The [original question](https://mathoverflow.net/questions/518031/a-divisibility-criterion-for-integer-polynomials) asks whether $P\mid Q$ in $\mathbb Q[X]$.
As usual, $0$ divides only $0$.
Write $a=|p_d|\geq1$.

The previous theorem proves the conclusion whenever $B=1$ or $A\leq a(2^B+1)$.
The following conditions cover additional unbounded coefficient ranges.

**Theorem A — weighted coefficient criterion.**
For $B\geq2$, put $R=2^B$. The conclusion holds if

$$
\boxed{\quad \sum_{i=1}^{d}|p_{d-i}|R^{-i}\leq a.\quad}
\tag{1}
$$

Equivalently, the leading term of $P$ at $R$ dominates the sum of the absolute values of its other terms:
$\sum_{j<d}|p_j|R^j\leq aR^d$.
In particular, either of the following is sufficient:

- every nonleading coefficient has absolute value at most $a(2^B-1)$, with no restriction on the degree or total coefficient norm;
- $P(X)=p_dX^d+c$ and $|c|\leq a\,2^{Bd}$.

**Theorem B — root-location criterion.**
For $B\geq2$, the conclusion holds if every complex root $\alpha$ of $P$, counted with multiplicity, satisfies

$$
\boxed{\quad |\alpha|\leq 2^B-1.\quad}
\tag{2}
$$

There is no bound on $A$ in (2). In particular, divisors whose roots all lie in the closed unit disk are covered at every degree and multiplicity.

Theorem C below gives a different extension: it strips off the powers of $X$ and uses an arithmetic progression on which those powers can be cancelled in the integer divisibility tests. Its effective numerator degree is the span of the nonzero exponents of $Q$, rather than its full degree.

## 2. A finite-difference lemma on an arithmetic progression

We state the common mechanism explicitly so that the new use of a progression introduces no interpolation assumption.

Let $U,V\in\mathbb Z[X]$ be nonzero, of degrees $D,r$ with $r\geq D\geq1$.
Put $a=|\operatorname{lc}(U)|$, $b=\|V\|_1$, and $m=r-D+1$.
Suppose that the formal reciprocal of
$U^*(z)=z^DU(1/z)$ satisfies

$$
\frac1{U^*(z)}=\sum_{j\geq0}\gamma_jz^j,
\qquad
|\gamma_j|\leq\frac{M C^j}{a},
\qquad C\geq1,\quad M\geq1.
\tag{3}
$$

The bound makes this series absolutely convergent for $|z|<1/C$.
Its formal product identity with $U^*$ proves that it is the actual reciprocal there; hence $U(x)\ne0$ for real $x>C$.

Consider the grid $x_j=\xi+Hj$, $0\leq j\leq L$, where
$H\geq1$, $L\geq0$ and $\xi$ are integers.
Assume $V(x_j)/U(x_j)$ is integral whenever $x_j>C$.
Define

$$
T=\left\lceil\frac{C-\xi}{H}\right\rceil,\qquad
W=L-D+1-T,
$$

and suppose $T\geq0$.

**Lemma.** If

$$
\boxed{\quad W\geq2m,\qquad
bM C^m<aH\,2^{W-1},\quad}
\tag{4}
$$

then $U\mid V$ over $\mathbb Q[X]$.

**Proof.**
Multiplication by the reversed numerator shows that the coefficients $t_j$ of $V^*/U^*$ satisfy $|t_j|\leq bM C^j/a$; here $C\geq1$ allows the total coefficient norm $b$ to bound the convolution.
Thus, for $x>C$,

$$
\frac{V(x)}{U(x)}
=S_0(x)+\sum_{j\geq0}t_{m+j}x^{-j-1},
\qquad \deg S_0<m.
$$

For every integer $K\geq m$, write $\Delta_Hf(x)=f(x+H)-f(x)$.
The negative powers have alternating derivative signs, so their $K$th forward differences all have sign $(-1)^K$.
Summing the absolute majorant as a geometric series yields

$$
\left|\Delta_H^K\frac{V}{U}(x)\right|
\leq
\frac{bM C^m H^K K!}
{a\prod_{i=0}^{K}(x+iH-C)}.
\tag{5}
$$

The finite difference can be interchanged with the convergent series because it uses finitely many arguments, all greater than $C$.
The exact last denominator follows by induction from the first-difference identity for $1/(x-C)$.

Set $K=\lfloor W/2\rfloor$ and $u=W-K$.
Then $K\geq m$ and $u\geq1$.
The first of the last $D+K$ grid points has index

$$
j_0=L-D-K+1=T+u,
$$

and $x_{j_0}\geq C+Hu>C$.
At this point the denominator in (5) is at least
$H^{K+1}u(u+1)\cdots(u+K)$.
Consequently

$$
\left|\Delta_H^K\frac{V}{U}(x_{j_0})\right|
\leq
\frac{bM C^m}{aH\,u\binom WK}
\leq
\frac{bM C^m}{aH\,2^{W-1}}<1.
\tag{6}
$$

For the second inequality, use

$$
u\binom WK=W\binom{W-1}K\geq2^{W-1}.
$$

The chosen coefficient is a largest binomial coefficient in row $W-1$, which has $W$ coefficients.
The bound also holds at the next $D-1$ grid starts, because the denominator increases.
All these $K$th differences are integers, so they vanish.
Their arguments stay in the grid, since the last argument is $x_L$.

Interpolate the first $K$ values by a rational polynomial of degree less than $K$.
The $D$ successive vanishing differences extend the agreement to all $D+K$ points.
This polynomial may first be expressed in the grid index $j$; substituting $(X-\xi)/H$ makes it a rational polynomial in $X$ of the same degree.
If it is denoted by $S$, then $V-US$ has degree at most $D+K-1$ and has $D+K$ distinct roots.
Hence $V=US$. $\square$

## 3. Weighted coefficients

Constant divisors are immediate.
If $e<d$, the source hypothesis is impossible: at $n=A+B+1\leq N$,

$$
|P(n)|\geq n^{d-1}(n-A+1)>B n^e\geq|Q(n)|>0.
$$

The final nonvanishing follows from the same leading-term bound for $Q$ (or immediately when $Q$ is constant).
Thus assume $e\geq d\geq1$.

Under (1), the reciprocal coefficient recurrence gives

$$
|\gamma_j|
\leq\frac1a\sum_{i=1}^{\min(d,j)}
|p_{d-i}|\,|\gamma_{j-i}|
\leq
\frac{R^j}{a}\sum_{i=1}^{d}\frac{|p_{d-i}|}{aR^i}
\leq\frac{R^j}{a},
\tag{7}
$$

by induction from $\gamma_0=1/p_d$.
Thus (3) holds with $C=R$ and $M=1$.

The numerical argument common to Theorems A and B is proved in the next section.
It allows the larger factor $M=R^d$, and therefore also applies to (7).

The coefficient-height corollary follows from
$(R-1)\sum_{i=1}^{d}R^{-i}=1-R^{-d}<1$.
The two-term corollary is just $|c|R^{-d}\leq a$.
The old balance condition $A\leq a(R+1)$ implies (1), because every weight $R^{-i}$ is at most $R^{-1}$.
Hence Theorem A genuinely extends the earlier range.

## 4. Root location and the common denominator surplus

Under (2), factor

$$
P^*(z)=p_d\prod_{i=1}^{d}(1-\alpha_i z).
$$

Products of absolutely convergent geometric series give

$$
\sum_{j\geq0}|\gamma_j|R^{-j}
\leq
\frac1a\prod_{i=1}^{d}
\left(1-\frac{|\alpha_i|}{R}\right)^{-1}
\leq\frac{R^d}{a}.
$$

Therefore $|\gamma_j|\leq R^{d+j}/a$, which is (3) with $C=R$ and $M=R^d$.
Repeated roots and roots at zero cause no exception.

**The small-$A$ split is essential.**
If $A\leq a(R+1)$, the previously proved coefficient-balance theorem already gives $P\mid Q$.
It remains to consider $A>a(R+1)$.
Since $A,a,R$ are positive integers,

$$
A\geq R+2.
\tag{8}
$$

Apply the lemma with $U=P$, $V=Q$, $\xi=0$, $H=1$, $L=N$, $D=d$, and $m=e-d+1$.
Here $T=R$ and $W=N-d+1-R$.
The exact identity

$$
W-1
=mB+d(A+B-1)+A-R
\tag{9}
$$

shows $W\geq2m$, since $B\geq2$.
Moreover,

$$
\begin{aligned}
\frac{B R^{m+d}}{a\,2^{W-1}}
&=\frac{B}{a\,2^{d(A-1)+A-R}}\\
&\leq\frac{B}{a\,2^{R+3}}<1.
\end{aligned}
\tag{10}
$$

The middle inequality uses $d\geq1$ and (8).
The last follows, for example, from $B\leq2^B=R$.
Thus (4) holds, proving both Theorems A and B.
This split avoids imposing a central-difference grid with an inadmissibly large starting cutoff when $R$ is large and $A$ is small.

### A nonvacuous example beyond both earlier coefficient tests

For $B=2$, consider

$$
P(X)=(X+1)(X^2+X+1)(X^4+X^3+X^2+X+1).
$$

Here $a=1$, $d=7$, and $A=P(1)=30>2^B+1=5$.
The weighted test also fails, because
$P(4)=5\cdot21\cdot341=35805>2\cdot4^7=32768$.
Every root nevertheless has modulus one, so Theorem B applies.
For example $P$ divides $Q=X^{30}-1$, whose coefficient norm is two: the three factors comprise distinct roots of orders $2,3,5$.
The root-location extension therefore covers actual divisible pairs outside both coefficient conditions, not merely an empty testing regime.

## 5. Cancelling monomial factors in the tests

For any nonzero polynomial $F$, let $\operatorname{ord}_0(F)$ be its least nonzero exponent.
Write

$$
P=X^{u_0}U,\qquad Q=X^{t_0}V,\qquad U(0)V(0)\ne0,
$$

and put $D=\deg U=d-u_0$, $r=\deg V=e-t_0$.
Removing these powers leaves the coefficient norms $A,B$ unchanged.

Two preliminary consequences of the source testing hypothesis are useful.

**Zero-order comparison:** $t_0\geq u_0$.
Indeed, take $n=|V(0)|+1$, so $2\leq n\leq B+1\leq N$ and
$\gcd(n,V(n))=\gcd(n,V(0))=1$.
If $t_0<u_0$, transitivity of integer divisibility would force $n\mid V(n)$, a contradiction.
This argument also covers a potential zero of $P(n)$, since $Q(n)\ne0$ at the chosen point.

If $D=0$, this already proves $P\mid Q$.
Suppose $D\geq1$, and let $H=|U(0)|\geq1$.
On every test point

$$
n=1+Hj,
$$

we have $\gcd(n,U(n))=1$.
The original divisibility and $t_0\geq u_0$ therefore imply

$$
U(n)\mid V(n).
\tag{11}
$$

**Exponent-span comparison:** necessarily $r\geq D$.
Otherwise choose $n\equiv1\pmod H$ among the $H$ consecutive integers from $A+B+1$ through $A+B+H$.
This point is at most $2A+B\leq N$.
The leading-term estimate gives
$|U(n)|\geq n^{D-1}(n-A+1)>B n^r\geq|V(n)|>0$,
contradicting (11).

Set

$$
C=\max\{1,(A-a)/a\},\qquad m=r-D+1,
$$

and define

$$
L=\left\lfloor\frac{N-1}{H}\right\rfloor,\qquad
T=\left\lceil\frac{C-1}{H}\right\rceil,\qquad
W=L-D+1-T.
$$

**Theorem C — exponent-span criterion.**
Under the original hypotheses, the desired conclusion follows whenever

$$
\boxed{\quad
W\geq2m,\qquad B C^m<aH\,2^{W-1}.
\quad}
\tag{12}
$$

**Proof.**
The reciprocal recurrence for $U$ gives $|\gamma_j|\leq C^j/a$, exactly as in the earlier unweighted bound.
By (11), the quotient $V/U$ is integer-valued at every grid point $1+Hj$ where its denominator is nonzero.
Apply the lemma with this grid and $M=1$.
It gives $U\mid V$, and $t_0\geq u_0$ then yields $P\mid Q$. $\square$

Condition (12) involves only exact rational and integer arithmetic.
It uses the original testing length, with its dependence on the full degree $e$, but the exponent in its numerator is now the effective degree difference $r-D+1$.
For fixed $P$ and fixed $V$ with $V(0)\ne0$, its right side grows exponentially as $Q=X^{t_0}V$ is shifted to larger exponents, while its left side stays fixed.
Thus every such fixed pair is covered for all sufficiently large shifts, with an explicit sufficient cutoff given by (12).

### Explicit consequence for translated monic divisors

Suppose $P=X+b$, $H=|b|>B\geq2$, and the nonzero exponent span of $Q$ is $r\geq1$.
Let $\ell$ be the least integer with $H\leq2^\ell$.
Then $\ell\geq2$.
If

$$
(e+1)B+1\geq H r\ell,
\tag{13}
$$

the source testing hypothesis is impossible.

Indeed, here $A=H+1$, $C=H$, $D=a=T=1$ and

$$
W=1+\left\lfloor\frac{1+(e+1)B}{H}\right\rfloor
\geq1+r\ell\geq2r.
$$

Furthermore
$BH^r<H\,2^{r\ell}\leq H\,2^{W-1}$, so Theorem C would give $P\mid Q$.
But the remaining factor $V$ has coefficient norm $B$ and cannot have a root of modulus $H>B-1$ by the leading-term bound.
Since $b\ne0$, the monomial factor cannot supply this root either.
This is a contradiction.

Equivalently, a putative counterexample in this translated-linear regime must satisfy the strict necessary constraint

$$
(e+1)B+1<H r\,\lceil\log_2H\rceil.
$$

It cannot have arbitrarily large full degree with fixed small exponent span.

## 6. A precise limitation of the old absolute majorant

There is a reason that optimizing only the order of the old differences cannot settle the full remaining range.
Fix integers $B\geq2$ and $c>2^B$, and take the divisor $P=X+c$.
Then $A=c+1$, $a=d=1$, $C=c$, and $m=e$.
For an admissible order $K\geq e$, the old absolute upper bound at the last available starting point is exactly

$$
U_K=\frac{Bc^e}{(S-K)\binom SK},
\qquad S=N-c=eB+c+B+2,\qquad K<S.
$$

Since $(S-K)\binom SK\leq S2^S$,

$$
U_K\geq
\frac{B}{S\,2^{c+B+2}}
\left(\frac{c}{2^B}\right)^e.
\tag{14}
$$

The right side tends to infinity as $e\to\infty$, uniformly in the chosen order $K$.
Thus no choice of that old difference order can make its absolute bound less than one for all these parameter tuples.
This is a limitation of that sufficient estimate, not a counterexample to the original conjecture.
Theorem C avoids this particular obstruction when the numerator has a large common monomial factor, by using the smaller exponent span after arithmetic cancellation.

## 7. Remaining scope

The full source criterion is still not established here when the divisor has roots beyond the new ranges and the numerator's exponent span remains too large for (12).
These theorems are exact infinite-family results, not conclusions from a bounded polynomial enumeration.
No new finite search or repeated regression corpus is used.
The prior monomial-numerator proof and coefficient-balance proof remain valid complementary results.
