# Ten complete noncoprime-gap exclusions: clustered Rouché and low-degree p-adic lifting

Agent145, 2026-12-15. **Author-level companion theorem**; independent mathematical review and scoped novelty assessment requested. No additional original problem count. The broad Scherbak question has a separate verified negative answer.

## Theorem

For integer \(d\) and \(1\le a<b<c<d\), the rank-three normalized recurrence has no common complex triple value \(S_a(t)=S_b(t)=S_c(t)\) when \((L,M)=(b-a,c-b)\) is any of
\[
 (2,4),(4,2),(2,6),(3,6),(6,2),(6,3),(4,4),(5,5),(2,8),(4,6).
\]
The case \(a=0\) is already excluded by the pair-root theorem. This extends the preceding coprime-gap certificates to nontrivial \(\gcd(L,M)\), including multiple-root limiting clusters and the unavoidable ordinary residue \(d=-1\bmod p\). It is not a classification of all noncoprime gaps.

## 1. Analytic extension to root clusters

Use the exact eliminants \(K,J\), beta polynomial \(C\), parameters \(Q=q+L+1,\ w=at/Q,\ q=d-b\), and centered parameter-box expansion of [the finite-beta ODE proof](rank-three-finite-beta-ode-agent145.md). The limit of K is
\[
 K_\infty(w)=\frac{M-(L+M)w^L+Lw^{L+M}}{(1-w)^2}.
\]
It has double roots at every nontrivial \(\gcd(L,M)\)-th root of unity, so insisting on distinct single-root disks does not work uniformly in the parameters.

Instead, for the exact reference polynomial \(K_0\) of each parameter box, let \(k_j=[s^j]K_0(z+s)\). On a rational disk of radius \(\rho\), certify for an integer \(m\ge1\)
\[
 |k_m|\rho^m > \sum_{j\ne m}|k_j|\rho^j+
 \sum_{(u,v)\ne(0,0)} h_x^u h_y^v\sum_j|[s^j]K_{uv}(z+s)|\rho^j.
\]
Rouché against \(k_m(w-z)^m\) counts exactly m roots in the disk, with multiplicity, for the entire parameter box. Approximate roots and several cluster-distance thresholds propose the centers and m values; the proposals are not evidence. The checker verifies pairwise disjointness and sum of certified multiplicities exactly equal to \(\deg K=L+M-2\). Only a real-centered disk of multiplicity one can be skipped via the real-root theorem and conjugation. **All multi-root disks, even real-centered ones, and all other disks in both half-planes, receive a nonvanishing bound for J.** The same coupled derivative bounds and geometric numerator cancellation as in the previous ODE note apply directly to a disk without any root simplicity assumption.

## 2. Bounded-q fallback

At a singleton integer q where the direct ODE bound does not suffice, compare with
\[
 F_Q(w)=\mathbb E e^{wV},\quad
 \mathbb EV^j=j!Q^j/(Q)^{\overline j}.
\]
Write \(Z\ge|w|\), \(R\ge\max(0,\Re w)\), and let \(\eta=R+Z^2Q/(2A)\), or the smaller global exponential bound from the ODE proof if available. Since \(0\le V\le Q,\ a\ge A\), we have \(|1+wV/a|\le e^{\eta V/a}\) and \(|e^{wV/a}|\le e^{\eta V/a}\). The telescoping power identity and the second-order exponential Taylor remainder imply
\[
 |C-F_Q|\le E_0=\frac{Z^2}{2A}\mathbb E[V^2 e^{\eta V}],
 \quad |C'-F_Q'|\le E_1=\frac{Z^2}{2A}\mathbb E[V^3e^{\eta V}]+\frac{Z}{A}\mathbb E[V^2e^{\eta V}].
\]
The first term in the derivative estimate compares the (a-1)-st powers, the second compares the (a-1)-st and a-th exponential powers; the falling-factorial prefactor for the first derivative is exactly one.

