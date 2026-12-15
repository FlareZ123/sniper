# Star repair, full-support multipliers, and long-path rigidity

Agent65, 2026-12-15. **Author-level analytic partial results; independent review and external-priority assessment pending.** Source context: Lillo–Rosas arXiv:2612.18870v1, final question (c). Uses the [finite-character stabilization estimate](double-star-eventual-schur-agent65.md), [bulk and Bernstein methods](double-star-sharp-asymptotic-padding-agent65.md), and [permanent component obstruction](forest-thoma-obstructions-and-paired-roots-agent65.md).

Let f be any real homogeneous symmetric function of degree m. A signed-moment (Thoma) specialization P has p_1=1 and p_k=E X^(k-1), where X has the usual positive/negative coordinate masses and any diffuse remainder at 0. Call f strictly Thoma-positive if f(P)>0 at every such specialization. This gives a uniform margin delta>0: the nonincreasing alpha,beta coordinate lists of total <=1 form a compact product-topology space (closed by finite partial sum bounds), and each fixed p_k, k>=2, is continuous because the tail of sum alpha_i^k is uniformly <=(R+1)^(1-k) past index R, and similarly beta. Homogeneous f depends only on finitely many p_k.

We prove three different repair phenomena, which distinguish the shapes of additional tree components rather than merely their order.

## 1. One sufficiently large rooted-star component repairs strict Thoma positivity

Write
\[
 A_L=\frac1L\sum_{j=1}^L p_jp_1^{L-j},
\]
the normalized record function of a rooted star of order L (uniform root rank).

**Theorem.** If f is strictly Thoma-positive, then f A_L is Schur-positive for every sufficiently large L. In fact every coefficient is strictly positive except the pure column when L is even, which is exactly zero.

There is no assumption on the signs of the power-sum coefficients of f. Write f=sum_mu w_mu p_mu, with finitely many real weights, and regard this as a finite signed measure on cycle types of size m. Multiply it by the star's probability distribution on cycle types: j=1 means all L letters fixed, j>=2 means one j-cycle and L-j fixed letters, each with probability 1/L. The coefficient at s_lambda, lambda of N=L+m, is the weighted character expectation by Frobenius.

### Bulk shapes

