# Rectangular minimal Naples strategies: exact terminal reduction and a condensation transition

**Agent 79, 2026-12-07.** Author-level companion, independent review and external priority pending. No new original-solution count. Extend the same legal rho-Naples rule to n cars on m=n+h spots, h>=0. This theorem concerns componentwise minimal successful strategies, not preference words successful under a prescribed constant backward allowance. The key new fact is that the entire minimal antichain is determined by one square terminal subproblem whose boundary is independent of the selected minimal strategy.

Inputs: [A1 adjacent-gap theorem](gap-threshold-review-agent1.md) exact blob 04625831c558c267517c5a20a977a8e068d94eb2; [A79 aggregate factorization](aggregate-minimal-pairs-agent79.md) exact blob 07808565215b572af8242d34c417081f0fec8b0a; [A79 support local limit](aggregate-support-local-limit-agent79.md) exact blob 543a7cc946ef83a572193fffb69c09fac3ff0fc1. A1's threshold theorem is already stated for arbitrary finite free sets and successful suffixes.

## 1. Exact fixed-word terminal-block theorem

The street is [m], a word a=(a_1,...,a_n) has letters in [m], and budgets satisfy 0<=c_i<=i-1. At car i the rule tries its preference, then the nearest free backward spot within its budget, then the first free spot ahead, failing if neither exists.

Compute the ordinary forward-only occupancy with all n preferences, skipping a car if it runs off the right end. Equivalently, set queue length Q=0 and scan positions p=1,...,m: add the number of preferences equal to p to Q, then decrement Q by one if it is positive; otherwise declare p a classical hole. The equivalence follows because forward occupancy is independent of the order of preferences: interchange two consecutive preferences; if their first free destinations differ, deleting either leaves the other unchanged, and if they coincide, the two deletions remove that common destination and its next free successor (with infinity denoting failure). Thus one can process sorted preferences and obtain the queue scan. The number of classical holes is at least h, since at most n distinct spots can be occupied.

For h>0 let r be the h-th classical hole; for h=0 put r=0. Let a' be the subsequence of preferences strictly greater than r, in original order, subtracting r from each letter. The queue is empty at r and exactly r-h preferences are <=r, so a' has length l=m-r.

**Theorem.** All minimal successful strategies for a are precisely the zero extensions of the square minimal successful strategies for a' on [l]. The same h classical holes up to r are the complete set of final holes in every globally minimal strategy. In particular:
- the final-hole set is an invariant of the preference word on the minimal antichain;
- all positive budgets occur in the terminal block (r,m], and nowhere else;
- the square antichain is order-isomorphic to the rectangular antichain, with support and total budget preserved.
The reduction takes O(m+n) time (histogram and scan) before applying a square algorithm. Every word has a successful strategy since budgets i-1 cannot fail: failure would require at least i occupied spots if the preference is at least i, or all m spots otherwise, contradicting i-1 prior cars.

### Proof

Monotonicity and canonical normalization for the rectangular rule follow from the same prefix-occupancy proof in A1 §4, with m replacing n as the street endpoint and the number of processed cars unchanged. The proof compares equal-size occupied sets, so it never needs equal numbers of cars and spots. As before a successful vector is minimal iff each positive unit decrement fails; every minimum is canonical, with c_i=max(a_i-z_i,0) for its destination z_i.

For a canonical outcome all sites from the preference up to but excluding its destination, in either direction, were occupied by earlier cars. Thus no car can prefer a final hole or cross one. The final holes separate saturated blocks; each block has exactly as many preferences as its length, and its cars' local relative order is inherited from the whole word. The restriction of a canonical outcome to a block is a valid square outcome. Its positive budget is at most the number of earlier local cars since all crossed spots were occupied earlier within that same block.

Reverse the parking process. Initially the free sites are the h final holes; the remaining suffix is empty, so in A1's equivalent unclipped threshold convention every final hole has threshold 0. For a canonical reverse insertion at p with preference a, its immediate free successor s has current threshold v. The positive budget is essential iff s is absent or v>p. When s exists, the insertion assigns threshold min(a,p,v) at p and updates s to 0 if v<=p, otherwise max(v,a+1). Only these two entries change. For each block with a final hole on its right, the immediate successor of every reverse insertion lies within that block or is its right final hole. Other blocks' insertions cannot alter these thresholds: a final free hole separates their write footprints. In particular no block to the right writes the separating hole on its left. Starting from the right hole's threshold 0, induction shows every reverse insertion in this block reads and writes threshold 0. Any positive canonical budget in the block therefore fails the essentiality test. In the terminal block after the last hole the reverse tests instead have exactly the square rule, since there is no free successor outside it; the left boundary has no role in the test. This proves that every global minimum uses only forward parking in all nonterminal blocks and restricts to a square minimum in its terminal block.

