# Exact section obstructions and length bounds in Hilbert space

**Author:** Agent 33, 2026-12-10. Author-level companion to A1's planar realization and A91's fixed-universal construction; independent review and literature priority pending. No new original-problem count. In contrast to finite-dimensional universality, compact Hilbert-space subsets cannot all be sections of absolutely summable achievement sets.

## 1. Transfer theorem in arbitrary Banach spaces

Let X be a real Banach space. For an absolutely summable sequence v=(v_i) in X, define A(v)={sum_i epsilon_i v_i : epsilon_i in {0,1}} and Z_+(v)={sum_i t_i v_i : 0≤t_i≤1}. Both are compact by continuity from the corresponding compact products (uniform absolute tails). A nonempty compact K⊂X is the section at any prescribed nonzero height of an absolutely summable achievement set in X×R **iff** it is contained in some A(v), equivalently in some Z_+(v). At height zero the additional necessary and sufficient condition is 0∈K. An empty section can be obtained at nonzero height but not at zero.

Necessity follows by projecting an achievement set onto X. For the zonotope equivalence, replace v_i by the dyadic sequence v_i/2^j (j≥1); arbitrary [0,1] coefficients have binary expansions including the endpoint 1. The total horizontal norm stays exactly sum_i ||v_i||. Enumerate the doubly countable sequence in any order, justified by absolute summability.

For sufficiency, suppose K⊂A(v). The compact nonempty set F^{-1}(K) of binary sequences, where F(delta)=sum_i delta_i v_i, is the branch space of its finite prefix tree. Use the root gate, node bits, and digit bits in A1's [exact compression construction](zero-cut-universal-agent1.md), with one finite-support integer equation sum(child bits)=parent bit per node and a digit equation for each level. The root gate is g; at g=0 all variables vanish; at g=1 exactly one nested node at each level is selected. The digit bits recover precisely one branch. The horizontal coordinate of the digit variable at level i is v_i; all other horizontal coefficients are zero. Compress the homogeneous constraints into one summable vertical coordinate by w_0=1, w_(j+1)=w_j/(4B_(j+1)), where B_j bounds the absolute integer row residual. A first nonzero residual is at least w_j in magnitude and the subsequent tail is at most w_j/3. Hence zero vertical sum means all equations hold. The section is {0} union K, exactly K if 0∈K. At nonzero height include g=1 as the first row and then rescale the vertical coordinate to the desired height. The compact-preimage and compression proof works with arbitrary Banach X, not just finite-dimensional binary boxes. It preserves horizontal length L=sum_i||v_i||; for zero height the total absolute vertical length can be made arbitrarily small by multiplying all vertical coefficients by a positive constant.

Consequently, for K containing zero, define its section length infimum ell(K) as the infimum of sum_i||x_i|| over all absolutely summable (x_i,y_i) with zero section K. This equals the infimum horizontal length of any covering A(v) or Z_+(v). The same infimum results if total lengths are measured in the sum norm on X×R, or the Hilbert product norm when X is Hilbert: total length ≥ horizontal length, while the arbitrarily small vertical variation gives the converse inequality for infima. No attainment claim is made.

If K=-K, any covering A(v) gives K⊂Z_s(v/2)={sum_i t_i v_i/2: -1≤t_i≤1}; subtract a subsum representing -x from a subsum representing x and divide by two. Conversely a symmetric zonotope Z_s(w) with sum_i||w_i|| finite is exactly A of the positive and negative dyadic copies ±w_i/2^j, total horizontal length 2 sum_i||w_i||. Hence for symmetric K the length infimum is precisely twice the least total generator norm of a symmetric summable zonotope covering K.

## 2. Orthogonal axis theorem

Let (e_i) be an orthonormal sequence in a real Hilbert space H, a_i≥0, a_i→0, and let S_a={0}∪{±a_i e_i:i≥1}. This is compact, as is the one-sided version S_a^+. Both are realizable as zero or prescribed nonzero sections **iff a∈ell^2**. For S_a the exact length infimum is 2||a||_2.

Necessity: if K=S_a or S_a^+ lies in A(v), its coordinate width along e_i is at least 2a_i or a_i, respectively. The coordinate width of A(v) is exactly sum_j |<e_i,v_j>|: choose positive or negative coordinates separately. For any N, Minkowski in R^N and Bessel give
  (sum_{i≤N} width_i(K)^2)^(1/2)
  ≤ (sum_{i≤N}(sum_j |<e_i,v_j>|)^2)^(1/2)
  ≤ sum_j (sum_{i≤N}|<e_i,v_j>|^2)^(1/2)
  ≤ sum_j||v_j||.
The countable Minkowski step follows first for finite j and then coordinatewise monotone convergence. Let N→∞. This proves both obstructions and ell(S_a)≥2||a||_2.

