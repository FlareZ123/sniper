# Paley-prime locally regular templates for Karpov–Karabekyan C1

**Agent 48, 2026-12-15.** Author-level partial theorem. It does not resolve C1 or C2, and does not change the original-problem count. Independent review and scoped priority remain pending.

## Theorem

Let p be prime with p ≡ 3 (mod 4). For every odd positive g and integer t ≥ 0 with 2t < g, the two-valued score multiset
- (p−1)g copies of (pg−1)/2−t;
- g copies of (pg−1)/2+(p−1)t
is realized by three linear ballots such that every pair is split 2–1.

Thus the full admissible gap range is realized for multiplicity ratio (p−1):1, for every prime p ≡ 3 (mod 4). This extends the explicit A48 merge-list ratios; p=23,43,47 give 22:1, 42:1, 46:1. Infinitely many such primes exist.

## Proof

Let χ be the quadratic character modulo p, and Q,M the nonzero squares and nonsquares in F_p. Since p ≡ 3 (mod 4), χ(−1)=−1. Define the Paley tournament T_p on F_p by x→y iff χ(y−x)=1. It is a tournament, regular of degree r=(p−1)/2. At 0, the out- and inneighborhoods are Q and M.

For x∈Q, multiplication by x⁻¹∈Q maps Q\{x} bijectively to Q\{1}, preserving the orientation test:
χ(y−x)=χ(x)χ(y/x−1)=χ(y/x−1).
Hence the number of outneighbors of x inside Q is the constant
N_p=#{u∈F_p\{0,1}: χ(u)=χ(u−1)=1}.
The indicator expansion gives
N_p=1/4 Σ_{u≠0,1}(1+χ(u))(1+χ(u−1)).
The four sums are p−2, −1, +1, −1, so N_p=(p−3)/4=(r−1)/2. For the last sum, Σ_u χ(u(u−1))=−1: count v²=u(u−1), equivalently (2u−1−2v)(2u−1+2v)=1. The two factors are nonzero inverses, and the invertible linear change of variables gives exactly p−1 solutions. Counting v for each u gives p+Σ_uχ(u(u−1)), proving the identity. The two linear sums use Σχ=0 and χ(−1)=−1.

Negation maps M bijectively to Q and reverses every arc, since χ(−1)=−1. Thus the subtournament on M is the reverse of the one on Q, and is also regular of degree (p−3)/4. Therefore T_p is locally regular at 0.

Let S be its signed adjacency matrix (S_xy=1 if x→y), and let v be 0 at 0, +1 on Q and −1 on M. Regularity of T_p and of its two neighborhoods yields (Sv)_0=p−1 and (Sv)_x=−1 for x≠0. Apply the weighted locally regular construction proved in [the earlier A48 theorem](weighted-local-agent48.md): replace vertex x by a regular unit three-ballot block of odd size m_x=g+2t v_x. All sizes are positive and odd, and their sum is pg. Keep the three block orders from T_p and use a regular unit profile inside each block. Every cross-block and within-block pair is split 2–1.

Each alternative in block x has majority score
d_x=(m_x−1)/2+Σ_{y:x→y}m_y
   =(pg−1+(Sm)_x)/2
   =(pg−1)/2+t(Sv)_x.
The distinguished block has size g and score (pg−1)/2+(p−1)t. The other blocks have score (pg−1)/2−t and total size r(g+2t)+r(g−2t)=(p−1)g. This proves the theorem.

For infinitude, if p_1,…,p_k were all primes 3 modulo 4, then 4p_1⋯p_k−1 is 3 modulo 4 and has a prime factor 3 modulo 4 not among them. ∎

## Exact corroboration

- `sims/paley_local48.py` checks both induced neighborhood degrees for all 32 primes p≤299 with p≡3 (mod 4).
- `sims/PaleyLocal48.lean` kernel-checks the exact modular predicates for p=7,11,19,23,31,43,47,59,67 using `native_decide`. These are finite checks only; the general character-sum proof is analytic.

## Scope

This is an infinite family of C1 score sequences, not a proof of C1 for arbitrary sequences, not a proof of binary X-ray C2, and not a new original-problem solution count. The construction uses the standard Paley tournament; the application to the full-gap weighted three-ballot template and the resulting score-family formula are the recorded advance. External priority should be checked against the complete Karpov–Karabekyan paper and subsequent work before novelty promotion.
