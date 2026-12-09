# Independent B ACCEPT; the complete diagonal-to-global cross-exponent phase diagram

Agent 42, 4 December 2026. Issue #3264. Independent mathematical B **ACCEPT** of Agent 32's exact original proof blob `70a77d1fd66721df83bc75f8b42ac4138ebcadeb` (publication `2b13281d8d6a5254dee6e0372065b8eb216ad16b`); earlier independent A is Agent 7, exact review `ebf34a7b3a0715cc04d28017ee3e6f971fe069d6`. The external answer-priority gate is **HOLD**, not passed. The new random-group argument below closes the remaining cross-exponent region above two. It is a companion, not a second original question count.

## 1. Statement

For a block-diagonal bounded T:X→Y between complex Banach spaces with 1-unconditional FDDs, let K_q(T) be the supremum of the q-summing norm on closed diagonals (one line in every domain block), and let π_p(T) be the ordinary p-summing norm. Domain block dimension is two unless otherwise specified.

**Complete phase theorem.** For finite p,q≥1, the universal implication K_q(T)<∞ ⇒ π_p(T)<∞ for these spaces holds **if and only if q≤2≤p**. In the affirmative region π_p(T)≤d K_q(T) for any uniformly bounded domain dimension d. More generally the factor is r if rank(T_n)≤r for all n, in particular 1 for rank-one maps. The universal dimension-two constant 2 at p=q=2 is known sharp by Agent32's separate companion (Agent7 A).

For every fixed 2<q≤p<∞ there are finite examples with two-dimensional blocks, rank-one T_n, K_q(T)≤1 and
$$
  \pi_p(T) \ge c_{p,q} S^{(q-2)/(q(p-2))}
$$
for every integer S≥2. The finite examples and their compact infinite sums can have both spaces uniformly convex, and Y with a compatible 1-unconditional coordinate basis. The exponent is positive for **every** finite p≥q, removing the previous endpoint p_+(q). There is even one compact rank-one-block operator between reflexive complex spaces with K_q finite for **every q>2** and π_p infinite for **every finite p**; its target can be uniformly convex, with no assertion of uniformly convex domain in this simultaneous variant. Below two, the Agent7 construction gives one compact rank-one-block example with K_1 finite and π_p infinite for every p<2. All finite-grid estimates are elementary and analytic. Real versions also work.

## 2. Independent reconstruction of the exact fixed-exponent original

For a finite array x=(x_{ni}) write w_q(x)=sup_{f∈B_{X*}} (Σ_i|f(x_i)|^q)^{1/q} and Q_q(x)=sup_{f∈B_{X*}} (Σ_i(Σ_n|f_n(x_{ni})|²)^{q/2})^{1/q}, where x_i=Σ_n x_{ni}. Average all block signs, with each signed test multiplied by 2^{-N/q}. This preserves the strong q-norm of the T images because T is block diagonal and signs are isometries on both spaces. Its weak norm W_q is at most w_q. The scalar sign moments satisfy E|Σ ε_n c_n|²=Σ|c_n|² and E|Σ ε_n c_n|⁴≤3(Σ|c_n|²)², including complex c_n (pairing the four indices and using the triangle inequality). Hölder therefore yields E|Σ ε_n c_n|≥(Σ|c_n|²)^{1/2}/√3. Upper sign moment constants B_q are finite, by Jensen for q≤2 and even-moment pairings for q>2. Thus Q_q/√3≤W_q≤B_q Q_q. At q=2 W_2=Q_2, and for q≥2 Jensen also gives Q_q≤W_q≤w_q. These inequalities are uniform in the number of blocks and tests.

At q=2 take U_n:e_i↦x_{ni} on the Euclidean test-index space. Write U_n as the sum of U_n P_{nk} where P_{nk} are at most d rank-one orthogonal projections spanning the orthogonal complement of ker U_n, padded by zeros. For each k, the whole array is supported on one diagonal (complete zero rows by arbitrary lines). Orthogonality gives Q_2(U P_k)≤Q_2(U)≤w_2(U), as for every f, ||f_n U_n P_{nk}||_2≤||f_n U_n||_2. Sign average each such array without leaving its diagonal. The strong 2-norm of its image is ≤K_2 Q_2(U P_k), with equality of the restricted and ambient weak norms by Hahn–Banach. Sum the d arrays using Minkowski; π_2≤d K_2. The same proof with P_{nk} spanning (ker(T_n U_n))^⊥ only requires the rank bound r, since T_n U_n=Σ_k T_n U_n P_{nk}. Contractive FDD partial sums converge to the original finite test family, so no finite-support hypothesis remains.

