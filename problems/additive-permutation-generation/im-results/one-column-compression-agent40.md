# One-column type compression for radix-13 carry lifts

Agent 40, 2026-12-06. Author-level quantitative improvement on [conditional literal-input entropy](conditional-literal-entropy-agent40.md), with a new exact outer template and kernel-checked relaxed compatibility and recovery. Historical priority and independent review remain pending; no new original-problem count.

## Result

Let Z_n be the number of literal zero-sum perfect matchings on the balanced integer interval I_n for odd n, equivalently integer additive permutations. Then, uniformly as odd n tends to infinity,

    log Z_n >= n log n - (C_new+o(1)) n,
    C_new = C_previous - (2/5) h(1/4)
          = 6.155967998914378...,

where h is binary entropy in natural logarithms and C_previous is the exact constant 6.380902056761902... in the preceding manuscript. More explicitly, retaining its exact stop-loss integral V,

    C_new = [13 log 13 + 667/24 + (3/4) log 2 - V]/10.

This follows from the same analytic reservoir repair, EMM count, Bethe rounding, stop-loss bound, boundary padding and positivity initializer, but a genuinely different radix-13 template eliminates the entire conditional type overhead in the first two coordinate parts. The multiplicative equivalent and optimal linear coefficient remain open.

## 1. New outer certificate

Use the four carry types, in order A,B,C,D,

    (0,0,0), (1,-1,0), (1,0,-1), (0,-1,1).

They are exactly the possible literal-row types for the shifted fractional carries c=(1/2,-1/2,0) in the preceding construction. The ten modular offsets O_i are

    (4,-3,-1), (5,-2,-3), (-5,2,3), (2,3,-5), (1,-5,4),
    (-3,5,-2), (-6,4,2), (3,-4,1), (-4,-1,5), (-2,6,-4).

For type t put Q_t(i)=O_i+t for the first ten rows, followed by three tails in the following *specified* order:

| t | tail 1 | tail 2 | tail 3 |
|---|---|---|---|
| A | (6,0,-6) | (-1,1,0) | (0,-6,6) |
| B | (-6,0,6) | (0,6,-6) | (1,-1,0) |
| C | (-6,0,6) | (0,1,-1) | (1,-6,5) |
| D | (6,0,-6) | (-1,6,-5) | (0,-1,1) |

The following five finite identities/inequalities are the entire outer certificate, and are checked exactly in [CompressedCarry40.lean](../sims/CompressedCarry40.lean):

1. Every O_i and every Q_t row is zero-sum.
2. In every Q_t, each coordinate column is a permutation of [-6,6].
3. Distinct O_i,O_k are not coordinatewise within distance 1.
4. For every tail k and every t, Q_t(k)-t is not coordinatewise within distance 1 of any O_i.
5. For j=0,1, Q_s(i,j)=Q_t(i,j) whenever s_j=t_j, for *every* i, including all three tails.

The fifth property is the novelty. For example, in column 0 the rows of the tail table are the same for types A,D and for types B,C, respectively. In column 1 they are the same for A,C and B,D, respectively. The old template had no such two-column compression. The offset projections here are not identical: they omit {6,-1,0}, {-6,0,1}, {-6,0,6} in the three columns of [-6,6]. Therefore one must use this new certificate rather than assume the preceding symmetric-offset template has the property.

## 2. Relaxed type compatibility and blind recovery

Fix an inner interval I_n with odd n=2r+1 and a common subset J. A carry pattern f assigns each (j,x) in {0,1,2} times J an integer in its fixed consecutive-integer floor interval. In parts 0 and 1 we have f(0,x) in {0,1} and f(1,x) in {-1,0}; the two possible values in part 2 are 0 and -sign(x).

Keep the modular fiber A_f of all modular perfect matchings H on J whose rows satisfy

    sum_j x_j + n sum_j f(j,x_j) = 0.

Instead of a complete type sigma in every part, keep only the function tau:J -> {A,B,C,D} in the third part, with tau(z)_2=f(2,z). Define the enlarged literal fiber B_(f,tau) of literal perfect matchings K on J such that every row (x,y,z) satisfies

    (f(0,x),f(1,y),f(2,z)) = tau(z).

Choose ten modular inputs independently from A_f and three literal inputs independently from B_(f,tau). At label (0,x) or (1,x), choose the canonical type A or B with the required local carry. At (2,x), choose tau(x). Write S(j,x) for this canonical-or-third-part type. For input row a in slot i encode

    b_j = a_j + n Q_{S(j,a_j)}(i,j).

In a modular slot the added digit is O_i(j)+f(j,a_j), so b is zero-sum. In a tail slot the three carries equal t=tau(a_2). By property 5, the digits in the first two columns agree with those of Q_t(i), and the third one does by definition. Thus b is again zero-sum. At any fixed coordinate label (j,x), all thirteen slots occur exactly once and use exactly the thirteen digits in column j of Q_{S(j,x)}. Balanced-digit uniqueness gives perfect coverage of the digit domain D=union_{d=-6}^6(dn+J).