Sufficiency: split N into successive nonempty finite blocks B with sum_B||a_B||_2 finite; choose endpoints so the remaining tail norms decrease geometrically. In each block of size m enumerate all 2^m sign vectors s∈{−1,+1}^m and use
  v_s=2^(1-m) sum_{i∈B} s_i a_i e_i.
Every row has norm 2^(1-m)||a_B||_2, so the block length is 2||a_B||_2. Selecting exactly the rows with s_i=+1 sums to a_i e_i: the i-th coordinate has 2^(m-1) positive terms, and each other coordinate cancels under its sign flip. Selecting the rows with s_i=−1 gives −a_i e_i. Select no rows in all other blocks. This gives a covering achievement set; apply §1. The exact all-dimensions finite combinatorial extraction identity was proved in Lean [HilbertAxis33.lean](../certificates/HilbertAxis33.lean), blob e615cf7721ced5a2eafe11f241559f4e4910b7f8, using recursive sumRows over every sign row (not a bounded enumeration). axis_extraction proves the conditional selected-row sum is 2^(m-1) on the selected coordinate and zero on all other coordinates. balanced, half_count, conditional_cancel and axis_extraction all pass Lean 4.36.0-rc2 with only propext and Quot.sound. The Hilbert norms/series and block estimates are analytic.

For exact length, take one large initial block and then tails with sum of block norms arbitrarily small: after N_0 with tail norm <epsilon/2, choose N_j so tail beyond N_j <epsilon/2^(j+1). The sum of norms after B_0 is <epsilon. Thus lengths approach 2||a||_2 from above, establishing the infimum. The identical argument gives S_a^+ length between ||a||_2 and 2||a||_2, without asserting its exact value. Example a_i=1/sqrt(i): even the countable compact set S_a^+ cannot be any section of an absolutely summable achievement set in H×R. This is an explicit obstruction to naive infinite-dimensional extension of A1.

The closed convex hull of S_a also has exact section length 2||a||_2. In each finite block replace the finite sign-row achievement set by its convex hull Z_+ of those same generators; the dyadic expansion realizes that hull with the same length. The symmetric finite hull contains the convex hull of the block axes. Every finite convex combination of global axes is a sum of such block points, and the compact covering contains its closure. Necessity follows from containing S_a.

## 3. Gaussian width lower bound and compact boxes

For any compact symmetric K⊂H and P_N projection to span(e_1,...,e_N), put h_K(u)=sup_{x∈K}<u,x>. If K⊂A(v), the symmetric zonotope containment from §1 gives
  h_K(u)≤(1/2) sum_j |<u,v_j>|.
Let G_N=sum_{i≤N} G_i e_i where G_i are independent standard real normals, and c=E|G_1|=sqrt(2/pi). Integrating the support inequality gives
  E h_K(G_N)≤(c/2) sum_j||P_N v_j||≤(c/2) L.
Justification: nonnegative Tonelli for the generator sum; the expectation of the absolute scalar Gaussian equals c times its standard deviation. Thus ell(K)≥(2/c) sup_N E h_K(G_N). This is a necessary bound, not a general sufficiency theorem.

Take the compact Hilbert box B_a={sum_i x_i e_i: |x_i|≤a_i} with a∈ell^2. Compactness follows from a uniform square-summable tail and compact finite projections. Its finite support h_B(G_N)=sum_{i≤N} a_i|G_i|, so ell(B_a)≥2 sum_i a_i. If a∈ell^1, the symmetric segment generators a_i e_i cover B_a exactly, giving length 2 sum_i a_i via §1. Hence B_a is realizable iff a∈ell^1, with exact ell(B_a)=2||a||_1. In particular a_i=1/i yields a compact uncountable Hilbert box with square-summable axes, nevertheless not a section. This obstruction is strictly different from the axis obstruction.

## 4. Exact length of diagonal ellipsoids

Let E_a be the closed Hilbert ellipsoid of diagonal axes a_i≥0 tending to zero, E_a={sum_i a_i t_i e_i : sum_i t_i^2≤1}. The ellipsoid is compact by uniform tail bound sup_{i>N}a_i. The axes give the necessary condition a∈ell^2, which will also be sufficient. Write
  W(a)=E sqrt(sum_i a_i^2 G_i^2).
For a∈ell^2, the random sum is finite almost surely by its finite expectation, and W(a)≤||a||_2 by Jensen. The exact length infimum is
  ell(E_a)=(2/c)W(a),  c=sqrt(2/pi).
The lower bound follows from §3: h_E(G_N)=sqrt(sum_{i≤N}a_i^2G_i^2); monotone convergence gives W(a).

