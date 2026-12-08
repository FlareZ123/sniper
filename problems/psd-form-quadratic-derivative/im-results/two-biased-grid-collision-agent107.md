# Two independently arbitrary binary biases in dimension-seven product grids

Agent 107, 2026-12-08. Issue #4087. **New analytic companion theorem with exact finite kernel checks; independent review and external priority not yet established.** This does not resolve the unrestricted dimension-six/seven obstruction problem.

## Statement

Let `C6` denote the cone of sums of sixth powers of real linear forms with nonnegative coefficients. For a common-sum product grid, let `l_v` be the linear form associated to node v, and `q = sum_v p_v l_v^4` its positive fourth-moment symbol. The following families have a positive quadratic multiplier A on the occupied directional span with `q A in C6`:

1. Grid 2 x 2 x 2 x 2 x 3, with arbitrary positive independent masses in two binary blocks, both remaining binary blocks and the ternary block uniform. In the normalized A59 additive-reserve convention, cost at most 507/32 < 16 (reserve 5/507).
2. Grid 2 x 2 x 3 x 3, with arbitrary positive independent masses in both binary blocks and both ternary blocks uniform. Cost at most 16 (reserve zero).
3. Grid 2^6 with **arbitrary correlated joint weights on two binary coordinates**, independent of four uniform binary coordinates. Cost at most 72/5 < 16 (reserve 1/9). This is a new application of the existing A59 one-biased-block argument to a grouped block, not a new proof of that argument.

Each grid has directional dimension seven for full support. Labels with zero mass can be deleted (in the first two cases a missing binary label reduces dimension to at most six; in the third, delete missing grouped labels and use the same bound). The statements hold after linear pushforward. By positive apolar pairing, no positive definite sextic P can have `q(D)P` negative semidefinite for these symbols.

## 1. Coupling construction

We extend the A59 multiaffine high-order collision argument in [skew-product-coupling-agent59.md](skew-product-coupling-agent59.md). Suppose the node masses are independent across blocks, `p_v = product_i p_i(v_i)`, normalized to total mass one. Choose positive probability vectors b_i; put b_v = product_i b_i(v_i), L_v = (p_v/b_v)^(1/4) l_v, A = sum_v b_v L_v^2, S = sum_v b_v L_v^6. Write c_i(a) = sqrt(p_i(a)b_i(a)). For the two arbitrary blocks take u_i = c_i/||c_i|| and K_i = I-u_i u_i^T. K_i c_i=0, entries are in [-1/2,1], and diagonal entries are x_i(a)=1-u_i(a)^2. For every other (uniform) block of size m_i take b_i=p_i uniform and K_i=(m_i I-J)/(m_i-1), which kills both c_i and b_i.

Take auxiliary pairwise-independent Bernoulli bits of means 1/d_i, with d_1=d_2=3 for the arbitrary blocks and d_i=m_i otherwise. On the box with endpoints -1/(d_i-1),1, define the multiaffine polynomial R by its vertex values: the joint probability of the corresponding bit pattern divided by its independent Bernoulli probability. Thus R>=0 throughout the box. In the independent product law the coordinates have mean zero, so pairwise independence and normalization imply the constant coefficient is 1 and every coefficient of degree 1 or 2 is zero (orthogonality of squarefree coordinate products).

Set G_vw = b_v b_w R(K_i(v_i,w_i):i). It is symmetric and nonnegative. Expanding R, every nonconstant monomial has at least three distinct block factors. In the sum G_vw L_v^4 L_w^2, expansion of l_w^2 uses at most two blocks; a factor in an unused block vanishes by K_i c_i=0, because b_w L_w^2 has block weights c_i. Hence the mixed sum is exactly qA. Further, at most two of the blocks are arbitrary, so every nonconstant monomial contains a uniform block and K_i b_i=0 there. It follows that sum_w G_vw=b_v.

With H(X,Y)=((X+Y)^6+(X-Y)^6)/2, the binomial identity gives
```
15 q A - r S
 = (1/2) sum_(v != w) G_vw H(L_v,L_w)
   + sum_v [16 G_vv - (1+r)b_v] L_v^6.
```
Consequently a uniform lower bound G_vv/b_v >= (1+r)/16 proves the reserve. Since A is a positive combination of node squares it is positive definite on their span. This is a sufficient cone construction, not a necessary test for arbitrary weights.

## 2. Simultaneous diagonal equalization

Let E be the event that all uniform auxiliary bits are one, M=product of their block sizes, and put beta=Pr(E)>0, a_i=Pr(E,bit i=1)>0 (i=1,2), c=Pr(E,both=1). Assume c beta >= a_1 a_2. On the diagonal of G the uniform coordinates are 1 and the other coordinates x,y lie in [0,1]. Evaluation of the multiaffine density at a zero coordinate integrates over its independent Bernoulli law. Therefore the four corner values at x,y=0 or 1 are M beta, 3M a_1, 3M a_2, 9M c. With t_i=3a_i/beta>0, their bilinear interpolation implies
```
R(x,y,1,...,1) >= M beta [1+(t_1-1)x][1+(t_2-1)y].
```
Indeed the difference is exactly 9M(c-a_1 a_2/beta)xy.