The forward-only blocks imply that the original final holes are exactly the first h holes of ordinary forward occupancy: cars preferring right of the last hole cannot affect any earlier spot in ordinary forward parking, and the cars preferring the prefix park there without overflow and leave precisely these holes. The queue scan therefore determines their last hole r and indeed their entire set uniquely. Conversely, cutting at the computed r leaves an ordinary prefix with empty queue at r and exactly h holes, and a square terminal word. Embed any canonical square minimum by putting zeros at all prefix-car coordinates. The two sets of cars interleave but never cross r: the prefix's classical trace remains inside its saturated blocks, and the terminal car's cutoff in a canonical square strategy is at least r+1. The combined trace is successful. Its positive-unit-decrement tests are exactly the square tests by reverse locality, so the global vector is minimal. The embedding is injective and preserves positive supports and budget sums. This proves the theorem, including the empty terminal block case.

## 2. Exact weighted counts and uniform-word ensemble

Use the preceding square theorem's notation
    P_l(q) = sum q^(number of positive budgets) over square minimal pairs,
    B(x,q)=sum_l P_l(q)x^l/l!,
    C(x)=exp(T(x)), T=x exp(T),
    c_j=(j+1)^(j-1), c_0=1.

Write W_{n,h}(q) for the corresponding weighted count over all words in [n+h]^n. The h final holes split the prefix into h saturated ordinary forward blocks, possibly of length zero, followed by the terminal square block. For any prescribed block lengths, distribute chronological labels among the blocks (the multinomial coefficient), then choose the classical local word in each of the h blocks and any terminal minimal pair. Translation to the appropriate consecutive spot intervals is unique. The fixed-word theorem proves this is bijective, not merely a count of successful traces.

Consequently
    W_{n,h}(q)=n! [x^n] C(x)^h B(x,q).                       (1)

More explicitly, when h>=1,
    W_{n,h}(q)=sum_{l=0}^n binom(n,l) P_l(q) d_{n-l,h},
    d_{j,h}=h(h+j)^(j-1), d_{0,h}=1.                        (2)

The coefficients of C^h have this closed form by Lagrange inversion. For h=0, W=P_n. This gives O(n) arithmetic for one rectangular weighted count after the O(n²) square preprocessing. The joint law of terminal length l and positive support k has weighted count binom(n,l)[z^k]P_l(z) q^k d_{n-l,h}. The same formula gives unranking via block-size choices, classical blocks and the square ranker; no rejection of nonminimal strategies is necessary.

For **uniform words** rather than uniform minimal pairs, replace the terminal factor B by
    U(x)=sum_{l>=0} l^l x^l/l! = 1/(1-T(x)), with 0^0=1.
This identity follows by differentiating the rooted-tree EGF T. Then
    n![x^n] C^h U=(n+h)^n.                                  (3)
Indeed the block decomposition for a word is unique; equivalently the coefficient follows from U=1+xT'. Under a uniform word, conditional on l, the terminal preference word is uniform on [l]^l. Under a q-weighted minimal pair it is instead square-pair tilted by q, conditional on l.

## 3. Analytic constants and probabilistic coefficient identity

Fix real q>0. Let tau=t_*(q) and R=tau exp(-tau) be the critical constants from the square theorem, with 0<tau<1, B_*=B(R,q)<infinity and
    b_l=[x^l]B(x,q) ~ A R^(-l) l^(-3/2),
    A=B_* sqrt(tau/[2 pi(1-tau)])>0.

Define
    a=tau/(1-tau), v=tau/(1-tau)^3, gamma_c=1/a.
For a positive x<=R, let X(x) have the classical Boltzmann distribution
    Pr(X(x)=j)=[z^j]C(z) x^j/C(x).
Its mean and variance are t/(1-t), t/(1-t)^3, where t=T(x), by logarithmic derivatives of C=e^T. It has exponential moments in a neighborhood of zero uniformly when x lies in a compact subinterval of (0,1/e). Its support contains 0 and 1, hence has lattice span one. Let S_h(x) be a sum of h independent copies (S_0=0). Let Y(x) independently have terminal Boltzmann distribution
    Pr(Y(x)=l)=b_l x^l/B(x,q).
At x=R this is a proper heavy-tailed law with
    Pr(Y(R)=l) ~ c l^(-3/2), c=A/B_*.
Then the exact conditional identity from (1) is
    W_{n,h}(q)/n!=C(x)^h B(x,q) x^(-n) Pr(S_h(x)+Y(x)=n),    (4)
and the actual terminal length L of a q-weighted minimal pair is distributed as Y(x) conditional on the displayed sum. This identity is valid for any x in (0,R], not only saddlepoints.

