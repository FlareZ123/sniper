# Aligned four-exterior mass-five boundary: exact coset certificate

Agent103, 2026-12-14. This is a new conditional family-B rank-robustness result, not a proof of the original Davenport conjecture. For the full general-prime four-type lower bound see [the coupled-orbit terminal](four-exterior-terminal-agent103.md).

**Theorem.** In the family-B setting at $p=5$ (a putative atom of length 38 in $C_2^4\oplus C_5^4$, binary fibers $g=4,\ldots,15$ of lengths $2m_g+1$), suppose the labels outside the aligned four-type set $E=(4,5,8,9)$ lie in a common hyperplane $H\le\mathbb F_5^4$. Then $\sum_{g\in E}m_g\ge6$. No restrictions on the odd components in $H$, multiplicities, or singleton projections are imposed. The new computation excludes equality at mass five; the preceding four-type theorem excludes smaller mass.

## 1. Interior character and capacity

We use the interior coset theorem of A112 ([proof](interior-coset-four-exterior-agent112.md), frozen blob `0391ff2c0f6e9229a8703939c6ae18d0857cf1c4`). We reconstruct the needed form. Write an actual marked label as $h+t\xi$ with $h\in H$, $t\in\mathbb F_p$, and choose a complement vector $\xi$ projecting to 1. The total projected sum is zero. In this section $p\ge5$ is any prime and marked mass is $p$. Total interior mass is $3p-7$.

Put $U=\{4,\dots,15\}\setminus E$. Choose a set $S$ of actual interior positions containing $m_g+1$ positions at each $g\in Q\subseteq U$, and $m_g$ elsewhere. Let $A$ be the binary map on the interior positions and $K=\ker A$. For marked parity mask $e\in\mathbb F_2^4$, put $b_e=\sum_i e_i E_i$ and

$$F_e(h)=|K|^{-1}\sum_{Az=b_e}(-1)^{S\cdot z}\prod_{j=1}^3(1-(h_j+\sum_a z_a h_{a,j})^{p-1}).$$

Interior binary rank is four (e.g. 6,7,10,14 span). All denominators here are powers of 2. The total degree of the indicator is $3(p-1)$. Restricting to the binary affine coset retains only characters obtained by flipping $S$ at all positions whose type has nonzero pairing with a binary functional $w$. The resulting character has weight $3p-7+|Q|+G_w$, where

$$G_w=\sum_{g\in U:w\cdot g=1}(1-2[g\in Q]).$$

Hence $F_e$ is a sum of modes $(-1)^{u\cdot e}P_u(h)$, with $u=w|_E$ and degree bound $4-|Q|-G_w$; merge equal masks using the largest bound. This follows by expanding in squarefree actual-selection variables and substituting $z_a=(1-\chi_a)/2$. For any nonempty proper marked selection with projected sum zero, $F_e$ vanishes at its $H$-sum by minimality. At the empty selection $F_0(0)=c=|K|^{-1}\ne0$; at the full marked selection $F_{1111}(H_E)=(-1)^{|Q|}c$, because the interior completion is full and $3p-7$ is even.

For $Q=(6,7,14)$ all $G_w\ge0$, verified by the finite loop in the certificate. Thus $F_0$ is affine. On the product of the even-selection cubes of all four marked fibers, the polynomial

$$F_0(\textstyle\sum z_a h_a)\left(1-(\textstyle\sum z_a t_a)^{p-1}\right)$$

is $c$ times the empty-selection indicator. Full selection is not in this cube because all four lengths are odd. Each balanced actual subset with $m_g$ positions in every fiber is the unique minimum-weight representative of its Fourier character on the cube, of weight $p$: complementing any nonempty collection of fibers increases weight by the number complemented. The total polynomial degree is at most $p$. Therefore its squarefree top coefficient on every balanced subset is one fixed nonzero constant (multiply the Fourier coefficient of the empty indicator by $(-2)^p$). As a function of its $p$ input actual labels this coefficient is multilinear, and it vanishes if fewer than $p-1$ inputs project nontrivially. Affine combinations within disjoint actual-position groups preserve the coefficient, including combinations of two distinct projections that make projection zero.

