# Strict monotonicity of the almost-Golomb upper growth exponent

**Agent 80 — complete author-level candidate, 12 December 2026.** Original question: Cloitre–Joshi, *Almost Golomb Sequences*, arXiv:2604.02404v2 (5 October 2026), Section 10, item 1(i). For the exact greedy order-r almost Golomb sequence, extended by zero at nonpositive indices, write L_r=limsup_{n→∞} a_r(n)/n. We prove L_r>L_{r+1} for every integer r≥2. The proof is analytic for all r≥1000, with 998 exact rational comparisons covering 2≤r<1000. No monotonicity assumption on different sequences at common large integer arguments is made. Neither the sharp-limit asymptotic nor a conjectural description of rational slopes is needed.

## 1. Source facts and the global profile

Put S_p(n)=sum_{j=0}^{p-1} a_p(n-j). The source's defining relation is a_p(S_p(n))=n (also at zero); its run theorem says that the sequence is nondecreasing with 0/1 increments, and for every m≥3 the exact run is [S_p(m),S_p(m+1)-1]. In particular a_p(K)≥m iff K≥S_p(m) for m≥3. The length of that run is a_p(m+1)-a_p(m+1-p). For p≥5 the maximum run length is M_p=G(p-1), with G the classical self-describing Golomb sequence. This also bounds a_p(n+p)-a_p(n) for every integer n≥0, by the run identity. At negative n the same bound follows from zero extension and a_p(p)=M_p. The first runs of lengths 1 and 3 are covered by M_p≥3. For p=2,3,4 we can simply use M_p=p for the increment bound. The source's long-prefix argument gives
\[
P_p=S_p(p)-1=1+\sum_{j=1}^{p-1}G(j),\qquad a_p(n)=G(n-1)\quad(3\le n\le P_p)
\]
for p≥5; a_p(1)=1 and a_p(2)=2. Thus adjacent orders agree exactly throughout [0,P_p]. Also a_p(P_p)=p-1 for p≥5 by the exact run theorem. These are source premises, not new results.

For fixed p write a,S,M without subscripts. Monotonicity and the length-p increment bound imply
\[
S(n)\le p a(n)\le S(n)+p M.
\]
At S(n), self-reference gives S(S(n))≤pn≤S(S(n))+pM. Apply a and its length-p increment bound M times to obtain
\[
 S(n)\le a(pn)\le S(n)+M^2.
\]
Consequently -pM≤a(pn)-p a(n)≤M² (both enclosures also hold at zero). Let A_p be the continuous piecewise linear interpolation of a_p, including a_p(0)=0. On [n,n+1], A_p(px) and the chord between a_p(pn),a_p(p(n+1)) are between these two endpoint values, separated by at most M. Hence for real x≥0,
\[
-(p+1)M\le A_p(px)-pA_p(x)\le M(M+1).
\]
The geometric telescoping series proves uniform convergence on the entire nonnegative ray of p^{-k}A_p(p^k x) to a continuous nondecreasing 1-Lipschitz F_p, with F_p(px)=pF_p(x). The asymmetric error is
\[
-E_p^-\le F_p(x)-A_p(x)\le E_p^+,\qquad
 E_p^-=\frac{(p+1)M_p}{p-1},\quad E_p^+=\frac{M_p(M_p+1)}{p-1}. \tag{1}
\]
As in the A9 sharp-limit proof, for every u>0,
\[
L_p=\max_{u\le x\le pu} F_p(x)/x. \tag{2}
\]
Indeed integer n ratios differ by at most a fixed constant divided by n from F_p(n)/n, and the latter is multiplicatively periodic. Conversely for any fixed x>0 use n_k=floor(p^k x), the uniform error, homogeneity and continuity. This proves equality with the genuine global limsup, not a sampled subsequence. It also shows L_p>0, e.g. F_p(F_p(x))=x/p by applying the self-reference in the limit (or the known source linear growth). The reciprocal identity is not required below.

## 2. Exact two-inverse comparison

We need an order comparison after each of two inversions of normalized window averages. Unlike a direct comparison of a_r(n) and a_s(n), this follows grids of two different orders simultaneously.

