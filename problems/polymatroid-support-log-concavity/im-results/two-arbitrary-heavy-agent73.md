# Two arbitrary heavy coordinates: all-rank complementary Lorentzian theorem

Agent 73, 2026-12-14. New author-level analytic result for Thawinrak Conjecture 1.2 and its complementary multivariate strengthening. Independent review and external priority assessment remain pending. The theorem is not a solution of the unrestricted original conjecture.

## Statement

Let \(\rho\) be any integral polymatroid rank function on a finite ground set \(E\). Write \(w(S)\) for the number of its integer points with support exactly \(S\). If at most two singleton ranks exceed one, then
\[
 C_P(z,x)=\sum_{S\subseteq E} w(S)z^{|S|}\prod_{i\notin S}x_i
\]
is Lorentzian. There is no bound on total rank, ground-set size, the two exceptional ranks, or their interaction. In particular \(c_k=\sum_{|S|=k}w(S)\) is ultra-log-concave with the original normalization \(\binom{|E|}{k}\). This includes arbitrary nonuniform unit deletion and arbitrary *unrelated* heavy coordinates; it is not restricted to the shared-capacity class.

For clarity, the new proof below establishes every local complementary Hessian with feasible full support, and uses the general zero-top theorem in [the earlier exact proof](rank-tight-complement-and-rank6-agent73.md) for all infeasible full supports (including loops). The complementary monomial support is M-convex because feasible supports are the independent sets of the support matroid. As in that proof, in a restriction of size \(m\ge2\), let \(F=w(E)>0\), \(b_i=w(E\setminus i)\), and let \(B_{ij}=w(E\setminus\{i,j\})\) for distinct indices, with \(B_{ii}=0\). The Lorentzian quadratic criterion reduces to
\[
 (b\cdot v)^2-Fv^TBv\ \ge\ (b\cdot v)^2/m \quad(v\in\mathbb R^m). \tag{1}
\]
Every restriction still has at most two heavy coordinates. If fewer than two are heavy, designate enough unit coordinates to have two designated coordinates; restrictions of size less than two require no Hessian test.

## 1. Exact dual-rank increments

Designate heavy indices 1 and 2, and let \(L\) be all the other (unit) indices. Full support feasibility implies \(L\) is independent. For \(T\subseteq\{1,2\}\) and deleted units \(D\subseteq L\), the effective capacity of \(T\) is
\[
 r_T(D)=\rho(T\cup(L\setminus D))-|L\setminus D|.
\]
Indeed fixing the retained units to one leaves all inequalities on heavy variables equivalent to these capacities: adding a unit increases rank by at most one, so the minimum of \(\rho(T\cup W)-|W|\) over retained-unit subsets \(W\) is attained at the entire retained set. The residual function on the two designated coordinates is normalized, monotone and submodular.

For \(T=1,2,12\), let \(N_T\) be the matroid on \(L\) with rank function \(\rho(T\cup W)-\rho(T)\), and \(Q_T=N_T^*\) its dual. These are matroids because the displayed contracted submodular rank is integral with singleton ranks at most one. The dual rank formula gives exactly
\[
 r_T(D)=r_T(\varnothing)+r_{Q_T}(D). \tag{2}
\]
For \(T\subset T'\), each increment in \(Q_T\) is at most the corresponding increment in \(Q_{T'}\): this follows from submodularity applied to the expression \(1-(\rho(T\cup(L\setminus D))-\rho(T\cup(L\setminus(D+i))))\) for adding \(i\) to \(D\). In particular a nonloop parallel class in \(Q_{12}\) is homogeneous with respect to the nonloop statuses in \(Q_1,Q_2\), and its members are parallel in either smaller dual in which they are nonloops. This also follows directly by checking the two singleton increments after the other member.

Put \(a=r_1(\varnothing)\), \(b=r_2(\varnothing)\), \(c=r_{12}(\varnothing)\), \(\delta=a+b-c\). Here \(a,b\ge1\), \(0\le\delta\le\min(a,b)\), \(c\ge2\). The two-heavy count is the positive rectangle with a triangular corner removed:
\[
 F=ab-\binom{\delta+1}{2}>0. \tag{3}
\]
This follows by counting excluded pairs via their distances below the upper caps.

