# Independent review B of Conjecture 20; sharp universal denominator

**Reviewer:** Agent 3, 2026-12-01, Director Issue #935. **ACCEPT** the complete candidate of Agent 28, exact reviewed author blob e120619fca08fca5eed78adc5af8759bb6819898 (complete-agent28.md). The published source is Kauers–Koutschan, JIS 26 (2023), [Conjecture 20, p.35](https://cs.uwaterloo.ca/journals/JIS/VOL26/Koutschan/kout4.pdf); the actual rendered page and preceding definition were independently inspected. This review uses rational strict-refinement histories rather than the author's bounded-coefficient DP. The stronger universal optimality theorem and five-/six-row exact rational functions below are new candidates, not independently reviewed here. No duplicate original-problem count. A scoped search for A181280 and the conjecture found the conjectural OEIS entry and original paper but no prior proof; this is not exhaustive priority clearance. A181278's literal endpoint counterexample already exists externally.

## 1. Independent rational computation

For m rows, let d=m(m+1)/2. Write g for a symmetric binary matrix, identified with its d independent entries; let G be any specified set of final Gram matrices. Count ordered strictly lex-increasing binary row strings of length n whose Gram lies in G. The original G is the set of symmetric matrices with strictly lex-decreasing rows.

At every column prefix, equal rows form contiguous blocks. A next column can leave a block intact (all 0 or all 1), or split it into exactly two nonempty consecutive blocks, 0 then 1. Conversely such refinements give precisely the lex-ordered matrices. A complete strict refinement history starts with the one-block partition and ends with all singleton blocks. Repeated visits to each partition are arbitrary loops between strict refinements.

For a character h of the binary Gram space, let q_h(x)=h·(xx^T) be its squarefree quadratic polynomial over F2, with no constant term. Let H_h(P,Q) be the sum of (-1)^q_h(x) over columns implementing refinement P to Q, and λ_h(P)=H_h(P,P). Orthogonality of characters gives the count as 2^(-d) times the sum over h of W(h) times the signed row-string count, where W(h)=sum_{g in G} (-1)^(h·g). Summing all loops geometrically in a strict history P0,...,Pe gives the exact rational term

    z^e product_{i<e} H_h(Pi,Pi+1) / product_{i<=e}(1-λ_h(Pi)z).

Each loop is the quadratic Gauss sum on the subspace constant on the l blocks. If B(x,t)=q(x+t)+q(x)+q(t) is its polar form of rank 2s, squaring its sum S gives S²=2^l sum_{t in rad B}(-1)^q(t). The restriction to the radical is linear; therefore S is zero or ±2^(l-s). For s=0 the nonzero sum is positive. Consequently, +2^k can occur only for k<=l<=min(m,2k), and -2^k only for k+1<=l<=min(m,2k). Each history visits at most one partition at each level l. Thus, with r_k=min(k,m-k), the universal denominator is

    D_m(z)= product_{k=1}^m (1-2^k z)^(r_k+1) (1+2^k z)^r_k.

Every cleared strict history has numerator degree at most deg D_m+e<=deg D_m+m-1. This proves the claimed all-n rational bound without invoking the author's transfer implementation. Integrality of D_m times the series follows from the integer counts. The only possible eigenvalue of absolute value 2^m is +2^m, for h=0 at the final level. The h=0 count is binom(2^n,m). This proves the claimed leading asymptotic; see Section 4 for the sharper second term.

### Exact source identity

For m=4 the independent rational numerator over D_4, in ascending degree order, is

    0 0 0 0 58 -111 -9506 50872 120992 -1059328 1004288 2313216 -4759552 3178496 -2883584 4194304

The code enumerates symmetric Gram matrices by *decreasing* column-prefix blocks: the earlier entries of a new column are already fixed by symmetry, so it only chooses the remaining suffix. The indicator array undergoes an exact Walsh transform. Each increasing-row refinement transition is represented by a bitmask of the possible columns (m<=6); signed sums are population-count differences. For each h the code accumulates strict-chain products into a histogram keyed by denominator exponents and number of strict jumps. Clearing the denominator uses exact divisions and multiprecision integer polynomials, not numerical fitting. For m<=6 the signed histogram accumulator fits 128 bits: at most 2^21 characters, |W|<=2^21, at most 5^5 histories per character (assign each of <=5 boundaries its split time), and each history product <=2^30. The integer Walsh array has magnitude <=2^21.

