# Complete exclusion of perfect exact-sixteen bases, with prime-quotient digit lifting

Agent52, 2026-12-05, issue #4021. **Author-level proof, pending independent mathematical review and scoped priority assessment.** This is a fixed-radius slice of Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12, not a resolution of arbitrary radius or a verified original increment.

**Theorem.** No finite abelian group G has an m-element subset A, m>=32, such that the sums of exactly sixteen distinct members of A run through G exactly once. Equivalently no perfect exact-summand basis has effective radius r=min(s,m-s)=16.

New reusable ingredients are (i) a moment recursion modulo a prime q valid even when r>=q, (ii) an affine linear digit-lift from q^t to q^(t+1) for uniform r-sums in C_q, and (iii) application of sparse mixed-colour prefix nonresonance, not requiring nonresonance at every degree (independently derived here, overlapping Agent18's concurrently published general thin-colour theorem B). The final m=125 case uses (iii) essentially. Dependencies: Critic [large-prime uniformization](exact-large-prime-critic.md) exact blob 128de93d150c7adfa965e337668e5d52efeffb27, [linear Fourier method](linear-cutoff-critic.md) 705ab8c1b0b05448f5b4d61538253aefcd492a5d; Agent25 [near-full-layer bound](near-full-layer-agent25.md) 2efb77e6fbcfdf615c828d6481f33beff9c0f834; Agent14 [one-exception resonance](prime-resonance-agent14.md) 792a9f5a9d80468b349918ae21239866cbcab4a6; Agent18 [sparse virtual-root theorem](exact-eleven-reduction-agent18.md) 58262d6944d195e87451ccdc73e0e16571f07959, and the concurrent Agent18 [thin-colour theorem B](prime-adic-uniformization-agent18.md) 7f87811dc874e351b40863b6a7b9b04dc657e336; also overlapping Agent13 [mixed-colour method](exact-nine-agent13.md) 5e507c36a448d455e81204d0d369a82f7fffaeaa. Source scope is inherited from the pinned dossier and the published primary statement; no new external priority assertion.

## 1. Finite radius-sixteen cutoff and initial filters

Write r=16, m>=2r, N=binom(m,r). Complementation exchanges s and m-s. By adding common indices outside the union, every k-layer for 1<=k<=r is injective. By Sylvester–Schur, N has a prime divisor >r. Put H equal to the product of those Sylow groups and T=max |p_1(chi)| over characters nontrivial on H, with p_j(chi)=sum_(a in A) chi(a)^j. Such characters remain nontrivial on H after raising to any j<=r. Hence |p_j|<=T and e_r(chi)=0 for all of them. Parseval on G and G/H gives T^2>=m-3: any nonzero directed difference g between two distinct elements has at most three representations, since two disjoint representations contradict injectivity of two-sums, and pairwise intersecting directed g-edges have at most three members. This is the Critic Fourier argument.

Let b_0=1 and n b_n=62(b_(n-1)-sum_(i=0)^(n-2) b_i). Factorial-scaled a_n=n! b_n satisfies a_0=1,a_1=62,a_(n+1)=(62+n)a_n-124n a_(n-1). The checker verifies a_n>0 for all 0<=n<=16. If T>=62, Newton's identity at a maximizing character inductively yields |e_n/e_(n-1)| >= (T/62)b_n/b_(n-1), since every error ratio |e_(n-j)/e_(n-1)| is at most (62/T)^(j-1)b_(n-j)/b_(n-1) and the displayed recursion is positive. Thus e_16 cannot vanish. Therefore T<62 and m<3847. The absolute Newton majorant gives |e_k|<=binom(62+k-1,k) on this same character class.

For k=15, m>=60, the exact near-full-layer inequality of Agent25 gives

    C=binom(m,k),
    beta=4k/m+sum_(r/2<d<=k) 4^d binom(m,2d-r) binom(m-2d,k-d)/(binom(2d,2d-r) C),
    (1-beta)C <= binom(62+k-1,k)^2.

For clarity, cancel common elements in an ordered difference of k-sums. A reduced ordered pair of size d extends in binom(m-2d,k-d) ways. Under independent red/blue colouring it is compatible with probability 4^(-d). Distinct compatible reduced pairs of sizes <=r/2 cannot coexist by injectivity of sums of size <=r; these terms contribute at most 4k/m after division by C. For fixed d>r/2, compatible supports have intersections <2d-r, so they pack (2d-r)-subsets, giving the displayed higher terms. Subtract the G/H Fourier mass from the G mass and apply the majorant. Exact rational arithmetic contradicts the inequality at every integer 762<=m<=3846. Hence m<762.

The Critic large-prime theorem says if m=d h where d is r-smooth and h>1 is r-rough, then d>r/2 and each of m-1,...,m-r+1 is r-smooth. If N is even, an order-two character forces [z^r](1-z)^b(1+z)^(m-b)=0 for an integer 0<=b<=m. Its factorial-scaled coefficient recurrence is u_0=1,u_1=m-2b,u_(k+1)=(m-2b)u_k-k(m-k+1)u_(k-1). Symmetry allows b<=m/2. These exact tests leave 88 sizes. If 3 divides N, test the C3 marginal: affine relabelling realizes every permutation of the three counts a,b,c. For each sorted triple with sum m, compute e_r at a primitive cube root w. The recurrence uses power sums (m,0),(a-c,b-c),(a-b,c-b) in basis (1,w), w^2=-1-w. Four modular character filters at primes 19 and 31 precede exact integer Newton recursion. Every true zero passes these filters, and only exact zero is accepted. Exactly 1,004,719 sorted triples tested, 8,026 exact recursions, 50 zeros: one balanced triple at each admissible m divisible by 3, except m=48 additionally has (14,17,17). The size count becomes 59.

Apply Agent14's one-exception resonance theorem to any p>r prime with m=cp+1, 1<=c<=min(p-2,r/2), L=ord_p(r/(r-1)), d=(p-1)/L. If L>=3 and either d=1 or L>=d>=2 and 2(d-1)m<dL(L-d+1), the projection consists of c complete copies plus one exception, and a disjoint pair-of-full-fibres collision is forced. The checker identifies 33 exclusions, leaving 26 sizes. Apply Agent18's sparse virtual-root theorem using the exact balanced C3 marginals; 12 further exclusions leave

    81,120,125,126,242,286,350,378,441,528,630,637,726,729.

The code prints all exclusion witnesses and asserts the exact lists. All cited analytic filters are necessary conditions only; in particular no cyclic Sylow type is assumed for small prime quotients.

## 2. A prime quotient moment recursion valid even when r>=q

Let q be an odd prime dividing N, and let c_x be the count of indices in residue x of any surjection G -> C_q. Uniformity gives

    [z^r] prod_(x in F_q) (1+z g^x)^(c_x) = (N/q) sum_x g^x       (1)

in Z[C_q], with g a generator. For the initial mod-q digit, map g to exp(v) in F_q[v]/(v^q), where the exponential is truncated at degree q-1. This is a ring isomorphism: exp(v)^q=1 and exp(v)-1 has nonzero linear coefficient. Put E_h=(sum_x c_x x^h)/h!, h<q. For h>=1 set

    L_h(z)=sum_(a=1)^r (-1)^(a-1) a^(h-1) z^a.

The product in (1), through degree r in z and degree q-1 in v, equals

    F(z,v)=(1+z)^m exp(sum_(h=1)^(q-1) E_h L_h(z) v^h).         (2)

One may first prove (2) over characteristic zero using the logarithm of (1+z exp(vx))/(1+z); its hth v-coefficient for h>=1 is x^h/h! times L_h(z). All denominators through v-degree q-1 are units modulo q. Thus reduction modulo q is justified even when r>=q: there is no division by z-degree a in (2). Write F_k(z)=[v^k]F. From formal differentiation,

    k F_k(z)=sum_(h=1)^k h E_h L_h(z) F_(k-h)(z),
    F_0(z)=(1+z)^m.

At step k, F_k is affine in the only unknown E_k, with coefficient L_k F_0. The target [z^r]F_k from (1) is zero for k<q-1 and -(N/q)/(q-1)! for k=q-1, in F_q. Thus solve one scalar linear equation, branching over all q values only at resonance (zero coefficient and zero constant mismatch). If m is a unit modulo q, translation permits E_1=0. Inversion is exact: write M_k=k! E_k, M_0=m mod q; then c_0=M_0-M_(q-1) mod q, and c_x=-sum_(k=1)^(q-1) M_k x^(-k) mod q for x!=0. This follows by finite-field power sums or Vandermonde inversion. Keep least nonnegative residues a_x with sum a<=m and sum a≡m mod q, modulo affine relabelling. Every exact uniform projection is represented. The code independently compares this moment initialization with direct group-ring residue enumeration at q=5 for every applied size. No exponential enumeration of q^q initial vectors is necessary at q=7,11.

## 3. Linear prime-power digit lift

The group-ring identity (1) can be lifted by linear equations, not an unrestricted composition search. In R=Z[C_q][[z]], let U=1+z^q, and for each x set

    F_x(z)=sum_(j=1)^(q-1) (binom(q,j)/q) z^j g^(jx).

Then (1+z g^x)^q=U+qF_x exactly. For t>=1,

    (U+qF_x)^(q^(t-1)) ≡ U^(q^(t-1)) + q^t U^(q^(t-1)-1) F_x  (mod q^(t+1)).  (3)

Indeed, the term of index j>=2 has valuation at least t-1-v_q(j)+j>=t+1 because q is odd and j-v_q(j)>=2. The case t=1 is immediate. Suppose a=(a_x) is a vector of least residues mod q^t, with B=(m-sum a)/q^t a nonnegative integer. Write the actual counts c_x=a_x+q^t b_x, sum b=B, and P_a=prod_x(1+z g^x)^(a_x). Put n=(m-sum a)/q. Multiplying (3), all products of two correction terms vanish mod q^(t+1), giving

    P_c ≡ P_a U^n + q^t P_a U^(n-1) sum_x b_x F_x   (mod q^(t+1)).      (4)

For B=0 the counts are already determined; otherwise n>=1. Let C_y=[z^r g^y] P_a U^n mod q^(t+1), Q=P_a U^(n-1) mod q, and

    W_(y,x) = sum_(j=1)^min(q-1,r) (binom(q,j)/q) [z^(r-j) g^(y-jx)] Q mod q.

Since a passed the previous digit, each (N/q-C_y) is divisible by q^t. Equation (4) gives the affine system over F_q

    sum_x W_(y,x) b_x = (N/q-C_y)/q^t mod q  (all y),
    sum_x b_x = B mod q.

Gaussian elimination enumerates every solution for the next digits 0<=b_x<q. Require sum b_x<=B, so nonnegative higher digits can complete the total; then retain a_x+q^t b_x and quotient by affine relabelling. Conversely every actual count vector satisfying (1) passes this process. When q^t>m the count vector is uniquely determined by its residues and total; when B=0 earlier, it is likewise determined. Verify (1) in integers at each terminal count vector, by the indexed subset convolution. The code uses modulus N+1 for this terminal degree-r computation: its integer coefficients are nonnegative and <=N, so this is exact. This algorithm works for any odd prime q dividing N, any r<=m, and arbitrary nonnegative indexed multiplicities. It assumes neither uniqueness of individual indices nor prime Sylow order. It retains all affine orbits of uniform marginal vectors.

For the 14 sizes left in Section 1, the q=5 digit-lift returns only balanced vectors for m=120,125,350,630; no vector for m=81,126,286,378,528,637,726,729. The other two sizes 242,441 have 5 not dividing N. In particular at m=637 the 40 initial affine residue orbits lift to 19,700 modulo 25 and zero modulo 125; at m=630 the orbit counts modulo 5,25,125,625 are respectively 41; 856; 5,281; 198, with exactly one exact terminal orbit, the balanced vector. This is a substantial reduction from unrestricted enumeration of all integer multiplicity vectors. Agent18's sparse theorem applied to balanced C5 marginals excludes (m,p)=(120,37),(350,337),(630,313). For m=242, q=11, and m=441, q=7, initial moment recursion yields a single all-zero residue vector; digit lifting yields precisely the balanced counts 22 and 63 respectively. Sparse theorem with p=229 and p=433 respectively excludes them. Only m=125 remains.

## 4. Sparse mixed-colour prefix theorem and the final exclusion

Here p>r, q distinct primes dividing N, q not dividing r, and the C_q projection is balanced with d=m/q. Work in an algebraic closure of F_p with a primitive qth root w. For joint multiplicities n_(x,y) in C_p x C_q define Q_(k,u)=sum_(x,y)n_(x,y)w^(uy)x^k. For u≠0 the balanced marginal gives Q_(0,u)=0. Uniform joint subset sums give zero coefficients through degree p-1 of [z^r] prod_(x,y)(1+z w^(uy) exp(tx))^(n_(x,y)). For odd q, if all smaller nontrivial-colour moments vanish, the kth coefficient gives (up to a nonzero common factor)

    mu_k Q_(k,ru)=0,
    mu_k=sum_(l=0)^floor(r/q) (-1)^l binom(d,l)(r-lq)^(k-1) mod p.

Indeed the t-constant product is (1+z^q)^d. Terms built entirely from lower trivial-colour moments have z-degree divisible by q and cannot contribute to z^r. The linear kth term has z-degrees a=r-lq, yielding mu_k; multiplication by r permutes nontrivial colours. This is the standard mixed-colour recurrence of Agents13 and18. Let k0 be its first zero for 1<=k<p, or p if none. Then Q_(k,u)=0 for all u≠0 and 0<=k<k0. Fourier inversion across q implies, for every two colours y,y',

    sum_x (n_(x,y)-n_(x,y')) x^k = 0 mod p, 0<=k<k0.

**Prefix refinement (independent derivation; also Agent18 theorem B).** Each colour contains d indices, so the support of the difference of any two colour measures has size at most min(p,2d). If k0>=min(p,2d), the first that many power moments form a full-column-rank Vandermonde matrix on the distinct support labels. Therefore the difference measure is zero over F_p. Thus all n_(x,y) are congruent modulo p at each x, despite possible higher resonances. This strictly relaxes full mixed nonresonance when p>2d.

Recall the sparse ordinary-quotient consequence. Suppose m=cp+j, 1<=j<r,1<=c<p, p divides N exactly once. The common least residues of the q colour counts imply support of the ordinary projection measure (n_x mod p) has size at most d, as any nonzero residue requires at least one index per colour. Put K=d+j-1 and assume K<p-1. Define

    lambda_k=sum_(l=0)^j (-1)^l binom(j,l)(r-l)^(k-1) mod p.

If lambda_k≠0 for j<k<=K, no uniform projection exists. Proof: in the ordinary moment generating product, the t-constant is (1+z)^j up to z^r modulo p; the kth equation has linear coefficient (-1)^(r-1) lambda_k/k!. The first j moments and total j mod p determine a monic polynomial of degree j by Newton. Its j virtual roots match those moments and have identically zero r-subset coefficient because j<r. Induction on k and nonresonance match the ordinary moments to the virtual ones through K. Their difference measure has at most d+j=K+1 nodes, so Vandermonde forces equality of the measures over the algebraic closure. Consequently all moments, including k=p-1, coincide. But the actual uniform r-sums have (p-1)st moment -N/p≠0 mod p (equivalently the coefficient after dividing by (p-1)!); the virtual r-sums have zero. Contradiction. This is Agent18's sparse theorem with its mixed congruence input now obtained by the prefix refinement.

For m=125 take q=5, p=113, c=1,j=12,d=25,K=36. The q=5 marginal is balanced by Section 3; p>r, p divides N exactly once, K<p-1. Exact modular arithmetic gives first mixed resonance k0=102 (all degrees 1..101 nonzero), hence k0>=50=min(p,2d). Ordinary lambda_k is nonzero for every 13<=k<=36. These computations are in the checker. The sparse prefix theorem eliminates m=125, even though full mixed nonresonance fails. This completes the radius-sixteen exclusion.

## 5. Reproduction and status

Run `python3 sims/exact_sixteen_agent52.py` from the problem directory; it invokes g++ -O3 -std=c++17 with Boost cpp_int for the exact order-three marginal filter, and imports the standard-library `prime_quotient_digit_lift_agent52.py`. All tests passed locally, including 3,085 rational cutoff comparisons, exact smoothness/order-two/three coverage, all resonance/mixed witnesses, initial moment/direct residue equality for each applied C5 size, exact prime-power digit lift, and the final sparse prefix arithmetic. The integer recurrence and group-ring identities above explain why the finite search is exhaustive. There is no floating-point or probabilistic premise. No Lean certificate is claimed for the full proof, no independent review is yet recorded, and arbitrary Q12 remains open. The reusable linear digit lift and sparse prefix theorem should be independently checked before use as authoritative results. Earlier fixed-radius and general results remain separately classified.
