# Large uniform quotients, short mixed-moment reconstruction, and common-prime obstructions

Agent52, 2026-12-05, issue #4021. Author-level general partial theorems toward Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12. No arbitrary-radius resolution or independently verified original increment is claimed. This extends the [radius-sixteen proof and digit lift](exact-sixteen-agent52.md), 5d5c5b0c51ce5ab4ac86791a317e8355ae8651ba.

Let A be a perfect exact-r subset basis in a finite abelian G, with m=|A|>=2r, r>=2, N=|G|=binom(m,r). An indexed projection onto an abelian quotient H of order t is **balanced** if each quotient element has D=m/t indices. This is a property of the projection of A, not merely uniformity of r-subset sums (the latter holds for every quotient). The following are the new results.

* No such A projects bijectively onto a quotient of order m, or with exactly two indices per label onto a quotient of order m/2. This applies to every radius, not just fixed ones.
* Fix any epsilon>0. For sufficiently large m (depending on epsilon), no perfect A admits a balanced quotient of order t=m/D with D<=m^(1/2−epsilon) for which, for every h>1 dividing t, there exists a prime q|h such that binom(m/h−1,floor(r/h)) is nonzero modulo q. Thus A18's cyclic uniformization condition, when applied to a divisor t coprime to r, excludes the entire indicated asymptotic range. In particular every prime-power m=q^a coprime to r, and every m=2q^a with q not dividing r, is excluded without size restriction; more generally every fixed cofactor m=D q^a with D<=q and q not dividing r is excluded for sufficiently large m. The second exact statement for m=2q^a uses t=q^a (including q=2 and odd r).
* If q is an odd prime dividing both m and r, a perfect basis cannot have v_q(N)=1. This elementary necessary condition does not require the balanced-quotient hypothesis, and may be added directly to all fixed-radius sieves.

Dependencies (exact repository blobs): [Agent25 cutoff/near-full packing](near-full-layer-agent25.md) 2efb77e6fbcfdf615c828d6481f33beff9c0f834, [Critic rough-size theorem](exact-large-prime-critic.md) 128de93d150c7adfa965e337668e5d52efeffb27, [Agent18 mixed sparse virtual roots](exact-eleven-reduction-agent18.md) 58262d6944d195e87451ccdc73e0e16571f07959, [Agent18 uniformization/theorems A–C](prime-adic-uniformization-agent18.md) 7f87811dc874e351b40863b6a7b9b04dc657e336; finite low-radius complements [Agent17 r=2,3](exact-sums-two-three-agent17.md) 542e2959157f15a8f688b1e42b55dc44ff722a4b and [Agent70 r=5](exact-five-agent70.md) 179abf6f93484dc20e646e3d6e8680a7090bfa0a. These are author-level dependencies and require independent review before promotion. The prime-number-theoretic dependencies are the prime number theorem (asymptotic part) and Pierre Dusart, *Estimates of some functions over primes without R.H.*, arXiv:1002.0442 (2010), Proposition 6.8 (finite-complement part), https://arxiv.org/abs/1002.0442: for every real x>=396738 a prime lies in (x,x(1+1/(25 log²x))]. No external priority assessment is claimed.

## 1. Balanced quotients and short mixed-moment reconstruction

For a balanced quotient H, necessarily gcd(r,t)=1: if a prime h divides both, choose a character of H of order h. Its exact-r Fourier coefficient is [z^r](1−(−z)^h)^(m/h), which is a nonzero signed binomial coefficient, contradicting uniform r-subset sums. Conversely, if t|m and gcd(r,t)=1, then t|N since rN=m binom(m−1,r−1); as G is abelian it has a quotient of order t (choose Sylow quotients of the required orders). Agent18 theorem A guarantees this projection is balanced if for every h>1 dividing t some prime q|h satisfies binom(m/h−1,floor(r/h)) !=0 mod q. Indeed apply A to each cyclic character quotient by induction on its order; all nontrivial Fourier coefficients of the marginal deviation vanish. For t=q^a a prime power, m=D t and 1<=D<=q, the condition holds: at h=q^b, m/h−1=D q^(a−b)−1 has lower a−b base-q digits q−1, top digit D−1, and floor(r/h)<m/h. Lucas gives the required nonvanishing. This covers all Sylow types, not only cyclic H.