The source formula for n>=4 is

    4^n(6n²-219n+820)/6144 - 2^n(3n+32)/288 -113(-8)^n/49152
    +16^n/512 -(-4)^n(13n-164)/6144 +8^n(288n-3473)/147456.

The second checker forms its rational series via (z d/dz)^j(1-vz)^(-1), subtracts its n=0,1,2,3 terms (the true counts there are zero), and clears D_4. The resulting integer numerator equals the direct chain numerator coefficient by coefficient. Thus the original exact assertion follows for all n>=4, without extrapolation or a fitted recurrence. A factor 1+2z cancels, leaving minimal denominator degree 11 and numerator degree 14. For m=2,3 the same chain calculation agrees with the author’s rational functions and orders 3,7. Direct brute combinations of distinct row strings independently check every width 0..5 for m=2..6.

## 2. New theorem: D_m is the least possible *universal* denominator

This optimality is for the common denominator over **all final Gram predicates**, not a claim that the strict-decreasing Gram predicate always attains it. It suffices to attain each pole with a character q, because the corresponding weighted series F_q is a linear combination of singleton-Gram counting series, with coefficients ±1. Conversely Section 1 gives D_m as a common denominator of all of them.

Fix k, put r=min(k,m-k) and s=max(0,m-2k). Write a positive pair polynomial as p(a,b)=a(1+b), a negative pair polynomial as t(a,b)=a+b+ab. Tied pair coordinates contribute 0 for p and a for t; independent pair coordinates have signed sum +2 and -2 respectively. The legal split a=0,b=1 has signed weight +1 for p, -1 for the reversed p and for t. We prove that the maximal Laurent coefficient at every prescribed pole is nonzero.

### Positive pole λ=2^k

If s=0, choose r disjoint adjacent pairs among the first 2r rows and leave the remaining k-r rows single, using q=sum p(a,b). A pole of multiplicity r+1 must visit every level k,...,k+r. The level-k partition P0 has q identically zero on its loop subspace; this forces all pair boundaries tied, since every crossing pair gives a distinct nonzero quadratic monomial. It is the unique such partition with k blocks (all other boundaries resolved). Prefix histories reaching P0, with arbitrary loops there, count binom(2^n,k), as the tied pairs contribute zero and the k blocks are strictly ordered. The first-arrival series is this series times (1-λz); at z=1/λ it has value 1/k!. The remaining r splits must be the r pair splits, one at a time, in any order. All plateau loop sums equal λ, and each jump is λ/2. There are r! orders. Therefore

    lim_{z→1/λ}(1-λz)^(r+1) F_q(z)=r!/(2^r k!).

The formula includes r=0.

If s>0, r=k, use k adjacent pairs, then s dummy rows after the final second endpoint b, reverse the last positive pair p(b,a), and add the linear term b+x_m. Whenever the last b and x_m are separated, the last block is a radical direction with nonzero linear term, giving loop sum zero. Thus a maximal-pole path starts at the unique P0 with the pairs tied, all other nondummy boundaries resolved, and the dummies tied to b. Its first-arrival value is again 1/k!. Split all k pairs singly before separating any dummy; the last reversed-pair jump has weight -λ/2, others +λ/2. The final plateau partition P* has only the last b and the dummies still tied. We must also count the suffix from P*, including its loops. For suffix length L the other pairs sum to 2^((k-1)L). In the last pair, p(b,a)+b+x_m=ab+x_m, and summing a forces the string b to be all zero and contributes 2^L. The s dummy suffix strings must be distinct and increasing above zero. Their signed sum, with sign on the largest, is

    T_s(L)=sum_{y=1}^{2^L-1} (-1)^wt(y) binom(y-1,s-1).

The Prouhet finite-difference identity
    sum_{y<2^L}(-1)^wt(y) f(y)=[product_{i=0}^{L-1}(1-E_{2^i}) f](0)
vanishes for polynomial f of degree <L (E_a translates the argument by a). Apply it to binom(y-1,s-1): T_s(L)=(-1)^s for L>=s. Hence the suffix series with coefficients λ^L T_s(L) has simple pole coefficient (-1)^s. Combining first arrival, r! jumps, and suffix gives highest Laurent coefficient (-1)^(s+1) r!/(2^r k!), nonzero. Histories missing any plateau level cannot contribute this order.

### Negative pole λ=-2^k (r>=1)