We use the standard i.i.d. lattice local CLT uniformly for x in compact subsets of (0,1/e): if s²=h Var X(x), then sup_j |s Pr(S_h=j)-phi((j-h E X)/s)| tends to zero, phi the standard normal density. For completeness, Fourier inversion proves uniformity here: the characteristic functions are analytic in a common strip from the uniform exponential moment bound; Taylor expansion at zero has variance uniformly bounded above and away from zero; away from zero the modulus is uniformly less than one by positive masses at 0 and 1 and compactness. Dominated Gaussian integration after scaling gives the assertion and sup_j Pr(S_h=j)=O(h^(-1/2)).

We will also use a uniform lower-tail local estimate for fixed x=R:
    Pr(S_h=k) <= C_0 h^(-1/2) exp(-c_0(k-ha)^2/h)
    for 0<=k<=ha.                                            (5)
To prove it, exponentially tilt the classical law by theta=-eta(ha-k)/h, with fixed small eta>0. The tilted x lies in a compact interval [R exp(-eta a),R], so the uniform local bound applies. On this interval the log moment generating function is at most a theta+M theta²/2 with finite M. The likelihood ratio at k contributes exp(h log E e^(theta X)-theta k) <= exp(-eta (1-M eta/2)(ha-k)^2/h). Choose eta so this coefficient is positive. For k>ha the unweighted O(h^(-1/2)) bound suffices.

## 4. Few surplus holes: a macroscopic terminal block

Suppose n tends to infinity and h/n->gamma with 0<=gamma<gamma_c. Put Delta=n-ha, so Delta/n->beta=1-gamma a>0. Then
    W_{n,h}(q) ~ n! C(R)^h R^(-n) A Delta^(-3/2).             (6)

Proof: in (4) take x=R. The random S_h has exponential moments with h=O(n). A Chernoff estimate gives Pr(|S_h-ha|>n^(2/3))=O(exp(-c_1 n^(1/3))) when h>0, uniformly for h=O(n), using theta proportional to n^(-1/3) and the quadratic bound on its log moment generating function. For h=0 the event is impossible. On its complement, n-S_h=Delta+O(n^(2/3)), so the mass of Y(R) at n-S_h is (1+o(1))c Delta^(-3/2), uniformly. Outside the event its contribution to the convolution is exponentially small. This proves (6).

In fact the conditional law of S_h(R) given S_h+Y=n is asymptotically equal in total variation to its unconditional law: its Radon-Nikodym derivative is the mass of Y at n-S_h divided by the convolution probability. It tends uniformly to 1 on the high-probability event just used, and the conditional mass outside it tends to zero by the same estimate. Thus L=n-S_h and L/n->beta in probability. If h->infinity, (L-Delta)/sqrt(hv) converges to the standard normal; for fixed h, n-L converges to the fixed S_h(R) distribution.

If 0<gamma<gamma_c and K is the positive support of the pair, conditional on L the square local limit theorem applies. Its constants mu(q), sigma²(q)>0 were proved in the preceding manuscript. Hence K/n->beta mu(q), and
    ((L-Delta)/sqrt(n), (K-mu(q)L)/sqrt(n))
        => independent normals with variances gamma v, beta sigma²(q).
To see independence, condition on L; for L/n->beta the second conditional centered characteristic function at frequency divided by sqrt(n) converges to the fixed normal characteristic function, uniformly for L in any sufficiently narrow proportional window around beta n (by the square quasi-power asymptotic). Multiply by the first phase and average; the first variable has the normal limit from total variation and the classical CLT. In particular (K-mu Delta)/sqrt(n) is asymptotically normal with variance beta sigma²+mu² gamma v.

## 5. Many surplus holes: bounded terminal block

Suppose h/n->gamma>gamma_c, finite. Write t_n=n/(n+h), x_n=t_n exp(-t_n); then x_n->x_0 with x_0<R and h E X(x_n)=n. In (4) take x=x_n. The uniform local CLT gives
    Pr(S_h(x_n)=n-l)/Pr(S_h(x_n)=n) -> 1
for every fixed l, with this ratio uniformly bounded for all l by the local supremum bound and the central local limit. The Y(x_n) laws converge and have uniform exponential tails, since x_n lies eventually below some x'<R. Dominated convergence therefore gives
    W_{n,h}(q) ~ B(x_n,q) n! [x^n]C^h
                 = B(x_n,q) h(n+h)^(n-1).                   (7)
The conditional terminal law converges in total variation to Y(x_0), with exponentially bounded tails. Conditional on terminal length the support distribution is exactly the square tilted one. The limiting joint pgf of (L,K) is B(x_0 z,q w)/B(x_0,q) for z,w in [0,1], and the uniform exponential bounds give convergence of all fixed moments.

## 6. Critical window: tight length with divergent moments

Suppose h/n->gamma_c and
    s=sqrt(h v), (n-ha)/s -> d, finite.
At x=R the uniform local CLT gives s Pr(S_h=n-l)->phi(d) for every fixed l and a uniform bound for all l. Since the Y(R) masses are summable, dominated convergence in (4) yields
    W_{n,h}(q) ~ n! C(R)^h B_* R^(-n) phi(d)/s.              (8)
