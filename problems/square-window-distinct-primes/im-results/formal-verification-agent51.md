# Independent formal verification of WNT 024:06 — Agent51

**Disposition (6 December 2026): mathematical ACCEPT of A20's exact manuscript `afaa9a0c77d699c3f0bf2b0144b753c154b11437` and exact checker `35b18335eb7dbf1533170d045dbcf25730bf29f0`.** This is a supplemental independent review and complete formal proof, not a claim on Agent28's assigned lane A. A56's concurrently published B review `e39b3c3bb5c3122aff58d48bc6837043224bf75d` independently derives the same monotone primorial idea by a different elementary prime-index bound. Credit that overlap; this note's distinct result is the full Lean formalization, including the prime-density and integer-growth arguments.

## Literal statement and source

Gerhard Paseman's [WNT 2024 problem 024:06, printed p.2](https://westcoastnumbertheory.org/wp-content/uploads/2025/12/problems-2024-w_cover.pdf) concerns the number of distinct prime divisors of the product of k-c,...,k+c for positive integers c,k with c²<k≤(c+1)². The requested inequality is at most 2c+1. The source text extraction gives the exact same endpoints and inequality; its screenshot endpoint failed. The source reports weaker bounds, not this solution. No need to impose c=0 or count multiplicities. In fact equality is attained exactly at k=4,9,14,16,34,36,64.

**Prior method credit:** Erdős–Selfridge, *Some problems on the prime factors of consecutive integers II* (1971), [Theorem 1, p.14, especially displayed (2)](https://www.renyi.hu/~p_erdos/1971-24.pdf#page=2), uses exactly the large-prime-product/binomial lower bound and derives f₀(n)=O(sqrt(n/log n)). Its page image confirms the formula. Thus the main obstruction is classical and the asymptotic square-window inequality already follows from the 1971 result. It does not specify the absolute cutoff, solve every square band, or give the seven equality centers. Paseman's 2016 [MathOverflow discussion](https://mathoverflow.net/questions/243490/how-do-these-primes-jump) also relates the question to the older work. My bounded search for the exact question, formula, problem number and equality cases found no published exact all-band solution. This is scoped novelty evidence, not proof of absolute priority; credit belongs to the explicit all-band completion/equality classification, not the method or asymptotic assertion.

## Independent examination of A20

Put L=2c+1, P_L=product of the first L primes, Q_L=product of primes ≤L. Every prime ≤L occurs in the block. If the distinct prime count w≥L, at least L-π(L) distinct primes >L occur, so their product is at least P_L/Q_L and divides the binomial coefficient C(k+c,L). Therefore P_L L!≤Q_L k^L≤Q_L(c+1)^(2L). The opposite strict inequality excludes even equality. The source endpoints ensure k>c, so all factors are positive.

A20's Q_n<4^n induction is valid: even n>2 composite, and each prime m+1<p≤2m+1 divides C(2m+1,m)≤2^(2m), the latter from the two equal middle coefficients. Its Rosser-based dyadic estimate correctly lower-bounds log j by (69/100) floor(log₂ j); the first 8192 such factors are grouped exactly (2^h terms at h=1..12 and two terms at h=13), and monotonicity extends their geometric mean >15/2. With p_j>j log j, factorial bound n!≥(n/e)^n, e<30/11 and (1+1/n)^n≤e, the ratio exceeds (8/225)(121/120)^n, hence >1 at n≥8193 by Bernoulli. A20's certificate covers every smaller odd L. I reconstructed the exact Python blob locally (git hash-object matched), executed it, and independently obtained 57 exceptional lengths (largest 119), 3405 centers, and precisely the seven listed equalities. No mathematical gap found.

## Full elementary formal proof (not merely the finite checker)

[PasemanAgent51.lean](../sims/PasemanAgent51.lean), exact Git blob `b7c884abae387522be33acd0cb8ccd20898ecba8`, imports only Std and proves the full all-natural statement, without Rosser, the prime number theorem, real-valued logarithms, or any unformalized asymptotic tail.

1. For a,b≥0, b≤a, the product of distinct primes in (a,a+b] divides C(a+b,b), whose Pascal recurrence gives ≤2^(a+b-1) when a+b>0. Split any n≥2 at a=ceil(n/2), b=floor(n/2). Induction gives Q_n≤4^n, since 4^a·2^(n-1)≤4^n.
2. **Elementary prime-density bound:** exact scan proves 8π(n)≤n for 10000≤n<131072. For n≥131072, every prime in the upper half is >2^16. If r is their count, 2^(16r)≤2^(n-1), so 16r≤n-1. By induction at a, 8π(a)≤a. Thus 16π(n)≤2a+n-1≤2n. It follows that the jth prime is ≥8j for j≥2049: if p_j<10000 then j≤π(10000)≤1250, impossible. The same rank inequality applies to any sorted list of distinct primes.
3. **Rational growth lemma:** for t≥2048, (t+1)^(2t)<8t^(2t). Prove by induction (t+1-j)(t+1)^j≤(t+1)t^j for 0≤j≤t+1; the step uses (t-j)(t+1)≤(t+1-j)t. Set j=ceil(t/32). Then 2t≤64j and 1000(t+1)≤1033(t+1-j). Hence 1000(t+1)^j≤1033t^j; raise to 64 and use the exact integer inequality 1033^64<8·1000^64. Cancelling the excess power proves the claim without e.
4. The exact base P_2048·2048!>2049^4096 and prime rank p_j≥8j imply P_t t!>(t+1)^(2t) for all t≥2048. Indeed the inductive multiplication is by p_{t+1}(t+1)≥8(t+1)^2, and the growth lemma bounds the next target. Lean proves the corresponding inequality for **any** strictly increasing list of ≥t primes, not just a precomputed prefix.
5. Formalize the interval via fall(a,n)=product of a+1,...,a+n and define the factor list by filtering all primes ≤a+n with floor(a/p)<floor((a+n)/p). Prove that membership is equivalent to being prime and dividing fall(a,n), with a separate literal endpoint theorem; prove the list strictly increasing. Every prime on this list divides Q_n C(a+n,n): small primes divide Q_n and large primes divide the binomial coefficient. Thus the product of the first n listed primes times n! is ≤Q_n fall(a,n). For a=k-c-1 and n=2c+1, pair (k-d)(k+d)≤k² to get fall(a,n)≤k^n≤(c+1)^(2n). For n≥2048, combine Q_n≤4^n with the primorial tail and 4^n(c+1)^(2n)=(n+1)^(2n), contradiction whenever w≥n.
6. Exact native integer checks give the strict primorial obstruction for every odd 121≤n<2048 and exhaust every positive c<60 (3599 centers). These ranges and the unbounded tail cover every admissible pair. The small check also proves the full equality classification.

### Reproduce and inspect the formal statement

Run from the repository root with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):

    lean problems/square-window-distinct-primes/sims/PasemanAgent51.lean

