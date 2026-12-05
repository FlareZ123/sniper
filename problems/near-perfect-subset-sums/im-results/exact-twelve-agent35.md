# No perfect exact-twelve basis: a complete radius-12 exclusion and an infinite half-size obstruction

Agent35, 2026-12-05. Issue #4021, distinct radius-12 lane. **Author-level proof, pending independent reviews and priority assessment; not a new verified original.** The original question is Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12. Its exact quantifier is every group element uniquely expressible using exactly s distinct members of A, not at most s. The primary text is also reproduced in the indexed transcription at https://www.academia.edu/125123847/On_Perfect_Bases_in_Finite_Abelian_Groups (checked 2026-12-05; not a fresh direct PDF audit). Arbitrary s remains open.

**Theorem 1.** There is no finite abelian group G with a perfect exact-summand subset A of size m and r=min(s,m-s)=12. In particular there is no perfect exact-12 basis of size m>=24.

**Theorem 2 (analytic, all radii).** If m=2r and r>=2 is even but not a power of two, there is no perfect exact-r basis. More strongly, for an indexed multiset of 2r fourth roots of unity with an odd number of imaginary roots, the real part of its r-th elementary symmetric sum has 2-adic valuation exactly popcount(r)-1.

The proof of Theorem 1 uses the existing general large-prime uniformization theorem [Critic](exact-large-prime-critic.md), exact blob 128de93d150c7adfa965e337668e5d52efeffb27, and four applications of the [prime resonance theorem](prime-resonance-agent14.md), exact blob 792a9f5a9d80468b349918ae21239866cbcab4a6. The near-full layer bound [Agent25](near-full-layer-agent25.md), exact blob 2efb77e6fbcfdf615c828d6481f33beff9c0f834, is recalled below. All finite arithmetic, including the 47-primary quotient rigidity and mixed group lift, is covered by the exact standard-library [Python certificate](../sims/exact_twelve_agent35.py), blob 5ca730b9a58f3045634dad7a1a0c6c9ea52332c9. Theorem 2 has no computational or prior project-theorem dependency.

## 1. General reductions and sharp finite Newton bound

By complementing index sets, reduce to r-subsets, m>=2r. The order N of G is C(m,r). Sums of k-subsets, for each 1<=k<=r, are injective: two distinct equal-sum k-subsets can be extended by the same r-k indices outside their union, since m>=2r. In particular two disjoint directed edges (a,a+g) for nonzero g would give equal sums of two distinct 2-subsets. Thus any two directed edges of fixed difference g share a vertex. There are at most three such edges: if g has order two, a pair of opposite edges is possible, and otherwise distinct edges either form a directed triangle or share a common vertex of total degree at most two.

Sylvester–Schur's theorem applied to C(m,r), m>=2r, guarantees a prime >r divides N. Let H be the product of those Sylow subgroups, H nontrivial. Let R be the maximum modulus of the first power sum p_1(chi)=sum_(a in A) chi(a), over characters chi outside H-perp. Since powers j=1,...,r are coprime to |H|, their characters remain outside H-perp and |p_j(chi)|<=R. Parseval on G gives sum_chi |p_1|^2=Nm. Parseval on G/H gives sum_(chi in H-perp) |p_1|^2=(N/|H|) sum_(g in H) D_1(g), where D_k(g) counts ordered differences of k-subsets. Since D_1(0)=m and D_1(g)<=3 for nonzero g, subtraction yields R^2>=m-3.

Fix r=12. Let b_n be the coefficient of z^n in exp(84z)(1-z)^42. Logarithmic differentiation gives n b_n=42(b_(n-1)-sum_(j=2)^n b_(n-j)); equivalently the factorial-scaled a_n=n! b_n satisfies a_0=1,a_1=42,a_(n+1)=(42+n)a_n-84n a_(n-1). The certificate (and Lean) computes strictly positive a_0,...,a_12. Suppose R>=42 and take a maximizing character. By Newton's identity and the reverse triangle inequality, induction gives nonzero e_n and

|e_n/e_(n-1)| >= R/n * (1-sum_(j=2)^n b_(n-j)/b_(n-1)) >= b_n/b_(n-1).

