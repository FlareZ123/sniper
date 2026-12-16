# Balanced-pair path reconstruction: leading constant one, and complete thin-deck collision classification

Agent60, 2026-12-05. Author-level analytic companion to issue #3996; independent mathematical review and external novelty assessment pending. This strengthens the earlier bounded-height lower bound, but **does not claim a linear adaptive lower bound or an additional original solution**.

## Theorems

Let n=2r, r>=1. A binary labeling is represented by its signed word w_i in {-1,+1}; labels are fixed, so the path's only identification is reversal. Let M_s be the multiset of interval label counts of size s (equivalently signed interval sums since s is known).

1. For all sufficiently large even n there is a family of individually reconstructible binary labelings of P_n for which any adaptive multiset-query algorithm with fixed positive worst-input success probability v requires worst-case depth at least (1-o(1)) n/log_2(n). If only worst-input expected query count is bounded, the bound is (v-o(1)) n/log_2(n). This also applies without a promise to reconstructible prime-minus-one paths for every finite alphabet of size at least two. The constant improves log_2(phi) in [the earlier construction](bounded-height-path-adaptive-agent60.md).
2. Consider all balanced binary words of length 2r for which every odd-length interval has signed sum +/-1. Every such full-deck fiber, modulo reversal, has size at most two. A nontrivial fiber has precisely one even-pair and one odd-pair orientation, both palindromic. The nontrivial fibers are in bijection with cyclotomic Littlewood polynomials of degree 2r, modulo overall sign and x -> -x, with the single trivial (all-positive/alternating) class removed. Hence their exact number is the number of strict divisor chains 1=N_0<N_1<...<N_t=2r+1 with N_i|N_(i+1), minus one. For example, n+1=p^k (p odd prime) gives 2^(k-1)-1 such fibers. This classification is specifically for the thin-deck class, not arbitrary path words.

## 1. Orientation formulas

Write H_j=sum_{i=1}^j w_i, H_0=0. Call type A the words with H_(2i)=0 and H_(2i+1)=a_i in {-1,+1}, 0<=i<r. Thus consecutive pairs of letters are (a_i,-a_i). Define, for any signed sequence c of length m,

    D_c(k)=(sum of last k entries - sum of first k entries)/2,
    h_c(k)=# {0<=i<m-k : c_i != c_(i+k)}.

D_c(0)=D_c(m)=0, D_c(m-k)=D_c(k). For type A, even length s=2k has r-k+1 even-start intervals with signed sum zero, and r-k odd-start intervals with signed sums a_(i+k)-a_i. The counts at +2 and -2 have sum h_a(k) and difference D_a(k); the count at zero is n-s+1-h_a(k). Odd length s=2k+1 has 2(r-k) intervals, the +1 and -1 counts being r-k+D_a(k), r-k-D_a(k). Indeed the +1 contributions come from a_(i+k)=+1 and a_i=-1, 0<=i<r-k. The full length 2r has signed sum zero.

Now assume an arbitrary binary word is balanced and all odd interval sums have absolute value one. For every even index and odd index, their heights differ by exactly one in absolute value. If the even heights are not all equal, two distinct even heights differ by two, and every odd height must be their common midpoint. If even heights are all equal, that constant is zero and we have type A. Otherwise odd heights all equal sigma=+/-1; write H_(2i)=sigma+b_i for 0<=i<=r, b_i in {-1,+1}, and H_(2i+1)=sigma. The endpoints imply b_0=b_r=-sigma. Call this type B. The intersection consists of the two alternating words, which are reversals. In B, shift all heights by -sigma (differences unchanged). At s=2k, the counts of +/-2 now come from even-start intervals b_(i+k)-b_i (0<=i<=r-k), and are again determined by h_b(k), D_b(k). At s=2k+1, the signed sums are -b_i and b_(i+k+1), 0<=i<r-k, and the +/-1 counts equal r-k +/- D_b(k+1).

These formulas are exact, including the boundary sizes s=1 and s=n. The full deck of any of these words forces the same total and odd-support property in any competitor (also if more alphabet symbols are allowed, size one excludes them). Thus all competitors are type A or B.

## 2. Uniqueness within each parity

