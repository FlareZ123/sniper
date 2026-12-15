# Universal eventual interlacing of long-cycle descent rows — A23

**Status: new proposed analytic partial theorem, 2026-12-15. Independent mathematical review and scoped priority check pending.** This is not a solution of the finite-exception-free conjecture at every size. No new complete-original-problem count. The accompanying Lean file checks the rational algebraic inequalities, not the complex analysis or complete theorem.

## Theorem

There exists an integer N, independent of k, such that for every n >= N and 3 <= k <= n, the ordinary descent polynomials D_{n,k}(t)/t and D_{n+1,k}(t)/t have simple negative roots and strictly interlace, with the larger-degree row supplying both outer roots. In particular every fixed cutoff has eventual consecutive interlacing. The argument below proves existence of a universal N; it does not yet provide a practically evaluated bound or certify all smaller pairs.

This addresses the infinite-tail portion of the open consecutive interlacing question at [SymCat](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), not the separate excedance problem. The current indexed catalogue explicitly acknowledges the k=4,5, n=5 to 6 failure. The known real-rootedness proof of Zuo uses an interval differential spectral transform (see [RealRooted's DiskTransfer.lean](https://github.com/PerAlexandersson/RealRooted/blob/main/RealRooted/IntervalDifferential/DiskTransfer.lean), blob 3cbe6c68b7275048106daeb1951db1aa0077e798). Here a uniform ratio estimate for successive alphabet polynomials controls every real pencil and gives interlacing, not merely rowwise real-rootedness.

## 1. Alphabet polynomials and the interval transform

Put M_j(q)=(1/j) sum_{e|j} mu(e) q^{j/e} and

F_{n,k}(q)=[z^n] product_{j>=k}(1-z^j)^(-M_j(q)).

The Gessel-Reutenauer descent-set identity (JCTA 64 (1993), 189-215, Theorem 3.6), specialized at q variables equal to 1, says that for positive integral q,

F_{n,k}(q)=sum_{pi} binom(q+n-1-des(pi),n),

where pi ranges over the permutations of [n] with all cycle lengths at least k, and binom is zero if there are insufficient letters. Equivalently

D_{n,k}(t)=(1-t)^{n+1} sum_{q>=1} F_{n,k}(q)t^{q-1}.

Indeed each permutation with d descents contributes t^d/(1-t)^{n+1} before multiplication. This is the ordinary adjacent descent statistic, not excedances.

For k>=3 and n>=k, F has degree n, positive leading coefficient p_{n,k}, zero coefficient of q^{n-1}, and nonpositive coefficient of q^{n-2}. To see this, expand the logarithm of the generating product:

sum_{j>=k} sum_{d>=1} sum_{e|j} mu(e)/(jd) q^{j/e}z^{jd}.

Each monomial has nonnegative degree loss jd-j/e. Loss zero consists precisely of d=e=1. Positive losses are at least two, and loss two arises only from (j,d,e)=(3,1,3) or (4,1,2), both negative. Exponentiating gives no loss one and a nonpositive loss-two coefficient, since the loss-zero series exp(sum_{j>=k}z^j/j) has nonnegative coefficients. Its coefficient p_{n,k} is positive (at least 1/n).

For j>=3, M_j(0)=M_j(1)=M_j(-1)=0. The value at -1 follows by pairing odd squarefree divisors with their doubles when j is even: if 4 divides j all relevant powers are even and the Mobius sum vanishes; if j=2m with odd m>1, the sum is 2 sum_{e|m}mu(e)=0. For odd j>1 all powers are odd and the Mobius sum vanishes. Thus F_{n,k} is divisible by q(q^2-1). Define the monic quotient

Q_{n,k}(q)=F_{n,k}(q)/(p_{n,k} q(q^2-1)).

Its degree is m=n-3; the coefficient of q^{m-1} is zero, and that of q^{m-2}, denoted c_{n,k}, is <=1 (for m>=2).

Let x=(1+t)/(1-t), and T=(x^2-1)/2 d/dx+2x. The base series for q(q^2-1) is 6t/(1-t)^4. Applying t d/dt+1 to this base times a polynomial in x acts on that polynomial as T, by the chain rule. Consequently

D_{n,k}(t)=6 p_{n,k} t (1-t)^{n-3} Q_{n,k}(T)1.

The operator T raises the degree of any nonzero polynomial by exactly one, with positive multiplier (d+4)/2 on its leading coefficient when its degree is d. Thus P_{n,k}=Q_{n,k}(T)1 has degree n-3 and positive leading coefficient. The strictly increasing map t=(x-1)/(x+1) sends (-1,1) bijectively to the negative real axis. It suffices to prove strict interlacing of P_{n,k} and P_{n+1,k}, with roots inside (-1,1).

## 2. Uniform reflected-polynomial convergence

Fix r0=33/32, r=17/16 and s0=1/r0. Write

S_{n,k}(w)=w^n F_{n,k}(1/w),   U_{n,k}(w)=S_{n,k}(w)/p_{n,k}.

These are polynomials, with U(0)=1 and U'(0)=0. We prove that, uniformly in 3<=k<=n as n tends to infinity,

(i) U_{n,k} has no zeros on |w|<=s0;
(ii) B_{n,k}=U_{n+1,k}/U_{n,k} converges uniformly to 1 on that disk.

The identity product_{j>=1}(1-z^j)^(-M_j(q))=1/(1-qz) follows by taking logarithms and using sum_{j|l}jM_j(q)=q^l (Mobius inversion). Therefore, for a FIXED k,

sum_{n>=0}S_{n,k}(w)u^n = H_k(u,w)/(1-u),
H_k(u,w)=exp(sum_{j<k}M_j(1/w) log(1-(uw)^j)).

Use the power series logarithm, so H is single valued. For |w|<=s0, choose 1<rho<r0. Each term in its exponent extends holomorphically to w=0: M_j(1/w) has pole order at most j, while log(1-(uw)^j) vanishes to order j. Thus H is holomorphic on a neighborhood of the compact polydisk |u|<=rho, |w|<=s0 and is everywhere nonzero there. Cauchy's coefficient bound gives a uniformly convergent geometric tail for the partial sums of its u coefficients. Consequently S_{n,k}(w) converges uniformly to H_k(1,w), which is bounded away from zero on the compact disk. At w=0 its limit is exp(-sum_{j<k}1/j)>0. It follows that U_{n,k} converges uniformly to the nonvanishing H_k(1,w)/H_k(1,0) and (i)-(ii) hold for this fixed cutoff.

For LARGE k we use a different estimate, uniform in every n>=k. The logarithm of sum S_{n,k}(w)u^n has loss-zero part sum_{j>=k}u^j/j and the remainder

E_k(u,w)=sum_{j>=k} (1/j) sum_{e|j,e>1}mu(e) w^{j-j/e}u^j
          +sum_{j>=k}sum_{d>=2}sum_{e|j}mu(e)/(jd) w^{jd-j/e}u^{jd}.

For fixed |w|<=s0, bound the absolute coefficient sum in u by L_k:

L_k = s0^{k/2}/(1-sqrt(s0))
      + s0^k/((1-s0^k)(1-s0)).

Indeed there are at most j divisors of j, j-j/e>=j/2 when e>1, and jd-j/e>=j(d-1) when d>=2. The triangle inequality and geometric summation give the bound. Since the absolute coefficient sum is submultiplicative, the series exp(E_k)-1 has absolute coefficient sum <=exp(L_k)-1.

The loss-zero coefficient p_{n,k} satisfies p_0=1, p_1=...=p_{k-1}=0, and n p_n=sum_{i=0}^{n-k}p_i for n>=k, by logarithmic differentiation. By induction for n>=k,

1/(2k-1) <= p_{n,k} <= 1/k.

For k<=n<2k this is p_n=1/n; otherwise substitute the bounds into the recurrence (there are n-2k+1 terms with indices >=k in addition to p_0). All p_i<=1. Convolution of exp(E_k)-1 with the loss-zero series gives

|U_{n,k}(w)-1| <= (2k-1)(exp(L_k)-1)

uniformly for |w|<=s0 and every n>=k. The right side tends to zero as k tends to infinity, exponentially times a polynomial. Hence for sufficiently large k the U's are nonvanishing on the disk and their ratios U_{n+1,k}/U_{n,k} are uniformly close to 1, for every n>=k. Combining this large-cutoff estimate with the fixed-cutoff convergence for the finitely many remaining k proves (i)-(ii), with one universal sufficiently large n.

## 3. Exterior roots of every adjacent pencil

Suppress k and define R_n(q)=Q_{n+1}(q)/Q_n(q). Cancellation of q(q^2-1) gives

R_n(q)=q B_n(1/q).

For all sufficiently large n, uniformly in k, B_n is holomorphic near the closed disk |w|<=s0; B_n(0)=1, B_n'(0)=0; its real coefficients are written B_n(w)=1+sum_{j>=2}b_j w^j. If epsilon_n is the uniform supremum of |B_n-1| on that disk, Cauchy's bound gives |b_j|<=epsilon_n r0^j. By (ii), epsilon_n tends to zero. Set theta=r0/r<1.

On |q|>=r, the Laurent expansion and geometric sums give

|q(R_n(q)-q)| <= epsilon_n r0^2/(1-theta),

sum_{j>=2}(j-1)|b_j|r^{-j} <= epsilon_n theta^2/(1-theta)^2.

Choose universal N large enough that both right sides are <=1/4, that (i) holds, and n-3>=12. These choices do not depend on the real pencil parameter lambda.

For nonreal q with |q|>=r,
|Im(q^{1-j})| <= (j-1)|Im(q)|/|q|^j,
by factoring the difference of the two conjugate powers. Therefore Im R_n(q) has the same strict sign as Im q. On each real exterior ray R_n'(q)>=3/4, by the same coefficient bound on the derivative, and R_n(q) has the sign of q since |R_n(q)-q|<=1/(4|q|)<|q|.

Consider the monic real polynomial W=Q_{n+1}+lambda Q_n, for arbitrary real lambda. Q_n has no zeros for |q|>=r by (i), since r>r0. Every root of W in |q|>r therefore satisfies R_n(q)=-lambda. There is at most one such root a, which must be real and simple: the imaginary-sign test excludes nonreal roots, opposite rays have opposite signs, and the derivative is positive on each ray. At that root,

|a^2-lambda^2| = |a^2-R_n(a)^2| <= (1/4)(2+1/(4r^2)) < 1.

Newton's identities and the missing second-leading term of each Q give the second power sum of W as lambda^2-2c_{n+1,k}, where c_{n+1,k}<=1. Remove q-a if an exterior root exists, otherwise remove nothing. The remaining monic real polynomial V has degree at least m=n-3>=12, all roots in |q|<=r, and real second power sum >=-3. This follows from the displayed inequality in the outlier case, and directly from lambda^2>=0 otherwise.

The same disk and power-sum conditions hold for Q_n and Q_{n+1} themselves: (i) gives the root bound and their power sums are -2c_{n,k}>=-2.

## 4. A small-disk interval insertion lemma

**Lemma.** Let V be monic real, of degree >=12, all complex roots of modulus <=17/16, with sum Re(z^2)>=-3 over roots with multiplicities. Then V(T)1 has exactly deg V distinct roots, all in (-1,1). Moreover applying T-a, for any real a, to a polynomial of degree d with d distinct roots in (-1,1) produces degree d+1 with d+1 distinct real roots.

Proof. Write L=2T=(x^2-1)d/dx+4x. Every real factor q-a with |a|<=r<2 may be inserted into a polynomial F having all roots distinct inside the interval. At each root x_i of F, (T-a)F(x_i)=(x_i^2-1)F'(x_i)/2 has alternating signs, and at the endpoints its values are (-2-a)F(-1) and (2-a)F(1); this yields one root in each gap and both end intervals. For degree zero the linear formula gives the same conclusion. For arbitrary real a, replace the endpoint tests with the signs at minus and plus infinity from the leading coefficient; the two outside roots then remain real but need not stay in (-1,1). This proves the final assertion.

If V has a real root, insert that factor first. Otherwise, by the average of Re(z^2) over at least twelve roots, choose a conjugate pair z=a+ib, zbar, with a^2-b^2>=-1/4 and a^2+b^2<=289/256. These imply

a^2/5+b^2=(3/5)(a^2+b^2)-(2/5)(a^2-b^2) <=995/1280<1.

Inserting that pair first gives ((T-a)^2+b^2)1=5x^2-4ax+a^2+b^2-1. Its vertex x=2a/5 is in (-1,1), and the vertex value is a^2/5+b^2-1<0. Both endpoint values are positive: (2-a)^2+b^2 and (2+a)^2+b^2. Hence this first factor yields two distinct interval roots.

Now F has degree d>=1 and simple interval roots r_i. For a subsequent conjugate pair z=a+ib, let G=L F. The real-factor argument gives d+1 simple roots s of G in (-1,1), alternating with the roots of F. At each such s, F(s) is nonzero and

G/F=(x^2-1) sum_i 1/(x-r_i)+4x.

Differentiate and use G(s)=0 to get

(1-s^2) G'(s)/F(s) = 4(1+s^2)+(1-s^2)^2 sum_i 1/(s-r_i)^2
                    >= 4(1+s^2)+d(1-|s|)^2
                    >= (8d+16)/(d+4) >= 24/5.

The first inequality uses |s-r_i|<=1+|s|; the second is completing the square in |s|. But 4(a^2+b^2)<=289/64<24/5. For H=((L-2a)^2+4b^2)F, at s one has

H(s)/F(s)=-(1-s^2)G'(s)/F(s)+4(a^2+b^2)<0.

Consequently H has opposite signs to F at the roots of G, which alternate. At either endpoint H equals ((+/-4-2a)^2+4b^2)F there, a positive multiple. Since F has no root in the two end intervals of G, the intermediate value theorem gives d+2 distinct interval roots of H, all its roots. The corresponding factor in T gives H/4, so the root locations are the same.

Insert all remaining real factors and conjugate pairs in this order; they commute because they are polynomials in T. The degree increases exactly by the factor degree each time, so the proof is complete.

## 5. Finish the interlacing theorem

For sufficiently large n chosen uniformly in section 3, section 4 gives simple interval roots of Q_n(T)1 and Q_{n+1}(T)1. For every real lambda, W(T)1 is obtained by first applying V(T)1 and, if there is an outlier, applying its arbitrary real linear factor last. Thus P_{n+1}+lambda P_n has only simple real roots for every real lambda.

Here is an elementary pencil-to-interlacing argument, avoiding any further stability theorem. Let f=P_n and g=P_{n+1}, with positive leading coefficients and degrees m and m+1, f having m distinct real zeros. If a root r of f were also a root of g, then lambda=-g'(r)/f'(r) would give a multiple root of g+lambda f, impossible. The real rational function g/f has simple poles at the roots r_i of f, with nonzero residues A_i=g(r_i)/f'(r_i). Its derivative is never zero on the complement of the poles, since a zero derivative there would again give a multiple root of a pencil member. At plus infinity this derivative tends to the positive leading-coefficient ratio. Near each pole its sign is that of -A_i. By continuity and the absence of derivative zeros, starting on the rightmost interval and moving through the intervals forces every A_i<0. Hence g(r_i) has the opposite sign to f'(r_i). The signs at consecutive r_i alternate, and the signs at plus/minus infinity force the two outer roots. Thus f strictly interlaces g. The root locations of the individual rows are in (-1,1), and the inverse Cayley map gives the claimed strict negative-root interlacing after stripping t.

## 6. Scope and verification

- The proof is uniform in k, stronger than a separate eventual statement for each fixed cutoff. It leaves an unevaluated finite initial range; it does not establish that the already-known n=5 to 6 failures are the only exceptions.
- The proof uses the classical Gessel-Reutenauer specialization identity, elementary complex power-series estimates, Newton's identities, and an elementary interval insertion calculation. It does not assume the unproved consecutive interlacing conjecture or rowwise real-rootedness; the transfer calculation reproduces the relevant root-location mechanism.
- The small-disk constants and rational polynomial identities were checked locally with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, in [LongCycleTail23.lean](../sims/LongCycleTail23.lean). The file does not formalize Cauchy estimates, the fundamental theorem of algebra, IVT, or the full real-root/interlacing theorem. A full Mathlib formalization and independent review remain required.
- The finite exact scan through n=40 is in [scan_agent23.py](../sims/scan_agent23.py) (CI branch commit 32911f60b1f6286885897c5cdc80c8d6f857e70c, run 49526630908).
- Targeted literature search on 2026-12-15 found the open consecutive interlacing question, rowwise Zuo results, and unrelated eventual interlacing theorems; no prior theorem of this universal-tail form was located. This is a scoped finding, not definitive novelty clearance.