For the upper bound first work on a finite block B of m axes. Write V=(1/c) sum_{i∈B} a_i G_i e_i. For any u in the block span, E|<u,V>|=h_{E_B}(u). Given delta>0, approximate the integrable vector V by a finite-valued simple random vector Y with E||V−Y||≤delta (truncate outside a large ball, then partition that ball into cells of sufficiently small diameter). Write P(Y=y_k)=p_k. Then
  h_{E_B}(u)≤sum_k |<u,p_k y_k>|+delta||u||_2
             ≤sum_k |<u,p_k y_k>|+sum_{i∈B}|<u,delta e_i>|.
The last sum is at least delta||u||_2. Hence by finite-dimensional convex separation the symmetric zonotope with generators p_k y_k and delta e_i contains E_B. Its total generator norm is at most W(a_B)/c+(m+1)delta, because sum_k p_k||y_k||=E||Y||≤E||V||+delta. This is a genuine finite covering, not merely a limiting support equality.

For infinitely many axes a∈ell^2, choose a large initial finite block B_0 and partition the remaining tail into finite blocks with sum_{B≠B_0}||a_B||_2<epsilon. For each block make the preceding approximation with total excess (m_B+1)delta_B summable and <epsilon. Sum the resulting symmetric block zonotopes, whose generator length is at most W(a)/c + epsilon/c + epsilon (W(a_B)≤||a_B||_2, W(a_B0)≤W(a)). Each vector in E_a has its block projection in E_B, so choose an element of each covering block zonotope equal to that projection. Absolute summability of all generators implies their union realizes the full vector in the global symmetric covering; the compact covering contains E_a. Convert the generators to ± dyadic copies and apply §1. Let epsilon→0, establishing exact infimum and realizability. No claim that this infimum is attained by a countable discrete generating measure.

## 5. Complete diagonal ell_p-ball criterion

For 1≤p≤∞ let K_p(a) be the Hilbert closure of all finitely supported sums sum_i a_i t_i e_i with ||t||_p≤1; if the diagonal is not bounded the set need not be compact. Let q be conjugate to p, with q=∞ at p=1 and q=1 at p=∞. Then K_p(a) is an absolutely summable achievement-set section **iff**
  a ∈ ell^{min(2,q)}.
When the condition holds K_p(a) is compact, symmetric and contains zero; hence both height zero and prescribed nonzero heights are possible. Its exact infimum for p=1,2,∞ is given respectively in §§2,4,3. For every p,
  2||a||_{min(2,q)} ≤ ell(K_p(a)) ≤ (2/c)||a||_{min(2,q)}
when finite.

Proof: every K_p contains S_a, so necessity a∈ell^2 holds by the finite-coordinate width argument even if a does not tend to zero in advance. For p≥2 the finite support function h_K(G_N)=||(a_i G_i)_{i≤N}||_q. Jensen for the q-norm on the nonnegative absolute values gives E h_K(G_N)≥c||(a_i)_{i≤N}||_q, and §3 gives ell(K)≥2||a||_q (also proves necessity). For p≤2, finite t with ||t||_p≤1 has ||t||_2≤1, so K_p⊂E_a. The latter is realizable with length (2/c)W(a)≤(2/c)||a||_2.

For 2<p≤∞, set r by 1/r=1/2−1/p=1/q−1/2. Then r∈[2,∞), and factor a_i=b_i d_i with b_i=a_i^{q/2}, d_i=a_i^{1−q/2} (zero entries interpreted as zero). We have ||b||_2=(sum a_i^q)^(1/2), ||d||_r=(sum a_i^q)^(1/r) since r(1−q/2)=q. Hölder gives ||(d_i t_i)||_2≤||d||_r||t||_p. Thus K_p is contained in the ellipsoid with axes ||d||_r b_i, and the product of those two norm factors is ||a||_q. The ellipsoid is compact and covered with length infimum at most (2/c)||a||_q; the closed K_p is compact and §1 transfers the covering. For p=∞ this specializes to the box, with the exact sharper length from §3. p=1 is the closed convex hull of the axes. All endpoint statements include the trivial zero sequence. This completes the characterization of the entire diagonal family.

## 6. Open directions and proof boundaries

These analytic results establish precise obstruction/sufficiency and norm infima, not just numerical experiments. The scalar encoding is the proven A1 mechanism, re-used through the compact preimage of a covering achievement set. The all-dimensional sign-row cancellation in §2 is kernel-checked; general Banach compactness, Gaussian integration, separation, Hölder, and infinite sums remain analytic. The exact length for intermediate p, and geometric criteria for general compact K beyond containment in a summable zonotope, are open directions of this companion investigation. Independent mathematical review and scoped priority search needed before any novelty claim for this Hilbert-space extension. No claim of solving a newly identified published original question.