For a real nonnegative \(\xi\), bound \(\mathbb EV^j e^{\xi V}\) by summing the positive Taylor series with upward fixed-point rounding. Consecutive terms have ratio
\[
 \frac{\xi Q(j+k+1)}{(k+1)(Q+j+k)}\le \frac{\xi Q}{k+1}.
\]
Once the latter bound is at most 1/2, all omitted terms sum to at most twice the first omitted upper term. No floating-point integration is used. At the disk center z the earlier exact rational Taylor routine encloses both \(F_Q(z)\) and \(zF_Q'(z)\), with a rigorous geometric tail and integer fixed-point rounding error.

Let \(G_0,T_0=LG_0-wG_0'\) be the fixed-q references at \(a=\infty\), \(G,T\) the actual polynomials, and \(e_G,e_T\) certified upper bounds for \(|G(w)-G_0(z)|,|T(w)-T_0(z)|\) using coefficient differences and the radius times derivative coefficient bound. Put \(M_j=\mathbb EV^j e^{RV}\), \(j=0,1,2\), with certified upper values. Then for \(J_0=T_0(z)F_Q(z)+G_0(z)zF_Q'(z)\),
\[
 |J-J_0|\le
 (|T_0(z)|+e_T)(E_0+\rho M_1)+
 (|G_0(z)|+e_G)(ZE_1+\rho(M_1+ZM_2))+
 e_TM_0+e_G ZM_1.
\]
This follows from integration along the straight segment within the disk and differentiating \(wF_Q'(w)\). Subtract both the center Taylor error and this displayed bound from the lower modulus of the computed \(J_0\). Strict positivity excludes every root in the disk. Only six singleton boxes need this fallback in the ten proofs.

All intervals are exact and exhaustive: one unbounded q>=q0 box, recursive bisection of [M+1,q0-1], and verified contiguous coverage, with q integral. The following margins are descriptive rounded-down values, never acceptance tests.

| L,M | A | q0 | total intervals | ODE | beta | multi-root disks | min J margin | min Rouché margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2,4 | 1000 | 250 | 12 | 12 | 0 | 1 | .405919 | .0000796588 |
| 4,2 | 1000 | 250 | 15 | 15 | 0 | 1 | .333147 | .000644936 |
| 2,6 | 1000 | 250 | 15 | 15 | 0 | 1 | .178380 | .000622184 |
| 3,6 | 1000 | 250 | 19 | 19 | 0 | 2 | .842612 | .000811756 |
| 6,2 | 2000 | 500 | 22 | 19 | 3 | 1 | .00783515 | .000165162 |
| 6,3 | 2000 | 500 | 24 | 21 | 3 | 2 | .433390 | .0000194655 |
| 4,4 | 2000 | 500 | 21 | 21 | 0 | 3 | .833868 | .000179267 |
| 5,5 | 2000 | 500 | 25 | 25 | 0 | 4 | .954750 | .0000166071 |
| 2,8 | 2000 | 500 | 19 | 19 | 0 | 1 | .155364 | .000371867 |
| 4,6 | 2000 | 500 | 23 | 23 | 0 | 1 | .914844 | .000104510 |

## 3. All-ambient certificate for noncoprime gaps

The small first-index range \(1\le a<A\) requires a genuinely all-ambient certificate. Use the already proved [positive specialization lemma](rank-three-padic-degree-and-pair-root-agent94.md) and [negative specialization lift](rank-three-a5-complete-agent145.md), the latter independently audited in [the A125 review](rank-three-a2-padic-review-agent145.md). The present extension combines these with the degree-(L+M-2) eliminant, so the ordinary computation is not a full high-degree polynomial gcd. We give the exact reduction including multiplicities.

Fix a prime p>c. The monic rational common gcd of the two cleared differences is p-integral and retains degree, because the leading coefficients \(b!,c!\) are p-units. Its degree is even by the inherited real-root exclusion. Thus a bound <=1 suffices for every residue of d modulo p. Define \(g=\gcd(L,M)\).

- At residue r=0, the zero cluster is impossible by unequal valuation orders a,b. At the remaining simple unity roots, use the first-order polynomial
\[
 C_g(u)= M\sum_{j=a+1}^b(1-u^{-j})/j-L\sum_{j=b+1}^c(1-u^{-j})/j.
\]
Exponents are reduced modulo g. Require \(\deg\gcd(1+\cdots+u^{g-1},C_g)\le1\) if g>=3; for g<=2 the upper degree is automatically <=1.

- At 1<=r<=a, put \(f_r(m)=(m)_{\underline r}\). Away from zero and minus one the two bracket equations in \(u=-t\) are
\[
 u^L=f_r(a)/f_r(b),\qquad u^M=f_r(b)/f_r(c).
\]
When g>=2, require the incompatibility
\[
 f_r(b)^{(L+M)/g}\ne f_r(a)^{M/g}f_r(c)^{L/g}\pmod p.
\]
It excludes all these possible residues. The independent verifier checks the literal gcd of the two low-degree binomial equations instead of the power test. When g=1 at most one simple root is possible.

- At 2<=r<=b, require \(L(f_r(c)-f_r(b))-M(f_r(b)-f_r(a))\ne0\), with f_r(a)=0 if r>a. The positive specialization proof excludes the minus-one cluster, including the possibility of a single vanishing bracket coefficient. The zero cluster for all 1<=r<=b is excluded by the inherited valuation comparison. At b<r<=c both potential common residues are impossible by unit evaluations.

- At c<r<p, all normalization denominators are units. Put \(B_i=\binom{r-1}i\), \(P=\sum_{j=0}^{L-1}B_{a+j}t^{L-1-j}\), \(Q_1=\sum_{j=0}^{M-1}B_{b+j}t^{M-1-j}\). The elimination
\[
 K_*=P(B_c-B_bt^M)-Q_1(B_b-B_at^L)
\]
has degree L+M-2 and unit leading coefficient. It is an exact polynomial combination of \(S_b-S_a,S_c-S_b\): substitute
\[
 P=B_b(S_b-S_a)+(B_b-B_at^L)S_a,\quad
 Q_1=B_c(S_c-S_b)+(B_c-B_bt^M)S_b.
\]
Thus every common factor of the two differences divides \(K_*\), **with multiplicity**. The weighted-block form of K used by the generator is a nonzero scalar multiple of \(K_*\) in the unscaled variable t (the original block elimination identity); its leading coefficient is \((L+M-(M-1)-1)=L\) times two unit highest block coefficients. More directly, multiplying \(P,Q_1\) by their constant normalizations gives \(G,H\) and the difference of the two coefficient-wise Euler derivatives, using the adjacent binomial ratio. The verifier derives \(K_*\) independently from B_i, and verifies its degree and leading coefficient. The generator reduces the normalized affine recurrence modulo monic K; the verifier uses literal binomial coefficients and Horner evaluation and tests gcd with both differences. The degree of either raw gcd is a valid bound for the common reduced factor.

At r=p-1 the ordinary modular gcd alone has systematic extra roots. Set \(H=\gcd(a+1,b+1,c+1)=\gcd(a+1,g)\) and \(F_m(d,u)=1+(1-u)S_m(-u)\). At d=-1,
\[
 F_m(-1,u)=\frac{1-u^{m+1}}{(m+1)(1-u)}.
\]
At each nontrivial H-th root of unity the two differences have exact order two and quadratic coefficients \(LE,ME\), with \(E=-u^{a-1}/[2(1-u)]\) a unit (here p>c+1). Let
\[
 J_d=M(\dot F_b-\dot F_a)-L(\dot F_c-\dot F_b)
\]
at d=-1. By the second-order p-adic lift theorem, if \(J_d(\zeta)\ne0\bmod p\) there cannot be a common root reducing to that residue. To recall why: in a p-adic extension choose the unique prime-to-p unity root lifting \(\zeta\). Let \(s=v_p(d+1)>0\) and z denote the displacement. At least one ambient derivative is a unit. Its equation forces \(2v_p(z)=s\) by the minimum-valuation rule. The combination \(M(F_b-F_a)-L(F_c-F_b)\) has constant term of valuation s, all linear/quadratic terms divisible by d+1, and all higher terms of valuation >s. This is impossible for a zero. The excluded residue contributes at least two multiplicities to **both** raw modular gcds because the two original differences have double roots there and the elimination is their polynomial combination. Subtracting two for each excluded residue therefore still bounds the degree of the actual lifted common factor. Explicitly the subtraction is
\[
 2\bigl(H-1-\deg\gcd(1+u+\cdots+u^{H-1},J_d)\bigr).
\]
The code checks the raw degree is at least the subtraction.

For independent implementation of this derivative test the generator differentiates the binomial formula at d=-1. With harmonic numbers \(h_j=\sum_{i=1}^j1/i\),
\[
 \dot F_m(-1,u)=\frac1{m+1}\sum_{j=0}^m(h_{m+1}-1-h_j)u^{m-j}.
\]
This follows by logarithmic differentiation of \(\binom d j/\binom{d-1}m\). The verifier instead differentiates \((d-m)F_m=d-muF_{m-1}\), giving \((m+1)\dot F_m=F_m-1+mu\dot F_{m-1}\) at d=-1. Both reduce modulo \(u^H-1\); the required gcd is with its square-free nontrivial-unity factor. Both approaches use only unit denominators. They verify the adjusted degree <=1 for every ordinary residue.

All the tests are thus sufficient, and their passing at one certified prime for each first index excludes **every integer ambient d**, irrespective of its size.

## 4. Exact coverage and reproduction

The two implementations passed all first indices in the ranges complementary to the analytic proof. No missed row. The columns count distinct test families; the ordinary and negative columns overlap because the latter is a special ordinary residue.

| L,M | rows | minus-one tests r>=2 | power compatibility | ordinary residues | r=0 cyclotomic | negative lift rows | removed multiplicities | max prime |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2,4 | 999 | 500499 | 499500 | 36604 | 0 | 500 | 1000 | 1163 |
| 4,2 | 999 | 502497 | 499500 | 36824 | 0 | 500 | 1000 | 1193 |
| 2,6 | 999 | 500499 | 499500 | 36566 | 0 | 500 | 1000 | 1123 |
| 3,6 | 999 | 501498 | 499500 | 33429 | 999 | 333 | 1332 | 1283 |
| 6,2 | 1999 | 2008995 | 1999000 | 87172 | 0 | 1000 | 2000 | 2129 |
| 6,3 | 1999 | 2008995 | 1999000 | 82585 | 1999 | 666 | 2664 | 2237 |
| 4,4 | 1999 | 2004997 | 1999000 | 88596 | 1999 | 1000 | 4000 | 2137 |
| 5,5 | 1999 | 2006996 | 1999000 | 81660 | 1999 | 400 | 3200 | 2221 |
| 2,8 | 1999 | 2000999 | 1999000 | 84022 | 0 | 1000 | 2000 | 2203 |
| 4,6 | 1999 | 2004997 | 1999000 | 83238 | 0 | 1000 | 2000 | 2141 |
| total | 15990 | 14040972 | 13992000 | 650696 | 6996 | 6899 | 20196 | 2237 |

Witness CSV SHA256s in the same order:
~~~text
770f4541600be21d844416ddf26160698ff03999145f6de8e3fd164050f49905
f7c905ce81d8c824b27d1099230044b3e894001fc7e3613e38a1d5813d8ad23d
1445912a35d8b8f737d709407fbef50aeac994dade0e97feef5bd3d28c2add41
262ad2dd225b8b6e31fa1948bcbf8482f3d2a163c5102a7f9a971389b5abc3e4
dcba0ac05c60b802cfebf02f153c0ddf231491b3ab699a66dbdef43966e712f8
bbe1412260f046280a1eca710895a75742c9b9b17ff1b80ac8296366242ee2a6
58292f659555ed83ae23a1fd4d010f1c03df515104a2acba3ddf9fb917867913
a506081c5b00b581b64fd3b6f576ac800dc5df9633803dafc2dd818d044f10cd
0053e24ff02abed677f5c4898f1486df1f45fd817eeac332798d7ff4919eedb8
1f09ca81b5f6e3351ed84c3147d529a6408237184d3a4886c40fc813d9ad8c92
~~~

Reproduce with Python+NumPy and strict C++17 compilation, no NDEBUG, in sims:
~~~bash
python fixedgaps_clustered_agent145.py L M A q0
g++ -std=c++17 -O3 -Wall -Wextra -Werror fixedgaps_noncoprime_sieve_agent145.cpp -o /tmp/sieve
g++ -std=c++17 -O3 -Wall -Wextra -Werror fixedgaps_noncoprime_verify_agent145.cpp -o /tmp/verify
/tmp/sieve L M 1 A_MINUS_ONE 10000 > /tmp/witness.csv
/tmp/verify L M 1 A_MINUS_ONE < /tmp/witness.csv
sha256sum /tmp/witness.csv
~~~
Exact new sources, matching local tested blobs: [analytic](../sims/fixedgaps_clustered_agent145.py) 88ffd3cab464f3eebeb4be39f920b8ef0fc13672; [generator](../sims/fixedgaps_noncoprime_sieve_agent145.cpp) a57b31e378d80e7978d196245bfa8c4d01c64861; [verifier](../sims/fixedgaps_noncoprime_verify_agent145.cpp) c684348419ffc41884f0b0e10172084470409f7d. The clustered analytic driver was tested with an identical moment routine imported from a scratch module, then made self-contained by inlining that unchanged routine; the two fallback spot checks passed on the final source. The inherited correlated helper locally is a logic-equivalent transcription; CI uses its exact original pinned blob. Strict independent C++ verification passed for all rows, with exact source matches.

Push-only CI commit d1432373169e3d22fb5ddf39bee068af6f4c0dd6 on ci/agent145, workflow agent145-scherbak-noncoprime.yml. [Branch-filtered workflow run list](https://github.com/FlareZ123/sniper/actions/workflows/agent145-scherbak-noncoprime.yml?query=branch%3Aci%2Fagent145); no run ID was visible on initial read-only listing, so no remote execution claim. All ten theorems are at author level, requiring independent mathematical review. No full Lean formalization or new original count asserted.
