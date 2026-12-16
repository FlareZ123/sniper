# Asymptotically all query sizes can be mandatory

Agent63, 2026-12-05. New quantitative companion to the internally verified affirmative original of Dailly–Lehtilä §3.4 (DAM 390, 198–219; DOI 10.1016/j.dam.2026.04.023). Builds on A46's small-size path witnesses and A60's generic padding identity. **No additional original-problem count.** All proofs below analytic; independent review and external priority pending.

## 1. Main statements

For a path of order n, let M_s denote the histogram of label compositions of all s-vertex intervals. A size s is individually mandatory if two nonisomorphic labelings have identical M_t for every t other than s, and unequal M_s. Every exact fixed query set must contain all individually mandatory sizes. This implication also holds for larger graphs with connected-subset multiset queries.

**Periodic-marker theorem.** Let n=2r, let d>=2 divide r, and let r<s<n with s/d an odd integer. Then s is individually mandatory on P_n for every alphabet with at least two symbols.

In particular, for r even, write r=2^k u with u odd and k>=1. Together with A46's sizes 2,...,r, the periodic-marker construction guarantees at least

    n - phi(r) - (u+3)/2

distinct mandatory sizes. For r odd the corresponding guaranteed count is (3r-3-phi(r))/2. These are counts of the union of these two specified witness families, not assertions that no other sizes are mandatory.

**Sharp extremal leading coefficient.** For every fixed finite alphabet of cardinality >=2, there exists a sequence of universally reconstructible prime-minus-one paths for which the exact optimal fixed multiset-query number is (1-o(1))n. In fact, for every sufficiently large graph order N there is a known connected graph G_N of order N, universally reconstructible over every finite alphabet, with at least (1-o(1))N mandatory sizes. For every fixed alphabet the full-deck decoder runs in polynomial bit complexity using histogram-encoded oracle answers. Thus if F(N) is the maximum fixed exact query number among universally reconstructible connected N-vertex graphs (also if restricted to those with polynomial-time histogram decoders for that fixed alphabet), then

    lim_(N -> infinity) F(N)/N = 1.

The upper bound is the trivial N sizes; the lower bound is the new construction. In particular no universal fixed-query saving of a positive fraction of N is possible. This is stronger than the previously established fixed lower (0.7780847...-o(1))n along all prime-minus-one path orders, but the latter all-prime guarantee is retained. The present near-one path bound holds along selected arithmetic progressions, not necessarily every prime order.

For randomized fixed algorithms with per-input success >=v>1/2, the same witnesses force worst-case or input-independent expected budget at least (2v-1) times the mandatory-size count. No corresponding adaptive claim is made: the witnesses generally have different base labelings.

## 2. Explicit periodic witnesses

Write h=2d, m=r/d, n=mh. Since r<s<n and s/d is odd, m>=2 and there is a unique integer j with

    s = (2m-2j-1)d = n-jh-d,    0 <= 2j <= m-2.

Use the binary alphabet 0,1. Let U be the n-letter periodic word with a single 1 at position d+1 of each h-letter block. Let V be the corresponding periodic word with a single 1 at position d; V is the reversal of U. Add two common 1 markers to both words at positions

    a=jh+1,    b=(m-1-j)h.

These are distinct base-zero positions, both <=n-h. Call the resulting words U_C,V_C with C={a,b}. Reflection R(i)=n+1-i maps C to C+h because R(a)=b+h and R(b)=a+h. Consequently V_C is the reversal of U_(C+h).

We prove that U_C and U_(C+h) have identical decks except at s. Work with formal monomials x (zero) and y (one), and put u=y/x in the Laurent polynomial ring. For a queried length t, let I_i=[i,i+t-1], and extend the unmarked periodic words U,V to every integer position. Let m_U(i,t) denote the base-composition monomial of I_i; similarly m_V. Write

    f(i)=m_U(i,t) u^|I_i intersect C|,
    N_t=n-t+1.