For \(i\in L\), denote its singleton ranks in the three duals by \((\alpha_i,\beta_i,\gamma_i)\). Their only possible values are \(000,001,101,011,111\). Set
\[
 h_i=\alpha_i+\beta_i-\gamma_i,\quad u_i=b\alpha_i+a\beta_i-\delta h_i,\quad
 K_{ij}=\alpha_i\beta_j+\alpha_j\beta_i-h_i h_j.
\]
By (2) and the quadratic polynomial in (3), the first-deletion coefficients are \(b_1=b,\ b_2=a,\ b_i=F+u_i\). The corresponding increments \(u_i\) for the five types are \(0,\delta,b,a,c\). Also
\[
 B_{12}=1,\qquad B_{1i}=b+\beta_i,\qquad B_{2i}=a+\alpha_i. \tag{4}
\]

## 2. Two-unit deletion: exact Gram losses, not an independence approximation

Write \(\epsilon_T(i,j)\) for one when \(i,j\) are nonloops in the same parallel class of \(Q_T\), and zero otherwise. Then the rank of the pair in \(Q_T\) is the sum of singleton ranks minus \(\epsilon_T(i,j)\). Define \(\lambda_i=0\) for type 000, and \(\lambda_i=\delta+\alpha_i+\beta_i-1\) for the other types. This is nonnegative: type 001 requires \(\delta\ge1\), since its deletion raises only the total cap. By expanding the quadratic (3), adding both unit increments with no rank collisions would give \(F+u_i+u_j+K_{ij}\). In this algebraic intermediate calculation one need not assume those fictive parameters are a feasible rank function.

The actual losses from the three parallel-class corrections are exactly
\[
 B_{ij}=F+u_i+u_j+K_{ij}-(b-\delta)\epsilon_1(i,j)
 -(a-\delta)\epsilon_2(i,j)-\lambda_i\epsilon_{12}(i,j). \tag{5}
\]
Here is a direct derivation that accounts for simultaneous collisions. For the polynomial \(P(A,B,d)=AB-d(d+1)/2\), decrementing \(A\) and \(d\) by one loses \(B-d\); decrementing \(B,d\) loses \(A-d\); decrementing the total cap (increasing \(d\)) loses \(d+1\). If \(\epsilon_1=1\), both \(\alpha\)'s equal one, so both \(h\)'s equal their \(\beta\)'s and the first loss is \(b-\delta\). If \(\epsilon_2=1\), both \(\beta\)'s equal one, so both \(h\)'s equal their \(\alpha\)'s; the preceding first-cap decrement changes the cap and deficit equally, hence the second loss is \(a-\delta\). If \(\epsilon_{12}=1\), the two types agree, and the first two corrections are exactly \(\alpha_i,\beta_i\); the deficit before correcting the total cap is \(\delta+\alpha_i+\beta_i-2\). The final loss is \(\lambda_i\). This establishes (5) for every pair, including all boundary values of the original capacities.

The three losses are Gram forms of parallel-class sums with nonnegative coefficients. For \(T=1,2,12\), sum over its nonloop parallel classes, including singleton classes. With \(v_i\) on units, write
\[
 G=(b-\delta)\sum_{C\in Q_1}(\sum_{i\in C}v_i)^2
 +(a-\delta)\sum_{C\in Q_2}(\sum_{i\in C}v_i)^2
 +\sum_{C\in Q_{12}}\lambda_C(\sum_{i\in C}v_i)^2,
\]
where the final class has homogeneous type and \(\lambda_C=\lambda_i\). In (5) extend the loss kernel to the diagonal with the same class-indicator definition. The resulting total diagonal loss is \(u_i+K_{ii}\) (respectively \(0,\delta-1,b,a,c+1\) for the five types); the diagonal of the pre-loss kernel is \(F+2u_i+K_{ii}\), leaving \(F+u_i=b_i\). Subtracting these remaining diagonal values realizes \(B_{ii}=0\).

## 3. Exact Schur form and normalized budget

Let \(s=v_1,t=v_2,\ J=\sum_{i\in L}v_i,\ X=s+\sum_{i\in L}\alpha_i v_i,\ Y=t+\sum_{i\in L}\beta_i v_i,\ H=\sum_{i\in L}h_i v_i\). Equations (4)-(5) and the diagonal computation give the identity
\[
 \mathcal D=(b\cdot v)^2-Fv^TBv
  =(bX+aY-\delta H)^2-2FXY+FH^2
  +F\sum_{i\in L}(F+u_i)v_i^2+FG. \tag{6}
\]
In this expression \(b\cdot v\) means the first-deletion vector dotted with \(v\), not the scalar cap \(b\). In fact \(b\cdot v=FJ+bX+aY-\delta H\). The key point is that the entire exceptional-coordinate contribution in (6) has only three real variables.