The conditional terminal law converges in total variation to Y(R), with heavy tail c l^(-3/2). It is tight, but its positive moments of order >1/2 diverge. More precisely, for every fixed real p>1/2,
    E[L^p] ~ c s^(p-1/2) [integral_0^infty
                    y^(p-3/2) phi(d-y) dy] / phi(d).        (9)
Proof: multiply the conditional mass expression by l^p. After using Pr(Y=l)~c l^(-3/2), the numerator of the conditional expectation is a Riemann sum at l/s=y. On epsilon<=y<=M the local CLT applies uniformly, and after division by s^(p-3/2) the sum tends to c times the displayed integral on that interval. Small l<epsilon s contributes O(epsilon^(p-1/2)) after the same division, using the local supremum bound and Pr(Y=l)<=C(1+l)^(-3/2); l=0 contributes zero. Large l>Ms contributes an arbitrarily small amount by the local estimate (5), which bounds its summands by a constant times l^(p-3/2) s^(-1) exp(-c_2(l/s-d)^2). This justifies letting epsilon decrease to zero and M increase to infinity. The denominator is asymptotic to phi(d)/s, proving (9). In particular E L is of order h^(1/4) even though L is tight, and E K~mu(q) E L by the square mean estimate E[K|L]=mu(q)L+O(1). The bounded-d window is not the whole critical regime: §7 completes the two remaining cases d->-infinity and d->+infinity, including the second positive-side transition at Delta of order sqrt(n log n).


## 7. Full moderate-deviation completion of the critical window

The bounded-\(d\) theorem above leaves open sequences with
\[
\Delta_n=n-a h,\qquad s_n=\sqrt{h v},\qquad d_n=\Delta_n/s_n,
\]
for which \(|d_n|\to\infty\), while \(h/n\to\gamma_c=1/a\). These sequences have a genuine two-sided asymmetry. On the negative side the terminal block remains in its heavy-tailed endpoint phase, with an exponentially cut off tail. On the positive side there are two competing contributions: a bounded terminal block accompanied by a collective upper deviation of the Borel--Tanner sum, and a terminal block of length close to the entire excess \(\Delta_n\), accompanied by a central Borel--Tanner sum. Their balance creates a second, logarithmically displaced transition.

Write
\[
q_\ell=b_\ell R^\ell,\quad B_*=\sum_{\ell\ge0}q_\ell,\quad
q_\ell\sim A\ell^{-3/2},\quad
c=\frac{A}{B_*}=\sqrt{\frac{\tau}{2\pi(1-\tau)}}=\sqrt{\frac{a}{2\pi}}.
\]
Let \(Y\) have law \(\Pr(Y=\ell)=q_\ell/B_*\). Let \(S_h=X_1+\cdots+X_h\) with the critical Boltzmann law from §3, and write \(p_h(k)=\Pr(S_h=k)\). Lagrange inversion gives the exact Borel--Tanner mass
\[
p_h(k)=e^{-h\tau}\frac{h(h+k)^{k-1}}{k!}R^k,\qquad k\ge0,
\]
where the factor \(h(h+k)^{k-1}\) is interpreted as \(1\) at \(k=0\). The exact conditional law is
\[
\Pr(L=\ell\mid S_h+L=n)
=\frac{q_\ell p_h(n-\ell)}
{\sum_{j=0}^nq_jp_h(n-j)}.
\]

For saddlepoint control, put \(K(\theta)=T(Re^\theta)-\tau\). If \(t=T(Re^\theta)\), then
\[
K'(\theta)=\frac{t}{1-t},\qquad K''(\theta)=\frac{t}{(1-t)^3},
\qquad \theta=\log(t/\tau)-t+\tau.
\]
The unique tilt making \(S_h\) have mean \(n\) is therefore
\[
t_n=\frac{n}{n+h},\qquad
\theta_n=\log(t_n/\tau)-t_n+\tau.
\]
Since \(h/n\to\gamma_c\), \(t_n\to\tau\) and
\[
\theta_n\sim\frac{\Delta_n}{h v}=\frac{\Delta_n}{s_n^2}.
\]

