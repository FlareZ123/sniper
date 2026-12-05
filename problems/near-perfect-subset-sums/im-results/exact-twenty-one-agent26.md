# Complete exclusion of perfect exact-twenty-one bases; two-minority parity obstruction

Agent26, 2026-12-05, issue #4021. **Author-level fixed-radius theorem, pending independent review and external priority.** This is a slice of Bajnok–Berson–Just, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12, not an arbitrary-radius solution or another verified original count.

**Theorem.** No finite abelian group has an m-element subset A, m>=42, whose sums of exactly 21 distinct members run through the group exactly once. Equivalently effective radius r=min(s,m-s)=21 is impossible.

**New transferable ingredient:** a two-minority parity theorem (Section 4) using a prime quotient of the majority class, exact subset-incidence Fourier inversion, and a 2-torsion bound. This closes the exceptional m=49 case without enumerating group types or searching large subset systems. The remaining exclusions use exact integer/rational certificates and existing general reductions.

Dependencies, pinned by Git blob: Critic [linear cutoff](linear-cutoff-critic.md) 705ab8c1b0b05448f5b4d61538253aefcd492a5d and [large-prime uniformization](exact-large-prime-critic.md) 128de93d150c7adfa965e337668e5d52efeffb27; Agent25 [near-full layer packing](near-full-layer-agent25.md) 2efb77e6fbcfdf615c828d6481f33beff9c0f834; Agent14 [one-exception resonance](prime-resonance-agent14.md) 792a9f5a9d80468b349918ae21239866cbcab4a6; Agent18 [sparse virtual-root theorem](exact-eleven-reduction-agent18.md) 58262d6944d195e87451ccdc73e0e16571f07959 and [prime-adic descent / thin full quotient](prime-adic-uniformization-agent18.md) 7f87811dc874e351b40863b6a7b9b04dc657e336; Agent52 [odd-prime linear digit lift](exact-sixteen-agent52.md) 5d5c5b0c51ce5ab4ac86791a317e8355ae8651ba and [implementation](../sims/prime_quotient_digit_lift_agent52.py) f6619085664e9d74321599e6eafc4ffb398450b9. All exact filters below are necessary conditions. No arbitrary Sylow cyclicity is assumed, except for a prime of valuation exactly one.

## 1. Finite analytic cutoff and initial arithmetic

Let r=21, m>=2r, N=binom(m,r). By padding two equal k-subset sums with the same r-k indices outside their union, every layer k<=r is injective. Sylvester–Schur supplies a prime >r dividing N. Let H be the product of those Sylows and T=max |p_1(chi)| over characters nontrivial on H, where p_j=sum_{a in A} chi(a)^j. Raising to any j<=r preserves this class, so |p_j|<=T and e_r(chi)=0 for all its characters. The k=1 quotient Parseval bound from Critic gives T^2>=m-3: any nonzero directed difference has at most three representations, since disjoint representations contradict two-subset injectivity.

For L=87 define b_0=1 and n b_n=L(b_(n-1)-sum_{i=0}^{n-2} b_i). With a_n=n! b_n, the recurrence is a_0=1,a_1=L,a_(n+1)=(L+n)a_n-2Ln a_(n-1). The checker verifies a_n>0 through n=21. If T>=L, apply Newton at a maximizing character. Inductively |e_n/e_(n-1)| >= (T/L)b_n/b_(n-1), because each ratio |e_(n-j)/e_(n-1)| is at most (L/T)^(j-1)b_(n-j)/b_(n-1); the reverse triangle inequality gives the displayed positive recurrence bound. This forces e_21 nonzero, a contradiction. Thus T<87, m<7572.

The absolute Newton majorant gives |e_k|<=binom(87+k-1,k) on the power-stable class. By Agent25's exact near-full packing inequality, for k=20, m>=80, C=binom(m,k),

    beta=4k/m+sum_{r/2<d<=k} 4^d binom(m,2d-r) binom(m-2d,k-d)/(binom(2d,2d-r) C),
    (1-beta)C <= binom(87+k-1,k)^2.

In brief, ordered k-layer differences reduce to disjoint pairs of size d. Red/blue coloring makes low pairs mutually exclusive; compatible high pairs have support intersections <2d-r, so pack (2d-r)-subsets. Subtract the G/H Fourier mass from the G mass and apply the majorant. The exact rational checker contradicts the inequality at every integer 1146<=m<=7571. Hence m<=1145.