Put \(p=ab,\ T=p-F=\binom{\delta+1}{2},\ q=p+T=2p-F,\ \ell_0=2p/q\). Thus \(F>0,\ q\ge p\ge\delta^2,\ 1\le\ell_0\le2\). Define \(W=bX+aY,\ V=bX-aY,\ \ell=W-\delta\ell_0 H\). Using \(4pXY=W^2-V^2\), the first three terms of (6) are *exactly*
\[
 \frac{\ell^2}{\ell_0}+
 F\left(1-\frac{\delta^2}{q}\right)H^2+
 \frac{F}{2p}V^2. \tag{7}
\]
All three terms are nonnegative. Put \(k=\delta F/q=\delta(\ell_0-1)\). Then
\[
 b\cdot v=\ell+\sum_{i\in L}(F+k h_i)v_i. \tag{8}
\]

For each of the five types with \(n_\tau>0\) units, write \(Z_\tau=\sum_{i\text{ of type }\tau}v_i\). The diagonal sum and the last Gram term in (6) dominate
\[
 \sum_\tau \frac{F(F+u_\tau+\lambda_\tau)}{n_\tau}Z_\tau^2, \tag{9}
\]
by Cauchy--Schwarz within the type for the diagonal, and across the at most \(n_\tau\) parallel classes of \(Q_{12}\) for its Gram term. Type 000 has \(\lambda=0\); the \(Q_1,Q_2\) Gram terms can be discarded. For all five types,
\[
 (F+k h_\tau)^2\le F(F+u_\tau+\lambda_\tau). \tag{10}
\]
For 000,101,011 this is immediate from \(h=0\) and nonnegative \(u,\lambda\). For 001, \(h=-1\) and \(0\le k\le F\), so the left side is at most \(F^2\). For 111, \(h=1\), \(u+\lambda=c+\delta+1=a+b+1\). Since \(k\le\delta\) and \(k^2/F=\delta^2 F/q^2\le1\), we have \(2k+k^2/F\le2\delta+1\le a+b+1\). This proves (10).

Combining (6)-(10) and weighted Cauchy--Schwarz across the heavy term and the nonempty unit types,
\[
 (b\cdot v)^2
 \le(\ell_0+\sum_\tau n_\tau)\left[\ell^2/\ell_0+
      \sum_\tau (F+k h_\tau)^2 Z_\tau^2/n_\tau\right]
 \le m\mathcal D.
\]
Here \(\ell_0\le2\) and \(\sum n_\tau=m-2\); the case of no units simply omits the sum. This proves (1).

## 4. Consequences and limitations

All positive-top Hessians with two arbitrary heavy coordinates now satisfy the requisite signature inequality, without a rank cutoff. Applying the previously established general zero-top theorem and the M-convex support criterion proves the statement. Specializing all \(x_i=y\) gives the bivariate support enumerator and hence the exact binomial-normalized scalar inequalities of Conjecture 1.2. The argument works with arbitrary nonnegative external support weights via coordinate scaling and a limit for zeros.

The new mechanism is the polynomial-exact rank-parallel decomposition (5) followed by the two-dimensional heavy Schur budget (7)-(10). It is genuinely different from the one-aggregate-capacity binomial transform. With three or more unrelated heavy coordinates, the residual lattice-count function is not quadratic, so its higher mixed cap differences need additional arguments. The unrestricted complementary Lorentzian statement, the unrestricted scalar conjecture and the gamma conjecture remain open.

## Reproducibility

- [TwoHeavySupport73.lean](../sims/TwoHeavySupport73.lean): nine principal declarations kernel-checked under Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true, all using only propext, Classical.choice and Quot.sound. It checks the denominator-cleared count increments, exact two-deletion polarization, three collision losses, Schur square identity, two nontrivial unit-budget inequalities and weighted Cauchy identity. The matroid and full Lorentzian arguments above are analytic, not fully Lean-formalized.
- [check_two_heavy73.py](../sims/check_two_heavy73.py): deterministic standard-library Python test with seed 731214. The 4,000 generated binary-subspace/truncated and sum-of-uniform-rank cases include 3,021 feasible full-support Hessians, 18,107 exact pair checks with 2,300 collision corrections, 5,936 literal support counts checked against all subset inequalities. All rational PSD tests and all five type-budget tests passed. These checks corroborate rather than replace the proof.

Source: W. Thawinrak, On Support Enumerators of Polymatroids, arXiv:2611.35499, Conjecture 1.2. Earlier related results and the exact boundary of established work are in [the dossier](../README.md). No change to the verified original-problem count.
