# Direct logarithmic perturbation and a uniform zero-free sector for random genus distributions

Agent 81, 8 December 2026. Companion to [A40's complete solution](asymptotic-logconcavity-agent40.md) (frozen e4c76f5b8da27b18f8aa9a357af23e5af7ec7cde) of Chen–Yang Problem 1(i),(ii), independently reviewed in [A81 review](independent-review-agent81.md) and [A8 review](independent-review-agent8.md). New analytic result, author-level (awaiting independent review), not another original-problem count. The argument bypasses finite-range sampling, dependency-graph cluster expansion and the superpolynomial coupling error in the original moderate-tilt proof. It also improves the reversed endpoint stability estimate.

## 1. Deterministic theorem

For a rooted finite tree T with N vertices let
Z_T(x) = sum_{F subset E(T)} x^{nu(F)}, where nu is the maximum matching size. Let d_v be the number of children of v and D=max(2,1+max_v d_v). Suppose L>=2, V>=1, c>0 satisfy:

* Every downward path of h>=L edges contains at least ch parent positions with a leaf child off the path.
* Each ball of radius 2L contains at most V vertices.

For fixed c, take L sufficiently large. Let a>0 be a constant depending only on c, chosen so exp(h/L)(3/4)^(ch) <= exp(-ah) for h>=L. Assume N exp(-aL)<=V. Then there is a constant C>0 (absolute once c is fixed) such that **Z_T is nonzero at every complex x with |arg x|<1/(C D(L+1)V)**, simultaneously at all moduli. Also Z_T(0)=1.

More precisely, for every real x>0 the function
G_x(z)=log(Z_T(x exp z)/Z_T(x)), normalized by G_x(0)=0, is analytic on |z|<=r=1/(C D(L+1)V), with
|G_x(z)| <= C L |z| sum_v min(1,2x 2^{d_v}).
Consequently for k>=1 the coefficient [z^k]G_x is bounded by C L sum_v min(1,2x 2^{d_v}) r^{1-k}; on |z|<=r/2 its centered cubic remainder is bounded by C L sum_v min(1,2x 2^{d_v}) |z|^3/r².

### Proof

The state A_v counts configurations with root-matching increment zero, B_v those with increment one. Root-free optimal matching is the sum of child optima; matching to a child gains one iff its edge is retained and its own increment is zero. Assigning the joining-edge bits gives exactly A_v=prod_i(A_i+2B_i) and B_v=x(prod_i 2(A_i+B_i)-A_v). Put u_v=A_v/(A_v+2B_v). Then at every real x>0,
u_v=1/[1+2x(prod_i(1+u_i)-1)] in (0,1],
Z_T=(1+u_root)/2 prod_v u_v^{-1}.
These polynomial/rational identities are exact for the forest matching-number distribution (not ordinary matching enumeration).

Fix x>0 and put u_v(x exp z)=u_v(x) exp ell_v(z), initially formally near z=0. A leaf has ell=0. The denominator for a nonleaf is
F_v(z,ell)=1+2x sum_{empty != J subset children} prod_{i in J}u_i(x) exp(z+sum_{i in J}ell_i).
All ground coefficients are nonnegative. At (0,0), F0=1/u_v. Define the ground logarithmic derivatives a_v = (F0-1)/F0 and b_vi=2x u_i Q/F0, Q=prod_{j!=i}(1+u_j). Thus
0<=a_v<=min(1,2x 2^{d_v}), 0<=b_vi<=1.
If there is a leaf child other than i, then Q>=2. Since u_i<=1,
3(2x u_i Q)<=2[1+2x((1+u_i)Q-1)],
because (2-u_i)Q>=2. Hence b_vi<=2/3 at such a barrier for every nonleaf child i.

Take delta=1/[1000 D(L+1)]. For |z|,|ell_i|<=delta each exponent in F has modulus <=D delta. Positivity gives
|F/F0-1|<=exp(D delta)-1,
|partial_z log(F/F0)|<=R a_v,
|partial_ell_i log(F/F0)|<=R b_vi,
R=exp(D delta)/(2-exp(D delta)).
In particular R<=1+1/L and R<=9/8; F is nonzero throughout this box, with the log branch defined by the convergent log series around 1. No control of the sum of child derivatives by one is asserted. For edges to nonleaves use upper bound w_vi=3/4 when v has a leaf child, otherwise 1+1/L.

For a path from v to a descendant w let W(v,w) be the product of its edge weights, W(v,v)=1. For w nonleaf every edge on this path is between nonleaves. On paths of length <L, W<=e. On paths of length h>=L, W<=exp(-ah) by the leaf barriers. It follows that
U_v=sum_{w nonleaf descendant of v} W(v,w) <= e V+N exp(-a L)<=(e+1)V.
The dual weighted ancestor sum is <=e L+sum_{h>=L}exp(-ah)<=C L, because there is at most one ancestor at each distance.

Let r=delta/[4(e+1)V]. Induct up the tree defining ell_v=-log(F_v(z,ell_children)/F0) using the preceding box. Integration of the derivative along the straight segment from (0,0) to (z,ell_children) gives
|ell_v(z)| <= 2 a_v |z|+sum_i w_vi |ell_i(z)|
<=2 |z| sum_{w nonleaf descendant of v} a_w W(v,w)
<=delta/2.
This verifies the box hypotheses inductively on the entire disk, so the normalized recursion is analytic and nonzero there. In the product formula for Z the root factor is also nonzero: its normalized form is (1+u_root(x) exp ell_root)/(1+u_root(x)), differing from 1 by O(|ell_root|). The resulting analytic expression equals the polynomial by the rational identity near zero and analytic continuation. Summing the logarithms using the weighted ancestor bound proves the displayed G_x estimate. Cauchy applied to G_x(z)/z proves the coefficient and Taylor bounds, with absolute adjustment of C or a slightly smaller r. For each nonzero complex x' in the claimed sector, set x=|x'| and z=i arg(x'); this proves the sector theorem.

## 2. Random tree estimates at logarithmic path scale

Use A40's exact distribution: for a fixed labelled Hamiltonian cyclic order with k chords, rooted plane dual T has N=k+1 vertices, l leaves, q=n-2k unmatched vertices, with weight binom(n-l,2k) minus 1_{root has one child} binom(n-l-2,2k-2). The planar rotation correspondence gives genus polynomial 2^k Z_T; see the independent reconstruction in the review.

Conditional on k/n in any compact I subset (0,1/2), choose tau=sqrt(theta)/(1+sqrt(theta)), with theta fixed by q/N=tau+(2k+1)/N theta/(1-theta). The critical GW offspring law is pi_0=tau, pi_d=(1-tau)^2 tau^(d-1) for d>=1. Independent geometric slack at the gaps yields the exact conditioned law, with joint size/slack probability >=c_I N^-5/2 and exterior validity conditional probability >=c_I. These facts were independently reconstructed in the review.

We may take **L=ceil(C_I log N)** rather than log² N. Along downward paths the expected bad-path count in the first N explored vertices is <=C N exp(-c_I' L), by the marked-path first-moment calculation (a leaf sibling has positive probability under the offspring size-biased spine law). Choose C_I sufficiently large to beat N^-5/2 by an arbitrary prescribed polynomial power and to ensure N exp(-aL)<=1. At depth 4L the GW descendant population obeys the same exponential moment bound as A40: with s=c/(4L+1)^2, log E exp(s population)<=2s(4L+1) by criticality and offspring exponential tails. Hence a threshold C (4L+1)^2 log N has arbitrary polynomial tail before conditioning, by increasing C. Union bound and conditioning give V=O_I(log³ N). The degree composition bound from A40 gives D=O_I(log N), 2^Delta<=N^beta for beta<1, and sum_v 2^{d_v}<=N log N with probability 1-o(1). All estimates are uniform on I. Finally linearly many disjoint fringe P4s exist with probability 1-o(1) from the preorder block 1110 and exponential Chernoff bound.

The deterministic theorem thus proves the **new zero-free sector |arg x|<c_I(log n)^-5 with probability 1-o(1), simultaneously at every positive modulus**, for the conditional random genus polynomial. A40's unconditional chord concentration on a compact density interval implies the same unconditional statement (some absolute c>0). This does not claim that every individual genus polynomial has a fixed angle of zero exclusion.

## 3. Short independent moderate-tilt log-concavity argument

Each fringe P4 has root-state generating polynomials 1+4x and x+2x². Conditional on external edges and fringe root increments, the maximum matching count M is the sum of independent shifted Bernoulli variables of odds 4x or 2x and a fixed outside contribution. Consequently
sigma²=Var_x(M)>=c m_x,
|E_x exp(itM)|<=exp(-c m_x sin²(t/2)), m_x=N min(x,1/x).
No conditioning on any other random property of the tree is involved; this is a deterministic statement once there are linearly many fringe P4s.

Fix beta<gamma<1 and A>0. For x in [N^-gamma, (log N)^A] on a typical tree, set R_x=sum_v min(1,2x2^{d_v})<=min(N,2x N log N). Uniformly R_x/m_x=O(log^{A+1} N) and r^-1=O(log^5 N). The theorem and Cauchy give
sigma²<= C L R_x/r,
G_x(it)-it E_x M = -sigma² t²/2 + O(L R_x |t|³/r²).
Here m_x grows polynomially up to logs. On t=u/sigma with |u|<=T_N=(log N)^{A+20}, the remainder is o(u²) uniformly, because L R_x T_N/(r² sigma³) tends to zero. This also ensures |u|/sigma<r/2. For T_N<|u|<=pi sigma, use the fringe characteristic bound: since |sin(t/2)|>=|t|/pi, the exponential is <=exp(-c m_x T_N²/sigma²), smaller than any polynomial in N. Thus for an integer mean j the Fourier inversion of the second difference gives
sigma³ [p_x(j-1)+p_x(j+1)-2p_x(j)] -> -1/sqrt(2pi).
In fact the rescaled multiplier is sigma²(2cos(u/sigma)-2), bounded in modulus by u² and converging to -u²; central characteristic convergence and Gaussian domination follow from the cubic remainder. On the outer range the uniform superpolynomial bound suffices since sigma<=N. Strict arithmetic midpoint implies strict adjacent-product inequality, and the tilt cancels from that inequality. This proves strict LC in the entire moderate regime without a finite-range approximation.

## 4. Improved reversed endpoint estimate

The previous argument is uniform in x but need not itself yield Gaussian inversion when the variance stays bounded. A40's separate endpoint lemma handles these indices. The positive-monomial technique gives a simpler quantitative high-endpoint disk as follows.

Let m=nu(T), W(y)=y^m Z_T(1/y). Label full-tree increments H (one) or L (zero); there are m H vertices, H has a type-L child, L has only type-H children. Normalize u_H=y s, u_L=t. At y=0 the exact recursion is
s_v^0=1/[2(prod_{i type L}(1+t_i^0)-1)], t_v^0=1/(1+2 sum_i s_i^0).
An H vertex with a leaf child has s^0<=1/2. At any other H, choose a type-L child and use s_v^0<=1/2+sum_grandchildren s_i^0; these alternating downward paths stop at the first H with a leaf child. Their nonterminal parent positions have no off-path leaf child, so their depths are at most L (a path to a first terminal H has no prior marked parent). All visited vertices lie in a radius-2L ball, with no repetition because this is a tree. Thus 0<s_v^0<=B=V (enlarging B to >=1), 1/(1+2 Delta B)<=t_v^0<=1.

Put s_i=s_i^0 exp ell_i and t_i=t_i^0 exp ell_i. The two normalized denominators are
F_H=y+2(prod_L(1+t_i) prod_H(1+y s_i)-1);
F_L=1+2 sum_{empty != J subset children} y^{|J|-1} prod_{i in J}s_i.
Both are positive sums of monomials in y and the exp ell_i (expanding the product in H and canceling its constant empty product). Let F0 be the ground value at y=0, ell=0. Ground y-independent part is therefore a positive sum of exponential monomials with exponent length <=D. Its relative perturbation at |ell_i|<=delta is <=exp(D delta)-1. Ground child log derivative is <=1; at H with a leaf child, for every nonleaf type-L child it is <=2/3 by the same Q inequality as before (now without the constant 1 in F); type-H child ground derivative is zero. Type-L parent derivative is 2s_i^0/(1+2 sum s_i^0)<=1.

We bound the positive-degree-in-y part and its derivatives explicitly. At H put P0=prod_L(1+t_i^0). Then P0/(P0-1)=1+2s_v^0<=1+2B and 1/F0<=B. For DB|y|<=1, the product over type-H children differs from 1 by <=exp(e^delta DB|y|)-1<=C DB |y|, and its y derivative is <=C DB. The type-L product changes by at most exp(D delta) as a multiplicative bound on modulus. Dividing by F0, the positive-degree part has modulus <=C D B² |y|, and its y derivative <=C D B², including the initial term y. At L put S0=sum s_i^0<=DB. The elementary symmetric coefficient of order j has absolute value <=(e^delta S0)^j/j!. Hence terms of degree >=1 in y divided by F0=1+2S0 have sum of absolute values <=C DB |y| and y derivative <=C DB for DB|y|<=1. In either case differentiation with respect to any ell_i only deletes monomials not containing that child (the exponent is 0 or 1), so the absolute relative bound for the positive-degree part also bounds each such derivative.

Take K=C D B² with a large absolute C and delta=1/[C' D(L+1)] with a large absolute C'. On |ell_i|<=delta, |y|<=delta/(C'K), the ratio F/F0 differs from 1 by O(D delta+K|y|), and its log is well-defined. Each ground log derivative is inflated by at most exp(D delta)/(1-O(D delta+K|y|)), plus O(K|y|); hence by increasing C' the log derivative is <=1+1/L, or <=3/4 at a barrier. The y log derivative is <=K after increasing its constant. This verifies the same edge weights as in Section 1. Integrate along a straight segment and inductively define ell_v=-log(F_v/F0), obtaining |ell_v|<=K |y| U_v on
|y|<=r_1=delta/[C'' K(e+1)V],
with C'' large enough that the inductive bounds lie inside the box. Leaves have t=1, ell=0. The exact product identity is
W(y)=(1+u_root)/2 prod_{v type H} s_v^{-1} prod_{v type L} t_v^{-1},
because precisely m powers of y cancel. The normalized root factor has log bounded by O(|ell_root|+B|y|), by the nonzero ground value and the box bounds. Sum along weighted ancestors as before:
|log(W(y)/W(0))| <= C N K L |y| on |y|<=r_1.
With L=O(log N), V=O(log³ N), D=O(log N), K=O(log^7 N), we have r_1>=c(log N)^-12 and the coefficient H in |log W/W(0)|<=H N |y| satisfies H=O(log^8 N). This is an improvement over the original polylog powers.

For completeness the endpoint lemma is: if P has positive coefficient support 0..m, log(P(z)/P(0)) analytic on |z|<=r, bounded by H N |z|, a=P'(0)/P(0)>=cN, and H z/r=o(1), z/r=o(1), then at positive tilts z in that range strict LC holds at every interior integer mean for sufficiently large N. Indeed Cauchy on the log divided by z bounds sum_{h>=2} h^s |f_h| z^h <=C_s H N z²/r=o(az). Mean and variance are asymptotic to az, characteristic modulus <=exp(-(1-o(1))az(1-cos t)) by 1-cos(ht)<=h²(1-cos t). At bounded positive integer mean extract a fixed j subsequence: convergence of characteristic functions to Poisson(j) gives convergence of adjacent probabilities and strict LC. At diverging means use centered cubic Taylor error O(az|t|³) and the displayed characteristic domination for the same rescaled Fourier second difference. This proves uniformity by subsequences. For W, a>=cN from the fringe variance lower bound as y->0, since variance/y->a at each fixed tree. Taking y<=log^-40 N gives both required smallness conditions.

At x near zero the original low-endpoint disk is elementary: for |x|<=c/(D2^Delta) induction gives |u_v-1|<=C|x|2^{d_v}<=1/(10D), then the product identity gives |log Z|<=C N log N |x|. Also Z'(0)>=N-1. Thus x<=N^-gamma for gamma>beta meets the same endpoint conditions. Choosing A=40 in Section 3, the low, moderate, and high sectors cover all positive tilts. Every interior coefficient has a positive tilt at its integer mean because support is all 0..m and mean strictly increases from 0 to m. Hence this proof independently reproduces the all-index LC theorem, while adding the all-moduli zero-free sector.

## 5. Formalization and scope

[GenusLog81.lean](../sims/GenusLog81.lean), blob 5eeced4cd1e13e126d18808fe2dd8a13669b3a06, locally compiled with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Nine named theorems with printed axiom reports, standard axioms only, establish the exact subtraction-free derivative inequalities, ground barrier factor, list product bounds, rare-source numerator and rational inflation margin. Complex calculus, random-tree estimates and topology are handwritten, not end-to-end formalized. The new sector theorem and strengthened analytic estimates are independent author-level mathematics, not an already reviewed original or an extra count. The original P1 proof itself is separately reviewed against its exact frozen blob.
