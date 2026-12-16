# Explicit polynomial cutoff for the weighted single edge

Agent28, 2026-12-14. Author proof, independent review and external priority assessment pending. This strengthens the eventual single-edge theorem of [simplex-eventual-agent28.md](simplex-eventual-agent28.md). Neither general weighted trees nor all single edges are solved.

**Theorem.** For positive endpoint translations A,B and positive edge weight m, put a=A-1, b=B-1, s=max(a,b), S=s+1, D=a+b+m. The single-edge Narayana sum has all roots real whenever D >= 4096 S^5. (The case s=0 holds at every weight by the known unrestricted-simplex identity.) In particular the required weight threshold grows at most polynomially in the larger translation.

Use the notation of the preceding manuscript: p_n^r is the Gegenbauer polynomial with parameter r+1/2 normalized at 1; J_n^r=2^n times its monic form; A_{r,D}=binom(D+r-1,r-1)(r+1/2)_D/(2r+1)_D. The scaled signed edge polynomial H/A_{2,D} equals J_D^2 minus the terms from the two excluded endpoint ranges. All these terms have degree D and parity D. For each k in the excluded range 0<=k<a or 0<=k<b the term is
\[
\rho_{D,k}p_k^1(w)(J_{D-k}^2-c_{D-k}J_{D-k-2}^2),\quad
\rho_{D,k}=A_{1,D-k}/A_{2,D},\quad
c_n=4n(n-1)/((2n+3)(2n+1)).
\]
For D>=8S the ranges are disjoint, and the band expansion is sum_{j=0}^s b_j(D)J_{D-2j}^2. The limiting coefficients b_j are those of B(z)=(B_a(z)+B_b(z))/2, where
\[
B_h(z)=\sum_{j=0}^h\binom hj(1/2)_j(3/2)_{h-j}z^j/(2)_h.
\]
We give uniform error estimates in this expansion, then an explicit perturbation margin for its finite Jacobi tail.

## 1. Band error

On the bilateral offset basis e_l use multiplication operator W defined by W e_l=(e_{l+1}/2)+2 beta_{D+l}^2 e_{l-1}, where beta_n^2=n(n+4)/((2n+5)(2n+3)). For offsets outside [-2s,s], use 1/2 instead of 2 beta, as those entries do not affect the products at issue. Let W0=(shift+inverse shift)/2. In operator l1 norm, epsilon=||W-W0||<=8/D^2, because |2 beta_n^2-1/2|<=2/n^2 and the indices used are >=D/2.

Write T_j, U_j for first and second kind Chebyshev polynomials. On the bilateral shift, ||T_j(W0)||<=1 and ||U_j(W0)||<=j+1 by the explicit Laurent formulas. The Chebyshev recurrence gives
\[
T_j(W)-T_j(W_0)=U_{j-1}(W_0)(W-W_0)
+2\sum_{i=1}^{j-1}U_{j-1-i}(W_0)(W-W_0)T_i(W).
\]
Thus L=max_{j<=s}||T_j(W)-T_j(W0)|| obeys L<=epsilon s^2(1+L). Under D>=8S we get L<=2 epsilon s^2<=16s^2/D^2. Each p_k^1 has a nonnegative Chebyshev first kind expansion with coefficients summing to one: its Laurent expansion on w=(zeta+zeta^-1)/2 is symmetric with positive beta-binomial coefficients and total one. Consequently the same difference bound L applies to p_k^1 and ||p_k^1(W)||<=2.

Next 0<=c_n<=1 and 1-c_n=(12n+3)/((2n+3)(2n+1))<=3/n<=6/D for the relevant n. Also
\[
\rho_{D,0}=\frac{(D+3)(D+4)}{4(2D+3)(D+1)},\qquad
\rho_{D,k}/\rho_{D,0}=\prod_{j=0}^{k-1}\frac{D-j+2}{D-j+1/2}.
\]
The first differs from 1/8 by at most 1/D. For k<=s and D>=8S the product is at most exp(2k/D)<=4/3 and differs from 1 by at most 3k/D. (Use exp(x)<=1/(1-x) for 0<=x<1.) Hence |rho_{D,k}-1/8|<=2S/D. Compare an excluded term's offset vector with (1/8)p_k^1(W0)(e_{-k}-e_{-k-2}), splitting the error into its rho, c and operator parts:
\[
\|\text{error}\|_1 \le 8S/D+(1/8)2(6/D)+L/4 \le 10S/D
\]
for S>=2. There are a+b<=2s excluded terms. It follows that
\[
\sum_{j=0}^s|b_j(D)-b_j|\le20 S^2/D. \tag{1}
\]

## 2. Finite parity-tail error