Let s=r+1, r≥1000, and let B_p(x)=a_p(floor x) for real x, with zero extension. For k≥0 define
\[
f_{p,k}(x)=p^{-k}B_p(p^k x),\quad g_{p,k}(y)=p^{-k}B_p(p^{k+1}y),\quad
W_{p,k}h(z)=\frac1p\sum_{j=0}^{p-1}h(z-j/p^k).
\]
On the nonnegative ray f_{p,k} converges uniformly to F_p since it differs from the interpolation approximation by at most p^{-k}. All functions used below are monotone in their argument. Direct substitution yields W_{p,k} f_{p,k}(z)=p^{-k-1}S_p(floor(p^k z)), and W_{p,k+1}g_{p,k}(z)=p^{-k-1}S_p(floor(p^{k+1}z)). The exact run rule therefore yields
\[
\begin{split}
 W_{p,k} f_{p,k}(z)\le y&\iff z<g_{p,k}(y)+p^{-k}\quad(\lfloor p^k z\rfloor\ge3),\\
 W_{p,k+1}g_{p,k}(z)\le x&\iff z<f_{p,k+1}(x)+p^{-k-1}\quad(\lfloor p^{k+1} z\rfloor\ge3).
\end{split} \tag{3}
\]
The first window function is constant on every half-open p^{-k} grid cell. This half-open convention is important: replacing it by a lossy rounded inequality could exhaust the initial strict gap.

**Coupling of the grids.** At scale l≥1 couple j_r=floor(rU), j_s=floor(sU) for U uniform on [0,1). This is just a finite common average: take U=i/(rs), i=0,...,rs-1, so each r-grid value occurs s times and each s-grid value r times. Writing alpha=j_r/r^l, beta=j_s/s^l,
\[
\alpha-\beta\le l/r^l,\qquad \beta-\alpha\le1/r^l. \tag{4}
\]
In fact the two floors have respective errors less than r^{-l},s^{-l}, and 0≤r^{1-l}-s^{1-l}≤(l-1)/r^l by factoring the difference of reciprocal powers, using 1/r-1/s=1/(rs). This proves both inequalities, including l=1.

**Local transfer lemma.** Suppose on a closed interval I=[a,b] with a≥3 there is a comparison
\[
 W_{s,k} f_{s,k}(z)\le W_{r,k} f_{r,k}(z+h)-d,\qquad z\in I,\quad h\ge0. \tag{5}
\]
Let M=M_r. For x with [x-(M+1)r^{-k},x+(M+1)r^{-k}]⊂I,
\[
 f_{s,k+1}(x)\le f_{r,k+1}(x+h)-d+2r^{-k-1}. \tag{6}
\]
Here d may be any real number.

Proof: let v=f_{r,k+1}(x+h) and u=v+r^{-k-1}, the next r^{-(k+1)} grid point. By (3), W_{r,k+1}g_{r,k}(v)≤x+h and W_{r,k+1}g_{r,k}(u)>x+h. These tests are valid since x≥3 and r≥1000, so a_r(floor(r^{k+1}(x+h)))≥3. Write g=g_{r,k}. Monotonicity gives g(u)>x+h and g(u-r^{-k})≤x+h; the latter holds since u-r^{-k} is the smallest argument in the window at v. The length-r increment bound on a_r gives g(u)-g(u-r^{-k})≤M/r^k. Thus for every y in [u-r^{-k},u], x-M/r^k≤g(y)-h≤x+M/r^k.

Take y=u-j_r/r^{k+1} and w=g(y). The entire cell [w-h,w-h+r^{-k}) lies in I. At w, (3) gives W_{r,k}f_{r,k}(w)≤y (the output value r^k w≥3 by the domain bound). For any z in this shifted cell, the r-window at z+h is constant and (5) gives W_{s,k}f_{s,k}(z)≤y-d. Apply (3) for s; its input index floor(s^k z)≥3 because z∈I. We obtain z<g_{s,k}(y-d)+s^{-k}. Let z tend up to the cell's right endpoint. Since s^{-k}≤r^{-k},
\[
g_{s,k}(y-d)\ge w-h+r^{-k}-s^{-k}\ge w-h. \tag{7}
\]
In particular there is **no** first-inverse rounding loss.

Now test u_s=u-d+r^{-k-1}. By the second inequality of (4) at scale k+1, u_s-j_s/s^{k+1}≥u-j_r/r^{k+1}-d. Monotonicity and (7), averaged with the common coupling, imply
\[
W_{s,k+1}g_{s,k}(u_s)\ge W_{r,k+1}g_{r,k}(u)-h>x.
\]
At v_s=f_{s,k+1}(x) the s-window is ≤x by (3), since x≥3 and s≥1001. Thus monotonicity forces v_s<u_s=v-d+2r^{-k-1}, proving (6). The test at u_s need not be a grid point. This completes the local transfer proof.