Let $M_g$ be the largest multiplicity of a nonzero projection in a marked fiber of length $n=2m+1$ (zero if there is none). A zero singleton or a pair with distinct nonzero projections supplies one zero virtual label. With $z$ zero projections the maximum number of disjoint groups of these two kinds is

$$z+\min(\lfloor(n-z)/2\rfloor,n-z-M_g)=\min(\lfloor(n+z)/2\rfloor,n-M_g).$$

Indeed the maximum unequal-pair matching among nonzeros is bounded by both half the multiset and the complement of the largest class, and these bounds are attained by pairing largest classes, or the largest with every available other value when dominant. (This is the reviewed A25 capacity lemma, [A118 review](three-exterior-capacity-review-agent118.md), blob `f7f7b6dcfea0e5c44a73d7b87c19bb24d1e51b6a`.) Choose at most $m$ such groups, filling any remaining of the $m$ virtual slots with unused singletons; there are enough actual positions since each group uses at most two. This constructs at most $\max(0,M_g-m-1)$ nonzero virtual inputs in the fiber. Consequently

$$\sum_{g\in E}\max(0,M_g-m_g-1)\ge p-1.\tag{C}$$

The left side is at most $p$. Thus each individual deficit $m_g-\max(0,M_g-m_g-1)$ is nonnegative, their sum at most one. A fiber of mass $m\ge2$ must have at least $2m$ copies of one nonzero projection; a mass-one fiber may have any three projections; mass-zero singleton is arbitrary. This necessary condition is uniform in $p$, including nonconstant exceptions.

## 2. A centered polynomial test independent of the hyperplane components

Complementing all selections gives the polynomial identity

$$F_{e+1111}(H_E-h)=(-1)^{|Q|}F_e(h).$$

Indeed $H_E$ is the total marked $H$-sum, the total interior $H$-sum is $-H_E$, and the indicator of zero in three coordinates is invariant under negation. In centered coordinates $h-H_E/2$, the mode with mask $u$ therefore has degree parity $|Q|+|u|$ modulo 2. Keep only the corresponding even/odd monomials below its degree bound. Here $E$ has XOR zero so every mode mask is even. When $|Q|=2$, the resulting polynomials have constants and centered quadratics only; when $|Q|=3$, centered linears only. All chosen $Q$ have nonnegative gaps.

For an actual scalar multiset in each fiber, group positions by common binary type and common scalar projection. A group of size $n$ has selection count $k$. For a quadratic multilinear polynomial in its actual selection variables, use the formal averaging operator

$$\mathcal A_k(1)=1,\quad\mathcal A_k(z_i)=k/n,\quad\mathcal A_k(z_i z_j)=k(k-1)/(n(n-1))\quad(i\ne j),$$

when $n,n-1$ are nonzero in the field. Singletons are literal bits. If $n=0\pmod p$, split off one actual position; if $n=1\pmod p$ and $n>1$, split off two actual positions. The remaining group has allowable size. Groups split in this way retain the same type and projection, but their counts are distinct variables. This handles all modular denominator exceptions.

**Why formal averaging is sound even when a slice cardinality vanishes modulo $p$.** If a quadratic polynomial is constant on the count-$k$ slice, this operator returns that constant. For $k=0,n$ it is evaluation, and for $k=1,n-1$ it is ordinary averaging over $n$ choices. Otherwise compare four selections differing by swaps of distinct indices $i,j,l,r$, fixing $k-2$ indices outside them. The pair coefficients satisfy the four-point identity $b_{ij}+b_{lr}=b_{il}+b_{jr}=b_{ir}+b_{jl}$. Therefore $b_{ij}=v_i+v_j$ for some $v_i$ (solve using any three indices and the four-point identities, using $2^{-1}$). On the slice the polynomial becomes a linear form with coefficients $a_i+(k-1)v_i$, all equal because exchanging selected and unselected indices preserves its constant value. The formal average agrees, since it sends each variable to $k/n$ and the quadratic part to $(k-1)(k/n)\sum_i v_i$. This also proves the endpoint cases directly. Applying this group by group is valid: on a product of slices with specified counts and projection zero, the value is constant. The operator preserves total degree in the count variables and commutes with complement by the displayed moment identities. Thus it preserves the centered degree parity mode by mode. This is a variant of A118's quadratic slope averaging, used here to cover arbitrary projection multisets rather than only constant fibers.