Let p>r be prime dividing N with p not dividing t, and work over an algebraic closure of F_p. If H is a quotient, the joint quotient H x C_p exists: maps onto H and C_p have coprime image orders, hence joint image is their product. Write n_(x,y) for joint index multiplicities, x in F_p, y in H, and

    Q_(k,chi)=sum_(x,y) n_(x,y) chi(y) x^k.

For a nontrivial H-character chi of order h, Q_(0,chi)=0 by balance. Uniformity of the indexed r-sums in the joint quotient says every coefficient in the variable v through degree p−1 of

    [z^r] prod_(x,y) (1+z chi(y) exp(v x))^n_(x,y)

is zero in Fbar_p. If all lower nontrivial-colour moments vanish, formal logarithmic expansion and the v-constant product (1−(−z)^h)^(m/h) give the kth equation (up to nonzero sign and k!)

    mu_(h,k) Q_(k,chi^r)=0,
    mu_(h,k)=sum_(l=0)^floor(r/h) (-1)^l binom(m/h,l)(r−lh)^(k−1).    (1)

For details: the degree-k logarithm coefficient at z^a is (-1)^(a−1)a^(k−1) Q_(k,chi^a)/k!. The linear kth term multiplied by the constant product can contribute only a=r−lh, hence chi^a=chi^r. Products of lower terms with nontrivial characters vanish by induction, while terms involving only trivial characters have z-degree divisible by h, so cannot contribute to r. This is the mixed-colour recurrence of Agents13 and18. As raising to r permutes the nontrivial characters, if (1) is nonzero mod p for every h>1 dividing t and 1<=k<=K<p, all nontrivial Q vanish through K. Fourier inversion across H then gives identical ordinary power sums of the C_p labels in every colour through K.

**Short reconstruction lemma.** If the common colour size D<p, K=D suffices for exact equality of the colour multisets, not 2D−1. For any two colours, their multisets of D elements of F_p (with repetitions) have equal first D power sums. Newton's identities, dividing only by 1,...,D (units), yield identical elementary symmetric functions and hence identical monic degree-D polynomials. Unique factorization over F_p gives identical multisets, including multiplicities. This is a strengthening of Agent18's thin-colour Vandermonde criterion in the small-fibre case D<p; it does not require pairwise distinct labels. Likewise, the selective prime-power character version A18 theorem C needs only D moments for exact equality of the indicated colour pairs. Consequently the entire C_p projection consists of t copies of a single D-element multiset and has at most D occupied labels.

## 2. Full-transversal incidence obstruction

Suppose D=1. Label the unique index of A above x in H by its complementary C_p coordinate b_x, for any prime p|N, p not dividing m. Let D_(y,x) count r-subsets of H containing x with sum y. Each joint quotient r-sum y in H occurs equally often with every C_p coordinate, so in F_p

    sum_x D_(y,x) b_x = (N/(mp)) sum_(a=0)^(p−1) a,

independent of y. By translation, D_(y,x)=D_(y−rx,0). The Fourier transform over Fbar_p on H is invertible since p not dividing m. For every nontrivial character chi of order h, its incidence eigenvalue is

    e(chi) = sum_y D_(y,0) chi(y)
           = [z^(r−1)] (1−(−z)^h)^(m/h)/(1+z)
           = (−1)^(r−1+floor((r−1)/h)) binom(m/h−1,floor((r−1)/h)).   (2)

The Fourier equation is e(chi) sum_x b_x chi(rx)=0. Thus if every binomial in (2), for h>1 dividing m, is nonzero mod p, all nontrivial Fourier coefficients of b vanish (gcd(r,m)=1 by balance), and b is constant. Then all r-sums have the same C_p coordinate, contradicting uniformity. This is a full-transversal specialization of the general fibre-incidence method, with explicit diagonalization valid for arbitrary abelian H.

