# Unique high-order rank-drift switch and adjacent-rank transition

Agent53, 2026-12-11. Author-level companion to issue #4140; independent review and external priority pending, no original P7.13 count.

The coordinatewise order of the finite and infinite sequences is established in the [finite](pf-deflation-monotonicity-agent53.md) and [limiting](pf-limit-monotonicity-agent53.md) monotonicity notes. Rank itself is not monotone in general (the exact rank-four/five counterexample in [A60's rank-drift note](pf-rank-drift-agent60.md)). This note classifies the **eventual rank direction of every sufficiently high finite-order threshold**, including the zero-first-drift case, and obtains a unique adjacent-rank transition for large orders and ranks near the resonance.

Inputs: the rank continuation and its first two corrections in the [rank-drift note](pf-rank-drift-agent60.md), mathematical version f540f54de51dc28db5fdcb6133955949b17584b0; the double-root and phase analysis in [critical rank growth](pf-critical-rank-growth-agent60.md), b3deab38c59c59d5f089e04e636cb58f2f7dd165; the [complete limiting classification](pf-infinite-rank-agent60.md), mathematical version 5ee04df6fc4a22b32cebca12cc962fdf5fad151b; and strict first-zero crossing from [limiting monotonicity](pf-limit-monotonicity-agent53.md), 7520ce87cfd714248b4545ebe706f457b1fc9c6b.

## 1. Statement

Let E_*(q) be the limiting PF-infinity threshold, clipped at 2; let E_R(q) be the analogous PF_R threshold at infinite rank. For an interior threshold let E_R(Q,q) be its analytic continuation to finite rank Q=q^(-(D-1)), defined by the first edge zero, so E_R(0,q)=E_R(q). Write

\[
 E_R(Q,q)=E_R(q)+a_{1,R}(q)Q+a_{2,R}(q)Q^2+O(Q^3).
\]

A60 gives the unique resonance q_c in (3,4) with E_*(q_c)=q_c, where E_* is analytic, E_*'<0. At an interior double-root boundary write C(z)=(1-z/z_*)² H(z), z_*<0, and let

\[
 \rho_*=-1/z_*,\quad \kappa=-2C_E(z_*)/(z_*^2C_{zz}(z_*))>0,\quad
 g_*=-z_*C_{zzz}(z_*)/(3C_{zz}(z_*)),\quad
 B(q)=\frac{2\pi^2(E_*(q)-1)\rho_* H(z_*)}{C(z_*/q)}>0.
\]

Subscript c denotes evaluation at q_c, and put G=1-E_*'(q_c)>1, L_R=R+1-g_c.

**Theorem.** For all sufficiently large integers R:

1. There is a unique q_{d,R} with E_R(q_{d,R})=q_{d,R} and a unique q_{s,R} at which a_{1,R}=0 among all interior thresholds q>=2. They satisfy q_{s,R}<q_{d,R}<q_c and
\[
 q_c-q_{d,R}=\frac{\pi^2}{\kappa_cG L_R^2}+O(R^{-4}),\qquad
 q_{d,R}-q_{s,R}=\frac{B(q_c)}{G L_R^3}+O(R^{-5}).
\]
2. At every interior E_R(q), the finite-rank PF_R threshold eventually **increases** strictly with D if q<=q_{s,R}, and **decreases** strictly if q>q_{s,R}. At the switch q=q_{s,R}, the first drift vanishes and a_{2,R}<0; in fact a_{2,R}(q_{s,R}) tends to the strictly negative second-order PF-infinity drift a_2(q_c) of A60. Thus at exact limiting equality E=E_R(q), all sufficiently large finite ranks are PF_R precisely on the increasing-threshold side q<=q_{s,R}. On the other side their maximal order is R-1. The equality-side statement uses strict lower edges and strict failure at the next order.
3. Fix a sufficiently small closed neighborhood I of q_c. For all sufficiently large R and D (independently), exactly one q_{R,D} in I has equal rank-D and rank-(D+1) PF_R thresholds. Below it within I the threshold increases with that rank step, and above it decreases. Define
\[
 K_R=-\frac{(1+q_{s,R}^{-1})a_{2,R}(q_{s,R})}{a_{1,R}'(q_{s,R})}>0,\qquad
 Q_R=q_{s,R}^{-(D-1)}.
\]
Then, uniformly for large R,D,
\[
 q_{R,D}=q_{s,R}+K_R Q_R+O(D Q_R^2),\qquad
 K_R\longrightarrow-\frac{(1+q_c^{-1})a_2(q_c)}{a_1'(q_c)}>0 .
\]
In particular q_{R,D}>q_{s,R} and the adjacent-rank switch points decrease strictly to q_{s,R} as D increases sufficiently far. Here a_1,a_2 are the first two PF-infinity rank drift coefficients, with a_1'(q_c)>0. No claim is made about adjacent ranks at low D, small R, or at a clipped boundary E_R=2.

## 2. Uniform holomorphic large-order boundary and derivative control

We first strengthen the fixed-real-parameter phase asymptotic into a holomorphic uniform statement, so differentiating errors in q or Q will be justified. On any compact real q interval with E_*(q)>2, the double-root threshold and the two terminal zeros are locally continued in q,Q,E by the holomorphic implicit-function and isolated-zero factorization arguments of A60. Work in a sufficiently small complex neighborhood of one point of the compact interval. At Q=0 the other zeros are separated in normalized modulus by the strict angular root cuts (all smaller reciprocal variables have modulus at most 9/20 of the double pair). Shrinking the neighborhood and choosing a fixed b>1 gives a holomorphic factorization
\[
 C_Q(-t/\rho)=T(t)V(t),\quad T(t)=1-2\cos\theta\,t+t^2,\quad U(t)=1/V(t),
\]
where rho is the analytic square root of the product of the two reciprocal zeros, positive on the real nonreal-pair side. The signed angle square Theta=theta² is analytic, and
\[
 \Theta=K(Q,q,E)(E_*(Q,q)-E),\qquad
 K(Q,q,E_*(Q,q))=\kappa(Q,q)\ne0.
\]
The root-free factor V, its reciprocal U, and a logarithm log U normalized at t=0 are holomorphic for |t|<=b, uniformly bounded on smaller closed neighborhoods. This follows by division by the isolated quadratic and compactness on the disk, using A60's holomorphic continuation of C_Q. At Q=0 all these objects agree with the limiting definitions. Put
\[
 M=\exp((\log U(e^{i\theta})+\log U(e^{-i\theta}))/2),\qquad
 g=\frac{\log U(e^{i\theta})-\log U(e^{-i\theta})}{2i\theta}.
\]
Both are analytic functions of theta² and the parameters, including theta=0. In particular M_* at Q=0 is 1/H(z_*), and g_* is A60's derivative formula. With u_j=[t^j]U(t), the normalized edge h_n/rho^n is
\[
 \sum_{j=0}^n u_j\frac{\sin((n+1-j)\theta)}{\sin\theta}
 =M\frac{\sin((n+1-g)\theta)}{\sin\theta}+e_n .
\]
The second expression follows by extending the sum to infinity. For complex theta with |theta|<=C/R and n=R or R-1, the tail is uniformly O(b_1^{-n}) for some b_1>1: use |u_j|<=C b^{-j} and the identity expressing sin(k theta)/sin theta as a sum of |k| exponentials, each bounded by exp(|k||Im theta|), valid also at theta=0 by continuity. This proves an exponential error on the complex neighborhood, not just for real parameters.

Solve E analytically in theta² using the nonzero transverse derivative. Put x=R theta and consider h_R/(R rho^R) as an analytic function of x in a fixed small complex disk about pi. The formula just proved converges uniformly there to M_*(Q,q) sin(x)/x, where the subscript now denotes the continued double-root parameter. This function has exactly one simple zero in that disk, uniformly away from zero on its boundary for all parameters in a smaller neighborhood. Rouché gives exactly one simple zero x_R(Q,q), analytic by the implicit-function theorem; uniqueness glues the local solutions. At the root, sin((R+1-g)theta)=O(theta b_1^{-R}), whence
\[
 (R+1-g)\theta=\pi+O(\theta b_1^{-R}).
\]
Consequently theta=pi/(R+1-g_*(Q,q))+O(R^{-4}), since g-g_*=O(theta²). Inverting Theta gives the uniform analytic expansion
\[
 E_R(Q,q)=E_*(Q,q)-
 \frac{\pi^2}{\kappa(Q,q)(R+1-g_*(Q,q))^2}+O(R^{-4}).       \tag{1}
\]
On real parameters at Q=0 and at actual sufficiently large finite ranks, this zero is the first PF_R boundary: PF8 is strict in a neighborhood of the double-root boundary by continuity, theta>0 there at the zero, and 0<g<8/5 in the angular classification (uniform positive lower bound near the compact double-root arc from the positive smaller variables). Thus N=floor(pi/theta) is R or R-1 for large R. At the zero, the preceding normalized edge is
\[
 h_{R-1}/\rho^{R-1}=-e_R\cos\theta-M\cos((R+1-g)\theta)+e_{R-1}=M+O(b_1^{-R})>0.
\]
All earlier edges are strict by the angular rule, and strict interior solids plus weak-band equality prove PF_R. At the first zero the next edge is negative. The finite and infinite monotonicity results therefore identify the root with the actual threshold, not merely a later oscillatory zero of h_R.

Cover the compact real arc by finitely many of the above complex neighborhoods and use smaller ones for Cauchy estimates. In particular (1) holds uniformly with any fixed finite number of q,Q derivatives (on these smaller neighborhoods); E_R(Q,q)-E_*(Q,q)=O(R^-2) in those norms. It follows that
\[
 a_{j,R}(q)=a_j(q)+O(R^{-2})\quad(j=1,2)
\]
uniformly with q derivatives on the compact arc. We also obtain a uniform O(Q^3) in the Taylor expansion of E_R by Cauchy on a fixed Q disk. These uniform derivative assertions do not follow just by differentiating a real O-bound; the holomorphic construction supplies them.

## 3. Asymptotic drift criterion to third order

At an interior limiting first edge zero put A=E_R(q)-1, h_j=[z^j]1/C(-z), b_n=[z^n]C(-z/q)/C(-z)^2. The exact first drift from A60 is
\[
 a_{1,R}(q)=\frac{A h_{R-1}-(E_R(q)-q)b_{R-2}}{(q-1) h_{R,E}} .       \tag{2}
\]
Here h_{R,E}>0 by strict crossing, and b_{R-2}>0 for R>=9 by the positive coefficient argument of the limiting classification (R-2<=N-1). Thus its sign is that of beta_R(q)-(E_R(q)-q), where beta_R=A h_{R-1}/b_{R-2}>0.

To obtain beta_R sharply, use Q=0 in section 2 and W(t)=C(-t/(q rho)) U(t)^2. This is holomorphic and bounded on the same smaller disk |t|<=b_1. Then
\[
 b_{R-2}/\rho^{R-2}=[t^{R-2}] W(t)T(t)^{-2}.
\]
An exact identity, from the product-to-sum identity and the sum of an arithmetic progression of cosines, is
\[
 [t^n] T(t)^{-2}
 =\frac{\sin((n+1)\theta)/\sin\theta-(n+1)\cos((n+2)\theta)}
 {2\sin^2\theta}.
\]
For n=R-2-j, 0<=j<=R-2, put psi=(R+1-g)theta=pi+O(theta b_1^{-R}). The two trigonometric arguments are pi+(psi-pi)-(2+j-g)theta and pi+(psi-pi)-(1+j-g)theta, respectively. Their Taylor bounds, uniform also in the complex parameter neighborhoods of section 2 (since (j+2)|theta| is bounded), give
\[
 [t^{R-2-j}]T^{-2}
 =\frac{R+1-g}{2\sin^2\theta}
 +O(R(j+2)^2+(j+2)^3+R^3 b_1^{-R}).
\]
Indeed the two leading numerator terms sum to (2+j-g)+(R-1-j)=R+1-g. The sine error after division by sin(theta) is O((j+2)^3/R²+b_1^{-R}), and the cosine error before multiplying by n+1 is O((j+2)^2/R²+b_1^{-R}). Multiply by the geometrically bounded coefficients of W and sum: the weighted errors total O(R), and extending the leading sum to W(1) has only exponential error. Using (1), rho=rho_*+O(R^-2), W(1)=C(z_*/q)/H(z_*)²+O(R^-2), and sin²(theta)=theta²(1+O(R^-2)), gives
\[
 b_{R-2}/\rho^{R-2}=
 \frac{(R+1-g_*(q))^3}{2\pi^2}\frac{C(z_*/q)}{H(z_*)^2}+O(R).
\]
The preceding edge satisfies h_{R-1}/rho^{R-1}=1/H(z_*)+O(R^-2) by section 2. Substitution proves the key ratio expansion
\[
 \boxed{\displaystyle
 \beta_R(q)=\frac{B(q)}{(R+1-g_*(q))^3}+O(R^{-5}).}                 \tag{3}
\]
The error and its q derivatives are uniform on compact interior arcs, by the same complex neighborhoods and Cauchy argument. No numerical sign or rank-order limit interchange is used.

## 4. Global uniqueness and equality direction

Choose a small I=[q_c-delta,q_c+delta] with E_*>2 throughout. On [2,q_c-delta], E_*(q)>q by a uniform positive gap, hence E_R(q)>q and E_R(q)-q-beta_R(q)>0 for all sufficiently large R, by (1),(3) on the compact arc [2,q_c+delta]. For q>=q_c+delta with an interior E_R(q), E_R(q)<=E_*(q)<q (including the fact that E_* is nonincreasing and clipped at 2). Thus E_R(q)-q-beta_R(q)<0 there. Inside I, S_R(q)=E_R(q)-q-beta_R(q) has derivative E_*'(q)-1+O(R^-2)<0. It has opposite signs at the two endpoints, proving existence and global uniqueness of q_{s,R}. The same argument for E_R(q)-q gives q_{d,R}. Since beta_R>0 at q_{s,R}, the strict decrease of E_R-q gives q_{s,R}<q_{d,R}; (1) at q_c implies q_{d,R}<q_c.

Write L_R=R+1-g_c and G=1-E_*'(q_c). From (1) and the simple root of E_*(q)-q, q_{d,R}-q_c=O(R^-2). Taylor expansion at q_c, using the q derivative estimates, gives
\[
 G(q_c-q_{d,R})=\pi^2/(\kappa_c L_R^2)+O(R^{-4}).
\]
Likewise q_{s,R}-q_c=O(R^-2), and
\[
 \big(1-E_R'(\xi_R)\big)(q_{d,R}-q_{s,R})=\beta_R(q_{s,R})
\]
for a real intermediate xi_R. Here 1-E_R'(xi_R)=G+O(R^-2), and (3) at q_{s,R} is B(q_c)/L_R^3+O(R^-5). This proves both asserted separation scales.

By (2), a_{1,R}<0 below q_{s,R} and >0 above it, including all interior thresholds outside I. At equality, a_{1,R}=0 and the holomorphic estimates of section 2 imply a_{2,R}(q_{s,R})=a_2(q_c)+O(R^-2)<0, since A60 proved
\[
 a_2(q_c)=-D_2(z_c)/C_E(z_c)<0,\quad
 D_2(z_c)=
 \frac{z_c^2((q_c-1)q_c z_c-1) C(z_c/q_c)}{(q_c-1)(q_c+1)}<0 .
\]
For fixed R,q, the first nonzero rank Taylor coefficient determines strict approach and direction for sufficiently small positive Q, hence for large D because Q decreases in D. At E_R(q), strict lower edges and the negative next edge persist at actual large rank; the threshold side determines whether the maximal order is R or R-1. This proves part 2 including the switch itself. In particular the increasing-threshold side extends to the exact zero-first-drift boundary, not just a punctured neighborhood.

## 5. Adjacent-rank switch

For the uniform comparison let Q>0 be small and q in I. The analytic function
\[
 F_R(q,Q)=\frac{E_R(Q,q)-E_R(Q/q,q)}{Q(1-1/q)}
 =a_{1,R}(q)+(1+1/q)a_{2,R}(q)Q+O(Q^2)
\]
extends at Q=0; the error has uniform q,Q derivative bounds of the corresponding Taylor orders. A60's double-root formula is
\[
 a_1(q)=-\frac{(q-E_*(q)) z_*^2 C(z_*/q)}{(q-1)C_E(z_*)}.
\]
The factor multiplying q-E_* is strictly positive, so a_1'(q_c)>0. Shrink I if necessary so a_1'>c>0 there. Section 2 yields a_{1,R}'>c/2 for all sufficiently large R. On substituting Q(q)=q^(-(D-1)), the derivative of F_R along q is a_{1,R}'+O(DQ), uniformly positive on I for large D since its lower q endpoint exceeds 1. The signs at the endpoints are opposite. Therefore there is a unique q_{R,D} in I where the consecutive rank thresholds agree, with F_R negative below and positive above. Since the prefactor Q(1-1/q)>0, these are exactly the stated directions.

At q=q_{s,R}, F_R=(1+1/q_{s,R})a_{2,R}(q_{s,R})Q_R+O(Q_R²)<0. Thus the unique root q_{R,D}>q_{s,R}, and the uniformly positive q derivative bounds its displacement by O(Q_R). In that displacement Q(q)=Q_R+O(D Q_R²), by differentiating q^(-(D-1)) on the interval above q_{s,R}. Taylor expand a_{1,R} in the displacement, and the coefficient of Q at q_{s,R}, to obtain
\[
 a_{1,R}'(q_{s,R})(q_{R,D}-q_{s,R})
 +(1+1/q_{s,R})a_{2,R}(q_{s,R})Q_R=O(D Q_R^2).
\]
Division proves the claimed formula for q_{R,D}. The coefficients K_R are bounded above and strictly away from zero, and converge by section 2 to the stated positive constant. Subtract the formulas for D and D+1: the main term is K_R Q_R(1-1/q_{s,R})>0, while the combined error is O(D Q_R²). This proves the strict decrease in D uniformly for sufficiently large R,D. The proof uses the actual finite rank thresholds when Q=q^(-(D-1)); it is not an assumption of monotonicity in a fictitious continuous rank.

## 6. Reproduction and scope

The proof is analytic conditional on the cited author-level inputs. [Numerical illustration](../sims/pf_rank_switch_agent53.py) (mpmath, 65 decimal digits) solves the two equations h_R=0 and E-q-beta_R=0 and the diagonal equation h_R(q,q)=0. It gives q_c approximately 3.6779852498122326666, pi²/(kappa_c G) approximately 29.173031521914, B(q_c)/G approximately 71.650739938234, and a_2(q_c) approximately -0.726773600832. At R=20,40,80,160, the respective scaled diagonal shifts are 28.75315, 29.06110, 29.14415, 29.16570 and the scaled gaps are 69.79627, 71.09173, 71.49808, 71.61091, consistent with the proved O(R^-2) scaled errors. These are illustrations, not certified numerical brackets or proof inputs. The theorem is not end-to-end Lean and does not give explicit universal lower bounds on R,D. It closes the asymptotic eventual-rank sign question for sufficiently high finite orders, not the low-order or arbitrary adjacent-rank question. Independent review and scoped external priority remain required.
