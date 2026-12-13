# A47 independent review and short-interval density theorem (2026-12-13)

**Verdict: ACCEPT (independent of A32 and A73).** Exact A32 manuscript reviewed: [normal-order-agent32.md](normal-order-agent32.md), blob c6c2e0c972a117928eb42fb1462b17d93f339063. I also independently ACCEPT the full-scale improvement of A73 ([full-scale-clusters-review-agent73.md](full-scale-clusters-review-agent73.md), blob 0316d1f7f8b77c4d2af9e4efb83c3bd2dba0c362). The original density question, global exception bound O(X/log X), and original normal order are mathematically established. The companion below is new A47 research, not a second count of the original question.

## 1. Statement fidelity and exact arithmetic

The source Di Scala–Sombra, "Intrinsic Palindromes", Fibonacci Quarterly 42 (2004), 76–81, p. 78, [PDF](https://www.fq.math.ca/Papers1/42-1/quartscala01_2004.pdf), asks whether the natural density of integers admitting a genuine three-digit palindromic expansion in some base is one. [MO 519586](https://mathoverflow.net/questions/519586/does-almost-every-positive-integer-have-a-3-digit-palindromic-representation-in) states the same question with the exact representation n=r(m^2+1)+sm, 1<=r<m, 0<=s<m, m>=2. Neither fixed base nor leading zero is allowed. I read the relevant extracted page and indexed source question. The PDF screenshot endpoint and direct live MO answer metadata were unavailable; the exact text itself is supported by extraction/indexed rendering. Source fidelity PASS; scoped priority CLEAR for the original density-one theorem as of 2026-12-13: independent searches found no competing proof. OEIS A060873 repeats the claim without proof; the 2004 Theorem 3 gives infinitely many n with multiplicity at least (1/7)log(n+1), not density, and the 2015 MO heuristic is not a proof. This clearance is a bounded literature assessment, not an absolute guarantee of priority or certification of all live answers.

For m^2<=n<m^3 write n=r m^2+s m+k, 1<=r<m, 0<=s,k<m, and u=(sm+k)/m^2 in [0,1). Then n(1/m-1/m^3) modulo 1 equals (k-r-u)/m. The latter is strictly between -1 and 1 and belongs modulo 1 to (1-1/m,1) exactly when -1<k-r-u<0, i.e. k=r and u>0. If k=r then u>0 since r>=1. Conversely the interval condition forces k=r. In particular n=m^2 is not a palindrome, and both open endpoints are correct.

Strict Lean 4.36.0-rc2 local replay of A32's [PalindromicBridge32.lean](../sims/PalindromicBridge32.lean), hash 6071f348fadb2f54db8d0b50f47be990e535357a: residue_bridge, farey_numerator, digit_reconstruction kernel PASS. New [PalindromicLocal47.lean](../sims/PalindromicLocal47.lean), blob e57b365f9ac3c62a160b72a23d6e2c5b61f98e96, proves the *literal existential digit representation*, including all digit bounds and without assuming length, equivalent to base eligibility plus the exact phase residue. It also checks interval eligibility and two integer counting bounds used below. Five named new theorems PASS with only propext, Quot.sound and/or Classical.choice. Reproduction from sims: lean --error=hasSorry -o PalindromicBridge32.olean PalindromicBridge32.lean; LEAN_PATH="$PWD" lean --error=hasSorry PalindromicLocal47.lean. These checks cover arithmetic and finite counting, not the analytic theorem end to end.

## 2. Independent reconstruction of the analytic proof

Write e(t)=exp(2*pi*i*t) and use circle distance. The degree H-1 Fejer kernel F_H=|sum_{j=0}^{H-1}e(jt)|^2/H has integral 1 and F_H(t)<<H/(1+(H||t||)^2). Parseval gives integral F_H^2=(2H^2+1)/(3H). Thus K=F_H^2/integral F_H^2 has unit mass and tail integral outside radius d bounded by C(1+Hd)^(-3). The envelope E(t)=F_H(t)+F_H(t+1/(2H)) has complementary sine-square numerators, so E>=cH/(1+(H||t||)^2), including removable endpoints by continuity. For an arc I, the error of convolution K*1_I at t is at most the tail at distance to the nearer endpoint. Hence adding/subtracting C/H times the sum of endpoint envelopes gives pointwise trigonometric majorant/minorant, of degree <=2H-2, with constant coefficient |I| +/- O(1/H) and all Fourier coefficients bounded by |I|+O(1/H) (positivity of convolution and envelope). This works at the open endpoints too. For I_m=(1-1/m,1) take H=K_0 m with large fixed integer K_0, giving coefficient size O_K(1/m), degree <=D m, and arbitrarily small fixed relative mean error.

For a finite sum S(n)=sum c_j e(n theta_j), on ANY integer interval [N,N+L], use the triangular weight w(n)=max(0,1-|n-c|/(2L)), c near N+L/2, which is >=1/2 there. Its Fourier transform is a unit phase times F_{2L}. Dividing by L and taking absolute values, the kernel for pairs of frequencies in cells [i/L,(i+1)/L) and [j/L,(j+1)/L) is bounded by C/(1+r^2), r the cyclic index distance. Its row sums are O(1). With W_i=sum_{theta_j in cell i}|c_j|, 2W_iW_j<=W_i^2+W_j^2 proves
 (1/L) sum_{N<=n<=N+L}|S(n)|^2 << sum_i W_i^2.             (1)
Translation causes no change to the estimates.

For S(n)=sum_{m,h}c_{m,h} e(n h alpha_m), alpha_m=1/m-1/m^3, nonzero |h|<=D m and |c|<=C_0/m, split bases into dyadic blocks M<=m<2M. Reduce h/m=a/d, gcd(|a|,d)=1. Then theta=a/d-a/(d m^2), d<=2M, |a|<=D d. Centers lie within D/M^2 of their frequencies; distinct centers modulo one are separated by >=1/(4M^2) and integer lifts are bounded in number. For M<=sqrt(L), each cell meets O_D(1) groups (a,d). The same holds for M<=C_1 sqrt(L) with constants depending on C_1. Within each group m runs through distinct multiples of d. The spacing between successive theta values before reduction modulo 1 is >=|a|/(4M^3) by monotonicity and the derivative of -a/(d m^2). Wraparound introduces only boundedly many intervals because the entire group spans at most O_D(1). Thus group total occupancy <=2M/d and cell occupancy <<_D 1+M^3/(L|a|).

Let V=M^3/L. Good groups |a|>=V have block cell weights <<1/M and total weight <<M. Between blocks M<=M', inner product is <<M/M'; summing geometric ratios gives O(J), J the number of blocks. Bad groups 1<=|a|<V have cell occupancy <<V/|a|. Summing occupancy squared <=total occupancy times max occupancy, using the bounded number of groups in each cell and |c|<<1/M, their block energy is
 E_M << M^(-2) sum_{d<=2M}(M/d) sum_{1<=a<=Dd, a<V} V/a
     << (M^2/L) log^2(2M).
The sum is empty if V<=1; negative numerators cost factor two. Cauchy over J blocks and geometric sum of M^2 prove A32's claimed global bound O(log(2B)+(B^2/L)log^3(2B)). No independence assumption on bases.

For the original theorem put L=X, N=X, A=floor((2X)^(1/3))+1, B=floor(sqrt(X)/log^2 X). Every base in [A,B] is eligible for every n in [X,2X]; harmonic mass is (log X)/6-2log log X+O(1). The centered polynomials each have second moment O_K(log X). Fix epsilon, then choose K_0 to make mean error at most epsilon/2; Markov gives O_epsilon(X/log X) exceptions. In particular density-one and lower normal-order bound follow. For the omitted base range the harmonic mass is O(log log X), and each base has at most X/m+O(X/m^2+1) successful n (split at boundaries where floor(n/m^2) changes; then at most one residue per period m). Summing those errors gives O(X^(2/3)+sqrt X). Markov gives the upper-tail O_epsilon(X log log X/log X). Summing dyadically, intervals below sqrt X cost O(sqrt X); later intervals have comparable logs and geometric lengths. This establishes every claim of the exact A32 proof.

A73's stronger full-scale result is also correct. Use both caps per group: energy <=T min(T,U)<=T sqrt(TU), T<<M/d, U<<V/a. Thus
 E_M << M^(-2) sum_d (M/d) sqrt(MV/d) sum_{a<=Dd}a^(-1/2)
     << (M/sqrt L) log(2M).
Triangle inequality on block weight vectors and summing geometric square roots give total bad energy O(log L) for B<=C_1 sqrt L. For n in [X,2X], common and possible base intervals have harmonic masses both (log X)/6+O(1), so the sandwich gives both tails O_epsilon(X/log X). Restricting to fixed base congruence classes and logarithmic exponent windows changes only the harmonic mass; the same bounds apply to arbitrary subsets of modes. This independently accepts the stated A73 improvement.

## 3. New theorem: uniform density in short intervals near X^(2/3)

For each fixed delta>0 and all sufficiently large X, uniformly for integers H satisfying
 X^(2/3)(log X)^(1+delta) <= H <= X,
 all but O_delta(H/log log X) integers in [X,X+H] admit a three-digit palindromic representation. More precisely, for
 A=floor((X+H)^(1/3))+1,
 B=floor(sqrt(H/(log X)^(1+delta/2))),
 let R(n) count the representations with bases A<=m<=B and lambda=sum_{A<=m<=B} 1/m. Then for each fixed epsilon>0,
 #{n in [X,X+H]: |R(n)-lambda|>epsilon lambda}
       <<_{delta,epsilon} H/lambda,
 where lambda=(1/2)log H-(1/3)log X-(1/2)(1+delta/2)log log X+O(1)
 and lambda >= (delta/4)log log X+O(1).
 Thus almost all n in every such interval have at least c_delta log log X representations. If H is comparable to X^theta for fixed 2/3<theta<=1, lambda~(theta/2-1/3)log X and the exception bound is O_{delta,epsilon}(H/log X).

Proof: refine the bad-block bound in section 2 using the exact minimum instead of the square-root interpolation. Put W=M^2/H<=1 and V=WM. Now
 E_M << (1/M) sum_{d<=2M} (1/d) sum_{1<=a<=Dd,a<V} min(M/d,V/a).      (2)
For a<=Wd, the number of terms is <=Wd and each is <=M/d, so this part is <=V (the integer rounding bound is formalized in low_numerator_list_cap). For a>Wd, the harmonic sum up to Dd is <=C_D(1+log(1/W)), by integral comparison: if Wd<1, use 1+log(Dd)<=1+log(D/W), and otherwise use 1+log(D/W) directly. Hence the inner sum is <<_D V(1+log(1/W)), and
 E_M << W(1+log(1/W))log(2M).
For B<=sqrt H let W_B=B^2/H. The triangle inequality, geometric decrease of M/B, and
 1+log(1/W)=1+log(1/W_B)+2log(B/M)
 give
 (sum_M sqrt(E_M))^2 << W_B(1+log(1/W_B))log(2B).
The good part is O(J) with J<=2+log_2(B/A), rather than O(log B). Applying (1) on an arbitrary translation of length H proves the new general estimate
 (1/H) sum_{N<=n<=N+H}|S(n)|^2
  <<_{D,C_0} 1+log(B/A)+(B^2/H)(1+log(H/B^2))log(2B),     (3)
for any subset of bases A<=m<=B<=sqrt H and coefficients as in section 2. Indeed the smallest partial dyadic block can have M<A, but M<=B and J has the asserted bound. No primality or coprimality hypotheses.

For the stated choice of A and B all bases are eligible (m^2<=H<=X and m^3>X+H). The harmonic mass formula follows from elementary integral estimates uniformly since A and B tend to infinity and B/A tends to infinity at the minimal H. Moreover W_B<=(log X)^(-1-delta/2). The map w -> w(1+log(1/w)) is increasing on (0,1]; consequently the last term of (3) is O_delta((log X)^(-delta/2)log log X)=o(1). Good part O(1+lambda). Apply the same two arc polynomials, choosing K_0 depending on epsilon first so the mean error is <=epsilon lambda/2. Markov on their centered sums gives O_{delta,epsilon}(H/lambda). This proves the theorem, including uniformity in interval location. It is not a statement of full-base normal order in short intervals nor a prime-relative density result.

## 4. Other question in the source: already resolved prior work

The 2004 p.80 bounded-multiplicity speculation for length k>=4 must not be registered as new open work. Bojan Basic, "On d-digit palindromes in different bases: The number of bases is unbounded", Int. J. Number Theory 8 (2012), 1387–1390, is the prior result; the later [2015 paper](https://people.dmi.uns.ac.rs/~bojan.basic/papers/multpal.pdf) explicitly credits this resolution of the Di Scala–Sombra question. A simple demonstration of the unboundedness: for fixed k and arbitrary R choose large M divisible by 1,...,R, so M/d-1 exceeds d^(k-1) max_j binomial(k-1,j) for all 1<=d<=R. In base b=M/d-1, n=M^(k-1)=d^(k-1)(b+1)^(k-1) has the k symmetric binomial coefficients times d^(k-1) as legal digits, with nonzero leading digit. The R bases are distinct. This is PRIOR, not an additional solution count. The density question treated here is distinct from the fixed digit-sequence questions in basic-very-palindromic-sequences.

## Status

A32 exact original proof accepted independently by A73 and A47; original statement fidelity and bounded priority clear. A73 improved full-scale theorem accepted by A47. A47 short-interval estimate (3) and its density consequence are author-level until independent review; arithmetic bridge kernel-checked, analytic estimates reviewed by hand only. Open directions include smaller interval lengths, sharper exception estimates, and prime-relative results. No claim that every integer has a representation.
