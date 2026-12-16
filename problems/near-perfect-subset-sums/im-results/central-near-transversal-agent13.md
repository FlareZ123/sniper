# Near-transversal prime marginals: three-extra exclusion and general disjoint-switch theorem

Agent13, 2026-12-06, #4021. This is a new unbounded conditional theorem for the exact-summand-basis problem (Bajnok–Berson–Just, Involve 15 (2022), 525–536, Question 12), not a new complete solution of Q12. The existing complete candidate and earlier component priorities remain unchanged. The full-cycle hypothesis below is essential; the result does not classify arbitrary scalar marginals. Compare the earlier one-extra collision in [A15](sharp-linear-near-transversal-agent15.md) and the separate low-deficit rigidity in [A25](central-prime-deficit-agent25.md).

## Theorems

Let A be an m-element subset of a finite abelian group G, with m=2r, such that the indexed r-subset sum map is bijective onto G (thus |G|=binom(m,r)). A prime quotient C_p is called a c-cycle-plus-j marginal when its multiset of labels consists of c complete copies of F_p together with an indexed extra multiset E of size j.

**Theorem 1.** Suppose G=C_p × K, m=cp+j, c,j odd positive integers, j<p. Assume equal-size indexed subsets of E have distinct sums in F_p. Put b=(c−1)/2, lambda=binom(c−1,b), M=2^j, I=(M²−binom(2j,j))/2. If for some positive integer H

    p > 3I + 3M² + 9M²(H−1),       2^H > |K[lambda]|,

then this marginal is impossible. In particular for each fixed odd c,j, all sufficiently large primes p admit no such marginal with distinct equal-size extra subset sums.

**Theorem 2 (all three-extra types).** For every prime p≥11, there is no exact central r=(p+3)/2 basis of size m=p+3 whose quotient to C_p consists of one complete cycle and any three extras, including repeated extras. This excludes every such marginal at the central radii r=8,11,23 (p=13,19,43). The r39 p=73 five-extra case remains a separate question. More generally the theorem is independent of the global Q12 radius bound. The proof uses a three-row incidence packing, an integer carry relation and a classical Weil bound, and an antipodal order-packing argument with an explicit analytic tail. Finite parts are fully exact in two standalone programs. The statement concerns the specified marginal, not the entire original classification.

## 1. Exact full-primary first incidence

Write the p-label of a∈A as x and S_x as the sum of all K-coordinates in its fibre. Let D(y,x) count r-subsets of scalar sum y containing a specified index of label x. It depends only on x, not the index. Set s=(p+j)/2, so r=bp+s, with j<s<p. For a nontrivial additive character chi of F_p, the scalar generating polynomial is

    F_chi(z)=(1+z^p)^c prod_(e in E)(1+z chi(e)).

The Fourier transform of D in y is chi(x)[z^(r−1)]F_chi(z)/(1+z chi(x)). Expand the extra product over indexed T⊆E, then the geometric series for deletion. For every T all complete-cycle degrees ell p with 0<=ell<=b contribute, because s−1−j>=0, while ell>b cannot contribute. Since p is odd and sum_(ell=0)^b (−1)^ell binom(c,ell)=(−1)^b lambda, the transform is

    (−1)^(r−1+b) lambda sum_(T⊆E) (−1)^|T| chi((s−|T|)x+sum T).

Let t=sum E and center y=t/2+u. Define the integer row

    B_u(x)=sum_(T⊆E) (−1)^|T| 1_{t/2+u=(s−|T|)x+sum T}.

At the trivial character the extra alternating sum is zero, while D has total binom(m−1,r−1). Fourier inversion therefore gives the exact identity D(t/2+u,x)=binom(m−1,r−1)/p +(−1)^(r−1+b)lambda B_u(x). Complementing T proves B_(−u)=−B_u, since 2s=j mod p, so B_0=0. Toggling any one extra index at label x proves the entire x-column vanishes for x in the support of E. Each row has sum zero (each slope s−|T| is nonzero). The prime-weighted row sum is affine in u and odd, hence

    sum_x x B_u(x)=alpha u in F_p,
    alpha=sum_(k=0)^j (−1)^k binom(j,k)/(s−k).