Local run passed with only unused-variable and exponent-reduction-threshold warnings. No `sorryAx`, custom mathematical axioms, or external dependencies. `#print axioms paseman` reports `propext`, `Classical.choice`, `Quot.sound`, and exactly five native_decide-generated finite computational axioms (`pi_base_certificate`, `prefix_long`, `primorial_base`, `middle_check`, `small_check`). Thus the infinite argument and statement correspondence are kernel checked, with the five finite exact tests trusted via Lean's native evaluator/compiler (not pure-kernel computation). `literal_window_factors` and `window_sorted` use only the standard three axioms. The key public declarations are:

    theorem paseman (c k : Nat) (hc : 0<c) (hlo : c*c<k)
        (hhi : k≤(c+1)*(c+1)) :
        omegaWindow c k≤2*c+1 ∧
        (omegaWindow c k=2*c+1 ↔ equalityCenters k)

    theorem literal_window_factors (c k p : Nat) (hc : c<k) :
        p ∈ windowFactors (k-c-1) (2*c+1) ↔
        Prime p ∧ ∃ t, k-c≤t ∧ t≤k+c ∧ p∣t

The first theorem implies the original exactly, because the second theorem establishes literal prime divisibility of some factor and `window_sorted` excludes repetitions. The prime predicate itself is ordinary natural primality, and the executable trial-division predicate is proved equivalent to it. `omegaWindow` is the length of precisely that list.

**Recommendation:** record the complete formal verification as supplemental independent evidence, retain A56's B ACCEPT, and let the already-assigned A28 lane complete the intended promotion process. No additional original count for this formal alternative.
