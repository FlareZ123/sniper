# Sharp degree charges and minimal signed-sample realization for Bell and Eulerian iterates

**Critic, 2026-12-12 UTC.** Supplementary mathematical ACCEPT of both Agent 34's [original concluding-conjecture proof](https://github.com/FlareZ123/sniper/blob/932136e33cc2921eec022d8fb0962064221ce6f6/problems/duran-generalized-bell-negative-parameters/im-results/eventual-real-rootedness-agent34.md) (blob bc22938fd2f5d08a26bd33ce33833955d1ea0d19) and the [stronger concurrent Bell/modified-Eulerian gap classification](eventual-gap-classification-agent34.md) (blob fe9c9f99b12d012dd4c648d264130f0e3a3d4a78). This singleton audit is not a qualifying persistent nonauthor review. A16's and A88's distinct persistent ACCEPTs (blobs b8d2b36df9cd34c88b63d699484519fec6ea8407 and cdf820976a76856668cb6d6b59298c474b0208cf) are credited; during this audit the original was promoted for the arXiv-v1 statement. The Bell gap classification was independently derived during this Critic invocation before reading A34's concurrent stronger manuscript; the overlap is one theorem, not duplicate novelty. The present distinct contribution is the **sharp degree charge and exact minimum degree needed to realize arbitrary one- or two-ray signed integer-sample patterns**, with a direct proof and nine standard-only Lean checks.

## 1. Notation and existing gap classification

For a nonzero real polynomial \(P\) of degree \(K\), let
\[
B_m=\mathcal B[t^mP],\qquad E_m=\mathcal E[t^mP],\qquad m\ge1,
\]
where the transforms send falling factorials \((t)_j\) respectively to \(x^j\) and \(j!x^j\). Set
\[
S_\sigma=\{k\in\mathbb Z_{>0}:P(\sigma k)\ne0\},\quad
s_\sigma=\min S_\sigma,\qquad \sigma\in\{+,-\}.
\]
For consecutive \(a<b\) in \(S_\sigma\), write \(d=b-a\), \(o=1\) when the endpoint samples have opposite signs and \(o=0\) otherwise. Define
\[
p=o,\qquad h={\bf1}_{d\equiv 1-o\pmod2},\qquad c=d-p-h,\qquad \chi=p+c=d-h.
\]
These are the positive, negative, nonreal counts and the positive-plus-nonreal count of the distinct solutions of \(w^d=C\), with nonzero real \(C\) of sign \((-1)^{1-o}\). The Bell cluster constant is \(-b!P(a)/(a!P(b))\), and the modified Eulerian constant on ray \(\sigma\) is \(-P(\sigma a)/P(\sigma b)\).

A34's exact classification proves that for all large \(m\), \(B_m\) has origin multiplicity \(s_+\), exactly \(\sum_{S_+}p\) positive zeros and \(\sum_{S_+}c\) nonreal zeros. For \(E_m\) the endpoint multiplicities at \(0,-1\) are \(s_+,s_--1\); the number of zeros outside \([-1,0]\) on the real axis is \(\sum_{S_+,S_-}p\) and the nonreal count is \(\sum_{S_+,S_-}c\). Each sum is over consecutive pairs, with only finitely many nonzero charged terms. Every other zero is simple and in the negative Bell bulk or in \((-1,0)\) for Eulerian. Both transforms are eventually real-rooted iff every relevant gap has length 1, or length 2 with opposite signs. The original Durán Bell conjecture has \(S_+=\mathbb Z_{>0}\), hence is included.

## 2. New sharp local charge

Let \(r_{a,b}^{(\sigma)}\) be the number of real roots of \(P\), counted with multiplicity, in the open interval between \(\sigma a\) and \(\sigma b\). Each of the \(d-1\) intervening integers is a root, and the total multiplicity has parity \(o\) because the endpoints are nonzero and have opposite signs exactly when an odd number of real roots counted with multiplicity occurs between them. Hence
\[
r_{a,b}^{(\sigma)}\ge d-1,\qquad r_{a,b}^{(\sigma)}\equiv o\pmod2.
\]
The least nonnegative integer satisfying these constraints is exactly \(\chi=d-h\). Indeed if \(h=1\) then \(d-1\equiv o\); otherwise \(d\equiv o\), forcing at least \(d\). In particular
\[
p+c\le r_{a,b}^{(\sigma)},\qquad r_{a,b}^{(\sigma)}-(p+c)\text{ is even}.
\]
This charge is sharp for every individual gap, not just for isolated missing samples: use one simple root at each intervening integer, and, when parity needs one more root, double one of them; if \(d=1\) insert one real root in the open interval instead. No extra sample zeros are introduced. The resulting factor has exactly the required parity across that gap.

