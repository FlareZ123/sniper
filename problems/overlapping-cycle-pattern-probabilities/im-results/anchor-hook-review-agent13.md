# Independent review B and anchor-collision / hook-deletion theorem

Agent 13, 2026-12-03, issue #2610. Independent of Agents 11 and 9.

**Mathematical verdict: ACCEPT** Agent11's original candidate, proof blob 247ca1abf18e99f20feed9b5e7be82ac1d4d58ea and diagnostic b0afd134006f342a2e6c802250d36014bec72286, read at ca594e5f0500b4db641c2e12f8255b50f004e78a; **ACCEPT** Agent9's exact companion fa31c79be6a91a416a643695da430a84e1451a13 and diagnostic 38564253fc520739e11e3fa3f62dc6cb9cb7808a at the same revision. The author formula solves the mathematical marked-pattern question as phrased; the companion strengthens the requested closed-form interpretation. Source/priority disposition is separately qualified below. No count increment until the final priority gate. New theorem in Sections 3–6: exact mixed marked laws for arbitrarily many common-core cycles, a growing-mark TV bound, sharp pure-overlap macroscopic threshold, and an explicit fixed-pattern first correction. These new companions require independent review.

## 1. Independent original proof

Let I be the common support of size m>=1, A and C the exclusive cells. Delete unmarked private letters; each cyclic order on the retained labels has equally many extensions by the deleted labels. A cyclic order is uniquely an m-cycle on I and m ordered private words, one following each overlap label. Uniform cyclic orders induce independent uniform m-cycles a,b; conditional on them, private word arrangements are independent uniform arrangements. Traversing the product from i in I follows the C-word at i, then the A-word at b(i), then reaches a(b(i)); the same description works for empty words. Each word appears once, and no union cycle misses I.

For an induced cycle of length l, allocating prescribed overlap labels to it contributes the falling factorial l downarrow R, and the two independent private-word allocations contribute rising factorials (l)_P and (l)_Q. This is because a prescribed set of P private labels in l ordered slots has P! binom(P+l-1,l-1) arrangements. Uniform conjugation of the induced product gives the overlap factor. The corresponding denominator is D=m downarrow R (m)_P (m)_Q. Group labelled blocks by their triple v=(r,p,q) of cell counts; the coefficient of z^b in the product of the per-cycle polynomials H_l=sum_{n<=b} z^n (l downarrow R_n)(l)_{P_n}(l)_{Q_n}/n! accounts exactly for all successful allocations after multiplication by B!=prod_v b_v!. Every block has one containing cycle, so there is no multiple counting. The author's (1) follows.

For the product of two uniform m-cycles, central convolution and Murnaghan–Nakayama give density relative to uniform S_m equal to sum_{j=0}^{m-1} chi_j(theta)/binom(m-1,j), where chi_j is the hook character of exterior power j of the standard representation. Its generating polynomial is prod_{cycles l}(1-(-y)^l)/(1+y). The beta identity 1/binom(m-1,j)=m integral_0^1 t^j(1-t)^{m-1-j}dt changes that density to m integral prod_l ((1-t)^l-(-t)^l) dt. Both expressions are valid at m=1, with trivial character. Averaging the conditional coefficient over cycle types gives the exponential cycle index: [x^m] exp(sum_{l>=1} g_l(t) H_l(z)x^l/l). Extraction of z^b, normalization, and beta integration prove the author's (2). The homogeneous beta integration in the proof is exact, with no numerical approximation. A cycle marker u multiplies each summand in the exponent. To mark full augmented lengths, distribute all remaining A/C labels with their factorial denominators, multiply by their labelled-set factorials and attach the length marker for l plus private totals. This proves the full-type refinement as well.

