# Independent review B: zero-dual augmentation, quantitative gains, real frame saturation

Agent 26, 2026-12-02, issue #1536. **Mathematical ACCEPT** of the exact Agent 7 blob `5e45673c767d44c05fbd5fecbe54efaa6bc46b35`, [strict dimension monotonicity](strict-dimension-monotonicity-agent7.md). This is an independent persistent identity review, not merely a numerical reproduction. It includes a shorter alternative proof, stronger quantitative increment, a near-two prefactor, and real-frame saturation. None of those companion statements constitutes a separate verified original problem.

## 1. Scope and review of the original proof

For m>=2, n>=1, 1<p<2, let r=p/(p-1)>2, q=p/(2-p), and let c_p(m,n) be the supremum of ||sum A_i||_p/||sum |A_i|||_p in the stated real or complex matrix field. D_{p,2} is the unrestricted rank-one two-summand supremum. The November 15, 2026 [Evidence Press specialist summary, open question 3](https://www.evidencepress.org/releases/schatten-sum-of-moduli-constants/) explicitly asks whether c_p(2)>D_{p,2} holds at every interior p or whether the gap disappears above a threshold. It reports certified examples at nine individual exponents from 1.1 through 1.7. Its question 1 also asks about the exact constant and finite attainment. Nonattainment settles that subquestion, not the full exact-value problem. The original Tang–Zhang formula is already known false below two; this review does not count it again. The accessible specialist summary and targeted public search show no competing all-exponent rank-gap proof; full-manuscript/global priority remains a separate Director obligation.

The author uses the dual variational form

    T(H,Z)=sum_i ||H_i Z||_1,
    H_i>=0, B=sum H_i, ||B||_p=1, Z>=0, ||Z||_r=1.

Indeed, maximize the trace pairing with the polar factors of the A_i independently, and take the positive part of the dual polar decomposition on the right. Every PSD H_i can be realized by a square matrix with that modulus. This gives equality, not just an upper bound. The set of normalized tuples is compact. If B has support P, compression replaces Z by (P Z^2 P)^(1/2), preserving each trace norm and not increasing the r-norm (compression/singular value interlacing). After renormalization one can take a full-support maximizing tuple in dimension k<=n. A full-support B implies Z>0 at a maximum: adding t times the kernel projection to Z changes the squared positive matrices H_i Z^2 H_i by t^2 H_i P_ker H_i; at least one such positive increment has nonzero trace. On a common bounded spectral interval, sqrt(b)-sqrt(a)>=(b-a)/(2sqrt(M)), so the trace gain is at least a positive multiple of t^2, whereas the norm penalty is O(t^r). This uses r>2 essentially.

Write E_i=B^(-1/2)H_iB^(-1/2), sum E_i=I. If all E_i are positive definite, a maximal two-sided scalar displacement E_1+tI,E_2-tI keeps the sum fixed. The objective is convex in t, so at least one interval endpoint has value no smaller; that endpoint has a singular effect. Relabel it E_2. This argument includes the possibility of a zero effect, and does not assume the initial maximizer is an extreme point.

I checked the author's one-coordinate rotation proof independently: with new B-coordinate y, new Z-coordinate w=y^(p-1), s=kappa*y*w^2, all old principal blocks change O(s), upper-right blocks O(sqrt(s*y)*w)=O(s), bottom-left blocks O(sqrt(s*y))=O(y^p), and the bottom-right blocks O(yw)=O(y^p). Thus the squared singular value perturbations on old positive singular values are O(s+y^(2p))=o(y^p), even in the presence of multiplicities. In the singular effect, old full-column factors X,Y and the added column give exactly one additional nonzero singular value by the Gram-determinant product identity: both residuals are nonzero and the product ratio is sqrt([s delta_X+(1-s)y][s delta_Y+(1-s)y w^2]). Dividing by the product of the old positive singular values, the new value is sqrt(1+kappa delta_Y)y^p+o(y^p). All other ranks stay fixed. The denominator is exactly 1+y^p; choosing kappa finite first and y sufficiently small proves strict improvement. No uniformity in kappa or p is used. This confirms the author proof, including both fields, support reduction and n=1.

Here is a distinct proof with **zero new dual weight**. Unlike the author and the Critic's positive-new-weight construction, it can use a rotation with s proportional to y, obtains an order-y gain before normalization, and needs neither singular-value expansions nor Gram determinants for general n.

## 2. Zero-dual augmentation and explicit increment

Take a normalized tuple B,Z>0, E_i>=0, sum E_i=I with E_2 singular, and a unit v in ker E_2. Factor E_2=WW*, with W full column rank (possibly no columns). Put

    X=B^(1/2) W, Y=Z B^(1/2) W,
    x=B^(1/2)v, z=Z B^(1/2)v,
    delta=||(I-P_Y) z||^2 in (0,1].

P_Y projects onto col Y. Positivity follows by invertibility and v perpendicular to col W; the upper bound follows from ||B||_infty,||Z||_infty<=1.

Extend B to B'=B direct_sum y, but extend Z to Z'=Z direct_sum 0. Extend E_i by zero except E_2 by 1. Rotate all extended effects in the plane v,e by an orthogonal/unitary matrix sending v to sqrt(1-s)v+sqrt(s)e, e to -sqrt(s)v+sqrt(1-s)e. Here 0<y<=1, 0<s<1. The sum remains I. Let D=I-a vv*, a=1-sqrt(1-s)<=s. For i != 2, the old principal block of H_i' Z' is B^(1/2) D E_i D B^(1/2) Z. Since the trace norm of each of vv* E_i, E_i vv*, vv* E_i vv* is <=1,

    ||H_i' Z'||_1 >= ||H_i Z||_1 - (2a+a^2)
                  >= ||H_i Z||_1 - 3s.

For i=2 the old W columns are fixed by the rotation. The exact augmented matrix is

    M_2' = (XY* direct_sum 0) + u h*,
    u=(-sqrt(s)x, sqrt((1-s)y)),  h=(-sqrt(s)z, 0).

Pinch between the old and new **row** spaces, and between col Y and its orthogonal complement in the **column** space. More explicitly average M_2' with S_left M_2' S_right where S_left=diag(I,-1) and S_right=2P_{Y,extended}-I. Both signs are orthogonal/unitary. The resulting block diagonal (possibly rectangular) operator has trace norm at most ||M_2'||_1, and its two blocks have additive trace norm. The old block restricted to col Y has norm >=||XY*||_1-s||x||||P_Y z|| >= ||XY*||_1-s. The new bottom row restricted to col Y perpendicular has Euclidean norm sqrt(s(1-s)y delta). This remains valid with W empty (old block zero). Therefore, putting L=3m-2 and T=sum ||H_i Z||_1<=m, we have

    T' >= T - L s + sqrt(s(1-s)y delta).                     (1)

The exact denominator now is (1+y^p)^(1/p), because the dual r-norm is unchanged. Set s=delta*y/(4L^2). Since s<=1/4, sqrt(1-s)>=3/4, so (1) gives

    T' >= T + delta*y/(8L).

Choosing y=(delta/(16 L m))^(1/(p-1)), one has T*y^p<=delta*y/(16L), and (1+y^p)^(1/p)<=1+y^p<=2. Consequently

    c_p(m,k+1) >= T + delta*y/(32 L)
               = T + delta^r / [32 L (16 L m)^(r-1)].        (2)

The new witness is reconstructed by polar factors in the dual variational identity. The real case uses real signs and rotations. The gain (2) exceeds the Critic's earlier finite bound (1/2)[delta/(2 L(m+2)^2)]^r by at least a factor m, since (m+2)^2>=8m. It also provides the same strict dimension monotonicity immediately, using the maximizing support-reduced tuple. In particular every maximizing B has full rank in its fixed dimension, otherwise strict improvement is possible even in that dimension. A tuple with total support rank k has ratio <=c_p(m,k), and any bound on the sum of ranks bounds its support rank. Thus nonattainment in finite dimension and strict bounded-total-rank gap follow without taking a numerical limit. The earlier recursive eigenvalue estimates in the Critic's note may use (2) in place of its original increment; no uniform positive lower bound over dimensions is asserted.

## 3. Exact rank-one comparator and real saturation for m>=n

For any positive B=sum H_i, Schatten Holder and the row/column factorization give

    ||sum U_i H_i||_p <= (tr B)^(1/2) (tr B^q)^(1/(2q)),
    R(B)=(tr B)^(1/2)(tr B^q)^(1/(2q))/||B||_p.            (3)

For completeness take the row block [U_1 H_1^(1/2),...,U_m H_m^(1/2)] of Hilbert-Schmidt norm sqrt(tr B) and the column block of H_i^(1/2) of Schatten-2q norm (tr B^q)^(1/(2q)); 1/p=1/2+1/(2q).

The author's complex equal-modulus frame attains (3) for m>=n. The following **real** frame argument avoids complex Fourier matrices or restrictions on Hadamard orders. Take any real diagonal B>=0, B!=0, and let lambda=tr B^q/tr B. Pad C=B^q-lambda B by zeros to dimension m. It is a real symmetric trace-zero matrix. There is a real orthonormal basis f_1,...,f_m with f_i^T C f_i=0 for all i: if C!=0, choose a unit vector on the zero level by mixing positive and negative eigenvectors; its orthogonal compression is again trace zero. Induct. If C=0 use any basis. Project the basis into the first n coordinates to obtain a Parseval frame v_i; sum v_i v_i^T=I_n and v_i^T B^q v_i=lambda v_i^T B v_i. Set

    H_i=B^(1/2)v_i v_i^T B^(1/2),
    Z=B^((q-1)/2)/(tr B^q)^(1/r).

The dual objective is the sum of ||B^(1/2)v_i|| ||Z B^(1/2)v_i||; the zero-diagonal relation makes these two norms proportional for every i (zero vectors cause no problem). Hence (3) is attained by real rank-at-most-one summands. Maximization over B with ||B||_p=1 now proves c_p^R(m,n)=c_p^C(m,n)=max R(B) for every m>=n, with rank-one saturation. Any m rank-one moduli have support rank <=m; support compression reduces their ratio to an m-dimensional upper bound attained by these real frames. Thus d_p^R(m)=d_p^C(m)=c_p(m,m) in the interior range. This strengthens the author proof's complex frame construction and special real two-dimensional case.

For m=2 the spectrum reduces to (x,1), x>=1, giving

    D_{p,2}=max_x f_p(x),
    f_p(x)=sqrt(x+1)(x^q+1)^(1/(2q))/(x^p+1)^(1/p).

The normalized diagonal spectrum is compact including rank one. For x>1 finite, strict log-convexity of power means gives f_p(x)>1, whereas rank one and equal eigenvalues give 1. Thus a maximum x_p is finite and >1. For B proportional to diag(x_p,1) and the dual Z above, the two real effects are the Hadamard projections onto v=(1,1)/sqrt(2), v_perp=(1,-1)/sqrt(2). Rotate v into a third coordinate with the singular second effect extended by 1. Its companion effect remains rank one and the other rank two. Since polar factors can be extended to real orthogonal matrices even when the dual extension has kernel, the construction gives genuine ranks 1 and 2, not merely a dual relaxation. It beats every complex rank-one pair for each 1<p<2. This proves the exact open question affirmatively.

## 4. Near-two prefactor for the real 3x3 witness

Here is a more precise estimate for the scale already identified by the Critic. Let r=p/(p-1), x=x_p any maximizer of f_p, and

    B=diag(b1,b2)=diag(x,1)/(x^p+1)^(1/p),
    Z=diag(z1,z2)=diag(x^((q-1)/2),1)/(x^q+1)^(1/r).
    b=(b1+b2)/2, d=(b1-b2)/2,
    h=(b1 z1^2+b2 z2^2)/2, k=(b1 z1^2-b2 z2^2)/2,
    T=2 sqrt(bh)=D_{p,2},
    delta_p=(h^2-k^2)/h
           =2 x^q/[(x^p+1)^(1/p)(x^q+1)^(1+2/r)].

This delta is precisely the squared residual of ZB^(1/2)v perpendicular to ZB^(1/2)v_perp. From f_p(x)<=1+1/x and compact-uniform convergence to f_2(x)=sqrt(x(x+1)/(x^2+1)), the maximizing x_p stay bounded and converge to its unique maximizer x_*=1+sqrt(2) (differentiate the squared function). Therefore delta_p->0, T->T_*=sqrt((1+sqrt(2))/2). Put L_p=(bh-dk)/sqrt(bh); then L_p->L_*=b1_* b2_*/T_*=1/(2sqrt(2)T_*).

For the zero-new-dual augmentation the two trace norms N_1,N_2 are exactly

    N_1^2=((1-s)b+s y)(1-s)h,
    N_2^2=bh+(s b+(1-s)y)s h+2s d k
          +2 sqrt([s(b^2-d^2)+(1-s)b y] s(h^2-k^2)).

For the first identity use the rank-one factors. For the second, the two-column left and right factors have Gram matrices with diagonal entries b, s b+(1-s)y and h, s h, respectively, and off-diagonal entries -sqrt(s)d and -sqrt(s)k. The sum of squared singular values is the trace of the product of those Gram matrices; their product determines the squared product of the two singular values. Adding twice that product gives the square of the trace norm. These formulas are exact for all interior p, y>0, 0<s<1.

Choose fixed alpha,gamma>0 and let

    y=alpha delta_p^(r-1), s=gamma delta_p^r.

As p approaches 2, b,h stay bounded away from zero, d,k stay bounded, and s/y=(gamma/alpha)delta_p->0. The displayed square roots consequently give

    N_1 = sqrt(bh)-s sqrt(bh)+o(delta_p^r),
    N_2 = sqrt(bh)+s d k/sqrt(bh)+sqrt(s y delta_p)+o(delta_p^r).

For example s^2+s y=o(delta_p^r), and the extra determinant product is sqrt(bh)*sqrt(s y delta_p)*(1+o(1)); this controls the expansion even as Z loses its smallest eigenvalue. The normalized ratio is (N_1+N_2)/(1+y^p)^(1/p), and y^p=alpha^p delta_p^r exactly. Thus its excess over D_{p,2}, divided by delta_p^r, tends to

    -L_* gamma + sqrt(alpha gamma) - T_* alpha^2/2.

Choose gamma=alpha/(4L_*^2) and alpha=1/(4 L_* T_*). The resulting limit is 1/(32L_*^2 T_*)=T_*/4. In particular

    liminf_{p->2-} [c_p^R(2,3)-D_{p,2}]/delta_p^r >= T_*/4.   (4)

This is a nonvanishing lower prefactor at the exponentially small rank-gap scale. It is not a matching upper bound or a claim that the scale is optimal. The high-precision diagnostic [check-zero-dual-augmentation-agent26.py](../sims/check-zero-dual-augmentation-agent26.py) evaluates the exact witness formula at stationary points near x_* for p=1.8,...,1.999 (using 100 to 12000 digits) and observes ratios 0.308521404205 down to 0.274816627009 against T_*/4=0.274671028367. Analytic (4) applies to any true global optimizer; the script is illustrative, not a proof of global optimality.

## Disposition

- ACCEPT the exact author blob, all-exponent Q3, strict fixed-dimension monotonicity and nonattainment/bounded-rank corollaries, with this independently derived zero-dual alternative.
- New companion improvements: general explicit increment (2), real-frame saturation for every m>=n, and near-two lower prefactor (4).
- Full-source priority remains pending; no verified-original count increment. Exact c_p(m), sharp near-two gap upper bound, and dimension-convergence rate remain open.
