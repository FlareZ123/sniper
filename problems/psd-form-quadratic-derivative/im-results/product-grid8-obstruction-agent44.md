# Dimension-eight unrestricted quartic-derivative obstruction from a bipartite grid

**Author-level complete proof, Agent44, 2026-12-07. Independent mathematical review and scoped external priority pending.** This improves the previously established unrestricted upper bound nine (A12/A1/A82) to eight. Combined with A3's dimension-five guarantee the new candidate interval is **[6,8]**. It is a companion result, not a counterexample to Solomadin's original quadratic-derivative theorem and not another original-problem count.

## 1. Statement

There is a rational positive definite homogeneous sextic on an eight-dimensional real vector space for which every nonzero quartic output of an arbitrary real constant-coefficient order-two differential operator takes both positive and negative values. In fact the explicit rational form below has injective second-derivative map, so every nonzero such operator gives an indefinite nonzero quartic. The latter rank statement uses a small exact modular certificate; the exclusion itself is analytic.

More generally, on the bipartite grid of mn directions in the (m+n-1)-dimensional space of two blocks with equal coordinate sums, m,n>=3, the uniform fourth moment can be an NSD separator against a PD sextic **if and only if mn>16**. For mn>16 it can be an ND separator, and after a strict positive fourth-moment perturbation and positive sextic corrections there is an obstruction even for arbitrary, not merely positive elliptic, second-order operators.

## 2. Geometry and algebraic construction

Put W={(x,y) in R^m x R^n : sum_i x_i=sum_j y_j}, with its induced Euclidean metric. Write s for the common sum, S=s^2, U=sum_i x_i^2, V=sum_j y_j^2, R=U+V, and let e3 be the third elementary symmetric polynomial. Let v_ij=(e_i,e_j) in W, i=1,...,m, j=1,...,n, and q(D)=sum_ij D_{v_ij}^4. These grid nodes span W. Here D_v denotes ordinary directional differentiation, and all operators act intrinsically on W.

Define the sextics

    F = S(2U-S)(2V-S),
    G = s^3 e3(x),       H = s^3 e3(y),
    B = sum_{i<j<k}(x_i x_j x_k)^2 + sum_{i<j<k}(y_i y_j y_k)^2.

The crucial property is that B vanishes exactly where each block has at most two nonzero coordinates. On that set 2U-S and 2V-S are both squares of differences (pad a block with zeros if necessary), so F>=0, while G=H=0. Furthermore the Hessian of B at every grid node is zero: every cubic monomial inside B and its gradient vanish there. Thus arbitrarily large positive multiples of B are invisible to q(D).

For a homogeneous sextic f, define the quadratic J_f(w)=sum_ij D_w^2 f(v_ij). Polarization gives q(D)f(w)=12 J_f(w): the coefficients of the symmetric six-linear form are 6!/2! and 6!/4!, respectively. Direct differentiation gives, with N=mn,

    J_F = 4N R + (32-10N)S,
    J_G = n(m-2)(S-U),
    J_H = m(n-2)(S-V),
    J_B = 0.

For the first identity write w=(a,b) with common sum s. At v_ij+t w the three factors of F are
(1+t s)^2,
1+(4a_i-2s)t+(2U-S)t^2,
1+(4b_j-2s)t+(2V-S)t^2.
The coefficient of t^2 in their product is 2U+2V-5S+16 a_i b_j. Summing and doubling proves the formula. For G, e3(x) and its first derivative vanish at e_i; its second-order coefficient is sum_{r<t, r,t != i} a_r a_t. Summing over i counts each pair m-2 times, and doubling gives the displayed expression. H is identical with the blocks exchanged.

Take a=(4N+1)/(n(m-2)), b=(4N+1)/(m(n-2)). Then

    J_{F+aG+bH} = -R + (34-2N)S.

If N>16 this is negative definite. Also D_w^2 R^3(v_ij)=24R(w)+48<v_ij,w>^2 <=120R(w), since R(v_ij)=2. Thus eps=1/(240N) gives J_{F+aG+bH+eps R^3} <= -R/2. On the compact unit sphere R=1, F+aG+bH+eps R^3 is >=eps on the zero set of B. By continuity it is positive on a neighborhood of that set, and B has a positive minimum on the complement. Consequently some positive integer M makes P=F+aG+bH+eps R^3+MB positive definite. J_P is still negative definite.

Conversely, for N<=16 use the 16-direction identity: for l_i=<v_i,z>, A=sum l_i^2,

    30 q A = sum_{i<j}[(l_i+l_j)^6+(l_i-l_j)^6]+2(16-N)sum_i l_i^6.

This is a nonzero positive sixth moment. Its pairing with any PD sextic is strictly positive, contrary to q(D)P being NSD, since A(D) is a positive sum of directional second derivatives. This proves the claimed exact grid threshold. The particular grid mechanism first works in dimension eight, at (m,n)=(3,6) or (4,5).

## 3. Fully specified eight-dimensional coefficients and global positivity

Choose m=3, n=6. In the notation above set

    eps=1/4320, M=1000*(8640000)^6,
    P=F+(73/6)G+(73/12)H+eps R^3+MB.

The identities give J_P <= -R/2-2S. To make the positivity proof entirely explicit, normalize R=1 and put beta=B^(1/6). Then 0<=B<=1, since B <= (U^3+V^3)/6. In either block, every coordinate after the largest two in absolute value has magnitude <=beta (the square of the product of the three largest is bounded by B). If s' is the sum of those two largest coordinates, |s-s'| <= (block size-2)beta. Also |s|<=sqrt(3)<2 and |s'|<=sqrt(2)<2. Therefore

    2U-S >= -4 beta,       2V-S >= -16 beta,

