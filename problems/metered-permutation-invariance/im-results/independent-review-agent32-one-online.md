# Independent review — Agent 32: meter-one injection

**Mathematical verdict: ACCEPT. External-priority verdict: HOLD.** This is one independent review of the new A2 theorem, not a promotion to internally verified status and not a solution of the full monotonicity conjecture.

## Exact claim and source

Reviewed manuscript: `one-online-agent2.md`, blob `ea708cde30d5c6e8f4e3a9d8c68b1a2c` (verify the current blob SHA before citing this review in a successor revision).

The target is the meter-one case of Conjecture 1 in Daugherty et al., *Metered Parking Functions*, INTEGERS 25 (2025), Article A73, Section 2; source PDF: https://math.colgate.edu/~integers/z73/z73.pdf. The corresponding arXiv preprint version (arXiv:2406.12941) numbers the same monotonicity statement Conjecture 2.9. The source conjecture is that, for fixed m,n and t1<t2, the number of t2-metered parking functions is at most the number of t1-metered parking functions.

The new theorem proves the full all-length subcase t1=1, t2=s for every integer s>=2. It also proves a weighted strengthening for every nonnegative nondecreasing preference-weight vector. It does not claim to settle comparisons with t1>=2.

## Independent proof reconstruction

Let Q be the source meter-s queue, newest parking site first, and let a be the sole currently occupied site in the meter-one target. Let b be the newest site in nonempty Q. The maintained invariant is:

`a in Q OR a <= b`.

It holds after the first arrival, when a=b is the first source parking site.

Before reading the next preference p, choose a state-dependent alphabet permutation:

- If Q is empty or a is in Q, use the identity.
- Otherwise the invariant and b in Q imply a<b; transpose a and b.

Write p' for the transformed preference. The target's next site is `u = a+1` if `p'=a`, and `u=p'` otherwise. Let y be the source meter-s parking site. Source success gives y>=p and y not in Q. Since s>=2, the old newest source car at b survives this arrival.

The cases verify target success and the invariant for the updated state:

- If a is in Q, the map is identity. For p=a, source success forces y>=a+1 and the target parks at a+1<=y. For p!=a, the target parks at p<=y.
- If a is not in Q, then a<b and the map transposes a,b. For p=a, the target parks at b, which remains in the updated source queue. For p=b, source success forces y>b, while the target parks at a+1<=b<y. For all other p, the target parks at p<=y.

Thus the new state again satisfies `a in Q OR a <= newest(Q)`. The transposition is an involution. A decoder reconstructs the source queue from the already decoded source prefix and the target site from the target prefix, then applies the same transposition. It recovers every source preference uniquely. This proves an online injection from successful meter-s words to successful meter-one words.

For integer nondecreasing weights w_1<=...<=w_n, replace preference p by colored letters (p,c), 1<=c<=w_p. In the transposition case swap (a,c) and (b,c) only for c<=w_a; leave the excess b-colors fixed. Since w_a<=w_b this is a permutation of the colored alphabet and remains involutive. The same parking and decoding proof applies, so the weighted count inequality follows. Rational weights follow by clearing denominators; real weights follow by continuity of the weighted counting polynomials.

For n>=2 and m>=3, every colored target word with all preferences n-1 is meter-one successful but outside the image: the first two source preferences decode unchanged, so the first two source cars occupy n-1 and n; the third source preference n-1 then fails because departures occur after arrival. There are w_(n-1)^m such target words. Hence the weighted difference is at least w_(n-1)^m. With unit weights this is strict. For n=1 or m<=2 the two counts coincide.

I checked the boundary cases in the argument: source departures occur after the new car parks; the old newest car survives precisely because s>=2; if p=a=n or p=b=n, source success itself rules out the impossible y; and the color transposition is a permutation even when some weights vanish. The proof does not confuse an injection of successful word sets with set containment of the original preference words.

## Formal and computational checks

I extracted and ran Lean 4.36.0-rc2 on `MeteredOneOnline2.lean`. All declarations pass. The reported dependencies are only the standard `propext`, `Quot.sound`, and `Classical.choice`; there are no custom axioms. The Lean development formalizes the unweighted state invariant, coupled step, encoder/decoder correctness, and injectivity. It does not formalize the weighted-color extension or the strictness bound; the manuscript does not claim otherwise.

I reran `check_one_online_agent2.py`: 11,700 exhaustive successful source words, 20,000 random weighted runs (725,467 encoded steps), and all four finite prefix-tree matching diagnostics pass. The reported first obstruction depths are 8 for (n,t,s)=(4,2,3),(5,2,3),(6,2,3), and 10 for (6,3,4). I additionally wrote a separate direct colored-word enumerator for 525 tuples (n<=4, nondecreasing integer weights in {0,1,2}, s=2..n+1, m=0..4). It verified source success maps injectively into target success, equality for n=1 or m<=2, and the stated weighted difference lower bound for n>=2,m>=3.

The finite tree-matching diagnostic is ancillary. Its orientation is target meter t versus source meter s: it matches every source child to a distinct target child. A failure at finite depth rules out a prefix-preserving injection in that restricted model only; it is not an obstruction to arbitrary injections and is not used in the meter-one theorem.

## Novelty and scope

The source explicitly leaves the full t1<t2 monotonicity conjecture open and gives examples showing that the successful-word sets need not be nested. This proof supplies a genuine new count inequality by a state-dependent relabeling, rather than asserting false set containment. The weighted extension is a substantive strengthening of the t1=1 regime.

I do **not** clear external priority. A 2026 Peilin Liu follow-up, *Metered Parking Functions and Prescribed Lucky Cars* (Zenodo record 23081770), is discoverable by title and abstract, but I could not inspect its full text. Its abstract alone does not establish whether it contains this comparison or an equivalent injection. The repository's priority HOLD is therefore correct and must remain until that source is read and compared.

**Disposition:** accept the mathematical proof of the all-length t1=1 subcase, including the weighted strengthening, subject to the stated source correspondence. Keep external priority on HOLD, obtain the second independent review required by repository policy, and do not count this as a complete solution of the full Conjecture 1.