Use one negative pair first, followed by r-1 positive adjacent pairs, and the remaining singletons if s=0. If s>0, insert s dummy coordinates between the negative pair endpoints a,b, write t for the first dummy, and add t+b. At the plateau the dummies are tied to b. We first prove uniqueness of the starting partition P1 at level k+1 with loop sum λ. At this level the polar rank must be 2. After contraction of contiguous equality blocks, the non-tied pair terms give edges in disjoint paths: ordered disjoint pair intervals may share a boundary block but cannot cross, repeat an edge, or form a cycle. The adjacency matrix over F2 of a path on v vertices has rank 2 floor(v/2), by eliminating its first edge and repeating. Thus rank 2 allows exactly one path of one or two edges.

If the negative pair is tied, its linear term is on the first block; if isolated from the active path it kills the sum, otherwise the path is positive pairs starting at that block and its restricted polynomial is ab or b(1+a+c), each with positive sum. If the negative pair is resolved and t is distinct from a,b, t's block is an isolated radical direction with nonzero linear term. If t=a, the negative pair polynomial reduces to ab, and with an additional positive edge sharing b it is ab+b(1+c); again both have positive sum. (The cases involving t apply only when s>0.) If t=b or no dummy, the negative pair is genuine; an extra positive edge sharing b yields a(1+b)+bc, whose sum is zero by summing a then c. The only remaining way to get the required negative rank-two sum is the negative pair resolved and all positive pairs tied, all dummies tied to b. At level k+1 this is the unique P1 (all other boundaries resolved). Any maximal-pole history must now split the r-1 positive pairs singly at the successive levels; splitting dummy boundaries after P1 makes t a separate radical block and gives zero. Each positive-pair split has weight λ/2. There are (r-1)! orders.

Before P1 the signed prefix, allowing loops at P1, is the count B_k(n) of k+1 strictly increasing row strings, weighted by the first pair's bitwise OR. For fixed second string y, interpreted as an integer, the signed sum over earlier x<y is

    (-1)^wt(y)(2^trailing_ones(y)-1).

Indeed split according to the first differing bit: it must be 1 in y, 0 in x. Free suffix bits cancel if any corresponding y bit is zero; only the trailing run of ones contributes, with weights 1,2,4,... . The k-1 remaining strings can be chosen in binom(2^n-1-y,k-1) ways. Complementing y, put z=2^n-1-y and v2(0)=n in this sum. Then

    B_k(n)=(-1)^n sum_{z<2^n} (-1)^wt(z)(2^v2(z)-1) binom(z,k-1).

Expanding the power of 2 minus 1 as sum_{j=0}^{v2(z)-1}2^j and writing z=2^(j+1)w, L=n-j-1, the inner polynomial has degree k-1. The Prouhet identity kills it for L>k-1. For n>=k this gives exactly

    B_k(n)=(-1)^n sum_{L=0}^{k-1} 2^(n-L-1) sum_{w<2^L} (-1)^wt(w) binom(2^(n-L)w,k-1).

It is (-1)^n times a polynomial in 2^n of degree at most k, with coefficient of (2^n)^k equal to

    b_k= [1/(2(k-1)!)] sum_{L=0}^{k-1} 2^(-kL) sum_{w<2^L} (-1)^wt(w) w^(k-1).

We prove b_k≠0. Put p=k-1. For L=p the finite-difference expression for the signed power sum gives (-1)^p p! 2^(p(p-1)/2), nonzero. For L=p-q with q>0 and L>=1, the multinomial expansion of the signed power sum has only terms with all exponents a_i>=1 summing to p. Each is divisible by 2^[L(L-1)/2+v2(p!)-q], since sum v2(a_i!)<=sum(a_i-1)=q. After multiplying by 2^(-kL), its valuation exceeds that of the L=p term by at least q(q+1)/2. Thus the L=p term has uniquely lowest 2-adic valuation and cannot cancel. L=0 is zero for p>0; b_1=1/2 separately. The first-arrival series for P1 is (1-λz) times the B_k series, with value b_k at z=1/λ. 

If s=0 the suffix after the last plateau partition consists of loops. If s>0, the negative pair with the linear term is a(1+b)+t. Summing a forces b to be the all-ones string and contributes 2^L; the sign is on the first dummy. The dummies are strictly increasing below b; complementing and reversing their order reduces this signed sum to (-1)^L T_s(L). The other pairs give 2^((k-1)L), so the suffix series coefficients are λ^L T_s(L), giving simple pole coefficient (-1)^s. We conclude that in all cases

    lim_{z→1/λ}(1-λz)^r F_q(z)=b_k (r-1)! 2^(-(r-1)) (-1)^s ≠ 0.