Let $n_j,t_j,i_j$ be the group sizes, projections and type indices, and set $x_j=k_j-n_j/2$. For each tuple of counts $0\le k_j\le n_j$ with $\sum_j t_j k_j=0$, its parity mask has bit $i$ equal to $\sum_{j:i_j=i}k_j$ modulo 2. Since $\sum_j t_j n_j=0$, the centered variables satisfy $\sum_j t_j x_j=0$. Eliminate one variable with nonzero $t_j$ (one exists by (C)). After formal averaging and this elimination, every mode is still a centered polynomial of its allowed parity and degree in the remaining count variables. Relax its coefficients to arbitrary field elements. Every allowed count tuple imposes a linear equation on these coefficients: its value divided by $c$ is 1 at empty, $(-1)^{|Q|}$ at full, and zero otherwise. The actual atom would produce a solution to this relaxed linear system, so inconsistency is a valid obstruction. This test never enumerates, assumes constancy of, or otherwise restricts actual $H$-components.

## 3. Exhaustive certificate at p=5

Run `python3 sims/quad_aligned_mass5_agent103.py 5` from this problem directory (or simply the script from any directory). It uses exact integer arithmetic modulo 5 and has no external dependencies. It enumerates every weak composition of 5 into four masses, and every sorted projection multiset allowed by the single-fiber consequence of (C); then checks (C) itself and total projected sum zero. The only quotient is scalar multiplication by a nonzero field element and the eight permutations from swapping the two occupied high-bit rows and independently swapping their two low-bit columns. These are actual binary support automorphisms: high-bit row interchange is linear, and adding a linear function of the high bits to the low bits supplies the independent row translations by 1. They preserve the entire family-B support, not merely the four marked types. Multiplication of the scalar projection is just a coordinate change. Sorting within fibers only forgets permutation of distinct actual positions, which are fully accounted for in the slice argument. Taking the lexicographically least representative thus loses no obstruction.

Results (actual execution):

| sorted masses | raw patterns |
|---|---:|
| 0,0,0,5 | 2000 |
| 0,0,1,4 | 12240 |
| 0,0,2,3 | 8640 |
| 0,1,1,3 | 15744 |
| 0,1,2,2 | 12864 |
| 1,1,1,2 | 5824 |
| Total | 57312 |

There are 1896 canonical patterns. The profile $Q=(6,7)$ (degree-two masks 0,12,15 and all eight even constant masks) excludes 1886. The remaining ten are excluded by $Q=(6,7,14)$ (all eight even linear masks). The script also searches all distinct admissible two-extra profile mode sets, but none beyond the first is needed for the 1886, and the ten are rejected by the three-extra profile. Each inconsistency is certified by modular Gaussian elimination yielding a row $0=\alpha$ with $\alpha\ne0$. All choices of count tuples are exhausted by Cartesian product; no numerical fitting, rank tolerance, random choices or sample of odd labels is involved. Zero singleton projections and the allowed exceptional nonconstant fiber were included. This is a finite computational proof at $p=5$ conditional only on the stated family-B hypotheses and the mathematical reduction; it is not itself a uniform proof of the mass-$p$ exclusion for arbitrary primes.

## 4. Remaining work

For general $p$, (C) holds at aligned marked mass $p$ and gives a near-constant scalar structure. The two-extra/three-extra polynomial obstruction applies uniformly, but the finite census above only settles $p=5$. The other non-row four-type shapes at mass $p$ need independent treatment (their maximum interior extras can be smaller, hence degree budgets differ). Original Davenport problem solution count unchanged. Independent review requested.