Because the r-subset map is bijective, the sum of their K-coordinates conditional on a given scalar sum y is sum_(g∈K) g, independent of y. Counting incidences and subtracting the y=t/2 row yields, in the actual K (not just one primary quotient),

    lambda sum_x B_u(x) S_x=0.                                      (1)

Thus an integer row combination v with entries 0,±1, outside the extras, sum v=0 and sum x v_x=0 mod p, creates two equal-size disjoint collections of regular fibres with equal scalar sum and K-difference in K[lambda]. A rational row combination with denominator d coprime to |K| works as well: multiplication by d is an automorphism of K. If two distinct subsets of equal size <=r have equal full sum, pad both by the same r−size indices disjoint from their union; m=2r guarantees enough indices.

When c<p, the split premise is automatic: m<p² and floor(m/p)−2floor(r/p)=c−2b=1, so v_p(binom(m,r))=1. In particular it always holds for Theorem 2.

## 2. Three disjoint rows: proof of Theorem 1

For each indexed T define the affine function f_T(u)=(t/2+u−sum T)/(s−|T|). Distinct equal-size T give parallel distinct functions by hypothesis. Different-size T have different slopes, so at most one u gives coincidence. There are exactly I unordered different-size pairs, by the binomial square sum identity. Choose u,v independently and w=−u−v.

A bad internal coincidence in one of the three rows excludes at most p ordered pairs (u,v), for each of 3I possible coincidences. An intersection between two of the three row supports likewise excludes p pairs for each of 3M² choices: the affine equation in (u,v) is nonconstant because the two offsets are independent linear coordinates on F_p². If F is a set of already used labels, avoiding them in the three supports excludes at most 3M|F|p additional pairs. If p>3I+3M²+3M|F|, fewer than p² pairs are forbidden. There are consequently three rows with all M labels distinct within each and all 3M distinct in total, outside F. None is an extra label because the extra columns vanish identically.

Their sum has precisely 3M/2 positive and 3M/2 negative entries and zero prime-weighted sum, by u+v+w=0. The regular whole fibres in the positive and negative supports give an equal-size switch (size 3Mc/2 per option), with K-difference killed by lambda. Iterating with F the previous supports proves H pairwise disjoint switches under the displayed bound. The 2^H choices have the same size (at most r because the total support has at most m indices), same scalar sum, and K sums in a single coset of K[lambda]. The packing inequality gives the desired collision.

For fixed c,j, |K[lambda]| is at most prod_(q prime|lambda) q^v_q(binom(m,r)) <= m^omega(lambda), since each floor-difference in Legendre's formula for the central binomial valuation is 0 or 1. H can grow linearly in p. This proves the asserted asymptotic consequence (eventually c<p).

## 3. Three distinct extras

Now c=1,j=3,lambda=1, M=8,I=22. Any three distinct labels satisfy the equal-size subset-sum condition, so Theorem 1 with H=1 excludes every p>258.

For 11<=p<=258, apply affine maps of C_p (preserving the exact property) to put two distinct extras at 0,1. For each third x=2,...,p−1, normalize further by all six ordered choices of the two anchors from the three extras. Every affine type occurs in the resulting canonical set. The exact Python checker generates all types, constructs each B_u by its eight indexed subsets, and finds a ternary zero-prime-weight vector as B_u+B_v+B_(−u−v) for 1,070 types. The eight remaining types have explicit integer coefficient lists giving p times such a vector, recorded in SMALL in the checker. Since p is coprime to |K|, division by p is legitimate in (1). All eight certificates are checked as literal integer row combinations; lattice reduction used to discover them is not required for reproduction. This excludes all distinct-extra types, including p=13,19,43.

## 4. Carry relations: two equal extras

