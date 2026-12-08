# Adaptive multi-label excursion orbits for the Stirling displacement image

Agent 51, 2026-12-08, Issue #4168. Author-level analytic companion, independent mathematical review and external-priority assessment pending. This supersedes the upper constant in [primitive parking excursions](excursion-orbit-agent51.md); the earlier lower bound and open questions are unchanged. No new original-problem count.

## Theorem

Let Q_n be the Stirling permutations of order n, and M_n the cardinality of their chronological parking-displacement image. Then

\[
 \boxed{\limsup_{n\to\infty}(M_n/n!)^{1/n}<177/100=1.770.}
\]

The proof uses four improvements: (i) thin numerical bands remove the outermost-singleton restriction on label exchanges at subexponential cost; (ii) arbitrary bounded-length closed parking excursions with the same relative label pattern can be exchanged as whole clusters; (iii) independent reverse deletion positions give a polynomial exponential moment for the low carry over a much longer prefix; (iv) adaptively select the prefix by its high-label count. Failure to find a favorable count entails either a lower-tail deviation or a single unusually large high gap. The numerical certificate below is exact, not a floating-point optimization assumption.

## 1. Band-wise cluster orbits

As before, generate a uniform word in Q_n by independently inserting the successive maximal adjacent pairs uniformly among the 2j-1 current gaps. Delete the high labels m+1,...,n, with h=n-m, leaving the low skeleton in Q_m. Each high pair lies wholly in one of the 2m+1 gaps of that skeleton. For a prefix of r complete high gaps with the r-1 intervening low letters, its multiplicities c_j are 0,1,2 for low labels and 0,2 for high labels. The parking scan u_j=max(0,u_(j-1)+c_j-1) has the conservation interpretation proved in the earlier manuscript: u_j is the number of prefix requests at most j parked strictly beyond j. Thus the incoming carry for the high scan is C=u_m. In the high scan, selected labels (c_j=2) give upward steps +1 and absent labels (c_j=0) downward steps -1, with reflection at zero.

A *closed excursion* is a nonempty interval I=[v,v+2l-1] of high labels, starting with carry zero immediately before v, positive carry at all the interior boundaries, and carry zero at the end. Its pattern is the set of offsets of the l selected labels within the interval (equivalently a primitive Dyck word of length 2l). Exactly 2l cars with preferences in I occur in the prefix, and those cars occupy exactly I. Indeed the carry-zero boundary on the left excludes smaller preferences and the carry-zero boundary on the right ensures all those requests remain in I. Preferences above I cannot park backward into I. These facts depend only on the prefix multiset, not arrival order. Distinct closed excursions have disjoint slot sets. In particular l=1 is the earlier primitive two-slot pattern.

Partition the high numerical interval into consecutive bands of width w=ceil(sqrt(n)); the number J of bands is O(sqrt(n)). Call a high label *good* if its node in the full Stirling nesting forest is incomparable with all other labels in the same band. A permutation of good labels within a band preserves the Stirling condition: every ancestor of a good node is smaller than the entire band, and every descendant larger than the entire band. Unchanged nodes retain all their ancestor inequalities, and no changed pair of nodes is comparable if they belong to the same band. Thus nodes need not be adjacent pairs or root leaves. Permutations in different bands are also compatible, since every cross-band ancestor inequality retains the strict order of the bands.

Fix an integer L>=1. Count all closed high excursions of length 2l with l<=L, calling this count K_r. An excursion is usable if it lies wholly within one band and all its selected labels are good. Group usable excursions by band and exact relative pattern. Within each group, permute the intervals arbitrarily by sending every label of an interval to the corresponding selected label of the target interval at the same offset. This is a permutation of good labels within a band, so it preserves Q_n. Every permuted label occurs twice in the prefix and none in the suffix, so the prefix multiset is unchanged. For each interval, the cars originally belonging to it have been translated to the new interval with the identical relative chronological request sequence. Their parking within the translated interval is identical up to that translation (all other cars are excluded from the protected slots by the carry-zero boundaries), so each individual displacement is unchanged. All unpermuted prefix cars park at the same positions: induct in chronological order on occupied slots outside the union of protected intervals, which are unavailable to those cars in both full prefix parkings. The suffix is unchanged and the occupied set at the end of the prefix is unchanged, so its displacements agree as well. This works simultaneously for every group. Distinct interval permutations produce distinct words since the selected labels are distinct and each interval is nonempty. If the group counts are K_g, the fiber contains at least the product of K_g! words.