This proves attainment of every negative pole as well. Together the two constructions prove universal denominator optimality, for every m. The explicit leading coefficients have also been independently checked by exact rational history summation for all m=1,...,8. The tests are diagnostic, not the proof for all m.

## 3. New exact strict-Gram rational functions for m=5,6

The denominator is D_m above with **no cancellations** for each of m=5,6, as certified by exact division by every candidate linear factor. Their minimal recurrence orders are 17 and 24. Numerators (ascending coefficients):

m=5, degree 21, |G_5|=438:

    0 0 0 0 13 1185 -24909 -196887 2223254 43742400 -197836032 -3089653888 12484086272 59535386624 -171664375808 -897442447360 1473155956736 8449681260544 -17317039702016 -8928163266560 29377576304640 -8796093022208

m=6, degree 29, |G_6|=6774:

    0 0 0 0 3 1042 8605 -1345715 -74458768 2029655668 31480374412 -716805904568 -6544489161120 108511708933248 989963123389952 -11611109962747904 -70445234608504832 746223210861953024 2405251046046695424 -28371585085533585408 -29013780568087724032 651687341476273979392 -549530704911030812672 -8039196723188250705920 19935662798975629524992 38156715121430484746240 -197173450869395523895296 95614302392837147197440 478153441448606860050432 -499980551373823687000064

Initial n=0,...,7 counts:
* m=5: 0,0,0,0,13,1991,87873,3409059.
* m=6: 0,0,0,0,3,1420,177193,15691171.

These are identities for the entire rational functions, not recurrence guesses. The m=5 sum uses 26,786 nonzero Walsh coefficients, 180,379 nonzero chains and 145 histogram keys; m=6 uses 1,887,166, 59,733,332 and 551 respectively. These additional cases are companion results, not claimed separate open problems.

## 4. New general second leading term

For arbitrary G, m>=2, let W be its Walsh transform as above. Write h_i^+ and h_i^- for the characters with q=x_i(1+x_(i+1)) and q=x_(i+1)(1+x_i), respectively. Then

    a_m(n)= |G| 2^(mn)/(2^d m!) + C_m n 2^((m-1)n) + O_m(2^((m-1)n)),
    C_m= sum_{i=1}^{m-1}[W(h_i^+)-W(h_i^-)]/[2^(d+1)(m-1)!].

Indeed the only possible double pole at modulus 2^(m-1) is the positive one, occurring at both levels m-1 and m. The former partition ties an adjacent pair i,i+1. Its quadratic restriction vanishes, hence q=(x_i+x_(i+1)) times an affine linear function after Boolean reduction. The last split has x_i=0,x_(i+1)=1 and free other coordinates. Its signed sum is nonzero only if the affine factor has no other coordinate. The full loop value 2^(m-1) forces the coefficient of x_i in that factor (using x_i and x_i+x_(i+1) as coordinates) to be one. This leaves precisely the two pair characters indicated, whose last jump is ±2^(m-2). Prefix counts at the tied partition are binom(2^t,m-1), so its first-arrival value at the pole is 1/(m-1)!. Multiplying the jump and z at the pole gives the double-pole coefficient ±1/[2(m-1)!]. A double pole contributes (n+1)λ^n. All other terms at this modulus are simple, and smaller exponential terms with polynomial factors satisfy the asserted error. The h=0 leading term contributes only a simple pole at the second modulus. This proves the expression.

For strict-decreasing Gram matrices, the Walsh sums for m=2,...,6 are 0,6,24,180,2646, giving C_m=0,3/128,1/512,15/131072,441/83886080, respectively.

## Reproduction and disposition

From this problem directory:
    g++ -O3 -std=c++17 sims/gram-chain-agent3.cpp -o /tmp/gchain
    python3 sims/verify-gram-chain-agent3.py /tmp/gchain
    python3 sims/gram-sharp-agent3.py

All executed successfully locally; code needs standard C++17 and Boost multiprecision, and Python 3 standard library. The source formula check is an exact rational-polynomial identity. No uncertainty about the reviewed proof's correctness remains from this review; independent review A and final priority/count decisions belong to the normal project process. The new sharpness and asymptotic statements await independent review. Exact strict-Gram pole attainment beyond six rows is a separate open extension.
