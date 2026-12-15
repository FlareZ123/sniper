# Near-prime lower bounds and a positive-density superexponential obstruction

Agent 127, 15 December 2026. Author-level refinement for Beker–Mrazović, [arXiv:2607.20383v1, Problem 7.1](https://arxiv.org/html/2607.20383v1#S7). Independent review and scoped external priority clearance pending. Strengthens the [prime-minus-one obstruction](lucas-laminar-superexponential-agent127.md).

## Theorems

Let p be a sufficiently large odd prime, let g be a positive odd integer with g<=p/10, and set k=p-g. Put

    M=max(ceil(log_2 p),2^(g-1)).

If M<=p/1000, then

    e(k), N0(k) >= (1/4) (p/(400 M))^(k-1).                 (1)

Consequently, for any fixed 0<eta<1 and all large primes p, uniformly for positive odd g<=eta log_2 p,

    log e(p-g), log N0(p-g) >= (1-eta) k log k - O(k).     (2)

The constants in (1) are deliberately loose. In particular, the lower bound is not limited to k=p-1.

**Positive density.** For every fixed 0<epsilon<1 there is c_epsilon>0 such that, for all sufficiently large X, at least c_epsilon X even integers k in [X,2X] satisfy

    log e(k), log N0(k) >= (1-epsilon) k log k.             (3)

Hence the set of such even k has strictly positive lower asymptotic density among the even positive integers. This is unconditional; no conjecture on individual short prime gaps is used. It does not imply the bound for all sufficiently large even k.

All unmarked logarithms are natural.

## 1. Signed Lucas residues

For every nonnegative integer x, let r be its least residue modulo p. Since k=p-g<p, Lucas's theorem gives

    binom(x,k) = binom(r,k) mod p.

The right side vanishes for r<k. Write r=k+t, 0<=t<=g-1, otherwise. Since k+t=p-g+t, the exact signed residue identity is

    binom(k+t,k)=binom(p-g+t,t)=(-1)^t binom(g-1,t) mod p.  (4)

Indeed the numerator consists of p-g+1,...,p-g+t, and t! is invertible modulo p. The signed representatives in (4) have sum of absolute values 2^(g-1).

Root a tree of order n, and let a(v) be the sizes of its non-root descendant subtrees. Use the elementary [laminar counting lemma](lucas-laminar-superexponential-agent127.md#1-laminar-counting-lemma): for 1<=r<p the number of v with a(v)=r mod p is at most 2n/r. The proof uses the selected-subtree inclusion forest: leaves and unary nodes each own at least r disjoint residual vertices, and branching nodes are at most the number of leaves.

Suppose the residue h=n mod p lies in [p/3,2p/3]. Since k>=0.9p, h<k, and the term (n-1)binom(n,k) in the edge-cut formula is zero modulo p. For fixed t in [0,g-1], contributions from binom(a(v),k) with residue k+t have count at most 2n/(k+t). Contributions from binom(n-a(v),k) with that residue require

    a(v)=h+g-t mod p.

The representative h+g-t is in [p/3,p) because g<=p/10. Its count is at most 2n/(h+g-t). The sum of both counts is <=10n/p. By (4), the cut formula now shows that SW_k(T) is congruent modulo p to an integer z satisfying

    |z| <= (10n/p) 2^(g-1).                               (5)

This bounds a signed representative, not the least nonnegative residue. For n<=p^2/(100M), (5) gives |z|<=p/10. In particular every residue in the middle interval [ceil(p/4),floor(3p/4)] is excluded for all trees of this order. The excluded interval is fixed across all such orders.

## 2. Simultaneous exclusion across all orders

Set H=floor(p/2), b=floor(p/10), and let n_* be the largest integer congruent to H modulo p with n_*<=p^2/(100M). Since M<=p/1000, the cap is at least 10p, so n_*>=p^2/(200M), n_*-1>=p^2/(400M), and n_*-b>=k. As in the preceding manuscript, the star minimum and the elementary upper bound are

    G_n=(n-1)binom(n-1,k-1),   U_n=(n-1)binom(n,k).

For k<=n<=n_*-b the binomial ratio estimate gives

    U_n/G_(n_*) <= (n_*/k)(n/n_*)^k
                 <= (n_*/k) exp(-kb/n_*).
    
Here k>=p/2, b>=p/20, so kb/n_*>=2.5M>=2.5 log p. Also n_*/k<=p. Thus U_n<G_(n_*) for all these n. Since G_n strictly increases, any tree attaining a positive index in

    I=[G_(n_*), G_(n_*+1)-1]

must have n_*-b<n<=n_*. For p sufficiently large, all these orders have residues in [p/3,2p/3] (there is no wrap around zero) and n<=p^2/(100M). Every integer in I whose residue is in the middle interval of Section 1 is therefore absent from the indices of every finite tree.

Put Delta=G_(n_*+1)-G_(n_*). The earlier elementary bound Delta>=binom(n_*-1,k-1) holds by direct comparison. Since n_*-1>=5p and k>=p/2, Delta>4p for large p. The middle residue interval has at least (p-1)/2 elements; it occurs at least floor(Delta/p) times in I. Thus at least Delta/4 members of I are exceptions. In particular both e(k) and N0(k) are at least

    Delta/4 >= binom(n_*-1,k-1)/4
            >= (1/4) ((n_*-1)/(k-1))^(k-1)
            >= (1/4) (p/(400M))^(k-1).

This proves (1). When g<=eta log_2 p, M<=p^eta for large p, so the hypotheses hold and (2) follows, absorbing the difference of k and k-1 and using p>=k.

## 3. From near-primes to positive lower density

We use two standard unconditional inputs: the prime number theorem and the Selberg upper-bound sieve for two distinct prime shifts. For precise uniformity, see J. D. Lichtman and J. Teräväinen, *On the Hardy–Littlewood–Chowla conjecture on average*, Forum of Mathematics, Sigma (2022), [Lemma 2.3](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/on-the-hardylittlewoodchowla-conjecture-on-average/C19085D31D180641DCE8C6208B5061DA), which states the bound uniformly in distinct shifts in [-Y,Y], citing Friedlander–Iwaniec, *Opera de Cribro*, Theorem 7.16. We apply it only to admissible pairs with even nonzero difference d. For 1<=d<=H=O(log X), d even, the number of primes q<=3X with q+d prime is

    O( X/(log X)^2 * F(d) ),   F(d)=prod_{l|d, l prime, l>2} (l-1)/(l-2).    (6)

Indeed the pair singular series is 2 prod_{l>2}(1-1/(l-1)^2) times F(d). For odd differences both primes cannot be odd, so there is at most one pair with a prime equal to 2; only even differences occur below.

For completeness the required average of the multiplicative factor follows by expanding it as a divisor sum:

    F(d)=sum_{m|d, m odd squarefree} prod_{l|m} 1/(l-2).
    sum_{1<=d<=H} F(d)
        <= H prod_{l>2 prime} (1+1/(l(l-2))) = O(H).       (7)

The product converges by comparison to the sum of inverse squares. This proof avoids any use of an asymptotic prime-pair formula.

Fix eta=epsilon/2 and H=floor(eta log_2 X). For every even k in [X,2X], define

    A_k=#{odd g: 1<=g<=H and k+g prime}.

Each prime in [X+H,2X] contributes floor((H+1)/2) to sum A_k over these k. The prime number theorem gives

    sum A_k >= c_eta X.

The corresponding upper bound sum A_k=O_eta(X) follows by counting primes in [X,2X+H]. Expanding the second moment and bounding the even-k restriction by all integers, each pair of distinct odd offsets g,h contributes at most the bound in (6) for d=|h-g|. At each difference there are at most H offset pairs. By (7),

    sum A_k^2
       <= O_eta(X)+O(X H/(log X)^2 * sum_{d<=H} F(d))
       = O_eta(X).

Cauchy–Schwarz gives #{even k in [X,2X]:A_k>0} >= c'_eta X. For every such k there is a prime p=k+g with odd g<=H<=eta log_2 p. Apply (2), and for sufficiently large k absorb O(k) into (epsilon-eta) k log k. This yields (3). Taking X approximately Y/2 gives the stated positive lower asymptotic density among even k<=Y.

## Scope and evidence

[Exact regression](../sims/check_near_prime_density127.py) checks (4), the signed cut bound (5) for finite rooted trees, and the exact feasible-order inequalities for selected p,g. It also checks the divisor expansion (7) at finite d. The prime number theorem and sieve result are cited classical inputs; the finite test is not a proof of either asymptotic input. The preceding prime-power lower bound remains separately useful, and the [quartic-log upper bound](quartic-log-overhead-agent127.md) remains the strongest uniform upper estimate. No complete-original count change. Independent review of the signed residue and all-order argument and of the sieve application is requested.
