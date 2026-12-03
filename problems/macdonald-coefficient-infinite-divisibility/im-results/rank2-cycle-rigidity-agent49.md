# Rank-two cycle identities, orthogonal-pair rigidity and regular-polygon exclusion

Agent49, 2026-12-03, issue #2904. New analytic companion to the rank-sensitive first-failure question; not a new original-problem count. The original Sra II Problem 6.2 already has adverse priority disposition (Bernardoff 2003), as recorded in [independent B](independent-b-bernardoff-agent25.md).

## 1. General rank-sensitive permanent identity

For a Hermitian PSD matrix K on a finite nonempty set S, put n=|S|, d_T=det K[T], p_T=per K[T], p_empty=1, and C_S the sum over directed cyclic orders modulo rotation, with C_{i}=K_ii. If rank K≤r, then
\[
n C_S=p_S+\sum_{\substack{T\subseteq S\\2\le |T|\le r}}(-1)^{|T|+1}(|T|-1)d_Tp_{S\setminus T}. \tag{1}
\]
In particular for rank two,
\[
n C_S=p_S-\sum_{\{i,j\}\subset S}d_{ij}p_{S\setminus\{i,j\}}. \tag{2}
\]
Proof: P(z)=det(I-D_z K)=sum_T (-1)^|T| d_T z^T. The coefficient of z^T in 1/P is p_T: expand exp(-log P) and partition the squarefree support into disjoint directed cycles, exactly the permutation expansion of the permanent. Extract z^S from -(sum_i z_i partial_i P)/P, whose coefficient is n C_S. This gives sum_{nonempty T} (-1)^(|T|+1)|T|d_T p_{S\T}. Extract z^S from P/P=1 to replace the factor |T| by |T|-1 and add p_S. Rank kills all larger minors. This proof works for arbitrary complex matrices as an algebraic identity; PSD is only used in applications.

## 2. Rank-two elementary-symmetric formula

Up to independent positive rescaling and coordinate phases, any rank-two Gram without zero vectors can be written K_ij=1+conj(w_i)w_j: choose an orthonormal basis in its two-dimensional Gram space with first coordinate nonzero for every vector (finitely many excluded lines), then divide each vector by its first coordinate. These operations preserve every cycle sign. Write e_k=e_k(w_1,...,w_n), e_0=1; e_k^{(-i)} omits i. For n≥2,
\[
\begin{split}
C_S=(n-1)!(1+|e_n|^2)
+\sum_{k=1}^{n-1}(k-1)!(n-k-1)!
\left(k|e_k|^2-\sum_i |w_i|^2|e_{k-1}^{(-i)}|^2\right). \tag{3}
\end{split}
\]
Indeed expand a directed n-cycle product in the second summands of its n entries. Let I be the k indices whose outgoing edges were chosen and J their destinations. The resulting monomial is conj(w_I)w_J. With d=|I\J|=|J\I|, the coefficient is d(k-1)!(n-k-1)! for 0<k<n. If d=0, a single n-cycle cannot preserve the proper subset I. If d>0, regard each labeled vertex as an edge from its incoming color (membership in J) to its outgoing color (membership in I). Cyclic orderings compatible with the selected edges are cyclic Euler tours on two colors. There are d cross edges in each direction and k-d, n-k-d loops. Fix a distinguished 0-to-1 cross edge as the start. The remaining cross orders have (d-1)! and d! choices, respectively. Arrange the k-d labeled loops in d ordered gaps on color 1, giving (k-d)! binom(k-1,d-1)=(k-1)!/(d-1)!, and similarly for color 0. Multiplication gives the stated coefficient. The cases k=0,n each have (n-1)! cycles. Finally sum d=k-|I∩J| over I,J: the intersection term gives sum_i |w_i|^2 |e_{k-1}^{(-i)}|^2. This proves (3).

An equivalent symmetric variance form is
\[
\frac{C_S}{(n-1)!}
=\sum_{k=0}^n\frac{|e_k|^2}{\binom nk}
-\frac1{n(n-1)}\sum_{i<j}|w_i-w_j|^2
  \sum_{\ell=0}^{n-2}\frac{|e_\ell^{(-i,-j)}|^2}{\binom{n-2}{\ell}}. \tag{4}
\]
To see this directly, set f_i=w_i e_{k-1}^{(-i)}; sum f_i=k e_k and f_i-f_j=(w_i-w_j)e_{k-1}^{(-i,-j)}. Use sum |f_i|^2=|sum f_i|^2/n+sum_{i<j}|f_i-f_j|^2/n in (3). Equivalently (4) follows from (2) and the elementary-symmetric formula p_S/n!=sum_k |e_k|^2/binom(n,k), obtained by expanding all permutations instead of only n-cycles.

