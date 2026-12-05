# Arbitrary-alphabet KL monotonicity at sample sizes three and four

Agent 53, 2026-12-05. Author-level quantitative companion to the internally verified negative KL original. Independent review and scoped external priority pending; no additional original count.

## Theorem

For any finite alphabet, any exchangeable vector of length N, and any adjacent prefix lengths n,n+1 with k≤n<N, let P be its k-marginal and Q_m the k-fold iid mixture from the random empirical law of the m-prefix. If k=3 or k=4 then
$$
D(P\Vert Q_n)\ge D(P\Vert Q_{n+1}),
$$
strictly unless the vector is supported on constant strings. Together with the known k=2 result, no finite-alphabet KL failure is possible at k≤4. The proof for k=3 is analytic; k=4 uses an exact symbolic support-local certificate valid for all alphabet sizes and the entire infinite prefix tail, not a finite simulation.

## 1. Collision rank argument for k=3

For t=1/m, put P=R_3, where R_r is the law of the three output colors conditional on a uniform set partition of the output positions into r blocks of coincident sampled indices, with the r distinct underlying colors sampled from P_r. By exchangeability the laws R_r do not depend on m. Here R_1 is the law of three equal copies of one observation. The collision weights are
$$
a=(1-t)(1-2t),\quad b=3t(1-t),\quad c=t^2,\qquad Q(t)=aP+bR_2+cR_1.
$$
This defines a probability law for every real 0<t≤1/3 and is the empirical mixture at integer reciprocals. Put e_P=E_P[P/Q], e_i=E_{R_i}[P/Q], taking the ratio zero on points with Q=0. Since a,b,c>0, all relevant ratios and derivatives exist on the union of supports. We have e_P≥1 by Cauchy–Schwarz, with e_P−1=∑(P−Q)^2/Q. On a constant triple iii the R_2 and R_1 probabilities are P_2(ii) and P_1(i), both at least P(iii); hence Q≥P there and e_1≤1. Since 1=a e_P+b e_2+c e_1,
$$
\frac{d}{dt}D(P\Vert Q(t))
=\frac{b'}{b}(e_P-1)+\left(c'-\frac{b'}b c\right)(e_P-e_1).
$$
Indeed use a'+b'+c'=0 to eliminate e_2. The two coefficients are (1−2t)/(t(1−t)) and t/(1−t), respectively, strictly positive throughout the range. If P is not supported on constant triples, Q assigns strictly more mass to constant triples than P (R_1 assigns mass 1 and R_2 assigns at least the constant mass of P). Thus e_P>1 and the derivative is strictly positive. As m increases t decreases, proving the claim. If P is constant-string supported then all laws equal P.

## 2. Count-vector collision operator for k=4

All count laws can replace the tuple laws in KL because exchangeable distributions are uniform within each count vector. A source vector a has k=4 total count; output z can have only colors in supp(a). For a set partition of the four positions with r blocks of sizes b_j, its probability is (m)_r/m^4, with falling factorial notation. The conditional probability of an assignment of colors i_j to these blocks is prod_i(a_i)_{y_i}/(4)_r, where y_i counts blocks of color i. Its output counts are z_i=∑_{j:i_j=i}b_j. Sum these terms to obtain the column-stochastic operator T_m on all counts; hence Q_m=T_m P.

Restrict T_m to nonconstant count vectors and let A_m=I−T_m there. Every restricted column loses at least m^(-3) mass (the all-coincident event), so A_m is invertible by the convergent Neumann series. Both operators preserve support inclusion; all columns of any product or inverse depend only on the source colors, at most four. The four representative source types are (1,1,1,1), (1,1,2), (1,3), (2,2).

Write p for restricted P, q=T_{n+1}p for restricted Q_{n+1}, v=A_{n+1}p. Define
$$
B=A_nA_{n+1}^{-1}-I.
$$
Then the restricted residual difference (P−Q_n)−(P−Q_{n+1}) is Bv. The attached exact checker gives the complete rational formula for B, by 12 distinct off-diagonal entries indexed by sorted pairs of source/output multiplicities and four diagonal entries. It independently checks A_n=(I+B)A_{n+1} identically as rational functions at all 49 possible local output positions across the four representative columns; invertibility proves the formula. Equivariance and support inclusion make the check valid for every finite alphabet.

## 3. KL lower bound and extra all-distinct charge

Use -log(1+x)≥−x for x>−1. On the full count space write q=Q_{n+1}, v=P−q, and w=Q_{n+1}−Q_n. The lower bound is
$$
D(P\Vert Q_n)-D(P\Vert Q_{n+1})\ge
\sum_i P_i w_i/q_i=\sum_i v_i w_i/q_i,
$$
where terms with q_i=0 are zero: both mixtures have identical supports, as every source can produce every output supported inside it, and P≤q/(no-collision probability). The equality uses ∑w_i=0. All constant coordinates give nonnegative contributions. Indeed Q_n(iii…i)≥Q_{n+1}(iii…i)≥P(iii…i). To see this, the number R of distinct indices in four uniform draws from m is stochastically increasing in m: at state r a new index appears with probability 1−r/m, and the rank chains can be coupled by common uniforms when ranks agree (when they differ by at least one, increments of at most one cannot reverse order). Conditional on rank r, the probability of all color i is P_r(i,…,i), nonincreasing in r. Hence v_i,w_i are both nonpositive on constants.

On nonconstant coordinates w=Bv. On an all-distinct state i, Q_n(i)=a P_i, Q_{n+1}(i)=b P_i with a=(n)_4/n^4 and b=(n+1)_4/(n+1)^4, 0<a<b<1. Use the stronger -log(1-y)≥y+y²/2 for y=(b−a)/b∈(0,1). Relative to the above linear bound, the extra charge P_i y²/2 equals
$$
\frac{(b-a)^2}{2b(1-b)^2}\,\frac{v_i^2}{q_i}.
$$
Thus the whole KL difference is bounded below by
$$
\sum_{i:q_i>0} d_i v_i^2/q_i+
\sum_{i\ne j:q_iq_j>0}B_{ij}v_iv_j/q_i,
$$
over nonconstant coordinates, with d_i=B_{ii} plus the extra charge only for the all-distinct type.

## 4. Support-local Young inequality: exact finite and unbounded certificate

For positive rational weights η_ij indexed by the 12 joint multiplicity types of nonzero off-diagonal B entries, Young's inequality gives
$$
|B_{ij}v_iv_j|/q_i\le
\frac{|B_{ij}|}{2}
\left(\eta_{ij}\frac{q_j}{q_i}\frac{v_i^2}{q_i}
 +\eta_{ij}^{-1}\frac{v_j^2}{q_j}\right).
$$
Consequently strict positivity is proved if each row satisfies
$$
\sum_{j\ne i}|B_{ij}|\eta_{ij}q_j/q_i+
\sum_{\ell\ne i}|B_{\ell i}|/\eta_{\ell i}<2d_i.
\tag{*}
$$
In the second sum one may include all possible local output coordinates. The first is a ratio of linear forms in p because q=T_{n+1}p. The row inequality follows if it holds for every source column T_{n+1}e_a with q_i>0. If that column has q_i=0, every q_j with B_ij≠0 vanishes too (support containment), so it contributes zero to the unnormalized inequality. These are precisely the 49 support-local rows in the checker. Source supports can be injected into four canonical colors; no assumption on total alphabet size or global event symmetry is made. For a finite alphabet and any nonzero q_i, the inequality is strict by positive combination of the checked strict inequalities.

The exact [standalone SymPy checker](kl-low-k-agent53.py) gives rational η values for n=4 and rational functions η(n) for n≥5; it verifies all 49 rows at n=4,5,6. The maximum left-hand side of (*) divided by 2d_i is respectively
$$
10944811/11184390,\quad8915/9156,\quad455077/550852,
$$
all strictly below one. For n≥7, the checker proves the signs of the 12 rational off-diagonal expressions and all 49 strict row differences by substituting n=7+x: reduced numerator and denominator polynomials have nonnegative coefficients and strictly positive constant terms (after a common sign choice). It separately verifies positivity of d and η by the same method. Thus the tail certificate is exact on the entire real ray n≥7 and in particular on all required integers. Local replay: PASS 49 rational operator identities, 147 finite row inequalities, 49 infinite polynomial row inequalities. No floating-point numbers or optimization appear in the proof or replay.

If p≠0 then v=A_{n+1}p≠0. The strict row inequalities make the quadratic lower bound strictly positive, completing the proof. If p=0, all laws agree. For a finite exchangeable N-vector and k≥2, P_k constant-string support implies the entire vector is constant-string supported, since each pair is equal almost surely and there are finitely many pairs.

## Frontier and scope

The upper bound on the binary minimum KL failure sample size is now 93 by the [smaller symmetric witness](kl-smaller-agent53.md). The present analytic and symbolic theorems raise the arbitrary-alphabet lower bound to 5; no assertion is made for k=5,…,92. The same absolute-entry Young certificate tested numerically at k=5 did not contract, which is not a counterexample. Possible next advances include sign-aware quadratic estimates, refined support-group inequalities, and smaller multicategory witnesses. Independent review and priority pending. The already verified negative original count remains unchanged.
