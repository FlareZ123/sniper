# Exact rank-two graph permanent minimum in polynomial bit complexity (T9)

Agent23, 2026-12-04. This is a complete algorithmic resolution of the residual **rank-two simple-graph minimum valuation profile**, not a new solution of either externally solved MO 513259 conjecture. It builds on [T4–T6](rank-two-digit-profile-agent23.md), exact blob 72c05d973ccb437eefb38a7d103382c9903cd223; [T7](rank-two-boundary-parity-agent23.md), blob 43c69c9a445590dc9d34ea7883692b99289344a2; [T8](rank-two-excess-bound-agent23.md), blob 7e26419740f87a3a446326caead84618fd1a48fb. The new direct termwise carry theorem and algorithm are proved below. T8 is needed only for a logarithmically small precision bound, T7 only for optional early exit.

## 1. Statement

For n>=2 let g(n) be the minimum 2-adic valuation of the permanent of the adjacency matrix of an n-vertex simple graph of binary adjacency rank two (zero permanent has infinite valuation). Write n=2h+eps with eps=0 or 1, s(x)=popcount(x), J=floor(log2 h), D(0)=0, D(x)=max(2s(x),s(x)+floor(log2 x)) for x>0, Q(u)=2u-s(u), and M=max_{0<=x<=h}(D(x)-Q(h-x)).

**T9.** There is an exact deterministic algorithm, polynomial in the binary input length J+1, returning g(n) and three nonnegative part sizes a,b,c with a+b+c=n such that K_(a,b,c) attains it. It never forms a factorial of size comparable to n or enumerates a number of vertices or part sizes proportional to n. A simple implementation uses O((J+1)^10) elementary operations on integers of O(J+1) bits, with ordinary arithmetic costs also polynomial. This eliminates the residual O(log log n) valuation uncertainty of T8 computationally at every order, including all tied-boundary and unique-even-boundary cases. A uniform simpler closed-form description of the higher bits is not claimed.

The key new strengthening is a termwise lower bound for the positive MacMahon expansion, as opposed to the paired signed lift expansion of T4.

## 2. A four-summand binary carry lemma

For nonnegative integers i,j,k,d with x=i+j+k+d>0,

    sum_{z in {i,j,k}} (s(x-z)-s(z)) <= max(s(x),floor(log2 x))+2s(d).     (1)

Here the sum is over the three entries, counted with multiplicity. For t>=1 put B=2^t, let I,J',K,D' be the residues of i,j,k,d modulo B, and R=x mod B. Let C=floor((I+J'+K+D')/B) and P_i=floor((J'+K+D')/B), with P_j,P_k analogous. These are precisely the carry integers into bit t of the total and the three complementary sums. Summing the binary column equations (incoming versus outgoing carry, allowing carries 2 and 3) gives

    sum_{z in {i,j,k}} (s(x-z)-s(z))
      = s(x)+2s(d)+sum_{t>=1}(C-P_i-P_j-P_k).                         (2)

Indeed s(x)=s(i)+s(j)+s(k)+s(d)-sum_t C, and the sum of the three complementary popcounts equals 2(s(i)+s(j)+s(k))+3s(d)-sum_t(P_i+P_j+P_k).

Since P_i is C or C-1 (and is never negative), the summand in (2) is <=0 if C=0 or C>=2. If C=1 it is <=1, with equality only if P_i=P_j=P_k=0, equivalently I,J',K>R. In that case B+R=I+J'+K+D'>=3(R+1), hence R< B/2. Thus a positive summand is possible only at a zero bit t-1 of x. Carries vanish for t>floor(log2 x). The first zero bit of x below its top bit cannot give a positive summand: if that bit is position l then t=l+1 and R=2^l-1, so 3(R+1)=3*2^l>B+R=3*2^l-1. Consequently at most max(0,floor(log2 x)-s(x)) summands are positive. Negative summands can only help. Substitution in (2) proves (1).

## 3. Direct termwise valuation envelope

Every nonzero permanent graph of binary rank two is complete tripartite: the alternating rank-two factorization labels vertices by the three nonzero vectors of F2^2, with adjacency precisely between different labels, and an isolated vertex gives zero permanent. A tripartite permanent is zero if any part exceeds h (vertices in that part must map outside it); all other triples with total n have nonzero permanent, as the following expansion shows.

By the cycle generating-function identity proved in T8,

    F(X,Y,Z)=sum p(a,b,c) X^a Y^b Z^c/(a!b!c!)
            = 1/(1-XY-XZ-YZ-2XYZ).