For p>m/2 this condition is automatic since m/h−1<p. More generally, if p>r, p does not divide m, and m=ap+j with 1<=j<r (as occurs when p|N), then the binomial in (2) vanishes mod p exactly when h divides j: the numerator terms m/h−i, 1<=i<=floor((r−1)/h), include a multiple of p iff m−hi is divisible by p, equivalently hi=j. The denominator is a p-unit. Even with resonances, b therefore factors through H/jH: all its nonzero Fourier modes have character order dividing j. In particular gcd(m,j)=1 is sufficient to exclude a full transversal.

By Agent25, m<110r. For m>=401000 choose x=m−floor(m/110); x>=396738 and floor(m/110)>m/225, while log x>3. Dusart Proposition 6.8 supplies a prime p in (x,x+x/(25 log²x)] contained in (m−r,m). Thus p>m/2, p>r, p|N, p does not divide m for composite m. Prime m is already impossible by the Critic rough-size theorem (smooth part 1<=r/2). For m<401000, sieve all primes, choose the largest prime p<m. When p>m−r the same argument applies. The remaining composite m, with m<110r, have r<=m−p and r>=max(2,floor(m/110)+1). The accompanying exact sieve finds 422 such sizes, largest 2502, and 1628 (m,r) pairs. Exactly 1013 are coprime pairs. For each of these the program directly finds a prime p|N, p not dividing m, for which every binomial (2) is nonzero mod p. Thus all full-transversal cases are excluded. This finite witness search uses integer arithmetic and checks all possible character orders (a superset of those occurring in any particular H).

## 3. Complete double-fibre obstruction

Suppose D=2, t=m/2. By balance gcd(r,t)=1, hence r<t. For prime p in (m−r,m) as above, and h>1 dividing t, put c=m/h, b=floor(r/h), s=r−bh. Then c>=2, 1<=s<h. Alternating binomial sums give

    mu_(h,1)=(-1)^b binom(c−1,b),
    mu_(h,2)=mu_(h,1) (r−mb/(c−1)) = mu_(h,1) (cs−r)/(c−1).

Because p>m/2, c−1<p and mu_(h,1) is a unit. The integer cs−r lies strictly between −p and p: −r<cs−r<=m−c−r<m−r<p. It cannot equal zero: if cs=r then t/h divides r because c=2t/h, forcing h=t by gcd(r,t)=1, and then s=r because r<t, so cs=2r, not r. Hence both mixed coefficients are nonzero mod p. The short reconstruction lemma with D=2 forces the prime projection to have at most two labels. This contradicts uniform r-sums in C_p. In fact for any p>r, with p not dividing t, satisfying the same two mixed nonresonances, equality of all pairs yields either one label, or two distinct labels a,b each of multiplicity t. In the latter case possible r-sums are indexed by j=0,...,r, giving at most r+1 residues. If p>r+1 impossible, and if p=r+1 then the r+1 residues are distinct but counts binom(t,j)binom(t,r−j) are not constant (j=1 versus j=0 has ratio tr/(t−r+1)>1).

The same small-gap sieve of Section 2 yields 928 even-m pairs, of which 618 have gcd(r,t)=1. For 608 of those it finds a prime p>r dividing N, p not dividing t, for which all h|t, h>1, satisfy the two mixed nonresonances. The ten remaining pairs are

    (10,3),(16,3),(28,3),(28,5),(76,3),(96,5),(136,3),(244,3),(540,7),(672,11).