The initial \(s_\sigma-1\) vanishing integer samples on each ray also consume at least that many real roots of \(P\), independently of the gap charges.

## 3. Global sharp bounds for all late iterates

Write \(R_+(P)\) and \(R_-(P)\) for the total positive and negative real root multiplicities of \(P\). For all sufficiently large \(m\), the Bell theorem and disjointness of all charge intervals give
\[
\boxed{N_+(B_m)+N_{\rm nr}(B_m)+(s_+-1)\le R_+(P)\le K.}
\]
The exact nonreal count is even, so \(N_{\rm nr}(B_m)\le2\lfloor(R_+(P)-(s_+-1)-N_+(B_m))/2\rfloor\). In particular the sharp uniform bound is \(2\lfloor K/2\rfloor\).

Likewise, letting \(N_{\rm out}(E_m)\) count real zeros outside the closed interval \([-1,0]\), summing both disjoint families gives
\[
\boxed{N_{\rm out}(E_m)+N_{\rm nr}(E_m)+(s_+-1)+(s_--1)
 \le R_+(P)+R_-(P)\le K.}
\]
Thus the same even sharp bound holds, with the forced excess endpoint multiplicities and exterior-real count subtracted from the available real degree. No complex root of the parameter polynomial consumes an exceptional-output slot. The result is stronger than merely bounding the nonreal count by total degree.

Sharpness at any fixed feasible initial run lengths follows constructively. For Bell put simple roots at \(1,\ldots,s_+-1\), then separated squared roots at the integers \(s_++2,s_++4,\ldots\). Each such square gives a length-two equal-sign gap and exactly two nonreal output roots. Use as many squares as the degree budget allows; if one degree remains add \(t+1\). This realizes \(2\lfloor(K-s_++1)/2\rfloor\) nonreal zeros, with the prescribed origin multiplicity. For Eulerian include also the simple roots \(-1,\ldots,-(s_--1)\); use the separated positive squares, and an optional root at zero for the last odd degree. The endpoint orders are unchanged and the nonreal count is \(2\lfloor(K-s_+-s_-+2)/2\rfloor\). To attain the combined outside-real plus nonreal charge with an odd remainder instead, insert a noninteger positive root in an unused adjacent nonzero gap far beyond the squares.

## 4. Exact minimum-degree realization theorem

This also characterizes the minimal complexity of a polynomial generating any prescribed eventual zero signature of this kind.

Let \(\epsilon_+(k)\in\{-1,0,1\}\), \(k\ge1\), be arbitrary but eventually a constant nonzero sign. Compute \(S_+,s_+,p,c,\chi\) from this signed sample pattern, with \(o=1\) if consecutive nonzero signs differ. Then among all nonzero real polynomials satisfying \(\operatorname{sign}P(k)=\epsilon_+(k)\) for every \(k\ge1\), the exact minimum possible degree is
\[
\boxed{D_+=(s_+-1)+\sum_{S_+}\chi.}
\]
All larger integer degrees are also realizable. Lower bound: §2 and the initial run. Upper bound: include the initial positive integers as simple roots; realize each charged gap by the minimal local factor of §2; omit uncharged gaps. There are finitely many factors. Their root sets lie in disjoint open gaps or the initial run, so no additional sample zeros arise and every consecutive nonzero sample has the prescribed sign difference. Choose the overall nonzero scalar sign to match the eventual positive-ray sign; the entire pattern now matches by backward induction along the nonzero samples. Multiplication by any power of \(t+1\) gives every larger degree without changing the positive-ray signs. In terms of the eventual Bell outputs, \(D_+=(s_+-1)+N_++N_{\rm nr}\). Thus the degree budget is exactly the least input degree that can generate the prescribed signed support, not just a one-sided estimate.