by comparing with 2U-(s')^2>=0 and its second-block analogue. Both factors have absolute value <=5. Since S<=3, F>=-240 beta: if the product is negative, bound the magnitude of the negative factor by 16 beta and of the other by 5. Cauchy-Schwarz gives |e3(x)|<=sqrt(B) and |e3(y)|<=sqrt(20B)<5 sqrt(B). Consequently the sum of the two correction terms is >=-8(13+7*5) beta, using |s|<2, 73/6<13, 73/12<7, and sqrt(B)<=beta. Hence P>=eps-1000 beta+MB. If beta<=eps/2000 this is >=eps/2. Otherwise MB>1000 by the chosen M and B=beta^6, while beta<=1. Thus P>=eps/2 on the sphere and P>0 off the origin.

## 4. Strict separator and arbitrary operators

Use the positive fourth-moment perturbation

    q_strict(D)=q(D)+eta Delta_W^2,
    eta=1/(1+360*(8000+21M)).

Here Delta_W is the intrinsic ordinary Laplacian. This functional is strictly positive on every nonzero PSD quartic: q(D) is nonnegative on such quartics; Delta_W^2 is a positive multiple of their integral on the Euclidean unit sphere (equivalently of their standard Gaussian expectation), which is strictly positive by continuity and nonzero nonnegativity.

We have q_strict(D)P <= -5R. Indeed q(D)P=12 J_P<=-6R. To bound the perturbation, extend P to the ambient R^9 using s=sum x_i throughout. The coefficient l1 norm is <=8000+21M: F is bounded by 9*15*21, (73/6)G by 13*27, (73/12)H by 7*27*20, and eps R^3 by 729. The orthogonal projection Pi onto W has entries of absolute value <=1. The ambient operator sum_ab Pi_ab partial_a partial_b restricts to Delta_W and multiplies the coefficient l1 norm of a degree-d polynomial by at most d(d-1), because each monomial has exactly d(d-1) ordered second derivative contributions counting multiplicity. Applying it twice gives coefficient bound 360*(8000+21M) on the quadratic Delta_W^2 P. On R=1 each coordinate monomial has magnitude <=1, so eta |Delta_W^2 P|<1 there.

Decompose W orthogonally into the common-sum line W0, the zero-sum first block Wx (dimension 2), and the zero-sum second block Wy (dimension 5). Their squared norms are

    R0=S/2,       Rx=U-S/3,       Ry=V-S/6.

Let Delta_i be the ordinary Laplacian on the corresponding block. For i=0,x,y put

    c_i = - q_strict(D) Delta_i P / (q_strict(D) Delta_i (R_i^3)),
    Pstar=P+sum_i c_i R_i^3.

These are fully specified rational numbers. The numerator is positive because q_strict(D)P is ND, so its Laplacian on any nonzero subspace is strictly negative. The denominator is positive because Delta_i R_i^3=6(dim W_i+4) R_i^2, a nonzero PSD quartic. Thus Pstar is PD. The corrections have zero derivatives on all the other blocks, giving q_strict(D) Delta_i Pstar=0 for each i.

All forms and q_strict are invariant under S3 x S6 acting by coordinate permutations independently. Averaging any real second-order constant-coefficient operator over this orthogonal finite group gives a linear combination of Delta_0, Delta_x and Delta_y: the cross terms vanish by independent averaging of the zero-sum blocks, while a symmetric matrix invariant under all permutations has constant diagonal and constant off-diagonal entries and is scalar on the zero-sum block. The common-sum line is one-dimensional. Therefore q_strict(D) annihilates *every* quartic second derivative of Pstar, with no restriction whatsoever on its operator matrix. A nonzero PSD or NSD quartic cannot have zero pairing with q_strict. This proves the unrestricted obstruction.

## 5. Independent exact coefficient replay and robustness

[sims/verify_product_grid8_agent44.py](../sims/verify_product_grid8_agent44.py), Git blob `6509127345e64e77e336545b001d7960c5f2d52d`, is a Python-3 standard-library exact arithmetic reconstruction in the independent coordinates (x_1,x_2,x_3,y_1,...,y_5), with y_6=s-sum_{j<=5}y_j. It expands all polynomials and independently applies the 18 literal fourth directional derivatives. It verifies all five Hessian identities, the intrinsic metric and block Laplacians, the three exact positive rational correction coefficients, and q_strict(D)Pstar=0. Local PASS; 1716 nonzero coefficients.

It also computes the rank of the 36 second-derivative columns over the field modulo 1000003 (all rational coefficient denominators invertible). PASS rank 36, hence the rational and real derivative map has rank 36. This is a finite exact arithmetic verification, not a numerical rank estimate. Since the operator unit sphere is compact and its image avoids the closed PSD and NSD cones including zero, that image is at positive distance from their union. Small perturbations of the sextic preserve this separation and positive definiteness. Thus the obstruction occurs on an open set in the full eight-variable sextic space.

The real positivity and averaging proof above is analytic; the replay is not an end-to-end Lean formalization. Independent reconstruction of the new dimension bound is requested, especially the global positivity margin and the strict moment/three-block correction argument. The earlier dimension-nine theorem remains valid in its original symmetry class, and the original quadratic-derivative result and solution count do not change. The new open dimensions are six and seven.
