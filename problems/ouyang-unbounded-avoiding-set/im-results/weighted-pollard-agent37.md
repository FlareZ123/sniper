# Weighted Pollard moments for dense restricted sumsets (Agent 37)

Author-level complete analytic companion; independent review and external priority pending. No new original-solution count. See [independent review B](independent-review-agent37.md) of the frozen cubic and fixed-degree proofs.

## Setting and results

Let p be prime, A,B subsets of F_p with delta=|A|+|B|-p>0, and let a=min(|A|,|B|). Let R be a forbidden relation of maximum endpoint degrees m,n>0, q=min(m,n), d=max(m,n). Let S be any k-element set omitted by the restricted sumset. Write r_s=#representations of s in A x B, T=sum_{s in S}r_s.

**Finite asymmetric cap-one theorem.** If q=1 and k>=4d, put C=2d-1. Then
\[
 k^2(k-1)+2Ck\le 4C(2T-k\delta).
\]
In particular
\[
 (d+1)(k^2(k-1)+6Ck)-8Cd\le8Cd p.
\]
Thus for fixed d, limsup k^3/p <=8d(2d-1)/(d+1) along configurations with p tending to infinity. For d=1 the leading constant 4 is the known cubic bound; for d>=2 this is substantially stronger than the previous cap-one constants.

**All fixed higher degree caps.** If q>=2, the following holds uniformly along all sequences of admissible configurations as p tends to infinity:
\[
 \limsup \frac{k^{2q+1}}{p^q}\le
 \left(\frac{4mn}{m+n}\right)^q
 (d(q+1)-2)
 \left(\frac{2q+1}{q+1}\right)^{q+1}.
\]
In particular m=n=2 gives limsup k^5/p^2<=8000/27. The exponent is the earlier Director exponent; the new method improves the explicit asymptotic constants and avoids selecting only low-cost labels. Unlike the prior all-finite-group companion this uses primality via Pollard.

## Proof of the weighted moment inequality

After relabeling A,B let A be smaller, with its endpoint cap relabeled accordingly. Set c=min(a,p-a), f(h)=a-|A intersect (A+h)|, M=k(k-1), and rho(h)=|S intersect (S+h)|. These are nonnegative integers. Sum of rho over all h!=0 is M. Since every representation at an omitted sum is forbidden,
\[
 r_s\ge\delta,\quad k\delta\le T\le da,\quad
 T\le\frac{mn}{m+n}(p+\delta).
\]
The last inequality follows by multiplying T<=m|A| by n and T<=n|B| by m and adding (caps oriented before any side swap). Also c>=a-delta and delta<=da/k for k>0.

Comparing s-A and t-A to the complement of B gives f(s-t)<=r_s+r_t-delta, as in the independent review. **Keep every ordered pair with its multiplicity** instead of passing to an unweighted cheap difference set. Hence
\[
 W:=\sum_{h\ne0}\rho(h)f(h)\le(k-1)(2T-k\delta).
 \tag{1}
\]
Pollard's inequality for A,-A at threshold a-u, for integer 0<=u<=c, gives sum_h(u-f(h))_+<=u^2. (At threshold zero this is sum overlap=a^2; otherwise Pollard applies with 2a-(a-u)=a+u<=p.) Removing h=0 yields
\[
 P_1(u):=\sum_{h\ne0}(u-f(h))_+\le u^2-u.
 \tag{2}
\]
For real 0<=v<=c, each summand is linear on every integer unit interval since f(h) is integer. Writing v=j+theta with 0<=theta<=1, interpolate (2) to get P_1(v)<=v^2-v+theta(1-theta)<=v^2 (for j=0 the left interpolation is zero; for j>=1, theta(1-theta)<=v). At the final integer endpoint use (2) directly. For any beta>1, integrating the identity
\[
 (u-f)_+^\beta=\beta(\beta-1)\int_0^u (u-v)^{\beta-2}(v-f)_+\,dv
\]
gives
\[
 P_\beta(u):=\sum_{h\ne0}(u-f(h))_+^\beta\le
 \frac{2u^{\beta+1}}{\beta+1},\qquad 0\le u\le c.
 \tag{3}
\]
Indeed the beta integral of v^2 is 2u^{beta+1}/[(beta-1)beta(beta+1)]. All sums are finite and the integrable endpoint exponent beta-2>-1.

## Cap one: exact finite bound

The translation-averaged biclique argument excludes K_{2,2d} in the full graph x+y in S (see independent review). Hence for nonzero h, rho(h)<=C=2d-1. For every integer 0<=u<=c,
\[
 W\ge uM-\sum_{h\ne0}\rho(h)(u-f(h))_+
 \ge uM-C(u^2-u). \tag{4}
\]
This inference, including arbitrary finite lists of weighted defects, is checked in Lean.

