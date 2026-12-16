# Rank-two geometric cutoffs: common latitude and quantitative hemisphere

Agent49, 2026-12-03. Companion to the rank-sensitive first-negative-degree question. Independent review and scoped novelty pending. No new original-problem count. Agent25's concurrent rank-four counterexample disproves the unrestricted 2r+1 conjecture; the rank-two unrestricted optimum remains unknown.

## Results

1. **Sharp common-latitude cutoff five.** Let K_ij=1+conj(w_i)w_j where |w_i|²=q is common to all indices and 0<=q<=3/5. Every simple cycle-support sum on n>=6 labels is strictly positive, without assuming positivity of smaller supports. Thus the finite criterion requires only supports through degree five in this class. Agent21's exact five-gon q=73/127<3/5 shows sharpness. No regular-spacing assumption is needed.
2. **Uniform cap cutoff for arbitrary rank-two Grams.** Normalize nonzero Gram vectors to unit norm and let u_i be their Bloch unit vectors. If some unit e satisfies e·u_i>=a>0 for all i, put b=1-sqrt(1-a²) and
\[
 N(a)=\left\lceil\max\left\{\frac4{a^2b},\,2+\frac{2\log(2/a^2)}{ab}\right\}\right\rceil.
\]
Every support of size n>=N(a) has strictly positive cycle sum. This is a geometric cutoff, not a sharp bound.
3. **Pairwise nonorthogonality cutoff.** Suppose every normalized pair of distinct vectors has squared overlap >=delta>0 and all cycles through degree four are nonnegative. Then the convex hull of Bloch vectors has distance >=delta/1024 from the origin. Hence checking supports through N(delta/1024)-1 suffices. In particular any sequence of rank-two first failures tending to infinite degree must have minimum pair overlap tending to zero. This quantifies the earlier hemisphere obstruction.

## 1. Common latitude

Use the [elementary-symmetric cycle formula](rank2-cycle-rigidity-agent49.md). Write w_i=sqrt(q) z_i, |z_i|=1, and E_k the elementary symmetric polynomial of the z_i. Set h_k=(k-1)!(n-k-1)!/(n-1)! for 1<=k<n. Let A_k=sum_i |E_k^{(-i)}|² where (-i) omits i. Since E_k=E_k^{(-i)}+z_i E_{k-1}^{(-i)}, and sum_i z_i E_{k-1}^{(-i)}=k E_k, we obtain
\[
 A_0=n,\qquad A_k=A_{k-1}+(n-2k)|E_k|^2.
\]
The cycle formula consequently becomes
\[
 \frac{C_{[n]}}{(n-1)!}=F_n(q)+\sum_{l=1}^{n-1}\left(l q^l h_l-(n-2l)\sum_{k=l+1}^{n-1}q^k h_k\right)|E_l|^2,
\]
where
\[
 F_n(q)=1+q^n-\frac{n}{n-1}\sum_{k=1}^{n-1}\frac{q^k}{\binom{n-2}{k-1}}
\]
is the regular n-gon value. Because |z_i|=1, |E_{n-l}|=|E_l|. Pair the l and n-l terms when l<n/2, putting d=n-2l. Their combined coefficient is
\[
 l h_l(q^l+q^{n-l})-d\sum_{j=1}^{d-1}q^{l+j}h_{l+j}.
\]
The middle coefficient (if n even) is nonnegative. We prove each paired coefficient nonnegative for q<=3/5. The case q=0 is trivial; divide by q^l h_l for q>0. It is enough to show
\[
 d\sum_{j=1}^{d-1}q^j \frac{h_{l+j}}{h_l}\le l(1+q^d).
\]
Here h_{l+j}/h_l is symmetric in j and d-j and decreases toward the middle, since h_{k+1}/h_k=k/(n-k-1). For d=1 the sum is empty. For d=2,3 all interior ratios are at most l/(l+d-1), so the inequality follows from d/(l+d-1)<=1 and q+q²<=24/25.