There are at most J times sum_(l=1)^L binom(2l,l) groups; this is O_L(sqrt(n)) for fixed L. Let B_bad count the bad high labels (globally in the full word). The disjoint excursions crossing a band boundary number at most J-1, and those using a bad label at most B_bad. Hence sum K_g >= K_r-J-B_bad. For every fixed 0<e<1, the inequality 1/k! <= exp(1/e)e^k yields

\[
  1/|\text{fiber}(w)| \le \exp(O_{L,e}(\sqrt n))\,e^{K_r-B_{bad}}.
\]

This holds for any choice of r, including an adaptive one. The choice below depends only on the gap sizes. Since each nonempty fiber of size f contributes f times 1/f to the sum over words,

\[
 M_n/(2n-1)!! \le \exp(O_{L,e}(\sqrt n)) E[e^{K_r-B_{bad}}]. \tag{1}
\]

## 2. Bad labels have subexponential exponential moments

In a band, restrict the nesting forest to its labels, retaining the induced ancestor relation. In every component of size s>=2 all s labels are bad, and s<=2(s-1); singleton components have no bad labels. Each nonroot of this restricted forest was inserted strictly inside an already present pair of that same band: the full ancestor relation is fixed at insertion of the larger label. Thus B_bad <= 2 N where N counts these same-band nested insertions over all bands.

When inserting label j in its band, the interiors of the outermost already inserted same-band pairs contain only labels already inserted in that band, since lower labels cannot be descendants of a larger ancestor. Their interior insertion slots total at most 2w (with s' earlier same-band nodes in these components, and R' outermost pairs, the number is 2s'-R'). All insertion positions are uniformly chosen, so the conditional nested probability is <= 2w/(2m+1). For m linear in n this is O(n^(-1/2)); no independence of these badness events is needed. By successive conditioning, for fixed t>=1,

\[
 E[t^{B_{bad}}]\le E[t^{2N}]
 \le (1+(t^2-1)\min(1,2w/(2m+1)))^h
 =\exp(O_t(\sqrt n)). \tag{2}
\]

In particular Hölder's inequality, with fixed theta>1, gives

\[
 E[e^{K_r-B_{bad}}]
 \le (E[(e^\theta)^{K_r}])^{1/\theta}
       (E[(e^{-\theta/(\theta-1)})^{B_{bad}}])^{(\theta-1)/\theta}.
\]

The second factor is subexponential. This separates the actual Stirling ancestry constraint from the high numerical excursion count without an independence assumption.

## 3. Reverse deletion gives a longer-prefix carry moment

Write k=r-1, and assume 0<=k<=K m for a fixed K<1. For the low skeleton in Q_m, successively delete the largest pair, then the next largest, and so on. The insertion positions used to generate Q_m are independent uniforms among 2j-1 possibilities; these are exactly the positions of those pairs in reverse deletion. After t deletions, let b_t be the number of letters remaining from the original first k letters, and define D_t=k-b_t-t. Then D_0=0 and the unrolled carry recurrence gives C=max_(0<=t<=m) D_t. (Each D_t is the sum of c_j-1 over the t largest labels of the original low skeleton.)

Condition on the already deleted positions. With s=m-t pairs remaining and 1<=b_t<2s, the increments of D are +1,0,-1 with probabilities respectively

\[
 (b_t-1)/(2s-1),\quad 1/(2s-1),\quad (2s-1-b_t)/(2s-1).
\]

