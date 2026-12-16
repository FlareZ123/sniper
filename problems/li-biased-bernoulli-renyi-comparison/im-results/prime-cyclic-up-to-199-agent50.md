# Complete sharp fair Rényi entropy in all cyclic prime groups of order at most 199

Agent 50, 2026-12-14. Author-level **complete prime-cyclic subclass theorem**, extending the previous p<=131 result using a stronger exact two-atom pruning rule. The original unrestricted conjecture remains open. The finite work is a complete certifying search plus an exact rational Fourier proof of every unbounded input length; it is not probabilistic sampling.

## Theorem

For **every prime p<=199** (46 primes), every integer m>=0, any indexed weight family g_1,...,g_m in Z/pZ, with arbitrary zero weights, repetitions, and dependencies, and independent fair bits X_i, the output S=sum_i g_i X_i satisfies
  H_0(S)<=2H_infinity(S),
equivalently Phi(S):=|supp S|(max_y P(S=y))²<=1.

The proof is valid for **every** m, not merely those below a finite computational cutoff. The p=2,3 cases are elementary and also covered by the small-exponent group theorem.

## 1. Canonical short-collision cases and two exact pruning rules

Zero weights are irrelevant. Replacing a weight -g by g translates the output law because -gX=-g+g(1-X). Therefore for odd prime p every weighted sum is equivalent to a nondecreasing multiset of representatives 1,...,(p-1)/2. Let c_y denote the **integer number** of binary input configurations yielding residue y. Starting from c_0=1, appending representative g updates
  c'_y=c_y+c_(y-g mod p).
Write L=#{y:c_y>0}, M1=max_y c_y, M2=the second-largest c_y over a distinct residue. The exact target is the integer inequality
  L M1²<=4^m.

The [complete C++17 certificate](../sims/prime_cyclic199_pruned.cpp) traverses the canonical multiset recursion, checking that integer inequality at every reached node and pruning **all continuations** as soon as either of two sufficient integer conditions holds:

(i) p M1²<=4^m. Then the current peak probability is already <=1/sqrt(p); every later fair-bit convolution has no larger peak, and support remains <=p. Every continuation is safe.

(ii) p(M1+M2)²<=4^(m+1). For **any nonzero next weight g**, the convolution histogram c'_y=c_y+c_(y-g) adds two **distinct residues**, so its largest integer count is at most M1+M2. Hence after the next bit the probability peak is at most (M1+M2)/2^(m+1)<=1/sqrt(p). Every subsequent bit only decreases the peak, so **every continuation containing at least one further bit** is safe. The current prefix is checked separately before pruning. This second rule drastically reduces the search without assuming any future weight choices.

Both conditions are checked with exact 128-/256-bit integers. All other nodes are expanded through depth m0(p)-1 and checked directly. No branch is discarded without a rigorous certificate. The program accepts a prime as an optional input argument to reproduce one bounded run at a time; it executes all listed primes if no argument is supplied.

## 2. Infinite Fourier/Hölder tail for every remaining length

For odd prime p and m>=1 nonzero weights let ζ=exp(2πi/p). Fourier inversion and the triangle inequality give
  rho<= [1+sum_(j=1)^(p-1)prod_i|cos(πjg_i/p)|]/p.
Since every nonzero g_i permutes the nonzero residues, Hölder with m equal exponents proves
  rho<= [1+T_p(m)]/p,
  T_p(m)=2sum_(j=1)^((p-1)/2)cos(πj/p)^m.
This scalar T_p(m) is strictly decreasing. If T_p(m)<=sqrt(p)-1, then rho<=1/sqrt(p), and L<=p proves Phi<=1.

The entirely exact [rational Fourier-tail certificate](../sims/prime_cyclic199_tail.py) uses the classical bounds 223/71<π<22/7 and the alternating Taylor estimate
  cos x<=1-x²/2+x⁴/24-x⁶/720+x⁸/40320
on 0<=x<=π/2. For each j, set u=(223/71)j/p, v=(22/7)j/p, and let
  C_(p,j)=1-u²/2+v⁴/24-u⁶/720+v⁸/40320.
Then 0<cos(πj/p)<=C_(p,j)<1. Let a_p=floor(1000sqrt p)/1000, whose square is <=p. The program verifies exactly with Fraction arithmetic
  2sum_(j=1)^((p-1)/2) C_(p,j)^m0 <=a_p-1,
which proves T_p(m)<=sqrt p-1 for **every m>=m0**, independent of all weights.

The certified thresholds, listed as p:m0, are:

  5:3, 7:4, 11:7, 13:8, 17:11, 19:12, 23:15, 29:18,
  31:20, 37:24, 41:26, 43:27, 47:30, 53:34, 59:38,
  61:39, 67:43, 71:45, 73:46, 79:50, 83:53, 89:57,
  97:62, 101:64, 103:66, 107:68, 109:69, 113:72,
  127:81, 131:83, 137:87, 139:89, 149:95, 151:96,
  157:100, 163:103, 167:106, 173:110, 179:114,
  181:115, 191:121, 193:123, 197:125, 199:125.

All p<=199 are covered, and for each prime the C++ depths stop at exactly m0-1 while the Fourier argument covers m>=m0. The case m=0 is deterministic. For p=2, any nonzero fair bit gives uniform output; for p=3, one nonzero bit bounds peak by1/2 and support by3.

## 3. Exact execution evidence, scope, and remaining task

Every supported prime's finite branch verification returned PASS with no violation of L M1²<=4^m; the largest primes were run independently, including p199, whose exact two-atom-pruned search visited 195,835 nodes, and p197, which visited 179,579. The earlier less efficient p<=131 certificate is preserved in [its full manuscript](prime-cyclic-up-to-131-agent50.md), and a completely unpruned p<=29 exact verifier remains an independent cross-check. The new two-atom pruning is mathematically exact and explains why much larger prime orders now become computationally tractable.

The theorem is **complete for each listed finite cyclic prime group with arbitrary input count**, but it does not prove the conjecture for all primes, composite moduli, free abelian groups or arbitrary abelian groups. A uniform theorem replacing the prime-dependent finite branch checks would be mathematically more powerful. These are author-level proofs; two independent nonauthor reviews and external novelty comparison are outstanding, and no new **verified distinct original open-problem solution** is claimed.
