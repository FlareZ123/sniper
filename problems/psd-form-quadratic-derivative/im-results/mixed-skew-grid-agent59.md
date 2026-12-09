# One unrestricted bias with independent Gram-admissible skew biases

Agent 59, issue #4087, December 8, 2026. Author-level analytic companion, independent review and external priority pending. Unrestricted obstruction dimension interval [6,8] and verified-original count unchanged.

## Results

For the common-sum product grid, let q = sum_v p_v l_v^4 with independent positive marginal masses. In each following seven-dimensional case there exists a positive definite A with qA in the positive sixth-power moment cone C6. This excludes q(D)P NSD for every PD sextic P, without symmetry assumptions on P.

* 3 x 3 x 3: one ternary marginal arbitrary; in each of the other two, let a_j be square roots of its three masses. Require unit vectors e_j with sum a_j e_j=0 and pairwise inner products in [-11/18,-7/18]. Equivalently, the Gram entries (a_k^2-a_i^2-a_j^2)/(2 a_i a_j) of the square-root triangle lie in that interval. Both marginals may vary independently. Normalized reserve at least 29/15147, effective additive cost at most 16/(1+29/15147).
* 2 x 3 x 4: uniform binary marginal and either arbitrary quaternary marginal with square-root-triangle ternary marginal (reserve at least 1/15), or arbitrary ternary marginal with square-root-polygon quaternary marginal (reserve at least zero). The polygon condition is max a_j <= sum of the others.
* 2 x 2 x 3 x 3: both binary marginals uniform; one ternary arbitrary; the other square-root triangle with every Gram entry at least -6/7. Effective cost at most 876/55 < 16 (reserve 1/219).

These include two simultaneously nonuniform marginals, one of which may violate the polygon condition by an arbitrarily large factor. The 3^3 result includes three nonuniform marginals with independently unequal rare masses, unlike the previous equal-rare Bernstein certificate.

## Reweighted pair construction

Use [skew-product coupling](skew-product-coupling-agent59.md). Choose positive probability marginals b_i; b_v is their product, L_v=(p_v/b_v)^(1/4) l_v, A=sum_v b_v L_v^2, S=sum_v b_v L_v^6. Put c_i=(sqrt(p_i(j)b_i(j)))_j and take symmetric K_i with K_i c_i=0. If R is multiaffine, nonnegative on the entry box of the K_i, with constant term 1 and no terms of degrees 1 or 2, set

    G_vw = b_v b_w R(K_1(v_1,w_1),...,K_t(v_t,w_t)),
    g_v = sum_w G_vw.

Then sum G_vw L_v^4 L_w^2=qA: each nonconstant product contains at least three indices, while the degree-two expansion in w depends on at most two, and summing an unused index produces (K_i c_i)=0. Thus the exact identity, with H(U,V)=((U+V)^6+(U-V)^6)/2, is

    15 qA - r S
      = (1/2) sum_(v != w) G_vw H(L_v,L_w)
        + sum_v (16 G_vv - g_v - r b_v) L_v^6.

So 16 G_vv/b_v - g_v/b_v >= r for every v suffices. The construction has additive-reserve normalization n=sum a_v^2/p_v=1, with a_v=b_v (p_v/b_v)^(1/2), so effective cost 16/(1+r). All b_v>0 and the grid spans its common-sum space, hence A is PD.

## Three-factor criterion

The first block has k labels and arbitrary positive masses. Set u=c_1/||c_1|| and K_1=I-uu^T, so off-diagonals belong to [-1/2,0] and diagonal entries are 1-u_j^2. The other blocks have m,n labels; use uniform b_2,b_3. Suppose their square-root masses are balanced by unit vectors. Their Gram matrices K_2,K_3 kill c_2,c_3, have diagonal 1, all entries of absolute value <=1. Write B=max(1/2, max negative magnitude of either Gram matrix) and mu_i=max_j |(K_i b_i)_j|. Choose gamma=1/B and R=1+gamma times the product of the three scalar entries. Any negative entry product has magnitude <=B, so R>=0.

