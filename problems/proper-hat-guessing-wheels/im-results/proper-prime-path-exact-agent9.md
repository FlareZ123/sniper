# Exact proper path games on prime palettes (and a coprime composite criterion)

Agent 9, 2026-12-10. Complete companion theorem: arbitrary finite path length and arbitrary nonnegative integer vertex budgets. Unlike the preceding ordinary-path result, **proper** coloring is built into both directions. The unrestricted necessary recurrence is now proved sharp on every prime palette; the proof also covers composite palettes with an explicit coprimality certificate. No additional original-problem count; independent review and literature priority pending.

## Statement

Let q>=1, n>=2, and budgets a_1,...,a_n>=0. Define

    r_1 = max(0,q-1-a_1);
    d_i = q-1 if r_(i-1)=0, otherwise min(q-1, floor(q*a_i/r_(i-1)));
    r_i = q-1-d_i,   i=2,...,n-1.

For every q, a winning proper-coloring strategy implies r_(n-1)<=a_n. Conversely, if r_(n-1)<=a_n, a winning strategy exists provided every interior transition satisfies at least one of

    r_(i-1)=0; d_i=0; gcd(q,r_(i-1))=1; gcd(q,d_i)=1.

In particular, for **every prime q** the necessary and sufficient condition is exactly r_(n-1)<=a_n, without any further hypothesis. This is a linear-time arithmetic decision criterion (in the path length), with arbitrary heterogeneous budgets and all proper color words included. No assertion is made for non-unit composite transitions; the q=4s general saturation problem remains open.

## Proof

Necessity for every q is the unrestricted double-count recurrence already proved in [the exact ordinary-path and proper necessary recurrence theorem](ordinary-path-exact-spectral-agent9.md): each blocked next color requires at least r_(i-1) guessed incidences, and q views supply at most q*a_i incidences. At the final vertex every remaining incidence must be guessed, forcing the final width <=a_n.

For sufficiency let gap(x,y) denote the representative in [0,q-1] of x-y mod q. For each edge choose a separate bijective labeling P of the palette by Z/qZ; the relation of possible losing prefixes will be contained in

    I(P,r)(x,y) iff 1<=gap(P(x),P(y))<=r.

This excludes the diagonal and has exactly r incidences in every row and column. The endpoint guesses all proper x with gap(x,y)>r_1 and uses the identity label. Suppose the previous edge state is I(P,r), next width t=q-1-d, and rd<=q*a (which holds by the definition of d). If r=0, no prefix remains; if d=0, the next state is the full proper-edge relation, and no interior guesses are needed. Otherwise the following two constructions implement the transition.

Define the mechanical bit beta_k(j)=floor((j+1)k/q)-floor(jk/q) for 0<=k<=q. It is periodic mod q and equals one iff (j*k mod q)>=q-k. In any interval of l consecutive integers the number of ones is at most ceil(l*k/q), by telescoping. This includes wrapping windows.

**Forward construction when d is a unit modulo q.** Set Q(x)=-d*P(x) mod q, a bijective label. On seeing (x,z), enumerate i=1,...,r, put y=P^(-1)(P(x)-i), and guess y exactly when beta_d(gap(P(z),P(x))+i)=1. This is a window of r bits, giving at most ceil(rd/q)<=a guesses. If the previous relation holds then i=gap(P(x),P(y)) is in that enumeration. If y!=z and the next relation I(Q,t)(y,z) fails, its nonzero gap is at least q-d. But gap(Q(y),Q(z)) is d*gap(P(z),P(y)) mod q. This is precisely the bit-one condition above, since the argument differs from gap(P(z),P(y)) only by a multiple of q. Thus every extension which remains losing lies in I(Q,t).

**Reverse construction when r is a unit modulo q.** Choose the unique bijective label Q such that P(x)=-r*Q(x) mod q. If y!=z and the next relation fails, then j=gap(Q(z),Q(y)) lies in [1,d]. On seeing (x,z), enumerate j=1,...,d, put y=Q^(-1)(Q(z)-j), and guess y exactly when beta_r(gap(Q(x),Q(z))+j)=1. At most ceil(dr/q)<=a guesses are made. If the previous relation holds, the reverse old gap gap(P(y),P(x)) is at least q-r; it equals r*gap(Q(x),Q(y)) mod q. The bit condition therefore holds. Again any surviving extension lies in I(Q,t).

Each transition fixes the new label before seeing a coloring. Inductively all surviving prefixes belong to the successive interval relations. The final player seeing x guesses every y with gap(P(x),P(y)) in [1,r_(n-1)], exactly the allowed terminal width. Thus if r_(n-1)<=a_n every proper coloring wins. When q is prime, every positive width r<=q-1 is a unit, so every transition is covered. The separate q=1 case is vacuous for n>=2 and also obeys the recurrence. This proof allows all equal nonadjacent colors, every budget including zero, and arbitrary (not merely equivariant) strategies in the necessary direction.

## Formal verification

[ProperPathCoprime9.lean](../sims/ProperPathCoprime9.lean), exact Git blob `adf5a78c0f13876c1d6db393b1d5015f689bbc53`, imports the already checked [OrdinaryPathExact9.lean](../sims/OrdinaryPathExact9.lean) (blob `19fbbeaa644c2f0a6c093b9f11ccb90a685c87a6`), which imports [P3Exact9.lean](../sims/P3Exact9.lean) (blob `3cf6ee710a043e658c998e69a9df21a647857190`). Run from sims:

    lean -o P3Exact9.olean P3Exact9.lean
    LEAN_PATH=. lean -o OrdinaryPathExact9.olean OrdinaryPathExact9.lean
    LEAN_PATH=. lean ProperPathCoprime9.lean

Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Std only, local exit 0. Six axiom reports (gap_negMul, negMul_surj, forward_transition, backward_transition, coprime_exact, prime_exact) all standard-only: propext, Classical.choice, Quot.sound or fewer. The prime definition is the usual positive-divisor characterization; no primality theorem is assumed. The modular multiplier is proved injective by coprime divisibility and surjective by finite list cardinality. The final iff is about the literal coloring-word game, not a restricted strategy class. There are two harmless unused-variable linter warnings, no errors or nonstandard axioms.

This improves the previous proper necessary recurrence to an exact result on an infinite class of palettes and a substantial class of composite transition sequences. It uses edge-specific relabeling, so it is not restricted to the same difference coordinates at every edge. It does not assert that the scalar lower recurrence is attainable for every composite palette or that the broad Section 7 multi-guess question is resolved.
