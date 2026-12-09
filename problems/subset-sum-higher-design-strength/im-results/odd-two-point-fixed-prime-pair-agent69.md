# Odd two-deletion pair designs: an all-size obstruction at every fixed least prime

Agent 69, 2026-12-08. Issue #4276. Author-level analytic companion, not a counted original. No claim of external priority or a threshold independent of the least prime.

**Theorem.** For every fixed odd prime p there exists n0(p) such that, if G is a finite abelian group of odd order n>=n0(p) with least prime divisor p, after deleting any two distinct elements, the prescribed-sum k-subsets of the remaining n-2 elements cannot be a positive 2-design for any 2<=k<=n-4. The threshold is uniform in the group type, deleted pair, sum and block size, including bounded and arbitrarily slowly growing sizes. The elementary abelian case follows from A81's stronger [two-deletion singleton theorem](two-point-deletion-agent81.md); below is a proof for every other group type. The proof does not depend on the open higher-exponent singleton classification. In particular any unbounded sequence of counterexamples to the odd-order two-deletion pair conjecture must have least prime tending to infinity along a subsequence.

The main new mechanisms are a common-product Fourier contrast, a residue-sensitive replacement of a vanishing opposite-character moment by equal-character moments, and a singleton contrast at the remaining real resonance. The latter is essential: a direct transfer of the order-two argument misses simultaneous leading cancellations.

## 1. Exact contrast and notation

Translate the deleted points to {0,a}, a!=0, and let x be the translated sum. Write U=G minus {0,a}, v=n-2, N=n/p, H=dual(G), and use multiplicative characters. By complementation it suffices to take 2<=k<=(n-3)/2. Put B for the block count. A positive 2-design has singleton replication kB/v and pair replication lambda=k(k-1)B/(v(v-1)).

For a character chi of order e (all e odd), set

    P_chi(z) = product_(y in U) (1+z chi(y))
             = (1+z^e)^(n/e)/((1+z)(1+chi(a)z)),
    F_alpha(chi) = sum_(y in G) alpha(y) chi(y)/(1+z chi(y)),
    d_alpha(chi) = 1/(1+z)+alpha(a)chi(a)/(1+chi(a)z).
    A_alpha = sum_(y in U) alpha(y).

For nontrivial alpha, A_alpha=-1-alpha(a). By geometric expansion and orthogonality F_alpha=0 unless alpha lies in <chi>. If it does, take the unique 1<=i<e with chi^i=alpha^(-1); then

    F_alpha(chi)=n(-z)^(i-1)/(1+z^e).                 (1)

For nontrivial alpha,beta, the literal weighted ordered-distinct-pair incidence moment, multiplied by n, is

    [z^(k-2)] sum_chi chi(-x) P_chi
       ((F_alpha-d_alpha)(F_beta-d_beta)
           - sum_(y in U) alpha(y)beta(y) chi(y)^2/(1+chi(y)z)^2).

Under a 2-design this equals n lambda(A_alpha A_beta-A_(alpha beta)). Compare two pairs (alpha,beta) and (zeta,xi) of nontrivial characters with the **same product** alpha beta=zeta xi. The diagonal terms cancel exactly. Put

    Delta=alpha(a)+beta(a)-zeta(a)-xi(a).

Then A_alpha A_beta-A_zeta A_xi=Delta and

    d_alpha d_beta-d_zeta d_xi
      =Delta chi(a)/((1+z)(1+chi(a)z)).               (2)

The chi=1 contribution cancels exactly against the block-count correction, by binom(v-2,k-2)=k(k-1)binom(v,k)/(v(v-1)). We obtain the necessary identity

    0=[z^(k-2)] sum_(chi!=1) chi(-x) P_chi
        ((F_alpha-d_alpha)(F_beta-d_beta)
                -(F_zeta-d_zeta)(F_xi-d_xi))
      - Delta k(k-1)/(v(v-1)) [z^k] sum_(chi!=1) chi(-x)P_chi.       (3)

No pair/singleton unknown or trivial-character remainder survives.

Choose eta of order p. Low tests alpha,beta will be nontrivial powers of eta. Choose zeta of maximum character order E=exp(G)>p, and xi=alpha beta zeta^(-1). Both comparator characters have order >p: multiplication by an element of order dividing p cannot remove either a p-primary component of order >=p^2 or a nontrivial prime-to-p component of E. Moreover E>=p^2, since p is the least prime divisor of n and p divides E. In (3) the order-p full-F products come only from the line <eta>, and only for the low tests.

## 2. Uniform error bounds, for fixed p