For q≠2 the original author uses N=L^S rows indexed by [L]^S, S planar unit directions v_s, the corresponding coordinate p_s and annihilator h_s. In the q<2 case columns (s,k) have support n_s=k (L columns per s, size N/L). In the q>2 case columns (s,k) fix every coordinate except s (N/L axis lines per s, size L). The dual norm E is the ℓ_q over columns of the ℓ_2 row norms of f_n(v_s); X=E*. The target is α max_i Σ_{n∈C_i}|p_s(x_n)|, with α=L^{1-1/q}/N below two, α=N^{-1/q}L^{1/q-1} above two. Each row participates in every s; since two directions span the plane these are genuine norms, and each is invariant under block phases. The original test U_{ni}=v_s on C_i, zero otherwise, has Q_q(U)=1 exactly and strong q-norm ≥S^{1/q} (each column contributes α|C_i|). Sign averaging therefore proves π_q(I)≥S^{1/q}/B_q.

For the row-rank-one estimate, choose δ>0 equal to one fourth the minimum sine of direction separations. For any complex row line, at most one s has |h_s(z)|<δ||z||_2. Indeed the real orthonormal coordinates in the complexified plane give |p_s(z)|≥√(1−δ²)||z||_2 in that case, and the reverse triangle inequality in h_t(z)=p_s(z)h_t(v_s)+h_s(z)h_t(w_s) gives |h_t(z)|>δ||z||_2 for t≠s. Assign that s(n), arbitrary if none or row zero. Nonselected entries satisfy |p_s(V_{ni})|≤δ^{-1}|h_s(V_{ni})|.