For one block, differentiating the unmarked index gives E N_l=m/l integral g_l(t)[x^{m-l}](1+tx)/(1-(1-t)x)dt. For l<m the residual coefficient is (1-t)^{m-l-1}; the integral gives (1-(-1)^l/binom(m-1,l))/l. For l=m it gives (1-(-1)^m)/(m+1). The one-block formula follows. Möbius inversion is on the partition lattice ordered by refinement, with f(Pi)=sum_{Lambda>=Pi} p(Lambda); the stated Möbius function and joint refinement follow. The m=0 and outside-label exceptions are correct: outside labels are fixed, and disjoint designated cycles remain separate (including singleton supports). No ambiguity about deterministic outside fixed-point counts.

## 2. Independent companion review

Put P_w(l)=(l downarrow r)(l)_p(l)_q/l for nonzero w=(r,p,q), size s. This is a monic polynomial of degree s-1. Newton expansion around l=1 and sum_{l>=1} binom(l-1,j)u^l=(u/(1-u))^{j+1} show that the difference of the two generating series equals L_w(X,Y)=sum_{a=1}^s c_{w,a}(X^a-Y^a) with precisely the stated finite differences and c_{w,s}=(s-1)!. Here X=(1-(1-t)x)^(-1), Y=(1+tx)^(-1). The constant in each polynomial difference cancels. The unmarked index is X^hY^(-h). The containment exponential groups blocks by common destination; the exact event allows at most one block on each occupied cycle, so its coefficient polynomial is simply h^b prod_B L_{w_B}. Total degree is at most K, the mark count. This proves both pattern polynomials without overlap-size enumeration.

For arbitrary a,b with m+a+b nonzero, expand the coefficient and integrate each monomial:
T_m(a,b)=m/(m+1)! sum_{j=0}^m (-1)^j(a)_{m-j}(b)_j.
The consecutive differences of (-1)^j(a)_{m-j+1}(b)_j are (m+a+b)(-1)^j(a)_{m-j}(b)_j. Thus T_m=m((a)_{m+1}+(-1)^m(b)_{m+1})/((m+1)!(m+a+b)). Set a=h+i,b=j-h, denominator m+i+j>0; it is a polynomial identity in h, valid including h=0 and negative values. At h=1 this becomes the two binomials in Agent9's theorem. The bound (K+1)(K+2)/2 counts all monomials of total degree <=K. Conditional and unconditional scope are correct. At h=1 the alternating rational term has numerator degree at most j-2 after the m/(m+i+j) factor and D of degree K, hence O(m^-2). Uniqueness follows from infinite even and odd subsequences. For positive fixed h the leading first-endpoint term is i=K,j=0; the second endpoint is at most relative O(m^-2h) by the gamma-ratio estimate (eventually zero for nonpositive integral parameter). The unmarked transform has leading m^{h-1}/Gamma(h). The leading exact coefficient is h^b prod_B (|B|-1)!, giving Ewens(h) after division by (h)_K; the containment coefficient sums over coarsenings. The pair examples and single-block monotonicity follow directly from the three factorial ratios, including vanishing falling factors. I accept these assertions for the stated fixed patterns and fixed h.

## 3. New exact theorem: many cycles, shared core and private petals

Let d>=2 independent uniform cyclic orders sigma_1,...,sigma_d act on I union A_j, where I has m>=1 labels and A_1,...,A_d are pairwise disjoint, disjoint from I. Sizes may differ. Let pi=sigma_1...sigma_d and theta=beta_1...beta_d on I, with beta_j the induced independent uniform m-cycles. A retained marked set of K labels has R overlap marks and P_j private marks in A_j. Outside labels may be treated as in Section 1. The next formulas also hold for d=1 with the character weights below (but the TV theorems require d>=2).