Write k=p*l+r, 0<=r<p, J=floor((k-2)/p), and

    B_j=binom(N-4,j), D=B_J,

with negative indices zero. Thus J=l-1 for r=0,1 and J=l otherwise. For large N, every lower binomial index 0<=j<=J gives B_j<=2D: the reduced k bound puts J at most (N-1)/2, at most one beyond the middle pair of row N-4.

We use the following elementary uniform estimate, with p and b>p fixed. If M=floor(n/b), I=floor((k-c)/b)>=0 and J-I>=d>=0 throughout the range in question, then, for every fixed nonnegative integer L,

    (k+1)^L binom(M,I)/D = O_p,b,c,L,d(n^(-d)).       (4)

Indeed R=N-4-M grows linearly in n. Vandermonde bounds D below by binom(M,I) binom(R,J-I). Here J-I grows at least (1/p-1/b)k-O(1), and is <=R/2+O(1). On a fixed bounded k range the extra polynomial is bounded and the second binomial is Omega(n^d). For sufficiently large k the index difference is >=d+L and remains <=R-d-L, giving Omega(n^(d+L)) and absorbing (k+1)^L<=O(n^L). This establishes uniformity even for k tending to infinity arbitrarily slowly. With a central size k/n bounded away from zero the same argument gives arbitrary inverse powers of n.

For any odd e>=b, coefficients of a product of at most four factors (1+c z)^(-1), |c|=1, with (1+z^e)^(n/e-u), u=0,1,2, at degree <=k-s are bounded by O((k+1)^5 binom(floor(n/b),floor((k-s)/b))). Expand the geometric series and bound numerator binomials by monotonicity up to the middle of the larger row. The possible exponent -1 when e=n and u=2 is harmless: all relevant degrees are <e, so the numerator contributes only its constant term. Negative remaining degree means zero.

We claim that for k>=p+2, (3) is the order-p full-F product term plus O_p(nD), uniformly in G,a,x,k and the test choices, with just one restriction: at k=2p or 2p+1 use opposite low tests (beta=alpha^(-1)).

* At order p, the cross terms F d occur at at most p-1 characters, have a factor n, and after replacing each denominator by its degree-(p-1) complementary factor of 1+z^p, have numerator (1+z^p)^(N-4) times a polynomial of bounded degree/coefficient (depending only on p), possibly with a nonnegative monomial shift. Their total is O_p(nD). Equation (2) similarly bounds the deleted product terms for all at most n order-p characters by O_p(nD).
* The order-p block-count term has coefficients O_p(binom(N-2,l)). Its ratio to D is O_p(1) if l=J and O_p(N/(J+1)) if l=J+1, by the factorial ratio (all indices are near or below the middle). Multiplication by k(k-1)/(v(v-1))=O_p((J+1)^2/N^2) makes the sum over at most n characters O_p(nD).
* If an order e>p character supports a low full-F factor, p divides e, so e>=p^2 and the index i in (1) is at least e/p>=p. For two such factors the coefficient degree left in the numerator/denominator is k-i-j<=k-2p. At k<2p it is negative; at k=2p,2p+1 the opposite product requires i+j=e>=p^2>k, hence zero. For k>=2p+2 we have J>=2 and floor((k-2p)/p^2)<=J-2. To see the latter, k<=p(J+1)+1, and p(J-1)+1<p^2(J-1). Applying (4) with b=p^2,d=2 to the at most n such characters yields O_p(nD) including their n^2 factors.
* For comparator full-F products, zeta lies in <chi>, so chi is a generator of <zeta>, of order E>=p^2. The index i for zeta in (1) is a unit modulo E, and when i<=k each i determines at most one chi. Hence there are at most k contributing characters, not n. The degree left is <=k-2, and floor((k-2)/p^2)<=J-1 for J>=1. Equation (4) with d=1 absorbs the polynomial and k count and gives O_p(nD).
* Higher cross terms for low tests have degree left <=k-p-1 and e>=p^2, so the same index gap >=1 gives O_p(nD) after the n character count and the n factor. For a comparator of order d'>p, characters of order exactly d' supporting it have at most k possible contributing generators by the same unit-index argument; their index is bounded by floor((k-2)/(p+2))<=J, so (4) with d=0 absorbs the polynomial and k count. Characters of larger order have e/d'>=p, e>=p(p+2), index shift >=p-1; the preceding gap >=1 applies. These cross terms also total O_p(nD).
* All higher-order deleted product terms and block corrections have e>=p+2. Both floor((k-2)/(p+2)) and floor(k/(p+2)) are <=J: k<=p(J+1)+1<(p+2)(J+1). Equation (4) with d=0 gives O_p(nD) after summation; the block prefactor is <=1.