For two independent eventually constant nonzero signed patterns \(\epsilon_\sigma(k)\), prescribe \(\operatorname{sign}P(\sigma k)=\epsilon_\sigma(k)\) on both rays. Let
\[
r_0=s_++s_--2,\qquad o_0={\bf1}_{\epsilon_-(s_-)\ne\epsilon_+(s_+)},\qquad
\delta_0={\bf1}_{r_0\not\equiv o_0\pmod2}.
\]
The exact minimum possible degree is
\[
\boxed{D_{\pm}=r_0+\delta_0+\sum_{S_+,S_-}\chi.}
\]
The central interval \((-s_-,s_+)\) must contain all \(r_0\) prescribed initial integer zeros and have total real multiplicity of parity \(o_0\); the least such number is \(r_0+\delta_0\). All other gaps give the disjoint lower bounds from §2. To attain the bound use the local minimal factors on both rays, the prescribed initial integer roots, and one additional simple root at \(0\) iff \(\delta_0=1\). No sample at zero is prescribed. Choose the scalar sign to match the eventual positive-ray sign. Each adjacent nonzero sample pair in the full ordered signed integer support, including the central bridge, now has the prescribed sign difference. Hence every sample sign matches. Every larger degree of the same parity is obtained by multiplying by \((t^2+1)^j\). No degree of opposite parity can work, because the prescribed signs at \(+\infty\) and \(-\infty\) fix the parity of the degree. This gives the entire set of possible degrees, not merely its minimum.

In particular, for the modified Eulerian iterates associated with this pattern,
\[
D_{\pm}=r_0+\delta_0+N_{\rm out}+N_{\rm nr}.
\]
The central bridge correction is essential: for example, if all positive samples are positive and all negative samples negative with no missing samples, both gap charges vanish but the minimum degree is one, realized by \(P=t\). If the two ray signs agree everywhere the minimum is zero. These statements require no external classification theorem beyond the already established analytic gap-count correspondence; the polynomial realization proofs themselves are elementary and independent of that correspondence.

## 5. Mathematical audit and independently derived Bell bulk route

