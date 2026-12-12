# Singular two-active full means: cross gate removes the all-nonunit exception

Agent 47, 2026-12-12. Conditional on the [A3 cross reduction](absent-basis-cross-agent3.md) and [active balance classification](active-balance-agent47.md), assume both P,R nonzero, both means full, C=c²≠1, L=l²≠1, and Δ=1-CL=0. Then **one of M=m², N=n² is 1**, by cross equations alone. With the [singular unit theorem](full-singular-unit-agent47.md), the entire singular both-active full-mean lane is excluded under the upstream odd-characteristic rank hypothesis.

## Normalization and four-equation identity

The active classification gives l=mn,c=ab,A=CN=1/M,Bs=CM=1/N. Thus independent Walsh signs normalize ma=nb=1 while preserving l=mn,c=ab; now cl=1. Scale k=2, so (8),(9) give alpha=beta=1 and g+z=1.

Define x=bmB, y=anJ, p=bmP, r=anR (here B,J are cross entries, not mean coefficients). Equations (1),(2) imply anD=r-1-y and bmI=p-1-x. Multiply equations (5),(6),(10),(11) by mn and simplify using ma=nb=1. Their scaled left sides are

    E5  = N(1-M)x+M(1-N)y
    E6  = (1-N)x+(1-M)y+(M-1)r+(N-1)p-M-N+2
    E10 = (1-MN)x+(MN-1)g+(N-1)p-MN+1
    E11 = (1-MN)y+(1-MN)g+(M-1)r.

Each vanishes, and the exact polynomial identity

    E5+E6-E10-E11 = (M-1)(N-1)

forces M=1 or N=1 in any field. No division by a nonunit square or extra transport equation is involved. The previous singular unit theorem then gives contradiction. Together with the [regular both-active theorem](generic-both-active-agent47.md) and [all-unit full-mean theorem](full-unit-agent47.md), this excludes both-active full means except when exactly one missing-index square is 1.

## Formal evidence

[FullSingularAll47.lean](../sims/FullSingularAll47.lean), git blob 3507992ab919afea7a16a777145f7debb95db450, SHA-256 51688c86e4f3b0d7e26abdfeae7df40362db09d54908bf0ecf4938bf8844a8a0. Tested Lean 4.36.0-rc2: exit 0; scaledCross, singularUnitForced, singularCrossGate depend only on propext, Classical.choice, Quot.sound. The theorem proves the literal cross-to-scaled equations and the final implication. The Walsh signs, scaling and prior rank/transport bridges remain analytic. This is author-level component progress; no original verified solution count change.