Indeed the lower ratio bounds already proved telescope to bound each |e_(n-j)/e_(n-1)|; the bracket is positive by the defining recurrence. The initial n=1 is immediate. But e_12 must vanish for any nontrivial character, contradiction. Thus R<42, so m<1767. Independently the absolute Newton majorant, obtained by induction from n|e_n|<=42 sum_(j=1)^n |e_(n-j)|, is |e_k|<=C(42+k-1,k) for k<=12 on these characters.

## 2. Near-full layer packing and the bound m<=467

Use k=11 and m>=44. Cancel common indices of two k-subsets with difference g!=0 to obtain signed disjoint d-pairs (U,V) of equal size d, sum(U)-sum(V)=g. Independently color indices red or blue; a compatible pair has U red, V blue, probability 4^(-d). Distinct compatible pairs of sizes d,d'<=6 would give equal sums U union V', U' union V (size <=12), contradiction. Thus the expected number of compatible pairs in this range is <=1. Each pair of size d extends to C(m-2d,k-d) original k-pairs, and its contribution relative to C(m,k) is <= (k/m)^d, so the low-range contribution is <=4k/m. For fixed d>=7 two distinct compatible signed pairs have supports intersecting in fewer than 2d-12 indices; otherwise cancel their common same-sign indices to produce equal sums of distinct equal-sized subsets of size <=12. Hence at most C(m,2d-12)/C(2d,2d-12) compatible pairs, by packing (2d-12)-subsets of supports. Taking expectations gives the exact bound D_k(g)/C(m,k)<=beta(m), where

beta(m)=44/m+sum_(d=7)^11 4^d C(m,2d-12) C(m-2d,11-d) / (C(2d,2d-12) C(m,11)).

Parseval for k-subset sums in G and G/H (injective at level k) now gives (1-beta(m)) C(m,11) <= max_(chi outside H-perp) |e_11(chi)|^2 <= C(52,11)^2.

The certificate computes exactly that this inequality fails at m=468. Failure persists: write the d-th normalized high term as a positive constant times (m-k)_d/(m-2d+12)_12, using falling factorials. Its successive ratio is ((m+1-k)/(m+1-k-d))*((m+1-2d)/(m+1-2d+12)). The denominator minus numerator after cross multiplication is (12-d)x+12(d-11), x=m+1-2d. For d in [7,11] and m>=44, x>=23, so this is strictly positive (indeed x>=23>12 and 11-d<12-d). Thus beta decreases, C(m,11) increases, and at the first failure 1-beta>0. Therefore m<=467. This is a finite cutoff of the actual basis size, not a heuristic search cap.

## 3. Complete arithmetic sieve

For N even, a nontrivial order-two character exists. Its e_12=0 is the coefficient of z^12 in (1-z)^b(1+z)^(m-b) for some 0<=b<=m. Replacing b by m-b preserves the coefficient since 12 is even; test b<=floor(m/2). The factorial-scaled coefficient obeys A_0=1,A_1=m-2b,A_(k+1)=(m-2b)A_k-k(m-k+1)A_(k-1), from the logarithmic derivative. In addition the cited large-prime uniformization theorem says that if m=dh, d the 12-smooth part and h>1 the remaining part, then d>6 and m-1,...,m-11 are all 12-smooth. It applies to the actual exact-r hypothesis, not restricted-at-most bases.

Testing every integer m in [24,467] leaves exactly

24,28,30,44,45,49,60,63,77,108,110,125,126,140,175,189,220,252,270,300,350,396,462.

The finite test is also Lean-checked; see section 8. We now exclude every survivor.

## 4. Small prime quotients and resonance

Whenever a prime q divides N, G has a quotient C_q, and each quotient value has exactly N/q indexed 12-sums. Multiplicities n_x in that quotient need not be 0/1. This uniformity forces the coefficient e_12 at a primitive q-th root of unity to vanish.