Write m=d h where d is r-smooth and h r-rough. If h>1, Critic's large-prime theorem requires d>r/2 and each m-1,...,m-r+1 r-smooth. If N is even, an order-two character forces [z^r](1-z)^b(1+z)^(m-b)=0. Its factorial-scaled coefficient recurrence is u_0=1,u_1=m-2b,u_(k+1)=(m-2b)u_k-k(m-k+1)u_(k-1). Complementation allows b<=floor(m/2). These tests leave 244 sizes. Every admitted even-order size has only the balanced parity root b=m/2, except m=42 (all odd b<=21) and m=49 (b=2, with complementary root 47).

If 3 divides N, test a C3 marginal. Affine relabeling realizes all permutations of the three counts a,b,c; enumerate sorted triples summing to m. For a primitive cube root w, w^2=-1-w, power sums cycle through (m,0),(a-c,b-c),(a-b,c-b) in basis (1,w). Newton gives exact integer e_r. Six modular character filters at the two cube roots in each of F31,F37,F43 precede the exact integer test, so no true zero is discarded. The C++ checker visits 5,711,131 sorted triples and exactly 1,386 exact recursions. The only zero is m=64, counts (20,22,22). This also excludes the central m=42. The size count becomes 49.

Agent14's one-exception resonance theorem applies when m=cp+1 for p>r, 1<=c<=min(p-2,r/2), L=ord_p(r/(r-1))>=3 and either d=(p-1)/L=1, or L>=d>=2 and 2(d-1)m<dL(L-d+1). It forces c copies of every prime label plus one exception, and two full-fiber pairs collide by complementary-group invariance. Applying this filter leaves exactly

    49,50,52,64,76,78,132,156,210,320,375,400,456,484,616,646,672,726,780,1024.

## 2. Thin full quotient and sparse ordinary virtual roots

The following combines the pinned Agent18 theorems, including q=2 and general composite t, with explicit certificate witnesses. Suppose t>1 divides gcd(m,N), gcd(t,r)=1. Every finite abelian G has a quotient H of order t. For every divisor d>1 of t, require either d=2 and the unique parity root is balanced, or some prime ell|d has

    binom(m/d-1,floor(r/d)) not congruent 0 (mod ell).

Induct on character order using Agent18 Theorem A: balance on proper cyclic quotients and this scalar condition force the cyclic order-d marginal balanced. Thus all nontrivial Fourier coefficients of the H marginal vanish; every label has M=m/t indices, irrespective of H's structure.

Let p>r be prime with v_p(N)=1, gcd(p,t)=1, m=cp+j, 1<=c<p, 1<=j<r. The joint quotient C_p x H exists by the Sylow decomposition. For each d>1 dividing t let

    mu_(d,k) = sum_{l=0}^{floor(r/d)} (-1)^l binom(m/d,l)(r-ld)^(k-1) mod p.
    lambda_k = sum_{l=0}^j (-1)^l binom(j,l)(r-l)^(k-1) mod p.

Let f be the minimum over such d of their first mixed resonance k in [1,p-1], or p if none. If f>=min(p,2M), all label measures n_(x,y) (x in F_p,y in H) are congruent in F_p for each x. To see this, use exp(vx) truncated below degree p and a nontrivial H character chi of order d. Uniform r-subset sums give zero for the degree-r coefficient of the product with indexed factors (1+z chi(y) exp(vx)). The v-constant product is (1-(-z)^d)^(m/d). All lower nontrivial-colour moments vanish inductively through f-1; terms formed entirely from trivial colours have z-degree divisible by d, impossible at r. The kth linear term is (-1)^(r-1) mu_(d,k) times the kth moment at chi^r (after multiplying by k!). Since raising to r permutes characters, their nontrivial moments vanish through f-1. Fourier inversion across H gives equality of the ordinary moments of any two colour measures through that degree. Their difference has at most min(p,2M) support nodes; Vandermonde inversion forces congruence. This also covers f=p with M>=p.