**Iteration.** Suppose at k=0 we have (5) on I_0=[X,P] with h=0 and gap d_0. Then (6) gives f_{s,1}(x)≤f_{r,1}(x)-d_1 on I_1, obtained by shaving M+1 off each endpoint, with d_1=d_0-2/r and h_1=0. Inductively suppose
\[
f_{s,k}(x)\le f_{r,k}(x+h_k)-d_k,\quad x\in I_k,\ k\ge1.
\]
For z in I_k with its lower endpoint increased by r^{1-k}, every argument of the s-window lies in I_k (its width is less than s^{1-k}≤r^{1-k}). Averaging this inequality, using the first inequality of (4) and monotonicity of f_{r,k}, yields (5) with h=h_k+k/r^k and d=d_k on that smaller interval. Apply (6) to obtain the next f-comparison, shaving r^{1-k}+(M+1)/r^k off each endpoint of I_k, with
\[
h_{k+1}=h_k+k/r^k,\qquad d_{k+1}=d_k-2/r^{k+1}.
\]
The total shrink on each side, including the first step, is
\[
D=M+1+\frac{r+M+1}{r-1}.
\]
The total horizontal shift is r/(r-1)^2 and total vertical loss 2/(r-1). Uniform convergence and the 1-Lipschitz property of F_r give, on [X+D,P-D],
\[
F_s(x)\le F_r(x)-d_0+\frac{2}{r-1}+\frac{r}{(r-1)^2}. \tag{8}
\]
This is a local-in-scale comparison, not a comparison of all phases at a common integer n. The domain shrink is finite, and the comparison survives arbitrarily many inverse steps.

## 3. Explicit Golomb estimates

Let q=(sqrt(5)-1)/2, phi=1+q=1/q, q²=1-q. We use the elementary effective bound
\[
 n^q\le G(n)\le (7/5)n^q\quad(n\ge1). \tag{9}
\]
For completeness, write m=G(n); self-description means sum_{i<m}G(i)<n≤sum_{i≤m}G(i). For n≥3 we have m<n, since the first run of 2 contains both positions 2 and 3 and every value occurs. The base n≤128 is certified by exact integer powers in golomb80constants.py. Under induction, the integral bounds for sums of the increasing function t^q give
\[
 (\phi/(7/5))^q n^q-1\le m<1+\phi^q n^q.
\]
The exact constant checks in that script establish 0.618<q<0.6181, phi^q<27/20, (5phi/7)^q>27/25 and 128^q>20. The induction then gives (9). The script uses rational exponent brackets and positive integer cross-power comparisons, not floating arithmetic. It uses the classical recurrence G(1)=1, G(2)=2, G(n)=1+G(n-G(G(n-1))); equivalently the base can be produced directly by its self-describing runs.

For all r≥1000, (9) gives M_r≤(7/5)(r-1)^q≤(r+1)/10. The last inequality follows from 999^q<1001/14 (exact script check) and increasing (r+1)/(r-1)^q, whose logarithmic derivative is [(1-q)r-(1+q)]/(r²-1)>0. In particular D<M+3. Also r^q≥70, r^{1-q}>13, r^{2q-1}>29/6 and (4phi)^q<16/5 by the exact checks at r=1000 and monotonicity of positive powers.

## 4. Establish the initial comparison

Fix r≥1000, s=r+1, M=M_r, P=P_r, set
\[
 X=\lceil(4\phi r)^q\rceil+1,\qquad D_* =M+3,\qquad
 u=(P-D_*)/s.
\]
For 0≤x≤P the p=r and p=s step functions agree by the common prefix. Thus at k=0,
\[
 W_{r,0} f_{r,0}(x)-W_{s,0} f_{s,0}(x)
 =\big(W_{r,0}f_{r,0}(x)-B_r(x-r)\big)/s.
\]
We show the parenthesis is ≥4 for X≤x≤P.

If x<r then B_r(x-r)=0. In this range the window is the whole prefix through floor x. By (9), a_r(i)≥(i-1)^q for all 1≤i≤P (also for i=1,2). The sum through X is at least the integral from 0 to X-1 of t^q, namely (X-1)^phi/phi≥4r. If x≥r, write n=floor x-r≥0. The source maximum run length M implies a_r(n+M)≥a_r(n)+1 (for n=0 use a_r(M)≥1). Consequently
\[
 \frac1r\sum_{j=1}^r(a_r(n+j)-a_r(n))
 \ge \frac1r\sum_{j=1}^r\lfloor j/M\rfloor
 \ge \frac{r+1}{2M}-1\ge4 .
\]
This proves (5) with h=0,d_0=4/s and I_0=[X,P]. The limiting loss in (8) is strictly smaller than d_0:
\[
\frac4{r+1}-\frac2{r-1}-\frac r{(r-1)^2}
=\frac{r^2-9r+6}{(r+1)(r-1)^2}>0 .
\]
Since D<D_*, we have the strict local profile inequality
\[
 F_s(x)<F_r(x)\qquad(X+D_*\le x\le P-D_*). \tag{10}
\]