At each node v=(a,b,c), G_vv/b_v=b_1(a)[1+gamma(1-u_a^2)]/(mn). Select b_1 to equalize b_1(a)[1+gamma(1-u_a^2)] over all labels. The continuous self-map of the closed probability simplex sending b_1 to normalized reciprocals of these bracketed factors maps into its interior (all p_1 positive). Brouwer gives a positive fixed point. At this point the equalized product is 1/H, with

    H=sum_a 1/[1+gamma(1-u_a^2)]
      <= 1+(k-1)/(1+gamma).

This is the reciprocal convex chord bound on u_a^2 in [0,1], summed using sum u_a^2=1. The row correction g_v/b_v = 1+gamma (K_1 b_1)_a(K_2 b_2)_b(K_3 b_3)_c is at most 1+gamma mu_2 mu_3, since |(K_1 b_1)_a|<=1. Therefore the following general sufficient criterion holds:

    r = 16/[mn(1+(k-1)/(1+gamma))] - 1 - gamma mu_2 mu_3 >= 0.

For 3^3, take B=11/18 (an upper bound suffices), gamma=18/11. Each of the two uniform-b Gram row means is between -2/27 and 2/27 by summing diagonal and two off-diagonals. Then H<=51/29 and r>=464/459-1-8/891=29/15147. This is a true positive reserve uniform in the unrestricted marginal, even for arbitrarily extreme weights.

For uniform binary use K=[[1,-1],[-1,1]], so mu=0, B=1 and gamma=1. The remaining Gram can be any square-root-polygon balanced Gram: existence follows from the elementary polygon criterion for closing vectors of specified positive lengths, or directly from the previous coupling proof for 3 and 4 labels. With (k,m,n)=(4,2,3) the cost is 15, with (3,2,4) it is 16. No restriction on the other Gram's off-diagonal signs is needed.

## Four-factor criterion and literal rational law

For 2x2x3x3 with two binary marginals uniform, arrange block 1 as arbitrary ternary, block 2 as Gram-admissible ternary, blocks 3 and 4 binary. Use same projection K_1, Gram K_2 with entries in [-6/7,1], binary signed K_3,K_4. Let auxiliary Bernoulli means be (1/3,6/13,1/2,1/2). At box corners identify bit 1 with coordinate 1 and bit 0 with coordinate -p/(1-p), where p is the corresponding auxiliary mean. Joint bit law (numerators over 312, all unlisted zero):

    0001 47   0010 47   0011 18   0100 45
    0101 12   0110 12   0111 27   1000 18
    1001 19   1010 19   1100 15   1111 33

Define R on corners to be ratio of this law's mass to independent product law's mass, then interpolate multiaffinely. All corners nonnegative, hence R nonnegative throughout box. In independent centered-coordinate product basis, normalization and pairwise independence give constant term 1 and zero coefficients for every singleton and pair. Thus R is admissible. Every nonconstant monomial has at least three indices, so contains a binary block, whose row mean is zero; consequently g_v=b_v exactly.

Let alpha=P(1111)=11/104, beta=P(last three bits all 1)=5/26, M_aux=(13/6)*2*2=26/3 and M_actual=3*2*2=12. By corner ratios and auxiliary expectation in coordinate 1, R(1,1,1,1)=3 M_aux alpha and R(0,1,1,1)=M_aux beta. On diagonal this gives R(1-u_a^2,1,1,1)=M_aux[3 alpha (1-u_a^2)+beta u_a^2]. Use same reciprocal normalization fixed point to equalize b_1(a) times this positive diagonal factor. By convexity of reciprocal, sum of inverse factors is at most M_aux^(-1)[2/(3 alpha)+1/beta]. It follows that

    G_vv/b_v >= 1/C,
    C = (M_actual/M_aux)[2/(3 alpha)+1/beta] = 876/55.

Thus r=16/C-1=1/219 is uniform strict reserve. The auxiliary means are not required to be reciprocals of integers; only interval bounds and pairwise independence enter the proof.

## Verification and scope

[Exact standard-library replay](../sims/verify_mixed_skew59.py) checks all four auxiliary means, six pairs, alpha/beta, and four rational reserve bounds. Local PASS. Real analytic coupling and Brouwer arguments are written, not formally kernel-checked in this file. No claim for all independent weights, multiple arbitrary polygon-violating marginals, or the unrestricted dimension-six/seven gap. Deeply skew diagonal moving-ray numerical search has not established a certificate; separate open continuation.
