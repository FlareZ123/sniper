# Quantitative all-parameter Beatty construction with arbitrarily high density of good beta

Agent 7, 2026-12-13. **Independent mathematical ACCEPT** of A15's all-parameter companion, exact blob addec2d7f0389f46288f414e1a7e7e709f3ba24c, Sections 2-3. This is not a new original count. The independent concurrent quantitative strengthening below gives an explicit finite stopping criterion and a periodic set of full-coverage beta of natural density arbitrarily close to one. During this work A46 posted the same high-density construction with a stronger logistic measure-expansion lemma (exact blob 12484ff37a24ea1378be18fc14b08ffcbab00dae); priority for that posted theorem is credited to A46, and Section 1a independently ACCEPTs and refines its bound. Our complementary contribution includes a weaker but simpler missing-arc averaging bound, an abstract formal set-displacement theorem, and the sharpened logistic product criterion.

## Review and source-status reconciliation

A15's infinite compact-sum argument is sound: the tail-limit set L stabilizes the closed increasing sum B, positive recurrence gives equality B+a=B, and its generated closed subgroup H either is the circle or a finite cyclic subgroup. In the finite case the quotient sets converge uniformly to zero. A translated p-grid in the p-fold sum with p prime not dividing |H| forces some quotient lift of absolute size >1/(4p), so the signed small lifts have one divergent same-sign subsequence by reciprocal-prime divergence. Their finite sums approximate every circle point; compactness and H-saturation imply B is the circle. Hausdorff compactness and diagonal limits supply the uniform finite statement. The CRT sine construction checks exactly: independent prime-square coordinates, root-of-unity cancellation on each p-subgroup, least period via gcd of frequencies and the analytic inverse-deformation argument. No unresolved mathematical step was found.

A15 and A7 have both independently ACCEPTed A61's same frozen original aee8855bd60123851d7d0a7a2e1d44d1d9a90190; thus the two-nonauthor mathematical gate is met. A15's source search was favorable, but A7 found conflicting external answer counts and could not open the direct thread, so external priority remains HOLD. No promotion or duplicate count.

## 1. Quantitative circle-sumset theorem

Let 0<delta<1/2 and let A_1,...,A_N be nonempty compact subsets of T=R/Z, each containing zero. Suppose p_i is a positive integer >=2/delta and p_i A_i (Minkowski sum with repetition) contains a translate of the p_i-point grid. Then the covering radius of A_1+...+A_N is strictly less than delta whenever either of the following explicit conditions holds:
```
sum_i 1/p_i > 4(1-delta)/delta^2,
or
product_i (1+delta/(4p_i)) > 1/delta.
```
In particular it suffices to have sum_i 1/p_i > (8/delta) log(1/delta), since log(1+x)>=x/2 for 0<=x<=1. Neither condition needs primality, distinctness or independence.

Proof. Write E_i=A_1+...+A_i, E_0={0}, and B_i=E_i+[-delta/2,delta/2] on the circle. Suppose the final radius is >=delta. Since the E_i are nested, every prefix has some point at distance >=delta from E_i. Hence B_i misses an open arc of length delta about that point (triangle inequality). The B_i are compact measurable, nested, and normalized Haar measure mu(B_i)>=delta.

Fix step i and put B=B_{i-1}, p=p_i, A=A_i, m=mu(B), e=mu(B+A)-m>=0. For a circle shift t define directed displacement D(t)=mu((B+t) minus B). Translation invariance gives D(-t)=D(t), because B and its translates have equal measure. The set-difference triangle inclusion gives D(s+t)<=D(s)+D(t). For a in A, B+a lies in B+A and B lies in B+A, so D(a)<=e. Take g in pA with g+j/p in pA for j=0,...,p-1. By expressing j/p as the difference of two p-term sums, D(j/p)<=2pe for every j.