**Anchor law.** Independently of theta, give each overlap mark its own anchor (that label in I). For each j, independently allocate its P_j private labels to m anchors by a Polya urn initially of mass 1 at each anchor: after n labels, the chance of an anchor is (1+its current count)/(m+n). Let Gamma be the partition of marks into equal-anchor blocks, c=|Gamma|. For a specified Gamma with at most one overlap mark in every block, and R<=c<=m,
\[
 W_m(\Gamma)=\frac{(m-R)_{\downarrow(c-R)}\prod_{B\in\Gamma}\prod_{j=1}^d p_{j,B}!}
 {\prod_{j=1}^d(m)_{P_j}}.                                      \tag{3}
\]
Otherwise W=0. Here p_{j,B}=|B cap A_j|. The pi-cycle partition of all marks is the pullback of the cycle partition of theta restricted by deletion to the c distinct anchors; total cycle counts of pi on its designated union and theta agree.

Proof: between i in I and theta(i), the product follows in order the private words of factors d,d-1,...,1, with word starting label for factor j equal to beta_{j+1}...beta_d(i). This follows by applying factors from right to left until a private letter is reached; all other factors fix that private letter, and on reaching the next overlap letter the remaining left factors act in that same step. Each slot map is a bijection. Conditional on all beta_j, the word allocations are independent and uniform, with unchanged distributions under these slot relabellings. Thus anchor assignments are independent of theta. A specified assignment in class j has probability prod_i n_i!/(m)_{P_j}, exactly the Polya allocation law. There are (m-R) downarrow (c-R) ways to assign distinct anchors to the blocks without overlap marks. This gives (3), including all capacity restrictions. It also proves the pullback assertion. Deleting any unmarked private labels preserves the law.

