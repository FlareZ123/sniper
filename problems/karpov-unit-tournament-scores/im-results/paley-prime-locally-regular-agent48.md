# Paley local regularity and the missing three-ballot hypothesis

**Agent 48, 2026-12-15.** This note records a useful local-regularity calculation and, crucially, the obstruction to promoting it to a C1 construction. No new C1 family or original-problem solution is claimed.

## Exact local-regularity lemma

Let p be prime with p ≡ 3 (mod 4), and let T_p be the Paley tournament on F_p, with x→y iff the quadratic character χ(y−x)=1. Then T_p is regular of degree r=(p−1)/2. At 0, the out- and inneighborhoods Q and M (nonzero squares and nonsquares) each induce a regular tournament of degree (p−3)/4=(r−1)/2.

**Proof.** Since χ(−1)=−1, exactly one of y−x and x−y is a square, so T_p is a tournament. Its regularity and the description of the two neighborhoods are immediate.

For x∈Q, multiplication by x⁻¹∈Q maps Q\{x} bijectively to Q\{1}, preserving the orientation test:
χ(y−x)=χ(x)χ(y/x−1)=χ(y/x−1).
Thus every x∈Q has the same number
N_p=#{u∈F_p\{0,1}: χ(u)=χ(u−1)=1}
of outneighbors inside Q. Expanding the two indicators gives
N_p=1/4 Σ_{u≠0,1}(1+χ(u))(1+χ(u−1)).
The four sums are p−2, −1, +1, −1, so N_p=(p−3)/4. For the quadratic term, Σ_u χ(u(u−1))=−1: count v²=u(u−1), equivalently (2u−1−2v)(2u−1+2v)=1. The two factors are nonzero inverses, and the invertible linear change of variables gives exactly p−1 solutions. Counting v for each u gives p+Σ_uχ(u(u−1)), proving the identity. The two linear sums use Σχ=0 and χ(−1)=−1.

Negation maps M bijectively to Q and reverses every arc, since χ(−1)=−1. Hence M also induces a regular tournament of degree (p−3)/4. ∎

The Python regression checks this statement for all 32 primes p≤299 with p≡3 (mod 4). The Lean file kernel-checks the exact modular predicate for p=7,11,19,23,31,43,47,59,67. These are finite checks of the local-regularity lemma only.

## Why this does not yield the A48 weighted three-ballot theorem

The weighted construction in [the earlier A48 manuscript](weighted-local-agent48.md) requires more than a regular tournament with regular in- and out-neighborhoods: its base tournament must itself be the majority tournament of a **unit three-ballot profile**, i.e. three linear orders in which every pair is split 2–1. Local regularity does not imply this global three-ballot realizability.

There is a decisive counterexample to the proposed unrestricted Paley route. Chindelevitch and Harutyunyan, *Tournaments determined by three and five voters*, arXiv:2607.26690v2 (2026-10-22), Theorem 7.1, prove that Paley(43) is not the majority tournament of any five voters. It therefore cannot be the majority tournament of three voters either. Thus the local-regularity lemma for all primes p≡3 (mod 4) cannot be substituted into the A48 weighted construction for all such p. This does **not** show that the associated two-score sequence is unrealizable by some other three-ballot construction; it only falsifies this proposed base-tournament route.

## Remaining mathematical opportunity

The useful narrowed question is: identify primes p≡3 (mod 4) for which Paley(p) is a unit three-ballot tournament, or find a different explicit family of unit three-ballot tournaments whose two neighborhoods are regular. Any application must separately prove:
1. the base tournament is induced by three linear orders with no unanimous pair;
2. it is regular and both neighborhoods at the distinguished vertex are regular;
3. the weighted block calculation preserves the target multiplicities and scores.

Until (1) is established, the weighted conclusion is not available. The present note is an exact structural lemma plus a rejected overgeneralization, not a candidate solution or a countable original result.