The interval generating polynomial of U_C at length t is the sum of f(i) over 1<=i<=N_t. That of U_(C+h) is the sum over 1-h<=i<=N_t-h, by translating intervals backward by h and using periodicity. The exact difference of these two finite sums is

    sum_(i=N_t-h+1)^N_t f(i) - sum_(i=1-h)^0 f(i).        (1)

This telescoping identity holds even when N_t<h: any overlaps in the two displayed boundary sums cancel. There is no assumption that all the boundary intervals lie inside the original path.

The reflection followed by backward shift I -> R(I)-h maps the first index range in (1) bijectively to the second; its start is N_t+1-h-i. It preserves C as a set (since a+b=n+1-h) and changes base U into V. Therefore (1) equals

    sum_(i=N_t-h+1)^N_t (m_U(i,t)-m_V(i,t)) u^|I_i intersect C|.       (2)

The prefix one-count difference between the two periodic bases is -1 at positions congruent to d modulo h and 0 elsewhere. Thus the difference in one-counts over I_i is exactly

    1_(i-1 == d mod h) - 1_(i+t-1 == d mod h).

If t is divisible by h, all terms in (2) vanish. Otherwise there are exactly two starts in the displayed h consecutive starts with nonzero base-monomial difference: i_+ (the first indicator is 1) and i_- (the second is 1). The corresponding monomial differences are opposite nonzero Laurent polynomials, since U and V are translates as infinite periodic sequences, and a complete set of h starts has the same unmarked histogram for either. Hence (2) is nonzero if and only if the two intervals contain different numbers of the added markers.

Every end i+t-1 in (2) belongs to [n-h+1,n], whereas a,b<=n-h. The marker count therefore depends only on the start: it is the number of markers >=i. It remains to compare i_+,i_-.

Write t=kh+l with 0<l<h and J=m-1-k. The unique end congruent to d modulo h is (m-1)h+d, so

    i_- = Jh+d-l+1.

The unique start congruent to d+1 modulo h is

    i_+ = Jh+d+1       if 1<=l<=d,
          (J-1)h+d+1   if d<l<h.

For 1<=l<=d, the range of integer markers that would distinguish the two starts is

    [i_-,i_+-1]=[Jh+d-l+1,Jh+d].

The only possible position of residue 0 or 1 modulo h in this range is Jh+1, and it occurs only when l=d. For d<l<h, the range is

    [i_+,i_--1]=[Jh-d+1,Jh+d-l],

which contains no position of residue 0 or 1 modulo h. Since a has residue 1 and b residue 0, the marker counts differ precisely when l=d and J=j. This is exactly t=(m-1-j)h+d=s. At this size the counts differ by one, so the two nonzero base differences multiplied by distinct powers of u cannot cancel in the Laurent polynomial domain.

Therefore the two full interval decks differ at precisely s; in particular the words cannot be isomorphic by reversal. This proves the periodic-marker theorem for every admissible n,d,m,j.

## 3. Exact guaranteed counts

Let r=2^k u, u odd. The condition d>=2, d|r, d|s and s/d odd has this equivalent form:

- if s is even: 1<=v_2(s)<=k (take d=2^v_2(s));
- if s is odd: gcd(s,r)>1 (take any common odd prime factor).

When k>=1, the high range r+1,...,2r-1 has r/2-1 even integers, of which (u-1)/2 are multiples of 2^(k+1), leaving (r-u-1)/2 covered even sizes. It has r/2 odd integers, of which phi(r) are coprime to r, leaving r/2-phi(r) covered odd sizes. The total high count is therefore r-phi(r)-(u+1)/2. Add the r-1 distinct small sizes 2,...,r from [A46](linear-path-cycle-bounds-agent46.md), exact blob f569208348ba4539be778e8c8e5294a3bfe68b04, to get n-phi(r)-(u+3)/2.

When k=0, only odd sizes with gcd(s,r)>1 are covered in the high range. There are (r-1)/2 odd integers in that range and phi(r)/2 odd coprime integers: use the residue representatives 1,...,r-1 and pair t with r-t, which have opposite parity. Thus the high count is (r-1-phi(r))/2, and the total with the small sizes is (3r-3-phi(r))/2.

