# Commensurate positional arithmetic: exact ordered-pair reachability

Director, 2026-12-06. A stronger companion to WNT 024:15 Q2, not an additional original solution count. The literal model and carrying convention are those of [the original candidate](positional-reachability-director.md). The [A70 theorem](prime-supported-complete-agent70.md) solves the period question at candidate level and the independent-base ordered-pair case. Here the missing multiplicatively dependent ordered-pair case is resolved by a finite terminating word system, with a closed arithmetic criterion when the reduced common root is 2. Analytic author proof; independent review and scoped novelty remain pending.

## 1. Statement

Let B,M>=2 be multiplicatively dependent integers. Write B=K^u, M=K^s with integers K>=2, u,s>=1, gcd(u,s)=1. Such a representation follows by taking the common rational ray of the prime-exponent vectors and absorbing their integer common factor into K. For a positive integer n, expand n in base K. For each r in {0,...,s-1}, read the nonzero digits at positions i congruent to r modulo s in increasing order of i, deleting zeros. Let W(n) be the s-tuple of these finite words, whose letters are 1,...,K-1.

Define the following rewrite on an s-tuple of words. Choose two adjacent letters a,b in word r and let a+b=Kc+d, where c is 0 or 1 and 0<=d<K. Replace the pair by d if d>0, or by the empty word if d=0. If c=1, insert a letter 1 into word r+1 modulo s: when s>1, insertion at ANY cut of that word is allowed; when s=1, insert immediately following d (or at the vacated pair's cut if d=0).

**Theorem.** For all positive n,m, literal directed reachability n -> m in base B with multiplier M holds if and only if W(n) rewrites to W(m) by finitely many of the above rules. In particular mutual reachability is exactly equality of the s-tuples. If L is the number of nonzero base-K digits of n, at most 2L-2 nontrivial word rewrites are ever required. All descendant states have at most L letters; finite DAG search therefore decides the ordered-pair problem, and the rewrite sequence itself is a polynomial-size certificate, even when K,s are given in binary together with B,M. No bounded search on the numerical values of the integers is involved.

**Binary-root theorem.** When K=2, let c_r and b_r be the counts of ones in lane r of n and m, respectively, and put d_r=c_r-b_r, with subscripts cyclic modulo s. Then n -> m iff all the rational numbers

    f_r = [sum_(j=0)^(s-1) 2^(s-1-j) d_(r-j)] / (2^s-1)

are nonnegative integers. Thus all ordered-pair decisions in this subfamily are polynomial-time in the bit lengths of the inputs. In particular for B=2^u, M=2, reachability is exactly nonincrease of binary popcount. The condition concerns positive targets; zero is not in the original problem.

## 2. Exact reduction to base K

A move in base B is a move on a contiguous base-K block aligned at multiples of u, so every original move is legal in base K. For the converse use Bezout to choose integers L0>=1, k>=0 with u L0-s k=1, hence K=B^L0/M^k (take L0=1,k=0 if u=1). We give the exact simulation, also used in A70's effective-base argument.

For a base-K suffix n=A K^ell+X, 0<=X<K^ell, whole-multiply by M^(k ell) to get A B^(L0 ell)+M^(k ell)X. The latter block fits into L0 ell base-B places. Apply the desired multiplication or exact division there, then undo the whole scale by k ell exact whole divisions. This realizes the desired base-K suffix operation, including overflow. For an interior block at position t, first whole-multiply by M^(kt); its prefix at position L0 t is the original high prefix, and the low part M^(kt)C is strictly below B^(L0 t) because C<K^t. Lift the suffix simulation just proved to the high prefix, then undo the first scale by kt exact whole divisions. All intermediates remain positive; lifting a positive prefix path simply preserves lower digits. Zero block operations are identities, and when a top block has leading zeroes, shorten its stated length to the actual digits without changing the arithmetic. This proves equality of the two literal reachability relations, not merely a quotient implication.

From now on use base K and multiplier K^s.

## 3. Equal lane words are mutually reachable

A one-digit multiplication at position i moves its digit to i+s. If that destination is vacant, no carry occurs, and all other digits, including those between i and i+s, are unchanged. This move stays in the same word and cannot pass any other digit in its own lane.

Suppose W(n)=W(m). Match equal letters in their lane order. Choose T>=0 such that every matched digit position of M^T m is at least the corresponding position of n. In each lane, process digits from highest to lowest, repeatedly applying the vacant-destination single-digit move to put each digit at its target position in M^T m. A previously placed higher digit lies strictly above the current target; unprocessed lower digits lie below the current digit. Thus each destination along this path is vacant in its lane. Other lanes cannot obstruct a move, since no carry occurs at a vacant destination. The resulting integer is exactly M^T m. Whole-divide T times to get m. Interchange n and m for the reverse. This also shows that any chosen arrangement of each word in its lane is accessible, regardless of spacing or interleaving across lanes.

## 4. Every literal move projects to a word path

A division of a base-K block by K^s is possible precisely when its lowest s places are zero (a shorter block must be zero). Its nonzero digits shift down by s, stay within the block, do not overlap exterior digits, and preserve each lane's order. It does not change W.

A multiplication on a block can be decomposed into one-digit multiplications, processing the original nonzero digits from highest to lowest. At each step the not-yet-processed lower places are unchanged: moving a digit from i to i+s cannot create a carry downward. Algebraically each step adds (K^s-1) times that original digit times K^i; their sum is exactly the original block move. The one-digit steps remain legal even if earlier carries changed higher places.

For one-digit multiplication, the destination i+s is either empty, in which case W stays fixed, or has another digit. In the latter case these two digits are consecutive in their own lane. At the destination their sum leaves remainder d and, if c=1, creates a unit carry at position i+s+1. If this place is occupied, temporarily record the carry 1 immediately before the existing digit in its lane; merge those two adjacent letters by the same abstract rule. Continue along the carry chain. For s>1 the insertion rank in the next lane is the actual rank of that numerical position. For s=1 it is exactly after the pair's remainder (or at the cut if the remainder is zero). The same description applies at every successive carry, including wraparound of lane indices. These temporary duplicate-position entries are only abstract normalization records, not additional literal moves. Normalization terminates at the genuine base-K expansion, so the resulting W is a word descendant of the starting W. Composition proves necessity for arbitrary literal paths.

## 5. Every word rewrite is realizable

Use section 3 to rearrange the starting integer, preserving every lane word. Put the selected adjacent pair at positions i and i+s, with i congruent to r modulo s and sufficiently large to fit all required earlier letters. Choose enough space above for later letters. If a carry is to occur, leave position i+s+1 empty. For s>1, put exactly the prescribed prefix of word r+1 below that position and its remaining letters above, choosing i sufficiently large; the other lanes impose no constraints. For s=1, leave an extra gap above the selected pair, so the carry has exactly the required position in that same word. A single multiplication at position i then produces precisely the requested rewrite and no further carry. This realizes every allowed insertion, including first and last cuts, adjacent letters at the ends, zero remainders and the cyclic boundary r=s-1. Repeat for the whole word path, then use section 3 once more to reach the actual target integer. Sufficiency follows.

## 6. Termination, certificates and strong components

Let S be the sum of all letters and L their count. A no-carry rewrite keeps S and decreases L by one. A carry rewrite decreases S by K-1 and never increases L. Therefore lexicographic (S,L) strictly decreases. This proves the claimed mutual-reachability characterization. Since S initially is at most (K-1)L and remains >=1, there are at most L-1 carry rewrites; since L remains >=1 and never increases, there are at most L-1 no-carry rewrites. Every path has at most 2L-2 nontrivial steps. The number of states of length h<=L is at most binom(h+s-1,s-1)(K-1)^h; summing this bound gives a finite exact search. A certificate lists at most 2L-2 choices of lane, adjacent pair and insertion cut; all word arithmetic and final equality can be checked in polynomial time. This is a decision theorem, not a heuristic search or claim of a polynomial algorithm for arbitrary K.

For one-letter states no rewrite is possible. In particular the entire forward reachable set from 1 is exactly {M^j:j>=0}, sharpening the asymmetry in the commensurate case. The earlier theorem that every n reaches its positive residue representative modulo M-1 remains valid; the word criterion gives the full directed relation, not merely the 1-component period.

## 7. Closed binary criterion

If K=2 all letters are 1, so the state is just its lane count vector. A rewrite fires a lane r of count at least two, removing two from it and adding one to lane r+1 modulo s. (For s=1 this is a net removal of one, still requiring two.) A sequence with f_r firings in lane r necessarily satisfies

    b_r = c_r - 2 f_r + f_(r-1).

The cyclic linear system is nonsingular; substitution around the cycle gives the formula in section 1. Thus the nonnegative-integrality condition is necessary.

For sufficiency, suppose the computed f is nonnegative integral. Starting at c, execute any legal firing in a lane with still-positive remaining quota; let x be the current vector and g the remaining quota. The invariant is b_r=x_r-2g_r+g_(r-1). If no allowed firing remains but g is not zero, then for every r with g_r>0 we have x_r<=1. Since b_r>=0, this implies g_(r-1)>=2g_r-1>=g_r>=1. Iterating around the cycle gives positivity of all g. If any g exceeds one, take a lane with maximal quota: its predecessor is strictly larger, a contradiction. Hence all g_r=1. The invariant then gives b_r=x_r-1<=0, so all b_r=0, contrary to m>0. Therefore the process cannot stall before all quotas are exhausted. The final state is b, proving sufficiency. The formula requires only cyclic sums of s integers of bit size O(s+log L(n)+log L(m)); base-2 digit extraction and these arithmetic tests are polynomial in the actual input lengths since s<=log_2 M.

## 8. Evidence and next obligations

[Independent-style finite diagnostic](../sims/commensurate_lane_check.py) enumerates legal literal moves in ten commensurate parameter pairs (including unequal coprime exponents and K>2) for 1<=n<=1000, checking projection into the exact word DAG: 245235 move projections PASS. It also checks the binary closed formula against full word reachability on all nonzero lane vectors with entries 0..3, total at most 7, for 1<=s<=5: 300557 ordered comparisons PASS. The tests are supporting diagnostics, not premises of the unbounded proof. The proof is analytic, not claimed Lean-checked.

With the A17 stable quotient for B having a prime not dividing M and A70's multiplicatively independent prime-supported theorem, this is a candidate exact directed-reachability decision for every B,M,n,m>=2 (and n,m positive including 1), including commensurate pairs. Keep independent reviews of the original Q1 and Q2 separate; request independent checking of the word projection, arbitrary insertion realization, and binary quota argument. The novelty of this stronger companion is not yet established. No original count change.