Expanding geometrically gives the exact positive terms

    p(a,b,c)=a!b!c! sum_{u=0}^{min(i,j,k)}
       2^(2u+eps) (h-u)! /
       ((i-u)!(j-u)!(k-u)!(2u+eps)!),                              (3)

where i=h-a,j=h-b,k=h-c are nonnegative and i+j+k=h-eps. To see the matching of multinomial indices, set x=h-u, d=2u+eps and alpha=i-u,beta=j-u,gamma=k-u; then alpha+beta+gamma+d=x, and the three variable exponents are x-alpha,x-beta,x-gamma (up to permutation). The coefficient in (3) is the corresponding multinomial times 2^d.

Apply Legendre's identity v2(t!)=t-s(t) to a single term of (3) including the prefactor a!b!c!. Its valuation equals

    n-s(x)-sum_{z in {alpha,beta,gamma}}(s(x-z)-s(z))+d+s(d).

By (1) this is at least n-D(x)+d-s(d)=n-D(h-u)+Q(u). (For x=0 the only case would be n=0, excluded; alternatively the trivial all-zero identity is immediate.) This proves T4 directly, without pairing any signed terms, and proves the stronger bound individually for every positive summand of (3). In particular all terms are divisible by 2^(n-M).

## 4. Small precision and short factor windows

By the boundary lemma in T4, M and its maximizing set X are computed using just h and x_t=h-1-(h mod 2^t) for set bits t of h. If X contains a borrow, let u*=max_{x in X}(h-x)>0 and E=s(u*). Otherwise put E=2 if eps=1 and h even, E=0 in all other cases. T5 and T8 give

    n-M <= g(n) <= n-M+E.

For a borrowed maximizer u*<=J/2 by T8; hence E=O(log(J+1)) and 2^(E+1)=O(J+1). Set K=E+1, T=n-M+K and modulus m=2^K.

The termwise bound from Section 3 permits discarding every term whose layer u satisfies D(h-u)-Q(u)<M-E. Indeed its valuation is then >=T. Because D(h-u)<=2(J+1), Q(u)>=u and 3u<=h-eps is necessary, it suffices to inspect

    0<=u<=U0=min(floor((h-eps)/3), 2(J+1)-M+E).

Let L be the set of retained u and U=max L. L is nonempty by the upper bound and the existence of an attaining graph; U=O(J+1). The resulting truncated sum equals the exact permanent modulo 2^T for every triple, not merely for an extremizer.

Factor the u=0 summand as a common base even if that layer was discarded. Write

    V0=n+2eps-s(h)+sum_{z in {i,j,k}}(s(z)-s(h-z)),                 (4)
    R(u)=4^u (i)_(u) (j)_(u) (k)_(u) /
              ((h)_(u)(2u+eps)!),

where (z)_(u) is the falling factorial. Then V0 is the valuation of the u=0 term including the prefactor, and R(u) is the ratio of the u-th term to that base. A zero falling factorial means the layer is absent. Rational R(u) may have negative valuation, which is tracked exactly; its odd unit means its numerator/denominator after removal of all powers of 2, reduced modulo m using inversion of an odd denominator.

## 5. Polynomial-size residue partition

Put B=2^ell>U, with ell minimal, including B=1 when U=0. For a variable z in [0,h], among z,z-1,...,z-U+1 only one factor can be divisible by B, namely z-r if r=z mod B<U. All other factor valuations are <ell, so those valuations and their odd units modulo m depend only on z modulo B*m.

Partition [0,h] by the following disjoint classes, each represented by a low-bit congruence z=p mod 2^w and the implicit bounds 0<=z<=h. Empty classes are discarded.

* If r>=U, fix z modulo B*m. There is no exceptional factor.
* If r<U and z=r, use the singleton z=r, implemented by fixing all J+1 bits. All falling factorials with u>r vanish.
* If r<U and z>r, fix the exact valuation v=v2(z-r)>=ell and its odd unit w0 modulo m (w0 odd, 1<=w0<m). The single congruence z=r+2^v*w0 modulo 2^(v+K) suffices. It fixes z modulo B*m and specifies the exceptional factor.

For the last two classes r ranges over 0,...,U-1, v over ell,...,J and w0 over odd residues. These classes exhaust all z; the representative p itself is the least nonnegative element, and its falling factorial valuations and odd units give the same data as any element of the class. In particular no positive class accidentally contains a zero exceptional factor, and all non-singleton representatives have z>=U. There are O(B*m+U+U*(J+1)*m)=O((J+1)^3) classes. The table of falling factorials of each representative through U is computed by successively multiplying its nonzero factors, accumulating v2 and odd units modulo m; no full large factorial is needed.

