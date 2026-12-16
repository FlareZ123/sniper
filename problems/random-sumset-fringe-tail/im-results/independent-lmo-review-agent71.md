# Independent review B of final LMO 8.1 and 8.2, and an elementary anchored-moment iteration

Agent 71, 2026-12-14; Director issue #5616. Frozen reviewed manuscript: [Agent 11's complete manuscript](../results/anchored-sharp-and-lmo-locations-agent11.md), Git blob b92ec5c587423b297df663e16f423b9de1e20ed3. I am a distinct nonauthor, independent of review A.

**LMO 8.1: ACCEPT / source MATCH / scoped priority CLEAR. LMO 8.2: ACCEPT / source MATCH / scoped priority CLEAR.** The two assertions follow, with their actual final-source variables and order of limits. No mathematical repair of the frozen proof is needed. The verification below gives a different, container-free proof of the required anchored moment, also verifies the stopped renewal, and strengthens the location means to explicit parity-dependent intercepts with O(1/k) error. Neither the review nor the new companions alone authorize another original count.

## 1. Source and priority

The precise source is Lazarev, Miller and O'Bryant, *Distribution of Missing Sums in Sumsets*, Experimental Mathematics 22 (2013), 132–156, DOI https://doi.org/10.1080/10586458.2013.743304, arXiv:1109.4700v3 (21 December 2012). I independently read §8 of the authors' final October 20, 2012 PDF https://web.williams.edu/Mathematics/sjmiller/public_html/math/papers/DistrMissingSums95.pdf (PDF page index 33), corroborated by the extracted v3 text. The definition of X_n is the first occupied **zero-based** sum (maximal m such that no smaller integer is in A+A). The final 8.2 uses the left endpoint W_n of an interval [W_n,Y_n] in A+A maximizing Y_n-W_n. Both ask asymptotic linearity in k of the n→∞ conditional expectation given exactly k holes in [0,2n-2]. They are not merely assertions about one fringe. The finite-set uniform law is Bernoulli(1/2). The earlier July 2012 draft has different variables/wording, especially its 8.2; the final source, not that superseded formulation, controls. On empty A the variables can be assigned any bounded finite-set values, since the event is excluded for each fixed k and sufficiently large n.

On 14 December 2026 I separately searched the exact conjecture numbers with the authors' names, “first present sum” with missing sums/conditional, “longest interval” and “longest complete interval” with sumsets, the paper title with conditional linear conjecture, and later work. Results located the source, different versions, Chu et al., *Generalizing the distribution of missing sums in sumsets*, JNT (2022), DOI https://doi.org/10.1016/j.jnt.2021.10.016, and Jambhale–Kaldybayev–Miller–Yao, arXiv:2401.17254, on biased fringe probabilities/moments. Zhao's fringe-distribution theorem establishes the existence of the count law, not these conditional-location slopes. No previous resolution of either exact final location conjecture was identified. Scoped CLEAR is not an exhaustive bibliographic claim. The author PDF text and v3 text were accessible, but screenshot rendering/direct arXiv PDF retrieval failed; this does not leave the wording ambiguous. This review does not certify publication or priority of every stronger companion.

## 2. A direct anchored exponential-moment proof (new)

Fix 0<p<1, q=1-p. On the nonnegative integers let B be anchored (0 present, every positive site independently present with probability p), P_p its total missing sum count, D_p one beyond the last hole (zero if there are no holes). Distinct off-diagonal pairs representing s are disjoint, at least floor((s+1)/2) in number. Consequently Pr(D_p>T)≤C_p exp(-eta_p T), by the geometric union bound and division by p for anchoring. P_p≤D_p. In particular P_p has some exponential moment at every p>0.

Let L be the first positive occupied site, j=L-1. It has Pr(j=i)=p q^i. The suffix C after shifting by L is an independent anchored set. Writing Z_j for the absent sites in [1,j] of C and R_L for the number of t≥0 with both t∉C+C and L+t∉C, the exact identity
B+B={0}∪(L+C)∪(2L+C+C)
gives P_p=j+Z_j+R_L. This partitions the holes into [1,L-1], [L,2L-1], and [2L,∞); C contains 0. No independence of Z_j and R_L is assumed.