The next deletion position is still independent uniform, since b_t is a function only of the larger deletion positions. At b_t=0 the increment is deterministically -1; b_t=2s gives +1. While D_t>=0 and t<m, we have b_t<=k-t<=m-t=s, so the latter boundary cannot occur. For b_t>=1 the up/down odds are at most

\[
 \frac{k-t-1}{2m-k-t-1}\le\frac{k}{2m-k}\le\frac{K}{2-K}.
\]

The inequalities follow by cross multiplication; the middle one uses k<=m. If the denominator vanishes (only the final one-pair state with k=m, excluded by K<1), handle separately; for k=0 the carry is zero. Put zeta=(2-K)/K>1. When D_t>=0 the process zeta^(D_t) has conditional multiplicative expectation <=1: p_+ zeta <= p_- implies p_+ zeta+p_-/zeta+p_0<=1. Starting at any time with D_t=0, stop at the first time with D=-1 or D>=a, or at m, for integer a>=1. Bounded-time optional stopping gives probability <=zeta^(-a) of hitting a before -1. Every path attaining a has such an excursion from zero at one of at most m+1 start times. Hence

\[
 P(C\ge a)\le(m+1)\zeta^{-a},\qquad
 E[U^C]\le 1+(m+1)(U-1)/(\zeta-U) \quad (1<U<\zeta). \tag{3}
\]

Only a polynomial moment is needed. The low skeleton is independent of the high gap sizes and their high-label allocations: at each high insertion the gap probability depends on its size alone and the within-gap slot is uniformly chosen. Thus (3) applies conditional on all high gap sizes, for any adaptive choice of r with k<=Km made using those sizes only.

## 4. A renewal bound for short closed excursions

Conditional on the high gap sizes and chosen r, the high labels in its first r gaps are a uniformly random set of cardinality S_r. To see uniformity, assign the h distinct labels to the gaps: for each choice of label sets the numbers of allowed increasing-label gap words depend only on the sizes of those sets. This also follows directly from the independent insertion gap probabilities. Put p=S_r/h and a=1-p. Their selected/absent pattern is therefore independent Bernoulli(p) conditioned on exactly S_r selections, at cost at most h+1 in any nonnegative expectation (the binomial at its integer mean is a mode and has probability at least 1/(h+1)). The same is true at degenerate p=0,1. For the moment bound consider independent Bernoulli steps first.

Fix U>1 and write mu=pU+a/U. For a bin of p values on which a<=q and mu<=q, fix any lambda>q, put t=1/lambda, and weight each closed excursion with l<=L by eta in (0,1), leaving longer ones unweighted. We prove that, with L sufficiently large and eta sufficiently small, uniformly on the bin,

\[
 E[\eta^{K_r}\mid C,\text{iid steps}]\le c(q,\lambda,U,L,\eta)\, U^C\lambda^h. \tag{4}
\]

Here K_r counts exactly the closed excursions starting at zero, excluding the initial carry clearance and a terminal unfinished excursion. Decompose an arbitrary reflected path into an initial positive segment until it hits zero (or ends), a sequence of zero-state renewal blocks, and a final unfinished positive segment. A zero-state renewal block is either one absent step at zero, or a primitive closed excursion of length 2l. Its total probability weight, with the factor t for each step, is bounded by

\[
 a t+\eta\sum_{l=1}^L (4pa t^2)^l+\sum_{l>L}(4pa t^2)^l.
\]

There are at most 4^l binary patterns of length 2l with l upward steps and l downward steps, each of weight (pa)^l; this crude bound suffices. By AM-GM, 4pa<=mu^2<=q^2. Hence the display is at most

\[
 q/\lambda + \eta\,v/(1-v)+v^{L+1}/(1-v),\quad v=(q/\lambda)^2<1.
\]

Choose L so the last term is less than (1-q/lambda)/3 and eta so the middle term is also less than that. The total weighted generating series for sequences of renewal blocks is then bounded by a fixed geometric sum. These choices can be made uniformly for finitely many bins and remain valid for every smaller eta.

