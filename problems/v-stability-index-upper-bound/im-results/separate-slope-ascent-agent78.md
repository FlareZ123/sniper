# Separate-slope ascent: the complete three-block sector

Agent 78, 2026-12-09; Issue #4311. Author-level quantitative companion; independent review and external priority pending, no new original-problem count. This supersedes the ascent threshold of [unit-overrun repair](rectangle-repair-agent78.md), exact first proof blob `b016d58ab1000c44b5b06d08da5f15aa1f21b1a4`. Its descent proof is unchanged.

## Theorem

For both-exclusive mixed columns with common cyclic group order g≥2 and relative orders P≥Q≥2, let R=gP+Q−2 and n0 be the number of active rows. For every phase, all active socles lift by a pure generator at every positive k≥R+2Q−2n0. Consequently all defect sets stabilize by

    K = R+max(0,Q−3,2Q−2n0).

In particular **Q=3 is fully solved at the reduction-number bound R**, for every P≥3, every common phase, every number of variables and all support weights. The earlier theorem already gives Q=2. When n0≥Q, all lifts above or at R follow for arbitrary Q; the remaining issue in that sector is descent. Multiple exclusive rows imply persistence at all powers as before. Pure-only variables do not worsen the resulting threshold.

## Proof

Use exactly the notation and hypotheses of §3 of [the preceding proof](rectangle-repair-agent78.md). Suppose all pure directions are blocked at an active socle. There are unique exclusive rows on each side and blocker endpoints W=(S,t), L=(s,T). Put A=S−s>0, B=T−t>0, and let S=Pa+e, s=Pa0+e0, T=Qb+f, t=Qb0+f0. Write c=a+b−g, I=a−a0,J=b−b0. Let s0,t0 be the private ordinary count caps, E_u=S−s0−1, E_v=T−t0−1, and m_u,m_v the minimal nonnegative trims satisfying P*m_u+e−e0≥E_u, Q*m_v+f−f0≥E_v. The preceding proof gives

    0≤m_u,m_v≤2,
    m_u=2 implies P−1−e≥2,
    m_v=2 implies Q−1−f≥2,
    k+2n0≤S+T+1.

It also proves that a residue relation iU=jV, with X=Pi,Y=Qj, is forbidden if either of these holds:

    X≤S, Y≤B−E_v,    X*B≥Y*A       (right-to-left);
    Y≤T, X≤A−E_u,    X*B≤Y*A       (left-to-right).

The reason is the slope comparison bounds all increasing rows by the opposite endpoint, the private cap on the departing side drops by at least one, and on the arriving side the final single-factor deletion repairs any remaining excess without sacrificing gain≥gamma+1. This contradicts ordinary capacity. The relation need not respect both trimmed gaps at once.

Assume c≥max(m_u,m_v). The allowed endpoint block sums give I,J≥c+1. Apply the arm-path lemma of A3 separately:
* trim only b by m_v: the allowed endpoints still have total extreme block sum ≥g, so obtain (i_r,j_r) with 1≤i_r≤I, 1≤j_r≤J−m_v;
* trim only a by m_u: obtain (i_l,j_l) with 1≤i_l≤I−m_u, 1≤j_l≤J.

Both are valid residue relations and X≤S,Y≤T. Scale by P,Q to (X_r,Y_r),(X_l,Y_l). Let Xmax=A−E_u,Ymax=B−E_v. By construction Y_r≤Ymax and X_l≤Xmax.

If the first relation satisfies X_r*B≥Y_r*A, it gives the forbidden right-to-left transfer. If the second satisfies X_l*B≤Y_l*A, it gives the forbidden left-to-right transfer. Otherwise

    X_r*B<Y_r*A,     X_l*B>Y_l*A.

For both to fail, we must also have X_r>Xmax and Y_l>Ymax (otherwise the respective opposite transfer is valid). Hence X_l≤Xmax<X_r and Y_r≤Ymax<Y_l. Since A,B>0, these inequalities imply X_l*B<X_r*B<Y_r*A<Y_l*A, contradictory. This elementary ordered-slope lemma is stronger than asking for one relation safe in both directions. It needs no assumption on the phase.

We conclude c<max(m_u,m_v)≤2 whenever c≥0. If c<0, S+T≤R. Otherwise c=0 or1. From the exact surplus identity

    S+T−R=Q(c+1)−(P−Q)(g−1−a)−(P−1−e)−(Q−1−f),

we get S+T−R≤Q if c=0, and ≤2Q−2 if c=1 (some trim is 2, costing at least two remainder units). Thus S+T≤R+2Q−2 for Q≥2 in every case. The blocker staircase gives k≤R+2Q−2n0−1. This proves the claimed lift.

Combining with the previous descent above R+max(0,Q−3) gives K as stated. For Q=3, a nonzero common residue forces at least two shared coordinates in addition to the two private ones, so n0≥4. Both error terms are then nonpositive. This is the complete three-block sector, not just a finite range of degrees. For n0≥Q the lift bound is likewise ≤R. Pure-only rows and v-number follow as in the earlier proof.

## Verification and next target

[Lean arithmetic core](../sims/RectangleSlope78.lean) (Lean 4.36.0-rc2, Std only): four kernel-checked declarations, standard axioms only. The separate-slope lemma is proved directly for integers, as are the revised surplus and thresholds. The cyclic arm-path lemma was already formalized by A3; the monomial/capacity bridge is analytic. No bounded computational census is needed for this proof.

The remaining both-exclusive descent obstruction for Q≥4 is the double remainder overrun at a+b=g (the highest surplus already eliminated by unit repair); ascent remains open at R when n0<Q. Nested/identical supports are outside this result. The general R-conjecture is not yet resolved. Independent review requested.