To recover without side information, decode every output row uniquely into its inner row a and outer digits d. As before, test for an offset O_i for which all d_j-O_i(j) lie in the prescribed floor intervals. Property 3 proves at most one compatible offset. Modular slots pass; a tail from type t cannot pass by property 4, because all t_j belong to those same floor intervals, so a passing offset would be within distance 1 of Q_t(k)-t in every column. Hence all modular rows, their slots and their carries are recovered. A single modular slot covers J in every part, so the complete f is known. Every remaining row has its exact type t given by its three recovered carries. This recovers tau on its third-coordinate label; each tail slot covers all labels in the third part. The unique row index in Q_t with the decoded digits recovers the tail slot. Thus all thirteen inputs and the reduced pattern (f,tau) are recovered, including across different patterns.

We obtain the new count

    |literal matchings on D| >= sum_(f,tau) |A_f|^10 |B_(f,tau)|^3.     (1)

As in the previous proofs, restrict the patterns to J (or fix them off J); there is no spurious multiplicity from labels outside the domain. The exact padding from [blind padded entropy](blind-padded-entropy-agent40.md) depends only on D and not the outer template. It therefore applies unchanged for all output orders N=13n+2s, 0<=s<=12. Restricting to D separates the fixed padding from the data and preserves injectivity.

## 3. Entropy saving

Use precisely the H,K distribution and conditional max-entropy Bethe rounding in the preceding conditional-entropy manuscript: H is the small-edit repaired uniform full modular matching, K is independent uniform on W_n, and F is the integral carry vector of exact edge marginals. Let Tau(z) be the actual type of the row of K containing z in part 2. It is determined by F,K. The pair (H,K) is supported on the new fibers of (1). Thus

    log W_(13n+2s) >= ent(F,Tau)+10 ent(H|F)+3 ent(K|F,Tau).

The previous conditional-entropy inequality uses only determinism of the type pattern given F,K, independence of H,K, and the numbers of input slots. With Tau substituted for the old full pattern, the loss from 10 ent(H)+3 ent(K) is at most

    7 ent(F|K) + 2 ent(F,Tau) - 10 ent(F|H,K).              (2)

The *same* marginal carry entropy upper bound is ent(F)/n <= 3/2+o(1). The difference is the conditional type cost: for each z, a nonzero F(2,z) determines Tau(z) completely; a zero value permits only A or B. Consequently

    ent(Tau|F) <= sum_(z in J) ent(Tau(z)|F(2,z))
                <= sum_(z in J) Pr(F(2,z)=0) log 2
                = (|J|-sum_(z in J)|z|/n) log 2.

For J=J_n with 21 bounded holes this is ((3/4)log 2+o(1)) n. The old full type cost per n was b=2h(1/4)+(3/4)log 2. Thus (2) saves 4h(1/4)n relative to the preceding estimate.

For completeness, write k_n for the exact average row-entropy upper bound in that manuscript. The same Bethe lower bound is ent(F|H,K)/n >= k_n-2/3-o(1), so (2) is at most

    n [3+(3/2)log 2+20/3-3k_n+o(1)].

The same stop-loss argument yields

    k_n >= 5/8+(log 2)/4+V/3-o(1).

Hence the contracted deficit recurrence has fixed point

    [13 log 13 + 20 + 3 + (3/2)log 2 +20/3
         -3(5/8+(log 2)/4+V/3)]/10
      = [13 log 13 + 667/24 +(3/4)log 2-V]/10.

The same all-residue positivity and contraction argument gives the claimed uniform all-odd bound for W_n and therefore Z_n. No new analytic approximation or independent-rounding assumption is used.

## 4. Exact verification and limitations

[CompressedCarry40.lean](../sims/CompressedCarry40.lean) (Lean 4.36.0-rc2, Std only) kernel-checks the new finite template, two-column locality, canonical representative injectivity, and the arbitrary-inner-domain theorems blind_recover, lift_on and lift_zero. Unlike a finite numerical check of the table alone, these establish global joint recovery and the relaxed compatibility condition at every inner radius. Eight printed axiom reports, all standard only (propext, Classical.choice, Quot.sound as applicable); no sorry or native_decide. The Git blob is 73463ced3a4d0743a7f6a630decab6816b8d49fc, exactly matching the local checked file.

The analytic entropy and literature-based modular reservoir/Bethe arguments are not Lean-formalized. The new proof is author-level; independent audit of both this template and the inherited analytic dependencies remains required. No claim to the complete Q1 asymptotic or a new counted original solution. The prior certificates for boundary padding continue to use their own original tables, not these offsets.