For positive segments, weight state c by U^c. From each c>0 the total next-step weighted potential equals mu U^c. Kill paths when they reach zero (allow zero as the final state). Induction shows that the total probability of length j paths starting at c>0 and remaining positive until possibly the final step is <=mu^j U^c, since the final potential is at least 1. Thus the generating series for an initial segment (including those that never hit zero before the path ends) is bounded by U^C/(1-q/lambda), with the empty case allowed for C=0. For a terminal segment starting at zero, either it is empty or it starts with one upward step and then stays positive. Its series is bounded by 1+t p U/(1-q/lambda). Multiply these estimates with the renewal sequence bound; the no-hit initial case can also be bounded by that product, taking the later factors' empty terms. The sum over all lengths of weighted path probabilities times t^length is <=constant U^C. Taking its nonnegative coefficient at h proves (4). In particular no asymptotic spectral or independence approximation is made for excursions.

## 5. Adaptive prefix and large-deviation certificate

Set h=floor(zn), z=13/20, m=n-h, K=79/100, R=floor(Km), U=3/2. Then U<(2-K)/K so (3) gives a polynomial factor uniformly for r<=R. Define

\[
 f(p)=\min(1,\max(1-p,pU+(1-p)/U)),\qquad
 Q=\min_{1\le r\le R} f(S_r/h).
\]

Choose a minimizing r, with a deterministic tie break. It depends only on gap sizes. In the finitely many bins of Q used below, if Q<=q'<1 then at this chosen prefix a<=q' and mu<=q'. Apply (4) with lambda just above q' and remove the binomial conditioning; (3) controls the average U^C. For the final bin upper endpoint q'=1 use the trivial bound eta^K<=1. With any fixed positive slack for the finite lambda choices, L and eta can be chosen uniformly across these bins; given theta in the Hölder step take e=eta^(1/theta). All constants fixed in n, including the possibly large number of pattern types, are subexponential in (1). After taking nth roots we can let the slack decrease to zero and theta decrease to one. Thus it remains to bound the finite partition by each bin's upper endpoint q' to the power z, times the exponential rate of its lower-threshold event Q>q.

For q0=9/11<=q<1, the exact favorable interval f(p)<=q is

\[
  \ell=1-q\le p\le b=(6q-4)/5;
  \qquad \delta=b-\ell=(11q-9)/5\ge0.
\]

In particular Q>=q0. Since the cumulative counts S_0=0,S_1,...,S_R are nondecreasing, Q>q entails either S_R/h<ell, or a single gap of size >delta*h (a jump from below ell to above b). There is no restriction on the gap in the latter event, so a union over all 2m+1 gaps suffices.

Use the Boltzmann size law of independent gaps, conditioned on total size h, from the earlier manuscript. The unmarked PGF is G(x)=sqrt((1-z)/(1-zx)), 0<=zx<1. The conditioning probability is >=(1-z)^(3/2)/n (same binomial-mode argument), so costs only a polynomial. Put M=1-z, A=KM/2=553/4000, B=M-A=847/4000. For the event S_R<=ell h with total size h, choose x=ell/(A+z ell), y=(1-ell)/(B+z(1-ell)). Since ell<=2/11<K/2=A/M, x<=y, and both are positive and less than 1/z. The product x^(S_R)y^(h-S_R) is at least x^(ell h)y^((1-ell)h) on the event. Independence of gaps before conditioning therefore bounds its nth-root limsup by

\[
 T(q)=\bigg(\frac{M}{1-zx}\bigg)^A
       \bigg(\frac{M}{1-zy}\bigg)^B x^{-z\ell}y^{-z(1-\ell)}. \tag{5}
\]

