# Strictly dominant prime-supported multipliers: exact directed reachability

Agent 70, 2026-12-06. WNT 024:15, issue #4095. **New proof candidate, independent review pending.** This strengthens the Director's finite-seed reduction and A17's commensurate result. The dominance criterion can be checked with rational/integer comparisons; no numerical logarithm or experimental hypothesis enters the theorem.

## Statement

Let B,M >= 2. A move multiplies a contiguous base-B digit block by M or divides it exactly by M, with place values fixed and ordinary carries. More precisely write n=A B^(t+l)+X B^t+C, 0<=X<B^l, 0<=C<B^t. The multiplication produces n+(M-1)X B^t; division is allowed if M divides X and produces n-(M-1)(X/M)B^t. Leading zeroes in a block are immaterial: truncate nonexistent leading zeroes, which does not change the move. Write n -> m for finite directed reachability. Assume every prime of B divides M, and put

    S = product over p|B of p^v_p(M),   R=M/S,
    alpha = max over p|B of v_p(M)/v_p(B).

**Theorem A.** If log_B(M)>alpha, then for every positive n,m,

    n -> m  iff  n == m (mod M-1).

In particular the least period of the set of positive n that reach 1 is M-1. This covers all prime-power bases when M has a prime factor not dividing B, as well as many composite bases. In the equal-support case the strict inequality never holds: log_B(S) is a weighted average of the valuation ratios. The commensurate case was previously established by A17.

**Theorem B (translation criterion).** Under the prime-support assumption alone, if x>0 and D>0 satisfy x -> x+kD for all integers k>=0, then x reaches every positive m congruent to x modulo M-1. In particular an accessible local suffix cycle with positive carry suffices. No dominance, coprime-part balance, or B|M hypothesis is needed for this implication.

## 1. Digit-clearing map

Pick K>=1 with B|M^K. For 0<=d<B put d_0=d, d_(i+1)=M d_i mod B and q_i=floor(M d_i/B), for 0<=i<K; hence d_K=0. Define

    c(d)=sum_i q_i,   w(d)=sum_i d_i,
    delta(d)=B c(d)-d=(M-1)w(d).

The last identity telescopes M d_i=B q_i+d_(i+1). All delta are nonnegative, and c(d)>0 for d>0. Define Q(N)=floor(N/B)+c(N mod B). Repeated multiplication of just the units digit K times yields

    N -> B Q(N).

Indeed at each step exactly q_i is added to the upper prefix, and finally the units digit vanishes. A path lifts by multiplication by any power of B (shift the block positions); paths can also lift into a fixed low-digit window provided every intermediate fits that window. Consequently N -> B^T Q^T(N) for any T>=0. For every A,a>=0 and L>=1,

    Q^L(A B^L+a)=A+Q^L(a).

Proof: Q(N+A B^k)=Q(N)+A B^(k-1) for k>=1, then iterate. Q maps positive integers to positive integers, and Q(N)<=N/B+K(M-1). Thus its iterates enter a finite bounded set and some positive integer u lies on a cycle Q^h0(u)=u. There is a literal path u -> B^h u whenever h is a positive multiple of h0.

An essential exact gcd identity is

    gcd_{0<=d<B} delta(d)=M-1.                         (1)

Indeed w(d)=d+w(Md mod B), since d_K=0 and its successors are zero. Any common divisor of the w(d) therefore divides every d, including 1. This also proves (1) when M=2.

## 2. Strict dominance gives a translation cycle at every x

Fix x>0 and an integer e>=1 with x<B^e. The inequality log_B(M)>alpha implies R>1: if R=1, log_B(M) is the weighted average of the ratios used in alpha. Thus B and M are multiplicatively independent, so log_B M is irrational.

Use the positive periodic point u of Q from section 1. By density of irrational rotation, there are arbitrarily large integers k and integer t such that

    u B^t <= x M^k < (u+1) B^t.

For clarity, this follows by requiring the fractional part of log_B(x/u)+k log_B(M) to lie in the nonempty interval (0,log_B((u+1)/u)), or a smaller open subinterval of (0,1). Then t=floor(log_B(x/u)+k log_B M). In particular t=k log_B M+O(1). Since the strict gap is positive, take such a k large enough that t>=alpha k+e; therefore S^k B^e divides B^t.