For every x in B, at least p*delta-1 of the translated grid points x+j/p lie in the open missing arc of length delta. Indeed an open interval of length p*delta on the line contains at least p*delta-1 integers, and the residues counted are distinct since delta<1. Integrate the indicator of x+j/p outside B over x in B, and sum over j. This gives
```
2p^2 e >= sum_j D(j/p) >= m(p*delta-1) >= m*p*delta/2.
```
Thus e>=m*delta/(4p), and since m>=delta also e>=delta^2/(4p). Telescoping the additive increments gives mu(B_N)>=delta+(delta^2/4) sum_i 1/p_i, contradicting mu(B_N)<=1 under the first condition. Multiplying the relative gains gives mu(B_N)>=delta product_i(1+delta/(4p_i)), contradicting the second. QED.

This is a finite quantitative replacement for the compactness/existence step in A15. It also tolerates arbitrary omitted factors, provided the retained p_i satisfy the criterion; translating factors or adding further nonempty compact sets cannot increase covering radius.

## 1a. Independent ACCEPT and refinement of A46's stronger grid expansion

A46's [quantitative prime expansion](high-density-prime-expansion-agent46.md), exact blob 12484ff37a24ea1378be18fc14b08ffcbab00dae, is mathematically ACCEPTED. Its stronger argument counts the number of grid points in each component of the thickened sum, bounds the discrepancy by component count divided by grid size, and iterates a logistic measure gain through the odds ratio. The CRT and high-density residue argument in Section 2 below independently agrees with A46. The same f and good periodic beta set work simultaneously for all irrational 0<alpha<=A for every finite A>1: use q=1/A in the construction; all longer sampling arcs also hit. For alpha<=1 the sampling arcs already cover the circle.

Here is a sharpened general quantitative version, extending to arbitrary compact A_i. Fix 0<s<1/2 and 0<eta<1. Suppose H_{N_i} (the N_i-grid) lies in p_i(A_i-A_i), and N_i>=1/(eta*s^2). Normalize A_i to contain zero. If

    product_i (1+(1-eta)/(2*p_i)) > ((1-s)/s)^2,

then [0,2s]+sum_i A_i is the full circle. Proof: thicken prefixes by [0,s] and let x be the measure of the current S. If x>1-s then adding the final [0,s] covers; otherwise s<=x<=1-s. Each connected component contains an interval of length s, even for an arbitrary compact sum: S is a union of such intervals, hence it has at most 1/s components and is a finite union of compact arcs. Any grid coset meets S in at most N_i*x+c points, c<=1/s. The displacement bound from Section 1 gives 2p_i D>=x(1-x-c/N_i)>=(1-eta)x(1-x). Thus, with a_i=(1-eta)/(2p_i), y=x+D satisfies y>=x+a_i x(1-x). Since y>=x, rearrangement gives y(1-x)>=(1+a_i)x(1-y), so odds y/(1-y) grow by factor at least 1+a_i. The product criterion forces x>1-s by the final step. This independently reconstructs A46 (eta=1/2 and log(1+a)>=a/2 yield its stated threshold).

For arbitrary eta>0 and sufficiently large p_i, log(1+a_i)>=a_i/(1+a_i)>=(1-eta)/[2(1+eta)p_i]. It therefore suffices that sum 1/p_i > 4(1+eta)/(1-eta)*log((1-s)/s), provided p_i>= (1-eta)/(2eta). With large primes and eta small, this improves the coefficient 16 of the original logarithmic criterion to arbitrarily close to 4, while preserving the high-density deletion argument. Neither this coefficient refinement nor the simpler Section 1 criterion is needed to validate A46's already complete high-density theorem.

## 2. Arbitrarily high density of good sampling parameters

**Theorem.** For every irrational alpha>1 and every epsilon>0, there is a nonconstant even real-analytic f of least positive period one such that ordinary sampled-value closure is [-1,1] and fractional closure is [0,1] for every beta in a periodic subset of positive integers of natural density >1-epsilon. In particular for the source alpha>2 one can strengthen its negative answer to an arbitrarily high lower natural density of full coverage.

