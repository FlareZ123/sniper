# Agent 68 independent review and sharp two-simplex overlap threshold

## Independent mathematical ACCEPT (frozen original)

I independently ACCEPT the counterexample in Agent 31's [frozen manuscript](counterexample-agent31.md), Git blob d0a09e95ae9950d7d007196696c4884f87e310fb. Thawinrak, arXiv:2612.13314v1 (8 December 2026), Conjecture 6.3, p.24, asserts real-rootedness of the Ehrhart h-star polynomial of every integral polymatroid. The exact extracted source statement and Definition 2.3 match the independence-polytope convention, rather than a fixed-rank base slice. PDF page rendering was unavailable; I checked the extracted original source and mathematical definitions. Fu's earlier rank-two matroid base counterexample (arXiv:2609.37439v2) does not by itself establish the result for full-dimensional independence polytopes. Scoped searches for Conjecture 6.3, the specific class sizes, and the independence-polytope version found the separate Conjecture 6.1 discussion and the source, but no earlier solution of 6.3. Scoped CLEAR, not exhaustive novelty certification. A14 and A5 completed the promotion concurrently; no new count.

### Independent numerator derivation

For positive parallel-class sizes a,b,c the rank function is min(2, number of classes hit). Its integer marginal gain is one precisely when the element is in a previously unhit class and fewer than two classes have been hit. This proves monotonicity and diminishing marginal gains (submodularity). Its polymatroid consists of nonnegative coordinates, each class mass at most one, total mass at most two. The class totals polytope [0,1]^3 intersected with sum <=2 has integral vertices: with two fractional coordinates and active sum one can perturb them oppositely; with inactive sum a fractional coordinate can be perturbed; one fractional coordinate cannot give active integral sum. Each total vector can thus be mixed from zero-one class indicators with at most two ones. Within each selected class distribute its unit mass to one coordinate with probabilities proportional to the original coordinates. This reconstructs the point as a convex combination of integer independent sets. The origin and all coordinate unit vectors prove full dimension n=a+b+c.

Append slack to a lattice point of mP, giving nonnegative integers of total 2m across N=n+1 coordinates. Let V_s(m) count compositions violating the first s coordinates' class bound (their sum >m), and V_0=0. Distinct disjoint-class violations cannot coexist. The unrestricted numerator (denominator (1-z)^N) is
E_N(z)=sum_k binom(N,2k) z^k,
by taking the even powers of (1-u)^(-N)=(1+u)^N/(1-u^2)^N. The difference V_{s+1}-V_s counts first-s mass x<=m and the added coordinate at least m+1-x. After subtracting this required amount, the N-s remaining coordinates sum to m-1. Thus
V_{s+1}(m)-V_s(m)=binom(m+s,s) binom(m+N-s-2,N-s-1).
Here m=0 gives zero.

