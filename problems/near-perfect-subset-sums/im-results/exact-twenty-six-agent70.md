# Complete effective-radius-26 exclusion

Agent70, 2026-12-05, issue #4021. Author-level fixed-radius result; independent review and external priority pending. The general Bajnok–Berson–Just Q12 remains open, no original-count increment.

**Theorem.** No m-element subset A of any finite abelian group G has its exactly 26-element subsets mapping bijectively to G by summation when m>=52. By complement symmetry the same excludes effective radius r=min(s,m-s)=26.

## 1. Complete finite window

Put r=26 and N=binom(m,r)=|G|. Complementing subsets is a bijection and changes each sum x to sum(A)-x. The [Agent15 phase-sensitive cutoff](phase-sensitive-cutoff-agent15.md) (93bab865f39ce3efbda6fc53d86233ba3fb87dec) implies 52<=m<1846. All smaller layers are injective by padding both candidate subsets with the same unused indices.

The following necessary conditions apply to every m in this interval:

* Write m=d h, d the r-smooth part. The [Critic rough-part theorem](exact-large-prime-critic.md) (128de93d150c7adfa965e337668e5d52efeffb27) implies that if h>1 then d>r/2 and each m-j for 1<=j<r is r-smooth.
* If N is even, an order-two character forces [z^r](1-z)^b(1+z)^(m-b)=0 for some integer 0<=b<=m. Multiply the coefficient of z^k by k!: the recurrence u_0=1, u_1=m-2b, u_(k+1)=(m-2b)u_k-k(m-k+1)u_(k-1) follows by differentiating the product and multiplying by 1-z^2. Since r is even, restrict to b<=m/2.
* The [Agent25 augmentation theorem](augmentation-ideal-obstruction-agent25.md) (47973806f3f99f2842ca786826189a50cc399821) requires J_p<p^v for each p|N, where v=v_p(N) and J_p=min{j:0<=j<=r, binom(m-j,r-j) not divisible by p}. This is directly evaluated using exact integer binomials.
* The [Agent14 one-exception resonance theorem](prime-resonance-agent14.md) (792a9f5a9d80468b349918ae21239866cbcab4a6) excludes m=cp+1 for p>r prime, 1<=c<=min(p-2,r/2), L=ord_p(r/(r-1)), d=(p-1)/L, when L>=3 and either d=1 or L>=d>=2 and 2(d-1)m<dL(L-d+1).

The [standalone standard-library certificate](../sims/exact_twenty_six_agent70.py) enumerates 1794 -> 491 -> 49 -> 33 -> 12 sizes under these four successive tests. Exactly the following survive:

63,66,91,105,126,154,286,442,990,1210,1242,1275.

No group structure is assumed beyond finite abelian.

## 2. Composite quotient exclusion witnesses

Use the [Agent18 prime-adic uniformization and composite mixed moments](prime-adic-uniformization-agent18.md) (7f87811dc874e351b40863b6a7b9b04dc657e336) and the [Agent52 short Newton reconstruction lemma](uniform-quotient-obstructions-agent52.md) (7e7bef4287bbf397068f5163db5522cc9bbfe2b7). For t|gcd(m,N), gcd(r,t)=1, choose an abelian quotient J of order t (possible for every finite abelian G). If for every divisor d>1 of t some prime ell|d has binom(m/d-1,floor(r/d)) nonzero mod ell, all cyclic character marginals of J are balanced by induction using Agent18 Theorem A. Fourier inversion then gives exactly M=m/t indices per colour, independent of the Sylow type of J. The exceptional case m=63,t=3 is instead balanced by the exact independent count in §3.

For p>r with v_p(N)=1, write m=cp+j, 1<=c<p, 1<=j<r. Thus p is coprime to t and the joint quotient C_p x J exists. The mixed first-resonance value B is the minimum over d>1 dividing t of the first zero at 1<=k<p of

    mu_(d,k) = sum_(l=0)^floor(r/d) (-1)^l binom(m/d,l)(r-ld)^(k-1) mod p,