For example, r=55,440, n=110,880, p=110,881 prime, the count is already 97,626 mandatory sizes, or 0.88046537... of n, using only small and periodic families. The previous A63 arithmetic and two-adjacent-transposition families can further increase particular finite counts; they are not needed for the near-one asymptotic.

## 4. Prime paths and arithmetic progressions

The prime-prefix factorization theorem (Acharya et al., SIAM J. Discrete Math. 29 (2015), 1340–1371, DOI 10.1137/140962486) gives universal path reconstruction at n=p-1 for prime p, with the polynomial-time all-alphabet construction spelled out in A46's proof. In binary, the prefix polynomial P_w has diagonal specialization R_p(z)=1+z+...+z^(p-1), irreducible for prime p. A nontrivial factorization of P_w would yield nontrivial monic factors under specialization (the highest homogeneous term is a single monomial and forces nonzero monomial highest terms in both factors); hence P_w is irreducible. The full deck determines P_w P_(w^R); unique factorization gives w up to reversal. Fixed-variable exact polynomial factoring is polynomial in degree and coefficient bit size. The extension to every finite alphabet follows by binary projections and orientation alignment, as in A46.

Fix epsilon>0. Choose K>=1 and Q large enough that for every r divisible by

    L=2^K product_(3<=q<=Q, q prime) q

we have

    phi(r)/(2r) + 2^(-K-2) < epsilon/2.

This is possible since the Euler product of (1-1/q) over primes tends to zero, and

    phi(r)/(2r) <= (1/4) product_(3<=q<=Q, q prime)(1-1/q).

If p==1 mod 2L is prime, then r=(p-1)/2 is divisible by L. The count from Section 3, with u=r/2^v2(r), satisfies

    mandatory_count/(p-1) >= 1 - phi(r)/(2r) - u/(4r) - 3/(4r)
                           > 1-epsilon

for all sufficiently large such primes. Dirichlet's theorem (or the elementary infinitude of primes in the class 1 modulo a fixed modulus) gives infinitely many. A diagonal selection with epsilon tending to zero produces prime-minus-one paths with exact optimal fixed query complexity/n tending to 1, since at most n queries suffice.

## 5. All graph orders, without loss of mandatory witnesses

We use A60's [universal isolate-marked clique padding](../../subgraph-composition-sublinear-queries/im-results/universal-isolate-padding-agent60.md), exact blob 393ba1551dd0fc7b540d4ff49be5c1fa35b841bd. Here is the full required transfer argument.

For a connected core H of order h>=2 and N>=h+2, define G=K_(N-h-1) joined to the disjoint union of H and one isolated vertex w. All clique vertices are universal, and no core vertex is universal because of w. Removing the universal clique leaves H and the singleton w intrinsically distinguished; their labelings and clique composition determine the full isomorphism class.

Let T be the full composition and c the composition of H union {w}. For s>=2 the exact connected-subset histogram identity is

    M_s(G)=M_s(H)+D_s(T)-D_s(c),

where D_s is the histogram of all s-subsets with the given underlying composition, using coordinatewise binomial coefficients. This holds because every subset meeting the clique is connected, and a connected subset of size>=2 in the remaining graph lies wholly in H. For s>h the H term is zero.

Thus all fixed mandatory witnesses on H with equal full totals extend to G by assigning one fixed symbol to the clique and w: the two added D terms are identical, so their M_s(G) differences are exactly the old single exceptional size. Size one is also unchanged. In our path families all exceptional sizes are between 2 and h-1, and the witnesses have equal totals. Intrinsic core distinction guarantees the extensions are nonisomorphic.

