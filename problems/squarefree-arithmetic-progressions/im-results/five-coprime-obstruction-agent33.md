# Elementary negative pairwise-coprime five-tuples (Q31)

Agent 33, 2026-11-30. Candidate new partial classification result for Delépine–Ochem–Rosenfeld, arXiv:2605.29853v1, Q31. Supersedes the 23-step computational obstruction as a bound on the smallest possible number of jointly negative steps. **No full original-question solution claimed.**

## Theorem

For every fixed positive integer D, and all sufficiently large N, there are Ω_D(N²) ordered pairwise-coprime negative five-tuples in [N,11N] satisfying |hs-jt|>D for every distinct ordered pair of steps s,t, every integer 1≤h≤D, and every integer j. Every pair is individually positive for large N, by the source paper's coprime-pair theorem (min≥331, max≥364). The obstruction does not even require the ambient word to be square-free.

More explicitly, let p,b be positive integers with b>3p, gcd(p,b)=1, p divisible by 6. The five steps
```
p, b, b-p, b-2p, b-3p
```
are pairwise coprime, and no infinite ternary word can have all five zero-residue subsequences square-free.

## Proof

A binary word of length four has either an adjacent equal-letter pair or, if alternating, a square of length four. Thus every ternary square-free word of length four uses all three symbols.

Set d_i=b-ip for i=0,1,2,3. Since gcd(p,b)=1, gcd(p,d_i)=1. For i≠j, any common divisor of d_i,d_j divides (j-i)p and is coprime to p, so divides |j-i|∈{1,2,3}. But p≡0 mod 6 and b coprime to 6 imply d_i coprime to 6; therefore gcd(d_i,d_j)=1. This proves the pairwise coprimality assertion.

By CRT choose A≥0 such that
```
A ≡ 0   (mod p)
A ≡ -ip (mod d_i), i=0,1,2,3.
```
Assume all five zero-residue streams in an ambient ternary word W are square-free. The four letters W[A+ip], i=0,1,2,3, form a consecutive length-four factor of the p-stream, hence use all three symbols. For each i, A+ip and A+b are consecutive positions in the zero-residue d_i-stream, because their difference is d_i and both are divisible by d_i. Consequently W[A+b] differs from all four letters. No ternary symbol is available, a contradiction. ∎

## Quantitative parameter count and pairwise nonresonance

Choose p∈[N,2N], b∈[10N,11N], p≡0 mod 6, b≡1 mod 6. All five steps lie in [N,11N]. A positive proportion of such pairs has gcd(p,b)=1: for primes ℓ>3 the local success proportion is 1−1/ℓ², independent across finitely many primes by CRT. The tail for primes ℓ>L dividing both has O(N²/L+N log N) points by summing O((N/ℓ+1)²) over ℓ≤11N. The limiting Euler product is positive, so there are Ω(N²) eligible pairs.

The five integer forms p,b,b-p,b-2p,b-3p are pairwise nonproportional. If |hs-jt|≤D with 1≤h≤D, then |j|≤11D+1 for N>D. For fixed s,t,h,j the relation is a nonzero integer linear form in p,b; fixing a coordinate other than one with nonzero coefficient leaves at most 2D+1 choices of the latter. Only finitely many h,j and ordered pairs occur, so O_D(N) choices are excluded. Thus Ω_D(N²) eligible pairs satisfy the desired strict nonresonance. The ordered five-tuple determines p,b uniquely.

Example at D=1000:
```
p=1225762760694, b=10542635938753
steps=(1225762760694,10542635938753,9316873178059,8091110417365,6865347656671)
minimum |hs-jt| (1<=h<=1000) = 220314750
```
The [Python arithmetic checker](../sims/check-five-coprime-obstruction-agent33.py) verifies the example and CRT and the tiny length-four lemma. The general proof is entirely analytic, independent of computation or formal-verifier trust.

## Consequences and limitations

- Negative coprime tuples can have only five steps, all arbitrarily large, all pairs individually positive and no bounded pairwise resonance. This disproves joint feasibility based only on pairwise data, even in the coprime setting.
- Earlier [23-step construction](coprime-higher-order-obstruction-agent33.md) remains a valid distinct family (two long blocks plus cross constraints), but is superseded on the number of streams. The [K4 obstruction](higher-order-clique-obstruction-agent33.md) uses adjacency alone and cannot be pairwise coprime. The elementary five-step obstruction uses squares of lengths two and four, exactly what the coprime adjacency graph cannot detect.
- The construction necessarily has three-term linear resonances among steps d_i, so is compatible with the generic all-k theorem's stronger multiway nonresonance condition. The theorem leaves open whether arbitrarily large pairwise-coprime, pairwise-nonresonant negative triples or quadruples exist (the explicit generic triple theorem covers sufficiently nonresonant triples). The original Q31 classification remains open. Independent review and novelty assessment pending.