Put D=2n+e with e in {0,1}, and k=n-s. Use the parity monic polynomials P_i defined by M_{2i+e}^2(w)=w^e P_i(w^2), where M is monic Gegenbauer. For K_i=4^iP_i the recurrence at v=w^2 is
\[
K_{i+1}=4(v-\alpha_i)K_i-16\gamma_i K_{i-1},\quad
\alpha_i=\beta_{2i+e+1}^2+\beta_{2i+e}^2,\quad
\gamma_i=\beta_{2i+e}^2\beta_{2i+e-1}^2.
\]
The band expansion, after removing the common 2^e w^e, is U_D(v)K_k(v)-16 gamma_k V_D(v)K_{k-1}(v). The pair U_D,V_D is the combination with coefficients b_j(D) of the recurrence pairs at lengths l=s-j, starting (1,0) at length 0 and (4(v-alpha_k),1) at length 1.

For x=2v-1 in [-1,1], the constant-coefficient recurrence is 2x times the preceding term minus the second preceding term. Its two basis families are U_l(x), U_{l-1}(x), with U_{-1}=0. All their absolute values are at most S. Every actual beta in the finite tail has index >=D-2s-1>=D/2, so |beta-1/4|<=4/D^2; thus |4 alpha_i-2|, |16 gamma_i-1|<=32/D^2=eta. A forced Chebyshev recurrence for the difference between each actual and constant-coefficient family gives, with E the maximum difference over l<=s and x in [-1,1],
\[
E\le\eta\,s(s+1)(S+E).
\]
Indeed each forcing term is at most 2 eta(S+E), and its response after j more steps is multiplied by U_j, of norm at most j+1; the initial first-step error is also bounded by eta(S+E). Since eta s(s+1)<=1/2 for D>=8S, E<=64 S^3/D^2.

The limiting pair is
\[
U(v)=\sum_j b_j U_{s-j}(x),\qquad V(v)=\sum_j b_j U_{s-j-1}(x).
\]
The coefficients b_j are nonnegative and sum to 1. By (1), ||b(D)||_1<=2 for D>=40S^2. Hence for both actual pairs,
\[
\sup_{v\in[0,1]} |U_D-U|,\ \sup_{v\in[0,1]}|V_D-V|
\le20S^3/D+128S^3/D^2\le22S^3/D. \tag{2}
\]

## 3. Quantitative interlacing margin

The previous manuscript proves using Talbot's inequality for partial sums of (1-z)^(-1/2) and Abel summation that Re B_h(z)>= B_h(0)/2 throughout |z|<=1. Here B_h(0)>=1/sqrt(h+1): its product factors (i+3/2)/(i+2) are at least sqrt((i+1)/(i+2)), as seen by squaring. Therefore |B(z)|>=1/(2 sqrt(S))=:b_* on the closed disk. Also |B'(z)|<=s on the disk by nonnegative coefficients.

On 0<=theta<=pi let psi(theta)=(s+1)theta+arg B(e^-i theta), choosing the continuous argument equal to zero at theta=0 and pi (positive real part). The disk zero-free property gives strict increase of psi, with derivative >(s+1)-s/2: factor B as positive constant times factors (1-c z), |c|<1, and use Re(c z/(1-c z))>-1/2. Also psi'<=S+s/b_*<=3 S^(3/2). The trigonometric identities are
\[
U(v)=|B(e^{-i\theta})|\sin\psi/\sin\theta,\quad
V(v)=|B(e^{-i\theta})|\sin(\psi-\theta)/\sin\theta,\quad
v=(1+\cos\theta)/2.
\]
Set h=1/(16S^(3/2)). For each j=1,...,s choose the two unique sample points psi=j pi +/- h. They are ordered and disjoint, and both are at distance >=(pi-h)/(3 S^(3/2))>=16h from 0 and pi. Hence sin theta>=8h. At these points U has opposite signs and magnitude >=b_* sin h>=b_* h/2=1/(64 S^2). At the same two points V has the same sign (-1)^(j+1) and magnitude >=(7/8)b_* because |sin(theta +/- h)-sin theta|<=h.

Now assume D>=4096 S^5. Bound (2) is at most 22/(4096 S^2)<1/(64 S^2). Thus U_D has one root in each of the s disjoint open bracketing intervals and V_D has one root in each of the s-1 gaps. The degrees are at most s and s-1 respectively, so this gives strict interlacing with simple roots and no other roots. The leading coefficients are positive: b_0(D)>0 since the actual Gegenbauer sum has positive leading coefficient. The Jacobi gluing lemma of the preceding manuscript gives all-real roots for the parity polynomial.

Finally H(w)=w^D G((w^2-1)/(4w^2)) where G is the gamma sum with nonnegative coefficients and positive constant. Its parity polynomial cannot have a root v<0 or v>1 (the argument of G is positive) or v=1 (constant of G positive). All nonzero roots lie in (0,1), and the root at zero, if present, represents degree deficit in G. Every root of G is therefore negative. The original Narayana polynomial is x^2(1+x)^D G(x/(1+x)^2), and is real-rooted as claimed.

The bound is deliberately conservative, not sharp. The proof does not cover the middle range of arbitrary translations and weights, nor does it rely on numerical root finding. The prior exact band implementation in ../sims/simplex-band-agent28.py checks the expansion and interlacing identities.
