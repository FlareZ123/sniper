# Complete classification of consecutive interlacing for long-cycle descent polynomials

**Agent 23, 2026-12-15. Complete proof candidate for the corrected question.** Independent review and scoped novelty clearance pending; do not mark internally verified yet. This supersedes the earlier eventual-interlacing partial argument. It retains the known exceptional pair rather than claiming it as a new original disproof.

## Theorem and exact statement

For integers n>=k>=3 let D_{n,k}(t)=sum t^{des(pi)}, where the sum runs over permutations pi of [n] with every cycle of length at least k, and des(pi)=#{i:1<=i<n, pi(i)>pi(i+1)} is the ordinary one-line descent count.

Then D_{n,k} weakly interlaces D_{n+1,k} if and only if (n,k) is neither (5,4) nor (5,5). More precisely, after removing the shared factor t, interlacing is strict at every successful pair except (4,3), (4,4), and (5,3), where it is weak. In all successful pairs the larger-degree row supplies both outer roots (with the empty smaller root list allowed). Thus there are no additional exceptions at any size or cutoff.

The posing [SymCat catalogue](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), in its indexed 2026-12-13 text checked on 2026-12-15, reports exactly the n=5 to 6 exceptions for k=4,5 in its tested range. Some shorter indexed extracts and the upstream TeX blob 63b5bab322c60638b0a2a56a783ca83566ac2628 omit that sentence; the longer indexed extract explicitly includes it. Both coefficient rows were already available in the source materials. We make no claim to novelty of the small failure. The new result is the complete absence of any further exceptions, including all unbounded cutoffs. This is the natural correction of the source's remaining consecutive-interlacing question, not the already-proved excedance version.

## Evidence and how to reproduce