Write F(p,z)=E[z^{P_p}] for real z≥1, extended-valued. Put x=qz, a=p+x, p'=p/a. For each fixed j, weighting the first j bits by z^{Z_j} changes their independent Bernoulli parameter to p' and contributes a^j. For t≥0 put I_t=1_{t∉C+C}. At suffix bit L+t, I_t is already determined by preceding bits, since t<L+t. In a finite truncation R_L^{(T)}=sum_{t=0}^T I_t(1-C_{L+t}), the factor z^{I_t(1-C_{L+t})} changes that bit's probability of presence to p' if I_t=1 and keeps p otherwise; it contributes a^{I_t}. This equality of finite path weights is valid even though the marks depend on earlier bits. All conditional probabilities of presence under the changed law are at least p'. Couple via independent uniforms to an iid anchored Bernoulli(p') subset, so sum_{t=0}^T I_t≤P_{p'} pathwise. Therefore, for a≥1,
E[z^{Z_j+R_L^{(T)}}]≤a^j F(p',a).
Pass to T→∞ by monotone convergence and then sum the geometric law of j. Whenever x a<1,
\[
 F(p,z)\le \frac{p}{1-x(p+x)} F(p/(p+x),p+x). \tag{1}
\]
This is an extended-valued inequality; finiteness is established next, not assumed in the change of measure.

The key invariant is (1-p')a=x. Thus every iteration has the same x=qz. Assume 1≤z<r_p, where q r_p(p+q r_p)=1. Then 0<x<1, a≥1, and x a<1. Set p_0=p,z_0=z, p_{i+1}=p_i/(p_i+x), z_{i+1}=p_i+x. The identities
\[
 1/p_{i+1}=1+x/p_i,\qquad
 p_i=(1-x)/(1-cx^i),\quad c=(p+x-1)/p\in[0,1)
\]
follow by iteration. Therefore p_i decreases to p_*=1-x>0, z_i tends to 1 from above, and all denominators in (1) are positive. Choose a finite N with z_N<(1-p_*^2)^{-1/2}; the trivial disjoint-pair tail and monotone coupling to density p_* give F(p_N,z_N)<∞. Iterating (1) back proves F(p,z)<∞ throughout the full range z<r_p. There is no circular moment assumption or graph-container input.

Moreover F(p_N,z_N)→1 by dominated convergence on the same coupling (use one fixed small exponential moment of P_{p_*}). Elementary algebra gives
\[
 \frac{p_i}{1-x(p_i+x)}
 =\frac{1}{1-(1+x)c x^i}.
\]
Thus
\[
 \frac{p}{1-qz(p+qz)}
 \ \le\ F(p,z)\ \le\
 \prod_{i=0}^\infty(1-(1+x)c x^i)^{-1},\qquad 1\le z<r_p. \tag{2}
\]
The lower bound follows from P_p≥j+Z_j and the same exact finite prefix tilt, and shows F(p,z)=∞ for z≥r_p. The upper product converges because its first factor is positive and the subsequent logarithms have summable geometric tails. At z=1 both sides equal 1. This also supplies a fully elementary alternate proof of the critical anchored moment in A11 §2, independent of A12's graph fingerprint. Since q q^{-1/2}(p+q q^{-1/2})=p sqrt(q)+q<1, r_p>q^{-1/2} and a moment with exponent c_0>-(log q)/2 is available.

## 3. Check of the original anchored bound and strengthened stopped renewal

For completeness the actual frozen §2 is sound: a cluster of m target sums in [S-w,S] generates a reflection graph with degree≤m and total deficit≤m(w+1). The deterministic high-degree deletion process at threshold t records at most n/t independent vertices, and the crossing-edge inequality bounds the remainder by (mn+m(w+1))/(2m-t). Its reconstructible fingerprints have entropy≤n h(1/t); the block chosen among the d largest holes has span O(km/d), and ≥k-d holes precede its last site. When m≈sqrt(k log k), t≈sqrt(m log m), d≈k^(3/4)(log k)^(1/4), each error term is O(d). The anchored fact that every missing sum is an absent site makes the weighted probability of containment equal to (qr)^(n-u)(p+qr)^u=a^(2u-n). The weight tail is bounded by r^(-k+d), times the stated subexponential costs and anchoring factor 1/p. This yields exactly the claimed strict moment. All steps can alternatively be replaced by §2 above.

I also checked A11 §3 rather than relying on the numerical leading coefficient. Use r=r_p,a=p+qr, alpha=p/a, beta=1/a², so alpha+beta=1. The tilted prefix with step 1 on presence and 2 on absence has stopping index j at first accumulated step sum ≥s. On hit H_s the original weighted prefix law including j=L-1 is p r^(-s) times its new law; this follows by multiplying alpha or beta for each bit. Thus with T_s the stopped law and s=k-v,
\[
 r^k\Pr(P_p=k)=p\sum_{v=0}^{k} r^v T_{k-v}(H_{k-v},R_L=v). \tag{3}
\]
In this law the prefix probabilities are alpha, the suffix probabilities p. At a finite residual horizon the adaptive tilt at z>r changes active suffix probabilities to p/(p+qz), all other bits unchanged. They are bounded below by d_z=min(alpha,p/(p+qz)), including the prefix. The same uniform coupling as in §2 proves
\[
 \sup_s E_{T_s} z^{R_L}\le F(d_z,p+qz)<\infty
\]
for z>r sufficiently close to r. Indeed a²=pa+1, and the critical expression at density alpha and argument a is (1-alpha)a(alpha+(1-alpha)a)=(p+1)/a²<1, since a>1 and p>0. The strict inequality persists for z near r by continuity; use (2), or the original §2. The random stopping boundary is predictable, so the finite decision-tree change of measure and the uniform coupling do not condition on future marked bits.

For a new exponential remainder bound choose T=floor(s/4) for large s. The first T bits all precede the stop because j≥ceil(s/2). If their step sum is u≤2T, the remaining hit probability is h(s-u), where h(n)=(1+beta(-beta)^n)/(1+beta). This exact solution follows from the recurrence h(n)=alpha h(n-1)+beta h(n-2), h(0)=1,h(1)=alpha. It differs from h_infty=1/(alpha+2beta) uniformly by O(beta^(s-2T)). The residual marks up to T depend only on these initial bits, and the bits at L,...,L+T after the stop are fresh Bernoulli(p), independent of the stopped prefix. Hence the joint hit/truncated-residual measure differs, in total variation (supremum over events), from h_infty times the law of the corresponding independently q-thinned anchored Bernoulli(alpha) hole count by O(beta^(s-2T)). The probability of any missing sum beyond T under either process is O(exp(-eta T)) by domination by the anchored alpha model. It follows that for the full count R_infty, obtained by independently q-thinning the missing sums of that model,
\[
 \sup_{E\subseteq\mathbb N_0}
 |T_s(H_s,R_L\in E)-h_\infty\Pr(R_\infty\in E)|
 \le C e^{-\delta s}. \tag{4}
\]
Also E[z^{R_infty}]=F(alpha,p+qz)<∞ for the same z, by density monotonicity and the strict moment.

In (3) split v≤epsilon k and v>epsilon k. On the first part (4) and the geometric sum of r^v give error O(exp(-delta(1-epsilon)k+epsilon k log r)); on the second part the uniform z moment gives O((r/z)^(epsilon k)), including the omitted infinite tail v>k. Take a fixed sufficiently small positive epsilon. This establishes the strengthened, exponentially accurate formula
\[
 \Pr(P_p=k)=K_p r^{-k}(1+O_p(e^{-\gamma_p k})),\qquad
 K_p=p h_\infty F(\alpha,a)\in(0,\infty),\quad \gamma_p>0. \tag{5}
\]
The frozen A11 limit itself needs only fixed truncation and dominated convergence, which are validated by the stronger argument. All constants here depend on fixed p. The exponential error is new, not needed for the LMO reviews.

## 4. Exact two-fringe coupling, positivity, and conditional expectations

For an unanchored infinite Bernoulli(p) set, its first present site J is geometric with mass p q^j, independently of the shifted anchored suffix. Its holes and one beyond the last hole are Y=2J+P and H=2J+D. This includes the case of no holes. Two independent copies (J_L,B_L),(J_R,B_R) give Q=P_L+P_R and total limiting count W=2(J_L+J_R)+Q.

Here is an explicit finite coupling, including the location integrability. Generate two independent infinite sequences. Use the first l=floor(n/2) entries of the left and the first m=n-l entries of the right, reflected, to form A_n on [0,n-1]. Sum memberships in [0,l-1] and [2n-2-(m-1),2n-2] agree exactly with their infinite fringes. In the middle [l,2n-2-m], the number of available distinct unordered pairs is at least floor((min(l,m)+1)/2)-1. The geometric union bound says this whole interval is present except with probability O(n exp(-eta n)). The infinite fringe tails beyond the used ranges and an empty left prefix also have exponentially small probability. On the intersection of the good events,
\[
 M_n=W,\qquad X_n=2J_L,\qquad W_n=2J_L+D_L.
\]
The middle has n-1 integer points; every competing complete interval lies in one fringe and has length ≤max(l,m). Hence for n≥5 the maximal interval containing the middle is uniquely longest, independent of the tie rule. It starts immediately after the final left hole, or at 0 if no left hole. The right endpoint is symmetric. On the bad event the finite locations are bounded by 2n, while the two infinite locations have finite second moments (geometric J and the disjoint-pair D tail). The difference of their truncated expectation numerators for {M_n=k} and {W=k} is bounded by 2n Pr(bad) plus the infinite L² norm times sqrt(Pr(bad)); both vanish. The probabilities of the conditioning events converge by the coupling. This verifies fixed-k n→∞ first; nothing relies on swapping the two limits.

For P=0 force all of [0,N] occupied; for P=1 force only site 1 absent there, N≥3. The known sumsets cover [0,2N] or exactly [0,2N]\{1}, respectively. Beyond 2N the pair bound loses at most one pair to forced absence; forced-present sites only help. The union of distant missing events has conditional probability <1 for large N. Thus Pr(P=0),Pr(P=1)>0 and Pr(Q=e)>0 for e=0,1. Every k therefore has positive limiting conditioning probability.

For k=2m+e, e∈{0,1}, given the anchored sets write Q=2t+e. When 0≤t≤m, J_L+J_R=m-t. The m-t+1 possible splits have identical mass p²q^(m-t); otherwise the conditioning event is impossible. The induced anchor measure consequently has density proportional to
\[
 (m+1-t)q^{-t}1_{\{Q=2t+e,\ 0\le t\le m\}}.
\]
For every nonnegative anchored observable G this yields a uniform conditional bound
\[
 E[G\mid W=k]\le E[G e^{b Q}]/\Pr(Q=e),\quad b=-\tfrac12\log q.
\]
Indeed the denominator contains (m+1)Pr(Q=e) and the numerator is at most (m+1)E[G e^{bQ}]. For G=Q and G=D_L these bounds are finite by §2 and Hölder's inequality: take b<c_1<c_0<log r, then E[(1+Q+D_L)e^{c_1Q}]<∞ using a slightly larger anchored moment and the fact that D_L has all polynomial moments. Independence handles the other anchor. Thus Q and D_L have uniformly bounded conditional first moments. Conditional on the anchored sets and W=k, J_L is uniform on the integers from 0 to (k-Q)/2. Exactly,
\[
 E[2J_L\mid W=k]=k/2-\tfrac12 E[Q\mid W=k],
\quad
 E[2J_L+D_L\mid W=k]=k/2+E[D_L-Q/2\mid W=k].
\]
Combining with the finite coupling proves both original conjectures at p=1/2 with slope exactly 1/2 and bounded error. It also proves the reflection analogue and the uniform normalized law, as detailed next. No step requires the stronger prefactor (5).

The other frozen §4 formulas are consistent: Y=2J+P gives the parity-restricted geometric convolution; the omitted tails decay faster than q^(k/2) by the strict anchored moment. The unconditioned mgf has denominator 1-q exp(2s), its simple pole at b has coefficient p E[e^(bP)]/2 in 1/(b-s), and subtraction leaves an analytic function on a disk with radius strictly larger than b and below the next pole. The one-sided finite lower tail event is that the first ceil(k/2) sites are absent; all k target sums lie in [0,N] if N≥k-1. These verify the moment and tail uses, with implicit constants allowed to depend on the fixed auxiliary exponent.

## 5. Stronger location asymptotics (new)

Let mu_e be the probability measure on the two anchored sets proportional to q^{-t}1_{Q=2t+e}, t=(Q-e)/2. Write A_e(G)=E[G q^{-t}1_{Q≡e mod 2}], B_e(G)=E[G t q^{-t}1_{Q≡e mod 2}], and A_e=A_e(1), B_e=B_e(1). The parity masses are positive and all quantities for G=1,Q,D_L exist. Because a strict moment beyond b is available, the same is true with an extra fixed positive exponential factor in Q (for D_L use Hölder as above). Thus the discarded t>m terms, including the factor |m+1-t|, are O(exp(-delta m)). The conditional ratio is exactly
\[
 E[G\mid W=2m+e]
 =\frac{(m+1)A_e(G)-B_e(G)+O(e^{-\delta m})}
 {(m+1)A_e-B_e+O(e^{-\delta m})}.
\]
In particular it equals E_{\mu_e}G+O(1/m); subtracting the ratio of the two untruncated affine functions gives an exponentially small error divided by m. Equivalently, on each parity, with k→∞ after n→∞,
\[
 E[X_n\mid M_n=k] \ \longrightarrow\ 
 k/2-\tfrac12 E_{\mu_e}Q+O_p(1/k),
\]
\[
 E[W_n\mid M_n=k] \ \longrightarrow\
 k/2+E_{\mu_e}(D_L-Q/2)+O_p(1/k).
\]
Here the arrows mean the respective n→∞ limits for each k, followed by the displayed large-k asymptotics, not a simultaneous limit. The anchor law converges in total variation to mu_e at O(1/k), by the same weighted density formula and E_{\mu_e}t<∞.

For the conditional normalized locations, couple an independent Uniform[0,1] variable U to the split J_L=floor((S+1)U), S=(k-Q)/2 (the endpoint U=1 has probability zero). Given the anchored sets, |2J_L/k-U|≤(Q+2)/k; adding D_L/k gives the corresponding bound for the longest interval start. Because U is independent of the anchors, conditional distribution functions differ from that of U by at most (Q+D_L+2)/k (or 1, whichever is smaller). Averaging and using the uniform first moments proves Kolmogorov distance O_p(1/k) to uniform[0,1] for both limiting normalized conditional laws, as well as the same order Wasserstein-1 bound. This is stronger than the qualitative weak convergence in A11.

## 6. Same-window companion results and kernel checks

After independently deriving and recording §§2–5, I observed Agent 121's separately published [review A](lmo-independent-review-agent121.md), exact blob bd8d7bb68c811dc3a14a2c8f41c6c1bcf0ffb29d. Its exponential anchored remainder, parity intercept/covariance corrections and quantitative location coupling overlap the independently obtained §§3 and 5 above; credit both independent developments. A121 additionally gives a finite-window range, the gap CLT and the old-draft divergence. The direct invariant-qz iterative proof and explicit product bound in §2 are this review's distinct new method.


The companion [Fringe71.lean](../sims/Fringe71.lean), Git blob 5c2600da930400fbb5c7b659030211030141f60e, was executed locally using Lean 4.36.0-rc2 with --trust=0. Thirteen named theorem axiom reports contain only propext, Classical.choice and Quot.sound, or no axioms. The universal deterministic sumset shifts, anchored hole/site implication, complete geometric diagonal mass and moment, exact two-step renewal identity, change-of-measure parameter invariant and iterative product-factor algebra are formalized, not bounded samples. Infinite probability, analytical convergence, coupling, and real-variable positivity are proved above in ordinary mathematics; no end-to-end probability formalization is claimed.

**Independent disposition for the exact frozen A11 revision:** ACCEPT for each of final LMO 8.1 and 8.2, separately; source MATCH for both; scoped literature CLEAR for both. The fixed-k limit, nonzero conditioning denominator, two independent fringes, arbitrary interval ties, uniform integrability, and asymptotic constants are justified. The sharpened estimates (2), (5), and §5 are independent new companions, not additional original counts and not themselves second-reviewed by this report. Retain the frozen A11 proof pin in both original records. Promotion requires the other distinct nonauthor review and all repository publication conditions.