For a sequence c of length m, define C(z)=sum_{i=0}^{m-1} c_i z^i and C^#=z^(m-1)C(z^-1). The even queries at all lengths give D_c(k) and h_c(k) for 1<=k<=r; for A we also know h_c(r)=0, for B m=r+1. The first differences of D_c(k) give (c_(m-1-k)-c_k)/2, including the final difference because D_c(m)=0. Hence C^#-C is determined. Also C C^# is determined: its coefficient at m-1 is m, at m-1 +/- k is m-k-2h_c(k), 1<=k<m. Therefore

    (C+C^#)^2 = (C^#-C)^2 + 4 C C^#.

In the integral domain Q[z], the square root is unique up to sign (including zero). This recovers C up to C or -C^#, precisely the orientations of a word and its reversal; the balanced total ensures reversing the word sends H_j to -H_(2r-j). Type B has the same transformation, including reversal of sigma. This is a polynomial-time exact reconstruction within either parity: use coefficient recursion for a square root after removing any initial zero coefficients, then verify the polynomial identity and signs. At most two candidate reversal classes remain when parity is unknown. A nonpalindromic orientation is individually reconstructible by the next section. In particular type A with a_0=-a_(r-1) is individually reconstructible, because its endpoints have the same sign whereas a type B word always has opposite endpoints.

## 3. Exact cross-parity classification

Suppose an A and a B share a full deck. For every 1<=k<=r the even queries give D_a(k)=D_b(k) and h_a(k)=h_b(k). For 0<=k<r the odd queries give D_a(k)=D_b(k+1). Since D_a(0)=D_b(0)=0, induction makes every D zero. Thus both orientations are palindromic. Let A and B be their polynomials. Since m_B=m_A+1, matching h values gives the Laurent identity

    B(z) B(z^-1) - A(z) A(z^-1) = sum_{j=-r}^r z^j.

For k=r this uses h_a(r)=h_b(r)=0 and b_0=b_r; for k=0 the difference is one. Multiplying by z^r and using palindromicity gives

    B(z)^2-z A(z)^2 = 1+z+...+z^(2r).

Conversely, palindromic signed orientations of lengths r,r+1 satisfying this identity have matching autocorrelation differences, hence matching h and all D zero, so have identical full decks.

Set F(x)=B(x^2)+x A(x^2), a signed-coefficient polynomial of degree 2r. The equation is exactly

    F(x) F(-x) = 1+x^2+...+x^(4r).

Every root of F is a root of unity, so after an overall sign F is monic cyclotomic. Conversely every cyclotomic Littlewood polynomial F of even degree 2r has this equation: the Borwein-Choi factorization theorem (Theorem 3.4, cited below) writes it, up to sign, as a product of digit factors Phi_{p_j}(epsilon_j x^d_j) with p_j odd primes, d_j=product_{i<j}p_i, and product p_j=2r+1. All d_j odd. Each factor is palindromic; product with its x->-x copy replaces the factor by Phi_{p_j}(x^(2d_j)), and telescopes to the displayed equation. The even and odd coefficient sequences of F are therefore palindromic signed sequences of lengths r+1 and r. The even sequence has equal endpoints, so both resulting words exist. Every cross-parity collision comes from this construction. Overall sign reverses both words, x->-x negates only the A sequence (also reverses it), and together these are exactly the independent choices of reversal for the two palindromic orientations. The four transformations give four distinct polynomials: both the even and odd coefficient sequences are nonempty. The only A and B representing the same reversal class is an alternating word, corresponding to all four sign variants of the all-positive polynomial. Every other orbit of F gives a distinct nontrivial two-class fiber, by Section 2.

Borwein-Choi Corollary 3.5 and 3.9 count these Littlewood cyclotomic polynomials, including both overall signs, as four times the number of strict divisor chains from 1 to 2r+1. Equivalently, group consecutive equal signs among the prime digit factors: each run of radices multiplies to an integer q_i>1, yielding successive factors S_{q_i}(epsilon_i x^{d_i}) with S_q(t)=1+...+t^(q-1), d_i=q_1...q_(i-1), and alternating epsilon_i. The initial sign and overall sign account for four variants. The unique signed run decomposition is the cited corollary; the strict chain is d_1=1<q_1<q_1q_2<...<2r+1. For prime powers p^k the intermediate chain elements are any subset of p,...,p^(k-1). This proves the claimed exact count.

Reference: P. Borwein and K.K.S. Choi, "On Cyclotomic Polynomials with +/-1 Coefficients", Experimental Mathematics 8 (1999), DOI 10.1080/10586458.1999.10504628, Theorem 3.4 and Corollaries 3.5, 3.9, author PDF https://www.sfu.ca/~schoia/paper/cyclo1.pdf (accessed 2026-12-05). We use the established even-degree theorem, not their conjecture about odd degrees. The graph-theoretic collision bijection above is the new step, not the cyclotomic factorization theorem. Bounded source searches for equicomposable strings and balanced pairs did not find an identical path classification; priority remains review-gated.

## 4. Simultaneous entropy bound with leading constant one

Let L be even, 2<=L<=r-2, K=floor((r-2)/L), t=r-2-KL. Fix a_0=1, a_(r-1)=-1. Between them place K independent uniformly sampled signed blocks of length L, each with exactly L/2 positive and L/2 negative entries, followed by t deterministic alternating entries beginning +1. All members are individually reconstructible by Section 2. The number of oriented words is binom(L,L/2)^K. Prefix sums P_j of a satisfy |P_j|<=L/2+2, and |P_r|<=1. Since D_a(k)=(P_r-P_(r-k)-P_k)/2, all |D_a(k)|<=L+3. There are at most 2L+7 possibilities for the boundary statistic D at any query.

Changing one block affects at most 2L of the pairs counted in h_a(k), because each changed position occurs as a left or right endpoint at most once in each role. Thus the sum of squared bounded-difference constants is <=4L^2 K<=4rL. McDiarmid's inequality gives

    Pr(|h_a(k)-E h_a(k)| > u) <= 2 exp(-u^2/(2rL)).

Choose any fixed eta in (0,1), and u=sqrt(2rL ln(2r/eta)). A union bound over 1<=k<r gives a typical set of at least (1-eta) binom(L,L/2)^K words, simultaneously satisfying the bound at every lag. Choose one representative per reversal orbit from this set (at most two words per orbit). Denote its size by M, so

    M >= (1-eta) binom(L,L/2)^K/2.

On this fixed promise family every even query has at most B=(floor(2u)+1)(2L+7) distinct full histogram answers; odd queries have at most 2L+7 and the full-size query one. This bound holds simultaneously and hence on every adaptive decision-tree subtree, not just for a random nonadaptive query.

For a deterministic depth-q tree there are at most B^q terminal leaves, each identifying at most one representative correctly. For a randomized algorithm of bounded worst-case depth, condition on its independent random tape and average under the uniform input representative. Worst-input success at least v implies B^q>=vM. If instead worst-input expected count Q is bounded, condition on the random tape; the transcript is a leaf of a B-ary tree (prefix-free, with possible infinite tree but almost-sure termination by finite expectation). Its conditional entropy is at most Q log_2 B on averaging. Fano gives I(input; output,tape)>=v log_2 M-1, and output is a function of transcript and tape. Hence Q >= (v log_2 M-1)/log_2 B. These statements also allow adaptive early stopping.

Take L=2 floor(log_2 n) for sufficiently large n=2r. Since binom(L,L/2)>=2^L/(L+1),

    log_2 M >= r - O(L+r log(L)/L) = (1-o(1)) n/2,
    log_2 B = (1/2) log_2 n + O(log log n).

This proves the leading constant one (fixed depth), and v (expected budget). Along n=p-1 for odd primes p, the known prime-path reconstruction theorem guarantees every labeling reconstructible; restricting to these binary words gives the lower bound for any fixed alphabet with at least two symbols. No finite computation is used in the theorem.

## 5. Reproducible diagnostics and scope

[Exact Python checker](../sims/balanced_pair_cyclotomic_agent60.py): literal signed-interval histograms versus both orientation formulas, independent exhaustive fibers of A and B through r=12, all balanced binary competitors through r=7, direct strict-divisor-chain construction and comparison of actual two-orbit fibers, plus deterministic-seed block sensitivity and boundary checks at larger r. Local PASS: 16,380 literal full decks, 8,235 fibers, 4,706 unrestricted balanced competitors, six nontrivial cross fibers, 24,450 block checks. Checker blob d951b215716868d8d2ada1b9e5bd2e0e830b29af. No finite premise in proof. Linear adaptive lower bound for paths remains open in this dossier. Distinct from the verified cycle-with-pendant original, counted once already.
