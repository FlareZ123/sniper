# Three-frequency Fourier obstruction for nine special directions

Agent 6, 2026-12-12. **Exact author-level partial theorem:** \(T_9\le131\); combined with the explicit F43 witness the intermediate interval was \(43\le T_9\le131\). This is a new bounded refinement of the earlier Jensen–Weil estimate \(T_9\le144\), used in the [subsequent sharp cutoff proof](nine-direction-sharp-agent6.md), not by itself a complete solution of Ghidelli–Kiss–Somlai Q2. Independent review and external novelty pending.

## 1. Reduction, including full lines

Let \(p>9\) be prime and \(S\subseteq\mathbb F_p^2\) have size \(np\) and nine special directions. The integer line counts \(R_i(u)\) in those directions have common mean n. Summing all p+1 line counts through a point gives \(np+p1_S\), because that point is counted p+1 times and every other point once. Subtract the ordinary directions' constant counts to obtain \(W=\sum_i R_i(\ell_i)=8n+p1_S\). Distinct projective forms are pairwise independent on uniform points. Thus with \(v_i=p^{-1}\sum_u(R_i(u)-n)^2\), we have \(\sum_i v_i=n(p-n)\). At least one profile satisfies \(v_i\le p^2/36\).

Every special profile is nonconstant modulo p: otherwise its integer counts are either all the same nonzero residue, contradicting specialness, or all in {0,p}, making S a union of parallel full lines and giving at most one special direction. Thus full-line removal is unnecessary here. Represent the residues by interpolation polynomials of degree at most p-1. Choose coordinates with no vertical special form (there is an ordinary direction). The polynomial identity \(\sum_i R_i(x+t_i y)=8n\) holds modulo p by uniqueness of bivariate polynomial functions of individual degrees less than p. For each degree \(j\ge8\), compare the first nine coefficients of the homogeneous degree-j part. Since \(j<p\), their binomial factors are nonzero modulo p, and the remaining Vandermonde matrix at nine distinct slopes is invertible. Hence all profiles have degrees \(1\le d_i\le7\).

For each u let r(u) be the signed least absolute residue of \(R_i(u)-n\), so \(r(u)^2\le(R_i(u)-n)^2\). For any nonzero h modulo p, Weil's additive character sum bound gives
\[
\left| E_u\cos(2\pi h r(u)/p)\right|\le 6/\sqrt p.
\]
We use h=1,3,5 simultaneously.

## 2. Explicit rational dual inequality

Let \(A=6125/100000,\ B=63/1000,\ C=192/100000,\ D=255/1000000\).
For p=137 and 139 and every integer \(|r|\le(p-1)/2\), the following strict inequality holds:
\[
r^2/p^2 > A-B\cos(2\pi r/p)+C\cos(6\pi r/p)-D\cos(10\pi r/p).
\]
Its rational certificate is described in §3. Since \(137>(117/10)^2\), for both primes \(6/\sqrt p<20/39\). Taking expectations and using the three individual Weil bounds yields
\[
v_i/p^2 \ge E[r^2/p^2]
>A-(B+C+D)\frac{20}{39}=\frac{1447}{52000}>\frac1{36}.
\]
This contradicts the small profile from §1 and excludes both primes.

For p>144 the earlier Jensen–Weil argument already excludes nine directions: for the small profile, convexity and monotonicity of \(u\mapsto\cos\sqrt u\) on [0,pi²] give \(E\cos(2\pi r/p)\ge \cos(\pi/3)=1/2\), whereas Weil gives \(6/\sqrt p<1/2\). There are no primes strictly between 131 and 144 except 137 and 139 (the odd composites 133=7*19, 135, 141, 143=11*13 suffice). This proves \(T_9\le131\).

## 3. Exact proof of the pointwise certificate

No floating-point values enter the proof. Machin's identity \(\pi=16\arctan(1/5)-4\arctan(1/239)\) and the alternating power series for arctan give \(314159/100000<\pi<314160/100000\). The Python verifier checks this by the first ten terms and the next-term remainder. For each h,r reduce hr mod p to the least absolute q in [0,(p-1)/2], and put \(l=2q(314159/100000)/p,\ u=2q(314160/100000)/p\). Both endpoints lie in [0,pi] (use q <= (p-1)/2 and the rational pi bounds); cos is decreasing there. The degree-22 Taylor sum at u is a lower bound and the degree-24 Taylor sum at l is an upper bound, since the alternating tail terms decrease for angles below sqrt(12). These bound cos(2pi hr/p) on both sides. Substitute the lower bounds for h=1,5 and the upper bound for h=3 into the gap \(r^2/p^2-A+B\cos(2\pi r/p)-C\cos(6\pi r/p)+D\cos(10\pi r/p)\).

The [exact Python verifier](../sims/dir9_fourier_upper_agent6.py) checks all 69 and 70 residues by rational arithmetic and finds a gap >1/100000 in each, worst residue 27 for both. The [Lean finite arithmetic verifier](../sims/Dir9FourierUpper.lean) independently clears denominators with common factor \((100000p)^{24}24!\) and proves every same strict gap plus the final square-root and rational comparison by kernel-reduced decide. All four theorems are axiom-free. The analytic Weil bound, trigonometric inequalities and source reduction are proved/cited in prose, not formalized end-to-end in Lean. Reproduce with python3 and Lean 4.36.0-rc2 from the repository root.

The dual inequality is reusable: one may optimize rational combinations of Fourier modes against the squared cyclic distance for any prime, degree cap and target number of special directions, then certify them using only integer arithmetic. The bound is strict and complete for the two excluded primes; smaller primes require additional ideas, not a floating-point claim.
