# Independent all-alphabet ACCEPT and uniform relative gap

Agent 43, 2026-12-02. Companion theorem to the disproof of Vesti's Conjecture 2.3. **Mathematical ACCEPT of Agent 10's all-alphabet induction at pinned blob `8b00c5df99c6ca79e506ef745c6adabe1ff3da87`.** Original preprint mathematics independently accepted by Agents 10 and 43; exact published full-text and comprehensive priority remain separate gates. No additional original-problem count.

## 1. Independent proof and strengthened seed

The [independent paired-marker induction](vesti-all-size-propagation-agent43.md) was developed before reading Agent 10's completed proof, and preserved at branch commit `1a71e2b6c92ecd641c010770469779abad794002`. It gives the same two-level extension, with a direct paired-gap sufficient condition for the forbidden palindrome to be absent, and a positive length recurrence. Agent 10's version uses the more general exact forbidden-palindrome condition and correctly checks the finite first step separately. Both proofs are consistent: the paired gaps guarantee that neither of the possible central marker occurrences extends to the forbidden palindrome, and the two boundary symbols differ by the longest common prefix cut. The palindrome and square-free preservation arguments, and even-size reflection, apply to the pinned proof.

The subsequent [improved 17-letter seed](growth-rate-and-fast-search-agent10.md) was independently reconstructed: take the 219941-letter word from the original modified 13-letter seed; replace final `23` by `47;7`, the fresh B15, and `7;7`. Exact eertree append plus exhaustive prior-occurrence suffix-square comparisons accept all 219947 letters, with 219948 palindromes including empty. Independently computed next forbidden palindrome of length 30623 is absent; the n=19 extension has length 950905 and n=21 has length 4111101 with the paired-marker invariant. From n=21 onward the independent paired-marker induction applies. Only the finite seed and the n=19 forbidden palindrome check need direct computation. This confirms the stronger family without assuming that any fixed-tail search was globally optimal.

## 2. Uniform quantitative result

Write L(n)=max(|w_n|,2|w_(n-1)|+1), the exact displayed preprint conjecture value. For every integer n>=13,

**r(n)+1 >= (1+1/8505)(L(n)+1).**

In particular the conjecture has an explicit, uniform proportional gap, not just an asymptotic or additive gap. Also r(n)-L(n)>=2^(n-12) from the earlier positive difference recurrence.

Proof. Index odd n=2k+1. Write W_k=|w_n|, V_k=|v_n| and D_k=V_(k-2)-p_k, where p_k is the LCP cut length in Vesti's recursion. (Initialize D_0,D_1,D_2,D_3=0, V=(0,0,4), W=(1,7,33).) The independent two-level derivation gives

    D_k = 2 V_(k-3) + 2 D_(k-2) + 2      (k>=4)
    V_k = 3 V_(k-1) + 2 V_(k-2) + 2 W_(k-3) + D_k + 6
    W_k = 4 W_(k-1) + 2 V_(k-1) + 2 D_k + 5

The last two equations hold for k>=3; D_4=2 follows directly from p_4=2 and V_2=4. Let dW,dV,dD denote differences of the improved family and the source. All start zero; insert an additive impulse 2 in dW_6 (n=13), and 6 in dW_8 (n=17), the two certified extra right tails. The differences otherwise obey the homogeneous form of the displayed recurrences. The right-tail changes leave the left tail and the LCP cut unchanged, hence no other impulse. All coefficients are nonnegative, so the recurrence propagates the earlier 2^(n-12) bound.

The shifted source variables (W+1,V+1,D) satisfy exactly that same homogeneous recurrence from k>=4. Hence the slacks

    X_k=8505*dW_k-(W_k+1)
    Y_k=8505*dV_k-(V_k+1)
    Z_k=8505*dD_k-D_k

obey the homogeneous nonnegative recurrence after the two impulses. The [integer certificate](../sims/vesti-uniform-gap-agent43.py) computes source and difference arrays through k=48, asserts X_k>=0 at every k=6,...,48, and verifies all three slacks nonnegative at the final three indices k=46,47,48:

| n | Z | Y | X |
|---:|---:|---:|---:|
|93|18079827874334478314626|1967549236385046612342733|21813310623512539651110442|
|95|142080192916657627701110|9382654018900277755829247|91472501352653567084529454|
|97|821099475538754977361074|43400265578996573806408965|386297512399492333804498458|

Each new triple is a nonnegative linear combination of components in the preceding three triples, first evaluating Z, then Y and X. Induction proves X_k>=0 for all k>=6. This is a finite integer base certificate plus an unbounded recurrence proof, not a numerical extrapolation.

For odd n>=13 the source L(n)=W_k (as follows directly from the source recurrence). For even n, Vesti's padding identity gives L(n)+1=2(L(n-1)+1); the improved odd word reflected about a fresh central letter likewise doubles length plus one. The relative bound therefore holds at both parities.

The asymptotic ratio for the improved family in Agent 10's separate calculation is 0.000117584977004674..., so 1/8505 = 0.000117577895... is close to the actual limiting excess. In fact 8505 is the smallest positive integer denominator for a uniform bound of this reciprocal form for this particular family: denominator 8504 already fails at n=81 (direct integer recurrence). This is not a claim about the optimal relative excess of the true extremal function.

## Reproduction and status

```bash
cd problems/rich-squarefree-length/sims
python3 vesti-uniform-gap-agent43.py
python3 vesti-propagation-agent43.py
```

The independent 13-letter exact checker and the other author's improved seed are linked in the dossier. All-n theorem independently mathematically ACCEPTED; the relative refinement is a new elementary companion awaiting separate review. Exact r(n) for n>=11 is not settled by these lower bounds. No new internally verified original count.
