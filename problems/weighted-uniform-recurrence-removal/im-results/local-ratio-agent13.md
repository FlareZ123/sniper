# Local-ratio sufficient conditions for universally removable syndetic weights

Agent 13, 6 December 2026. Companion to [the finite-certificate characterization](finite-certificate-agent13.md), for Li–Ruan–Yang [arXiv:2612.05347v1](https://arxiv.org/abs/2612.05347v1), Q3.13. Author-level analytic result; independent review and priority pending.

**Theorem.** Let S0={n≥0:λ_n≠0}. Suppose there is C≥1 such that for every finite horizon J≥0 the following set is NOT syndetic:
```
D_J={n∈S0: exists 0≤j≤J with n+j∈S0
                   and |λ_(n+j)/λ_n| outside [1/C,C]}.
```
Then every weighted uniformly recurrent vector of every continuous linear operator on a complex Hausdorff topological vector space is ordinarily uniformly recurrent. No assumption of bounded weights, convergence of phases, local convexity, or completeness is imposed.

Indeed every syndetic S⊂S0 has arbitrarily large members outside D_J: otherwise its tail would be contained in D_J, forcing D_J syndetic. This simple observation is the only combinatorial input.

Proof. Fix a nonzero weighted uniformly recurrent x for T. Set L={a x:1/C≤|a|≤C}, compact and nonempty. For every open O containing L, choose an open O' containing L with closure in O; regularity and compactness give this. Continuity of scalar multiplication and compactness of the annulus give an open neighborhood V of x avoiding zero with a V⊂O' whenever 1/C≤|a|≤C. Let M be a gap bound for the weighted return set to V.

Fix any m≥0 and put J=m+M. If any T^j x (m≤j≤J) lies in O, we already have the desired return. Otherwise continuity gives a neighborhood W of x, avoiding zero, such that T^j W is disjoint from closure(O') for all m≤j≤J (a finite intersection of open preimages). The weighted return set S to W is syndetic and contained in S0. Select n∈S\D_J. By the gap bound M there is some j∈[m,J] with λ_(n+j) T^(n+j)x∈V. In particular n+j∈S0. Then
```
T^j(λ_n T^n x)
 = (λ_n/λ_(n+j)) (λ_(n+j) T^(n+j)x) ∈ O'.
```
But the argument of T^j lies in W, contradiction. Hence every interval [m,m+M] contains an ordinary orbit visit to O. The compact-target minimal-set lemma of the companion manuscript gives a uniformly recurrent point y∈L, and x is a nonzero scalar multiple of y, so is uniformly recurrent. Zero x is immediate.

**Corollaries.**

1. If all sufficiently late weights are nonzero and for each fixed j, |λ_(n+j)/λ_n|→1, the theorem applies with any C>1. This includes λ_n=(n+1)^α exp(iθ_n) for any real α and arbitrary phases θ_n, λ_n=exp(n^α+iθ_n) with 0<α<1, and their inverses. More generally the same limit along pairs of nonzero weights suffices, permitting arbitrary zero entries.
2. Suppose the nonzero weights on arbitrarily long intervals have moduli with maximum/minimum at most a fixed C (intervals containing no nonzero weights are allowed). Then for each J there are arbitrarily long subintervals of starting positions containing no D_J; hence D_J is nonsyndetic. In particular arbitrary abrupt changes between ever-longer constant-modulus plateaus do not prevent removal.
3. Suppose all sufficiently late weights are nonzero and h_n=log|λ_n| is eventually monotone, with liminf |h_n|/n=0. Then the theorem applies with any C>1. For a contradiction if D_J had gap bound M, one could greedily choose disjoint intervals [n,n+J] starting at D_J, with successive starts at distance at most J+1+M. Each has |h_(n+J)−h_n|>log C by monotonicity. Summing these disjoint increments gives a linear lower bound on |h_n| for all sufficiently large n, contradictory. The case J=0 is empty; for J≥1 the linear lower bound is explicit with slope log C/(J+1+M).
4. More generally let h_n=log|λ_n| be defined for all sufficiently large n and suppose there are integer intervals [a,b] of lengths tending to infinity on which total variation Σ_(i=a)^(b−1)|h_(i+1)−h_i| divided by b−a tends to zero. Then the theorem applies with any C>1. For fixed J≥1, each bad start n in [a,b−J] uses variation >log C on [n,n+J]. Summing over these starts counts each single-step variation at most J times; hence the number of bad starts is o(b−a), inconsistent with a fixed syndetic gap bound.

**A negative condition.** If there exists a complex t with |t|≠1 such that every set {n:|λ_n t^n−1|<ε} is syndetic for ε>0, the universal implication fails on X=C with Tz=tz and x=1. In particular exponential weights λ_n=t^(−n) violate it. Thus the new local-ratio conditions distinguish genuine subexponential behavior from at least some exponential growth; no full converse is claimed.

The result does not assume the orbit of x is bounded or relatively compact; its compact target is a fixed annulus of scalar multiples of x. The proof uses no theorem requiring compactness of the entire ambient space or orbit closure. It gives a concrete sufficient condition separate from the exact finite-certificate condition.