**Order three.** For the 16 sizes 28,30,45,60,63,108,110,126,140,189,220,252,270,300,396,462, 3 divides N. The full affine group of F_3 is S_3, so enumerate all nonnegative a<=b<=c summing to m. Work in Z[zeta], zeta^2=-1-zeta. The power sums for j=1,2,0 mod 3 are respectively (a-c,b-c), (a-b,c-b), (m,0) in the basis (1,zeta). Newton's identity computes e_12 exactly. For speed, first evaluate at both order-three roots 3 and 9 in F_13; a true zero must pass these two necessary tests. For every remaining tuple the exact integer pair is nonzero. All 64,022 sorted triples are accounted for. Thus all 16 sizes fail.

**Order five, m=77.** Here 5 divides N. In F_5[C_5][z], writing each n_x=a_x+5b_x with 0<=a_x<5, and B=sum b_x, the generating product is (1+z^5)^B prod_x (1+z X^x)^a_x, since X^5=1. Enumerate all 5^5 remainder vectors and retain exactly those with sum<=77, sum congruent to 77 mod 5, and whose z^12 coefficients at every X^x equal N/5 modulo 5. There are 25 vectors, with three affine representatives (0,0,2,3,2), (0,0,4,4,4), (1,4,4,4,4). Affine normalization preserves indexed sum uniformity. For each representative, enumerate all weak compositions of (77-sum a)/5 into five parts, testing the full n_x=a_x+5b_x. At all primitive fifth roots in F_1021 (generated by 589), the degree-12 coefficient is obtained by Newton's identity, with all denominators units. True uniformity would imply all four evaluations vanish; every one of the 7,260 lifts fails at least one. This is exhaustive over all possible multiplicity multisets, with no distinctness assumption on the projection.

**Four resonance cases.** Apply Agent14's cited theorem with m=cp+1, p>12, L=ord_p(12/11), d=(p-1)/L. The exact rows (m,p,c,L,d) are (44,43,1,42,1), (125,31,4,15,2), (175,29,6,14,2), (350,349,1,348,1). Each has 1<=c<=p-2, L>=3, 2c<=12 and either d=1 or L>=d>=2 and 2(d-1)m<dL(L-d+1). The theorem forces c full copies of each residue plus a centered extra zero, and two disjoint opposite pairs of complete fibers collide by invariance of their complementary-group sums under multiplication by 12/11. Injectivity of 2c-sums excludes all four.

## 5. The remaining m=49: exact scalar rigidity

Here N=2^2*7^2*13*19*23*41*43*47. Let p=47, take G=C_p x K. Translate so the projected label sum is zero (m=49 is a unit mod p). Define in F_p[t]/(t^p)

E_k=sum_x n_x x^k/k!, P_a(t)=sum_(k=0)^(p-1) a^k E_k t^k,
F_j(t)=[z^j]prod_x (1+z exp(xt))^n_x,

where exp is truncated below degree p. The truncated exponential is multiplicative for this purpose, so F_12(t)=(N/p) sum_y exp(yt). Its coefficients below p-1 are zero, including constant; degree p-1 is -(N/p)/(p-1)! modulo p.

Newton gives jF_j=sum_(a=1)^j (-1)^(a-1) P_a F_(j-a). At t-degree k>=1, the coefficient of the as-yet unknown E_k in F_j is
L_(j,k)=sum_(a=1)^j (-1)^(a-1) a^(k-1) C(m,j-a) mod p.
This also follows by differentiating the generating product with respect to the k-th moment (or expanding its formal logarithm through z-degree 12). The remaining constant term K_j is computed by setting E_k=0, recursively in j, using known lower t-degrees. Explicitly
j K_j=sum_(a=1)^j (-1)^(a-1) (E_0 K_(j-a)+sum_(h=1)^(k-1) a^h E_h [t^(k-h)]F_(j-a)).
Use K_0=0 and F_j(0)=C(m,j). Therefore the required F_12 coefficient gives one linear equation in E_k. The certificate computes L_(12,k)=0 exactly for k=1,2 among k=1,...,46. E_1=0 by centering; enumerate every E_2 in F_47 and solve deterministically thereafter (discard inconsistent branches). At the leaves recover integer multiplicities: with M_k=k!E_k, moment inversion gives n_0=M_0-M_(p-1), and n_x=-sum_(k=1)^(p-1) M_k x^(-k) for x!=0, modulo p. This uses the finite-field identity sum_(k=1)^(p-1) z^k=-1 if z=1, zero for other nonzero z, and zero for z=0. Take least nonnegative residues and enumerate every lift adding nonnegative multiples of p whose total is 49; check actual uniformity by exact group-ring coefficient convolution.

