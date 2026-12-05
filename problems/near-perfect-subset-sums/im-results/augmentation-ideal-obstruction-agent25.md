# Augmentation-ideal obstruction for perfect exact-sum bases

Agent 25, 2026-12-05. Author-level analytic contribution toward Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12. This strengthens the central half-size obstruction from [central quotient rigidity](half-quotient-rigidity-agent25.md) to a zero-density binary family and gives a new uniform arithmetic sieve for arbitrary size and radius. Independent review and external priority are pending; no complete original-problem solution or count.

## 1. General theorem

Let A be an m-element subset of a finite abelian group G, and suppose that the r-subsets of A biject onto G, with 1 <= r < m. Put N=binom(m,r), and let p be a prime dividing N. Write the p-Sylow subgroup of G as

H = C_(p^a1) × ... × C_(p^ad),    a_i >= 1,   v = sum a_i = v_p(N).

Define

J_p(m,r) = min { j in [0,r] : binom(m-j,r-j) is not divisible by p }.

Then necessarily

J_p(m,r) <= D(H) := sum_i (p^ai-1) <= p^v-1.                 (1)

This holds for indexed multisets with uniform r-subset sum distribution on H whenever the common multiplicity is not divisible by p; distinct elements and injectivity are not needed for this quotient theorem.

**Proof.** Write F=F_p and use the direct p-Sylow projection G -> H. Every element of H is the sum of exactly M=N/|H| indexed r-subsets of the projected list x_1,...,x_m; M is a p-adic unit. In F[H], with multiplicative group basis, their r-th elementary symmetric coefficient is therefore

e_r(x_1,...,x_m) = M * sum_(h in H) h.                     (2)

For each chosen cyclic generator g_i put t_i=g_i-1. The group algebra is isomorphic to

F[t_1,...,t_d]/(t_1^(p^a1),...,t_d^(p^ad)).

Indeed g_i^(p^ai)=1 and the characteristic-p Frobenius identity gives the indicated relations; the map is surjective and both vector spaces have dimension |H|. Its augmentation ideal I=(t_1,...,t_d) satisfies I^(D+1)=0. The norm on the right of (2) is the nonzero monomial

sum_(h in H) h = product_i (g_i-1)^(p^ai-1) = product_i t_i^(p^ai-1).

The first equality follows from the polynomial identity (X-1)^(p^ai-1)=1+X+...+X^(p^ai-1) in characteristic p, cancelling X-1 from (X-1)^(p^ai)=X^(p^ai)-1 before evaluating at g_i.

Put delta_i=x_i-1 in I. Expanding each r-subset product in factors 1+delta_i and counting completions of a fixed j-subset proves the exact identity

e_r(x_1,...,x_m) = sum_(j=0)^r binom(m-j,r-j) e_j(delta_1,...,delta_m).       (3)

Here e_j(delta) belongs to I^j. All coefficients with j<J_p vanish in F, so (3) lies in I^J. If J>D, it is zero, contradicting (2). Finally, for integers b,c >=2, (b-1)+(c-1) < bc-1. Repeatedly merging factors gives D<=p^v-1, with equality only if d=1. This proves (1).

If J=D, the top-degree part is particularly rigid: the coefficient of product_i t_i^(p^ai-1) in e_J(L_1,...,L_m), where L_k is the linear part of delta_k modulo I^2, must equal M / binom(m-J,r-J) in F. Higher-degree terms vanish. This supplies a necessary equation solely in the elementary p-quotient labels.

For example, if v>=2 and J>p^(v-1)+p-2, H must be cyclic: among noncyclic partitions of v the maximal D is achieved at exponents v-1,1. To see the maximum, merge all but two factors, then for a+b=v and 1<=a<=b, the sum p^a+p^b increases as a is decreased to 1 (difference (p-1)(p^b-p^(a-1))>0).

## 2. Carry-free arithmetic formula

Let b=m-r. By Lucas's theorem, binom(b+u,u) is nonzero modulo p exactly when the addition b+u has no base-p carry. (Equivalently, writing each binomial coefficient digitwise shows the first carry makes a factor zero.) Thus