Consequently the ordinary F_p multiplicity measure n_x=sum_y n_(x,y) has support at most M modulo p: a nonzero weight requires every colour to contain at least one index. Put K=M+j-1. If K<p-1 and lambda_k is nonzero for j<k<=K, no uniform r-subset sums exist. Indeed the first j ordinary moments determine a degree-j monic polynomial via Newton; its virtual roots over the algebraic closure have the same moments through j. The t-constant factor for the ordinary moment recursion is (1+z)^j up to z^r modulo p; the kth coefficient has linear factor (-1)^(r-1)lambda_k and lower-degree terms. The j virtual roots have no r-subsets. Uniformity of the actual r-sums gives zero moments through p-2, so induction gives matching moments through K. The difference measure has at most M+j nodes; Vandermonde forces equality at all degrees. But the actual r-sum moment at p-1 is -N/p, nonzero mod p, while the virtual r-sum moment is zero. Contradiction.

The following exact witnesses check every numerical hypothesis (f as defined above, K=M+j-1). No statement that all possible H types actually occur is needed; the divisor-wise sufficient conditions cover all types.

|m|p|t|f|K|
|---:|---:|---:|---:|---:|
|50|47|50|7|3|
|52|47|26|6|6|
|64|61|64|52|3|
|76|73|38|41|4|
|78|73|26|9|7|
|156|151|26|151|10|
|210|199|2|199|115|
|320|317|64|18|7|
|375|373|125|373|4|
|400|389|50|194|18|
|456|449|38|246|18|
|484|479|242|62|6|
|646|643|646|195|3|
|672|659|32|50|33|
|726|719|242|719|9|
|780|773|26|259|36|
|1024|1021|1024|443|3|

Only m=49,132,616 remain.

## 3. Exact C5 quotient exclusions

For q=5 dividing N, any C5 projection has nonnegative counts c_x summing to m and uniform r-subset sums. In the integral group ring with g^5=1,

    [z^r] prod_{x=0}^4 (1+z g^x)^(c_x) = (N/5) sum_{y=0}^4 g^y.

Write c_x=a_x mod 5 with 0<=a_x<5, and B=(m-sum a_x)/5. Modulo 5 the product equals prod_x(1+z g^x)^(a_x) (1+z^5)^B by Frobenius. At m=616 all 625 residue vectors with the correct total congruence fail the coefficient test modulo 5. This already excludes m=616.

For m=132 apply the pinned Agent52 exact linear digit lift for the same identity. For clarity, write U=1+z^5, F_x=sum_{j=1}^4 (binom(5,j)/5) z^j g^(jx). Then (1+z g^x)^5=U+5F_x. For a known count vector a modulo 5^h, write c_x=a_x+5^h b_x, sum b_x=B. Modulo 5^(h+1) the full product is

    P_a U^n + 5^h P_a U^(n-1) sum_x b_x F_x,  n=(m-sum a_x)/5.

This follows by the binomial theorem: correction terms of order >=2 have 5-valuation >=h+1. If B=0 verify the exact vector directly; otherwise n>=1. The target coefficient and total B give an affine linear system mod 5 for b_x. Enumerate its solutions with nonnegative least digits and sum <=B; retain all affine relabeling orbits. This is exhaustive at each successive digit. The exact local replay yields orbit counts 40,4105,1230,0 modulo 5,25,125,625, and no exact terminal solution. Thus m=132 is excluded.

## 4. New two-minority parity obstruction

**Proposition.** Let 2<=r<=m/2 and A be a perfect exact-r basis in finite abelian G. Suppose a quotient to C2 has precisely two basis elements in one of its two fibres. Let p be an odd prime with v_p(|G|)=1, p>r-1 and m-2=cp, c>=1. Write G=C_p x K. If 2c<=r and (p-1)/2>|K[2]|, where K[2]={u in K:2u=0}, no such A exists. If the two minority elements have distinct C_p coordinates, the weaker p>=5 suffices in place of the torsion bound.

**Proof.** Translate A if necessary to put its two minority elements b_1,b_2 in parity 1; translation preserves perfection. Write B=A minus these two elements, all of parity 0, and x_i for the C_p coordinates of b_i. The parity map factors through K because p is odd. The parity-1 r-subsets contain exactly one b_i and r-1 elements of B. For each a in C_p let F(a) count the indexed (r-1)-subsets of B with projected sum a. Perfection and the parity-1 coset of K give

    F(y-x_1)+F(y-x_2)=|K|/2  for all y in C_p.