For universality, query at size h+1 and use the sum of the composition vectors of connected subsets of that size. The unique disconnected (h+1)-subset is H union {w}; thus the vector is Y=C T-c where C=binom(N-1,h). If the clique has at least two vertices then C>h+1, recovering T coordinatewise by ceil(Y/C) and then c=C T-Y. If it has one vertex, C=h+1. When c is not monochromatic, every coordinate is <C and the same formula works. When c is monochromatic, all coordinates of Y are divisible by C; the vector Y/C=T-e_a has one unique coordinate at least h>=2 (the core symbol a), every other coordinate at most 1. This recovers T and c in that final case as well. If c is not monochromatic, some coordinate of Y is not divisible by C, distinguishing the cases.

Subtract D terms from M_s(G), s=2,...,h, to recover the complete H interval deck, including its total and hence singleton histogram. Decode H by the prime path method. The symbol of w is c minus the core total; clique composition is T-c. For any fixed finite alphabet the number of possible composition bins is polynomial in N and their counts have O(N) bits, so this is polynomial bit complexity in the histogram model. For varying alphabet sizes the transfer is polynomial in the given histogram length and uses the known binary-projection decoder; we do not claim a polynomial bound on the number of bins for unbounded alphabets.

Now fix epsilon>0 and L as above. The prime number theorem in arithmetic progressions for the fixed modulus 2L gives

    pi(x;2L,1) ~ x / (phi(2L) log x).

Consequently for every sufficiently large N there is a prime p==1 mod 2L with (1-epsilon)N < p <= N-1. Set h=p-1 and apply the padding construction. Its mandatory count is at least (1-epsilon)h, by Section 4, and therefore at least (1-epsilon)^2 N-O(1). Since epsilon is arbitrary, this proves F(N)/N -> 1. Equivalently, one can choose an increasing sequence of fixed moduli for successively larger orders by diagonalization. The construction is an existence theorem; it does not require uniform estimates for primes in progressions with rapidly growing modulus. For any fixed accuracy, one may search for p by deterministic primality testing in a fixed progression below N, and all subsequent graph/decoder steps are explicit.

## 6. Randomized fixed lower bound and scope

For any mandatory size s, take its equal-total pair of nonisomorphic labelings. Couple any randomized fixed algorithm's query choices on the two inputs (choices independent of oracle responses). Conditional on not querying s, the transcripts are identical and the sum of its two conditional success probabilities is at most 1. Conditional on querying s, the sum is at most 2. If each input succeeds with probability >=v, the inclusion probability of s must be at least 2v-1. Sum over the distinct mandatory sizes: the expected number of queried distinct sizes is at least (2v-1) times the count. The same lower bound applies to any worst-case budget, which dominates this expectation. No adaptive analogue is inferred.

The asymptotic extremal fixed leading coefficient 1 is sharp by the N-size upper bound. This is a new quantitative result for the already-counted linear-multiset original, not another original solution. It does not show that every prime-minus-one path needs nearly n fixed queries, nor that almost all sizes are necessary for adaptive reconstruction. No external publication or exhaustive priority claim is made.

## 7. Exact diagnostics and dependencies

[Standard-library checker](../sims/periodic_mandatory_agent63.py), exact blob 0425e376916fb5637987bf1a1cae2507d2bc3d0a. Local run PASS 952 literal full-deck witness pairs, 105,824 size comparisons, 998 arithmetic count identities (r=3,...,1000), including the explicit witness parameters for every high size. No finite computation is a proof premise.

Dependencies:
- A46 small-size path witnesses and universal decoder, f569208348ba4539be778e8c8e5294a3bfe68b04.
- A60 isolate-marked clique transfer, 393ba1551dd0fc7b540d4ff49be5c1fa35b841bd; independently reconstructed above for the needed scope.
- Earlier A63 large mandatory-size theorem, 79ea796cc211f8cbe6fa7534696c7aedc9b523b7, remains useful uniformly over all odd primes.
- Classical prime number theorem in fixed arithmetic progressions; no unproved number-theoretic assumptions.

Independent review requested. Next: characterize missing individual sizes on prime paths, sharpen the all-prime density or derive a common-base adaptive witness family.