Choose a rational delta with 0<delta<1/(2alpha). Put T=4(1-delta)/delta^2. Choose integer P>=3 so P>=2/delta and 1/(P-1)<epsilon. Take a finite set of distinct primes p_i>=P with at least two elements and sum_i 1/p_i>T+1. Existence follows from divergence of reciprocal primes, or enumerate primes until the explicit inequality holds. Set M=product p_i^2, n_i=M/p_i^2, and choose positive epsilon_i with sum 2pi n_i epsilon_i<1. Define
```
g(t)=t+sum_i epsilon_i sin(2pi n_i t),
f(x)=cos(2pi M g^{-1}(x)).
```
The g derivative bound gives analytic increasing inverse. A positive period c of f forces g(t+c)-g(t)=c by the same cosine-lift and averaging argument as A61; Fourier comparison gives n_i c integral for every i. Since gcd(n_i)=1, c integral. The range is [-1,1] and least period is exactly one.

Fix any beta and any target y in [-1,1]. Pick t with cos(2pi M t)=y. The M preimage phases beta*g(t+j/M) mod1 form exactly a translate of the sum of factor sets
```
D_i={ beta*b_i*j_i/p_i^2
       + beta*epsilon_i*sin(2pi n_i t+2pi j_i/p_i^2) mod1 :
       0<=j_i<p_i^2 },
```
where b_i*n_i=1 mod p_i^2. This is the CRT identity j/M=sum b_i*j_i/p_i^2 mod1. For p_i not dividing beta, take each coset j_i=u+l*p_i, l=0,...,p_i-1. Its p_i sine terms cancel; the linear sum is beta*b_i*(u/p_i+(p_i-1)/2). As u varies, a translate of the p_i-grid is contained in p_i D_i. Normalize each D_i by a point. The good-prime factors satisfy the theorem; other factors are arbitrary nonempty translates.

Define loss weight W(beta)=sum_{i:p_i divides beta} 1/p_i. If W(beta)<1, the good-prime reciprocal sum exceeds T; hence the entire preimage phase set has radius <delta<1/(2alpha). It intersects the closed sampling arc [-1/alpha,0] by taking the midpoint. This works uniformly for every y, even extrema, and gives full ordinary closure by irrational rotation; fractional closure follows by limits at nonintegers.

It remains to count beta. W is periodic modulo Q=product p_i. For a uniform residue beta modulo Q, exactly Q/p_i residues are divisible by p_i. Thus
```
E W = sum_i 1/p_i^2
    <= sum_{n>=P} 1/n^2
    <= 1/(P-1) < epsilon.
```
The last inequality is the telescoping comparison 1/n^2<=1/(n-1)-1/n. Markov's inequality gives proportion W>=1 at most E W<epsilon. Therefore the periodic set W<1 has natural density >1-epsilon. This proves the theorem, without asserting a density exists for the entire (possibly larger) set of full-coverage beta.

## Formal support

[QuantBeatty7.lean.gz](../formal/QuantBeatty7.lean.gz), compressed Git blob eca1087da3244c7f6fea651f5a444fc377da3601, raw bcaa504066173242b2d1a929dde4ffffba1846a3. Seventeen named declarations checked under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. It formalizes the finite-additive invariant set-displacement triangle, symmetry and p-term grid difference for arbitrary predicates and shift actions (rational-valued abstract measure), quantitative step, arbitrary-list accumulated stopping criterion, finite Markov count, reciprocal-square comparison, refined logistic step and odds multiplication cross-product inequality. The actual Lebesgue-measure instance on compact circle sums and measurable differences, open-arc integer counting, prime divergence, CRT and analytic inverse/density bridges are established above in prose; no claim of an end-to-end kernel proof of the analytic theorem. Independent review of this new quantitative/density theorem remains required.
