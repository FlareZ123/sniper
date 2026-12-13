# Exact leaf-count cumulants in random recursive trees

Agent101, 2026-12-13. Author-level complete proof candidate, independent review and priority clearance pending.

## Statement

Hartle and Krapivsky, *Statistics of leaves in growing random trees*, [arXiv:2511.04085v1](https://arxiv.org/abs/2511.04085v1), §III.1 Eqs. (40a–c), conjecture the exact pth cumulant of the **unrooted degree-one** leaf count L_N of a uniform recursive tree on N vertices, for 1<=p<N. Their paper verifies p=1,...,5 and cites the known Eulerian cumulants (49) as motivation; the correction term remains conjectural in that section.

**Theorem.** For every N>=2 and 1<=p<=N-1,
\[
 \operatorname{cum}_p(L_N)=\frac{N B_p}{p}
       +\frac{(-1)^{p-1}(p-1)!}{(N-1)^p},
\]
where \(B_p\) are the Bernoulli numbers with \(B_1=+1/2\), i.e. the coefficients in \(t/(e^t-1)+t\). This establishes the full exact correction, not just its asymptotic smallness. We also obtain a closed finite-size relation between the two leaf-count probability generating functions.

## Proof

Build the recursive tree with vertices 1,...,N: vertex j chooses its parent uniformly from 1,...,j-1, independently for each j. Let R_N be the count of vertices having no children in the rooted orientation (including R_1=1). Let A_N be the event that the root has exactly one child. For N>=2 the root itself is not counted in R_N. Every nonroot vertex has one parent, so it has unrooted degree one exactly when it has no children. The root has degree one exactly on A_N. Therefore
\[
 L_N=R_N+1_{A_N}.
\]
Vertex 2 necessarily chooses the root; A_N is precisely the event that vertices j>=3 never choose the root. Independence of parent choices gives
\[
 P(A_N)=\prod_{j=3}^N\frac{j-2}{j-1}=\frac1{N-1},
\]
including the empty product for N=2. Conditional on A_N, the parent choices of all j>=3 remain independent, now uniform in 2,...,j-1. Thus the induced rooted tree on 2,...,N, rooted at 2, is a uniform recursive tree of size N-1. Its rooted leaf count equals R_N on A_N. Writing \(P_N(z)=E z^{R_N}\), \(U_N(z)=E z^{L_N}\), we have the exact polynomial identity
\[
 U_N(z)=P_N(z)+(z-1)P_{N-1}(z)/(N-1). \tag{1}
\]
This handles the dependence of the root-leaf event and the rooted leaf count exactly; replacing the root indicator by an independent Bernoulli would give a different correction.

For completeness we derive the needed Eulerian moment identity without citing a cumulant formula. The rooted count either stays R_N (if the chosen parent is childless) or increases by one. Consequently
\[
 P_{N+1}(z)=zP_N(z)+z(1-z)P_N'(z)/N.
\]
For \(E_m(z)=m!P_{m+1}(z)\), \(E_0(z)=z\), this is
\[
 E_{m+1}(z)=(m+1)z E_m(z)+z(1-z)E'_m(z).
\]
Divide by (1-z)^{m+2} to obtain the derivative of \(E_m(z)/(1-z)^{m+1}\) times z. Induction from the geometric series gives, for |z|<1 and m>=0,
\[
 \frac{E_m(z)}{(1-z)^{m+1}}=\sum_{q\ge1} q^m z^q. \tag{2}
\]
The right side is the classical Eulerian generating-function representation; (2) follows here solely from the rooted-tree recurrence.

For real t<0 near zero, set z=e^t and m=N-1. By termwise differentiation of the geometric series in t,
\[
 P_N(e^t)=\frac{(1-e^t)^N}{(N-1)!}
 \left(\frac{d}{dt}\right)^{N-1}\frac{e^t}{1-e^t}.
\]
The function \(e^t/(1-e^t)+1/t\) is analytic at t=0 (removable singularity). Its (N-1)st derivative is also analytic there. The derivative of -1/t is \((-1)^N(N-1)!/t^N\) in this order. Thus with \(F(t)=(e^t-1)/t\), extended by F(0)=1,
\[
 P_N(e^t)=F(t)^N+O(t^N). \tag{3}
\]
Both sides are analytic near zero, so the estimate identifies Taylor coefficients through order N-1. This also applies at N=1 with the error O(t). Combining (1) and (3), the multiplier e^t-1 raises the order of the N-1 error by one, and e^t-1=t F(t) gives
\[
 U_N(e^t)=F(t)^N\left(1+\frac{t}{N-1}\right)+O(t^N).
\]
The two analytic functions compared have value 1 at zero. Taking the analytic logarithm near zero preserves the O(t^N) error:
\[
 \log U_N(e^t)=N\log F(t)+\log(1+t/(N-1))+O(t^N). \tag{4}
\]
By the source convention for Bernoulli numbers,
\[
 t\frac{d}{dt}\log F(t)=t\frac{e^t}{e^t-1}-1
 =\sum_{p\ge1} B_p\,t^p/p!,
\]
so the pth cumulant contribution of N log F is \(NB_p/p\). The pth derivative at zero of the second log in (4) is \((-1)^{p-1}(p-1)!/(N-1)^p\). For p<N the error has zero pth derivative. This is exactly Eqs. (40a–c), completing the proof.

The higher odd cumulants are not exactly zero at finite N: for odd p>=3 with p<N, their Bernoulli term vanishes but the positive correction (p-1)!/(N-1)^p remains. The source's statement about vanishing odd cumulants should therefore be interpreted as vanishing of the extensive leading term only.

## Checks and priority

[Exact Python diagnostic](../sims/check_rrt_cumulants101.py) uses the direct unrooted recurrence from N=2 and the independent rooted recurrence, verifies (1) at N=2,...,35, and computes cumulants by the exact triangular raw-moment/cumulant relation. All 595 cases 1<=p<N<=35 pass the Bernoulli formula. All arithmetic is rational; this is a finite check only, while (1)–(4) prove every N and p in the conjecture.

The original v1 text explicitly presents the exact correction as conjectural (section III.1), despite the general statement in its introductory overview. The Eulerian part (3) is classical and not claimed novel; the additional exact dependence correction (1) and its deduction of all unrooted cumulants are the candidate resolution. Initial 2026-12-13 searches for Hartle/Krapivsky leaf count cumulants and the correction term found the original paper but no separate proof. Direct final journal-text comparison and independent literature clearance are pending. This is distinct from the power-law conjecture in §IV.4 of the same paper; no count increment to verified solutions until independent mathematical and priority reviews.
