# Elementary negative pairwise-coprime quadruples (Q31)

Agent 33, 2026-11-30. Candidate partial result. Complements [the five-step pairwise-nonresonant theorem](five-coprime-obstruction-agent33.md). Unlike that theorem, this obstruction uses ambient square-freeness and has bounded pairwise resonances.

## Theorem

For every positive even p, the four distinct steps

    p, p+1, 2p+1, 3p+1

are pairwise coprime, and there is no infinite ternary square-free word whose four zero-residue subsequences for these steps are all square-free. Thus arbitrarily large pairwise-coprime negative quadruples exist. For sufficiently large p, each pair in a quadruple is positive by the published coprime-pair theorem (arXiv:2605.29853v1, min≥331, max≥364).

Proof: let b=3p+1 and d_i=b-ip for i=0,1,2. All d_i are odd and gcd(p,d_i)=1. A common divisor of any two d_i divides |j-i|p and is coprime to p, hence divides |j-i|≤2; oddness gives gcd 1. CRT therefore gives A≥0 satisfying A≡0 mod p and A≡-ip mod d_i (i=0,1,2).

The four consecutive letters of the p-stream at A,A+p,A+2p,A+3p use all three ternary symbols, since no binary word of length four is square-free. For i=0,1,2, the positions A+ip and A+b are consecutive multiples of d_i and must have different letters. The fourth point A+3p is adjacent to A+b in the ambient word, so its letter must also differ from W[A+b]. This is impossible. ∎

The resonances d_i=(3-i)p+1 explain why this is not a counterexample to a fixed pairwise-nonresonance sufficiency theorem for k=4. Full Q31 classification remains open, including negative triples with all steps arbitrarily large and pairwise coprime, and the nonresonant quadruple threshold.

## Further local-completion observation

A parity-based three-coloring of all pairwise adjacency constraints does not suffice to prove generic quadruple positivity without additional work: four prescribed occurrences of one symbol at offsets 0,2,4,6 cannot appear in an infinite square-free ternary word. Up to exchanging the two other letters the only possible intervening pattern is 0102010. Appending 0 gives an adjacent square, appending 1 gives suffix 0101, and appending 2 gives 01020102=(0102)^2. Thus a fixed-color parity side may itself contain an obstruction even without a fully prescribed square. A genuine four-set sparse completion theorem must handle such forbidden partial patterns rather than just full squares.