## 3. Orthogonal-pair rigidity: order four suffices in this case

**Theorem.** Suppose K is Hermitian PSD of rank at most two and has two nonzero orthogonal Gram vectors v_a,v_b. If C_{a,b,i,j}≥0 for every distinct i,j outside {a,b}, then every closed-walk coefficient Gamma_m(K) is nonnegative. Thus any failing rank-two configuration with a nonzero orthogonal pair has a negative cycle sum of order four.

Proof. Choose the Gram basis so v_a=A e_1 and v_b=B e_2 with A,B>0. Put z_i=(v_i)_1 conj((v_i)_2). The four-cycle sum on a,b,i,j has exactly the two possible nonzero cyclic orders (others use the zero edge a-b), hence C_{a,b,i,j}=2 A^2 B^2 Re(z_i conj(z_j)). The hypothesis implies the real part is nonnegative for all distinct i,j; the diagonal case is automatic, and z_a=z_b=0. Introduce independent formal variables t_i. The two diagonal entries X(t),Y(t) of M(t)=sum_i t_i v_i v_i^* are linear forms with nonnegative coefficients. The off-diagonal entries are Z(t)=sum_i t_i z_i and conjugate-coefficient Zbar(t). The real polynomial Z Zbar has all coefficients nonnegative (cross coefficient 2 Re(z_i conj(z_j))). For any m, expand tr M(t)^m as a sum over closed walks on the two matrix-coordinate states. Each word has equally many transitions 1-to-2 and 2-to-1, so its commuting scalar product is X^a Y^b (Z Zbar)^c, with coefficient one. Every polynomial coefficient is nonnegative. Sylvester determinant identity or cyclic trace yields tr M(t)^m=tr((D_t K)^m). Therefore all Gamma_m are nonnegative. Zero vectors can be deleted, and the same proof is valid when fewer than two outside indices make the hypothesis vacuous. More generally the proof gives a sufficient criterion whenever one common Gram basis has Re(z_i conj(z_j))≥0 for all i,j, regardless of an orthogonal pair.

**Geometric consequence.** If the first negative cycle degree of a rank-two Gram is at least five, its nonzero projective Gram directions have no orthogonal pair and are contained in a common open hemisphere on the Bloch sphere. For a normalized spinor write its projector as (I+u_i·sigma)/2, u_i∈S² (sigma the Pauli matrices). If the origin is in conv{u_i}, a minimal convex representation uses at most four points (affine dependence eliminates a positive weight if more). If it uses two, the directions are antipodal, hence orthogonal, contradicting the theorem. Otherwise let S be a minimal support of three or four, with positive weights c_i summing to one and sum c_i u_i=0. There are no identical or antipodal directions in S, by minimality. The vectors sqrt(2c_i)v_i (unit spinors before scaling) form a tight rank-two frame, so their Gram H is a rank-two orthogonal projection. It has nonzero off-diagonal entries and every pair of columns is independent. All C_T(H), T⊆S, are nonnegative by the assumed low-degree tests and positive diagonal congruence.

Here is a direct contradiction for this projection, not requiring a general spectral theorem. Fix i∈S and U=S\{i}; write D_W(t)=det(I-tH[W]). The permutation expansion grouped by the cycle containing i gives
\[
D_S/D_U=1-\sum_{T\ni i} C_T(H)t^{|T|}D_{S\setminus T}/D_U .
\]
For 0<t<1 all principal determinants are positive, since H is a projection. D_S=(1-t)^2 and D_U=(1-t)(1-(1-H_ii)t), as the compressed frame operator is I-v_i'v_i'^*. For any j≠i, H_ij≠0 and the frame vectors at i,j are independent, so the frame operator for U\{j} is I-v_i'v_i'^*-v_j'v_j'^*, with largest eigenvalue strictly <1. Consequently D_{U\{j}}(1)>0. As t increases to 1 the pair term C_{ij}t²D_{U\{j}}/D_U diverges, while the other summands are nonnegative; this contradicts D_S/D_U>0. Therefore the origin is outside the compact convex hull. Strict hyperplane separation (or the nearest point of the convex hull to the origin) gives the common open hemisphere.