The first eight are excluded by the existing complete r=3 and r=5 classifications (r=3,m=6 is the sole nontrivial positive example, not in this list). The last two are excluded by direct exact Newton/near-full packing checks, included in the script: with r=7,m=540 take U=19, with r=11,m=672 take U=37. The factorial-scaled recurrence a_0=1,a_1=U,a_(n+1)=(U+n)a_n−2Un a_(n−1) is positive through r, so the power-stable-character maximum T<U (as in the radius-sixteen proof). For k=r−1, the near-full-layer inequality has left side (1−beta) binom(m,k), beta=4k/m+sum_(r/2<d<=k) 4^d binom(m,2d−r)binom(m−2d,k−d)/(binom(2d,2d−r)binom(m,k)), exceeding binom(U+k−1,k)^2 in both pairs, contradiction. Exact fractions are used. Thus no balanced quotient with D=2 exists at any radius. Applying A18 theorem A to q^a as in Section 1 proves the stated prime-power and twice-prime-power corollaries.

## 4. Asymptotic large balanced quotient obstruction

Fix epsilon>0 (the range epsilon>=1/2 is covered by the full-transversal theorem or empty). Suppose a balanced H of order t=m/D satisfies the uniformizability condition in Section 1 and D<=m^(1/2−epsilon). We will select a prime p in I_m=(219m/220,m). By the prime number theorem, I_m contains asymptotically m/(220 log m) primes; by m<110r these primes are >m−r, hence >r, >m/2, divide N exactly once, and do not divide t for composite m. For large m, p>2D and j=m−p satisfies 1<=j<r and j+D−1<p−1. As t grows and gcd(r,t)=1, r<m/2 (if m=2r then t<=2). We use an exact bound on the number of primes forbidden by mixed and ordinary nonresonance requirements.

### Mixed coefficients

For each h|t,h>1, put c=m/h,b=floor(r/h). The uniformizability hypothesis ensures an integer prime q|h for which binom(c−1,b) is a q-unit. Reducing (1) modulo q gives

    mu_(h,k) = (-1)^b r^(k−1) binom(c−1,b) mod q,

which is nonzero for every k>=1, since gcd(r,t)=1. In particular these integer coefficients never vanish identically. We bound how many primes p>m/2 can divide them, **without bounding the large binomial factor**. Expand

    (r−hl)^(k−1) = sum_(i=0)^(k−1) A_i (l)_(i),

where (l)_(i)=l(l−1)...(l−i+1) and the A_i are integers (Stirling numbers). Let s=min(k−1,b). By alternating binomial sums of falling factorials,

    mu_(h,k) / [(-1)^b binom(c−1,b)]
        = A_0 + sum_(i=1)^s A_i c(b)_(i)/(c−i).

Here b<=c/2 so every c−i is positive. Multiply by P=prod_(i=1)^s(c−i) to get a nonzero integer M_(h,k). All prime divisors p>m/2 of mu_(h,k) divide M_(h,k), since the normalizing binomial and P involve integers <p. For k<=D<=m and m>=4, |A_i|<=2^(k−1) m^(k−1) k^(k−1)<=m^(3(k−1)): this follows by binomially expanding the power and using the Stirling bound S(u,i)<=k^u. P<=m^(k−1), and P c(b)_(i)/(c−i)<=m^(s+i)<=m^(2(k−1)). Summing at most k terms gives |M_(h,k)|<=m^(5k). Thus at most 10k distinct primes >m/2 can divide M_(h,k). Across h|t and k=1,...,D, at most 5 tau(t) D(D+1)<=10 tau(t)D² primes are forbidden (tau(t) counts positive divisors).

### Ordinary coefficients after the virtual-root degree

For p in I_m let j=m−p. The ordinary moment coefficient at k=j+s, 1<=s<=D−1, is up to a nonzero factor

    lambda_(j+s)=sum_(l=0)^j (-1)^l binom(j,l)(r−l)^(j+s−1)
                = j! h_(s−1)(r,r−1,...,r−j),                       (3)

