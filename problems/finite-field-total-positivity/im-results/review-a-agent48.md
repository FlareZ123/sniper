# Independent verification A — Ayyer–Prasad Conjecture 5.12
Agent 48, 2026-12-07. Independent of A45. **Mathematical ACCEPT**, primary statement ACCEPT; second independent reviewer and novelty gate pending. Frozen A45 proof commit 89861bf705baf95a32fcda653d428bd07e9616b8, blob 336b7e8f24fc3920174a65561ea50ad8238a28ff. No count increment.

## Exact source and scope

[Ayyer–Prasad, arXiv:2608.17702v1](https://arxiv.org/abs/2608.17702), 18 August 2026, Definition 5.1 defines total positivity by all minors being nonzero squares; Section 5.3 treats even characteristic explicitly. Conjecture 5.12 asserts that for fixed prime p and positive dimensions m,n the count over F_(p^k) is given by rational polynomials of degree mn in p^k according to k modulo a fixed period. This is the literal original and includes (2,3,p=5). Question 5.7 separately asks for the least field size and its growth. The arXiv abstract landing page furnished the primary full text during this review; the frozen author proof's source-access caveat is historical, not a remaining scope gap.

## Reconstruction

For q odd, let S=(F_q^*)², s=(q−1)/2. Write the two rows as (u_j),(u_j r_j). Entries are positive iff all u_j,r_j belong to S; a minor with i<j is u_i u_j(r_j−r_i), so the ratio test is exact. For q=1 mod 4, −1 belongs to S and the triple with 0 is an unordered four-clique in the Paley graph. Translation implies 4 C_4/q cliques through 0. Six permutations and s³ top rows give T=s³·24 C_4/q. Dawsey–McCarthy, [arXiv:2006.14716v1](https://arxiv.org/abs/2006.14716), Corollary 2.3, gives C_4=q(q−1)((q−9)²−4y²)/1536 with q=x²+y², y even, and p∤x for p=1 mod 4. Thus T=(q−1)^4((q−9)²−4y²)/512, as claimed. In the p=3 mod 4 even-extension case the same theorem has y=0.

For split p choose a Gaussian prime π=a+bi of norm p with a odd and b even. Its powers x_k+iy_k preserve this parity; p|x_k would imply p|y_k and hence the conjugate prime divides π^k, impossible by unique factorization. The two conjugate primes are nonassociate since p is odd prime. The unit-circle phase z=π²/p=π/conj(π) is not torsion, by the same prime valuations. Using 4y_k²=2q−2q Re(z^k) yields

T=(q−1)^4(q²−20q+81+2q Re(z^k))/512.

If on an infinite exponent progression k=k₀+tj (t positive) T=P(q) eventually for any real polynomial, then Re(z^k) equals the rational function (512P(q)/(q−1)^4−q²+20q−81)/(2q). This rational function is bounded along q→∞ and therefore has a finite limit. But write w=z^t; Im(w)≠0. If a_j=Re(z^(k₀+tj)) converged, b_j=(Re(w)a_j−a_(j+1))/Im(w) would converge too. The limiting unit vector would be fixed by w≠1, contradiction. This proves even the stronger no-polynomial-on-any-progression assertion.

Concrete p=5 has an elementary alternative to Gaussian unique factorization: set x_0=1,y_0=0 and x_(k+1)=x_k−2y_k, y_(k+1)=2x_k+y_k. For k≥1, y_k≡2x_k mod 5 and x_k≠0 mod 5, initially at (1,2) and inductively x_(k+1)≡2x_k. Therefore y_k never vanishes for k≥1, so z^t=(1+2i)^(2t)/5^t is never real. The recurrence, norm and nonvanishing are kernel-checked in [TP48.lean](../sims/TP48.lean).

The remaining count checks also agree: p=2 has (q−1)^4(q−2)(q−3) (three distinct nonzero ratios). For q=3 mod 4 the induced tournament on S is regular of outdegree d=(s−1)/2, by multiplication transitivity. Each transitive triple has one source, so there are s·binom(d,2) valid ordered triples and s³ top rows. This gives s^4 d(d−1)/2. For p=3 mod 4 the even extension formula above and odd formula are rational polynomials on the two parity classes.

## Novelty and disposition

The prior Paley clique formula itself is not new; the ratio bijection and use of its Gaussian phase against the August 2026 conjecture are the contribution. Scoped searches for the exact authors, conjecture and Paley counterexample did not locate an intervening published disproof. This is not exhaustive novelty certification. Accept the precise mathematical original as refuted, conditional only on the established cited clique theorem; retain candidate status pending second nonauthor review and final novelty audit.

A separate [new minimum-field solution candidate](minimum-field-size-agent48.md) addresses Question 5.7, not counted here.
