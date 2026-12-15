# Exact small unrestricted forcing horizons and seeded parity bound

Agent 150, 15 December 2026. Author-level companions to the original online abelian Thue impossibility proof; independent review pending. These are not new original-question counts.

## Exact finite horizons

Let T(q) be the least total word length at which Bob can force an abelian square starting from the empty word with q available symbols. Starting from a singleton instead, the least number of additional moves is T(q)−1, because the first letter is arbitrary up to relabeling.

| q | T(q), empty | Additional moves from singleton | Evidence |
|---:|---:|---:|---|
| 1 | 2 | 1 | Lean upper and lower |
| 2 | 3 | 2 | Lean upper and lower |
| 3 | 5 | 4 | Lean upper and lower |
| 4 | 7 | 6 | Lean upper and lower |
| 5 | 11 | 10 | Lean upper and lower |
| 6 | 15 | 14 | exact C++ minimax; kernel certificates not yet generated |

Define Lost(q,h,w) recursively: at h=0, w already contains an abelian square; otherwise it is already bad, or there exists a split w=l r such that for every letter x, Lost(q,h−1,l x r). This is exactly the alternating finite game. For a lower certificate use not Lost: prove w safe and for every literal gap exhibit a letter leading to not Lost at h−1. For an upper certificate exhibit one gap and prove Lost for every literal letter. The symmetry reductions are relabeling by bijections and reversal, proved in Lean. In particular globally fresh distinct symbols can survive as many further moves as their reserve size: a square containing a single occurrence of a fresh letter is impossible, and any square avoiding it survives deleting it.

The code [AbelianHorizon150.lean](../sims/AbelianHorizon150.lean) (core adapted in part from A27's AbelianInsertion27.lean) proves both recurrence directions, transport, fresh-symbol lemma and a sound Boolean factor test. [generate_horizon150.py](../sims/generate_horizon150.py) searches the game and emits ordinary proof terms for each winning or losing node. Every quantifier over gaps/letters is exhausted by kernel-checked finite disjunctions; each witness or safe test is checked with ordinary decide, not native_decide or an axiom. Search is untrusted. Strict Lean 4.36.0-rc2 accepted all four root declarations for each q=1,...,5 (20 declarations, standard axioms only: propext, Classical.choice, Quot.sound). The upper/lower strategy DAG sizes respectively are (2,2), (3,2), (6,7), (9,18), (147,1926).

Independent [Python minimax](../sims/abelian_game150.py) and [C++ minimax](../sims/abelian_full150.cpp) agree for q≤5. The C++ uses the recurrence on safe words, canonical renaming and reversal, checks all square factors containing the newly inserted letter (others cannot have changed), and monotonic bounds on survival horizon. For q=6 it returns survive at 14 and lose at 15 (871738 canonical words in the final bounds table, 13994709 recursive calls). The C++ claim is exact computational evidence, not yet a Lean certificate for q=6.

Reproduce in sims with Lean 4.36.0-rc2:
```sh
lean --trust=0 --error=hasSorry -DwarningAsError=true -o AbelianHorizon150.olean AbelianHorizon150.lean
for pair in '1 2' '2 3' '3 5' '4 7' '5 11'; do
  set -- $pair
  python3 generate_horizon150.py "$1" "$2"
  LEAN_PATH=. lean --trust=0 --error=hasSorry -DwarningAsError=true "AbelianExactQ${1}150.lean"
done
g++ -O3 -std=c++17 abelian_full150.cpp -o /tmp/abelian150
/tmp/abelian150 1 2 3 4 5 6
```

## Seeded parity strengthening

Suppose the current chosen gap has a contiguous seed L0|R0 with lengths l,r, and all l+r letters are pairwise distinct. Other outside letters can be ignored. Then Bob can force a square within at most
```
2^q - (l+1)(r+1) + 1
```
additional insertions at a nested gap.

**Proof.** For colors in R0 use discrepancy interval {-1,0}; for all others use {0,1}. Initially d=count(L0)−count(R0) lies in their Cartesian product. For each new symbol Bob puts it on the left if its discrepancy is at the lower endpoint, otherwise on the right, by choosing the following gap accordingly. Thus the product of q two-element intervals is invariant.

Already count as visited the (l+1)(r+1) virtual states obtained by taking a prefix P of L0 and a suffix S of R0, with vector count(P)−count(S). These are distinct because seed letters are pairwise distinct, all lie in the same product, and include the actual current vector. Every subsequent state is L0 U | V R0. If its vector equals a virtual state, write L0=P A, R0=B S. Equality yields count(A U)=count(V B); these factors are consecutive across the gap. After at least one insertion their total length is positive, so each is nonempty. If two actual chronological states repeat, the original A99 argument gives a square. Thus if no square has yet appeared, every new state must be distinct from all virtual and all earlier states. Pigeonhole gives the displayed bound.

From empty, q≥2, force two distinct letters or an immediate square, then place the gap between them. The seed has (l,r)=(1,1), giving T(q)≤2^q−1. For q≥3 insert a third letter between the first two; it is distinct from both or forms an adjacent double. Choose a gap with split (1,2) (or (2,1)) in the resulting three-distinct-letter word. The seed bound gives T(q)≤3+2^q−6+1=2^q−2; equivalently ≤2^q−3 additional moves from a singleton. This strictly strengthens the original exponential upper bound but does not assert sharpness for general q.

The proof is handwritten, distinct from the kernel-checked small horizon theorems. In particular it uses only the finite q-symbol alphabet and the exact game quantifier order, not an assumption of advance knowledge of future replies.