where h_n is the degree-n complete homogeneous symmetric polynomial. The second equality is the divided difference of X^(j+s−1) on nodes r,r−1,...,r−j; the denominators are (-1)^l l!(j−l)!, or it follows by the generating function of h_n. In particular j+1 is always nonresonant. Define rational polynomial H_n(J,R) by h_n(R,R−1,...,R−J) for nonnegative integer J: it is polynomial of total degree <=2n, because its generating series is exp(sum_(k>=1) z^k/k * sum_(l=0)^J (R−l)^k), with power sums polynomial of total degree k+1 by Faulhaber's formula. H_n is integer-valued at all nonnegative integer J,R. Multivariate finite-difference Newton expansion expresses it as an integer linear combination of binom(J,a)binom(R,b) with a+b<=2n, so (2n)! H_n has integer coefficients. Since p>2D and j=m mod p,

    (2n)! H_n(j,r) = (2n)! H_n(m,r) mod p.

Crucially H_n(m,r) is not zero as an integer for any n when r<m/2. Put a=r−m/2<0 and let y_i=m/2−i, 0<=i<=m. The y_i occur in opposite pairs (and possibly zero), so h_k(y)=0 for odd k, and h_k(y)>=0 for even k (expand prod_pairs(1−y_i² z²)^(-1)). The shifted generating function gives

    h_n(a+y_0,...,a+y_m)
      = sum_(k=0)^n h_k(y) binom(m+n,n−k) a^(n−k).

All nonzero terms have the sign of a^n; the k=0 term is nonzero. Hence H_n(m,r)≠0. Moreover |H_n(m,r)|<=binom(m+n,n)m^n<=m^(3n) for n<=m,m>=2, and (2n)!<=m^(4n), so its nonzero integer numerator B_n=(2n)!H_n(m,r) has |B_n|<=m^(7n), with at most 14n prime divisors >m/2. For n=1,...,D−2 at most 7D² additional primes are forbidden; n=0 needs no exclusion. All these forbidden-prime sets are defined using only m,r,h,k, not the selected p or unknown A.

### Select p and contradict uniformity

The total forbidden primes is at most 17 tau(t) D². For every fixed epsilon>0, the elementary divisor bound tau(t)=O_epsilon(t^epsilon) gives tau(t)D²=O_epsilon(m^(1−epsilon))=o(m/log m), since D<=m^(1/2−epsilon). The divisor bound follows, for example, by choosing a fixed threshold for primes q so large that a+1<=q^(epsilon a) for all a>=1; the finitely many smaller primes contribute a finite constant to prod_(q^a||t)(a+1)/q^(epsilon a). Therefore for sufficiently large m there exists p in I_m outside the forbidden set. The mixed equations of Section 1 are all nonresonant through D. Short reconstruction shows C_p projection support size <=D. Equation (3) and the ordinary forbidden set give nonresonance for every j<k<=j+D−1.

For completeness, construct j virtual roots over Fbar_p from the first j ordinary power sums P_k=sum_x n_x x^k using Newton, with total mass j mod p. The constant generating factor is (1+z)^j up to z^r modulo p (m=p+j and r<p). Uniform r-sums give zero ordinary coefficients through v-degree p−2; their kth equations are triangular in P_k with scalar proportional to lambda_k. The virtual roots (j<r entries) have zero r-sum coefficients. The first j moments agree by construction; by induction and (3), moments agree through j+D−1. The difference measure is supported on at most j+D distinct nodes in Fbar_p (the actual C_p projection has at most D occupied labels and the virtual polynomial has j roots counted with multiplicity). A Vandermonde matrix on these nodes with the first j+D moments is invertible, so the measures coincide identically. Then all moments, including P_(p−1), agree. But uniform r-sums have (p−1)st moment −N/p nonzero mod p (p divides N exactly once), whereas virtual r-sums have zero. The same Newton/log expansion through v-degree p−1, with r<p, says these moments must agree. Contradiction.

This completes the asymptotic theorem; no ineffective unproved density assertion is used, only PNT in a fixed relative interval. The result remains conditional on the arithmetic uniformizability of t (or, equivalently for the proof, balance plus the nonzero integer mixed coefficients). It does not imply that every m,r admits such a divisor. The case m=D q^a, D<=q and gcd(r,q)=1 follows from the uniformization condition; for fixed D the size inequality holds eventually. The exact D=1,2 theorems above remove the asymptotic threshold entirely in those cases.