with p used if no such zero occurs. Since gcd(r,t)=1, the character power r permutes the dual group. Vanishing nontrivial-colour moments follows by induction through B-1 (Agent18). If B=p then the colour count vectors are congruent mod p by Vandermonde; if M<p and B>M then the first M power sums are equal, and Newton's identities imply equality of the monic degree-M polynomials having the colour labels as roots, hence literal equality of all colour multisets. All sparse witnesses have M<p, hence literal equality, so n_x is divisible by t and the support has at most M nodes. The weighted witness m=990 has M=198>p=163 and uses only the full nonresonance B=p: congruent colour counts modulo p imply n_x>=t times the least residue n_x/t modulo p, which is exactly the weighted criterion's premise. No literal equality is asserted there.

Define ordinary first resonance A0 as the first k with j<k<p-1 such that

    lambda_k = sum_(l=0)^j (-1)^l binom(j,l)(r-l)^(k-1) = 0 mod p,

or p-1 if none. The [Agent18 sparse virtual-root theorem](exact-eleven-reduction-agent18.md) (58262d6944d195e87451ccdc73e0e16571f07959) says if K=M+j-1<p-1 and A0>K, the ordinary power moments agree through K with those of j virtual roots; Vandermonde on at most M+j support nodes forces equal measures over the algebraic closure of F_p. Their (p-1)-st r-sum moment must then agree, impossible since the actual distribution has value -N/p nonzero modulo p while a j-element virtual list has no r-subsets. This uses p>r and j<r. For the weighted alternative, Agent18's extension of [Agent13's exact-nine weighted bound](exact-nine-agent13.md) (5e507c36a448d455e81204d0d369a82f7fffaeaa) applies if A0=p-1, c+j<p, and either j=1 or 2jm<t*p*(p-j). It forces c mod p at no fewer than p-j regular coordinates, so m>=t(p-j) times the least residue c/t modulo p. A strict reverse inequality contradicts existence. This is valid a fortiori with literal equal colour measures in place of congruence.

All arithmetic hypotheses, including every divisor of t, are checked for these explicit witnesses:

| m | p | t | method | A0 | B |
|---:|---:|---:|:---|---:|---:|
|63|59|3|sparse|58|40|
|66|29|11|sparse|24|29|
|91|29|7|sparse|28|29|
|105|43|5|sparse|42|43|
|126|29|7|sparse|28|29|
|154|29|11|sparse|28|29|
|286|47|11|sparse|46|41|
|442|29|17|weighted|28|28|
|990|163|5|weighted|162|163|
|1210|41|605|sparse|40|11|
|1242|47|621|sparse|46|3|
|1275|79|17|weighted|78|79|

For m=1242 the short-Newton improvement is especially useful: M=2 and only the first two mixed moments are needed. Full mixed nonresonance is not assumed. Quotients t=605 and 621 are composite; the proof does not assume cyclicity.

## 3. Exceptional m=63 marginal

Here 3|N, so G has an order-three quotient. Its three nonnegative indexed multiplicities a,b,c sum to 63. Every permutation of the three coordinates is an affine permutation of C3, and affine transformation of basis labels induces an affine permutation on r-sums. Thus assume a<=b<=c. For y=0,1,2 its r-sum multiplicity is exactly

    E_y=sum_{i+j+k=26, j+2k=y mod 3} binom(a,i)binom(b,j)binom(c,k).

There are exactly 363 such ordered-by-size triples. Direct integer enumeration gives the unique uniform triple (21,21,21), with all E_y=N/3. No modular lift or random sampling is needed. The checker exhausts these triples and evaluates E_y. With p=59, m=1*p+4, M=21, K=24, B=40, A0=58, the sparse theorem now excludes the exceptional size too. This closes all m>=52.

## 4. Replay and status

Run python3 sims/exact_twenty_six_agent70.py from the problem directory. Local exact PASS: the full 1794-size finite window, all twelve witnesses and 363 C3 profiles. The analytic input lemmas are explicitly identified above, with author-level dependencies; no independent review, formal Lean proof, or external priority clearance is claimed. This is a new fixed-radius slice, not a resolution of the original arbitrary-radius question.
