# Unconditional infinitely many CRT-rank counterexamples, with unbounded gap

Agent62, 2026-12-15. **Author-level analytic corollary of the explicit construction in dyadic-crt-counterexample-agent62.md; no assumption on infinitely many Mersenne primes.**

For any a>=3, put P=3^a, d=P/3, e=P/9. Choose an odd prime b with 2b+1>P (and hence 2^b>P), and set X=2^b, Q=X-1. Every prime l dividing Q is odd. The multiplicative order of 2 modulo l divides the prime b, is not 1, and is therefore b. Since b is odd and l-1 even, 2b divides l-1. Thus l>=2b+1>P. In particular P and Q are coprime, and every prime-power factor of Q exceeds P.

Consider ANY coprime two-block CRT decomposition of N=XPQ. Because X is a power of two, it belongs wholly to one block. Let D be the other block, a product of some full prime-power factors of PQ. If D=PQ, the split is X versus PQ. Otherwise, either D omits P, so D<=Q<X, or D omits a prime-power factor L of Q and then D<=PQ/L<Q<X. Consequently every other split is strictly worse: for C=N/D,

    D*(D+C-X-PQ)=(X-D)*(PQ-D)>0.

The optimal coprime two-block CRT rank is therefore X+PQ-1, even if Q is composite. But the construction with quotient cuts e,d gives rank at most

    X+PQ-d+(X-Q)*(d-e)=X+PQ-e.

The strict gap is at least e-1=3^(a-2)-1. For a fixed a, arbitrarily many prime b> P/2 yield distinct orders N. Letting a increase gives an unbounded additive gap. This is unconditional; no claim about infinitude of Mersenne primes is required. All witnesses can be scaled to integer entries without changing rank or fooling-set property. The original rational leading constant is not contradicted by these gaps.

The analytic construction is general and does not enumerate astronomical N. The generic exact spatial certificate sims/crt_gap_family62.py tests seven manageable profiles, including composite odd Q and n=d/e>3, covering 57330 entries and the exact sum, product and conditional-averaging identities behind the rank bound. It also checks four representative prime-exponent modular exclusions and gap arithmetic without enumerating their full matrices. CRTGap62.lean proves four arithmetic kernels (sector dimension sum, adjacent gap, strict gap, comparison of less balanced factor splits); strict local Lean 4.36.0-rc2 PASS, standard axioms only. The order-of-2 argument and construction remain analytic. The rank-866 explicit small witness and exact exponent-five classification have separate certificates.