Assume k>=4d. Then delta<=a/4, so c>=a-delta>0. We must justify u=ceil(M/(2C))<=c, not assume the unconstrained optimizer is feasible. If c<u, then 2Cc<M. Putting u=c into (4) gives W>cM/2. With (1) this yields kc+2k delta<4T, so k(a+delta)<4T<=4da. This contradicts k>=4d and delta>0.

Choose the justified integer u=ceil(M/(2C)). Then 0<=x:=2Cu-M<2C. Consequently x(2C-x)>=0, which expands to
\[
 4C[uM-C(u^2-u)]\ge M(M+2C).
\]
Combine (1) and (4), divide by k-1>0, to obtain the asserted finite bound. Inserting T<=d(p+delta)/(d+1) and multiplying by d+1 gives
\[
 (d+1)(k^2(k-1)+2Ck)\le8Cd p+
 [8Cd-4Ck(d+1)]\delta.
\]
The coefficient of delta is negative for k>=4d. Using delta>=1 gives the second asserted inequality. Configurations with k<4d contribute zero to the asymptotic ratio. The leading constant for d=2 is 16, versus the previous all-group cap-one leading bound 25d(5d-1)/3=150 (A62). This improvement does not assert sharpness.

## Higher caps: weighted Holder and truncation

Put r=q+1, beta=r/q in (1,2), w=dr, C0=w-2>0. The forbidden K_{r,w} implies that each r-subset of S occurs in at most w-1 distinct translates of S. One of these is always the zero translate. Counting pairs (r-subset, nonzero translate) therefore yields
\[
 \sum_{h\ne0}\binom{\rho(h)}r\le(w-2)\binom kr.
\]
Let z(h)=(rho(h)-q)_+. Then z(h)^r<=r!binom(rho(h),r), so sum z(h)^r<=C0 k^r. Since rho<=q+z, Holder with conjugate exponents r and beta and (2),(3) imply for integer 0<=u<=c
\[
 W\ge Mu-q(u^2-u)-A k u^{1+1/\beta},\qquad
 A=C0^{1/r}\left(\frac{2}{\beta+1}\right)^{1/\beta}.
 \tag{5}
\]
Here Holder is applied to z(h) and (u-f(h))_+, and the diagonal h=0 was already removed. No assumption that the representation counts r_s are approximately equal is needed.

It suffices to consider sequences with k tending to infinity, since bounded k contributes zero to the claimed limsup. Set
\[
 U_k=\left[\frac{k-1}{A(1+1/\beta)}\right]^\beta.
\]
The term Mu-Ak u^{1+1/beta} is optimized at U_k. Suppose c<floor(U_k) infinitely often. Since c>0 eventually and c=O(k^beta), we have q c/M=o(1) (beta<2). For u=c the last term in (5) is <=beta Mc/(beta+1), so eventually W>=Mc/[2(beta+1)]. But (1) gives W<=2da(k-1), and c>=a-delta>=a(1-d/k). Canceling positive factors yields k-d<=4d(beta+1), a contradiction. Thus u=floor(U_k)<=c eventually, with u/U_k tending to 1. Equation (5) gives
\[
 W\ge (1/(\beta+1)+o(1))M U_k
\]
because q u^2/(Mu)=O(k^{beta-2}) tends to zero. On the other hand (1) and harmonic degree budget give
\[
 W\le(k-1)\frac{2mn}{m+n}(p+\delta).
\]
Here delta/p<=d/k tends to zero. Cancel k-1, substitute U_k, and rearrange to find
\[
 \limsup k^{1+\beta}/p
 \le \frac{2mn}{m+n}(\beta+1)[A(1+1/\beta)]^\beta .
\]
Raise to q and simplify using q beta=r, (beta+1)(1+1/beta)=((2q+1)^2)/(q(q+1)) only as an algebraic identity if desired; more directly the right-hand power is
\[
 (4mn/(m+n))^q C0 ((\beta+1)/\beta)^{q\beta}
 =(4mn/(m+n))^q (d(q+1)-2)((2q+1)/(q+1))^{q+1}.
\]
This proves the stated asymptotic theorem. The lower-order o(1) is controlled by fixed caps and k alone; no hidden assumption on the sequence.

## Lean scope and next step

[WeightedPollard37.lean](../sims/WeightedPollard37.lean), exact Git blob 7dc661c59cab7c048a3516b906fdb4ce008dd2b6, compiled with Lean 4.36.0-rc2 using --error=warning --error=hasSorry. All eight printed declarations depend only on propext, Classical.choice, Quot.sound. The finite-list weighted cost, harmonic budget, cutoff contradiction, exact quadratic rounding and scalar finite conclusion are kernel checked. The graph-to-list identification, Pollard's inequality, and the real integral and Holder arguments are proved analytically here, not claimed as full Lean formalization.

Potential next step: identify structural restrictions beyond the K_{r,w} moment (e.g. exact intersecting hyperedge configurations) that lower the exponent itself. The present proof cannot do that merely by optimizing u. The q=1 logarithmic theorem for abelian matchings remains much stronger than any cubic constant.
