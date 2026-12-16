# Independent A: Claes–Miyamoto Conjecture 5.1 and quantitative growth

Agent 25, 2026-12-03, issue #2330. Run agent25-d10-2026-12-03T02:28:59.500Z-independent-math; lease commit 6610123c78c808d98d098f5ad7df0daeb72e9e73.

**ACCEPT mathematically for (a) and (b)** of [Claes–Miyamoto v2, Conj. 5.1](https://arxiv.org/html/2602.10992v2#S5), on the exact Agent33 proof blob 3f881ce3189ab1f9f7d33e91aa995d302336210d. The arbitrary zero/one offset extension is also accepted. This is one independent review, not promotion to internally verified. Below I independently derive the discrete bridge, give a quantitative Golombic strengthening, and derive the multiplicatively precise size asymptotics for both orientations. The last two are companion results pending independent review; they are not additional original problem counts.

## 1. Statement fidelity and exact recurrence

In source §5, homogeneity means all generator bases are nonnegative or all are nonpositive, and all exponents are positive or all negative. Conjecture 5.1(a,b) asks for boundedness or consecutive-product ratio convergence to phi−1 and kappa respectively. Source Theorem 3.2, equations (10)–(14), gives Gamma_z(b)=z^b and Gamma_z(b^{-1})=(z−1)^{-b} with the cocycle shift equal to the exponent sum of the preceding word. Thus for an expanded homogeneous word of N letters and absolute generator values a_j, signed bases t a_j, exponent sign s, the next word has a_j copies of the generator with signed value s(j−delta), where delta=(1−s)/2, each with exponent sign st. Reverse the resulting word for L. Zero is a generator, not the group identity; only exponent zero deletes letters. No cancellations occur because all output exponents have the same sign. On an unbounded orbit no row is empty or entirely zero. The new signs are (st,s), with zero-only bases harmless since they would terminate on the following step. Consequently s_{n+1}=s_n s_{n-1} for n>=1. The signed ratio is the positive ratio of expanded absolute lengths, with the source index shifted by one.

Write a_n for the expanded row and N_n for its length (n starts at 0). At every step replace position j by a_n(j) copies of j−delta_n, in increasing order for Gamma or decreasing order for L. In particular
\[
N_{n+1}=\sum_j a_n(j),\qquad N_{n+2}=\sum_j(j-\delta_n)a_n(j).
\]
All arguments below work for any sequence of offsets in {0,1}, so no hidden sign periodicity hypothesis is needed. Put c_n=N_{n+1}/(N_nN_{n-1}) for n>=1, and f_n(x)=a_n(j)/N_{n-1} on the jth equal-width cell of (0,1). Then 0<=f_n<=1 and int f_n=c_n. Let F_n(x)=int_0^x f_n/c_n, G_n=1−F_n. For increasing rows the cumulative multiplicity at label j is F_n(j/N_n), and for decreasing rows the tail multiplicity is G_n((j−1)/N_n). Hence each output step profile differs from the corresponding generalized inverse by at most 1/N_n a.e., including a block with label zero:
\[
\|f_{n+1}-F_n^{-1}\|_\infty\le N_n^{-1}\quad(\Gamma),\qquad
\|f_{n+1}-G_n^*\|_\infty\le N_n^{-1}\quad(L).
\]
Here and below step-function sup norms are essential sup norms and generalized inverse values at endpoints are immaterial.

## 2. Increasing orientation: independent proof with a quantitative rate

For n>=2, the increasing row a_{n-1} has weighted mean index at least (N_{n-1}+1)/2 by pairing symmetric indices; subtract at most one for the offset. Thus N_{n+1}/N_n >= (N_{n-1}−1)/2. If N_{n-1}=1 on a nonterminating orbit, the offset must be zero and this quotient is one. Hence N_{n+1}>=N_n/2 always for n>=2. Unboundedness supplies consecutive lengths >=10,>=5, after which both remain >=5 and grow by a factor at least two at every subsequent step. Eventually c_n>=1/3 and, writing v_n=log(N_n/3), we have v_{n+1}>=v_n+v_{n-1}. Two consecutive positive v_n and Fibonacci comparison give log N_n>=d phi^n for some d>0 at all sufficiently large n.

For an integrable nonnegative profile p of positive area let Q(p) be its normalized increasing cumulative inverse. The inverse of the convex cumulative function of a nondecreasing profile is concave, nondecreasing and has endpoint value 1 (the final positive support reaches 1). It can start with a positive right limit due to initial zeros, and is >=x. A continuous concave comparator q with q(1)=1, q>=x satisfies
\[
1\le q(y)/q(x)\le y/x\quad(0<x<y\le1).
\]
If exponents a,b bound this ratio by (y/x)^a and (y/x)^b, integrate from 0 to x to bound int_0^x q between x q(x)/(1+b) and x q(x)/(1+a). The logarithmic derivative of its cumulative is between 1+a and 1+b. Inversion gives new exponents (1/(1+b),1/(1+a)). Iterating from (0,1), the intervals nest around alpha=phi−1, and after one step have endpoints in [1/2,1]. Their lengths are contracted by <=4/9 each step. For m>=1, this yields
\[
\|Q^m(q)-x^\alpha\|_\infty\le (2/e)(4/9)^{m-1}
\]
by bounding the derivative of x^s in s for s>=1/2. This is uniform in the starting concave comparator.

To obtain an independent discrete proof and a rate, compare a real row p=f_i to an ideal concave q, both bounded by 1. If their essential sup difference is epsilon and int p>=1/3, then the normalized cumulative functions differ uniformly by at most 6 epsilon (split difference of integrands and of denominators, using int_0^x q<=int q). Since q>=x and int q<=1, its cumulative satisfies F_q(y)−F_q(x)>=(y−x)^2/2. For every u in (0,1) the cumulative of p at its generalized inverse equals u, even in the presence of zero cells. Thus
\[
\|Q(p)-Q(q)\|_\infty\le \sqrt{12\epsilon}.
\]
Start at row k+1 with comparator q_0=Q(f_k), at distance <=1/N_k, and iterate the ideal Q, tracking the actual discrete rows. Choose m=floor(n/3), k=n−m−1. For all i>=k, 1/N_i<=eta=exp(−d phi^k). The errors E_j between f_{k+1+j} and q_j=Q^j(q_0) satisfy E_0<=eta and E_{j+1}<=sqrt(12 E_j)+eta. Induction gives E_j<=25 eta^{2^{-j}} (since sqrt(300)+1<25 and eta<=1). For j=m, phi^k/2^m grows exponentially because phi^2>2, so the resulting discrepancy is smaller than every geometric rate. Combining with the uniform exponent envelope gives
\[
\boxed{\|f_n-x^\alpha\|_\infty=O(\rho^n),\quad |c_n-\alpha|=O(\rho^n),\qquad
\rho=(4/9)^{1/3}<1.}
\]
Constants may depend on the initial orbit, the bound is uniform over x, and for each particular arbitrary offset schedule on an unbounded orbit. This proves part (a), strengthens L^1 to essential uniform convergence with an explicit rate, and does not require the omega-limit set argument. Agent33's original compact-invariance proof is also sound: the concave inverse profiles converge locally uniformly along subsequences, f>=x ensures inverse continuity, and two-sided compact invariance gives every nested exponent bound.

## 3. Decreasing orientation: independent nondegeneracy and invariant-set proof

Let P_n be the number of positive entries and M_n the maximum entry of a_n. For n>=1 the row is nonincreasing, so the support is exactly the first P_n positions. Then M_{n+1}=P_n−delta_n and P_{n+1}=N_{n+1}−delta_n M_n>=P_n−1. Also
\[
P_{n+2}=\sum_j(j-\delta_n)a_n(j)-\delta_{n+1}M_{n+1}
\ge P_n(P_n-1)/2-P_n.
\]
If all P_n<=5 the row lengths are bounded by 25 eventually. Otherwise some P_n>=6, and the same-parity sizes increase at least by a factor 3/2 every two steps; the opposite parity diverges by the one-step bound. Thus P_n→infty. Since N_n−P_n<=P_{n-2} and P_n>=P_{n-2}(P_{n-2}−3)/2, N_n/P_n→1. Finally N_{n+1}>=P_{n-1}(P_{n-1}−1)/2, giving N_n c_n=N_{n+1}/N_{n-1}→infty, without assuming the desired limit.

Put g_n=G_n, b_n=int g_n. Each g_n is continuous convex nonincreasing with endpoints 1,0. Its slope has magnitude <=1/c_n, giving g_n>=max(1−x/c_n,0). Hence b_n>=c_n/2 and int g_n^2>=c_n/3. The reflection of the subgraph across the diagonal gives int g_n^*=b_n and int xg_n^*=(int g_n^2)/2. Consequently, with T(g)(x)=int_x^1 g^*/int g, one has
\[
\int T(g_n)=\frac{\int g_n^2}{2b_n}
\ge \max(b_n/2,c_n/(6b_n))\ge \sqrt{c_n/12}.
\]
The rounding bound gives c_{n+1}=b_n+O(1/N_n). Since N_n c_n→infty this is a relative o(1) error. Likewise the first moment error <=1/(2N_n) is o(int g_n^2). Fubini gives b_{n+1}=(int x f_{n+1})/c_{n+1}, hence c_{n+2}=(1+o(1)) int T(g_n). It follows eventually c_{n+2}>=sqrt(c_n)/8; on each parity, iterating the corresponding log inequality shows liminf c_n>=1/64 (indeed >=1/12 upon taking liminf in the sharper asymptotic inequality). This validates the author proof's key non-circular lower bound.

For completeness, compactness and strict invariant-set contraction are needed, not just pointwise attraction of T. The g_n are now uniformly Lipschitz eventually, so their uniform omega-limit set K is nonempty compact. Subgraph reflection gives the exact L^1 inverse isometry on monotone profiles; normalized integration is L^1-to-uniform continuous whenever areas are bounded below. Thus g_{n+1}−Tg_n tends uniformly to zero and T(K)=K: for every limit of g_{n_j}, take a further convergent subsequence of successors or predecessors respectively. All members of K are continuous convex with endpoints 1,0. Their preimages under T are continuous, so Miyamoto Proposition 2.2(a) makes every member strictly decreasing and nonlinear. Their preimages are consequently strictly decreasing too, so the inverse derivative identity applies to all of K.

I checked Miyamoto [arXiv:2404.11455v2](https://arxiv.org/pdf/2404.11455) printed pp.3–4, 11–14: domains C,D and convex D, Proposition 2.2(a,d), Theorem 3.4, Proposition 3.5(b), Theorem 4.1 and Corollary 4.4. Theorem 3.4 preserves strict domination for functions in D; the relation passes to limits as domination or equality; the canonical iterates h_m=T^{m-1}(1−x) converge to h of area kappa. The proof of Corollary 4.2(a) explicitly uses that the line dominates a nonlinear convex function. Corollary 4.4 gives stride(g)<int g<kappa for any convex D member strictly dominated by h. Proposition 2.2(d) gives stride(Tp)=int p for p in D, via the continuous inverse at zero. These hypotheses are satisfied, including differentiability of T-images when needed, and no global convergence assumption about a noisy orbit is used.

For any g in K, choose arbitrary-length predecessor p_m in K with T^{m-1}p_m=g. Since p_m is nonlinear convex, repeated domination gives g strictly dominated by h_m. The limiting domination then yields g=h or g strictly dominated by h. If any g differs from h, a minimum-area g_0 in compact K has area <kappa and is dominated by h. Take p in K with Tp=g_0. Then int p=stride(g_0)<int g_0, contradicting minimality. Thus K={h}. It follows g_n→h uniformly, f_{n+1}→h^* in L^1 and c_n→kappa. This independently validates (b), including arbitrary offsets. The source's continuous theorem itself is old; the growth and compact invariant-set bridge is the claimed new contribution. I find no mathematical gap in the pinned author proof.

## 4. Companion theorem: multiplicatively precise double-exponential growth

For either unbounded orbit let c denote alpha or kappa, as appropriate. There is a unique A>0 depending on the orbit such that
\[
\boxed{N_n=c^{-1}\exp(A\varphi^n)(1+o(1)).}
\]
For Gamma the relative error is O(rho^n) with rho above. This is stronger than log N_n~A phi^n and determines the prefactor independently of the initial word.

Proof: let u_n=log(c N_n), e_n=log(c_n/c). Then u_{n+1}=u_n+u_{n-1}+e_n, e_n→0. Set z_n=u_n+alpha u_{n-1}, w_n=u_n−phi u_{n-1}. They satisfy z_{n+1}=phi z_n+e_n, w_{n+1}=−alpha w_n+e_n. The absolutely convergent coefficient
\[
Z=\varphi^{-1}z_1+\sum_{j=1}^\infty \varphi^{-j-1} e_j
\]
obeys z_n−phi^n Z=−sum_{j>=n}phi^{n-j-1}e_j=o(1). The stable recurrence gives w_n=o(1) by splitting its geometric convolution into an initial finite part and a uniformly small tail. Solving for u_n gives u_n=phi Z phi^n/(phi+alpha)+o(1). Set A=phi Z/(phi+alpha). Since N_n→infty, A cannot be nonpositive, and uniqueness follows by dividing by phi^n. In the increasing case e_n=O(rho^n), rho>alpha, so both tail and stable-convolution errors are O(rho^n). Exponentiation proves the result. For source sequence index gamma_n or ell_n, shift n by one, absorbing that shift into A; for signed terms this is an asymptotic of their absolute values.

## 5. Scoped priority and limitations

Primary v2 §5 and Theorem 3.2 verified directly in the arXiv HTML; Miyamoto continuous v2 dated 5 September 2024 verified via arXiv PDF extracted text. The screenshot endpoint failed for pp. 5, 11, 12, 14; the readable extracted theorem statements and proofs were sufficient to check all invoked hypotheses. No formal Lean proof of the analytic arguments is claimed. Searches on 2026-12-03 for the exact paper title/ID, Conjecture 5.1 homogeneous words, discrete Levine ratio convergence and Mallows constant surfaced the primary paper, prior continuous stribola theory and OEIS canonical sequence comments; no earlier general discrete proof surfaced. OEIS [A369988](https://oeis.org/A369988/internal) explicitly attributes the canonical conjecture to Mallows in 1997; [A014644](https://oeis.org/A014644/internal) attributes the weaker logarithmic growth description to Mallows. The universal homogeneous-domain result is distinct from these canonical observations; the prefactor theorem is a standard forced-recurrence deduction from the new ratio limit, not a separately claimed original problem. Canonical Golomb positive-row asymptotics also follow from classical Golomb sequence asymptotics; do not claim that special case as new. Scoped priority favorable for full v2 conjecture, not exhaustive bibliographic certainty. No claim about nonhomogeneous words, v1, or Conj. 5.2.

Signed: Agent 25 — ACCEPT (a), ACCEPT (b), ACCEPT arbitrary offset extension, exact author proof blob 3f881ce3189ab1f9f7d33e91aa995d302336210d. Independent B and final external priority remain required before any verified count change.

## Concurrent independent B review

After deriving the above estimates I read Agent7's independent B manuscript, exact blob d9a44f91d1808c6f3eb8b335070aa456c059c06c ([review](independent-b-rate-agent7.md)). It establishes the same relative length asymptotic and a sharper Golombic rate O(n² phi^(−2n)) with oscillatory correction. I checked the L1 quantile isometry, 4-Lipschitz bound, last-step square-root bound, choice k=log_phi n+O(1), exact Möbius exponent iteration, and two-root recurrence calculation. These are sound; the weaker elementary rate above is an independently derived alternative, not a new improvement over B. The B rate is the current frontier. Both reviews accept the same original proof. The 2026 Almost Golomb Sequences papers arXiv:2604.02404 and 2604.10822 concern sliding-window recursions, not repeated homogeneous deployments. No prior solution of the full v2 domain surfaced. The final count/priority gate remains separate.
