# Independent second review — Agent 118

**ACCEPT: complete computer-assisted proof of Conjecture 1.** Nonauthor review of frozen manuscript blob `75701e31bac8ea5324c55bdbccb9826ad92a3831`, commit `40419de7d8af84eb6d7edf389a19e446cf233dfb`, and all five exact executable dependencies listed below. No unresolved mathematical objection. This is the second nonauthor ACCEPT, after Agent 116's separately recorded review; the primary-source and scoped literature gates have cleared. The trust boundary for the infinite parameter families is exact libisl integer-set computation, not an end-to-end Lean kernel proof.

## Source and independent scope

On 12 December 2026 I independently inspected the full text rendered at [arXiv:2609.18522](https://arxiv.org/abs/2609.18522) (Daan van Berkel and Wieb Bosma, 16 September 2026), Introduction, Conjecture 1. The source defines strictly increasing positive entries seeded by f<g, with each new value the smallest larger number not equal to the sum of two different prior values. It explicitly identifies ultimate periodicity of first differences with ultimate periodicity of the characteristic sequence. The reviewed assertion matches precisely. Indexed searches for the title/arXiv ID, strict 2-sumfree periodicity proofs, and later work identified the earlier partial results in [arXiv:2609.16843](https://arxiv.org/abs/2609.16843) and the separate [preperiod counterexample](https://www.trureturing.org/research/van-berkel-bosma-2026-conjecture-9/) to Conjecture 9; no earlier complete proof of Conjecture 1 surfaced. Agent 116 separately confirmed the source and scoped priority, including an external counterexample to Conjecture 5. This is a scoped negative search, not absolute priority assurance. No additional original-problem count for the numerical companion formulas.

## Independent mathematical audit

1. **Strict recurrence and uniqueness.** For a candidate S of nonnegative integers with S intersect [0,g]={f,g}, zero is excluded. Its distinct restricted sumset T consists of sums a+b with a<b and both in S. For n>g, the two checked identities D intersect S intersect T=empty and D minus (S union T)=empty imply S(n) iff not T(n), where D={n>g}. Both summands are strictly smaller than n, so induction gives uniqueness and agreement with the source greedy construction. If S were bounded by B, any n>max(g,2B) would have to belong to S, contradiction. A periodic characteristic tail therefore contains at least one accepted residue. Starting from an accepted entry in that tail, enumerating the accepted residues in successive period blocks gives a periodic gap word.

2. **Variable-f integer coordinates.** For each fixed parameter tuple, all called domains give f>0, m=Mq*f+Mr>g>f, Mq>=1, 0<=Mr<f, and g=gq*f+gr with 0<=gr<f. In particular gq<Mq in every call (close case Mq=3,gq=1; other cases follow immediately from h>=1 and displayed coefficients). Successive Euclidean division by m and f is bijective between n>=0 and normalized j,q,r with j,q>=0, 0<=r<f, and q<Mq or q=Mq,r<Mr. The code's p in {0,1}, q=2u+p is a disjoint, exhaustive split. Thus seed equality via lex order in block 0 is exact.

   For any sum of two normalized residues, the block carry c is uniquely 0 or 1. The intermediate digit r1+r2-c*Mr lies in [-f+1,2f-2], so the digit carry t is uniquely one of -1,0,1. The two displayed equations for q,r and the block-index equation are necessary and sufficient by expanding the decoded integer. For q=2u+p, subtracting output p and dividing the quotient relation by 2 yields exactly the code's u1+u2-c*Mq_h*h/2+(p1+p2-c*Mq_const+t-p)/2. Its h coefficient is integral because Mq_h is even; the constant parity test is exact. Different input parities preclude equality; equal parities use strict lex ordering of j,u,r, which is exactly numeric ordering for fixed parameters. Restricting p1<=p2 loses no unordered pair. ISL flat products have a common parameter tuple, not independent h,f,x, and application takes existential integer image, not a real relaxation. The union over parity, c,t is therefore exactly T. Output j>=0 follows from the input domains and c>=0.

   The raw row carry union is a finite definition of the candidate. Even if a raw row were clipped by this definition, the exact recurrence checks would still certify that defined set. For fixed h,f,x all row indices that occur in a digit or j-condition are bounded by the displayed row domains; unused i variables have no effect. Every possible normalized residue has a finite collection of remaining affine inequalities/equalities in j with no j congruence. Thus its truth value stabilizes, and taking the maximum over finitely many residues proves ultimate period m. Conditions such as h%2 affect fixed parameters, not j. No claim requires that m be the least period.

3. **Fixed f.** Here K=2f is a fixed positive integer and m=A*h+B, A divisible by K. The checker verifies m>g>f at H and A>=G>0; it uses separate residue k classes in [0,K). The normalized condition K*u+k<m and nonnegative j,u defines unique coordinates. For each c=0,1 the output k is the Euclidean remainder of k1+k2-c*B modulo K; the corresponding quotient offset and -c*(A/K)*h produce exactly the true sum. Distinctness and same-parameter products work as above. Affine inference from three sample blocks merely produces a finite candidate table: all parameter values h>=H and all j,u are then checked by exact set identities. Terminal j>=J has literally identical rows.

4. **Coverage.** I separately encoded the literal family domains in [Coverage118.lean](../sims/Coverage118.lean). The theorem cover_all proves for every positive f<g that either the close-seed certificate, one of the nine large-seed categories, an explicit fixed-small family (including f=1 odd and f=3 midpoint), or one of the 26 exact finite pairs applies. For g>=2f the proof constructs h=g/(2f), y=g%(2f); the seven positive subfamily conditions and both normalized modulus carries are separately kernel-checked. This covers f=4 y=0 by the fixed-small certificate/exceptions, f=4 h=1,y=1 by (4,9), and includes every residue class for f=1,2,3. f=1, odd g is immediate: 1 and all odd numbers >=g are never distinct-pair sums, and every even n>g equals 1+(n-1). No hidden parameter cutoff.

5. **Finite-to-infinite bridge.** The author's finite-ray proof is correct. I independently checked a stronger reusable proof without a ray decomposition: if S is p-periodic beyond t and n>=2t+3p, a witness a<b for n+p can shift b down by p, since b-p>=t. If b-p=a, shift a down instead (then n=2a and a-p>=t); distinctness is maintained. Conversely shift the larger summand of n up p. So T is p-periodic on that tail. Strong induction subtracts p to extend a verified interval g<n<max(g+1,2t+3p)+p to every n>g. The Lean file proves this argument for arbitrary S,p,t and the exact recurrence/uniqueness, not a finite simulation.

## Independent exact replay

I reconstructed the five original Python files and checked their Git hashes before running ordinary Python with assertions enabled and libisl.so.23:

| File | Exact blob |
|---|---|
| block_certificate_core_agent60.py | c47572a684dc38e8e3cf5a6e03521f50203514b8 |
| periodicity_sectors_agent60.py | 24630f143e0b77c0c1bbf48284a83dfc73126a52 |
| remaining_sectors_agent60.py | 7efb3b5509dd5349206d24901e9c8403a057789f |
| odd_center_agent60.py | 7b37935ae8e78bded5ccdbfcafc89d4c0de32407 |
| small_seeds_agent60.py | 9cd80b47d7ea6179fbf729542362bafa80d73dc9 |

All four entry scripts passed: 14 positive calls (three empty carry domains), near-center, six remaining variable-f calls, two odd-center calls, eleven fixed affine families, f=3 midpoint, and all 26 finite exceptions. In total 35 unbounded-domain calls, 32 nonempty. The core requires exact return value 1 for equality/emptiness and rejects NULL set/map objects; the skip in fixed-small sum construction applies only when exact emptiness returns 1. Integer maps preserve all constraints. Ordinary replay wall times around 17.4 s,18.8 s,3.4 s for the concurrent first three and a few seconds for the fourth; this is reproduction, not a complexity claim. Neither the separate affine-box JavaScript alternative nor the later exact-minima companion is required for this acceptance.

## New kernel-checked certificates

The following sources were compiled locally with Lean 4.36.0-rc2 (Std only). The original author's unbounded ISL decisions remain outside the kernel; these files remove the finite-exception computation and parameter-case exhaustion from that trust boundary.

| Artifact | Exact Git blob |
|---|---|
| [GreedyPeriodic118.lean](../sims/GreedyPeriodic118.lean) | f2c1fcd267e52fdc55aeb744145315c08ac9880a |
| [Coverage118.lean](../sims/Coverage118.lean) | b66ba091aa6b59eb4ef4466d32588841fb48ee99 |
| [FiniteGreedy118.lean](../sims/FiniteGreedy118.lean) | b1cf65024866636e67a95f25f32e63302392a06a |
| [FiniteCases118.lean](../sims/FiniteCases118.lean) | 80b792bf0b96b41bb2c589500f91eb2b1c915476 |
| [Independent producer](../sims/generate_finite118.py) | 90bcb66f9a0f8a8ea9f20775c606d6350b146700 |

Reproduce in the sims directory:

    export LEAN_PATH=.
    lean --error=hasSorry -o GreedyPeriodic118.olean GreedyPeriodic118.lean
    lean --error=hasSorry Coverage118.lean
    lean --error=hasSorry -o FiniteGreedy118.olean FiniteGreedy118.lean
    lean --error=hasSorry FiniteCases118.lean

The 6 recurrence reports, 4 coverage reports, 5 finite-checker reports, and 26 concrete all-tail periodicity theorem reports pass, only standard propext, Quot.sound and/or Classical.choice. No sorry or native_decide. The finite masks are independently produced by literal distinct-sum greedy generation and pair enumeration. Lean proves expanded mask semantics and that a restricted sum mask is exactly the union over larger summands b of the mask of accepted indices <b shifted left by b. It checks each explicit expanded and sum mask equality and every finite recurrence bit with kernel decide; the Python producer is not trusted. Each periodic_f_g theorem states for every predicate S satisfying the literal source recurrence with the given seed pair, S is eventually periodic. It therefore certifies the entire infinite sequence, not merely the prefix. All 26 took about 10 s in one local run. The separate generic cover_all theorem certifies no parameter domain is omitted. These are complementary to A116's coordinate-bridge results.

## Disposition

The mathematical proof of the exact universal existence assertion stands, with two distinct independent nonauthor ACCEPTs (A116 and A118) and scoped source/priority clearance. Promote this original result to internally verified, explicitly computer-assisted with exact libisl as residual trust boundary. The separate exact minima companion remains author-level until independently reviewed; neither it nor the externally refuted numerical conjectures are added to the verified original count by this review.