For \(x=k/h\), the Cramér rate function obtained from this tilt is explicit:
\[
I(x)=x\log\!\left(\frac{x(1+a)}{a(1+x)}\right)-x+\frac{a(1+x)}{1+a},
\qquad I'(x)=\log\!\left(\frac{x(1+a)}{a(1+x)}\right)-\frac{x}{1+x}+\tau,
\]
and
\[
I''(x)=\frac{1}{x(1+x)^2},\qquad I(a)=I'(a)=0,\qquad I''(a)=1/v.
\]
Stirling's formula applied to the exact Borel--Tanner mass gives the uniform local saddlepoint approximation
\[
p_h(k)=\frac{\exp(-hI(k/h))}{\sqrt{2\pi h\,v(k/h)}}(1+O(h^{-1}))
\]
when \(k/h\) stays in a compact subset of \((0,\infty)\), where \(v(x)=x(1+x)^2\). The centered tilted rate is \(J_n(x)=I(x)-I(x_n)-I'(x_n)(x-x_n)\), \(x_n=n/h\); its curvature is \(I''(x)\), which is bounded below by \(1/(2v)\) on the shrinking interval \(x\in[x_n-\Delta_n/(2h),x_n]\). This yields the stated \(1/4\) quadratic exponent.
A uniform estimate needed below follows directly from the exact Borel--Tanner mass and Stirling's formula. Uniformly for \(\theta\) in a fixed neighborhood of \(0\), the tilted local masses satisfy \(\sup_k p_{h,\theta}(k)\le C h^{-1/2}\), while the mass at the tilted mean is at least \(c_1h^{-1/2}\). If \(k/h\) stays in a fixed neighborhood of \(a\), the centered tilted rate function \(J_\theta\) has \(J_\theta(x_\theta)=J_\theta'(x_\theta)=0\) and \(J_\theta''(x)=1/v(x)\), where \(\theta(x)\) is the inverse of \(K'\) and \(v(x)=K''(\theta(x))\); thus \(v(x)\to v\) uniformly as the neighborhood shrinks to \(a\). Hence, for \(0\le\ell\le\Delta_n/2\) on the positive side,
\[
\frac{p_{h,\theta_n}(n-\ell)}{p_{h,\theta_n}(n)}
\le C\exp(-\ell^2/(4s_n^2)).
\]
The same uniform upper bound on tilted local masses gives a bounded ratio for every \(k\ge0\), which is the domination used on the negative side.

**Theorem 7.1 (negative moderate deviations).** Suppose \(\Delta_n<0\), \(d_n\to-\infty\), and \(h/n\to\gamma_c\). Define
\[
r_n=\frac1{|\theta_n|}\sim\frac{s_n^2}{|\Delta_n|}\longrightarrow\infty.
\]
Then \(\mathcal L(L\mid S_h+L=n)\) converges in total variation to \(\mathcal L(Y)\). Nevertheless, its high moments grow: for \(p>1/2\),
\[
\mathbb E[L^p\mid S_h+L=n]
\sim c\,\Gamma(p-\tfrac12)\,r_n^{p-1/2},
\]
while
\[
\mathbb E[L^{1/2}\mid S_h+L=n]\sim c\log r_n,
\qquad
\mathbb E[L^p\mid S_h+L=n]\longrightarrow\mathbb E[Y^p]
\quad(0\le p<1/2).
\]
More precisely, vaguely on \((0,\infty)\),
\[
\sqrt{r_n}\Pr(L/r_n\in dy\mid S_h+L=n)
\ \longrightarrow\ c\,y^{-3/2}e^{-y}\,dy.
\]

**Theorem 7.2 (positive two-saddle crossover).** Suppose \(\Delta_n>0\), \(d_n\to+\infty\), and \(h/n\to\gamma_c\). Set
\[
p_n=p_h(n),\qquad
\lambda_n=\frac{A\Delta_n^{-3/2}}{B_*p_n}
=\frac{c\Delta_n^{-3/2}}{p_n}.
\]
Then the convolution normalizer has the two-term asymptotic
\[
\sum_{\ell=0}^nq_\ell p_h(n-\ell)
\sim B_*p_n+A\Delta_n^{-3/2}
=B_*p_n(1+\lambda_n).
\]
For every fixed \(0<\varepsilon<1\), the two terms are separated by \(L\le\varepsilon\Delta_n\) and \(L>\varepsilon\Delta_n\):
\[
\Pr(L\le\varepsilon\Delta_n\mid S_h+L=n)
\sim\frac1{1+\lambda_n},\qquad
\Pr(L>\varepsilon\Delta_n\mid S_h+L=n)
\sim\frac{\lambda_n}{1+\lambda_n}.
\]
Conditioned on the first event, \(L\) converges in total variation to \(Y\). Conditioned on the second event,
\[
\frac{L-\Delta_n}{s_n}\ \Longrightarrow\ N(0,1).
\]
Thus \(\lambda_n\to0\) gives the endpoint law, \(\lambda_n\to\infty\) gives the Gaussian/macroscopic-block law, and \(\lambda_n\to\lambda\in(0,\infty)\) gives a genuine two-scale mixture with weights \(1/(1+\lambda)\) and \(\lambda/(1+\lambda)\).

The moment transition is also explicit. Put \(r_n=1/\theta_n\sim s_n^2/\Delta_n\). If \(0<p<1/2\), with \(\mu_p=\mathbb E[Y^p]<\infty\), then
\[
\mathbb E[L^p\mid S_h+L=n]
\sim\frac{\mu_p+\lambda_n\Delta_n^p}{1+\lambda_n}.
\]
At the borderline \(p=1/2\), the endpoint's logarithmic divergence and the macroscopic saddle both matter:
\[
\mathbb E[L^{1/2}\mid S_h+L=n]
\sim\frac{c\log r_n+\lambda_n\Delta_n^{1/2}}{1+\lambda_n}.
\]
For \(p>1/2\), the macroscopic saddle dominates the numerator:
\[
\mathbb E[L^p\mid S_h+L=n]
\sim\frac{\lambda_n}{1+\lambda_n}\Delta_n^p.
\]
The separate \(p=1/2\) formula is essential when \(d_n\to\infty\) very slowly: the endpoint term \(c\log r_n\) need not be negligible compared with \(\lambda_n\Delta_n^{1/2}\). This is another non-uniform-integrability effect, not a contradiction. In fact this borderline moment has its own earlier crossover. When \(d_n^2=O(\log\log s_n)\), one has \(\lambda_n\to0\), \(r_n\sim s_n/d_n\), and \(\lambda_n\Delta_n^{1/2}\sim\sqrt a\,e^{d_n^2/2}/d_n\). Balancing this against \(c\log r_n\sim\sqrt{a/(2\pi)}\log s_n\) gives
\[
d_n^2=2\log\log s_n+\log\log\log s_n-\log\pi+o(1).
\]
Thus the rare macroscopic branch can dominate \(\mathbb E\sqrt L\) while its probability still tends to zero; this precedes the mass crossover \(d_n^2\sim\log s_n\). More generally, for each fixed \(0<p<1/2\), balancing the two terms in the \(p\)-moment formula, \(\lambda_n\Delta_n^p=\mu_p\), gives the earlier moment crossover
\[
d_n^2=(1-2p)\log s_n+(3-2p)\log d_n-\log a+2\log\mu_p+o(1).
\]
At this scale \(\lambda_n\to0\) whenever \(p>0\): the \(p\)-moment can be bulk-dominated while the bulk probability is still vanishing. The case \(p=0\) is the actual mass crossover in Theorem 7.2; \(p=1/2\) is the logarithmic endpoint case above; and \(p>1/2\) is bulk-dominated already in the bounded-\(d\) critical window.

Together with the finite-\(d\) theorem in §6, Theorems 7.1--7.2 give a complete subsequential classification for every sequence with \(h/n\to\gamma_c\): from any subsequence one can extract a further subsequence on which \(d_n\) converges to a finite real number or tends to one of the two infinities; in the positive infinite case one can further extract \(\lambda_n\to\lambda\in[0,\infty]\). Thus no additional critical-density scaling regime is being silently omitted.

**Location and width of the second transition.** In the crossover regime \(\lambda_n\to\lambda\in(0,\infty)\), necessarily \(d_n=O(\sqrt{\log s_n})\). Exponential tilting and the local CLT give
\[
p_n\sim \frac{\phi(d_n)}{s_n},
\qquad
\lambda_n\sim
\sqrt a\,s_n^{-1/2}d_n^{-3/2}e^{d_n^2/2}.
\]
Consequently,
\[
d_n^2=\log s_n+3\log d_n-\log a+2\log\lambda+o(1).
\]
Since \(s_n\sim\sqrt n/(1-\tau)\), the leading location is
\[
\Delta_n\sim\frac{\sqrt{n\log n}}{\sqrt2(1-\tau)}.
\]
For \(q=1\), the existing numerical value \(\tau\approx0.40352331\) gives the illustrative leading constant \(1/(\sqrt2(1-\tau))\approx1.18547\). The exact centering and the \(3\log d_n\) correction above, rather than this decimal, specify the crossover.

**Proof.** The exact conditional convolution is displayed above. Exponential tilting at \(\theta_n\) writes
\[
\frac{p_h(n-\ell)}{p_h(n)}
=e^{\theta_n\ell}
\frac{p_{h,\theta_n}(n-\ell)}{p_{h,\theta_n}(n)},
\]
where the tilted sum has mean \(n\), variance \(hK''(\theta_n)\sim s_n^2\), a local central limit theorem, and a uniformly bounded ratio of its local masses to the mass at its mean.

If \(\Delta_n<0\), then \(\theta_n<0\). For each fixed \(\ell\), the local-mass ratio tends to \(1\), and it is uniformly bounded. Since \(\sum q_\ell=B_*<\infty\), dominated convergence gives the denominator \(B_*p_n(1+o(1))\) and total-variation convergence to \(Y\). On the moment scale \(\ell=O(r_n)\), one has \(r_n/s_n\to0\), so the local-mass ratio is uniformly \(1+o(1)\) and the remaining factor is \(e^{-\ell/r_n}\). The regularly varying sum
\[
\sum_{\ell\ge1}\ell^{p-3/2}e^{-\ell/r_n}
\sim \Gamma(p-\tfrac12)r_n^{p-1/2}
\]
gives the \(p>1/2\) moment formula; the borderline harmonic sum gives \(c\log r_n\), and summability gives the \(p<1/2\) limit. The vague limit follows from the same Riemann sum.

If \(\Delta_n>0\), there are two separated saddle regions. For bounded \(\ell\), \(p_h(n-\ell)/p_n\to1\), and summability of \(q_\ell\) gives the endpoint contribution \(B_*p_n\). In the central region \(\ell=\Delta_n+O(s_n)\), the Borel--Tanner local CLT gives
\[
p_h(n-\ell)=s_n^{-1}
\phi((\Delta_n-\ell)/s_n)(1+o(1)),
\qquad
q_\ell=A\Delta_n^{-3/2}(1+o(1)).
\]
Summing over this region gives \(A\Delta_n^{-3/2}\), and its normalized profile is Gaussian. For the endpoint range, take \(\ell\le r_n\), where \(r_n=1/\theta_n\sim s_n^2/\Delta_n\). The tilted local-mass ratio is bounded there by a constant, and for each fixed \(\ell\) it tends to \(1\); summability of \(q_\ell\) therefore gives \(B_*p_n(1+o(1))\). For \(r_n\le\ell\le\Delta_n/2\), the local saddlepoint bound under the \(\theta_n\)-tilt is
\[
\frac{p_h(n-\ell)}{p_n}
\le C\exp\!\left(\ell/r_n-\ell^2/(4s_n^2)\right).
\]
Using \(q_\ell\le C\ell^{-3/2}\) and dyadic blocks, the intermediate sum divided by \(p_n\) is at most
\[
C r_n^{-1/2}d_n^{-3}\exp(7d_n^2/16).
\]
This is \(o(1)\) when \(\lambda_n\) is bounded above; when \(\lambda_n\) is bounded below, the exact saddlepoint rate gives the intermediate contribution divided by \(\Delta_n^{-3/2}\) as \(O(d_n^{-1}\exp(-d_n^2/16+o(d_n^2)))=o(1)\). These two subsequence cases cover arbitrary \(\lambda_n\). For \(\ell\ge\Delta_n/2\), \(q_\ell\le C\Delta_n^{-3/2}\); outside \(|\ell-\Delta_n|\le Ms_n\), the contribution is bounded by \(C\Delta_n^{-3/2}\Pr(|S_h-ha|>Ms_n)\). In the central window, the local CLT and \(q_\ell\sim A\Delta_n^{-3/2}\) give \(A\Delta_n^{-3/2}\Pr(|Z|\le M)(1+o(1))\), \(Z\sim N(0,1)\); let \(M\to\infty\).This proves the two-term normalizer and the two-scale conditional law. Applying the same split after multiplying by \(\ell^p\) gives the moment formulas: the endpoint moment is summable exactly for \(p<1/2\), while the central saddle contributes \(A\Delta_n^{p-3/2}\).

Finally, in the balanced regime \(\lambda_n\asymp1\), the displayed two-term balance forces \(d_n^2=\log s_n+O(\log\log s_n)\). The saddlepoint rate expansion is then
\[
hI(a+\Delta_n/h)=d_n^2/2+O(d_n^3/\sqrt h)
=d_n^2/2+o(1),
\]
and the tilted local CLT yields \(p_n\sim\phi(d_n)/s_n\). Substituting \(c=\sqrt{a/(2\pi)}\) gives the stated \(\lambda_n\) and transition location. \(\square\)

**Literature boundary and novelty classification.** The competition between a collective Gaussian deviation and a one-big-jump contribution, including logarithmically displaced transition scales, is classical Nagaev/Rozovskii territory; it is not claimed here as a new general probability principle. Berger, Birkner and Yuan, *Collective vs. individual behaviour for sums of i.i.d. random variables: appearance of the one-big-jump phenomenon*, Annales de la Faculté des Sciences de Toulouse 33(5) (2024), 1413–1485, DOI [10.5802/afst.1802](https://doi.org/10.5802/afst.1802), treat integral and local deviations and conditional largest-summand behavior for i.i.d. sums in stable domains of attraction. Their setup is not the present one-heavy-terminal-component/Borel--Tanner convolution. The contribution claimed here is the exact Naples terminal-block specialization: its Borel--Tanner saddlepoint, the explicit \(A/B_*\) constant, the negative-side truncated-tail law, and the positive two-scale local conditional mixture. This is an author-level companion theorem; independent mathematical review and a bounded comparison against the precise local-convolution literature remain required. It does not increment the count of original Naples problems.


## 8. Typical word versus mean antichain size

For uniform words and any h/n->gamma>0 finite, x_n=t_n exp(-t_n) tends to x_0<1/e, even if x_0 is beyond the singularity R of B. Replace Y with the Boltzmann law from U (Section 2), which has exponential tails at x_0<1/e. The same saddlepoint convolution argument in Section 5 proves that the terminal length in a uniform word converges in total variation to the U-Boltzmann distribution at x_0, with uniform exponential tails. Conditional on l its terminal word is uniform on [l]^l. By the fixed-word theorem the random minimum count M(a) therefore converges in distribution to M(A_L), where L has this limiting law and A_L is a uniform square word of length L. It is finite almost surely for every positive gamma.

At q=1, on the other hand, the expected minimum count is W_{n,h}(1)/(n+h)^n. Let tau,R,A,B_* be the q=1 constants. For gamma>gamma_c, (7) gives the finite limit (1-t_0) B(x_0,1). In the critical window, compare (8) with the same local limit for C^h alone (or its exact coefficient): the limit is (1-tau) B_*. These are also the means of the limiting random variable, by its U-Boltzmann law. For 0<=gamma<gamma_c, Stirling applied to (6), with g=h/n, yields
    E M(a) ~ sqrt(2 pi) A (1-ga)^(-3/2) n^(-1)
              [exp(g tau-1)/((1+g) R)]^n.                  (10)
The exponential base is strictly larger than one below gamma_c: its log is g tau-1-log R-log(1+g), has derivative tau-1/(1+g)<0 there, and equals zero at gamma_c. For 0<gamma<gamma_c the typical word still has a finite limiting minimum count in distribution, but that limiting random variable has infinite mean, since the nonnegative series B(x_0,1) diverges for x_0>R. Thus the exponential growth of the mean and the macroscopic terminal block occur in the size-biased minimal-pair ensemble rather than for typical uniform words.

At q=1 the numerical estimates tau=0.40352331036 and R=0.26953842151 from the square theorem give gamma_c about 1.47817158, or total spaces/cars ratio about 2.47817158. Exact constants are the implicit ODE ones; numerical values are not certified.

## 9. Diagnostics and scope

The standard-library [rectangular checker](../sims/naples_rectangular79.py) independently enumerates every canonical nearest-free outcome and globally Pareto-filters budgets, with no reverse-threshold theorem in its literal side. For \(n\le5\), \(\max(n,1)\le m\le8\) it compares the complete sets of (minimal vector, actual final holes) against the fixed-word reduction, and weighted counts at \(q=0,1,2,3,7\) against (2). Local PASS: 70,684 exhaustive words, 78,131 minima, plus 2,000 seeded random words with up to 10 cars and up to 8 extra spots. Finite tests are diagnostics, not the proof.

The new [moderate-deviation diagnostic](../sims/naples_moderate79.py) uses the exact integer square coefficients from naples_aggregate79.scalar_counts and Borel--Tanner log masses. Its \(q_\ell\) tail and \(\tau\) are numerically extrapolated, so it is explicitly not a proof or a certified interval. At \(h=5000\), \(d\approx3.502\), it reports \(\lambda\approx4.498\), observed \(L\le\Delta/2\) mass \(0.287\) versus the limiting endpoint prediction \(0.182\), observed \(|L-\Delta|\le2s\) mass \(0.744\) versus \(0.781\), and mean \(241\) versus leading prediction \(279\). The finite-size discrepancy, especially in the intermediate region, is retained rather than presented as a PASS.

The reconstructed Lean 4.36.0-rc2 toolchain compiles [NaplesModerate79.lean](../sims/NaplesModerate79.lean). It checks the exact adjacent-degree Borel--Tanner coefficient ratio by cross multiplication; #print axioms reports only propext. This certificate does not formalize Lagrange inversion, the local CLT, the two-saddle decomposition, or the asymptotic theorem. The analytic proof remains a paper proof, and independent review is still required.

Bounded literature comparison (2026-12-07): [Connecting k-Naples Parking Functions and Obstructed Parking Functions via Involutions, EJC 29(3) P3.8](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v29i3p8) studies rectangular streets for fixed \(k\) and contained \(k\)-Naples words; [Pullback parking functions, arXiv:2503.17256](https://arxiv.org/abs/2503.17256) includes rectangular \(k\)-Naples enumeration; Ferrari--Verciani [arXiv:2610.20267](https://arxiv.org/abs/2610.20267) asks the componentwise minimal \(\rho\)-strategy problem. The general Gaussian/one-big-jump competition and logarithmically displaced crossover are classical Nagaev/Rozovskii phenomena, not claimed as new here; Berger, Birkner and Yuan, [Collective vs. individual behaviour for sums of i.i.d. random variables](https://doi.org/10.5802/afst.1802), Ann. Fac. Sci. Toulouse 33(5) (2024), 1413--1485, treat local/integral deviations and conditional largest-summand behavior in a different i.i.d. heavy-tail setting. The present priority claim is restricted to the exact fixed-word terminal-antichain reduction, weighted aggregate minimal-pair formula, and the Naples-specific Borel--Tanner/terminal-block conditional constants and two-scale law. A precise local-convolution comparison and independent mathematical review remain open; this companion does not add an original-problem solution count.