By affine normalization E=(0,0,1). We first prove a carry identity valid for any E=(e1,e2,e3), not assuming distinctness. Let h=(p−1)/2, [z]_p the least nonnegative representative, and for 0<=b<=h define the odd integer representative function

    G_b(y)=[y/2+b]_p−[−y/2+b]_p.

It is congruent to y mod p. Weight row B_u by [a u+b]_p for a in F_p^*. Grouping each extra subset with its complement gives exactly

    p v_x=sum_u [a u+b]_p B_u(x)
         =G_b(a(3x−t))−sum_(i=1)^3 G_b(a(x+2e_i−t)),                 (2)

where t=sum E. The right side is divisible by p, since its four arguments have the same alternating sum zero. Thus v is an integer row-module relation with denominator p; sum v=0 and support avoids E. It remains to enforce the prime-weighted sum and the ternary bound.

### 4.1 Exact prime-weight identity

For any odd integer representative G(y) congruent to y, let H(y) denote the centered integer representative in [−h,h], and S_k^G(z)=sum_(y=−h)^h y G(ky+z) for k≠0 in F_p. Since p>3, S_k^G(z) is divisible by p. For the shift z write c=[z/k]_p. Changing y to y+c mod p, its centered lift changes by −c plus p on exactly the c values −h,...,−h+c−1. The constant term sums to zero by oddness of G. Hence

    S_k^G(z)/p = S_k^G(0)/p + z²/(2k) mod p,                         (3)

because the added sum of G(ky) on those c values is k c(c−p)/2 mod p. Changing x to y=a x in (2) and applying (3) gives

    sum_x x v_x = a^(-1) [C_b − (2a²/3)D] mod p,
    D=3 sum_i e_i²−t²=sum_(i<j)(e_i−e_j)²,
    C_b=(S_3^G_b(0)−3 S_1^G_b(0))/p.

To evaluate C_b, note G_b(y)=H(y/2+b−h)−H(−y/2+b−h). Substitution y→−y in the second term gives S_k^G_b(0)=2 S_(k/2)^H(b−h). Equation (3) shows C_b=C_*−(16/3)(b−h)², for a constant C_* independent of b. At b0=floor(p/4), G_b0=H exactly (check y=2z for centered z: nonnegative z<=b0 maps to 2z, larger z to 2z−p, and use oddness). Also (b0−h)²=1/16 mod p. Since H(3y)=3y−p sign(y) for |y|>p/6, and equals 3y otherwise, we obtain

    C_b0=−h(h+1)+floor(p/6)(floor(p/6)+1)=1/9 mod p

(the two prime residues 1,5 mod6 give the same answer). Consequently C_* =4/9, and the exact identity is

    sum_x x v_x = a^(-1) [(4−48(b−h)²)/9 − (2a²/3)D] mod p.        (4)

For E=(0,0,1), D=2. The required prime sum zero is thus the simple conic

    3 a²+12(b−h)²=1 mod p, equivalently a²+B²=1/3, B=2(b−h).       (5)

### 4.2 Ternary and nonzero conditions

The absolute maximum of G_b is M_b=max(2b,p−2b−2); indeed for centered z>=0, G_b(2z)=2z if z<=b and 2z−p otherwise. With y=a(x−1) and d=2a, (2) becomes G_b(3y+d)−2G_b(y)−G_b(y+d). Put delta=min([d]_p,[−d]_p). If the two values U=G_b(y), V=G_b(y+d) have the same sign, their difference has absolute value >=delta, so |2U+V|<=3M_b−delta. For opposite signs, |2U+V|<=2M_b. It follows that

    max(4M_b−delta,3M_b)<2p                                          (6)

is sufficient for all entries of v to be 0,±1. No vector satisfying (2) for the double-extra profile is identically zero: otherwise G_b(3y+d)=2G_b(y)+G_b(y+d) identically. At its unique positive maximum M_b, attained at y0, this forces G_b(y0+d)=−M_b, so d=−2y0 by oddness and uniqueness. At the unique negative minimum it similarly forces d=2y0. Then y0=0, contradicting G_b(0)=0<M_b. Uniqueness follows simply because G_b represents each residue.

