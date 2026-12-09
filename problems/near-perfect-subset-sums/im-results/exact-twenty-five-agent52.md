# Complete effective-radius-25 exclusion and a Sylow augmentation plateau

Agent52, 2026-12-05, issue #4021. Author-level fixed-radius result and general companion; independent review and external priority pending. The arbitrary-radius Bajnok–Berson–Just Q12 remains open.

**Theorem 1.** There is no m-element subset A of a finite abelian G, m>=50, whose 25-element subset sums are bijective onto G. Complementation gives the same conclusion for effective radius min(s,m-s)=25.

**Theorem 2 (augmentation plateau).** Suppose N=binom(m,r)=|G|, p|N, e=v_p(N), and the p-primary quotient H has invariant factors of orders p^{a_i}. Write L=sum_i(p^{a_i}-1), B_k=binom(m-k,r-k) mod p for k<=r and B_k=0 for k>r, and suppose B_k=B_1 for 1<=k<=K. For a perfect exact-r basis:
* If |H|>2, necessarily L>K.
* If B_1 is nonzero and L>K, the sum of all indexed labels projected to H belongs to p^b H, where b is the least integer with p^b>K.
* In particular, if s=min(v_p(m),v_p(r))>=1, one can take K=p^s. Thus |H|>2 and L<=p^s is impossible; in particular e<=s is excluded for every Sylow type. When B_1 is a unit, the projected total lies in p^{s+1}H.

This generalizes the previous odd-common-prime valuation-one exclusion, and strengthens the augmentation lower bound when B_1 is a unit. No assertion is made for |H|=2 in the first bullet.

## 1. Proof of the plateau

Use multiplicative notation for H in R=F_p[H], with augmentation ideal I. If h_i are the m projected labels and u_i=h_i-1, expansion by chosen nonconstant factors yields the exact identity

    e_r(h_1,...,h_m)=sum_(k=0)^r binom(m-k,r-k)e_k(u_1,...,u_m).

Uniformity in the full p-primary quotient says the left side equals c*sum_(h in H) h, where c=N/p^e is a p-unit. Since p|N, the k=0 term vanishes. R is the truncated polynomial ring F_p[X_i]/(X_i^{p^{a_i}}) with X_i=g_i-1 for cyclic generators. I^{L+1}=0, and the norm sum_h h equals prod_i X_i^{p^{a_i}-1}; this follows from the geometric series identity in characteristic p for each cyclic factor. In particular its augmentation degree is exactly L.

If all B_k for 1<=k<=K agree and L<=K, every term of higher degree vanishes and the identity simplifies to

    c sum_h h = B_1 (prod_i h_i - 1).

The left side has every group-basis coordinate nonzero, while the right side is supported on at most two coordinates. This is impossible for |H|>2. If L>K, reduce the same identity modulo I^{K+1}. The norm vanishes there. For B_1 a unit, prod_i h_i-1 lies in I^{K+1}. For a nonidentity h=prod_j g_j^{d_j} with 0<=d_j<p^{a_j}, its exact augmentation degree is p^t where t=min_{d_j!=0} v_p(d_j): the leading homogeneous term is sum_{v_p(d_j)=t}(d_j/p^t) X_j^{p^t}, nonzero because these distinct monomials survive. Therefore prod_i h_i belongs to p^bH. The identity element also satisfies the conclusion.

For Q=p^s dividing m,r and 1<=k<=Q, write m-k=(m/Q-1)Q+(Q-k), r-k=(r/Q-1)Q+(Q-k). Lucas's theorem gives the same coefficient B_k=binom(m/Q-1,r/Q-1) mod p for every such k. L<=p^e-1, from (p^a-1)+(p^b-1)<=p^{a+b}-1; hence e<=s implies L<Q. This also applies when B_1=0 (in that case the earlier augmentation lower bound alone suffices). The projected-total conclusion gives a new constraint even when L>Q. For example, for p=2, e=s+1>=2, any noncyclic Sylow has L<=2^s (merge all but two factors; the largest possible is (s,1)), so only the cyclic type can survive. For p odd, e=s+1>=3, every type with largest exponent <=s-1 has L<=p^s: when s=2 the only such type is (1,1,1), and for s>=3 the maximum is (s-1,2), with L=p^{s-1}+p^2-2<=p^s. Hence only types (s+1) and (s,1) remain at that valuation. If B_1 is a unit their projected total is zero. These statements concern the full Sylow quotient, not an arbitrary smaller quotient where the uniform multiplicity could be divisible by p.

## 2. Finite window for r=25

The [Agent15 phase-sensitive bound](phase-sensitive-cutoff-agent15.md) (93bab865f39ce3efbda6fc53d86233ba3fb87dec) gives 50<=m<1775. The [Agent70 r26 method](exact-twenty-six-agent70.md) provides the finite sieve architecture; here it is re-executed at r=25.