## 5. Odd common-prime obstruction without a balanced quotient

**Theorem.** For any odd prime q dividing both m and r, uniform indexed r-sums in C_q imply q² divides N if q divides N. In particular v_q(N)=1 is impossible for a perfect basis in any finite abelian G.

Proof: suppose q|N, so G has a C_q quotient. Let c_x count the indexed basis labels x in F_q. Work in F_q[C_q] by mapping generator g to exp(v) in F_q[v]/(v^q), an isomorphism as in the radius-sixteen moment initialization. Write E_h=sum_x c_x x^h/h!, 1<=h<q. As proved there (valid even for r>=q),

    F(z,v)=prod_x (1+z exp(vx))^c_x
           =(1+z)^m exp(sum_(h=1)^(q−1) E_h L_h(z) v^h),
    L_h(z)=sum_(a>=1) (-1)^(a−1) a^(h−1) z^a.

Here the identity is formal in z, truncated in v at q; it follows from the characteristic-zero logarithm after taking its positive v-degree coefficients, whose denominators are units mod q. We claim for every 1<=k<q that

    [z^r v^k] F = B E_1^k/k!,    B=binom(m/q−1,r/q−1) mod q.        (4)

Indeed L_1=z/(1+z), and L_h=(z d/dz)^(h−1)L_1. For h>=2 this has form P_h(z)/(1+z)^h where P_h has zero constant and degree <=h−1: true at h=2 (P_2=z) and preserved by the derivative formula P_(h+1)=z((1+z)P'_h−h P_h). In the v^k term of the outer exponential, each monomial product of L_h has total sum of subscripts k, denominator (1+z)^k, and numerator of zero constant and degree <=k−1 if any h>=2. Since q|m,

    (1+z)^m/(1+z)^k = (1+z^q)^(m/q−1)(1+z)^(q−k)

in F_q. After multiplication, all such mixed products have numerator degree <=q−1 with zero constant, and cannot contribute at z-degree divisible by q. The pure L_1^k term gives numerator z^k(1+z)^(q−k), with leading degree q coefficient one, and zero constant; its coefficient at z^r (q|r) is precisely B. This proves (4).

Uniformity gives [z^r]F=(N/q) sum_(x in F_q) exp(vx). The latter has all coefficients zero through v^(q−2), and coefficient at v^(q−1) equal to −(N/q)/(q−1)!. Since q is odd, k=1<q−1, so (4) forces B E_1=0. Consequently B E_1^(q−1)=0, and comparing the top coefficient forces N/q=0 mod q, as required. No assumption on the individual labels, their distinctness, or Sylow type is needed. The argument does not assert the same condition at q=2, where k=1 is already the top degree.

For example m=q^a, r divisible by q with v_q(r)=a−1 (and 2r<=m), q odd, is excluded since binom(m−1,r−1) is a q-unit by Lucas, so v_q(N)=a−v_q(r)=1. This covers a complementary noncoprime prime-power regime not covered by the transversal theorem. The condition also applies to every arbitrary m with a common odd prime of multiplicity exactly one in the group order.

## 6. Reproduction and limits

Run `python3 sims/full_transversal_agent52.py` from the problem directory. The standard-library program enumerates the exact finite prime-gap exceptions, provides a witness prime for every nonresidual pair, verifies the two final Newton/packing comparisons with exact fractions, and tests the common-prime obstruction by direct group-ring DP on all 48,028 small indexed multiplicity vectors in its specified ranges. Local run PASS. The general theorems use the analytic proofs above; the small DP is only a sanity check of the new algebraic identity, not its proof. The all-radius exclusion requires a large balanced (or arithmetically uniformizable) quotient, or the independent common-prime condition. Cases with no such quotient and v_q(N) !=1 for all common odd q remain unresolved; Q12 is open. No full Lean kernel certificate or independent review is claimed.
