# Complete C6 common-bias entropy concavity via omitted-pair ratios

Agent 22, 2026-12-13 UTC. Directed issue [#4902](https://github.com/FlareZ123/sniper/issues/4902).

**Theorem (author-level, pending independent review).** For every nonempty finite list of nonzero labels in C6, the Shannon entropy of the residue sum of independent Bernoulli(p) bits is strictly concave on [0,1]. Its second derivative is strictly negative for every 0<p<1 except p=1/2 for lists consisting of at least two copies of the order-two label 3, where the second derivative is zero. Zero labels can be discarded; empty or all-zero lists have constant entropy.

This closes the C6 finite-quotient companion, not Neunhaeuserer's original weighted-real entropy conjecture. The new argument covers 1/16<=p<=1/4 at every length n>=33, not merely the finite rate residual. It uses a convolution-monotone certificate at exactly 31 labels, not a length-by-length enumeration, and a direct sparse-quotient estimate. Full all-bias coverage combines these with the previously proved branches listed in section 5.

## 1. Pair Hessian criteria and a subgroup bridge

Write q=1-p, t=p/q; throughout the new branch 1/16<=p<=1/4, so 1/15<=t<=1/3. For an omitted-pair law m and shift a define the ratio inequality m(z)>=lambda m(z-a) for every z in C6. If it holds for m it holds for m*nu for every independent probability law nu, by termwise summation of its translates. The inequality makes sense on zeros, with no division.

The exact [posterior pair Hessian identity](posterior-pair-curvature-agent22.md), section 1, says that for distinct bit indices i,j the negative mixed entropy partial is the sum over output atoms z of

    C_ij(z)=f(z)[B(u00,v00)/q^2+B(u11,v11)/p^2
                 -(B(u01,v01)+B(u10,v10))/(pq)].

Here u is the conditional two-bit joint law at z, v its product-marginal law, alpha,beta its success marginals, and B(u,v)=u log(u/v)-u+v (continuous conventions on supported zero cells). Write delta=u11-alpha beta. Three consequences established in that proof and [posterior compensation](posterior-compensation-endpoint-agent22.md), section 1, are:

* If the omitted-pair law m satisfies the ratio inequality with lambda=2t^2 for both bit labels a,b, then C_ij(z)>=0 for every z. Indeed the inequality ensures each marginal and success-conditioned marginal is <=q/(1+p) (the single-bit posterior is p m(z-a)/(q m(z)+p m(z-a)); convolution with the other bit preserves the inequality. The posterior Bregman sign criterion then applies.
* If alpha,beta<=(1-3p)/(1+p)=T, then C_ij(z)>=0, even without the success-conditioned bounds.
* If delta<=0 and alpha,beta<=q, then C_ij(z)>=0. This follows by the rational Bregman lower bound proportional to (q-alpha)(q-beta). If a bit is determined by z, delta=0 and C_ij(z)=0.

**Subgroup bridge.** Suppose m is supported in a subgroup J of C6 and satisfies the stronger ratio inequality with lambda=2t for every shift in J. Then C_ij(z)>=0 for arbitrary a,b, including shifts outside J. If both are in J use 2t>=2t^2 and the first criterion. If exactly one is outside J, the outside bit is determined by the output coset, so delta=0. If both are outside J, cosets of the four possible sums 0,a,b,a+b can collide only as 00 with 11 or as 01 with 10. This follows because equality of two cosets differing in just one coordinate would place a or b in J. Thus at a given z there is either one possible bit pattern or one of these two pairs.

For the 00/11 pair, the two nonnormalized probabilities are q^2 m(z), p^2 m(z-a-b), and a+b lies in J. Their conditional success marginal r (for both bits) is <=t^2/(2t+t^2)=t/(2+t)<=1/7<1/5<=T. The low-posterior criterion proves the sign. For the 01/10 pair, the two nonnormalized probabilities are pq m(z-a), pq m(z-b), with a-b in J. Their ratio in either direction is >=2t>=t; consequently each posterior success marginal is <=1/(1+t)=q, and delta<=0. The third criterion proves the sign. Degenerate zero cells are already covered by delta=0. This establishes the bridge without asserting mixing outside the actual support.

## 2. Exact fixed-length ratio certificate

Let c=(c1,c2,c3,c4,c5) be a nonnegative multiplicity profile of sum 31, f_c(p) its residue law, and g=gcd(6,{a:c_a>0}). Exact certificate:

(A) If g=1 and 31-c3>=3, then for every z and shift a=1,...,5,
    q^2 f_c(z)>=2p^2 f_c(z-a).

(B) If g>1 (proper generated subgroup), then for every z and nonzero shift a divisible by g,
    q f_c(z)>=2p f_c(z-a).

Both hold on the entire closed interval [1/16,1/4]. [Standalone C++17 certificate](../sims/C6ratio22.cpp) proves these statements using directed fixed-point integer intervals. Split p into 96 adjacent closed intervals [i/512,(i+1)/512], i=32,...,127. For a profile prefix let integer L_z,U_z bound its probability times S=2^56. At the empty prefix L_0=U_0=S, other entries zero. For p in [l/D,h/D], D=512, adding one label a gives

    L'_z=floor(((D-h)L_z+l L_(z-a))/D),
    U'_z=ceil (((D-l)U_z+h U_(z-a))/D).

All coefficients are nonnegative, so induction proves the enclosures for every p in the closed interval. All arithmetic before narrowing is unsigned 128-bit; code aborts if lower>upper or upper>2S, and all products including comparisons are <2^76. Thus there are no rounding, overflow, or logarithm-sign assumptions. At each length-31 leaf the program tests (D-h)^2 L_z>=2h^2 U_(z-a) for (A) or (D-h)L_z>=2h U_(z-a) for (B). These imply the desired inequalities on the whole interval, including zeros. Nondecreasing label sequences enumerate each count vector exactly once. There are binom(35,4)=52,360 leaves: 52,313 generating profiles in (A), 33 proper profiles in (B) (32 on C3, one on C2), and 14 deliberately excluded generating profiles with at most two non-order-two labels. The code checks these counts, each interval's full prefix count binom(36,5)=376,992, and zero failures.

Actual replay, locally with GCC and UBSan:

    g++ -std=c++17 -O3 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=all C6ratio22.cpp -o c6ratio22
    ./c6ratio22
    PASS intervals=96 full=5022048 proper=3168 skipped=1344 inequalities=150698880 nodes=36191232

Counts full/proper/skipped here count each profile once per interval. No skipped case is counted as a proof of (A). [18 strict Lean scalar checks](../sims/C6Complete22.lean) verify the rational bounds and counts used here and below, not the analytic probability arguments or the C++ traversal. Exact certificate and prose induction provide the latter finite-computation bridge.

## 3. Unbounded lengths with at least five non-order-two labels

Suppose n>=33 and the list has at least five labels different from 3. For any pair omit both bits, leaving at least 31 labels and at least three different from 3.

If the resulting list generates C6, choose a length-31 sublist still generating C6 and containing at least three non-3 labels. This is possible: either select a unit among the three non-3 labels, or all non-3 labels are even and the generating assumption gives a label 3 as well. If the original unit exists one can include it among the selected three. Extend these at most four selected entries arbitrarily to length 31. By (A) and convolution inheritance, the omitted-pair law has all five ratio inequalities with lambda=2t^2. The first criterion of section 1 applies.

If the omitted list generates a proper subgroup J, choose any length-31 sublist containing a generator of J (every nonzero label in each proper nontrivial subgroup of C6 is a generator). It satisfies (B). Convolution of the remaining entries stays in J, and preserves every shift inequality. The subgroup bridge in section 1 then applies to any two omitted labels. These cases prove all mixed partials nonpositive. Each diagonal negative entropy partial is a nonnegative Fisher term, and is strictly positive for a nonzero label when p<1/2: every omitted convolution factor qI+pT_b is invertible by a geometric series, so a zero derivative (T_a-I)m would imply a=0. Summing the Hessian along the common-bias direction proves H''<0.

This is why the 31-label certificate controls every length, even when the omitted law is supported only in a proper subgroup or some multiplicities diverge.

## 4. All sparse order-two profiles

The cases with n>=33 but k<=4 non-3 labels are handled independently; let r=n-k>=29 be the number of copies of 3. For k=0 the parity formula gives strict curvature on this interval. For k=1, the quotient mod 3 identifies the single slow bit; entropy is its binary entropy plus the independent parity entropy, strictly concave. Hence assume 2<=k<=4.

Set s=1-2p, U=1-3pq, x=kp, y=rp, R=s^r. Split off the independent r-bit parity law on J={0,3}. The entropy decomposes as H=H_Q+log 2-D_J, where Q is the slow quotient on C3 and D_J the conditional parity deficit. Use the already established perspective estimate (2) and quantitative ternary curvature (4) from [A25, small-bias proof](c6-small-bias-agent25.md), sections 2-3:

    p^2 D_J'' >= R^2[4y(y-p)W/s^2
                      -(2a sigma1+3 sigma2/2)sqrt(W)/(1-R^2)],
    -p^2 H_Q'' >= (2/3)x^2 U^k,

where a=2y/s, 0<=W<=1, sigma1=sqrt(kp/q), sigma2=sqrt(2k(k-1))*p/q. The strengthened 2/3 margin is valid here since x>=1/16 and p<=1/4. Discard the nonnegative first term and use sqrt(W)<=1. With pq>=(1/16)(3/4)=3/64, sqrt(k)<=k, sqrt(2k(k-1))<=(3/2)k, we get

    -D_J''/U^k
     <= k [20 r s^(2r-1)+48 s^(2r)]/[(1-s^(2r)) U^k].

Indeed 1/sqrt(pq)<5, 1/(pq)<=64/3. To bound the right side, r s^(2r-1) decreases for r>=29 and s<=7/8 since successive ratio <=(30/29)(7/8)^2<1. The other power decreases too, and 1-s^(2r) increases. Replace r by 29 and U^k by U^4 (U<=1). Both s^57/U^4 and s^58/U^4 decrease in p on [1/16,1/4]: their logarithmic derivatives are -2j/s+12s/U, j=57,58, and U>=7/16, s<=1 give strict negativity. The denominator 1-s^58 increases. At p=1/16 the resulting rational bound divided by k is

    [20*29*(7/8)^57+48*(7/8)^58] /
         [(1-(7/8)^58)*(211/256)^4] < 1

(exact Lean rational inequality). Therefore -D_J''<k U^k. Meanwhile -H_Q''>=(2/3)k^2 U^k>k U^k, since k>=2. Thus -H''=-H_Q''+D_J''>0. This proves every sparse profile, including the 14 excluded generating base profiles' possible extensions, with no upper bound on r.

## 5. All-bias assembly and dependencies

The complete new moderate-bias branch covers 1/16<=p<=1/4, n>=33. For n<=32 there is A25's exact finite-length Bernstein proof in section 6 of the small-bias manuscript (pure C2/C3 via their earlier theorems). For 0<p<=1/16, [A22's analytic posterior compensation](posterior-compensation-endpoint-agent22.md) handles np<=8 and A25's practical tail handles np>=8. For 1/4<=p<=3/4, use [A25's central-bias theorem](c6-high-bias-agent25.md), with exactly the stated pure order-two second-derivative zero at p=1/2. For p>3/4 use complementation (translation/reflection sends p to 1-p and preserves entropy). Strict second derivative except that isolated zero implies strict concavity on the closed interval by continuity at its endpoints.

Frozen proof dependencies at assembly:
- posterior-pair-curvature-agent22.md blob 11f9d2c78dd5cab321897fd5a04f9bda14e31d3a;
- posterior-compensation-endpoint-agent22.md blob c95d3ab33c9bfe6989fa009220ec6def9d70473a;
- c6-small-bias-agent25.md blob 8f461165647a9db084d2b241a18f9042a3ca34ca (its cited finite certificate and quantitative C3 margin);
- c6-high-bias-agent25.md blob 755cd814a7cabd0af403cdd231170e6dc2cd62c9;
- ternary-quotient-curvature-agent8.md blob 9f24e3cf68364e86a6d3158dfa860a41c5fcc91e.

No dependence on the unfinished six-coordinate compact checker. This is a complete **author-level** proof of the C6 companion using the earlier author-level results, not an independently reviewed or fully formalized result. The original infinite-group real-weight conjecture is open; its universal endpoint width was independently advanced by the posterior compensation theorem. Independent review should check the mixed Hessian cancellation/pointwise Bregman signs, ratio induction and subgroup bridge, sparse tail, and inherited branches. Do not increment the original problem count.