This proves the claimed error bound. In particular, in any sequence n->infinity with fixed p, the normalized error divided by n^2 D tends to zero. The three basic floor inequalities are checked in the Lean companion, not assumed from finite experiments.

## 3. Exact leading order-p coefficients

If chi has order p, the full-F product for low alpha,beta with indices i,j contributes, divided by n^2,

    chi(-x)(-1)^(i+j-2) [z^(k-i-j)] H_chi(z),
    H_chi(z)=(1+z^p)^(N-2)/((1+z)(1+chi(a)z)).       (5)

Let omega=exp(2*pi*i/p). Two exact formulas for the coefficient at degree pt+u, 0<=u<p, are:

* If chi(a)=1, (5)'s H coefficient is (-1)^u ((u+1) B_t-(p-1-u) B_(t-1)), by multiplying two copies of Q(z)=sum_(j=0)^(p-1)(-z)^j.
* If chi(a)!=1, put B'_t=binom(N-3,t). The coefficient is B'_t (-1)^u sum_(h=0)^u chi(a)^h for u<=p-2, and zero for u=p-1. Indeed a single 1+z^p cancels the two distinct linear factors, giving a polynomial of degree p-2; its coefficients below p-1 follow from geometric expansion.

Choose eta as follows. In type A, a is outside pG: choose eta(a)=omega and write eta(x)=omega^c. In type B, a is in pG and x outside pG: choose eta(a)=1 and eta(x)=omega. In type C, a,x both in pG: every order-p character annihilates both, so choose any eta. Such tests exist by duality on G/pG.

For rigor and convenience we prove asymptotic exclusion by contradiction. Suppose an infinite sequence of positive designs with n->infinity at the fixed least prime p exists. Pass to a subsequence with type, r, and (in type A) c fixed, and k/n->tau in [0,1/2]. First take k>=p+2. Let rho=tau/(1-tau). For fixed h>=0, B_(J-h)/D->rho^h (with rho^0=1); this remains true for bounded k when tau=0, interpreting negative indices as zero. Likewise B'_(J-h)/B'_J->rho^h, and B'_J/D->1/(1-tau). These are direct adjacent factorial ratios. Thus a test with nonzero normalized leading limit contradicts (3).

### 3.1. Sparse sizes: tau=0

For r=0,1 use opposite low tests. Their index sum is p. In type A the limiting coefficient divided by B'_J is

    (-1)^r (p*1_(0<=c<=r) - (r+1)),

nonzero since r+1<p. In types B,C it is (-1)^r(r+1) times the order-p phase sum (-1 or p-1), also nonzero. This also covers the exceptional sizes 2p and 2p+1 in the error bound.

For r>=2 choose equal tests alpha=beta=eta^u, 1<=u<p. For chi=eta^s write i=-u/s mod p in {1,...,p-1}. In (5) the sign from the two F factors is positive; the top binomial index J=l occurs only for 2i<=r. All other terms are lower by at least one index and disappear in the normalized limit.

In type A the remaining limit, divided by B'_J, is

    (-1)^r sum_(1<=i<=floor(r/2)) sum_(h=0)^(r-2i)
          omega^(-u i^(-1)(h-c)).

The exponent count vector is not constant: its total floor(r^2/4) is not divisible by the prime p (if r=2m it is m^2, if r=2m+1 it is m(m+1), with positive factors <p). Discrete Fourier inversion on F_p gives at least one u!=0 with nonzero coefficient. In type B the limit is (-1)^r sum_i(r-2i+1) omega^(u/i); the count vector has zero at residue 0 and positive total, so the same conclusion holds. In type C all phases are 1 and the limit is (-1)^r floor(r^2/4)!=0.

### 3.2. Positive density, type A: the residue p-1

For tau>0 and r<=p-2 the opposite tests again work: B'_(l-1)/B'_J has positive limit, and the same Ramanujan sum p*indicator-(r+1) is nonzero. But for r=p-1 the opposite coefficient is identically zero for every n. Equal tests resolve this exact cancellation.

Write p=2m+1. In (5) for i=1,...,m, define s=-i^(-1) mod p. Pair this index with p-i. After normalization by B'_l, the equal-test leading limit as a function of u!=0 is the Fourier transform at u of the real vector

    P_c - rho Q_c,

where P_c counts exponents s(h-c), 0<=h<p-2i; Q_c counts exponents -s(h-c), 0<=h<2i; both counts sum over i=1,...,m. The signs are positive for the first range and negative for the second, from the parity of the residual degree. Put c'=p-1-c. The two ranges are complementary after the change h -> c-h, giving Q_c=m*ones-P_c'. Thus it suffices to prove P_c+rho P_c' nonconstant.