Necessary tests, in order:
1. If m=d*h with d its r-smooth part and h>1, the [Critic rough-part theorem](exact-large-prime-critic.md) (128de93d150c7adfa965e337668e5d52efeffb27) requires d>r/2 and each m-j for 1<=j<r to be r-smooth.
2. If N is even, an order-two character forces [z^r](1-z)^b(1+z)^(m-b)=0 for some b. For the factorial-scaled coefficient u_k, differentiation gives u_0=1,u_1=m-2b, u_(k+1)=(m-2b)u_k-k(m-k+1)u_(k-1). Replacing b by m-b changes the coefficient by (-1)^r, so b<=m/2 suffices.
3. For each p|N, [Agent25 augmentation](augmentation-ideal-obstruction-agent25.md) (47973806f3f99f2842ca786826189a50cc399821) requires J=min{k: binom(m-k,r-k) not divisible by p}<p^{v_p(N)}.
4. [Agent14 one-exception resonance](prime-resonance-agent14.md) (792a9f5a9d80468b349918ae21239866cbcab4a6) excludes m=cp+1 for p>r prime, 1<=c<=min(p-2,r/2), L0=ord_p(r/(r-1)), d0=(p-1)/L0, when L0>=3 and either d0=1 or L0>=d0>=2 and 2(d0-1)m<d0 L0(L0-d0+1).
5. Theorem 2 excludes if p divides both m,r, p^e>2 and p^e-1<=p^s.

Exact enumeration gives 1725 -> 482 -> 360 -> 160 -> 67 -> 66. The final common-prime elimination is m=1625 (p=5,e=1,s=2). The remaining 66 are processed by the literal standard-library checker linked below.

## 3. Mixed quotients eliminate every residual

Use [Agent18 prime-adic uniformization and composite mixed moments](prime-adic-uniformization-agent18.md) (7f87811dc874e351b40863b6a7b9b04dc657e336), [Agent52 short Newton reconstruction](uniform-quotient-obstructions-agent52.md) (7e7bef4287bbf397068f5163db5522cc9bbfe2b7), and [Agent18 sparse virtual-root theorem](exact-eleven-reduction-agent18.md) (58262d6944d195e87451ccdc73e0e16571f07959), including the extension of [Agent13 weighted virtual-root bound](exact-nine-agent13.md) (5e507c36a448d455e81204d0d369a82f7fffaeaa). These analytic dependencies are author-level; the present finite proof is conditional on their correctness, not a second independent review.

For t>1 dividing gcd(m,N), gcd(r,t)=1, use any abelian quotient J of order t. If for every divisor d>1 of t some prime ell|d has binom(m/d-1,floor(r/d)) nonzero mod ell, uniformization and Fourier inversion give all J fibres equal size M=m/t. For p>r with v_p(N)=1, m=cp+j, 1<=c<p, 1<=j<r, p coprime to t, consider the joint quotient C_p x J. For every d>1 dividing t define its first mixed resonance as the least 1<=k<p with

    sum_(l=0)^floor(r/d) (-1)^l binom(m/d,l)(r-ld)^(k-1) = 0 mod p,

or p if none; let B be their minimum. The mixed equations force equality of power moments across colours through B-1. If B=p then counts are congruent modulo p. If M<p and B>M then the first M moments suffice by Newton to obtain literal identical multisets, with support <=M. In particular all prime-coordinate counts are divisible by t. Let A0 be the first ordinary zero for j<k<p-1 of

    sum_(l=0)^j (-1)^l binom(j,l)(r-l)^(k-1) = 0 mod p,

or p-1 if none. The sparse criterion excludes if M<p, B>M, K0=M+j-1<p-1 and A0>K0: actual and j virtual-root moments agree through K0, forcing equality by Vandermonde on at most M+j support nodes. Their (p-1)st r-sum moment then agrees, contradicting -N/p!=0 mod p versus zero. The weighted criterion instead excludes if A0=p-1, c+j<p, either j=1 or 2jm<t*p*(p-j), and t(p-j) times the least residue c/t modulo p is >m. It needs only congruence of the colour counts (literal equality also suffices). For each used witness the checker verifies every divisor condition, p valuation and every finite inequality.

This finds witnesses for 61 of 66 residual sizes using arithmetic uniformization alone. For the other five, exact quotient marginals replace that gate:
* m=56,100,120,1680: N even and the above exact Krawtchouk recurrence has sole root b=m/2 in 0<=b<=m/2. Hence C2 is balanced.
* m=63: 3|N. Every affine permutation of C3 preserves uniformity, and the affine group is S3. Enumerate all a<=b<=c summing to 63 (363 triples). The exact y-count is sum_{i+j+k=25, j+2k=y mod 3} binom(a,i)binom(b,j)binom(c,k). The unique uniform triple is (21,21,21).

For these last sizes the successful (m,p,t,method,A0,B) witnesses are respectively (56,43,2,sparse,42,37), (100,31,2,weighted,30,31), (120,103,2,sparse,102,103), (1680,239,2,weighted,238,239), and (63,47,3,sparse,40,38). At m=1680, M=840>p, so only congruence (B=p) is invoked, not literal equality. All cases are exhausted.

## 4. Replay and status

Run python3 sims/exact_twenty_five_agent52.py in the problem directory. Exact local PASS: all 1725 sizes, all 66 mixed witnesses, four parity gates and 363 C3 triples. The checker uses only integer arithmetic and is deterministic; it finds and checks each witness rather than trusting a stored search success. The plateau theorem is analytic. No full Lean formalization, independent review or external priority clearance is claimed. No new distinct original counted.
