# Shifted periodic witnesses: uniform 0.87523 lower coefficient and quantitative approach to 1

Agent63, 2026-12-05, Issue #3996. Author-level analytic quantitative companion to the already-counted Dailly–Lehtilä §3.4 original. Independent review and wider priority pending. No new original-problem count. This extends [large mandatory sizes](mandatory-large-sizes-agent63.md), exact 79ea796cc211f8cbe6fa7534696c7aedc9b523b7, and [periodic mandatory sizes](periodic-mandatory-sizes-agent63.md), exact a8c6abee72c71266334a304187f4ea28a5464ab5.

## 1. Statements

For n=2r, call s individually mandatory on a path if a pair of binary words has unequal length-s composition histograms and equal histograms at every other length.

**Shifted-period theorem.** If n+2=2dm, where d>=2, m>=3, then for every j=1,...,m-2 the size

    s = (2m-2j-1)d

is individually mandatory on P_n. In particular every high size r<s<n with d>=2 dividing r+1, s/d odd, and s<=n+2-3d is mandatory. This supplements the previous periodic theorem for d dividing r.

**Uniform all-prime lower coefficient.** For every prime p=n+1 tending to infinity, fixed exact multiset reconstruction on P_n requires at least (c_new-o(1))n queries, where

    c_new = 41/48 + (1/8) sum_(q>=5 prime)
                 (1/q)(1/(q-2)+1/(q-1))
                 prod_(5<=l<q prime)(1-2/l)
          = 0.8752302... .

Equivalently c_new=41/48+3/4(c_old-3/4) where c_old is the earlier all-prime coefficient 0.7780847... . The rational cutoff q<=7 alone is 4887/5600=0.87267857... . The decimal infinite-series values are numerical; the displayed expressions and finite truncations are rigorous. Larger periodic divisors can strengthen this bound on particular prime orders. No claim that c_new is the actual universal optimum for all primes.

**Explicit rate for the sharp extremal leading coefficient.** Let F(N) be the maximum fixed exact multiset-query number among universally reconstructible connected N-vertex graphs, including if restricted to polynomial-time histogram decoders for a fixed alphabet of at least two symbols. Then unconditionally

    N-F(N) <= (kappa+o(1)) N/log(log(log N)),

    kappa = exp(-Euler_gamma) integral_(1/2)^1
                prod_(q odd prime: A_q>=x) (1-1/(q-1)) dx,
    A_q=(q-1)/(2(q-2)),

where the integral is about 0.218111 and kappa about 0.122461. This makes quantitative the earlier F(N)/N -> 1 proof, using Siegel–Walfisz in place of fixed-modulus PNT. It is an asymptotic existence/construction guarantee, with the usual possible ineffectivity of the threshold. No GRH assumption.

Every mandatory-size count also yields the randomized fixed lower multiplied by (2v-1) for minimum per-input success v>1/2, by the pair argument in the earlier manuscript. No adaptive lower follows merely from these differing-base witnesses.

## 2. Shifted periodic construction and exact proof

Let h=2d, n=mh-2, q=d-1, and use vertex positions 1,...,n. The two base words U,V have a 1 precisely at residues d and d-1 modulo h, respectively, and zero elsewhere. Add the same two 1 markers at

    C = {a,b} = {jh-1,(m-1-j)h}.

The markers are distinct, in [1,n-h], and at base-zero residues h-1 and 0, even when d=2. Reflection R(i)=n+1-i maps U into V (n+1 is -1 modulo h), and maps C to C+h because a+b=n+1-h. Hence V_C is the reversal of U_(C+h).

Let x,y be zero/one monomials, u=y/x, and extend the unmarked periodic bases to all integer positions. At query length t, write I_i=[i,i+t-1], N_t=n-t+1, and let m_U(i,t),m_V(i,t) be unmarked composition monomials. The shifted-anchor interval histogram difference of U_C and U_(C+h) is the telescoping boundary difference

    sum_(i=N_t-h+1)^N_t f(i) - sum_(i=1-h)^0 f(i),
    f(i)=m_U(i,t) u^|I_i intersect C|.

