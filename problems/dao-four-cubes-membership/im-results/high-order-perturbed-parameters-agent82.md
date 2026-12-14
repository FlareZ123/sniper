# Low- and high-order fourth-factor theorems for perturbed homogeneous parameters

Agent 82, 2026-12-14. New characteristic-zero partial theorems for the [Dao four-cube problem](../README.md). They extend homogeneous complete-intersection arguments to genuinely nonhomogeneous local parameters by filtered lifting. In the high-order range the target belongs to the ideal of the first three cubes alone; in the low-order range it belongs to the fourth-cube ideal modulo the first three. Author-level; independent mathematical review and external novelty assessment remain pending. This is not a solution of the unrestricted question.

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
- The high- and low-order criteria leave a middle range in which neither applies, as well as parameter triples whose initial forms have a common projective zero. The equality transfer below handles some additional boundary cases. These results do not remove the singular-tangent-cone obstruction in Dao's unrestricted characteristic-zero problem.
- The proof is a filtered complete-intersection argument, independent of the Newton-edge monomial theorem and separated-variable Jordan argument. No finite computation is used.


## Theorem B: low-order range

If
\[
\sum_i a_i+d-n<r a_{\min}, \tag{L}
\]
then
\[
\boxed{\left(\prod_i A_i\right)^{r-1}D^{r-1}
       \in (A_1^r,\ldots,A_n^r,D^r).} \tag{B}
\]

**Graded surjectivity.** For every integer $q\ge T$, multiplication by $\delta^r$ maps
\[
G_{q-rd}\longrightarrow G_q
\]
surjectively. Its dual under the perfect Gorenstein pairing in socle degree $S_0$ is multiplication by $\delta^r$:
\[
G_{S_0-q}\longrightarrow G_{S_0-q+rd}.
\]
The dual target degree is
\[
S_0-q+rd=\sum_i a_i+d-n-(q-T).
\]
By (L), this is strictly less than $r a_{\min}$ for every $q\ge T$. The ideal $((a_i^*)^r)$ has no nonzero homogeneous element in any degree below $r a_{\min}$. Therefore if $\delta^r u=0$ in that graded component, then $\delta^r u=0$ already in the polynomial ring; since $\delta\ne0$ and the polynomial ring is a domain, $u=0$. The dual map is injective, so the original map is surjective.

The source degree $q-rd$ is nonnegative. Indeed (L) implies
\[
(r-1)\sum_i a_i-d>
r\left(\sum_i a_i-a_{\min}\right)-n
\ge (r-1)n-r\ge0.
\]

**Filtered lifting.** The target in (B) has order $T$. Every homogeneous form of every degree $q\ge T$ is, by graded surjectivity, in
\[
((a_i^*)^r,\delta^r).
\]
Starting with $F=(\prod_i A_i)^{r-1}D^{r-1}$, cancel its initial form using homogeneous coefficients times $(a_i^*)^r$ and $\delta^r$, lift those coefficients to $R$, and subtract the corresponding multiples of $A_i^r$ and $D^r$. The remainder has strictly larger order, still at least $T$, so the same surjectivity applies again. Coefficient orders tend to infinity; completeness sums the corrections and the remainders tend to zero. This proves (B).

## Equality boundary

If
\[
\sum_i a_i+d-n=r a_{\min}, \tag{E}
\]
the same duality argument proves graded surjectivity in every degree $q>T$: the dual target degree is then strictly below $r a_{\min}$. Thus filtered lifting works provided the *specific initial target*
\[
\left(\prod_i a_i^*\right)^{r-1}\delta^{r-1}
\]
belongs to $((a_i^*)^r,\delta^r)$ in degree $T$. One first lifts this single degree-$T$ membership; every subsequent remainder has degree greater than $T$ and is covered by strict graded surjectivity. This transfers any independently established homogeneous borderline case to arbitrary higher-order perturbations.

## Dao specializations of the low-order and equality criteria

For $n=r=3$, write $a,b,c$ for the orders of $A,B,C$ and $d$ for the order of $D$. If the tangent forms of $A,B,C$ are a homogeneous system of parameters, then:

- The high-order criterion (H) gives $A^2B^2C^2D^2\in(A^3,B^3,C^3)$ whenever $2d>a+b+c-3$.
- The low-order criterion (L) gives the desired containment whenever $a+b+c+d-3<3\min(a,b,c)$.
- At equality $a+b+c+d-3=3\min(a,b,c)$, any homogeneous proof for the initial target lifts to arbitrary higher-order perturbations of all four inputs by (E).

If $A,B,C$ have equal initial degree $q$, condition (L) holds for every $D$ of order $1$ or $2$, for every $q\ge1$. In particular, three perturbed cubic parameters and a fourth factor with quadratic initial form satisfy the full four-cube containment, even though the target lies below the socle degree of the first-three-cubes quotient. If all four initial forms are cubics, the homogeneous degree-three theorem in the companion A102 manuscript supplies the equality-boundary input in (E), so that case also persists under arbitrary higher-order perturbations. Combining all three regimes, if $A,B,C$ have equal initial degree $q\in\{1,2,3\}$ and their initial forms are a homogeneous system of parameters, then the desired containment holds for **every** $D\in\mathfrak m$ of finite order: for $q=1$ the high-order criterion always applies; for $q=2$ the low-order criterion covers $d=1$ and the high-order criterion covers $d\ge2$; for $q=3$ the low-order criterion covers $d\le2$, the homogeneous A102 theorem supplies the equality case $d=3$, and the high-order criterion covers $d\ge4$.