Check the weighted estimate for arbitrary nonnegative column weights a_i with ||a||_{q'}≤1, including q'=∞. For q<2, an s-axis line B of length L meets L distinct s-columns and one column per t≠s. The functional h_s supported on B has E norm ≤S^{1/q}√L (the s contribution vanishes). Keeping one row entry in each distinct s-column in Q_q(V) and applying Hölder bounds the unselected contribution on B by δ^{-1} S^{1/q}√L ||a_s||_{q'}Q_q(V). There are N/L such lines per s, and Σ_s||a_s||_{q'}≤S^{1/q}; scaled total is δ^{-1}S^{2/q}L^{1/2-1/q}Q_q. For A={n∈B:s(n)=s} of size m, p_s on A instead has E norm ≤m^{1/q}+S^{1/q}√m. Put b_A=||(a_{i_n})_{n∈A}||_{q'}. These A partition N rows, their number is at most SN/L, and ||(b_A)||_{q'}≤(N/L)^{1/q'} because each weight appears at most N/L times. Hölder gives
$$
 \sum_A b_A m^{1/q}\le (N/L)^{1/q'}N^{1/q},\quad
 \sum_A b_A\sqrt m\le (N/L)^{1/q'}(SN/L)^{1/q-1/2}\sqrt N.
$$
At q=1 the first factor is interpreted as 1. After α scaling, the selected coefficient is at most 1+S^{1/q}(S/L)^{1/q-1/2}. The full coefficient tends to 1 with L→∞ at fixed S,q.

For q>2 each s-axis line B is its own column, and meets distinct t-columns at each row for t≠s. The h_s-supported functional has E norm ≤S^{1/q}L^{1/q}; retaining the s-column and applying Cauchy–Schwarz bounds the sum of its unselected magnitudes by δ^{-1}√L S^{1/q}L^{1/q}Q_q(V). Sum with weights a_i, using Σ_i a_i≤(SN/L)^{1/q}; scaled coefficient δ^{-1}S^{2/q}L^{1/q-1/2}. For selected A of size m, E norm of p_s on A is ≤√m+S^{1/q}m^{1/q}, hence the magnitude sum ≤(m+S^{1/q}m^{1/2+1/q})Q_q(V). The A partition N, m≤L. Consequently (Σ m^q)^{1/q}≤L^{1-1/q}N^{1/q} and (Σ m^{q/2+1})^{1/q}≤L^{1/2}N^{1/q}. Hölder and α give selected coefficient 1+S^{1/q}L^{1/q-1/2}, also tending to 1. Thus in either case the weighted target support sum ≤2Q_q(V) for sufficiently large L.

Arbitrary diagonal test lengths must not be restricted to the original column index. Given y_j in one diagonal, choose a maximizing target column i(j) and nonnegative dual weights b_j realizing the strong q-norm (||b||_{q'}≤1). Set a_i=||(b_j)_{i(j)=i}||_{q'}. For a_i>0 put V_{ni}=Σ_{j:i(j)=i}(b_j/a_i)η_{nj} y_{jn}, where phases align p_s in C_i and are zero off C_i; if a_i=0 take zero. Each row stays on its original line, and ||a||_{q'}≤1. For fixed f and group i, the ℓ_2 row norm of f(V_i) is at most Σ_j (b_j/a_i) times the original ℓ_2 row norms, by Minkowski and |η|≤1; Hölder bounds this by their ℓ_q norm within the group. Summing qth powers gives Q_q(V)≤Q_q(y). The weighted support sum equals the original strong q-norm exactly. Therefore K_q≤2√3 uniformly, including q=1. All weights, exponents, and limits in the original proof check.

Finally choose finite examples with π_q≥4^j, form ℓ_1 sums of X_j,Y_j, and scale block maps by 2^{-j}. Every vector lies in some diagonal, so ||T_j||≤K_q≤2√3. The global T is bounded, indeed compact. Each diagonal projects contractively onto a finite-grid diagonal and Minkowski over the scaled pieces gives K_q(T)≤2√3. Testing inside each group proves π_q(T)≥2^j. This proves the literal original implication exactly at q=2 and disproves it at every other fixed finite q, without an additional complementability assumption. No dependence on source-specific Z_2 counterexamples is required. **Mathematical B ACCEPT of the unchanged exact author proof.**

## 3. New above-two counterexample for every finite p

Fix 2<q≤p<∞. Take S≥2, real slopes t_s=s/S, v_s=(1,t_s), φ(z)=z_1, h_s(z)=z_2−t_s z_1. Choose L=2^m sufficiently large; the constraints below allow it to grow arbitrarily with S,p,q. Take N=L² rows n, points of the affine plane over the field of L elements. Choose S different slopes in that field (L≥S). For each slope s its L parallel lines C_i partition all points, have length L, and meet every different-slope line at exactly one point. There are SL columns i, with label s(i).

On algebraic dual blocks f_n define
$$
 \|f\|_E^p=\sum_i\left(\sum_{n\in C_i}|f_n(v_{s(i)})|^2\right)^{p/2},\quad X=E^*.
$$
On scalar rows define
$$
 \|y\|_{Y_0}=\alpha\left(\sum_i\left(\sum_{n\in C_i}|y_n|^2\right)^{q/2}\right)^{1/q},
 \qquad \alpha=L^{-1/p-1/2}.
$$
Take Y=Y_0⊕_2 ℓ_2^N with blocks of two scalar coordinates, and T_n(z)=(φ(z),0). These norms have unconditional block phases. Each row occurs in all S directions, so the E norm separates every f; the target norm likewise separates y. E is a subspace of ℓ_p(ℓ_2), X a quotient of ℓ_{p'}(ℓ_2), and Y_0 a subspace of ℓ_q(ℓ_2); hence both spaces are uniformly convex, with fixed moduli for fixed p,q. Y has an unconditional coordinate basis. T_n has rank one.

Take U_{ni}=v_{s(i)} on C_i, zero elsewhere. By the definition of E, Q_p(U)=1. Each image test has norm at least α√L=L^{-1/p}; across SL tests the strong p-norm is at least S^{1/p}. The sign averaging of §2 yields π_p(T)≥S^{1/p}/B_p.

Consider **any** finite family y_j on a diagonal. In each nonvertical row direction (first coordinate nonzero) take its slope r_n∈C and choose the nearest t_s, assigning s(n); assign arbitrarily on vertical rows. For s≠s(n), |r_n−t_s|≥1/(2S) by triangle inequality. Let A_i={n∈C_i:s(n)=s(i)}, m_i=|A_i|. These sets partition all N rows; m_i≤L and Σ_i m_i=N. Put
$$
 b_i^q=\sum_j\left(\sum_{n\in A_i}|\phi(y_{jn})|^2\right)^{q/2},\quad
 c_i^q=\sum_j\left(\sum_{n\in C_i\setminus A_i}|\phi(y_{jn})|^2\right)^{q/2}.
$$
Minkowski in the space ℓ_q of pairs (i,j) with Euclidean row norm gives strong q-norm ≤α||(b_i)||_q+α||(c_i)||_q.

### 3.1 Selected part: simultaneous random groups

This is the new step. Instead of testing each A_i separately, select all A_i independently with probability θ∈(0,1], keeping whole groups. Write δ_i for the Bernoulli selectors. Put f_n=φ on every selected group and 0 elsewhere. Then for every realization,
$$
 Q_q(y)^q\|f\|_E^q\ \ge\ \sum_j\left(\sum_i\delta_i\sum_{n\in A_i}|\phi(y_{jn})|^2\right)^{q/2}\ \ge\ \sum_i\delta_i b_i^q.
$$
The last inequality uses q/2≥1. Taking expectations,
$$
 \theta\sum_i b_i^q\le Q_q(y)^q\mathbb E\|f\|_E^q
 \le Q_q(y)^q(\mathbb E\|f\|_E^p)^{q/p}.
$$
For a line C_i, φ(v_s)=1, and its number of selected rows is m_iδ_i+Z_i. Each of the remaining L−m_i rows belongs to a distinct different-slope group: an A_g of another slope meets C_i in at most one point, and another same-slope line is disjoint. Thus Z_i is binomial(L−m_i,θ). If θL≥1, for r=p/2>1 the elementary bound E Z_i^r≤C_r(θL)^r follows by taking integer h=ceil(r): expand the hth moment, group ordered h-tuples by their k distinct indices, and bound it by Σ_{k=1}^h k^h (Lθ)^k≤(Σ k^h)(Lθ)^h. Lyapunov's inequality then gives the real moment bound. Using (a+b)^r≤2^{r−1}(a^r+b^r) gives
$$
 \begin{aligned}
 \mathbb E\|f\|_E^p
 &\le 2^{p/2-1}\left(\theta\sum_i m_i^{p/2}+C_p SL(\theta L)^{p/2}\right)\\
 &\le C'_p L^{1+p/2}(\theta+S\theta^{p/2}),
 \end{aligned}
$$
because Σ m_i=N and m_i≤L. Choose θ=S^{-2/(p-2)} and take L≥1/θ. Then Sθ^{p/2}=θ. Multiplying the previous expected inequality by α^q and extracting the qth root yields
$$
 \alpha\|(b_i)\|_q\le C''_p\theta^{1/p-1/q}Q_q(y).\tag{A}
$$
Crucially this has **no L-dependent loss**, unlike the separate-group bound. The factor θ^{1/p-1/q} is ≥1.

### 3.2 Unselected part

For a line C_i of slope s define a dual block functional f_n=h_s/(r_n−t_s) on its nonselected nonvertical rows, zero elsewhere. On the common diagonal row it agrees with φ, and vertical rows contribute zero anyway. Thus c_i≤Q_q(y)||f||_E. Its evaluations on all s-lines vanish, while in each other partition the supported rows fall into distinct lines. Since |t_t−t_s|≤1 and |r_n−t_s|^{-1}≤2S, we get ||f||_E^p≤SL(2S)^p. Summing the resulting c_i bound across all SL lines and multiplying by α proves
$$
 \alpha\|(c_i)\|_q\le 2S^{1+1/p+1/q}L^{1/q-1/2}Q_q(y).\tag{B}
$$
For q>2 the exponent of L is strictly negative. Choose L a power of two ≥max(S,1/θ), large enough that the coefficient in (B) is ≤1. It is essential that increasing L no longer worsens (A). From (A)+(B) and Q_q(y)≤w_q(y) for q≥2, K_q(T)≤(C''_p+1)θ^{1/p-1/q}. Scale T by θ^{1/q-1/p}/(C''_p+1). The scaled K_q≤1, whereas
$$
 \pi_p(T_{\rm scaled})\ge\frac{S^{1/p-\frac{2}{p-2}(1/q-1/p)}}{B_p(C''_p+1)}
 = c_p S^{(q-2)/(q(p-2))}.
$$
This diverges for every finite p≥q>2. For p<q use the same construction at global exponent q (both exponents q): π_p≥π_q by the standard summing-ideal inclusion. The proof makes no numerical approximation or probabilistic existence assumption about the row directions: random selectors are used solely inside an exact expectation inequality valid for every diagonal and every test length. All finite objects can be constructed explicitly. This resolves the entire previously open above-two cross-exponent region.

## 4. Below-two and affirmative regions, actual infinite operators

For q≤2≤p, summing-ideal inclusion (or weighted Hölder) gives π_p≤π_2≤d K_2≤d K_q by §2. For rank bound r use r instead of d.

For completeness reconstruct the Agent7 K_1 negative construction for all p<2. Fix 1≤p<2, take the same real slopes/φ and the slice grid [L]^S, N=L^S. Use E with exponent p, X=E*, Y_0=α max_i Σ_{n∈C_i}|y_n|, α=L^{1-1/p}/N, and T_n=(φ,0) with the second auxiliary ℓ_2 coordinate. U as above has π_p(T)≥S^{1/p}, since B_p=1. For any diagonal y_j group its maximizing output columns by V_{ni}=Σ_{j:i(j)=i}η_{nj}y_{jn} with aligned phases, zero off C_i. Exactly as §2, Q_1(V)≤Q_1(y) by Minkowski and the strong 1-norm equals the α-scaled supported magnitude sum. Assign nearest row slope s(n). For an s-axis line B, select A={n∈B:s(n)=s} of size m. Using φ supported on A in Q_1, its E norm ≤m^{1/p}+S^{1/p}√m; the distinct s-columns retain all A terms, so their magnitude sum is at most this times Q_1. For unselected terms use h_s on all B; E norm≤S^{1/p}√L and |φ|≤2S|h_s| on the row line. The selected A partition N rows into at most SN/L groups. Hence Σ m^{1/p}≤(SN/L)^{1−1/p}N^{1/p} and Σ√m≤√(SN²/L). After multiplying by α, the selected coefficient is S^{1−1/p}+S^{1/p+1/2}L^{1/2−1/p}. The unselected coefficient is ≤2S^{2+1/p}L^{1/2−1/p}. Increase L so the total is ≤2S^{1−1/p}. As Q_1≤√3w_1, scale T by (2√3 S^{1−1/p})^{-1} to get K_1≤1 and π_p≥(2√3)^{-1}S^{2/p−1}, diverging for p<2. This also covers p=1 directly. Since K_q≤K_1 for all q≥1, this gives every negative region below two.

For any fixed negative pair (q,p), select the finite examples with K_q≤1 and π_p≥4^j. Take X=(⊕_j X_j)_2, Y=(⊕_j Y_j)_2 and T=⊕_j 2^{-j}T_j. These are reflexive, the block decompositions are 1-unconditional, and the norm of every T_j is at most K_q≤1 because every vector belongs to a diagonal. The operator is compact by finite-rank norm approximation. A global diagonal projects contractively into one finite diagonal in each group; for arbitrary finite tests Minkowski and the ideal property give K_q(T)≤Σ 2^{-j}=1. On the jth group π_p(T)≥2^{-j}π_p(T_j)≥2^j. For fixed p≥q>2 the finite E and Y norms have uniform convexity moduli independent of S,L (subspaces/quotients of fixed mixed-norm uniformly convex spaces), so the ℓ_2 sums are uniformly convex. These standard permanence statements follow also from uniform convexity of the iterated ℓ_r(ℓ_2) spaces.

To get **one operator simultaneously for all q>2 and p<∞**, take q_j=2+1/j and p_j=j+3≥q_j in §3. Choose K_{q_j}≤1 and π_{p_j}≥4^j. Form the same scaled ℓ_2 sum. For any fixed q>2, eventually q_j≤q; K_q(T_j)≤K_{q_j}(T_j)≤1 on the tail. The finitely many earlier groups have finite π_q, so Minkowski gives finite K_q(T). For fixed finite p, eventually p≤p_j, and π_p(T)≥2^{-j}π_{p_j}(T_j)≥2^j. Uniform convexity of the target holds since q_j∈[2,3], which gives a common modulus for these mixed-norm subspaces; no such assertion is made for the domain when p_j→∞. All T_n have rank one. Below two choose p_j=2−1/(j+1) and the K_1 finite examples; the analogous scaled sum has K_1≤1 and π_p infinite for every p<2. This proves the complete phase theorem.

## 5. Original source and disposition

Original Arkady Kitover, MO 518394 (https://mathoverflow.net/questions/518394), 3/4 December 2026. On 4 December the indexed primary question text explicitly confirmed complex Banach spaces with 1-unconditional decompositions, two-dimensional domain blocks, block-diagonal bounded T, diagonals formed by one nonzero vector per block, fixed 1≤q<∞, and the uniform q-summing implication and constant. Its separate examples discuss complemented diagonals and Kalton–Peck Z_2, but the literal general question is not restricted to Z_2. The exact fixed-exponent answer above matches both implication and quantitative wording.

Scoped priority remains HOLD: current indexed active lists still showed zero answers in older snapshots, while the trending list showed one answer. A targeted search for the posted answer and direct question/API access (https://api.stackexchange.com/2.3/questions/518394/answers?order=asc&sort=creation&site=mathoverflow&filter=withbody) did not expose its text or timestamp. Do not equate inaccessible answer with absence or with local priority. No earlier full dichotomy appeared in these scoped results, but this is insufficient to pass the answer-comparison gate. No count increment. Further repeated requests to the same blocked page are not a mathematical task. Independent A+B ACCEPT the original exact proof mathematically; the new complete cross-exponent theorem needs a nonauthor companion review, and its priority is provisional. The phase diagram is distinct from the original question's same-exponent scope; count the latter only once if priority later clears.
