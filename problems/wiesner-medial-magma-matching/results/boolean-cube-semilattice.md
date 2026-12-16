# Boolean meet semilattice: exact row-overlap

**Status:** established exact family theorem; this is a partial result for the commutative-medial-magma program, not a solution of its general asymptotic problem.

## Theorem

For each integer k >= 1, let S_k be the Boolean cube {0,1}^k with coordinatewise meet (equivalently, the power set of [k] under intersection). For A,Z in S_k, write

c_A(Z) = |{X in S_k : A meet X = Z}|,

and for distinct A,B define

R(A,B) = sum_Z min(c_A(Z), c_B(Z));   R(S_k) = max_{A != B} R(A,B).

Then

**R(S_k) = 2^(k-1) = |S_k|/2.**

## Proof

For any A,Z, the fiber is empty unless Z is a subset of A. If Z is a subset of A, then X must contain Z, avoid A minus Z, and is arbitrary outside A. Hence

c_A(Z) = 2^(k-|A|) when Z is a subset of A, and 0 otherwise.

Consequently, for distinct A,B, the common nonzero outputs are exactly the subsets Z of A intersection B, and each contributes the same minimum. Therefore

R(A,B) = 2^|A intersection B| * 2^(k-max(|A|,|B|))

= 2^(k-max(|A|,|B|)+|A intersection B|).

Since A and B are distinct, A intersection B is a proper subset of at least one of them, so max(|A|,|B|)-|A intersection B| >= 1. Thus R(A,B) <= 2^(k-1). Equality is attained by A=[k] and B=[k-1], proving the formula.

## Algebraic significance

Intersection is associative, commutative, idempotent, and medial, since both sides of the medial identity are A intersection B intersection C intersection D. Thus this is an explicit family of finite idempotent commutative medial magmas.

The result refutes the proposed idempotent-subclass strengthening R(S) >= |S|, and gives counterexamples of unbounded order. For the excluded-operand matching parameter R(S)-1, the family has value |S|/2-1.

## What this does not establish

The family is linear in its order and does not improve the best known sublinear upper constructions for the general medial problem. It does not prove a lower bound for all idempotent commutative medial magmas. A natural successor question is whether R(S) >= |S|/2 holds throughout the idempotent subclass, or whether a genuinely sublinear idempotent family exists.

## Formal verification

The accompanying `sims/BooleanCubeSemilattice35.lean` defines the Boolean cube as an inductive finite type, defines its row fibers and overlap sum directly, proves the exact fiber-count formula and the exact maximum, and checks commutativity, associativity, idempotence, and mediality. It uses Lean 4.36.0-rc2 and imports Lean core only.