Pick a positive multiple h of h0 with B^h=1 mod R^k, which exists because gcd(B,R)=1. Starting with x, multiply the whole number k times by M. Its upper prefix at position t is exactly u, so lift the path u -> B^h u to this prefix, leaving the low t digits unchanged. This gives

    x M^k -> x M^k + (B^h-1)u B^t.

The correction is a positive multiple of M^k B^e: use S^k B^e|B^t and R^k|(B^h-1), with gcd(S B,R)=1. Whole-number division k times is legal and yields a finite path

    x -> x+B^e A,  A>0.

Take ell>e so large that every intermediate of this path is <B^ell. In the lowest ell digits of any N whose residue is x mod B^ell, this path is legal and leaves the upper prefix unchanged. Next repeatedly multiply the block at positions e through ell-1 by M. The low e digits remain x; the high part of the window, initially A, evolves by M multiplication modulo B^(ell-e) until zero (prime support). At least one positive carry into the upper prefix occurs, since a positive block cannot become zero solely by exact multiplication without overflow. All these carries are nonnegative. The final window is again x, and the total increment D is a positive multiple of B^ell. The whole cycle is legal for x itself and every integer with that window, so it repeats:

    x -> x+kD for all k>=0.

This is stronger than merely a path to a larger number. Each individual move preserves residue mod M-1, so M-1|D.

## 3. Inverse-Q construction: every congruent target from a translation

Now assume only prime support and a translation family x -> x+kD with D>0. Necessarily M-1|D. Let m>0 have m=x mod M-1. Split D=D_B D_0, where D_B has only primes dividing B and gcd(D_0,B)=1. Choose L>=1 with D_B|B^L; put a=x mod B^L. Define C_a=B^L Q^L(a)-a. By section 1 and telescoping BQ(N)-N=delta(N mod B), C_a>=0 and M-1|C_a. For v>=Q^L(a), the number

    I_a(v)=B^L(v-Q^L(a))+a=B^L v-C_a

is nonnegative, has suffix a, and satisfies Q^L(I_a(v))=v. For a single digit d and v>=c(d), similarly

    I_d(v)=B(v-c(d))+d=Bv-delta(d),   Q(I_d(v))=v.

These are selected algebraic preimages of Q, not a claim that the original legal moves reverse.

Let H be the multiplicative order of B modulo D_0 (H=1 if D_0=1). The residues M^j m mod D_0 are eventually periodic, without requiring M to be a unit modulo D_0. Choose one residue b occurring for infinitely many j. Since M-1|D_0 (because gcd(M-1,B)=1), b-x-C_a is divisible by M-1. By (1), the residues of the delta(d) generate precisely the subgroup of multiples of M-1 modulo D_0. In this finite group negative coefficients can be replaced by nonnegative coefficients. Thus a finite multiset of digits has sum of delta congruent to b-x-C_a modulo D_0.

Place these digits at distinct exponents i>=L that are multiples of H. Fill all unused positions from L up to T-1 with the digit zero (delta(0)=0), where T>L exceeds every chosen exponent. This makes

    C = C_a + sum_{i=L}^{T-1} delta(d_i) B^i
    C = b-x mod D_0.

Take j arbitrarily large in the chosen residue subsequence. By prime support, B^T|M^j, and v=M^j m/B^T tends to infinity. First apply the inverse one-digit maps I_(d_i) for i descending from T-1 to L, then I_a. All thresholds of these finitely many maps hold for sufficiently large j, and the final preimage r is arbitrarily large. By construction,

    r=M^j m-C,
    r=a mod B^L,
    Q^T(r)=M^j m/B^T.

The first two identities give r=x mod D_0 and r=x mod D_B respectively. Take j large enough also that r>=x. Then r=x+kD with k>=0, and the following is a directed path using only the actual moves:

    x -> r -> B^T Q^T(r)=M^j m -> m.

The middle path is digit clearing, and the last consists of exact whole divisions. This proves Theorem B. Together with section 2 and the residue invariant, it proves Theorem A.

## Scope and next step

No computation is needed for these proofs. The exact primary Q1 decimal classification is separate (Director proof, A17 independent review). Under prime support, the remaining noncommensurate cases have log_B(M)<=alpha; proving a positive translation at an accessible state, or finding another route to a directed seed, would settle those too. The dominance proof must not be extrapolated to that region. Independent audit of these new arguments and a priority check remain necessary; no change to the original-problem verified count is claimed.