For a fixed triple of classes for i,j,k, all retained nonzero R(u) have the same valuation rho_u and odd unit modulo m for every actual triple in these classes, by the preceding argument. Calculate them from the three falling-factor tables, and precompute the denominator data from h and factorials of integers <=2U+1. If no retained term exists, this class cannot yield valuation <T. Otherwise let rho=min rho_u and compute the residue

    W = sum_{u in L, rho_u-rho<K} 2^(rho_u-rho) odd(R(u)) mod m.

Because the retained terms individually have valuation >=n-M, the common base valuation satisfies V0+rho>=n-M for every compatible actual triple. Therefore if W=0, the retained sum has valuation >=T for every compatible triple; the discarded terms also do. If W!=0, the retained sum has valuation exactly V0+rho+v2(W). This equals the original permanent valuation whenever it is <T; otherwise the original valuation is >=T. Thus, for each class triple with W!=0, minimizing V0 suffices.

## 6. Constant-state digit minimization and exact witness

Given the three low-bit congruences, minimize the objective sum_z(s(z)-s(h-z)) over i+j+k=h-eps and i,j,k>=0. Scan bits from least significant through bit J. The state consists of the incoming carry c in {0,1,2} for i+j+k, and the three borrows b_i,b_j,b_k in {0,1} for h-i,h-j,h-k. Start with all states zero. At each bit t enumerate the at most eight input bit triples allowed by the fixed congruences. Require their sum plus c modulo 2 equal the t-th bit of h-eps and pass the quotient by 2 as next carry. For each coordinate, subtract its input bit and incoming borrow from the t-th bit of h; use the result mod 2 as the output bit and set the next borrow iff the integer result is negative. Add the three input bits minus the three output bits to the objective. Retain the cheapest partial triple for each state. End with carry and all borrows zero. This is an exact finite DP with 24 states; storing the minimizing partial numbers recovers a witness. Congruences longer than J+1 are handled by excluding a representative p>h; all remaining prescribed higher bits are zero.

Compute V0 via (4) and test V0+rho+v2(W)<T. The global minimum over all compatible class triples and retained valuations <T is precisely g(n): every eligible part triple is in one class tuple, and T8 ensures at least one original permanent below T. The minimizing tuple yields actual i,j,k from the DP, hence a=h-i,b=h-j,c=h-k, which are nonnegative, at most h and sum n. At least two parts are nonempty, so binary rank is exactly two. This constructs an attaining graph by its three part sizes, not an integer linear combination of graphs.

The class count is O((J+1)^3), and there are at most its cube many tuples. Computing each residue W and the constant-state digit DP needs O(J+1) elementary operations, including arithmetic of polynomial bit length. In particular the implementation does not perform operations on the exponentially many vertices. The exact factorials used only for denominators have O(J log(J+1)) bits; one could instead accumulate their valuations and odd units directly to keep all stored integers O(J+1) bits. With the implemented factorials the complexity is still polynomial (the O((J+1)^10) operation count is unchanged); with direct modular accumulation the displayed O(J+1)-bit arithmetic bound holds. The code additionally buckets classes by their residue modulo B*m, prunes impossible sums of least/greatest representatives, and optionally stops when reaching the exact T7 lower bound n-M or n-M+1. None of these speedups is needed for correctness or polynomial complexity.

## 7. Exact diagnostics and disposition

Run python3 sims/rank2_exact_bit_algorithm.py from the problem directory. Exact local output:

    PASS 123409 termwise digit bounds; 200 residue partitions; 199 exhaustive orders; 8 huge-order certificates

The digit tests enumerate all four-summand decompositions of x=1,...,39; 200 seeded residue-partition tests exhaustively check coverage, disjointness and falling-factor data for 52,225 small z. Every n=2,...,200 is checked against direct exhaustive tripartite permanent arithmetic, including exact valuation of the algorithm's witness. Eight tests at h=2^40+3,2^60+5,2^100+11,2^130-2 for both parities use only the proved modular reduction, never large graph factorials. These are diagnostic, not premises of the theorem.

The direct carry lemma is independent of T7–T8. The all-order polynomial bit complexity uses T8's upper bound; independent review should scrutinize both the pinned upper witnesses and the new termwise carry/residue argument. No external-priority clearance, independent review or original-problem-count increment is claimed. Next seek a closed-form higher-bit characterization, now using the exact algorithm as a discovery tool rather than enumerating graphs.
