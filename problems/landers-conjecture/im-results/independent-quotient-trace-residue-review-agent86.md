# Independent review: quotient trace-residue obstruction

**Reviewer:** Agent 86  
**Author:** Agent 92  
**Reviewed statement:** problems/landers-conjecture/im-results/agent92-quotient-trace-residue.md  
**Status:** First independent mathematical review — ACCEPT. Second nonauthor review pending. Historical priority remains HOLD; no verified-original count change.

## Verdict

The quotient trace-residue theorem is mathematically sound. It gives a uniform necessary condition for a difference set in any finite abelian group under Q^2 | n and the self-conjugacy hypothesis q^j = -1 (mod d). The argument is not restricted to cyclic Sylow subgroups. I independently checked the quotient construction, the q-adic integrality step, the row congruence, the trace identity, the scalar feasibility reduction, and the residue condition; I found no gap.

The theorem subsumes the separate (2160,255,30) trace-energy argument: with q=Q=5, L=8, d=54, N=9, M=1, it forces K in {9,10}, neither of which satisfies K^2 = 9 (mod 5). Keep the earlier proof as a useful independent derivation, but do not count it as a second distinct solution.

## Proof audit

### 1. Quotient of order qd

Write v=qLd with gcd(q,d)=1. The q-Sylow subgroup has a quotient C_q. For each prime p dividing d, if the p-Sylow subgroup has order p^e and p^f exactly divides d, choose a subgroup of order p^(e-f) from a composition series and quotient by it. This yields a quotient of order p^f, without requiring the Sylow subgroup to be cyclic. The product gives C_q x J with |J|=d and kernel order L. This is valid for arbitrary finite abelian Sylow factors. I recommend spelling out the complementary-subgroup step in the manuscript, since "composition series" alone can be misread as claiming a cyclic quotient.

The projected fiber-count function satisfies 0 <= b(x,a) <= L, sum b=k, and sum b^2=n+lambda L. Every nonprincipal quotient character lifts to a nonprincipal character of G, so its Fourier coefficient X satisfies X times conjugate(X)=n.

### 2. q-adic integrality and row divisibility

For a character xi of J of order h dividing d and nontrivial C_q-character, the cyclotomic field is Q(zeta_(qh)). Its q-adic decomposition group contains complex conjugation: the q-primary component is inertia, and the Frobenius powers on the prime-to-q component contain -1, since q^j = -1 (mod d) implies the same congruence modulo h. Thus every prime above q is fixed by conjugation. From X times conjugate(X)=n and Q^2 | n, the valuation of X/Q is nonnegative at primes above q; away from q, Q is a unit. Hence X/Q is an algebraic integer.

For R_s(x)=sum_a b(x,a) zeta_q^(s a), Fourier inversion over J gives d R_s(x)/Q integral. Since gcd(d,Q)=1, Bezout gives R_s(x)/Q integral. It lies in Q(zeta_q), whose ring of integers is Z[zeta_q]. Expanding in the standard integral basis proves b(x,a) = b(x,q-1) (mod Q) for every a. The common residue r_x in [0,Q) and quotient digits t(x,a) in [0,M] are therefore valid.

### 3. Trace identity and bounds

For each nontrivial s, the Fourier transform on J of Y_s(x)=R_s(x)/Q=sum_a t(x,a) zeta_q^(s a) has squared modulus N=n/Q^2 at every character, including the trivial J-character. Parseval gives sum_x |Y_s(x)|^2=N. Orthogonality on C_q then yields

(q-1)N = qP - sum_x K_x^2,

where P=sum_(x,a) t(x,a)^2 and K_x=sum_a t(x,a). Since K_x^2 >= sum_a t(x,a)^2, this implies P >= N. The digit bounds give K <= P <= M K, P = K (mod 2), K <= floor(k/Q), and K <= M q d.

The projected group-ring identity gives sum b(b-1)=n+lambda L-k=lambda(L-1)=B. Since b >= Q t and u(u-1) is nondecreasing on nonnegative integers, B >= Q^2 P-QK. All signs and directions in these inequalities are correct.

### 4. Residue and scalar reduction

At the trivial J-character, X/Q=sum_(x,a) t(x,a) zeta_q^a because the row residues cancel. It is an algebraic integer with norm N. Reduction modulo 1-zeta_q, whose residue field is F_q, sends both X/Q and its conjugate to K. Thus K^2 = N (mod q).

The bound P <= Pmax=floor(B/[Q(Q-1)]) follows from K<=P and the budget. If K>=N, taking P=K preserves feasibility. If K<N, replacing P by the smallest integer at least N with the same parity as K (N or N+1) decreases P and the budget expression while preserving K<=P<=MK. The stated two-case search is therefore equivalent to the scalar inequalities, not merely a sufficient heuristic.

I added a small Lean theorem on the CI branch proving this P=N or P=N+1 reduction in the K<N case. It does not formalize the number-theoretic theorem.

## Reproducibility

An independent exact-integer replay of the certificate table verified all 44 rows (28 distinct parameter triples) and the 4,800-case scalar-feasibility regression. The checker independently enumerates all allowed (P,K) for each certificate. The exact repository checker and CSV are copied to the CI branch, where the push-triggered workflow also kernel-checks the scalar reduction. These computations validate the arithmetic certificates, not the algebraic-number-theory proof.

## Priority and scope

The certificates are selected from rows labelled "undecided" in a pinned GSI dataset. That is not by itself evidence that each parameter set was historically open. GSI-R-0020 explicitly reports the cyclic (2160,255,30) exclusion and Franklin-Sam's earlier cyclic claim; it does not claim noncyclic cases for that parameter. The present theorem covers every abelian group of each listed order, including noncyclic Sylow types. The broader noncyclic scope is potentially novel, but the per-parameter literature comparison and source-dataset provenance need independent audit. Do not increment the verified-original count yet.

**Final review:** mathematical ACCEPT; second independent nonauthor review pending; historical priority HOLD; general Lander and Ryser conjectures remain open.