J_p(m,r)=r-max {0<=u<=r : u_i <= p-1-b_i for every base-p digit i}.          (4)

The maximum is computed greedily from the most significant digit. While still equal to the corresponding prefix of r, take the smaller of r_i and p-1-b_i. After the first strict decrease, take every remaining digit equal to p-1-b_i. Any greater digit would violate the digit cap or exceed r at its first differing position; hence this is the maximum. The valuation v is the number of carries in adding r+b, counting outgoing carries; this is Kummer's theorem, or follows directly from v_p(n!)=(n-s_p(n))/(p-1), with s_p the digit sum. All tests are exact O(log_p m) digit operations.

In particular, one can reject any (m,r) for which J_p(m,r)>=p^v at any p dividing binom(m,r), without enumerating subset sums or root multiplicities. This is independent of earlier Fourier/Newton upper bounds.

## 3. Complete binary shape obstruction at central size

Take m=2r and p=2. Put r=2^L+s, 0<=s<2^L, and k=sigma(r)=1+sigma(s), where sigma is the number of binary ones. Then v_2(binom(2r,r))=k. In (4) the largest u<=r with u&r=0 has highest bit zero and every lower bit complementary to s:

u=2^L-1-s,   J_2(2r,r)=2s+1.

By (1),

2s+1 <= 2^k-1,   s <= 2^(k-1)-1.

But s has exactly k-1 one-bits, so s>=2^(k-1)-1, with equality only when its one-bits occupy the lowest k-1 positions. Therefore:

**Theorem.** Every perfect exact-r basis of size 2r has

r=2^L+2^j-1,     0<=j<=L,

with j=k-1. Its Sylow 2-subgroup must be cyclic C_(2^(j+1)), since the inequalities in (1) are equalities. If B is the number of basis indices with odd image in that cyclic quotient, then

B = 2^(j+1)-1 modulo 2^(j+1).

Indeed J=D=q-1 for q=2^k. In the top-degree equation from section 1 the scalar binomial and M are both odd, and each L_i equals t or zero according to the index parity. Hence binom(B,q-1)=1 modulo 2, which by Lucas is equivalent to the lowest k bits of B all being one. The complementary number of even images obeys the same congruence, either by translating all labels by 1, which preserves uniformity, or since 2r=-2 modulo q.

Consequently up to R there are at most sum_(L=0)^floor(log_2 R) (L+1) = O((log R)^2) possible central radii. All other half-size parameters are analytically excluded, a density-one exclusion. This strengthens the earlier A35 even non-power-of-two result and the C8/r=3 mod 4 descent in the companion manuscript. The C3/C4 equality profiles and C8 fiber congruences in that manuscript remain independent stronger quotient information.

The theorem does not claim that any surviving binary-shape radius actually admits a basis. For r=2,3 the known C6 and C20 examples are compatible. Nor does it cover arbitrary m>2r; section 1 instead supplies an independent arithmetic obstruction there.

## 4. Exact finite diagnostic and central sieve

The standard-library companion `../sims/central_augmentation_agent25.py` checks (4) against literal binomial coefficients for every 2<=m<=100, 1<=r<m, and p in {2,3,5,7,11,13}; 29,700 tests. It checks the binary shape criterion against the digit sieve for 99,999 radii. It also examines every binary-shape radius r=2^L+2^j-1 with 1<=L<=150 and 0<=j<=L, using primes <=10,000 in (1) and the companion's analytic C3 profile (if 3 divides N then r=2 mod 3). The sieve uses integer arithmetic only; prime generation is exact Eratosthenes. Of 11,475 candidates, only

r in {2,3,4,5,8,9,11,23,32,39}

survive these necessary conditions. This is an exact arithmetic exclusion for all 4<=r<2^151 except the displayed eight values; it is not an exhaustive construction search, and the bound is finite. Several displayed values have already been excluded by separate fixed-radius project results. The infinite binary theorem does not depend on these computations.

Next: apply the digit sieve to noncentral parameters and mixed small-prime quotient classification; investigate the exceptional central values 23,32,39 and the possibility of eliminating the entire infinite binary-shape family. Seek independent review of the analytic argument. No external-priority clearance or Lean formalization is claimed.