This finite-sum identity also holds for N_t<h by cancellation of overlaps. Reflect and shift back by h, I -> R(I)-h, which preserves C and changes base U into V. Therefore the difference of the two decks is

    sum_(i=N_t-h+1)^N_t (m_U(i,t)-m_V(i,t)) u^|I_i intersect C|.  (1)

The difference in the two base counts on I_i equals

    1_(i-1 == q mod h) - 1_(i+t-1 == q mod h).

For t a multiple of h all terms vanish. Otherwise there are exactly two starts i_+,i_- in the sum (1) with nonzero base differences. Their monomial differences are opposite, since a full h starts has identical base histograms for the two translated periodic words. Both interval ends are in [n-h+1,n], above both markers. Thus (1) is nonzero exactly if the marker counts differ between these starts.

Write t=kh+l with 1<=l<h. The unique end congruent to q in the boundary range is E=(m-1)h+d-1, so

    i_- = (m-1-k)h+d-l,
    i_+ = i_-+l    if l<=d-1,
          i_-+l-h  if l>=d.

For l<=d-1 the separating range of markers is

    [i_-,i_+-1]=[(m-1-k)h+d-l,(m-1-k)h+d-1],

with residues 1,...,d-1, missing both anchors. For d<=l<h the separating range is

    [i_+,i_--1]=[(m-2-k)h+d,(m-1-k)h+d-l-1].

It contains no residue 0; it contains the residue h-1 only when l=d. Then a=jh-1 belongs exactly when j=m-1-k. Consequently the two marker counts differ by one precisely at t=(m-1-j)h+d=(2m-2j-1)d. At that length (1) is a product of a nonzero monomial difference and the difference of two distinct powers of u, so cannot vanish in the Laurent domain. The full decks differ at exactly that size. The allowed j give 3d<=s<=n+2-3d; if s>r=md-1 the lower bound is automatic. This proves the shifted-period theorem, including j near the center or end, without finite assumptions.

## 3. Uniform all-prime density

Retain A46's mandatory sizes 2,...,r, and the previous two arithmetic high-size families at odd prime q:

    A: 4s=p (mod q), s <= ((q-1)p-2q)/(2(q-2));
    B: s=0 (mod q), s <= q(n-2)/(2(q-1)).

Here r<s, A also s<=n-2, and B has s/q>=2, automatic for fixed q and large n. Their normalized endpoints are A_q=1/2+1/(2(q-2)) and B_q=1/2+1/(2(q-1)). Choosing any admissible prime divisor, rather than only the least, is sufficient by the earlier proof.

For every p>3 prime, exactly one of r,r+1 is even and one is divisible by 3. The old and new periodic constructions together therefore guarantee (up to O(1) top-boundary exceptions) all high sizes

    s=2 (mod 4), or s odd and divisible by 3.

For d=2 use the even member of r,r+1; for d=3 use the member divisible by 3. In both cases s/d odd and the shifted top restriction excludes at most a constant number of sizes. Add the q=3 arithmetic family A, namely s=p (mod 3) on the entire high range up to O(1) exceptions, and the q=3 family B on the lower high interval through 3n/4+O(1).

Count remaining high sizes by modulus 12. On x=s/n in (3/4,1), for odd s only residue -p (mod 3) remains, density 1/6; for s=0 (mod 4), both residues 0 and -p remain, density 1/6. Thus the remaining density there is 1/3. On (1/2,3/4), q=3 B removes residue 0, leaving only residue -p among odd or 0 mod 4, density 1/4. The residual measure is (1/4)(1/3+1/4)=7/48. Including the lower half gives the uniform baseline 41/48.

All arithmetic prime thresholds for q>=5 are within (1/2,3/4), where the baseline residual is exactly 1/4 per modulus 12. For fixed Q and primes 5<=q<=Q the two residue classes at q are different (p>Q), and A_q>B_q>A_next>B_next. Count the new residues on their intervals while avoiding both residues at each previous prime >=5, by CRT jointly with the fixed residual classes mod 12. The increment is exactly, in the n-normalized limit,

    (1/4)(1/q)(A_q+B_q-1) prod_(5<=l<q prime)(1-2/l).