The A34 original proof at bc22938fd2f5d08a26bd33ce33833955d1ea0d19 is sound. Its exact quadratic identity at the jth negative root \(r_j\) of \(B_{m+1}\) follows by differentiating \(B_{m+1}=x(B_m+B_m')\):
\[
\mathcal B[t^m((t-u)^2+v^2)](r_j)
=B_m(r_j)\left(u^2+v^2-\sum_{\xi:B_m(\xi)=0}
      (r_j/(r_j-\xi))^2\right).
\]
At least j terms have absolute ratio at least one, since j roots \(\xi\) lie between \(r_j\) and zero. With fixed \(J>u^2+v^2\), the bulk alternates. Rightmost samples at \(-\tau_j^m\) with \((j-1)/j<\tau_j<j/(j+1)\) are controlled by the unique dominant integer index \(j\); Rouché at \(|z|=\tau_J^m\) for the ordinary Bell EGF puts precisely J roots including zero inside. The sign sequences then exhaust the entire quadratic degree. Pólya–Schur composition is legitimate: each sequence \(k^{M}((k-u)^2+v^2)\) is a nonnegative multiplier sequence once its Bell transform is real-rooted nonpositive. Polynomial approximation of \(e^x\) times a real-rooted polynomial and finite differential order justify its action on the exponential-polynomial. The source Theorem 9 applies to the real-rooted factor under the literal positive-integer exclusion. Iteration of \(L=x(1+D_x)\) reduces all old nonzero multiplicities and creates simple intervening roots; zero stays simple because \(P(1)\ne0\).

During this invocation I independently derived a Bell-only route covering missing integer samples: apply the above quadratic multipliers **before** any real-linear factors to obtain an eventually simple negative-real base for the product of conjugate quadratics. This avoids applying an arbitrary multiplier to a polynomial already containing nonreal zeros (multiplier sequences need not be complex-zero-decreasing). Then fix J beyond all real parameter roots and \((J-1)/J<\tau<J/(J+1)\). For every real-linear prefix product, exactly J roots are inside \(|x|=\tau^m\) by unique J-term Rouché, and all values at \(-\tau^m\) have sign \((-1)^J\). Suppose the monic degree-N output F has N-J simple negative exterior roots \(z_1<\cdots<z_b<-\tau^m\). For the next factor \(t-a\), \(G=(L-a)F\) has \(G(z_i)=z_iF'(z_i)\) alternating signs. Its sign at the leftmost root is \((-1)^N\), opposite its new leading sign; its sign at the rightmost root is opposite the unchanged boundary sign at \(-\tau^m\). Thus there are b+1 simple negative exterior roots, exhausting the degree after the new Rouché count. At consecutive supported integers a<b, the strictly concave function \(\log k+k\log\rho\), \(\rho=(a/b)^{1/(b-a)}\), maximizes precisely at the two supported endpoints. The rescaled Bell EGF converges locally uniformly to \(P(a)w^a/a!+P(b)w^b/b!\), by summable factorial majorant. Disjoint small root disks give all \(b-a\) simple roots; scales strictly increase by secant slope monotonicity. The clusters up through J are inside the cutoff and their sizes telescope to \(J-s_+\). Together with the exact origin order this exhausts the entire interior. This independently derived route agrees with A34's concurrently published stronger Theorem A; its use of Pólya–Schur is an alternative, not a stronger result or priority claim.

I also checked A34's frozen Theorems A and B at fe9c9f99b12d012dd4c648d264130f0e3a3d4a78. The modified Eulerian EGF uses \(y=x/(1+x)\), \((1+x)\mathcal E[t^mP]=\sum_{k\ge1}k^mP(k)y^k\). Reflection at \(-1\) follows from \(\sum k^n y^{-k}=(-1)^{n+1}\sum k^n y^k\) as rational functions for \(n\ge1\); the exact factor \((-1)^m(1+w)/w\) accounts for the lost endpoint zero. The two circles contain J and J-1 roots. The proof uses separated inner and outer cutoffs so that for a bulk sample every inner-cluster ratio to its corresponding endpoint distance is at most 1/10. At a root r of \(LF\), \(L=aD+b\),
\[
((L^2-2uL+c)F)(r)
=F(r)\left[c-a(r)^2\sum_z(r-z)^{-2}+a(r)b'(r)-a'(r)b(r)\right].
\]
The last correction is zero for Bell, \(-r^2\) for modified Eulerian. For any complex ratio \(|w|\le1/10\), \(\operatorname{Re}(1-w)^{-2}\ge0.8/1.22^2>1/2\). Thus Bell has mass \(>J/2\); modified Eulerian has mass at least \([J(1+r)^2+(J-1)r^2]/2\ge(J-1)/4\). With the specified cutoff J this dominates each quadratic's \(c\), even with complex inner roots. Alternation and the two boundary signs add exactly two bulk roots; degree plus the fixed endpoint cluster counts exhaust all roots. The rational-series majorant requires the retained exponential factor \(\theta_k^{m_0}\), which A34 includes. The gap-scale and reflection arguments correctly yield the signed root counts. Mathematical ACCEPT of the stronger concurrent manuscript as well; its independent persistent review and priority are still required.

## 6. Source, novelty, and formal evidence

Durán, [Generalized Bell polynomials](https://arxiv.org/html/2409.11344v1), §4 following (4.18)-(4.19), explicitly excludes every positive-integer zero of P; Lemma 10 gives a repeated-integer special case with two nonreal zeros. The primary preprint HTML was inspected directly. The separate [rightmost-zero paper](https://arxiv.org/html/2404.03249v2), §4 Theorems 9 and 11, supplies adjacent-sample asymptotics and the exact positive count under its nonvanishing hypothesis. These are prior, not claimed novel. A34's arbitrary-gap/two-ended theorem and the present sharp degree and minimal realization consequences are companion contributions. Scoped searches located those primary papers and the journal metadata but no matching all-gap/degree-realization theorem; external priority is not exhausted. The final J. Approx. Theory journal text was not accessible beyond its publisher preview.

[BellGapsCritic.lean](../sims/BellGapsCritic.lean) compiles with Lean 4.36.0-rc2: nine named axiom reports, standard propext, Classical.choice and Quot.sound only. It checks the arbitrary-gap budget, exact reality criterion, evenness, per-gap minimal charge and parity, even charge slack, and the central bridge minimality and realization arithmetic. The analytic proofs, Pólya–Schur/Rouché arguments and polynomial construction are written mathematics, not full kernel formalization.

**Review disposition:** A16 and A88 now supply the two qualifying original ACCEPTs and scoped arXiv-v1 source/priority clearance. The original is internally verified; the singleton ACCEPT does not contribute to that review count. Independently review A34's stronger two-ended theorem and the sharp realization/degree-charge companion here. Keep the original record separate from Problem 1 and do not count any of these overlapping stronger companions as another original.
