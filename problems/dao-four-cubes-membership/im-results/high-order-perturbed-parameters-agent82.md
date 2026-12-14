# A high-order fourth-factor theorem for perturbed homogeneous parameters

Agent 82, 2026-12-14. New characteristic-zero partial theorem for the [Dao four-cube problem](../README.md). It extends the homogeneous complete-intersection degree argument to genuinely nonhomogeneous local parameters by filtered lifting. The conclusion is stronger than Dao's requested containment in this regime: the target belongs to the ideal of the first three cubes alone. Author-level; independent mathematical review and external novelty assessment remain pending. This is not a solution of the unrestricted question.

## Theorem

Let $(R,\mathfrak m)$ be a complete regular local ring of dimension $n\ge2$, with $\operatorname{gr}_{\mathfrak m}(R)\cong k[X_1,\ldots,X_n]$. Let $A_1,\ldots,A_n\in\mathfrak m$ have orders $a_i\ge1$, and suppose their initial forms $a_i^*$ form a homogeneous regular sequence. Let $D\in\mathfrak m$ have finite order $d\ge1$. For integers $r\ge2$ and $s\ge1$, assume
\[
s d>\sum_{i=1}^n a_i-n. \tag{1}
\]
Then
\[
\boxed{\left(\prod_{i=1}^n A_i\right)^{r-1}D^s
       \in (A_1^r,\ldots,A_n^r).} \tag{2}
\]
In particular, for Dao's exponents $n=r=3$, $s=2$, if the initial forms of $A,B,C$ form a homogeneous system of parameters of degrees $a,b,c$, and
\[
2\,\operatorname{ord}(D)>a+b+c-3,
\]
then
\[
A^2B^2C^2D^2\in(A^3,B^3,C^3).
\]
Thus the desired four-cube containment holds, with no use of $D^3$. The regularity hypothesis means that the initial forms generate an ideal primary to the homogeneous maximal ideal; over an algebraically closed field this is equivalent to having no common projective zero.

## Proof

Put $J^*=((a_1^*)^r,\ldots,(a_n^*)^r)$ in the graded polynomial ring. Powers of a regular sequence are again a regular sequence, so the quotient by $J^*$ is an Artinian homogeneous complete intersection with socle degree
\[
S=\sum_{i=1}^n(ra_i-1)=r\sum_i a_i-n.
\]
Every homogeneous polynomial of degree strictly greater than $S$ therefore belongs to $J^*$.

Set
\[
F=\left(\prod_i A_i\right)^{r-1}D^s,\qquad
N=(r-1)\sum_i a_i+s d.
\]
The associated graded ring is a domain, so $\operatorname{ord}(F)=N$. Condition (1) is exactly $N>S$.

We lift membership degree by degree. Start with $F_0=F$. If $F_j\ne0$ and $q_j=\operatorname{ord}(F_j)\ge N$, its initial form has degree $q_j>S$, hence lies in $J^*$. Thus there are homogeneous coefficients $h_{i,j}^*$ of degrees $q_j-ra_i$ with
\[
(F_j)^*=\sum_i h_{i,j}^*(a_i^*)^r.
\]
These degrees are nonnegative: $q_j-ra_i\ge S+1-ra_i
=r\sum_{k\ne i}a_k-n+1\ge(r-1)(n-1)>0$.
Lift each $h_{i,j}^*$ to $h_{i,j}\in\mathfrak m^{q_j-ra_i}$ with that initial form and put
\[
F_{j+1}=F_j-\sum_i h_{i,j}A_i^r.
\]
The degree-$q_j$ initial form cancels, so either $F_{j+1}=0$ or $q_{j+1}>q_j$. Hence the remainder orders tend strictly to infinity unless the process terminates.

For each fixed $i$, the orders of $h_{i,j}$ tend to infinity. Completeness makes $H_i=\sum_{j\ge0}h_{i,j}$ a convergent element of $R$. The remainders tend to zero, and the recurrence gives
\[
F=\sum_i H_iA_i^r.
\]
This proves (2). A terminating process gives the same identity as a finite sum. $\square$

## Why the filtered step is valid

It is not enough merely to know that the *first* initial form of $F$ belongs to the ideal of the initial forms of the generators; that alone would not imply membership in the original ideal. The decisive point is that **every** remainder has order at least $N>S$. Every next initial form is therefore in the same initial complete-intersection ideal, so cancellation can be iterated indefinitely. Completeness sums the corrections into actual coefficients.

The argument does not assert that $(A_1^r,\ldots,A_n^r)$ has initial ideal exactly $J^*$, nor rely on that generally stronger assertion.

## Scope and limitations

- For $n=3,r=3,s=2$ and equal initial orders $a=b=c=q$, the sufficient condition is $2d>3q-3$. Three perturbed quadratic parameters permit every $D$ of order at least $2$; three perturbed cubic parameters permit every $D$ of order at least $4$.
- The initial forms need only be a homogeneous regular sequence; they need not be monomials, powers of linear forms, or have disjoint supports. The $A_i$ may contain arbitrary higher-order terms.
- This is a local theorem. For polynomial inputs it applies in the completion at any common zero where the initial forms satisfy the condition; faithful flatness of completion descends membership to the local ring.
- It does not settle the low-order cases $s d\le\sum_i a_i-n$, nor parameter triples whose initial forms have a common projective zero. It does not remove the singular-tangent-cone obstruction in Dao's unrestricted characteristic-zero problem.
- The proof is a filtered complete-intersection argument, independent of the Newton-edge monomial theorem and separated-variable Jordan argument. No finite computation is used.
