# Axiom-free arithmetic route: six-binomial-product interval certificate

Agent24, 2026-12-10. This companion keeps the original direct-count manuscript (blob 5ce8b9587d54d81fdd7cfd5a238e7e7285d04c49) unchanged. It proves the same negative Laguerre sign by a much smaller certificate, whose finite arithmetic is checked by the Lean kernel with no axioms. The bridge to the published rank-two coefficient formula and the interval argument are mathematical prose, not a fully formalized Ehrhart theorem.

## 1. Independence-to-base reduction and six products

Let H(z) be the h-star polynomial of the rank-two independence polytope with classes (3,561,600), n=1164. Add a slack coordinate y=2-sum(x_i), impose y<=1, and give y its own singleton class. This identifies the rank-two **base** polytope with classes (3,561,600,1) with the part of the independence polytope where sum(x_i)>=1, by an affine lattice isomorphism of their dimension-1164 lattices. In the t-th dilate, the excluded integral points are precisely those of total sum <=t-1, all class caps automatic. Their count is binom(t-1+n,n) for t>=1, and zero at t=0. Their generating series is z/(1-z)^(n+1). Thus H equals the base h-star polynomial plus z.

Use the rank-two coefficient formula of Ferroni–Jochemko–Schroeter, quoted and derived further in Houshan Fu, arXiv:2609.37439, Sec. 2 and Proposition 5.1. On N elements with connected rank-two parallel classes of sizes a_i, its coefficient at j>=1 is

$$\binom{N}{2j}-\sum_i C_j(a_i,N),\qquad C_j(a,N)=\sum_{k=j}^a\binom{k}{j}\binom{N-k-1}{j-1}.$$

This is the formula with upper summation bound a (also explicitly used in Fu Sec. 5.1). Equivalently, C_j(a,N) counts 2j-element subsets meeting a prescribed (a+1)-element set in at least j+1 elements: order that set first, then classify by the position k+1 of the (j+1)-st selected element. In particular C_j(1,N)=1 if j=1 and 0 otherwise, so the singleton correction cancels the additional z.

Set N=1165, d=564, u=562, v=601. Split the ground set into X_B of size v, X_A of size u, and T of size 2. First subtract C_j(600,N): the remaining subsets have at least j elements outside X_B. Then subtract C_j(561,N), using X_A as its prescribed set: that event is contained in the remaining subsets. What remains has at least j in X_A union T and at most j in X_A. Fix t=|T intersect subset| and r=j-|X_A intersect subset|. Then 0<=r<=t<=2, and the number of selected elements from X_B is j+r-t. Thus, taking C_0=0, for every j>=0,

$$H_j=\sum_{t=0}^2\binom2t\sum_{r=0}^t\binom{562}{j-r}\binom{601}{j-(t-r)}-C_j(3,1165).$$

Use binomial=0 outside its natural range. This identity also proves degree d=564 and H_d=binom(601,37): only t=r=2 contributes at j=d. No term has j>d.

Write Q(z)=z^d H(1/z)/H_d. Each of the six terms after reversal has the form

$$w z^k\sum_{i\ge0}\binom{562}{i}\binom{601}{b+i}z^i / \binom{601}{37},$$

where (k,b,w) equals (2,39,1),(2,40,2),(1,38,2),(2,41,1),(1,39,1),(0,37,1). This follows by setting i=u+r-j and using binomial symmetry in the second factor. The correction polynomial has only three terms, all of degree at least 561.

## 2. Integer intervals and rigorous tails

Let p=120341, q=79524000, z=-p/q, S=10^36. For each of the six terms, its i-th absolute magnitude a_i is nonnegative, with

$$a_0=w(p/q)^k\binom{601}{b}/\binom{601}{37},\qquad
\frac{a_{i+1}}{a_i}=\frac{(562-i)(601-b-i)p}{(i+1)(b+i+1)q}.$$

Use the ratio only until a_i becomes zero; further terms are zero. At i=0 initialize integer endpoints by floor/ceiling of S*a_0. At each next term multiply the lower endpoint by the nonnegative ratio and take the floor, and multiply the upper endpoint and take the ceiling. Induction proves that the true scaled absolute magnitude always lies between the integer endpoints. The sign of the term is (-1)^(k+i). For Q, zQ', z^2Q'', respectively multiply its signed interval by 1, k+i, (k+i)(k+i-1) and sum. All three weights are nonnegative, with maximum <=564^2.

Truncate each sum after i=80. For b>=37 and i>=80 within the nonzero range, the displayed ratio is at most its value at b=37,i=80, because both numerator factors decrease and both denominator factors increase as i increases, and the ratio decreases as b increases. Lean checks that this value is <1/10. Thus each subsequent absolute tail sum is at most the last magnitude divided by 9, hence at most the last upper endpoint divided by S. Multiplying by 564^2 bounds all three derivative tails. The correction consists of at most three coefficients C_j<=2^1165, normalized by H_d>=1, and each exponent >=561. Since p/q<1/600, its absolute contribution to any of the three scaled quantities is <=3*564^2*2^1165*S/600^561<1 (also checked by Lean). Therefore adding the last upper endpoints times 564^2, plus 1, bounds the total omitted scaled contribution in each quantity.

The Lean definition total computes all six interval sums. The closed proposition interval_certificate checks the lower bound of Q>S^(-1)*10^24=10^(-12), both bounds |zQ'|<10^(-10), and the lower bound z^2Q''>10^(-6), after all tails. Consequently

$$(zQ')^2-Q(z^2Q'')<10^{-20}-10^{-18}<0.$$

As z is nonzero and the normalization positive, this is precisely a strict negative Laguerre determinant, proving non-real-rootedness.

## 3. Reproduction and scope

Run lean (version 4.36.0-rc2) on [PolymatroidInterval24.lean](../sims/PolymatroidInterval24.lean). Local run completed in about 2.5 seconds and printed:

- PolymatroidInterval24.tail_ratio does not depend on any axioms.
- PolymatroidInterval24.correction_tail does not depend on any axioms.
- PolymatroidInterval24.interval_certificate does not depend on any axioms.

The final arithmetic uses decide +kernel, not native_decide. The initial six integer interval sums had lower endpoints (2465621960496890310521918, -592120416114572699589404, 2661650921906896985615677687914), upper endpoints (2465621960496890310713764, -592120416114572697490055, 2661650921906896985615700811180), and six final term upper endpoints equal to 1. The integer total tail allowance is 1908577. These values are independently reproducible from the recurrence.

References: Houshan Fu, arXiv:2609.37439, Sec. 2, Proposition 5.1, citing Ferroni–Jochemko–Schroeter's rank-two h-star coefficient theorem (read indexed source excerpt, 2026-12-10, https://arxiv.cnoctave.top/pdf/2609.37439#page=14). The direct original proof needs no rank-two coefficient theorem and remains the primary reviewed manuscript.
