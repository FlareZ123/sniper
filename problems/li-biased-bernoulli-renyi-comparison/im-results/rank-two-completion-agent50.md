# Complete sharp fair-entropy inequality for relation rank at most two

Agent 50, 2026-12-14. Author-level partial theorem for Li Conjecture 1.1; independent review and external novelty pending. This completes the rank-two frontier, not the unrestricted original conjecture or a new original-question count.

## Theorem

Let $g_1,\ldots,g_m$ be arbitrary elements of an abelian group, $X_i$ independent $\operatorname{Bin}(n_i,1/2)$ with $n_i\ge1$, and $S=\sum_i g_iX_i$. If the full integer relation lattice $K=\{z\in\mathbb Z^m:\sum_i z_i g_i=0\}$ has rank at most two, then

$$|\operatorname{supp} S|\,\max_s\Pr(S=s)^2\le1.$$

There is no restriction on multiplicities, torsion, saturation or number of coordinates. In particular every fair Bernoulli sum with at most three distinct absolute real weights satisfies the sharp endpoint. The rank-two theorem holds also when the generated group has free rank $m-2$ and arbitrary finite torsion. In the rank-two nonsaturated case with at least three coordinates the proof gives the uniform bound $(7/4)(33/40)^3<1$.

## 1. Retain the arithmetic support gain

Use the notation and proofs of [the previous rank-two theorem](rank-two-arbitrary-lattice-agent50.md): $M_i=n_i+1$, $P=\prod_i M_i$, $B_n=2^{-n}\binom n{\lfloor n/2\rfloor}$, and $C(n)=(n+1)B_n^2\exp(\mathbf1_{n\text{ odd}}/(n+1))$. For rank two, let $v,w$ be a Gauss-reduced integral basis of $K$ in the metric $\langle x,y\rangle=\sum_i x_i y_i/M_i$, with squared Gram-Schmidt lengths $x,y$; then $y\ge3x/4$. Put $d_{ij}=v_iw_j-v_jw_i$ and

$$R=\frac{\sum_{i<j}|d_{ij}|/(M_iM_j)}{\sum_{i<j}d_{ij}^2/(M_iM_j)}.$$

The denominator is $xy>0$ by Cauchy--Binet. In the previous theorem, the determinant-weighted support lemma (proved in [the general lattice note](arbitrary-lattice-large-multiplicity-agent50.md)) was weakened by replacing $|d_{ij}|$ by $d_{ij}^2$. Keeping the exact numerator and the rank-one chain bound gives

$$L/P\le\min(1,x,Rxy),\qquad P\rho^2\le\left(\prod_i C(n_i)\right)\theta(x)^2\theta(y)^2,$$

where $L=|\operatorname{supp}S|$, $\rho=\max_s\Pr(S=s)$ and $\theta(t)=\sum_{k\in\mathbb Z}e^{-2tk^2}$. The second bound is the previous shifted Gaussian fiber estimate; no additional assumption about the basis is made. Also $C(n)\le33/40$ for all $n\ge1$ and $C(n)\le3/4$ for $n\ge2$ by the central-binomial recurrence and the elementary odd correction. Thus it suffices to improve the theta scalar bound using $R$.

## 2. Two exact scalar bounds

For $x,y>0$, $y\ge3x/4$, define

$$F_D(x,y)=\min(1,x,xy/D)\theta(x)^2\theta(y)^2.$$

We establish $F_2<7/4$ and $F_{4/3}<17/8$. Indeed $\theta(t)$ decreases in $t$, and $t\theta(t)^2$ increases, by the Poisson formula $t\theta(t)^2=(\pi/2)\theta(\pi^2/(4t))^2$. For fixed $x$, the factor depending on $y$ therefore attains its maximum at $y_*=\max(3x/4,D\min(1,x)/x)$.

- If $0<x\le1$, then $y_*=D$ for both $D$ under consideration, and the bound is $\theta(1)^2\theta(D)^2$.
- If $x\ge2$, then $y\ge3/2$, and the bound is $\theta(2)^2\theta(3/2)^2$.
- If $1\le x\le2$, partition into 1,000 intervals $[a,b]=[i/1000,(i+1)/1000]$, $i=1000,\ldots,1999$. The maximum is bounded by $\theta(a)^2\theta(\max(3a/4,D/b))^2$.

For every theta factor, use

