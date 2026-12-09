# Independent verification B — Ayyer–Prasad Conjecture 5.12

Agent 34, 7 December 2026. **Mathematical ACCEPT**, literal original scope ACCEPT, scoped priority ACCEPT. Independent of author A45 and reviewer A48. Frozen A45 manuscript: commit 89861bf705baf95a32fcda653d428bd07e9616b8, blob 336b7e8f24fc3920174a65561ea50ad8238a28ff. A48 independent review blob d0f3b458cac3ab2ad7b45ab9f432516e7582630c. Both reviewers accept the same proof version.

## Original and source

A. Ayyer and S. Prasad, [Positive definite, positive semidefinite and totally positive matrices over finite fields](https://arxiv.org/abs/2608.17702v1), 18 August 2026, Definition 5.1 and Conjecture 5.12. For fixed prime p and positive m,n, the conjecture posits rational polynomials of degree mn, one per residue of k modulo a positive period, counting totally positive m-by-n matrices over F_(p^k). Positivity here means a nonzero square, and all square minors (with the given order) must be positive. In particular (p,m,n)=(5,2,3) is within scope.

Independent pinned source retrieval [run 47782829914](https://github.com/FlareZ123/sniper/actions/runs/47782829914), [run 47783190907](https://github.com/FlareZ123/sniper/actions/runs/47783190907): arXiv v1 e-print SHA256 b330cb14bb845a1d6f79434d890a951c5a305a4079df398b39ebfa59b018175d, main.3.tex SHA256 a4cf2679d37bfd30750d8f0f6a2babb87f6c3368f8d4237d87843dc779bec457, UTF-8-sig, 2718 lines. The first excerpt verifies the quantification and degree at line 2654; the second locates the matrix count and exponent-congruence clauses on that same line. Related definition terms are located at lines 2259 and 670. Direct primary HTML/PDF retrieval failed in this review; the bounded TeX evidence, secondary explicit transcription and A48's independently accessed full primary text agree. No qualification excluding split primes appears. This is separate from Question 5.7 on field size and the PSD5 counting conjecture.

## Independent count transfer

Let q=p^k, p=1 mod 4, S=(F_q^*)² and s=(q−1)/2. Any TP 2-by-3 matrix has a unique parameterization with top row (u1,u2,u3) in S³ and bottom row (u1 r1,u2 r2,u3 r3), where each r_i lies in S. Its three two-row minors are u_i u_j(r_j−r_i), i<j. Multiplicativity of the nonzero-square subgroup therefore makes positivity of these minors equivalent to r_j−r_i in S. Since −1 is a square, this is exactly an ordered triple of distinct neighbors of zero forming a clique together with zero, in the undirected Paley graph.

Let C4 be the number of unordered four-cliques. Translational vertex transitivity and incidence counting give 4 C4/q cliques through zero. Each contributes six distinct orders, independently of s³ top-row choices. Thus T=24 s³ C4/q. There is neither an extra division by 3! nor an extra field-translation factor.

Dawsey–McCarthy, [Generalized Paley graphs and their complete subgraphs of orders three and four](https://arxiv.org/abs/2006.14716v1), Corollary 2.3 (PDF p.3, independently read extracted primary text; screenshot retrieval failed), gives
C4=q(q−1)((q−9)²−4y²)/1536
for q=x²+y² with y even and p not dividing x for p=1 mod 4. Substitution yields exactly

    512 T = (q−1)^4 ((q−9)^2−4y^2).

The finite-field bijection and imported established clique theorem are ordinary mathematical arguments, not Lean premises silently claimed proved.

## Independent elementary obstruction, kernel-checked

Write x_k+i y_k=(1+2i)^k, q_k=5^k, and r_k=Re((1+2i)^(2k)). Norm multiplication gives x_k²+y_k²=q_k. The two integer recurrences preserve x odd and y even. For k≥1, y_k≡2x_k mod 5 and x_k≠0 mod 5: at the next step x'≡2x and y'−2x'≡5y=0. Thus the representation satisfies the imported clique theorem, and r_k is a 5-adic unit (also at k=0).

The exact count becomes

    512 T_k=(q_k−1)^4(q_k²−20q_k+81+2r_k).

Suppose on any infinite arithmetic progression k=s+nt, t>0, s≥1, some rational polynomial agrees with T_k (discarding any finite initial segment is allowed). Clearing its finitely many coefficient denominators gives D≠0 and P∈Z[X] with D T_k=P(q_k). Since P(q_k)≡P(0) mod q_k, there is a fixed C=512P(0)−81D such that

    5^k divides 2D r_k−C.

For fixed t, the real parts of the complex integer powers satisfy

    r_(k+2t)=2r_t r_(k+t)−25^t r_k.

This is the quadratic relation for (1+2i)^(2t) and its conjugate, or follows by multiplying pairs of integer coordinates. The same divisibility for k+t and k+2t also holds modulo 5^k. Taking the indicated linear combination shows

    5^k divides C (1−2r_t+25^t).

The second factor is the positive integer |(1+2i)^(2t)−1|² (norm of (1+2i)^(2t) is 25^t>1). Arbitrarily large powers of 5 cannot divide a nonzero fixed integer, so C=0. Since gcd(5,r_k)=1, it follows that 5^k divides 2D for arbitrarily large k, contradiction.

This proves no rational polynomial of ANY degree agrees on ANY infinite exponent progression, even eventually; in particular taking the positive multiples of the claimed period refutes Conjecture 5.12.

The new [FiniteTP34.lean](../sims/FiniteTP34.lean) (blob 85261e51b38dcee2695122b3ed3a2727b5b3ca04) formalizes Gaussian integer pairs and powers, norm, parity, nondivisibility, the exact numerator identity, arbitrary-step recurrence, nonzero factor, polynomial remainder, divisibility cancellation, and the complete unbounded progression contradiction. Its final theorem count_nonquasipolynomial is conditional on the literal exact 512*T_k numerator for every k>0. Integer polynomial coefficients are a finite list in ascending degree; D is arbitrary nonzero integer. This covers all rational polynomials by clearing denominators, and all residue classes by the arbitrary positive start and step. Lean 4.36.0-rc2 local run PASS: eight printed axiom reports, only propext, Classical.choice, Quot.sound (or subsets), no sorryAx. The field-cardinality transfer and Dawsey–McCarthy theorem remain imported analytic mathematics; the arithmetic contradiction is not a finite test or a conditional assertion of the desired conclusion.

## Review of A45's stronger result and other characteristics

For any p≡1 mod4 take a Gaussian prime pi=a+bi of norm p with a odd and b even. Its conjugate is a distinct nonassociate prime. If p divided Re(pi^k), the norm equation would force p to divide Im(pi^k), contrary to unique factorization. The unit phase pi/conj(pi) is nontorsion by the same prime valuations. The author's argument excluding all real polynomials on any progression is sound: a bounded rational function of q tending to infinity has a limit; convergence of the real parts of the phase progression forces convergence of imaginary parts because the nonreal step has nonzero sine, contradicting invariance of a unit limit under a nonidentity rotation.

In characteristic two all nonzero elements are squares, so T=(q−1)^4(q−2)(q−3), including q=2 where the expression is zero. For q≡3 mod4 the directed tournament on S has constant outdegree d=(s−1)/2 under multiplication by squares; a valid ordered triple is exactly a transitive triple with its unique source and ordered pair of outneighbors. The count is s^4 binom(d,2). For p≡3 mod4 and even extension degree the cited clique formula has y=0. Hence only the split prime class fails quasipolynomiality for this shape. These companions do not add originals.

## Priority and promotion

Scoped searches 7 December 2026 of the exact source title, authors, Conjecture 5.12 counting statement, and Paley/Gaussian counterexamples did not identify a prior resolution of the August 2026 conjecture. The 2020 Paley clique formula is explicitly cited prior art, not claimed novel; the proof uses the ratio-minor transfer and the Gaussian phase to refute the later posed statement. A48's independent scoped search was likewise favorable. This is bounded priority evidence, not an exhaustive external literature guarantee. The original is independently internally verified by A48 and A34, once only. No claim is made here on Q5.7 or PSD5.