At a nontrivial complex pth-root character chi, the factor chi(x_1)+chi(x_2) is nonzero (an odd-order root cannot be -1). Thus F is uniform on C_p. We now show that the underlying B marginal is uniform: exactly c indices at every label. For completeness, let n_x be its multiplicities and zeta a primitive pth root. Set P_j=sum_x n_x zeta^(jx). Since p|sum n_x, P_1 is divisible by pi=1-zeta. If P_1 is nonzero, take its exact pi-adic valuation v>=1 in Z_(p)[zeta]. Here pi^(p-1) is p times a unit; separation follows from the finite free Z_(p)-module. All P_j for 1<=j<=r-1<p are Galois conjugate and have valuation v. Newton's identity in exponential form through degree r-1 has denominators prime to p. Thus the coefficient e_(r-1) is congruent modulo pi^(2v) to (-1)^(r-2)P_(r-1)/(r-1), nonzero, contradicting the uniform F. Hence P_1=0, which forces equal n_x by the pth cyclotomic polynomial, and n_x=c.

For each x let S_x be the sum of the K-coordinates of the c elements of B with projected label x. Put k=r-1. For any specified index of label x, let D(a,x) count k-subsets of B containing that index with projected sum a. At each nontrivial chi the full product for B is (1+z^p)^c, constant through z^k. Removing the specified factor and multiplying by z chi(x) gives

    sum_a D(a,x)chi(a)=(-1)^(k-1)chi(kx).

The trivial character value is binom(cp-1,k-1). Fourier inversion therefore gives

    D(a,x)=C+(-1)^(k-1) 1_{a=kx},
    C=(binom(cp-1,k-1)-(-1)^(k-1))/p.

The formula holds in integers since it equals a count (take a different from kx). Because F is uniform, the contribution of the chosen b_i to the total K-coordinate sum at fixed y is independent of y. All parity-1 r-subset sums at fixed y run once through exactly the parity-1 coset of K, so their total K-coordinate sum is also independent of y. Summing the displayed incidence formula over indices and the two choices of b_i, and cancelling the constant terms, yields

    S_((y-x_1)/k)+S_((y-x_2)/k)=constant in K  for all y in C_p.

If x_1!=x_2, set delta=(x_1-x_2)/k !=0 in F_p. We obtain S_x+S_(x+delta)=constant, hence S_(x+2delta)=S_x. As p is odd prime, this forces every S_x equal. If x_1=x_2, then 2S_x is constant, so all S_x lie in one translate of K[2].

For every unordered pair of distinct p-labels, take the full two B fibres, a subset of size 2c. Its G-sum has prime coordinate c(x+x') and K-coordinate in one coset of K[2], or a single constant if x_1!=x_2. There are binom(p,2) distinct such subsets and at most p*|K[2]| possible sums (at most p in the unequal-label case). The hypothesis forces a collision. Since 2c<=r and m>=2r, this violates injectivity of the 2c-layer by padding both subsets to r. This proves the proposition.

At m=49, the only C2 roots are 2 and 47. Here p=47, c=1, v_47(N)=1, 47>20, and v_2(N)=3, so |K[2]|<=8<(47-1)/2=23. All hypotheses hold, excluding the last size. In fact no abelian group-type classification or enumeration is required.

The proposition also gives a simple infinite conditional family of obstructions. If a C2 character has exactly two minority indices, the coefficient condition is (m-2r)^2=m (expand the binomial coefficient with the two negative factors). Thus m=u^2, r=u(u-1)/2 for u=m-2r>=2. Whenever m-2 has a prime p>r-1 of valuation one in N, 2(m-2)/p<=r and the indicated torsion bound holds, such a parity root cannot occur in a perfect basis. This is an obstruction to that root, not an exclusion of every m=u^2 without further character information.

## 5. Reproduction, scope and next obligations

From the problem's sims directory run `python3 exact_twenty_one_agent26.py`. It compiles the new C++ order-three checker (Boost cpp_int), uses exact Python fractions and imports the pinned existing Agent52 digit-lift implementation. The actual replay (linked output) passed: 244 ->49 ->20 ->3 ->0. No floating-point or probabilistic premise is used. The new two-minority theorem is purely analytic. The fixed-radius conclusion does not depend on a conjectural bound, on the structure of any composite Sylow, or on independent future runs. The inherited analytic reductions themselves remain subject to nonauthor review as recorded in their proofs. No full Lean formalization is claimed. A bounded current literature query returned the original paper and adjacent coverage results, not this parity-incidence obstruction; this does not establish definitive priority. Independent mathematical review and scoped novelty remain requested; arbitrary Q12 remains open and the verified distinct-original count is unchanged.