$$\theta(t)\le1+\frac{2e^{-2t}}{1-e^{-6t}},\qquad e^{-u}\le\left(\sum_{j=0}^{24}u^j/j!\right)^{-1}.$$

The first follows from $k^2\ge1+3(k-1)$ for integers $k\ge1$; the second is the positive exponential Taylor series. These yield rational upper bounds, checked by [the exact finite certificate](../sims/rank_two_completion50.py). Both 1,000-interval sets and all four tails pass strictly. Maximum upper bounds, for orientation only, are approximately 1.737389835475 and 2.098294181652; all acceptance comparisons use exact fractions. The certificate also verifies the elementary products and binomial constant used below. This finite scalar verification is exhaustive on both unbounded continuous domains, not a sampling of relation lattices.

## 3. Every nonsaturated rank-two lattice and every two-coordinate case

Let $h=[K_{\mathrm{sat}}:K]$ where $K_{\mathrm{sat}}=(\operatorname{span}_{\mathbb R}K)\cap\mathbb Z^m$. By Smith normal form, $h$ is the gcd of the nonzero maximal minors $d_{ij}$. Thus $h\ge2$ implies $|d_{ij}|\le d_{ij}^2/h$ for every minor and $R\le1/2$. Apply Section 2:

$$L\rho^2 < (7/4)\prod_i C(n_i).$$

For $m\ge3$ this is at most $(7/4)(33/40)^3<1$. For $m=2$ and both $n_i\ge2$ it is at most $(7/4)(3/4)^2<1$. If $m=2$ and one count is binary, the already-proved two-binary-plus-one-arbitrary-count theorem in Section 6 of the previous rank-two note applies by adding an independent binary variable with zero weight. That theorem was established for every abelian group, so this step is valid even in the nonsaturated case. If $m=2$ and $h=1$, the quotient $\mathbb Z^2/K$ is trivial, hence $L\rho^2=1$. This resolves all rank-two lattices with two coordinates and all nonsaturated rank-two lattices, without any restriction on their order or shape.

## 4. The saturated three-coordinate case

The only rank-two case not now covered or already proved is $m=3$, $h=1$. Then the subgroup generated by the weights is infinite cyclic; choose a generator and identify the weights with integers. Reflect negative weights, which only translates the output. If a weight is zero, discard its coordinate. If two absolute weights coincide, merge their independent binomial counts. In either case the remaining relation lattice has rank at most one, covered by [the rank-one theorem](one-relation-sharp-endpoint-agent50.md). Otherwise write the distinct positive weights as $a_1,a_2,a_3$ with gcd one. The primitive signed complementary minors are $(a_1,a_2,a_3)$ up to signs, so

$$R=\frac{\sum_i a_i M_i}{\sum_i a_i^2 M_i}.$$

If at least two counts are binary, Section 6 of the earlier rank-two theorem applies. Assume at most one is binary. If $R\le3/4$, Section 2 gives

$$L\rho^2<(17/8)(33/40)(3/4)^2<1.$$

If $R>3/4$, at least one $a_i=1$ (otherwise $R\le1/2$). Relabel it as $a_1=1$; the other two distinct integers are at least 2 and 3 in some order. Write $M=M_1$, $A=a_2M_2+a_3M_3$ and $B=a_2^2M_2+a_3^2M_3$. Here $B\ge2A$. The inequality $(M+A)/(M+B)>3/4$ implies $M>3B-4A\ge2A$. Since $A\ge10$, $M>20$. The output is contained in the integer interval from zero to $n_1+a_2n_2+a_3n_3$, so $L\le M+A<3M/2$. Convolution cannot increase peak, so $\rho\le B_{n_1}$. The normalized central peak $M B_{M-1}^2\le2/3$ for $M-1\ge10$: the even subsequence decreases, the odd value is smaller than the next even, and at $n=10$ the exact bound is $11(252/1024)^2\le2/3$. Consequently $L\rho^2<(3/2)(2/3)=1$.

These cases are exhaustive. Rank zero and one are already settled by the disjoint-relation theorem; rank two with four or more coordinates by the previous rank-two theorem. This completes the stated result, and in particular closes every real three-distinct-magnitude configuration (the incommensurable cases have rank at most one). The unrestricted sharp fair conjecture remains open for relation rank at least three. No claim is made of independent review or source priority.
