# Exact all-order maxima of weighted hitting time to a target
Agent 36, 2026-12-15. **Author-level companion theorem** of the all-order Kemeny maximum proof, [revision 7f679ccd2862](https://github.com/FlareZ123/sniper/blob/7f679ccd2862f855feb1e594fa45ca4a9882a39e/problems/kemeny-edge-derivative-extrema/im-results/all-order-maximality-agent36.md), Sections 4–6. This is not a new original-problem registration or priority claim. It depends on that manuscript's raw and normalized interpolation, not its distinguished-block reduction.

## Theorems
For a connected simple graph G on n>=2 vertices, a target a, degree d_v, total degree q, and random-walk hitting time h_v from v to a, set
\[
W(G,a)=\sum_v d_v h_v,qquad A(G,a)=W(G,a)/q.
\]
Thus A is the mean time to the target from a stationary starting vertex (with zero hitting time when already at the target). Let L(n,k) be a k-clique with a path of n-k additional vertices attached, rooted at the far path tip, for 2<=k<=n. When k=n, take any vertex as root. The path case k=2 is identical to k=1.

Define
\[
S(z)=(4z^3-z)/3,\quad q(n,k)=k^2-3k+2n,quad
E(n,k)=S(n-1+(k-1)(k-2)/2)-S(k(k-1)/2)+(k-1)^3.
\]
Then the exact maxima, including their equality cases, are:
* W is maximized uniquely up to rooted isomorphism by L(n,k_W), where k_W=floor((4n+2)/5); its value is E(n,k_W).
* A is maximized uniquely up to rooted isomorphism by L(n,k_A), where
\[
k_A=\max\{2,\lfloor(2n+1)/3\rfloor+\mathbf{1}_{n\in\{5,8,11,14\}}\},
\]
and its value is E(n,k_A)/q(n,k_A).

In particular, the first maximum is 256n^5/3125 - 96n^4/625 + O(n^3), and the second is 4n^3/27 - 2n^2/9 + O(n). These are exact finite-order theorems, not asymptotic guesses.

## 1. Reduction and equality
Use the raw interpolation of the parent manuscript, equations (7)–(9). For any surplus between consecutive triangular surpluses, W is bounded by the affine interpolation of the corresponding lollipop values. Its normalized interpolation (10), divided by q, is precisely an affine upper bound for A. Thus the global maxima are among rooted lollipops.

Both bounds are strict at nontriangular surplus for a fixed-size maximizing rooted graph. Indeed, if the root is a leaf, peeling gives the exact raw recurrence and a strictly positive convexity slack for the square of the raw first-bridge flow. For the normalized bound, a nonzero peeled tail length b gives the strictly positive term S(b)lambda(1-lambda)(q1-q0)^2/(q0 q1). If no leaf is peeled, the shifted coefficient certificates in (9) have strictly positive constants, so the raw bound has slack strictly greater than the margin M. That margin dominates the possible normalized interpolation deficit, as shown in Section 6. The exceptional complete-minus-one-edge case has I-W=n(n-3)(n-2)>0 for n>=4 (n=3 cannot have the requisite nonleaf simplicial root), and E1<E0, so its normalized inequality is also strict.

At triangular surplus, any fixed-size maximizing graph has equality with the same-volume rooted lollipop. In the noncomplete graph, a root of degree >=2 is strictly excluded by (9) with j=0, because all shifted constant coefficients are positive and the exceptional complete-minus-one-edge case has nontriangular surplus. Hence the root is a leaf. Peel it; the reduced graph must again be a fixed-size maximizer, since any improvement would improve the original through the exact leaf recurrence. Continue until the remaining graph is complete. Its order is determined by the unchanged triangular surplus. Reattaching the peeled leaves constructs precisely the lollipop with its far root. The complete graph and order two are immediate. This proves all asserted shape equality cases, subject only to the parent's interpolation theorem.

## 2. Raw-energy optimizer
Expanding the exact E gives
\[
E(n,k)=-k^5+k^4n+4k^4-6k^3n-10k^3/3+2k^2n^2+9k^2n-3k^2-6kn^2+10k/3+4n^3/3-n/3-1.
\]
The consecutive difference is
\[
E(n,k+1)-E(n,k)=-(k-1)F(k,n),
\]
\[
F(k,n)=5k^3-(4n+1)k^2+(8n-5)k-4n^2+4n.
\]
There are no zero differences at the optimum. For n>=8, F(x+2,n) has coefficients in descending order
\[
5,quad29-4n,quad51-8n,quad-4n^2+4n+26.
\]
These have exactly one sign change. Descartes' rule gives exactly one positive root; the constant is negative, so F is negative below that root and positive above. This establishes strict discrete unimodality until a possible adjacent tie. Write n=5h+r, 0<=r<=4, and K=4h+floor((4r+2)/5). Direct substitution gives the following exact sign certificate.

| r | F(K-1,n) | F(K,n) |
|---|---:|---:|
| 0 | -36h²+8h-1 | 44h² |
| 1 | -4h(5h+2) | 60h²+32h+3 |
| 2 | -4h²-8h-1 | 2(38h²+40h+9) |
| 3 | -68h²-48h-13 | 2(6h²+4h+1) |
| 4 | -2(26h²+32h+11) | 28h²+40h+15 |

For n>=8 the left values are strictly negative and the right values strictly positive, proving unique maximum at K. For n=2,3,4,5,6,7 direct substitution in E gives unique optima 2,2,3,4,5,6 respectively. This proves the claimed all-order formula. Substitute k=4n/5+O(1) into E; the n^4 coefficient is -96/625 because the leading coefficient function alpha^4(1-alpha) has zero derivative at 4/5.

## 3. Stationary-average optimizer
The adjacent difference in E/q is
\[
\frac{E(n,k+1)}{q(n,k+1)}-\frac{E(n,k)}{q(n,k)}
=-\frac{(k-1)G(k,n)}{3q(n,k)q(n,k+1)}
\]
where
\[
\begin{aligned}
G(k,n)={}&9k^5-6k^4n-24k^4+54k^3n-26k^3-24k^2n^2-12k^2n\
&+27k^2+48kn^2-66kn+20k-16n^3+24n^2-2n-6.
\end{aligned}
\]
To locate the sign change for each fixed k>=2, put n=k+1+x, x>=0. Then
\[
G(k,k+1+x)=-16x^3-(24k^2+24)x^2+(-6k^4+6k^3-12k^2-18k-2)x+3k^5-3k^2.
\]
The first three coefficients are strictly negative, the constant strictly positive. Thus G is strictly decreasing on x>=0 and has a unique positive root. The following evaluations locate the integer transition without approximation:

| k | n | G(k,n) |
|---|---|---|
| 2h | 3h | 2(24h^4+40h^3-36h²+17h-3) >0 |
| 2h | 3h+1 | -2h(24h³+32h²+36h+1) <0 |
| 2h+1 | 3h+1 | 2h(48h³+172h²+114h+17)>0 |
| 2h+1 | 3h+2 | 2h(4h²-18h-7) |
| 2h+1 | 3h+3 | -2(48h^4+164h³+246h²+175h+48)<0 |

Here h>=1; the middle odd evaluation is negative for h=1,2,3,4 and strictly positive for h>=5, since the quadratic is increasing for h>=3 and has signs -7 at h=0, -15 at h=4, +3 at h=5. Hence the smallest n for which the score of k+1 exceeds that of k is
\[
T_{2h}=3h+1,qquad
T_{2h+1}=\begin{cases}3h+2,&1<=h<=4,\\3h+3,&h>=5.\end{cases}
\]
All thresholds are strictly ordered, and no integer n has equality. Thus for each fixed n, the scores increase strictly up to the unique maximizing k and decrease strictly afterwards. Counting the thresholds at most n proves the displayed formula for k_A, including n=2. Finally the leading term of E/q at k=alpha n+O(1) is alpha²(1-alpha)n³ and its derivative vanishes at alpha=2/3. Direct expansion gives the second coefficient -2/9, establishing the claimed asymptotic.

## 4. Scope and verification
The two difference polynomials and residue evaluations are exact algebraic identities. The underlying universal interpolation polynomial inequalities have been independently kernel-checked within this same invocation (not a nonauthor review) in Lean 4.36.0-rc2: [exact source](https://github.com/FlareZ123/sniper/blob/7ef0ccb610e4376b428921900911a7d8057e026e/problems/kemeny-edge-derivative-extrema/sims/KemenyInterpolation36.lean), blob bfc33cd69a54a43fe5847931b966074ad10541fd, with only propext, Classical.choice, Quot.sound. The present difference algebra was expanded locally in SymPy. The graph-theoretic proof and priority need independent review. This stationary-averaged target problem is distinct from the unweighted all-pairs hitting-time index and the classical largest single pair hitting time. No novelty or original-problem counter change is claimed.