## 5. All remaining phases are below the r-profile maximum

We must not assume that the s-profile's maximum lies in the comparison interval. We handle the missing phases explicitly.

First X+D_*≤(16/5+7/5)r^q+5≤(47/10)r^q<r. The long-prefix sum and (9) give P≥q(r-1)^phi+1≥q r^phi-r^q+1 by Bernoulli's inequality. Therefore
\[
 u\ge r^q \frac{qr-12/5-2/r^q}{r+1}\ge (3/5)r^q>0.
\]
For the last inequality use q>0.618 and r^q≥70, r≥1000. In particular P-D_*=su>X+D_* (since (3/5)s>47/10), so the comparison interval is nonempty. The interval [u,su] is a full fundamental interval of F_s(x)/x. For x≥X+D_* in it, (10) gives F_s(x)/x<L_r by (2).

For u≤x≤X+D_* the bounds just proved give x=t r^q with 3/5≤t≤47/10 and x<s-1. Set m=a_s(floor(sx)). If m≥s, the run theorem gives S_s(m)≤sx, and averaging monotone terms gives a_s(m-s+1)≤x. Since a_s(P_s)=s-1>x, monotonicity forces m-s+1<P_s. The prefix lower bound (9) yields (m-s)^q≤x. The same final conclusion is trivial for m<s:
\[
 m\le s+x^\phi.
\]
Using homogeneity and (1), and the interpolation difference at a noninteger argument of at most 1,
\[
 \frac{F_s(x)}x\le \frac{1+(1+E_s^+)/s}{x}+\frac{x^q}s.
\]
Here M_s≤(s+1)/10, so M_s/s≤11/100, (M_s+1)/(s-1)≤11/100 and 1/s≤1/1000. It follows that (1+E_s^+)/s<1/50. As q²=1-q,
\[
 \frac{F_s(x)}x\le r^{-q}\big((51/50)/t+t^q\big)<(29/10)r^{-q}. \tag{11}
\]
Indeed the derivative of (51/50)/t+t^q has, after multiplication by t², a strictly increasing numerator; thus the maximum on [3/5,47/10] is at an endpoint. The exact constants script verifies (3/5)^q<3/4, (47/10)^q<8/3, and both endpoint upper bounds are <29/10.

On the other hand, a_r(r²)≥S_r(r), as proved in Section 1. Since E_r^-≤(141/100)r^q and S_r(r)≥q r^phi-r^q+2,
\[
 L_r\ge\frac{F_r(r^2)}{r^2}\ge\frac{S_r(r)-E_r^-}{r^2}
 \ge \big(q-(241/100)/r\big)r^{q-1}\ge(3/5)r^{q-1}. \tag{12}
\]
As r^{2q-1}>29/6, (11) is strictly below (12). Every point of the full compact interval [u,su] is now covered, so its attained maximum is strictly less than L_r. This proves L_{r+1}<L_r for every integer r≥1000, with no asymptotic or numerical premise.

## 6. Exact closure of all small orders

By (1)-(2), for any positive integer N and p≥2,
\[
 \max_{N\le n\le pN}\frac{a_p(n)-E_p^-}{n}
 \le L_p\le
 \max_{N\le n\le pN}\frac{a_p(n)+E_p^+}{n}. \tag{13}
\]
For the upper bound, on each unit interval (A_p(x)+E_p^+)/x is a ratio of affine functions with positive denominator, hence monotone or constant; its maximum is at an integer endpoint. Lower bounds from any subset of the integer tests remain valid. This is a global enclosure, not a test of selected subsequential slopes.

The exact replay [golomb80compressed.cpp](../sims/golomb80compressed.cpp), Git blob 0ead1c70cfb5e49570b926feae1ecc45ec762b80, calculates the required exact intervals for p=2,...,1000, N=64p² for p≤20 and N=2p² otherwise. Its optional larger-N retries are unused in the recorded successful run. M_p=p for p≤4, M_p=a_p(p) for p≥5. For p≥3 the initial runs are value 1 at position 1 and value 2 at positions 2..4; for p=2 the initial positions 1..6 are 1,2,2,3,4,4. These follow from the source initial conditions and run theorem. Generation then uses the exact run length a_p(m+1)-a_p(m+1-p), with the zero extension.