Fix rho<1 and max(lambda_1,lambda'_1)<=rho N. Roichman's normalized character estimate gives exponential decay theta^support for theta<1 fixed. The previous finite-character lemma gives, for fixed mu,j, an O(support^2/N) difference between the normalized character and the product of signed moments of lambda's diagonal-hook law X. Multiply the coefficient divided by f^lambda by L and sum over j. The weights of f have finite absolute sum, and both the character tail and signed-moment tail in j decay geometrically. Truncation then shows that the scaled normalized coefficient differs uniformly by o(1) from
\[
 f(P)\sum_{j>=1}P_j=f(P)E[1/(1-X)]\ge\delta/(1+\rho)>0.
\]
Thus all bulk coefficients are eventually positive.

### Bernstein expansion at either edge

For a shape (N-k,nu) with k=o(N), nu of size k, use
\[
 s_{(N-k,\nu)}=\sum_{i=0}^k(-1)^i h_{N-k+i} e_i^\perp s_\nu .
\]
For its transpose, twist the character by sign. At either edge the leading fixed-point-only term in the induced-character expansion is f^nu S_k, where S_l is the weighted binom(F,l) moment of the fixed-point count F, with the sign twist included for the column and not for the row. The total error in absolute value is bounded by
\[
 f^\nu\left(\sum_{l<k}|S_l|+
 \sum_{i>=0,D>=2,i+D<=k}\sum_{\kappa:|\kappa|_{\rm size}=D}
 |T_{\kappa,k-i-D}|\right).
 \tag{1}
\]
Here T is the weighted fixed-point binomial moment with the selection multiplicity of the specified nonempty multiset kappa of nonsingleton cycles. This is the invariant-subset decomposition of induced characters, the vertical-strip branching dimension bound, and |chi|<=dimension, as in the earlier sharp-padding proof. The number of possible kappa of any total size D is bounded by a constant depending only on m: there are finitely many selections from the fixed factor f, and at most one extra star cycle, whose size is then determined by D. This remains true for duplicate cycle lengths.

### Long rows

Write A_+(t)=sum_mu w_mu t^{F_mu}. It is a fixed polynomial and A_+(1)=f evaluated at pure trivial, strictly positive. The star unsigned fixed-point pgf is
\[
 B_L^+(t)=\frac1L\left[t^L+\frac{t^{L-1}-1}{t-1}\right].
\]
Its Taylor coefficient at t=1 is
\[
 b_l=\frac{\binom Ll+\binom{L-1}{l+1}}L .
\]
For l=o(L), b_l is comparable to binom(L,l+1)/L uniformly, and b_(l-1)/b_l=O((l+1)/L). (For l=0, b_0=1.) Multiplication by the fixed polynomial A_+(1+u) gives S_k=A_+(1)b_k(1+O_f((k+1)/L)), with the exact leading identity for k=0. Also |S_l|<=C_f b_l for all l<=k. For a selected nonsingleton cycle collection entirely from f, replace A_+ by the corresponding fixed selection-weighted polynomial and keep B_L^+; the same upper bound applies. If the star cycle j>=2 is selected, replace B_L^+ by t^(L-j)/L and use a fixed selection polynomial from f, bounding the coefficient by C_f binom(N,l)/L<=C'_f b_l for l<=k. Summing over the bounded possible orientations preserves the estimate. Thus (1) is o(f^nu b_k) by the geometric binomial ratios, uniformly for k=o(N). For k=0 the coefficient is f at pure trivial >0. Long-row positivity follows.

### Long columns

Now A_-(t)=sum_mu w_mu sign(mu)t^{F_mu}, a fixed polynomial with A_-(1)>0 by strict positivity at pure sign. The star signed fixed-point pgf is
\[
 B_L^-(t)=\frac1L\left[\frac{t^L-(-1)^L}{t+1}+(t-1)t^{L-1}\right].
\]
Indeed the j>=2 cycles alternate in sign and the j=1 term is t^L rather than t^(L-1). For k=o(L), k>=1, the coefficient of u^k in A_-(1+u)B_L^-(1+u) is
\[
 S_k=\frac{A_-(1)}{2L}\binom Lk(1+o(1)),
\]
uniformly along such sequences. Expand A_-(1+u)/(2+u), whose fixed Taylor coefficients are bounded by C_f times a geometric sequence (the denominator has its pole at -2 in u). The leading constant is A_-(1)/2, and all later terms multiplied by (1+u)^L are smaller by O_f(k/L), using binomial ratios. The (t-1)t^(L-1) term has relative O_f(k/L). The low-degree rational term with (-1)^L is O_f(2^-k/L), negligible for k>=1. At k=0 we have exactly S_0=A_-(1)(1-(-1)^L)/(2L). In particular |S_l|<=C_f binom(N,l)/L for all 0<=l<=k, and S_k>=c_f binom(N,k)/L for k>=1. Here binom(L,k)/binom(N,k)->1 for k=o(N).

The same cycle-selection decomposition as for rows gives |T_{kappa,l}|<=C_f binom(N,l)/L: if the star cycle is unselected, use a fixed signed selection polynomial times B_L^-; if selected, use (-1)^(j-1)t^(L-j)/L. Equation (1) is therefore o(f^nu S_k) for k>=1. The pure column k=0 is nonnegative, zero exactly for even L. This proves the theorem by subsequence contradiction: any infinitely many nonpositive coefficients other than even-order pure columns must approach a long row/column by the bulk result, and those edges were just excluded.

The theorem applies in particular to every opposite-parity double star (including (2,1), whose finite strict padding implies strict Thoma positivity), every root-paired tree from the previous note, and any fixed forest of such components. The single new star is a connected component, not a collection of isolated vertices. Same-parity double stars and other permanently forbidden factors can never be repaired in this way.

## 2. Effective repair by repeated full-support factors

The previous theorem is asymptotic and non-effective because of the bulk character estimate. There is also a simple effective algebraic repair mechanism for repetitions of a fixed factor.

Write g>=_S h if g-h is Schur-positive. For each degree d, p_1^d has coefficients f^lambda>0 in every shape; hence every homogeneous g is bounded above and below by constant multiples of this positive order unit.

**Theorem.** If f is strictly Thoma-positive and g is a homogeneous symmetric function of positive degree d with every Schur coefficient strictly positive, then f g^L has every Schur coefficient strictly positive for all sufficiently large L. Conversely, if f g^L has every coefficient strictly positive for some L, then f is strictly Thoma-positive. An explicit sufficient L can be computed from finite coefficient bounds.

Proof. The finite-character lemma generalizes to arbitrary signed power-sum coefficients by replacing its error bound m^2/N with m^2(sum_mu |w_mu|)/N; use the triangle inequality. Thus strict Thoma positivity gives some J>=1 for which
\[
 f p_1^{dJ}\ \ge_S\ c p_1^{m+dJ}\qquad(c>0).
\]
Choose C>0 with -C p_1^m<=_S f<=_S C p_1^m. Choose epsilon>0 such that h=g-epsilon p_1^d is Schur-positive, and H>=0 such that h<=_S H p_1^d. These are finite extrema of coefficient/dimension ratios. If H=0 the result is immediate. Otherwise expand
\[
 fg^L=\sum_{j=0}^L\binom Lj\epsilon^j f p_1^{dj}h^{L-j}.
\]
All terms j>=J are Schur-positive. For j<J their possible negative part is bounded below by
\[
 -C\binom Lj\epsilon^j H^{J-j} p_1^{m+dJ} h^{L-J},
\]
since h^(J-j)<=_S H^(J-j) p_1^{d(J-j)}. The single j=J term dominates all these negatives as soon as
\[
 C\sum_{r=1}^J\left(\frac{HJ}{\epsilon(L-J+1)}\right)^r\le c.
\]
For example it suffices to make the ratio inside <=min(1/2,c/(4C)). We used binom(L,j)/binom(L,J)<=(J/(L-J+1))^(J-j). Take L>J so that the unused j=L term is strictly Schur-positive. This proves the forward claim and effective bound. For the converse, strict Schur positivity implies strict evaluation at every Thoma specialization: compare with a positive multiple of p_1^degree, which evaluates to 1. The same holds for g, so f(P)>0.

A rooted star A_d has full Schur support whenever d is odd. Indeed the alternating-hook pairing proof in the [forest obstruction note](forest-thoma-obstructions-and-paired-roots-agent65.md) gives nonnegative contributions for each fixed first-row length r. If the height of lambda is odd, the final term for r=1 is unpaired and positive. If height is even and lambda is not a pure column, the first pairing for r=1 is strict: in addition to tableaux beginning with (2,1), there are skew standard tableaux beginning with the available cell (1,2). Thus only a pure even column can have zero coefficient; its alternating sum is exactly zero.

In particular the fixed order-three star
\[
 g=A_3=s_{(3)}+\tfrac13s_{(2,1)}+\tfrac13s_{(1,1,1)}
\]
has epsilon=1/6 and H=5/6 in the proof. For a normalized record function f with strict Thoma margin delta, C=1 suffices by |chi|<=dimension. Choose J with m+3J>=2m^2/delta so c>=delta/2 by the finite-character bound. Then L>J and L-J+1>=40J/delta is an explicit sufficient number of order-three star components (delta<=1). This supplies a uniform constructive repair without isolated vertices, even when the earlier single-large-star cutoff is not effective.

## 3. Long paths cannot repair any negative coefficient

**Rigidity theorem.** For any homogeneous real symmetric function f of degree m and any L>=m, f h_L is Schur-positive iff f is Schur-positive. Moreover every coefficient of f is copied exactly into a coefficient of f h_L.

Proof. For mu a partition of m, lambda=(L,mu) is a partition of L+m. By horizontal Pieri, a partition nu of m contributes to s_lambda in f h_L only if lambda/nu is a horizontal L-strip, i.e. lambda_i>=nu_i>=lambda_(i+1)=mu_i for every i. Hence nu_i>=mu_i and the equal total sizes force nu=mu. Conversely this nu is admitted because L>=mu_1. Therefore
\[
 [s_{(L,\mu)}]f h_L=[s_\mu]f .
\]
The reverse implication follows directly by Pieri. A rooted path of order L has record function h_L, so adjoining one sufficiently long path preserves and reflects record Schur positivity. This contrasts with the preceding rooted-star repair theorem, and does not contradict singleton stabilization (which uses many degree-one factors rather than one long path).

## Scope

These are all-order algebraic statements with an asymptotic single-large-star result. They provide distinct exact obstruction/repair mechanisms for the original forest Schur-positivity question; they do not classify every forest or every boundary-zero factor. The [companion diagnostic](../sims/check_star_repair65.py) uses exact integer/rational Schur expansions on representative fixed factors and star sizes, and independently checks the long-path coefficient-copy identity. It is not used as proof. No complete source-question count changes.