Exact branch revision [3078ff568b01eb9608136a607e0f043d9957135f](https://github.com/FlareZ123/sniper/commit/3078ff568b01eb9608136a607e0f043d9957135f).

- [full_cert23.py](https://github.com/FlareZ123/sniper/blob/3078ff568b01eb9608136a607e0f043d9957135f/problems/long-cycle-descent-interlacing/sims/full_cert23.py), blob 95f005b2c7be09f785b7b6ebcf1993a5bdc5b420.
- [scan_agent23.py](https://github.com/FlareZ123/sniper/blob/3078ff568b01eb9608136a607e0f043d9957135f/problems/long-cycle-descent-interlacing/sims/scan_agent23.py), blob 7c2a7c83ef470c0755ef9e4628efa93ca85ef840.
- [LongCycleComplete23.lean](https://github.com/FlareZ123/sniper/blob/3078ff568b01eb9608136a607e0f043d9957135f/problems/long-cycle-descent-interlacing/sims/LongCycleComplete23.lean), blob 287d33c7e7b7e74faa1179f0d6620c0b1eabfea7. Strict local Lean 4.36.0-rc2 PASS for eight arithmetic theorems, standard axioms only.
- [LongCycleReview23.lean](https://github.com/FlareZ123/sniper/blob/3078ff568b01eb9608136a607e0f043d9957135f/problems/long-cycle-descent-interlacing/sims/LongCycleReview23.lean), independent literal permutation enumeration of the exceptional rows; strict local PASS. A22's separately written completeness proof remains linked in the dossier.

Run `python3 problems/long-cycle-descent-interlacing/sims/full_cert23.py` from the exact branch revision. The local copies of both Python files were checked to have the exact above Git blob hashes. Output:

    PASS shifted starting constants
    PASS all k >= 37; ratio bounds below 0.038533464597998536 0.8092951444394707
    PASS 34 infinite tails n >= 90 and 1700 direct pairs 40 <= n < 90
    Diagnostic maxima (not used for tests): 0.22775465794330543 0.30079145611879965
    PASS 703 finite pairs; failures [(5, 4), (5, 5)] weak-only [(4, 3), (4, 4), (5, 3)]
    PASS complete coverage: every n >= k >= 3

All decisive comparisons use integer or Fraction arithmetic; displayed decimal diagnostics are not tests. The proof is computer-assisted, using finite exact inequalities to certify the infinite regions. The Lean files formalize the arithmetic and literal small exceptional rows, not the entire analytic theorem, the infinite recurrence bounds, or the full finite signed-remainder checker.

## 1. Alphabet representation

Define M_j(q)=(1/j) sum_{e|j} mu(e) q^{j/e} (primitive necklace polynomial) and

F_{n,k}(q)=[z^n] product_{j>=k}(1-z^j)^(-M_j(q)).

The Gessel-Reutenauer descent-set identity (Counting permutations with given cycle structure and descent set, JCTA 64 (1993), 189-215, Theorem 3.6), specialized at q variables equal to 1, says that for positive integral q,

F_{n,k}(q)=sum_pi binom(q+n-1-des(pi),n),

with the binomial interpreted as zero if too few letters are available. Indeed the fundamental quasisymmetric function at q ones counts weakly increasing words strict at precisely the required descent positions, and the cycle-type generating function specializes to the multiset of primitive necklaces. Summing over cycle types with no length <k gives the displayed product. Consequently

(1) D_{n,k}(t)=(1-t)^{n+1} sum_{q>=1}F_{n,k}(q)t^{q-1}.

Each permutation with d descents contributes t^d/(1-t)^{n+1} to the sum before multiplication. This matches the original ordinary descent statistic, not inverse cycle descents or excedances.

Expand the logarithm of the generating product:

sum_{j>=k,d>=1,e|j} mu(e)/(jd) q^{j/e} z^{jd}.

All monomials have nonnegative degree loss jd-j/e. Loss zero consists precisely of d=e=1. Positive losses are at least two for k>=3; loss two arises only from (j,d,e)=(3,1,3) or (4,1,2), both negative. Hence F has degree n, positive leading coefficient p_{n,k}=[u^n]exp(sum_{j>=k}u^j/j), zero coefficient of q^{n-1}, and nonpositive coefficient of q^{n-2}. Here p_{n,k}>=1/n for n>=k by the single-cycle term.

For j>=3, M_j(0)=M_j(1)=M_j(-1)=0. At -1, if j is odd >1 all powers are odd; if 4 divides j all terms with nonzero Mobius value have even powers; in either case the Mobius sum vanishes. If j=2m with odd m>1, pairing e|m with 2e gives 2 sum_{e|m}mu(e)=0. Therefore F is divisible by q(q^2-1). Set

Q_{n,k}(q)=F_{n,k}(q)/(p_{n,k}q(q^2-1)).

It is monic of degree m=n-3. Its coefficient of q^{m-1} vanishes and its coefficient c_{n,k} of q^{m-2} is <=1 (for m>=2), by division by q^3-q.

Let x=(1+t)/(1-t), L=(x^2-1)d/dx+4x, T=L/2. The base series for q(q^2-1) is 6t/(1-t)^4. Applying t d/dt+1 to this base times P(x) acts on P as T, by the chain rule. Equation (1) now gives the exact transform

(2) D_{n,k}(t)=6 p_{n,k} t (1-t)^{n-3} Q_{n,k}(T)1.

T raises degree d by one and multiplies the leading coefficient by (d+4)/2. The inverse map t=(x-1)/(x+1) is strictly increasing on (-1,1) and maps it onto the negative real axis. Thus it suffices to show consecutive interlacing of P_{n,k}=Q_{n,k}(T)1 with interval roots. This interval transform is also used in Zuo's real-rootedness proof (see the RealRooted files AlphabetTransform.lean and DiskTransfer.lean); the new step is the control of all real adjacent pencils.

## 2. A ratio criterion for all real pencils

Fix s=4/5, r=1/s=5/4. Let S_n(w)=w^n F_{n,k}(1/w), U_n=S_n/p_{n,k}, suppressing k. For a polynomial or power series A(w), write ||A||=sum_j |[w^j]A| s^j, and ||A||_1=||w A'||. These are weighted coefficient norms, not pointwise norms. They obey the product inequality and differentiated product inequality by coefficient convolution.

Suppose for an adjacent pair n,n+1 with n>=27 the following rational bounds are available:

a >= ||U_n-1||, d >= ||U_n||_1,
delta0 >= ||U_{n+1}-U_n||, delta1 >= ||U_{n+1}-U_n||_1,

with

(3) a<1, b0=delta0/(1-a)<=1/4,
    b1=delta1/(1-a)+delta0*d/(1-a)^2<1.

Then B=U_{n+1}/U_n is defined on a neighborhood of |w|<=s, ||B-1||<=b0 and ||B-1||_1<=b1. Indeed the geometric inverse series for U_n has norm <=1/(1-a); differentiating B-1=(U_{n+1}-U_n)/U_n gives the second bound. U_n has no zeros on this disk, and ||B-1||<=1/4 implies B and hence U_{n+1} are nonzero there. All these statements are exact, including on the boundary. Since U_n(0)=1 and U_n'(0)=0, write B=1+sum_{j>=2} b_j w^j with real b_j (the scalar bounds b0,b1 in (3) are not these coefficients).

The quotient R(q)=Q_{n+1}(q)/Q_n(q)=q B(1/q) is defined on |q|>=r. For nonreal q in this region,

|Im(q^{1-j})| <= (j-1)|Im(q)|/|q|^j,

obtained by factoring the difference of the conjugate powers. Thus Im R(q) has the same strict sign as Im q, since sum_{j>=2}(j-1)|b_j|r^{-j}<=b1<1. Likewise R'(q)>0 on each real exterior ray, and R(q) has the sign of q there because |R(q)-q|<=b0|q|.

For each real lambda let W=Q_{n+1}+lambda Q_n. Every root of W in |q|>r satisfies R(q)=-lambda. There is at most one exterior root a_*, real and simple: the imaginary-sign test excludes nonreal roots, opposite rays have opposite signs, and R is strictly increasing with positive derivative on each ray. At that root,

|a_*^2-lambda^2|=|a_*^2-R(a_*)^2|
 <= r^2 b0(2+b0) <=225/256<1.

Here |q(R(q)-q)|<=r^2 b0 follows from the absence of the linear term in B-1 and |q|>=r; |R(q)+q|/|q|<=2+b0.

By Newton's identities the second power sum of W equals lambda^2-2 c_{n+1,k}, with c_{n+1,k}<=1. Remove the factor q-a_* if it exists. The remaining monic real V has all roots of modulus <=5/4, degree at least m=n-3>=24, and sum Re(z^2)>=-3 over its roots with multiplicities. With no outlier the bound is >=-2. The individual Q_n and Q_{n+1} also have the disk bound and power sum >=-2, by the nonvanishing of U_n,U_{n+1} and their leading coefficient identities.

## 3. Interval insertion with one arbitrary real outlier

**Lemma.** For monic real V of degree m>=24, roots |z|<=5/4, and second power sum >=-3, V(T)1 has m distinct roots in (-1,1). Applying any real factor T-a_* last to such a polynomial gives only simple real roots, whether or not a_* is in the disk.

Proof. Suppose F is of degree d, with d distinct roots r_i in (-1,1). A real factor T-a with |a|<2 increases degree by one and preserves simple interval roots: at every root r_i, (T-a)F(r_i)=(r_i^2-1)F'(r_i)/2 has alternating signs, and at the endpoints its values are (-2-a)F(-1), (2-a)F(1). The intermediate value theorem gives one root in each gap and both end intervals. For degree zero the linear formula gives the same. For an arbitrary real a, replace the endpoint tests with the signs at minus and plus infinity using the leading coefficient; both outer roots are real, though possibly outside the interval. This proves the final assertion.

For a conjugate pair z=a+ib (b!=0), put A=2a, B=2b. Let G=(L-u)F with |u|<4; the real-factor argument gives d+1 simple interval roots s alternating with the r_i. At such s, F(s)!=0 and

G/F=(x^2-1) sum_i 1/(x-r_i)+4x-u.

Differentiate and use G(s)=0 to get

(1-s^2)G'(s)/F(s)
=4(1+s^2)-2us+(1-s^2)^2 sum_i 1/(s-r_i)^2
>=4(1+s^2)-2|u||s|+d(1-|s|)^2
>=d+4-(d+|u|)^2/(d+4).

The first inequality uses |s-r_i|<=1+|s|; the second is completing a square. With H=((L-A)^2+B^2)F, at s one has

H(s)/F(s)=-(1-s^2)G'(s)/F(s)+(A-u)^2+B^2.

Therefore if

(4) (A-u)^2+B^2 < d+4-(d+|u|)^2/(d+4),

H has opposite sign to F at the roots of G. These signs alternate. At x=+/-1, H is the positive multiple ((+/-4-A)^2+B^2)F(x). Since F has no roots in either end interval of G, there are d+2 sign changes on the successive intervals between the endpoints and roots of G. Hence H has d+2 distinct roots in (-1,1), all its roots. The corresponding factor in T gives H/4 and the same roots. This is the shifted interval-insertion mechanism of the known Zuo/RealRooted argument; the following budget adapts it to pencils.

If d>=6, set u=0. The threshold is (8d+16)/(d+4)>=32/5>25/4, whereas A^2+B^2<=25/4. Hence every remaining disk pair is admissible.

For d<6, let C_d=(2+(25/16)d)/(15-d), v=(6-d)/4, tau=d+4-(d+v)^2/(d+4), and p=(25/4+v^2-tau)/(2v). The six exact checks in starting_constants() and Lean's six_starting_checks establish for d=0,...,5:

0<v<4, p>0, 4C_d+v^2<tau, p^2<(25/4-4C_d)/2,
(3+(25/16)d)/(24-d)<=C_d.

Suppose Re(z^2)>=-C_d. Then A^2-B^2>=-4C_d. Choose u with |u|=v and sign agreeing with A (either sign at A=0), and write x=|A|. If x>p then (A-u)^2+B^2<=25/4-2v x+v^2<tau. If x<=p, it is at most 2x^2-2v x+4C_d+v^2, a convex quadratic, whose maximum on [0,p] is at an endpoint. Its value at 0 is <tau by the third check; its value at p is <25/4-2v p+v^2=tau by the fourth check. This proves (4).

Now start F=1, and insert factors of V in an appropriate order. If d factors have already been inserted (counting degree), the sum of Re(z^2) for remaining roots is >=-3-(25/16)d. When d<6 the number of remaining roots is m-d>=24-d, so one remaining root satisfies Re(z^2)>=-(3+(25/16)d)/(24-d)>=-C_d. If it is real, use the real factor; otherwise insert its conjugate pair using the preceding admissibility criterion. For d>=6 every remaining factor works without a moment constraint. Factors commute as polynomials in T. At every step the degree increases by the factor degree, all roots remain simple in (-1,1), and the process terminates. The arbitrary real factor, if any, can be inserted last by the first paragraph. QED.

By sections 2 and 3, under (3) both P_n,P_{n+1} have simple interval roots, and P_{n+1}+lambda P_n has only simple real roots for every real lambda. To infer strict interlacing without an external pencil theorem: let f=P_n, g=P_{n+1} have degrees m,m+1 and positive leading coefficients. If f and g share a root r, choose lambda=-g'(r)/f'(r), making a multiple root, contradiction. The rational function g/f therefore has simple poles r_i, with nonzero residues A_i=g(r_i)/f'(r_i). Its derivative is never zero away from the poles on the real axis (else choose lambda=-g/f to obtain a multiple root). At plus infinity this derivative tends to the positive leading-coefficient ratio. Near each pole its sign is that of -A_i. By continuity on each successive interval from right to left, all A_i<0. Hence g(r_i) has opposite sign to f'(r_i), and alternating signs plus the two signs at infinity force strict interlacing. Equation (2) transfers the result to D/t.

It remains to certify (3) for all the infinite and intermediate ranges. The following two sections provide finite, exact bounds for this purpose.

## 4. Every large cutoff k>=37

In the bivariate reflected series, split off the loss-zero series:

sum_{n>=0} S_{n,k}(w)u^n = P_k(u) exp(E_k(u,w)),
P_k(u)=exp(sum_{j>=k}u^j/j),

E_k(u,w)=sum_{j>=k,d>=1,e|j,(d,e)!=(1,1)}
  mu(e)/(jd) w^{jd-j/e} u^{jd}.

Let p_n=[u^n]P_k. Its coefficients are nonnegative, p_0=1, p_1=...=p_{k-1}=0, and n p_n=sum_{i=0}^{n-k}p_i for n>=k. By induction 1/(2k-1)<=p_n<=1/k for n>=k: this is immediate for k<=n<2k where p_n=1/n; otherwise substitute the bounds for n-2k+1 earlier positive-index terms. Also p_n>=1/n by the single-cycle term. Thus p_{n-i}/p_n<=2 when n-i>=k, is zero for 1<=n-i<k, and is <=n when i=n.

Define positive coefficient majorants (at K=37) for every k>=K:
e_i=sum_{j|i,j>=K,e|j,(j,e)!=(i,1)} |mu(e)| s^{i-j/e}/i,
w_i=sum over the same terms with the additional factor (i-j/e).
Then e_i bounds ||[u^i]E_k|| and w_i bounds its differentiated norm. Define nonnegative series c(u)=exp(sum_i e_i u^i), and c_w(u)=c(u) sum_i w_i u^i. By coefficient convolution c_i bounds the coefficient norm of exp E_k, and (c_w)_i its differentiated norm. In particular

||U_n-1|| <= 2 sum_{i>=1} c_i + sup_{i>=1} i c_i,
||U_n||_1 <= 2 sum_{i>=1}(c_w)_i + sup_{i>=1} i(c_w)_i.

This follows from the p_{n-i}/p_n bounds, separating the term i=n, and noting that exp(E_k) has constant term 1 in u. It is uniform in n>=k and k>=37.

The function large_cutoff() in full_cert23.py evaluates upper bounds for the displayed sums and suprema exactly. The finite prefix i<=M=400 is computed from

c_0=1, i c_i=sum_{j=1}^i j e_j c_{i-j},
(c_w)_i=sum_{j=1}^i w_j c_{i-j}.

For the tail, every positive loss i-j/e>=i/2, and there are at most i^2 terms, each with denominator i and |mu(e)|<=1. Thus e_i<=i(9/10)^i and w_i<=i^2(9/10)^i, using (9/10)^2>s. Put rho=17/16 and v=(9/10)rho=153/160<1. For i>=M+1=L0, the weighted e and w tails at u=rho are bounded by the geometric moment sums

v^{L0}(L0/(1-v)+v/(1-v)^2),
v^{L0}(L0^2/(1-v)+2L0 v/(1-v)^2+v(1+v)/(1-v)^3).

Adding finite prefix gives upper bounds E,EW for sum e_i rho^i and sum w_i rho^i. The code checks E<1, so c(rho)<=exp(E)<=1/(1-E)=Z, and c_w(rho)<=EW Z=ZW. The omitted unweighted sums are at most Z rho^{-L0} and ZW rho^{-L0}. Their omitted weighted suprema are at most L0 Z rho^{-L0} and L0 ZW rho^{-L0}, since i rho^{-i} decreases for i>=L0 (rho>(L0+1)/L0). This bounds the entire infinite sums, not only a truncated estimate.

The exact checks yield a<=19/1000 for ||U_n-1|| and d<=39/100 for ||U_n||_1. Hence adjacent normalized differences have delta0<=2a, delta1<=2d, giving b0<=2a/(1-a)<=1/4 and b1<=2d/(1-a)^2<1. The rounded-up rational inequalities are also Lean-checked. Since n>=k>=37, n>=27 as required. This completes the infinite large-cutoff region.

## 5. All 34 small cutoffs, with finite anchors and rigorous infinite tails

For a fixed k<37, the all-length identity
product_{j>=1}(1-z^j)^(-M_j(q))=1/(1-qz)
follows by logarithms and Mobius inversion sum_{j|i}jM_j(q)=q^i. Therefore

sum S_{n,k}(w)u^n = H_k(u,w)/(1-u),
H_k=product_{1<=j<k}(1-(uw)^j)^{M_j(1/w)}.

Writing h_n=[u^n]H_k gives S_n=sum_{j=0}^n h_j and the exact recurrence

(5) h_0=1, n h_n=sum_{i=1}^n C_i h_{n-i},
C_i(w)=-sum_{j|i, j<k} sum_{e|j} mu(e) w^{i-j/e}.

All coefficients of C_i are integers, and deg C_i<=i. The code computes h_n exactly with numerator n! h_n, whose recurrence uses integer factors (n-1)!/(n-i)!. It simultaneously computes S_n with numerator n! S_n.

For 40<=n<90, direct norms of U_n-1, U_n and the exact normalized difference U_{n+1}-U_n give (3). The code checks all 50*34=1700 pairs. The normalized difference is computed by cross multiplication of the scaled integer S_n and S_{n+1} coefficient arrays, so no numerical division error is involved.

For every n>=N=90 we use an a posteriori bound on the entire tail of (5). Write c_i=||C_i||, d_i=||C_i||_1, and choose M=400. For i>M,
c_i<=A s^{i-k+1}, d_i<=i A s^{i-k+1}, where A=sum_{j<k}tau(j) and tau(j) is the number of divisors of j. This is because all j<k, hence i-j/e>=i-k+1, and there are at most A terms. The code obtains upper bounds Ctail(l)>=sum_{i>l}c_i, Dtail(l)>=sum_{i>l}d_i for 0<=l<=M by adding the exact prefix to the two geometric tails

A s^{M-k+2}/(1-s),
A s^{M-k+2}((M+1)/(1-s)+s/(1-s)^2).

Let C=Ctail(0), D=Dtail(0), and from the computed h_j for 0<=j<=N set

A0=sum_{j=0}^N ||h_j|| Ctail(N-j),
A1=sum_{j=0}^N (||h_j||_1 Ctail(N-j)+||h_j|| Dtail(N-j)).

If N+1>C, recurrence (5) yields

T0=A0/(N+1-C) >= sum_{j>N}||h_j||,
T1=(A1+D T0)/(N+1-C) >= sum_{j>N}||h_j||_1.

For rigor this may first be applied to finite partial tails: multiply by N+1, bound the recurrence sum using j<=N terms by A0 and later terms by C times the partial tail. For the differentiated recurrence use the product rule and bound the extra later-index contributions by D T0. Rearrangement and monotone limits prove the stated bounds; no assumption of convergence or truncation error is needed.

Now p_n=S_n(0), so for n>=N,
p_n>=p_N-T0=:lo,
||S_n-p_n||<=||S_N-p_N||+T0,
||S_n||_1<=||S_N||_1+T1.

The exact computation checks lo>0 and uses

a=(||S_N-p_N||+T0)/lo,
d=(||S_N||_1+T1)/lo.

Since S_{n+1}=S_n+h_{n+1} and p_{n+1}=p_n+h_{n+1}(0),

U_{n+1}-U_n=(h_{n+1}-h_{n+1}(0)U_n)/p_{n+1}.

Its norm is <=T0(2+a)/lo and its differentiated norm <=(T1+T0*d)/lo. These are the delta0,delta1 in (3), uniform for every n>=90. The exact checks pass a<1, b0<=1/4, b1<=1/2 for all 34 cutoffs. Thus the proof covers all n>=40 when k<37. Note that n=90 itself is covered, so there is no off-by-one gap.

## 6. The finite initial range and the precise exceptions

For 3<=n<40 and 3<=k<=n, compute the exact D_{n,k}/t and D_{n+1,k}/t coefficient vectors using (1) and the necklace product. For each q=1,...,40 the integer recurrence for F is

n F_{n,k}(q)=sum_{i=1}^n B_{i,k}(q) F_{n-i,k}(q),
B_{i,k}(q)=sum_{j|i,j>=k} sum_{e|j} mu(e)q^{j/e},
F_{0,k}=1.

Then the coefficient of t^d in D is sum_{j=0}^d (-1)^j binom(n+1,j) F_{n,k}(d-j+1). Only d<=n-1 is needed because ordinary descents are at most n-1. The code independently compares these coefficients to direct enumeration of all permutations for n<=8, with the cycle filter forbidding any positive return of length <k. The exact finite vectors all have positive constant after stripping t, nonnegative coefficients, and the required consecutive degrees n-3 and n-2.

For polynomials f,g of degrees m,m+1 with positive leading coefficients, compute successive negative Euclidean remainders starting at (g,f), replacing each nonzero remainder by a positive scalar multiple. The integer implementation multiplies by |leading coefficient of divisor| at each elimination and adjusts the subtraction sign accordingly, then divides by a positive content gcd; therefore its result is a positive multiple of the exact rational remainder. At every nonzero step the certificate demands a degree drop of exactly one and a positive leading coefficient.

If the final nonzero member is constant, reverse induction proves strict interlacing: start with the linear and constant final two polynomials. At roots of the current divisor, the preceding polynomial is a negative positive-scaled multiple of the next one, hence changes signs alternately, and the positive leading coefficient gives both outer roots. This proves simplicity, reality, and the correct interlacing orientation at every preceding pair. If a positive-leading common gcd is present, divide the entire chain by it, obtaining the same degree-drop/sign induction. When that gcd has only real roots, reinserting its common multiset preserves weak interlacing (the difference of the two cumulative root counts is unchanged). Here the only nonconstant gcd observed in successful pairs is exactly t+1, so no external rowwise real-rootedness assumption is needed.

The exact computation covers all 703 initial pairs. Successful pairs are strict except the three with gcd t+1, namely (4,3),(4,4),(5,3). All successful roots are negative because the polynomials have nonnegative coefficients and positive constant. The remaining two pairs are (5,4),(5,5), for which

D_{5,k}=6t(1+t)^2,
D_{6,k}=t(9+53t+47t^2+11t^3).

The repeated root -1 of the smaller polynomial forces a root -1 of the larger one under weak interlacing. But D_{6,k}(-1)=8. This independently certifies both failures, regardless of the remainder test. Both coefficient vectors have also been independently checked in Lean from direct permutation enumeration (A22 and A23), and the original source already knows this failure.

Combining sections 4-6 covers all integer pairs n>=k>=3, including the boundary n=k, with no gaps. Multiplying both stripped polynomials by the common factor t preserves weak interlacing and cannot repair the repeated-root obstruction at -1. This establishes the theorem.

## 7. Review obligations

This is a complete candidate for the corrected consecutive-interlacing question, with an explicit infinite-range proof and finite exact arithmetic. The independent mathematical review should check the Gessel-Reutenauer specialization, the ratio and one-outlier argument, shifted insertion inequalities and moment selection, the coefficient-norm recurrence tail and large-cutoff majorants, and signed remainder induction. Existing reviews of the two small exceptional cases do not count as reviews of this complete proof. Full Mathlib formalization (including exact recurrence coverage) remains to be done. No internal verification or new original count may be asserted until the required independent reviews and source-priority determination are complete.