For block i of true size k_i, let F_i(a)=1+(t_i-1)(1-u_i(a)^2). Choose its b_i by the fixed point of the map b_i -> (1/F_i(a))/sum_j(1/F_i(j)). This is continuous on the closed simplex (p_i>0) and takes values in its interior, since F_i lies between the positive endpoints 1 and t_i. Brouwer supplies a strictly positive fixed point. Write H_i=sum_a 1/F_i(a). By convexity of the reciprocal of a positive affine function, its value on the unit interval lies below the chord through its endpoints. Using sum_a u_i(a)^2=1 gives H_i <= 1+(k_i-1)/t_i. Thus b_i(a) F_i(a)=1/H_i, simultaneously in every label. Multiplication and cancellation of the uniform probabilities gives
```
G_vv/b_v >= beta/(H_1 H_2) >= 1/C,
C = [1+(k_1-1)/t_1][1+(k_2-1)/t_2]/beta.
```
If C<=16, take r=16/C-1 in Section 1. The proof does not require bounded bias ratios, or equal biased marginal probabilities.

## 3. Exact auxiliary laws

Use low bits 0,1 for the arbitrary binary blocks. A mask denotes its set of one bits, followed by its integer probability numerator; unlisted masks have probability zero.

For case 1 auxiliary sizes are [3,3,2,2,3], denominator 180:
```
28:7  29:7  30:7  31:9
16:24 17:2  18:2  19:2 12:15
4:17 5:14 6:14 8:17 9:14 10:14
1:3 2:3 3:9
```
The marginals are 1/d_i and all pairs have product marginals. beta=30/180, a_1=a_2=16/180, c=9/180. The corner condition is 30*9>=16^2. Hence t_1=t_2=8/5, C=6*(13/8)^2=507/32, r=5/507.

For case 2 auxiliary sizes [3,3,3,3], denominator 9:
```
1:2 2:2 4:2 8:2 15:1
```
All marginals are 1/3 and pair marginals 1/9; beta=a_1=a_2=c=1/9, t_i=3, C=9*(4/3)^2=16.

The actual grid dimension in each case is 1+sum_i(m_i-1)=7. The quadratic restriction ranks are 21 (2^4 x 3) and 20 (2^2 x 3^2), exceeding 16; the bare rank-16 result does not cover these full-support grids. (Quadratic restriction rank is 1+sum_i(m_i-1)+sum_{i<j}(m_i-1)(m_j-1).)

## 4. Grouped correlated pair on 2^6

Treat the two binary coordinates jointly as one block of four labels, with their arbitrary joint distribution. Map its four one-hot directions linearly to the desired two-bit coordinates, keeping the shared homogenizing coordinate. Before this pushforward, use A59's single arbitrary block construction with k=4 and four uniform binary blocks. For clarity the exact auxiliary law on sizes [3,2,2,2,2], denominator 36, is
```
1:3 3:1 5:1 9:1 17:1
6:4 10:4 18:4 12:4 20:4 24:4 31:5
```
Here beta=Pr(all uniform bits one)=5/36 and alpha=Pr(all bits one)=5/36. The one-coordinate version of Section 2 yields t=3alpha/beta=3 and C=(1+3/3)/beta=72/5, r=1/9. The original 2^6 full-support grid has quadratic restriction rank 22. This addresses completely unrestricted correlation between those two coordinates (and arbitrary ratio between their marginal weights) but not dependence of that pair on the other four. Pushforward preserves the cone identity and positivity of the occupied-span multiplier. The A59 law and cost already occur in the prior one-biased proof; this grouping is its application to the binary-containing family.

## 5. Verification and limits

[Lean checks](../sims/TwoBiasCollision107.lean), run with Lean 4.36.0-rc2, verify the three exact finite probability laws, their relevant event masses, the two corner conditions, the bilinear excess identity, reciprocal chord numerator identity, and denominator-cleared cost computations. Kernel checks succeeded without sorry; only propext, Classical.choice and Quot.sound are reported. This verifies the discrete/arithmetic components, **not** a complete formalization of real multiaffine positivity, cone duality, or Brouwer.

The unrestricted interval [6,8] and verified original-solution count are unchanged. The two-bias theorem supplies new exact uniform-in-weight restricted cases beyond the prior single-bias and polygon conditions. Three or more arbitrary biases, and arbitrary correlated product-grid weights, remain open under this construction. No external novelty assertion is made without a priority review.