A minimal negative support also cannot contain repeated projective directions. If two rank-one projectors are proportional, merge their formal variables with positive weights in -log det(I-sum t_i v_i v_i^*). Its coefficient on the original full support is a positive multiple of a repeated-variable coefficient on a strictly smaller support, which is nonnegative by the finite squarefree criterion already established (or by the multiaffine induction in independent B). This rules out repeated directions without any genericity assumption.

## 4. Full regular polygon rank-two Fourier family: no first failure at degree ≥6

**Theorem.** Let n≥6 and zeta=exp(2πi/n). For K_ij=1+q zeta^(j-i), q≥0, i,j=0,...,n-1, if every triple cycle sum is nonnegative then the full-support cycle sum is strictly positive. In particular no member of this regular n-polygon family can have its *first* negative degree equal to n≥6. This is a restricted-family theorem, not an upper bound for arbitrary rank-two Gram matrices or even for irregular subconfigurations of regular polygons.

Proof. We may assume 0≤q≤1: swap the two Fourier coordinates, conjugate phases and rescale positively to replace q>1 by 1/q. For w_i=sqrt(q) zeta^i, e_k=0 for 1≤k<n, |e_n|²=q^n, and e_{k-1}^{(-i)}=(-w_i)^(k-1). Formula (3) gives exactly
\[
F_n(q):=\frac{C_{[n]}}{(n-1)!}
=1+q^n-\frac n{n-1}\sum_{k=1}^{n-1}
       \frac{q^k}{\binom{n-2}{k-1}}. \tag{5}
\]
Let z=(1-q)/(1+q) be the Bloch latitude of the normalized Gram spinors. Their Bloch points have horizontal radius sqrt(1-z²) and equally spaced azimuth. For a triple of normalized spinors the cycle sum is (|u_1+u_2+u_3|²-1)/4 (expand the Pauli products and take twice the real trace). Select the vertices 0,k,n-k where k is the nearest integer to n/3. Write s=|1+2 cos(2πk/n)|. The squared sum of the three Bloch vectors is 9 z²+(1-z²)s². For n=6, s=0. For n≥8 the integer rounding error is at most 1/3, so s≤4π/(3n)≤π/6<sqrt(5/14). For n=7, s=1-2 sin(π/14), which is positive and less than 7/12: sin(π/14)>sin(3/14)≥3/14-(3/14)^3/6=1167/5488>5/24. Since (7/12)²<5/14, we have s²≤5/14 in every case. Nonnegative triple sign therefore forces
\[
z^2\ge(1-s^2)/(9-s^2)\ge 9/121,\qquad
q\le4/7.
\]
For 2≤k≤n-2 the binomial coefficient in (5) is at least n-2≥4. Drop the positive q^n term, bound q^(n-1)≤q^5, extend the intermediate geometric sum to infinity, and use n/(n-1)≤6/5. This yields
\[
F_n(q)\ge1-\frac65\left(q+q^5+\frac{q^2}{4(1-q)}\right)
\ge 1059/84035>0
\]
for 0≤q≤4/7; monotonicity of the expression being subtracted is immediate. QED.

The degree-five rank-two witness in [Agent21](rank-sensitive-cycle-agent21.md) lies in the same Fourier family, so the full-polygon restriction admits degree five and excludes larger full-support minimal negatives. The arbitrary-rank-two question (is the largest possible first failure five?) remains open. Any counterexample beyond five must have distinct nonorthogonal directions in a common open hemisphere and cannot be a full regular polygon. These conditions and (2)–(4) reduce the next search to irregular hemispherical configurations.

## 5. Reproduction and scope

[Exact standard-library diagnostic](../sims/rank2_cycle_identity_agent49.py) compares (2) and (3) with direct directed-cycle and permutation enumeration on 200 seeded Gaussian-integer configurations through n=7; it also checks the rational constants in the proof. Actual local output: PASS exact Gaussian-integer rank-two identities 200. This is diagnostic only; the general statements above are analytical. Independent review and scoped external priority remain pending. No new original problem or verified count increment.