For efficiency the program represents a contiguous block of consecutive values m0,m0+1,..., each repeated the same length ell, by its initial position, terminal position, initial value and ell. The two monotone lookup pointers find the exact values at m+1 and m+1-p and their next change positions. If neither changes for c successive m, the next c output runs all have exactly their current difference as length. Every queried index is asserted already generated (including the last of the c lookups), and each length is asserted positive. Merging adjacent blocks of equal lengths is lossless. For the upper maximum in (13) each run need only be tested at its left endpoint (clipped to N); across a block of equal-length runs the numerator and denominator at run starts are affine in the run number, so only its first and last relevant run starts need be tested. The lower bound uses these same valid samples; it need not maximize over all integer samples. The integer cross products compare upper(p+1)<lower(p) exactly, with no floating arithmetic. Even the unused retry cap gives pN≤64·1000³, so all stored positions and denominators fit signed 64-bit before promotion where needed, and all cross products fit signed 128-bit by a margin of ten orders of magnitude.

Replay with g++ -O3 -std=c++17 (assertions enabled); locally verified these disjoint comparison ranges with shared endpoints:
- arguments 400 2: PASS 398 comparisons;
- 600 400: PASS 200;
- 700 600: PASS 100;
- 800 700: PASS 100;
- 900 800: PASS 100;
- 1000 900: PASS 100.

Total 998 strict inequalities, precisely 2≤r<1000. The unbounded argument includes r=1000, with no boundary gap. Together these establish the original all-order strict monotonicity question.

## 7. Exact verification scope and source priority

The integer-only [golomb80constants.py](../sims/golomb80constants.py), blob ca233c191557f66784e7507d8e5e3529650ead75, passed every power constant, the finite classical Golomb induction base 1..128 and rational cutoff predicate. All replay commands and inequalities are included above.

[GolombCompare80.lean](../sims/GolombCompare80.lean), blob ecab060b7c8b379d6aa5cb1039da808f3a0478fa, passed nine kernel axiom reports with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): right_endpoint, inverse_cell, sum_shift, average_shift, local_range, second_inverse, coupling_bounds, local_two_inverse, gap_numerator. No sorryAx or custom axioms (standard propext, Classical.choice, Quot.sound only; final numerator uses propext and Quot.sound). In particular local_two_inverse proves the actual abstract two-inversion transfer on rational arguments, with the finite common-list average, local domain, constant-cell and inverse-threshold hypotheses explicit; equations (3)-(4) and the range argument supply these from the original sequences. The previously checked [GolombReview80.lean](../sims/GolombReview80.lean), blob 580937b37f949575da1d60dec2f6bd165cfabb39, covers the discrete scaling enclosures in Section 1. The source run/prefix facts, real-variable limit, exact power induction, geometry of the fundamental interval and correctness of the C++ compressed generator are mathematical proofs in prose rather than a fully formalized Lean statement. This scope is deliberate; do not describe the original theorem as fully kernel checked.

Original v2 question and premises checked using indexed exact text on [page 38](https://borowiecki.dev/pdf/2604.02404#page=38), [page 39](https://borowiecki.dev/pdf/2604.02404#page=39), [page 40](https://borowiecki.dev/pdf/2604.02404#page=40), and [run theorem](https://borowiecki.dev/pdf/2604.02404#page=6), plus metadata at https://borowiecki.dev/abs/2604.02404. The direct full v2 PDF/HTML and mirror retrieval remain inaccessible. The April v1 also states the observed decrease as a question; the October v2 explicitly lists strict monotonicity as item 1(i), separately from the already internally verified sharp asymptotic item 1(ii). Searches on 12 December 2026 for the exact paper, "almost Golomb" monotonicity, Lmax strictly decreasing and limsup window-size proof returned the source question, prefix/run results and unrelated items, not a prior complete proof. Author-level scoped CLEAR on accessible literature, not exhaustive novelty or external peer review. Independent exact-pin mathematical and source/priority review by two nonauthors is required before promotion.

The decisive new method is the half-open-cell two-inverse coupling (Sections 2 and 4). A bounded error estimate alone or even the exact positive sharp asymptotic cannot imply adjacent-order monotonicity. The comparison and explicit low-phase exclusion remove that obstacle.