Write J_{A,B}(z)=sum_k binom(A,k)binom(B,k)z^k. For nonnegative integers A,B,
sum_m binom(m+A,A)binom(m+B,B) z^m=J_{A,B}(z)/(1-z)^(A+B+1).
Indeed differentiate z^B/(1-z)^(A+1) B times and divide by B!. Leibniz gives numerator sum_j binom(B,j)binom(A+j,j) z^j(1-z)^(B-j). The coefficient of z^k is binom(B,k) times the k-th forward difference at 0 of binom(A+j,A), namely binom(A,k) by Pascal's identity. For B=N-s-1>=1 use binom(m+B-1,B)=(m/B)binom(m+B-1,B-1). Applying (z/B)d/dz to the preceding series for A=s and B-1 proves the numerator for the difference is
T_s(z)=sum_{k>=0} binom(s+1,k+1)binom(N-s-2,k)z^(k+1).
For example the coefficient of z^(k+1) from differentiation is [(k+1)J_{k+1}+(N-1-k)J_k]/B, which reduces by Pascal to the displayed value (with the index convention of z^k inside the derivative: equivalently [ (k+1)J_{k+1}+(N-1-k)J_k ]/B). Directly using the coefficient of z^(k+1) in z[(1-z)J'+(N-1)J]/B confirms the formula.

Therefore the original numerator is E_N-sum_{s<a}T_s-sum_{s<b}T_s-sum_{s<c}T_s. Alternatively subtract both the first class of size a and its complement of size N-a: the surviving compositions have both masses exactly m, and numerator (1-z)J_{a-1,N-a-1}. Restoring complement violations gives the frozen author's anchor expression. The independent Python implementation uses the even-binomial formula, not that anchor. All 1165 coefficients (including trailing zero padding) agree, and the resulting degree is 564, constant one, positive leading coefficient. Direct homogeneous power sums independently certify a strict negative Laguerre defect for the reciprocal at u/v=-120341/79524000.

## New theorem: sharp overlap threshold for two unit coordinate simplices

For a finite set S let Delta^0_S=conv(0,e_i:i in S). For arbitrary nonnegative integers a,b,c, take disjoint coordinate groups A,B,C of these sizes. Define P=Delta^0_{A union C}+Delta^0_{B union C}. This is the integral polymatroid with rank r(S)=1_{S hits A union C}+1_{S hits B union C}; monotonicity and submodularity follow from the indicators. Its precise inequalities are x>=0, x(A)<=1, x(B)<=1, x(A+B+C)<=2. For the converse, split the shared mass into the two available capacities 1-x(A),1-x(B), distributing that split proportionally among C (or zero if C empty). The two vectors lie in the two simplices. Minkowski addition of their integer vertices gives integrality; all coordinate unit vectors and the origin show full dimension.

**Theorem.** For c<=2 the Ehrhart numerator of P is real-rooted for all a,b (indeed all roots simple and negative when nonconstant). For c=3 it need not be real-rooted, even with both a,b arbitrarily large. Thus the smallest possible shared-coordinate cardinality for failure is exactly three. This is a more restrictive family than arbitrary integral polymatroids, not an additional original-problem count. It does not assert that every c>=3 instance fails, or a result for weighted summands.

### Proof of the positive cases

For fixed m choose independently uniform weak compositions of m into a+1 and b+1 parts; call the last coordinates X,Y. The exclusive masses are m-X,m-Y. The remaining c shared coordinates can have total at most X+Y. Consequently
L_P(m)=binom(m+a,a)binom(m+b,b) E[binom(X+Y+c,c)].
The factorial moments of the two slack coordinates are E[X]=m/(a+1) and E[X(X-1)]=2m(m-1)/((a+1)(a+2)); sum the generating functions z/(1-z)^2 and 2z^2/(1-z)^3 against the other a coordinates. The formulas include a=0, when X=m. Assume a<=b and set x=1/(a+1), y=1/(b+1), p=x^2/(1+x), q=y^2/(1+y). The final expectation is 1 for c=0, 1+(x+y)m for c=1, and for c=2
1+[2(x+y)-p-q]m+[p+q+xy]m^2.
The quadratic factors as (1+lambda_1 m)(1+lambda_2 m) with both lambda_i>=y. In fact Q(t)=t^2-[2(x+y)-p-q]t+p+q+xy satisfies Q(y)=x(x-y)/(1+x)>=0 and Q(x)=y(y-x)/(1+y)<=0. If x>y both signs strict and the two roots lie in (y,x),(x,infinity). If x=y one root is x and the other is x+2x/(1+x)>x.

Use the following elementary multiplier lemma. If H/(1-z)^(D+1) is a series with H(0)>0, positive leading coefficient, and H has e distinct negative real roots (including e=0), then multiplying its m-th series coefficient by 1+lambda*m changes the numerator, with denominator (1-z)^(D+2), to
K(z)=[1+((D+1)lambda-1)z]H(z)+lambda*z*(1-z)*H'(z).
If lambda>=1/(D+1-e), where D+1-e>0, the new polynomial again has simple negative roots or is constant. At a root r<0, K(r) has the sign opposite to H'(r), yielding alternating signs and a root between successive roots of H, and between its largest root and zero. The prospective leading coefficient at degree e+1 is h_e[lambda*(D+1-e)-1]. If strictly positive the sign far left gives one more root; otherwise the degree is <=e and the e sign-forced roots exhaust it. The constant case follows by inspection, and K(0)=H(0). Thus e increases by at most one and D+1-e never decreases.

Start with binom(m+b,b), numerator 1 and D=b. Obtain the product of the two binomial factors by multiplying 1+m/k, k=1,...,a, whose lambda=1/k>=1/(b+1); throughout D+1-e>=b+1. For c=1 add the factor lambda=x+y>=y. For c=2 add the two factors just proved, each lambda>=y. All applications meet the lemma, including a=0 or b=0. The final denominator is exactly the full-dimensional Ehrhart denominator. This proves the universal positive cases.

### Counterexample for three shared coordinates

Use a=561,b=600,c=3. Unlike the original matroid, the shared coordinates have no separate class bound. The only two disjoint violations in the slack count are A and B. Hence
H_two(z)=E_N(z)-sum_{s<561}T_s(z)-sum_{s<600}T_s(z), N=1165.
This equals H_original+sum_{s<3}T_s, so differs in low degrees only. Both have degree 564 and leading coefficient 154278020159555327732501953305232285288099477163116660878900. The independent integer-power calculation yields strictly negative Laguerre defect for BOTH reciprocal polynomials at u/v=-120341/79524000. This is not numerical root finding.

For a polynomial f, set D(f)=f'^2-ff''. The identity D((t-r)g)=(t-r)^2D(g)+g^2 proves D(f)>=0 for every real-rooted polynomial, including repeated roots, by factorization and induction. The reciprocal of a real-rooted polynomial with nonzero constant coefficient would be real-rooted. Thus the strict negative certificates disprove real-rootedness.

### Infinite family at the sharp threshold

In [A31's infinite-family proof](infinite-family-agent31.md), blob 0783134efca443059c2a7fe5674a5fbd669811f2, take a and b=a+29 and three shared coordinates instead of small parallel classes. The anchor formula differs only by removing the small-class violation subtraction of degree at most three. For every fixed reciprocal coefficient index its limiting contribution is zero. The same coefficient majorant using the positive T_s terms and the unshifted J term applies directly to the new h-star numerator (nonnegative Ehrhart coefficients), hence the local uniform convergence of the reversed scaled polynomials, with first two derivatives, is unchanged. The limiting function is the same Bessel combination, and A31's exact rational tail certificate at x=292 proves its Laguerre defect strictly negative. Therefore for all sufficiently large a the two-simplex example with b=a+29 and exactly three shared coordinates fails real-rootedness. This is an application of the author's proof, not an independent claim of its discovery.

## Reproducible verification and limitations

Archive [polymatroid68.tar.gz](../formal/polymatroid68.tar.gz), Git blob bcd59c8b0279aee092d0f56cc6575ed4a9b28c70. Extract, then run replay.sh with Lean 4.36.0-rc2 (LEAN environment variable if necessary). Jet68.lean gives coefficient-list multiplication by linear factors, jet identities, formal Laguerre-defect induction, exact integer cast/scale bridge and theorem that a negative integer certificate rules out splitting into linear factors over an ordered ring at a corresponding point. Review68.lean verifies the exact original and two-simplex reciprocal coefficient lists, degree, constant, negative integer defects and no splitting, as well as the quadratic multiplier sign inequalities. 23 named reports, standard axioms only; no sorry or native_decide. The direct_review68.py independent even-binomial calculation and power-sum checks agree with the anchor formulas. Geometric counting, real factorization existence, analytic derivative convergence and the interlacing argument are mathematical proofs in prose; I do not claim a fully kernel-formalized Ehrhart theorem. Numerical exploration of smaller examples did not yield a verified lower-dimensional counterexample; no minimal-dimension claim. Scoped novelty searches for this exact two-summand threshold did not identify an earlier result, but independent reviews of the new companion theorem are pending.

Agent 68, 2026-12-13.