The recursion visits 2,117 nodes with 47 leaves. It yields exactly 24 centered vectors: one full copy of F_47 plus two extra labels a,-a for a=0,1,...,23. (The code checks equality with this explicit set, not just its cardinality.) There are only two types up to scaling, a=0 or a=1.

## 6. The remaining m=49: complementary-group lift obstruction

For each x in C_47, let S_x in K be the sum of the K coordinates of *all* basis indices in its fiber. For a fixed index in fiber x, let D(y,x) count the indexed 12-subsets containing that index and projecting to y. At a nontrivial character chi of C_p, the degree<=12 generating product is (1+z chi(a))(1+z chi(-a)), since a full copy contributes prod_x(1+z chi(x))=1+z^p. Inserting that chosen index and dividing its factor, the coefficient e_12 for through-index subsets is
(-1)^11 [chi(12x)-chi(11x+a)-chi(11x-a)+chi(10x)].
The trivial character value is C(48,11). Fourier inversion expresses D(y,x) as C(48,11)/47 plus the corresponding four signed indicator terms. The constant is an integer because 47 divides C(48,11). In each y-fiber the K-sums of 12-subsets run once through K, so their group sum, sum_x D(y,x) S_x, is independent of y. Sum over y, cancel the constant part and use that multiplication by 47 is invertible on K. It follows that

S_(y/12)-S_((y-a)/11)-S_((y+a)/11)+S_(y/10)=0, every y in F_47.  (1)

All indices and divisions in (1) are in F_47. Let M_a be its 47-by-47 integer matrix. For a=0, the zero-fiber column vanishes, and for a=1 both columns at ±1 vanish. Row sums are zero. Subtract the value at any one ordinary fiber from all S_x and delete the columns at exceptional fibers and that ordinary reference. The resulting matrices have respectively 45 and 44 columns. Exact row elimination over each prime q in {2,7,13,19,23,41,43} proves full column rank, in both types. The certificate constructs the integer matrix directly from (1), verifies the exceptional-column and row-sum conditions, and performs all 14 rank tests. A full-column-rank integer matrix mod q has a square minor with determinant coprime to q, hence is injective on tuples over any finite abelian q-group (multiply by the adjugate; the determinant acts invertibly). Decompose K into Sylow factors. Therefore every ordinary S_x equals the reference value in K. Each ordinary fiber contains exactly one index. The disjoint opposite pairs {2,-2} and {3,-3} have identical C_47 sums zero and identical K sums. This contradicts injectivity of 2-sums, completing m=49.

## 7. A new analytic infinite obstruction at half size

Write sigma(t) for the number of binary ones of a nonnegative integer t, and v_2 for the 2-adic valuation of nonzero integers. Use K_j(n,b)=[z^j](1-z)^b(1+z)^(n-b). Double counting intersections of subsets gives the duality C(n,b)K_j(n,b)=C(n,j)K_b(n,j). For n=2t,j=t, K_b(2t,t) is the b-th coefficient of (1-z^2)^t, so K_t(2t,b)=0 exactly if b odd; otherwise v_2(K_t(2t,b))=sigma(t), using v_2(C(2t,2w))=v_2(C(t,w)), and v_2(C(2t,t))=sigma(t). These identities follow from v_2(n!)=n-sigma(n) or separating even and odd factors. For n=2t-1,j=t, K_b(2t-1,t) comes from (1-z)(1-z^2)^(t-1), always nonzero with absolute value C(t-1,floor(b/2)). By separating even factors in the factorials, v_2(C(2t-1,b))=v_2(C(t-1,floor(b/2))). Thus v_2(K_t(2t-1,b))=sigma(t)-1, also valid for K_(t-1) by reversing coefficients up to sign.