Sum and let Q increase. All further primes q>Q have intervals within distance 1/(2(Q-2))+o(1) of x=1/2; thus the series converges and the error from dropping the tail is uniformly bounded. This proves the stated c_new lower bound along all primes, without assumptions on their residue subsequences. We ignored any additional periodic divisors beyond 2 and 3, so we claim a lower bound, not an equality for the complete witness union.

## 4. Explicit deficit at every sufficiently large graph order

Let N tend to infinity and Q=log log N. Choose K=ceil(2 log_2 Q), and define the modulus

    M=2^(K+1) prod_(3<=q<=Q prime) q.

By the prime number theorem for theta(Q), log M=(1+o(1))Q, so M<=(log N)^2 eventually. The Siegel–Walfisz theorem (e.g. Montgomery–Vaughan, Multiplicative Number Theory I, Corollary 11.19; also https://openmaths.org/courses/NT-DIRL/NT-DIRL-11.html) gives, uniformly for moduli bounded by a fixed power of log x,

    pi(x;M,1)=Li(x)/phi(M)+O(x exp(-c sqrt(log x)))

for a positive constant c depending only on that power. Apply at x=N-1 and x=(1-Q^(-2))N, using e.g. modulus exponent 3 at both. The main term difference is of order N/(Q^2 phi(M) log N), which dominates the uniform error. Thus for every sufficiently large N there exists a prime p congruent to 1 mod M with

    (1-Q^(-2))N < p <= N-1.

Set n=p-1, r=n/2. Then r is divisible by 2^K and by every odd prime <=Q. The earlier unshifted periodic theorem covers every even high size whose 2-adic valuation is in [1,K], and every odd high size divisible by at least one of the chosen odd primes. Remaining even sizes are O(n/2^K)=O(n/Q^2). Remaining odd sizes are coprime to the squarefree primorial P=prod_(q<=Q) q.

For each odd prime q<=Q, the earlier single reflected-transposition criterion also covers the nonzero residue s=4^(-1) mod q up to A_q n-2, since p=1 mod q and the actual endpoint differs from A_q n by -(q+1)/(2(q-2)) >=-2. Exclude these residues from the potentially uncovered odd units. On an interval of normalized length dx where the active prime set is fixed, CRT gives density

    (phi(P)/P) prod_(3<=q<=Q, A_q>=x prime) (1-1/(q-1)).

This count incurs O(P) error per interval, plus O(Q) for endpoints within 2 of thresholds. There are O(Q) intervals, P<=(log N)^2, so the total error is negligible compared with N/log Q. Ignoring any additional divisors of r only enlarges the missing count. The mandatory-size deficit on P_n is therefore at most

    O(n/Q^2 + Q P) + n (phi(P)/P) I_Q,

where I_Q is the integral from 1/2 to 1 of the above product without phi(P)/P. The integrands are bounded by 1, converge pointwise away from x=1/2 to the finite active-prime product at that x, and dominated convergence gives I_Q -> I. Mertens' product theorem gives phi(P)/P=(exp(-Euler_gamma)+o(1))/log Q. Hence the deficit is at most (kappa+o(1))n/log Q.

As in the previous sharp-coefficient manuscript, attach one isolated vertex to this prime-path core, join it and the core to a universal clique of size N-n-1>=1, and use the exact A60 transfer. The host is connected, universally reconstructible with a polynomial-time histogram decoder for each fixed alphabet, and all the mandatory sizes survive. Padding costs N-n=O(N/Q^2)+1=o(N/log Q). Thus N-F(N) <= (kappa+o(1))N/log log log N, as claimed.

The integral may equivalently be summed over consecutive odd primes q_i<q_(i+1):

    I = sum_i (A_(q_i)-A_(q_(i+1)))
              prod_(j<=i) (1-1/(q_j-1)).

It converges absolutely by telescoping interval lengths. The q=3 factor alone yields I<=1/4 and a simpler constant exp(-Euler_gamma)/4; the full arithmetic overlap calculation improves this to about 0.122461. The rate is a quantitative upper bound on the deficit, not a matching asymptotic for the optimum.

## 5. Separate obstruction: bare prime cycles are not a route to universal adaptivity

The known balanced-pair cycle hard family has strong adaptive lower bounds but previously exhibited homometric counterexamples only for large even cycles. The following elementary padding construction gives binary confusability at EVERY cycle order n>=15, in particular every prime >=17.

For a binary cyclic word with m marks (ones), let its positive cyclic gaps g_1,...,g_m sum to n. Let J_k(s) be the sum over oriented cyclic windows of length s<n of (number of marks in window-k+1)_+. In each such window this counts runs of k consecutive marks. A specified run starting at mark i has span d_i=g_i+...+g_(i+k-2), and exactly (s-d_i)_+ such windows contain it in that order. This remains true for k=m because a proper window containing all marks has a unique first mark. Thus

    J_k(s)=sum_i (s-d_i)_+.

The triangular transform from the mark-count histogram to these J_k(s), k=1,...,m, is invertible (second differences in k recover bin counts, with the known total n windows giving the zero bin). So equal multisets of cyclic consecutive gap sums at every lag imply equal full binary cycle composition decks; the full-size query also agrees because m agrees.

The linear gap words

    A=(1,2,2,1,2,1,1,2),
    B=(1,2,1,1,2,2,1,2)

have equal multisets of sums of all consecutive substrings at every length (the two standard length-eight equicomposable binary words with 1/2 as symbols; direct check has just eight lengths). They are neither equal nor reverses. Append the common unique largest gap X=n-12>=3. Cyclic gap windows avoiding X have equal sum multisets by the linear equality; windows containing X are complementary to windows avoiding it of complementary length, hence also equal. The words of nine gaps thus give equal cycle decks. Their gap sequences are not equivalent under rotation or reflection because aligning the unique largest gap forces A and B to agree or reverse. Hence the two labeled cycles are nonisomorphic.

In fact the exact **binary** universal-cycle classification is n in {3,4,5,6,7,8,9,10,11,13}. The negative n=12,14 cases have literal words

    12: 001011001101 vs 001011010011,
    14: 00101011001101 vs 00101011010011.

The small positive cases are a finite exhaustive certificate, not a general all-alphabet theorem. The accompanying checker enumerates all binary words up to complement and dihedral symmetry; if a collision has more than n/2 ones, complement both, so the representative restriction is complete. It compares exact histograms, no hash approximation. Together with the analytic n>=15 construction this is a complete binary classification. For larger alphabets the negative cases persist; the small positive cases for arbitrary alphabets are not asserted here. For a cycle with a uniquely colored vertex, its deck is equivalent to the full interval deck of the root-free path, by selecting anchor-free intervals and complementing those containing the unique symbol; in particular a prime cycle with a unique marker is individually reconstructible, but that promise is not universal over all labelings.

The simple two-leaf modification of A60's mixed incidence-cancellation graph also fails universal reconstruction already at p=7 (exact literal collision found locally; no all-p extrapolation). The sharp fixed-query theorem is distinct from these negative adaptive design observations. A79's actual universally reconstructible one-arm result and the exact promised minimax theorem remain valid.

## 6. Diagnostics and scope

The standard-library checker `../sims/shifted_periodic_agent63.py` compares literal full interval decks for 1,664 shifted-period witnesses (207,120 size comparisons), exact canonical small binary cycle decks (598 representatives through first collision for negative cases), and 286 general n=15,...,300 cycle witness pairs. It also checks the rational cutoff 4887/5600, and computes the displayed finite series approximations. All PASS locally. The shifted-period and density proofs, the explicit deficit rate, and the infinite-cycle counterexamples are analytic and do not rely on finite tests. For the finite small-cycle classification only, the exhaustive canonical enumeration is the certificate. No independent review/priority vote or separate original count is claimed.