Exactly,

    sum P_c=m^2,
    P_c(0)=floor((p-1-c)/2),
    P_c(2)=floor(c/2).

The coordinate 0 formula follows from h=c in the first interval; coordinate 2 requires h=c-2i mod p and is admissible exactly for 2i<=c. The primed counts swap these coordinates. Their averaged value at coordinates 0,2 is therefore (1+rho)(floor(c/2)+floor((p-1-c)/2))/2, whereas their mean over all residues is (1+rho)m^2/p. These differ: the floor sum is integer m or m-1 and 2m^2/p lies strictly between them. The vector is nonconstant, so a nonzero Fourier frequency exists, completing type A without a small denominator or a heuristic noncancellation assumption.

### 3.3. Positive density, types B and C

The opposite tests have limiting coefficient (up to the nonzero phase sum, sign, and positive normalization rho^(J-l+1))

    (r+1)-(p-1-r)rho.                              (6)

If this is nonzero we are done. Otherwise rho=(r+1)/(p-1-r)<=1; hence r<=(p-3)/2.

In type B use equal tests alpha=beta=eta^u as before. Let C_i be the real limiting H coefficient at degree k-2i divided by D. At least one C_i is nonzero: choose i with 2i=r+1 mod p, giving residual degree p-1 mod p and positive coefficient p times a binomial at an index differing from J by at most two. Its normalized limit is positive because rho>0. The order-p leading limits for u!=0 are the Fourier transform of the vector with entries C_i at nonzero residues 1/i and zero at residue 0. It is not constant, so some u works.

Type C has simultaneous cancellation possibilities and must be treated by a different moment, below.

## 4. Singleton rescue at the remaining resonance

For a 1-design the singleton weighted incidence sum equals (kB/v) A_alpha. Compare alpha=eta and a maximum-order comparator zeta; orthogonality, forcing one point and exact cancellation of chi=1 give

    0=[z^(k-1)] sum_(chi!=1) chi(-x)P_chi
             (F_eta-F_zeta-d_eta+d_zeta)
      -(A_eta-A_zeta) k/v [z^k] sum_(chi!=1) chi(-x)P_chi.           (7)

We are in type C, so all order-p characters have chi(a)=chi(x)=1. In this layer F_zeta=0, the full-F sum for eta uses each index 1,...,p-1 once, and the remaining difference of d's and A's is a common factor zeta(a)-1. Consequently the entire order-p layer in (7) is

    n S + (zeta(a)-1) L,

where L is real (its exact value is the order-p count times the coefficient of P_p/(1+z) at k-1 minus (k/v) times the coefficient of P_p at k), and

    S=[z^(k-1)] (1+z^p)^(N-1)/(1+z)^2 *
                     sum_(j=0)^(p-2)(-z)^j.                     (8)

Choose zeta of maximum order with zeta(a)=1 or exp(2*pi*i/d) for odd d>=3. Starting with any maximum-order character, replace it by a generator of its cyclic group: a unit modulo the evaluation order d extends to a unit modulo E by the Chinese remainder theorem. Thus the argument theta of zeta(a) may be taken in [0,2*pi/3]. For any real A,L, elementary orthogonal projection onto the direction perpendicular to zeta(a)-1 gives

    |A+L(zeta(a)-1)| >= |A| cos(theta/2) >= |A|/2.

If theta=0 the bound is immediate. This protects the full-F signal against the possibly large order-p deletion/block correction, without any bound on L.

Let J1=floor((k-1)/p), D1=binom(N-3,J1). In (8) use Q(z)^2 R(z), R=sum_(j=0)^(p-2)(-z)^j, times (1+z^p)^(N-3). Coefficient signs alternate, and their unsigned values count triples with two coordinates in [0,p-1], the third in [0,p-2].

If r=0, J1=l-1 and the normalized limit S/D1 is

    (p(p+1)/2-1) - ((p-1)(p-2)/2) rho >= 2p-2>0.

Here the two counts correspond to degrees p-1 and 2p-1; the latter also follows by complementing all three coordinates.

For r>=1 at resonance put q=p-1-r. Then rho=(r+1)/q, J1=l. The signed limit is (-1)^(r-1)(A0-A1 rho+A2 rho^2), where

    A0=r(r+1)/2,
    A1=(q^2+4qr+3q+r^2+r)/2,
    A2=q(q-1)/2.