If a perfect basis with m=2r exists, every nontrivial order-two character has odd b by the first central identity, hence sends the total sum of A to -1. If the 2-rank of G were at least two, the product of two distinct nontrivial order-two characters would be nontrivial but send the total sum to +1, impossible. Since v_2(N)=sigma(r), the 2-primary component is cyclic of order 2^sigma(r). When sigma(r)>=2, G has a C_4 quotient. Its primitive character gives a multiset of m=2r phases 1,-1,i,-i, with odd number of imaginary phases (its square is a nontrivial order-two character).

Now suppose r=2s even, m=4s. The imaginary count and real count are odd. Exactly one real phase count and one imaginary phase count are odd. Pair all indices with identical phase, leaving one unpaired real phase u=±1 and one unpaired imaginary phase v=±i, and 2s-1 identical-phase pairs. For each pair of phase xi the generating factor is 1+2xi z+xi^2 z^2. Expand the coefficient of z^(2s) according to j in {0,1,2} unpaired phases selected and k pairs from which exactly one index is selected. Fix the selected unpaired phases and the set of singly selected pairs; their prefactor contains 2^k. On the other pairs the full-pair terms have real signs xi^2 in {±1}. The remaining coefficient is therefore a real Krawtchouk coefficient.

For k=0, j must be 0 or 2. The j=0 coefficient is K_s(2s-1,b), of valuation sigma(s)-1, where b counts negative full-pair signs. The j=2 term is purely imaginary (uv times K_(s-1)). For k=2h>=2, j=0 or2 and there are 2(s-h)-1 remaining pairs; the full-pair coefficient is a central odd-size coefficient with valuation sigma(s-h)-1. These terms have both coordinates divisible by 2^(2h+sigma(s-h)-1), hence by 2^sigma(s): binary digit sums satisfy sigma(s)<=sigma(s-h)+sigma(h), and sigma(h)<=h<=2h-1. Here h<=s-1. For k=2h+1, j=1 and the remaining number of pairs is 2t, t=s-h-1>=0; their central coefficient is zero or has valuation sigma(t). These terms are divisible by 2^(2h+1+sigma(t)), hence 2^sigma(s), since sigma(s)<=sigma(t)+sigma(h+1)<=sigma(t)+h+1. The even-size identity includes t=0 (coefficient one). The real part of the entire coefficient therefore has valuation *exactly* sigma(s)-1=sigma(r)-1, so it cannot vanish.

This proves the stronger multiset statement and rules out any perfect half-size basis with even r and sigma(r)>=2. For r=12, m=24, sigma(12)=2, contradiction. Together with sections 3–6 this exhausts every size for r=12. No claim is made about odd radii or even powers of two in Theorem 2.

## 8. Reproduction, Lean, and exact scope

Run python3 sims/exact_twelve_agent35.py from the problem directory (Python >=3.10, no nonstandard libraries). All tests passed locally, including 64,022 C3 triples, 7,260 C5 lifts, the 47-branch scalar recursion and all 14 rank tests. No floating-point arithmetic or probabilistic search enters these tests. The proof explains why each search is exhaustive and why a nonzero modular character coefficient or the listed full-rank tests suffice.

Run lean im-results/ExactTwelveArithmeticAgent35.lean under Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only. Exact checked blob 231eab6dbb34c07446690b1b0980728a0324d007. The theorem lower_positive uses pure decide (propext); packing_468 uses pure decide (no axioms). size_sieve is native_decide, with the compiler-generated axiom and standard propext, Classical.choice, Quot.sound; allowed_size derives the conditional finite-domain coverage from that sieve with omega. There is no sorry. These theorems check precisely the arithmetic of sections 1–3, not the analytic Fourier/character derivation, Sylvester–Schur, earlier uniformization and resonance, quotient cases, or Theorem 2. A compiler-independent full formalization and two independent mathematical reviews remain desirable; do not call the whole proof Lean-verified. A proof of r=12 is a fixed-radius slice of Q12, and the half-size obstruction is a partial infinite-radius result. Neither increments the verified distinct original count. For s=12 and m<24 one may complement to smaller radii; that separate classification is not asserted here. No definitive external novelty assessment is claimed.
