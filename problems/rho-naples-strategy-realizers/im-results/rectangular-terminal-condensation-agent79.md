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
Proof: multiply the conditional mass expression by l^p. After using Pr(Y=l)~c l^(-3/2), the numerator of the conditional expectation is a Riemann sum at l/s=y. On epsilon<=y<=M the local CLT applies uniformly, and after division by s^(p-3/2) the sum tends to c times the displayed integral on that interval. Small l<epsilon s contributes O(epsilon^(p-1/2)) after the same division, using the local supremum bound and Pr(Y=l)<=C(1+l)^(-3/2); l=0 contributes zero. Large l>Ms contributes an arbitrarily small amount by the local estimate (5), which bounds its summands by a constant times l^(p-3/2) s^(-1) exp(-c_2(l/s-d)^2). This justifies letting epsilon decrease to zero and M increase to infinity. The denominator is asymptotic to phi(d)/s, proving (9). In particular E L is of order h^(1/4) even though L is tight, and E K~mu(q) E L by the square mean estimate E[K|L]=mu(q)L+O(1). There is no claim here that every sequence with h/n->gamma_c falls into the bounded-d window; outside it different moderate-deviation crossover scales may occur.

## 7. Typical word versus mean antichain size

For uniform words and any h/n->gamma>0 finite, x_n=t_n exp(-t_n) tends to x_0<1/e, even if x_0 is beyond the singularity R of B. Replace Y with the Boltzmann law from U (Section 2), which has exponential tails at x_0<1/e. The same saddlepoint convolution argument in Section 5 proves that the terminal length in a uniform word converges in total variation to the U-Boltzmann distribution at x_0, with uniform exponential tails. Conditional on l its terminal word is uniform on [l]^l. By the fixed-word theorem the random minimum count M(a) therefore converges in distribution to M(A_L), where L has this limiting law and A_L is a uniform square word of length L. It is finite almost surely for every positive gamma.

At q=1, on the other hand, the expected minimum count is W_{n,h}(1)/(n+h)^n. Let tau,R,A,B_* be the q=1 constants. For gamma>gamma_c, (7) gives the finite limit (1-t_0) B(x_0,1). In the critical window, compare (8) with the same local limit for C^h alone (or its exact coefficient): the limit is (1-tau) B_*. These are also the means of the limiting random variable, by its U-Boltzmann law. For 0<=gamma<gamma_c, Stirling applied to (6), with g=h/n, yields
    E M(a) ~ sqrt(2 pi) A (1-ga)^(-3/2) n^(-1)
              [exp(g tau-1)/((1+g) R)]^n.                  (10)
The exponential base is strictly larger than one below gamma_c: its log is g tau-1-log R-log(1+g), has derivative tau-1/(1+g)<0 there, and equals zero at gamma_c. For 0<gamma<gamma_c the typical word still has a finite limiting minimum count in distribution, but that limiting random variable has infinite mean, since the nonnegative series B(x_0,1) diverges for x_0>R. Thus the exponential growth of the mean and the macroscopic terminal block occur in the size-biased minimal-pair ensemble rather than for typical uniform words.

At q=1 the numerical estimates tau=0.40352331036 and R=0.26953842151 from the square theorem give gamma_c about 1.47817158, or total spaces/cars ratio about 2.47817158. Exact constants are the implicit ODE ones; numerical values are not certified.

## 8. Diagnostics and scope

The standard-library [rectangular checker](../sims/naples_rectangular79.py) independently enumerates every canonical nearest-free outcome and globally Pareto-filters budgets, with no reverse-threshold theorem in its literal side. For n<=5, max(n,1)<=m<=8 it compares the complete sets of (minimal vector, actual final holes) against the fixed-word reduction, and weighted counts at q=0,1,2,3,7 against (2). Local PASS: 70,684 exhaustive words, 78,131 minima, plus 2,000 seeded random words with up to 10 cars and up to 8 extra spots. Finite tests are diagnostics, not the proof. The analytic asymptotic regimes are proved above. No new local Lean verification: the supplied split archive does not reconstruct a valid ZIP (previous checkpoints).

Bounded literature comparison (2026-12-07): [Connecting k-Naples Parking Functions and Obstructed Parking Functions via Involutions, EJC 29(3) P3.8](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v29i3p8) already studies rectangular streets for fixed k and contained k-Naples words; [Pullback parking functions, arXiv:2503.17256](https://arxiv.org/abs/2503.17256) includes rectangular k-Naples enumeration. Ferrari–Verciani [arXiv:2610.20267](https://arxiv.org/abs/2610.20267) asks the componentwise minimal rho-strategy problem. The scoped search did not identify this fixed-word terminal antichain isomorphism, weighted aggregate minimal-pair formula, or its size-bias condensation transition. The classical queue, block enumeration, tree EGF, local CLT and exponential tilting are standard ingredients, not novelty claims. Independent review and stronger priority assessment remain open.