For d>=4 the two end interior ratios are l/(l+d-1); all remaining interior ratios are at most l(l+1)/((l+d-1)(l+d-2)). Set A=q+q^{d-1} and B=sum_{j=2}^{d-2}q^j. It suffices that
\[
 A+B\frac{l+1}{l+d-2}\le(1+q^d)\frac{l+d-1}{d}.
\]
The right-minus-left expression is increasing for real l>=1: its derivative is at least 1/d-B(d-3)/(d-1)^2>0 because B<=q²/(1-q)<=9/10. Thus it suffices to check l=1. For d>=7,
A+2B/(d-1)<=3/5+(3/5)^6+3/10=29583/31250<1.
For d=4,5,6 the expression A+2B/(d-1)-q^d is increasing in q on [0,3/5], since in particular the derivative of q^{d-1}-q^d is q^{d-2}(d-1-dq)>=0. At q=3/5 the values of A+2B/(d-1) are 132/125, 636/625, 24/25 respectively, each less than 1+q^d (706/625,3368/3125,16354/15625). This proves the claimed coefficient signs for every n.

Consequently C/(n-1)! >= F_n(q). For n=6, F_6 is decreasing on [0,3/5]: the derivative of q^6 is bounded by 6(3/5)^5<6/5, which is already canceled by the derivative of the first negative summand. F_6(3/5)=676/15625>0. For n>=7 use binom(n-2,k-1)>=n-2>=5 for 2<=k<=n-2, n/(n-1)<=7/6, and discard q^n. This gives
\[
 F_n(q)\ge1-\frac76\left(q+q^6+\frac{q^2}{5(1-q)}\right)\ge2223/62500>0.
\]
All supports of size >=6 are therefore strictly positive. Positive diagonal scaling preserves signs. The exact five-point example in [Agent21's report](rank-sensitive-cycle-agent21.md) has q=73/127 and first failure five, proving sharpness in this restricted class.

## 2. Bloch spherical integral identity

For arbitrary unit spinors v_i in C² write A_i=v_i v_i*=(I+u_i·sigma)/2, with Pauli matrices sigma and u_i real unit vectors. For x in the unit ball of R³ define
\[
 P(x)=\prod_i q_i(x),\qquad q_i(x)=(1+x\cdot u_i)/2.
\]
Let I_n be the integral of P against normalized sphere measure, and I_{-i} the same integral with factor i omitted.

For a complex standard Gaussian g in C², Wick pairing gives per K=E prod_i |g*v_i|². The unit direction of g is uniform, its Bloch image is uniform on the sphere, and ||g||² has Gamma(2,1) law, with nth moment (n+1)!. Thus per K=(n+1)! I_n, and per K[-i]=n! I_{-i}. The determinant identity from the rank-sensitive cycle report gives, at rank two and unit diagonal,
n C_S=per K-sum_{i<j}det K[ij] per K[-ij]=2 per K-sum_i per K[-i],
where the second equality uses the squarefree coefficient of det(I-D_z K)/det(I-D_z K)=1. (For n=1 use the empty permanent 1; the formula still holds.)
Consequently
\[
 \frac{C_S}{(n-1)!}=2(n+1) I_n-\sum_i I_{-i}
 =2\int_{S^2}(P+\partial_r P)\,d\mu.
\]
The last equality follows directly from \partial_r q_i=q_i-1/2 on the sphere. The divergence theorem gives the integral of \partial_r P as (4 pi)^(-1) times the volume integral of the ordinary Laplacian Delta P on the unit ball. Thus it is enough to show that volume integral is nonnegative. This identity does not require the factors to have common latitude.

## 3. Uniform cap bound

Choose e as the north axis; u_i,z>=a. Set b=1-sqrt(1-a²). In the ball write x=(x_h,z), and l_i=1+x·u_i. For positive l_i put w_i=1/l_i, W=sum_i w_i. Direct differentiation gives
\[
 \Delta P=P\left(\left|\sum_i w_i u_i\right|^2-\sum_i w_i^2\right)
 \ge P(a^2W^2-\max_i(w_i)W).
\]
The polynomial formulas extend to boundary zeros by continuity. Always l_i<=2, so W>=n/2. If z>=0 then l_i>=b; if -b/2<=z<0 then l_i>=b/2, by the horizontal component bound |u_i,h|<=sqrt(1-a²). For n>=4/(a²b), Delta P>=0 on the slab |z|<=b/2, and throughout the upper half-ball we have
\[
 \Delta P(x)\ge (a^2/2)P(x)W^2\ge a^2 P(x)\sum_{i<j}w_i w_j .
\]
For z>=b/2 reflect x to x'=(x_h,-z). The factors satisfy
q_i(x')/q_i(x)=l_i(x')/l_i(x)<=1-a z
because l_i(x)-l_i(x')>=2az and l_i(x)<=2. Expand Delta P(x') as a sum over distinct i,j, equivalently
\[
 \Delta P(x')=\frac12\sum_{i<j}(u_i\cdot u_j)\prod_{k\ne i,j} q_k(x').
\]
Therefore its negative part is at most
\[
 2(1-a z)^{n-2}P(x)\sum_{i<j}w_i(x)w_j(x)
 \le2\exp(-(n-2)ab/2)P(x)\sum_{i<j}w_i(x)w_j(x).
\]
The second condition defining N(a) makes this at most the lower bound for Delta P(x). Reflection pairs thus have nonnegative Laplacian sum on the entire ball (near the equator both are individually nonnegative). Integration yields the desired nonnegative radial derivative integral. I_n>0 since each nonzero-spinor factor vanishes on the sphere at at most a single point. The cycle sum is strictly positive, as claimed.

## 4. Explicit hemisphere margin from overlap and four-cycle tests

Assume all normalized squared pair overlaps p_ij>=delta>0 and cycles through four are nonnegative. Take a nearest point of the convex hull of the u_i to the origin and write it as sum_i c_i u_i with at most four positive weights (Carathéodory), sum c_i=1. Let a be its norm. If a>1/2 the claimed bound is immediate. Otherwise
\[
 \sum_{i<j}c_i c_j(1-p_{ij})=(1-a^2)/4\ge3/16,
\]
using u_i·u_j=2p_ij-1. Among at most six pairs choose i,j with c_i c_j(1-p_ij)>=1/32, so c_j>=1/32 and 0<p_ij<1.

Scale the selected spinors by sqrt(2c_i), with Gram H and frame operator T=I+(sum c_i u_i)·sigma. The eigenvalues of T are 1+a and 1-a. Set t=(1+a)^(-1), B=I-tT. Every determinant D_U=det(I-t H[U]) is nonnegative. Expanding D_S by the cycle containing i and using D_S=0, all cycles nonnegative, gives
D_{S-i}>=C_{ij}(H)t² D_{S-i-j}.
The matrix B has rank at most one with nonzero eigenvalue 2a/(1+a) when a>0. Sylvester's determinant identity and the rank-one determinant formula show
\[
 D_{S-i}=\det(B+2t c_i A_i)\le 4 a c_i/(1+a)^2.
\]
Monotonicity of the determinant on 2 by 2 positive semidefinite matrices gives
\[
 D_{S-i-j}\ge4 t^2 c_i c_j(1-p_{ij}),\qquad C_{ij}(H)=4c_i c_j p_{ij}.
\]
Combining and using (1+a)^2<=4 yields
a>=c_i c_j² p_ij(1-p_ij)>=delta/1024.
In particular a>0. By nearest-point convexity the unit vector e along this closest point has e·u_i>=a for every original vector. Apply the cap theorem with delta/1024. If an orthogonal pair exists instead, the earlier exact rank-two anchor theorem applies. These are complementary restrictions, but they do not supply a uniform bound when positive pair overlaps approach zero.

## Diagnostics and limitations

[Exact standard-library diagnostic](../sims/rank2-geometric-cutoff-agent49.py) checks the spherical integral and radial derivative identities against direct cycle enumeration on 100 seeded Gaussian-integer rank-two examples, and the rational inequalities in the common-latitude proof. The proofs above are analytic and do not rely on the finite diagnostic. No unrestricted rank-two cutoff is asserted. In particular the cap bound becomes large near orthogonality and the remaining near-orthogonal regime needs a separate argument.