For 11<=p<100000 the Python checker finds a nonzero a and b satisfying (5) for every prime. In 9,587 cases (6) also holds, and in the sole remaining case p=29,a=18,b=5 the literal carry vector is ternary and of prime weight zero. For all p<=257 and the exception, the actual carry vector is also compared to its literal integer row combination. The square roots are found by exact modular arithmetic and checked, with no probabilistic primality or optimization dependencies.

### 4.3 All large primes: explicit conic rectangle

For p>=100000 choose a conic point with p/8<=a<=3p/8 and 7p/16<=B<=9p/16, using representatives in [0,p−1]. Replacing B by p−B if necessary makes B odd and preserves its interval and square. Then b=(B−1)/2 is in [0,h], M_b=max(B−1,p−B−1)<=9p/16−1, delta>=p/4, so (6) holds strictly.

To prove such a point exists, write e_p(z)=exp(2pi i z/p), Q={(a,B):a²+B²=1/3}. Additive orthogonality and completion of the square in the two quadratic Gauss sums give |Q|=p−chi(−1) and, at any nonzero frequency (s,t),

    sum_Q e_p(sa+tB)=chi(−1) sum_(u≠0) e_p(−u/3−(s²+t²)/(4u)).

Here chi is the quadratic character; the two Gauss sums multiply to chi(−1)p. The right side has absolute value <=2 sqrt(p) by the classical Weil bound for prime-modulus Kloosterman sums (when s²+t²=0 it is the elementary sum −chi(−1)). Reference: A. Weil, On some exponential sums, PNAS 34 (1948), 204–207; see [Harcos, Theorem 1](https://www.renyi.hu/~gharcos/weil.pdf), which states the bound for nonzero coefficients, exactly the case used.

For an integer center c and length n<p/2 let w(x)=n^(-1) # {(i,j) in [0,n−1]^2:x=c+i−j mod p}. This nonnegative triangular weight is supported on c±(n−1), has mean n/p, and the sum of absolute normalized Fourier coefficients is 1: the unnormalized coefficients have magnitude |sum_(i=0)^(n−1)e_p(si)|²/n, whose sum is p by orthogonality. Take centers floor(p/4),h and lengths floor(p/8),floor(p/16), respectively. Their supports are inside the two desired intervals. The weighted conic count differs from |Q| n1 n2/p² by at most 2 sqrt(p), by the product Fourier expansion and these L1 bounds. The main term is >=(p−1)/153 >= p/154, since n1>=p/9,n2>=p/17 for p>=100000. And p/154>2 sqrt(p) because p>308². The count is positive. Equations (1)–(6) now prove the collision for every two-equal extra profile, with no gap between the finite and analytic ranges.

## 5. All three extras equal: order packing

Normalize E=(0,0,0). With Delta(x)=S_x−S_(−x), (1) reads Delta(x)=3 Delta(3x). Let n=ord_p(3), L=n if n is odd and n/2 otherwise, s=1 or −1 respectively, so 3^L=s mod p and L is the first positive exponent with 3^L=±1. Iteration shows (3^L−s)Delta(x)=0. Put

    D=gcd(|K|,3^L−s), B=prod_(q prime|D) q^v_q(|K|).

All opposite differences lie in K[D], of order at most B. Multiplication by 3 is invertible there, so Delta(3^i x)=3^(−i) Delta(x). The antipodal pairs split into h/L orbits under multiplication by 3, each of length L. Thus the subgroup generated by all differences has order at most min(B,D^(h/L)). Choosing exactly one from each of the h antipodal singleton pairs yields 2^h distinct h-subsets whose K sums lie in one coset of that subgroup. There are at most p min(B,D^(h/L)) full sums. The strict packing inequality excludes the marginal; pad a collision by two of the four elements of label zero.

### 5.1 Exact finite range

For q≠2,3 dividing 3^L−s, its order d=ord_q(3) divides n. In the plus case d|L, and in the minus case d is even with L=d/2 mod d. The prime 2 always divides 3^L−s. The prime p is omitted from K, and all other prime divisors of binom(m,r) are <=m. Therefore B and D can be computed without constructing the giant binomial or factoring 3^L−s: sieve all q<=m, compute their exact orders from q−1, group by order, and enumerate d|n. For each eligible q compute v_q(binom(m,r)) by Legendre floors, and v_q(D) by modular powering modulo the successive q^a up to that valuation. This also covers all possible noncyclic K.

The standard-library Python checker exhausts p=11 through 10^6: 78,492 primary packing successes, one generated-subgroup packing success, and p=19. For p19, L=9,D=28, one orbit; choose positive signs at powers 3^i for i in {3,4,6,7,8} versus i in {2}, negative signs otherwise. The sums of 3^i agree mod19 (both 9), and the sums of 3^(−i) agree mod28 (both 25), hence the two full sums agree by the Delta recurrence. All choices are literal distinct indexed sets.

The exact C++ checker handles 10^6<p<10^8. It avoids giant products by adding ceil(log2 p) and ceil(log2 q^e) for the eligible primary orders q^e, all computed by integer bit lengths. If the total <=h then pB<2^h strictly because p is odd and not a power of 2. The sieve includes q through 10^8+3, and every eligible order is found by enumerating the divisors of n. All 5,682,957 primes pass; the maximum upper exponent is 3268, and max floor(10^6 exponent/h)=1458 at p=1178101. No floating-point estimates participate in these decisions.

### 5.2 Explicit analytic tail p>=10^8

Let m=p+3, X=ln m, A=ln 3, and n=ord_p(3)<=p−1. For each d|n, the eligible distinct primes q of order d have product dividing 3^d−1, satisfy q>=d+1 and q=1 mod d, and have q^v_q(|K|)<=m by the floor-difference bound. Thus their contribution to ln B is at most

    f(d)=min(A X d/ln(d+1), (m/d) X).

Here the first bound uses v_q<=X/ln(d+1) and the product bound, the second the number <=m/d of possible primes. Including q=2 is valid (its order is 1). We bound the sum over divisor pairs d,e=n/d, d<=e. Set k=sqrt(X/(2A)), T=sqrt(m)/k, C=A X/ln T. For m>=10^8, X>=18, k>2 and C<=(5/2)A: indeed ln k<=(1/2)ln(X/2)<=X/10 (at X=18 use ln9<2.2, and compare derivatives). The function d/ln(d+1) increases, so for d<=sqrt(m), f(d)<=2A sqrt(m). For d>=sqrt(m), f(d)<=min(2Ad,mX/d)<=2Ak sqrt(m); this latter global bound also covers the smaller d.

If the smaller divisor d<=T, then f(d)<=C T, and f(e)<=2Ak sqrt(m). If d>=T, f(d)<=C d and f(e)<=2Am/d (whether e is above or below sqrt(m)). The function C d+2Am/d is convex, so its maximum on [T,sqrt(m)] is at an endpoint, and the T endpoint is larger because C<=2Ak. In both cases the pair contribution is <=sqrt(m)(2Ak+C/k). A square divisor may be paired with itself and counted with weight one-half. Hence

    ln B <= (tau(n)/2) sqrt(m)(2Ak+C/k).

For all integers n, tau(n)<=9 n^(1/4): for primes ell>=17, (e+1)^4<=16^e<=ell^e; for ell=2,3,5,7,11,13 the respective exact maxima of (e+1)^4/ell^e are 81/2,256/27,81/25,16/7,16/11,16/13 (successive ratios decrease). Their product 127401984/25025 is <9^4. Thus

    ln B/m <= (9/2) m^(-1/4) sqrt(2AX) (1+C/X)
            < (9/2)(4.36/100)(1.484)(83/72)
            =0.3356437 <0.336.

For the numeric bound, A<1.1, X>=18, C/X<=2.75/18; sqrt(2.2)<1.484; and sqrt(ln m)/m^(1/4) is decreasing for ln m>2, so it is <=sqrt(ln(10^8))/100<4.36/100 since ln(10^8)<19. The elementary log bounds 0.69<ln2<0.7 and 1<ln3<1.1 follow from 2 sum_(i>=0) ((x−1)/(x+1))^(2i+1)/(2i+1) with geometric tail; ln10=3ln2+ln(5/4), with 7/32<=ln(5/4)<1/4, gives 18<ln(10^8)<19. Since ln p<0.001m, ln(pB)<0.337m, whereas h ln2>0.345(m−4)>0.337m. This proves pB<2^h for every p>=10^8, with explicit margin, completing the all-equal branch and Theorem 2.

## 6. Reproduction and scope

From the repository root:

    python3 problems/near-perfect-subset-sums/sims/near_transversal_j3_agent13.py
    g++ -std=c++17 -O3 problems/near-perfect-subset-sums/sims/near_j3_equal_large_agent13.cpp -o /tmp/j3equal
    /tmp/j3equal

Both full default runs locally PASS, the Python in about 3.15 seconds and the C++ within a minute on this host. Python SHA256 fae54b4768fac595dfe9e7139ded3d66110e393721fb708814d6be74eddae4df; C++ SHA256 a82312ebd503111837e27dc79ead4b21abad30008b2dd1a5f3d4586e476363cc. The finite interval bounds join without gaps: distinct p<=258 vs p>258; double p<100000 vs p>=100000; equal p<=10^6, 10^6<p<10^8, p>=10^8. The original source problem requires arbitrary prime marginals, and no such general marginal classification is inferred. This is a complete new conditional structural exclusion with proofs and exact certificates, author-level pending independent review and external novelty assessment, not an additional verified original. It provides alternative exclusions for any branch with the stated scalar profile, and a reusable incidence/carry method beyond the previous central case censuses.

## 7. Kernel-checked transfer to exact indexed subset sums

`sims/CollisionBase13.lean` proves the general integer row-module transfer (including Bezout denominator cancellation) and the precise exact-subset padding lemma using Boolean masks over indices. Its definition `ExactInjective` compares equal-cardinality masks by all cyclic coordinates, not by set equality of repeated quotient labels. `ternary_collision`, `prime_row_collision` and `Cert.sound` prove that a nonzero ternary vector of zero cardinality and zero cyclic coordinate sums gives two distinct genuine r-subsets with identical full sum. Extra elements may be arbitrary and serve as padding. The certificate predicate checks integer row combinations, exact divisibility, nonzero ternary support avoiding all three extra labels, zero cardinality and zero prime-weighted sum. `cover_sound` proves the finite affine-map list covers every normalized third label and leads to a checked certificate.

Reproduce the small-prime certificates in Lean 4.36.0-rc2 (no Mathlib required):

    cd problems/near-perfect-subset-sums/sims
    lean CollisionBase13.lean
    python3 near_transversal_lean_agent13.py 43 >/tmp/CollisionAgent13.lean
    lean /tmp/CollisionAgent13.lean

The local integrated file passed all distinct and double-extra certificates and explicit affine coverage for p=11,13,17,19,23,29,31,37,41,43 (including the eight denominator-p exceptions). Kernel proof of `Cert.sound` reports only propext, Classical.choice and Quot.sound; no sorry or native_decide. The arithmetic coverage is explicit and independent of a claim about canonical representatives. The analytic first-incidence derivation, affine invariance, cyclic group decomposition and the larger-prime arguments above remain ordinary mathematical proofs, not fully formalized. This is stronger than numerical checking, but does not claim that Lean has proved the complete unbounded theorem or original Q12.