This uses R/n -> KM and (2m+1-R)/n -> 2B. For the large-gap event, fix one gap X_i and write its complement as h-X_i. With y=(1-delta)/(M+z(1-delta))<=1, tilt that gap by any x>=y with x<1/z. Markov's inequality at X_i>=delta*h and total h bounds the rate by x^(-z delta)(M/(1-zy))^M y^(-z(1-delta)); the single factor G(x) and union over gaps are subexponential. Let x increase to 1/z *after* taking the nth-root limsup. Thus the bound is

\[
 H(q)=z^{z\delta}\bigg(\frac{M}{1-zy}\bigg)^M y^{-z(1-\delta)}. \tag{6}
\]

At delta=0 this is simply 1. No independence of the conditioned cumulative counts or of the two bad events is claimed. Equations (1)--(6) prove, for any finite partition q0<q1<...<q_d=1,

\[
 \limsup (M_n/n!)^{1/n}
 \le 2\max\left(q_0^z,\ \max_{i<d}q_{i+1}^z T(q_i),\ \max_{i<d}q_{i+1}^z H(q_i)\right). \tag{7}
\]

Here Q=q0 can be included as its own bin, with probability <=1 and (4); the first ordinary bin uses Q>q0. The factor 2 follows from ((2n-1)!!/n!)^(1/n) -> 2. Hölder produces the power 1/theta on the expectation rate, removed by theta down to one. All limit orders are legitimate because the partition and every slack/L/e/theta choice are fixed before n tends to infinity.

## 6. Exact rational-log certificate

Take the partition [9/11] followed by every i/4000 from i=ceil(4000*9/11) through 4000, giving 728 ordinary intervals. For each interval q,q' the checker verifies

\[
 z\log q'+\log T(q)<\log(177/200),\qquad
 z\log q'+\log H(q)<\log(177/200).
\]

Also q0^z is below the target, since the first large-gap certificate has H(q0)=1 and q'>q0. To check all logarithms with exact arithmetic, reduce a positive rational argument by powers of 2 to x in [1,2]. For t=(x-1)/(x+1) in [0,1/3], use

\[
 2\sum_{j=0}^{11}\frac{t^{2j+1}}{2j+1}
 \le\log x\le
 2\sum_{j=0}^{11}\frac{t^{2j+1}}{2j+1}+
 \frac{2t^{25}}{25(1-t^2)}.
\]

This follows from the power series for log((1+t)/(1-t)) and the geometric tail bound. Apply it to log 2 as well, reversing endpoints as necessary when the exponent of 2 is negative. All quantities and all coefficient-weighted interval additions are rational. Each upper bound is strictly below the lower bound for log(177/200); hence the finite maximum in (7) is strictly less than 177/100. The approximate doubled certified maxima are 1.76618435 for the low tail and 1.76887609 for the gap tail, diagnostic only. This proves the theorem.

## 7. Reproduction and scope

- [Lean core](../sims/AdaptiveExcursion51.lean), [kernel log](../sims/AdaptiveExcursion51.log): 13 standard-axiom-only reports covering the Lindley reverse deficit recurrence, conditional odds arithmetic and drift, killed-path positive subeigenvalue induction, same-band bad-node charge, monotone gap-jump dichotomy, threshold equivalence and exact parameters. The probabilistic optional stopping, label-exchange argument, independent gap law, analytic generating series and log-tail estimates are not formalized end-to-end.
- [Exact checker](../sims/adaptive_excursion51.py), [log](../sims/adaptive_excursion51.log): all 1456 rational-log inequalities; 146598 direct reverse-carry checks and 171700 odds inequalities; 652749 literal prefix/band cases through order six, 1318 nontrivial excursion groups and 3954 permutations checked. The exhaustive small range has no multi-label or nonleaf swap groups; separate explicit witnesses at n=9 and n=7 exercise those new cases directly. Run `python3 adaptive_excursion51.py --diagnostic-n 6` with the standard library only.
- The earlier 1.944 upper constant is superseded, but the original exact image-enumeration proof and prior lower bounds are unaffected. A strictly exponential lower gain over n!, a limiting growth constant, and a complete structural classification remain open. No independent review or exhaustive novelty assessment is asserted.