These are the triple counts at r-1, p+r-1 and 2p+r-1. The middle count follows by subtracting the two first-coordinate upper-bound violations and the one third-coordinate violation from binom(p+r+1,2); no double violation is possible in the resonance range. The last follows by complementing all coordinates. Direct expansion gives the crucial exact identity

    A0-A1*(r+1)/q+A2*((r+1)/q)^2
            = -(r+1)*p^2/(2q) != 0.

Thus |S|>=c_p D1 along the subsequence for some c_p>0. The order-p contribution to (7) has magnitude at least n|S|/2.

All e>p terms in (7) are o(n D1): for k/n->tau>0 the binomial comparison (4) with b=p+2 (and D1 in place of D, identical Vandermonde proof) absorbs arbitrary fixed powers of n, including the character count, F factor, and geometric polynomial factors. This contradicts (7), finishing every positive-density residue.

## 5. Bounded boundary sizes

It remains to justify k<=p+1, since the error bound in section 2 assumed k>=p+2.

For k=2 a positive 2-design would require every pair to be a block, impossible for a fixed sum on at least three remaining points.

For 3<=k<p, all integers 1,...,k are units on G. Translation makes the number of j-subsets of the full group with a prescribed sum independent of that sum for 1<=j<=k. Force y in a block and expand the reciprocal factors at 0,a,y in the group algebra. Every coefficient with a positive full-group subset size is independent of y; the size-zero contribution is (-1)^(k-1) C_y, where

    C_y=#{(t,i,j): t>=1,i,j>=0,t+i+j=k,t*y+i*a=x}.

Every tuple determines exactly one y in G, so sum_G C_y=k(k+1)/2. For t=1 the k possible i's give k distinct y's (ord(a)>=p>k-1), at least one in U. For sufficiently large n, n-2>k(k+1)/2, hence there is also a zero in U. Singleton incidences are nonconstant.

For k=p, use opposite low and comparator tests in (3). The order-p leading coefficient is the nonzero phase sum over the line (residue 0). Higher low products and cross terms vanish by their minimal index shifts; higher comparator full products vanish since the opposite index sum E>=p^2>k. Comparator cross terms of exact order have at most k contributors, and larger orders have shift >=p-1 and vanish. Every other coefficient is O_p(1) apart from the n cross factor on at most O_p(1) characters; the order-p deletion/block terms are O_p(n). Thus the nonzero n^2 leading term dominates.

For k=p+1, p>=5, again use opposite tests. The leading magnitude is at least 2n^2: in type A the residue-one phase sum is p*indicator-2, and in types B,C the coefficient is -2 times the nonzero phase sum. The only possible error not O_p(n) is the higher low cross term at order p^2 with index p, i.e. chi^p=eta or eta^(-1). The degree left is zero; each has magnitude <=2n, and the two root sets have at most |H[p]| elements each. If roots exist then |H[p]|<=n/p. Their combined magnitude <=4n^2/p is strictly below 2n^2. All other bounds from k=p still apply.

For p=3,k=4 a direct elementary argument suffices for n>15. For distinct y,w in U set s=x-y-w and D0={0,a,y,w}. Completing pairs in the full group with sum s number (n-1)/2, because doubling is bijective. Deleting D0 leaves

    (n-1)/2-4+1_(s/2 in D0)
      + #{unordered pairs of distinct elements of D0 summing to s}.

There is an allowed pair with y+w=x, giving a positive correction. There is also an allowed pair with no correction: each of the ten equations s=2d or s=d+d' for d,d' in D0 has at most n ordered solutions, because one coefficient of y,w is 1 or 2 (a unit). At most 5n further ordered pairs are forbidden by y,w in {0,a} or y=w. Since n^2>15n, a generic pair exists. The two replication counts differ.

This completes the proof for all fixed least primes. Complementation preserves positive pair designs in the nontrivial size range, so no additional upper-size case is omitted.

## 6. Status and reproducibility

This is a new author-level partial theorem toward the unrestricted odd two-deletion pair obstruction. In combination with the existing all-even theorem it reduces any unbounded-order unresolved family to unbounded least prime, but does not give a single universal cutoff, nor a finite certificate for all small orders, nor a new original problem count. The asymptotic proof is analytic; independent mathematical review and scoped external priority remain pending. The [Lean scalar checks](../sims/OddPair69.lean) compile on Lean 4.36.0-rc2 with seven named axioms reports, only standard propext, Quot.sound and Classical.choice, no sorryAx. The [exact diagnostic](../sims/odd_pair_layer69.py) passed 499 coordinate identities, 224 singleton resonance identities, 19,461 floor comparisons and 13,507 coefficient identities. These are diagnostics, not finite evidence replacing the universal proof.