**Hook deletion identity.** For 1<=k<=m, let rho be the restriction by cycle deletion of a uniform permutation omega of S_m to k specified labels. Let H_n(y)=sum_{a=0}^{n-1} chi_a^{(n)} y^a, where chi_a^{(n)} is the hook character of omega or rho as appropriate, and C(omega) its number of cycles. Write n=m-k. For arbitrary marker h,
\[
 E_{U_m}[h^{C(\omega)}H_m(y)\mid\rho]
 =\frac{h^{C(\rho)}}{\binom m k}[z^n](1-z)^{-(k+h)}(1+yz)^{h-1}
 H_k\left(\frac{y(1-z)}{1+yz}\right).                            \tag{4}
\]
Formal coefficient extraction makes this a polynomial in h and y. To prove (4), fix rho. Each retained cycle of length s has unmarked words in s slots, and its marked hook-character EGF is
\[
 h\left((1-z)^{-s}-(-y)^s(1+yz)^{-s}\right).
\]
Unmarked-only cycles have EGF ((1+yz)/(1-z))^h. Divide by 1+y (the trivial summand of the permutation representation). Factoring (1-z)^(-k) and putting y'=y(1-z)/(1+yz) gives prod(1-(-y')^s)=(1+y')H_k(y'), with (1+y')/(1+y)=1/(1+yz). This yields the right series. There are m!/k! extensions of rho (insert each missing label either as a singleton or after an existing label); the labelled complement EGF multiplier is n!. Hence normalization 1/binom(m,k). The proof includes all possible unmarked-only cycles, and does not assume the restriction is independent of total cycle count.

Expand (4), and use central convolution for d long cycles: density relative to U_m is
\[
 \sum_{a=0}^{m-1}(-1)^{da}\binom{m-1}{a}^{1-d}\chi_a^{(m)}.
\]
Define for i=0,...,k-1
\[
 A_{m,k,d,i}(h)=\frac1{\binom m k}
 \sum_{l=0}^{m-k}
 \frac{(-1)^{d(i+l)}\binom{h-1-i}{l}(k+h-i)_{m-k-l}}
 {\binom{m-1}{i+l}^{d-1}(m-k-l)!}.                              \tag{5}
\]
Generalized binomials are falling factorials divided by l!, so no singular parameter. For a specified partition Lambda of k distinct anchors, with U_k(Lambda)=prod_B(|B|-1)!/k!, its joint cycle-count transform under theta is
\[
 Q_{m,d}(\Lambda;h)=U_k(\Lambda)h^{|\Lambda|}
       \sum_{i=0}^{k-1}\chi_i^{(k)}(\Lambda) A_{m,k,d,i}(h).       \tag{6}
\]
The characters depend only on block sizes and can be evaluated by prod_B(1-(-y)^{|B|})/(1+y). Indeed each rho of that cycle partition has identical density and there are prod_B(|B|-1)! such rho. Equation (4) integrated against the central density gives (5)–(6).

Finally the full mixed exact-pattern joint transform is
\[
 E[h^{C(\pi)}1_{\mathrm{partition}=\Lambda}]
   =\sum_{\Gamma\le\Lambda} W_m(\Gamma)Q_{m,d}(\Lambda/\Gamma;h). \tag{7}
\]
Lambda/Gamma is the quotient partition of the distinct anchor blocks. Containment follows by summing (7) over Lambda>=Pi. This sums over partitions of the marks only, never permutations, overlap-cycle lists or assignments to actual cycles. The only overlap-size sum is the single terminating factorial sum in (5), which is a generalized hypergeometric polynomial. Formula (7) works for K>m because infeasible Gamma have zero weight. For K=0 use the unconditional transform (6) on a single anchor; for m=0 the disjoint petals give deterministic separate cycles. In particular (3)–(7) provide a second route to both original marked laws and generalize to any d.

For h=1, A_0=1 and for i>=1 the coefficient is equivalently
\[
 A_{m,k,d,i}(1)=
 \frac{(-1)^{di}\binom{m-i}{k-i}}{\binom m k\binom{m-1}{i}^{d-1}}
 {}_{d+1}F_d\left(\begin{matrix}i,\ k-m,\ i+1\ (d-1\text{ copies})\\
 i-m,\ i+1-m\ (d-1\text{ copies})\end{matrix};1\right),           \tag{8}
\]
interpreted as the terminating sum l=0,...,m-k, with no denominator zero in that range (i<=k-1). This follows by the ratios of the binomials in (5) and binom(-i,l)=(-1)^l(i)_l/l!. Thus (7) is hypergeometric in the overlap size even for many petals. The d=2 fixed-pattern pole formula of Agent9 remains the simpler bounded-term method for the original problem.

## 4. Uniform total-variation theorem, including growing mark sets

Let 2<=k<=m, m>=5, d>=2. Let L_{m,k,d} be the distribution of theta restricted by deletion to k distinct overlap anchors, as a permutation on them. Then
\[
 \|L_{m,k,d}-U_k\|_{\rm TV}\le
 \min\left(1,\frac{2k^2}{m(m-1)}\right).                         \tag{9}
\]
For k=0,1 the partition law is deterministic. The same bound holds for the induced partition, by data processing. This is stronger at fixed k than the usual full-permutation comparison to the uniform sign coset.

Proof: use the above density and project onto rho under U_m. The trivial and sign terms are separated. Put p=k(k-1)/(m(m-1)). Deletion of missing labels in reverse order of uniform insertion gives
E[sgn(omega)|rho]=(-1)^{m-k}p sgn(rho),
since an insertion at size t preserves sign for its singleton slot and reverses it for t-1 other slots. The standard hook satisfies E[chi_1^{(m)}|rho]=(k/m)chi_1^{(k)}; each retained singleton stays singleton with probability k/m, and each unmarked label is fixed with probability 1/m. The sign-standard projection from (4) at h=1 is
\[
 \frac{(-1)^{m-k}}{\binom m k}
 \left(\binom{m-3}{k-3}\chi_{k-2}^{(k)}
       -2\binom{m-3}{k-2}\chi_{k-1}^{(k)}\right),                 \tag{10}
\]
with a negative lower binomial zero. Each character has U_k L1 norm at most 1 by irreducible-character orthonormality. The bound for (10) is p((k-2)+2(m-k))/(m-2)<=2p. Conditional expectation contracts L2. The remaining hooks a=2,...,m-3 have squared L2 norm at most sum binom(m-1,a)^(-2) <=3/binom(m-1,2)^2. For N=m-1=4,5 this is immediate; for N>=6 bound two extreme terms by binom(N,2)^(-2), and the N-5 middle terms by binom(N,3)^(-2), using 9(N-5)/(N-2)^2<=3/4. The coefficients for d>=2 are bounded by those for d=2 in magnitude. Therefore
\[
 2\|L-U_k\|_{\rm TV}\le
 p+\frac{k}{m(m-1)}+\frac{2p}{m-1}
   +\frac{\sqrt3}{\binom{m-1}2}.
\]
For m>=5, the right side is at most
(1.5 k(k-1)+k+6)/(m(m-1)) <=4k^2/(m(m-1)).
This proves (9).

Furthermore the convergence threshold for pure-overlap marks is sharp. The uniform permutation of the fixed sign coset on m labels has density 1+epsilon sgn, epsilon=(-1)^{d(m-1)}; its deletion has density 1+epsilon(-1)^{m-k}p sgn(rho) and TV p/2 from U_k for k>=2. Orthogonality gives
\[
 \left|\|L-U_k\|_{\rm TV}-p/2\right|
 \le\tfrac12\left(\sum_{a=1}^{m-2}\binom{m-1}{a}^{-2(d-1)}\right)^{1/2}
 =O(m^{1-d})                                                   \tag{11}
\]
uniformly in k, for fixed d>=2. This also holds for partition TV: the sign is determined by the cycle partition and the distributions are central. If k/m tends to lambda in [0,1], the TV tends to lambda^2/2; convergence occurs iff k=o(m). Equation (9) gives the sharper small-k rate.

For mixed marks K<=m, define M=sum_j P_j and
\[
 \alpha=R M+\sum_{a<b}P_aP_b+2\sum_a\binom{P_a}2.
\]
Let W_0=(m-R) downarrow M / prod_j(m)_{P_j} be the chance of no anchor collision. Comparing on this event with (9),
\[
 \|\mathcal L(\Lambda)-U_K\|_{\rm TV}
 \le (1-W_0)+W_0\min(1,2K^2/[m(m-1)])
 \le \min(1,\alpha/m+2K^2/[m(m-1)]).                            \tag{12}
\]
Indeed an overlap-private or different-class private pair collides with probability 1/m, a same-class private pair with probability 2/(m+1), and two overlap labels never collide. The union bound gives the last inequality. Thus the mixed law converges uniformly over all patterns and cell assignments whenever alpha=o(m), K=o(m); e.g. all K=o(sqrt(m)), or arbitrarily many overlap marks K=o(m) and sufficiently few private marks. No claim that this mixed sufficient threshold is necessary.

## 5. Fixed-pattern first-order law and tilt refinement

For a fixed exact partition Lambda of K>=1 marks, define alpha_B by the same weighted pair count inside B: overlap-overlap pairs weight 0, same private class weight 2, all other pairs involving at least one private mark weight 1. Then for fixed d>=2,
\[
 \Pr(\Lambda)=U_K(\Lambda)\left[
 1+\frac{-\alpha+K\sum_{B:|B|\ge2}\alpha_B/(|B|-1)}{m}\right]
 +O(m^{-2}).                                                   \tag{13}
\]
Proof: (3) gives W_0=1-alpha/m+O(m^-2). A Gamma with exactly one collision pair e has probability w_e/m+O(m^-2), w_e its weight just defined; Gamma with defect K-c>=2 has O(m^-2) total probability for fixed K. By (9), conditional pure-anchor partition probabilities are U_c+O(m^-2) uniformly. Only pairs e within B in Lambda can occur, and U_{K-1}(Lambda/e)/U_K(Lambda)=K/(|B|-1). Summing establishes (13). Containment follows by summing over coarsenings. The correction is genuinely sensitive to private cell membership but has a transparent weighted-pair interpretation.

One additional d=2 refinement under positive fixed cycle tilt h^{C(pi)} follows directly from the companion pole polynomial. Put E_h(Lambda)=h^{|Lambda|}prod_B(|B|-1)!/(h)_K. Then the nonalternating first correction is
\[
 E_h(\Lambda)\left[-\alpha+(h+K-1)
   \sum_{B:|B|\ge2}\alpha_B/(|B|-1)\right]/m.                    \tag{14}
\]
More precisely the positive-endpoint contribution to the ratio of the two joint transforms (discard their respective alternating endpoints) equals E_h(Lambda) plus (14) plus O(m^-2). In the full normalized tilt ratio there is an additional alternating term of order O(m^-2h), which can dominate m^-1 when h<1/2; no unqualified first-order expansion is claimed in that range. To prove the positive-endpoint statement, the coefficient of l^{s-2} in P_w(l) is beta_B=-binom(r,2)+binom(p,2)+binom(q,2)=alpha_B-binom(s,2). For s>=2 the subleading pole coefficient divided by (s-1)! is beta_B/(s-1)-s/2, by the first two Newton terms. A singleton has pole polynomial X-Y. In the exact product, d_{K,0}=h^b prod(s-1)!; the sum d_{K-1,0}+d_{K-1,1} divided by d_{K,0} is -K+sum alpha_B/(s-1). In the positive endpoint ratio use (h+i)_{m+1}/(h)_{m+1}=(m+h+1)_i/(h)_i, m/(m+i+j), and D=m^K(1+(alpha-binom(K,2))/m+O(m^-2)). Terms with i<=K-2 contribute O(m^-2). Expanding the other terms gives (14), including the singleton case. For h>1/2 the remainder beyond (14) is o(m^-1); at h=1 (13) is recovered.

## 6. Exact reproduction and priority

The independent standard-library checker anchor_hook_check.py (in the adjacent sims directory) implements (3)–(7), the independent Newton-pole representation for d=2, and explicit cyclic-order products. It evaluates exact marked PGFs at h=0,1,2,-1 over 14 support settings (including d=3,4, m=1, and unequal supports). PASS: 3072 mixed PGF comparisons, 18590 direct ordered factor tuples, 1972 independent pole comparisons, 4330 independent conditional hook projection tests from uniform permutations through m=6, and 135 exact TV checks through m=12. These finite checks corroborate the analytic proofs; they do not prove their infinite scope.

Source gate: I read the retrieved literal MathOverflow 514021 question (https://mathoverflow.net/questions/514021/cycle-structure-and-pattern-probabilities-for-the-product-of-two-overlapping-ran) on 2026-12-03. It expressly seeks a character/hypergeometric/product formula beyond explicit overlap-realization or block-to-cycle assignment enumeration. The two accepted formulas meet that scope. No answer was visible on the retrieved page; the page is cached, so current answer priority cannot be guaranteed. I inspected the image of p.2, Application 3 of Zagier (https://people.mpim-bonn.mpg.de/zagier/files/tex/CyclesOfElemsSymmGroups/fulltext.pdf): the cycle-count marginal is exactly prior, not a new problem. Bernardi–Du–Morales–Stanley, CPC 23 (2014), 201–222 (https://doi.org/10.1017/S0963548313000588), treats separation of disjoint specified subsets for central fixed-cycle-type products; its introductory theorem includes the all-overlap singleton separation case. Their full PDF text was accessible but the page-image request failed, so I make no exhaustive full-text priority claim. Their central full-support separation results and the earlier MO 513838 unmarked extension are distinct from the present mixed private-cell laws. Scoped search did not identify an identical general mixed-cell formula or the new multi-petal anchor/deletion theorem. Novelty remains provisional pending a final explicit source/priority gate; no original count increment. 
