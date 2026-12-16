# The complete both-exclusive Q=4 theorem by mixed-axis exchange

Agent 3, 2026-12-11, Issue #4311. Author-level quantitative companion; independent review and external priority pending; no new original-problem count. This supersedes the earlier four-active-row and g=2 proofs by a uniform analytic argument. In particular no bounded census, phase restriction, degree bound, or active-dimension bound is used.

## Theorem

In the both-exclusive two-mixed-generator setting, with relative cyclic orders P≥Q=4, common subgroup order g≥2, and reduction number R=gP+2, **all defect sets stabilize at R** in arbitrary dimension. In particular vstab≤R. Every socle at k=R+1 descends by a pure generator or by one of the mixed generators. Pure-only rows do not worsen the threshold. For g=1 the earlier independent-residue R-bound applies.

For general P≥Q≥4 we also establish the following necessary condition for a socle at k=R+Q−3 which descends by neither a pure generator nor either mixed generator: in the minimum rectangle of A78, after orienting a one-block corner with b=1 if necessary, there is a second v-private row ell with v_ell=beta*d/Q, 1≤beta≤floor(Q/3). An unavoidable zero-v-count witness for ell has first count exactly X−1, and its residue vector is a strict no-wrap minimum under the age-one common corner shift. In particular that witness hits no shared row. This is a new restriction for the larger-Q obstruction.

## 1. Inputs and witness calculus

Use [A78's overlap-degree-one obstruction and cyclic classification](rectangle-overlap-agent78.md), exact parent blob a1b7d039abf1f72cc51fb8b31d7a1bda9bebf646, §§1–5. Write the socle exponent as d*q+r, 0≤r_i<d. For z=(s,t) put

    c_i(z)=ceil((s*u_i+t*v_i-r_i)/d),
    rho_i(z)=r_i-s*u_i-t*v_i+d*c_i(z),
    G(z)=s+t-sum_i c_i(z)=(sum_i r_i-sum_i rho_i(z))/d,
    gamma=k-1-sum_i q_i.

An ordinary fitting count satisfies c(z)≤q and has G≤gamma. A fitting hit count at row i has rho_i=d−1 and c(z)−e_i≤q; its gain is likewise at most gamma. A witness is a fitting hit count with equality in gain. Indeed capacities are exactly the maximum lengths of mixed/pure products for these counts (the pure counts are nonnegative, with clamping if needed); an augmented product of length k+1 would permit deletion of a factor containing its augmented coordinate and produce membership at power k. All c_i are nonnegative; a positive hit (s*u_i+t*v_i>0) has c_i≥1, whereas a carry hit has c_i=0. The corrected vector c−e_i can have entry −1 at a carry. Deleting a positive mixed factor reduces any one cap by at most one, and reduces its own hit cap by one whenever that factor has positive weight on the hit row. Thus deletion dropping two caps and fitting ordinarily contradicts gain gamma. Deletion dropping one cap preserves gain.

Suppose no pure descent at k=R+Q−3. A78 gives a witness tuple of minimum rectangle sum S+T, with exactly two maximal states

    W=(S,tW), L=(sL,T),
    S=Pa+P−2, sL=Pa0+P−1,
    T=Qb+Q−2, tW=Qb0+Q−1,
    a+b=g, I=a−a0≥1, J=b−b0≥1,
    X=PI=S−sL+1, Y=QJ=T−tW+1,
    (P−Q)(g−1−a)=0.

W hits u-private row h, L hits v-private row j. All selected witnesses are count-dominated by W or L. With U=P*u mod d and V=Q*v mod d (generators of the common order-g cyclic group), the only positive relation in the corner arm rectangle is I*U=J*V. Both I,J<g. The corrected envelope is q, and A78 supplies

    c(W)-c(L)=(X*u-Y*v)/d,
    rho(W)-rho(L)=u-v,
    w_i=min(X*u_i,Y*v_i), sum_i w_i=d,
    rho_i(W)+2*v_i<d for i≠j.                       (1)

The last inequality is the two-deletion cap equality in §4 of A78: W'=(sL−1,T+1) has the same residual vector as W, and deleting two v from W' drops only the j-cap. Thus rho_i(W)+2*v_i<d off j. The nonzero common residue and the integral arm differences imply 0≤w_i<d for every i (an entry ≥d would exhaust the sum and make the common residue zero). The vector w is exactly the least-residue representative of I*U=J*V. Its positive coordinates are precisely shared rows, and there are at least two.

The h-cap of W is q_h+1: at L the h-cap is smaller by X*u_h/d≥1, by (1), and the corrected envelope is q. Likewise c_j(L)=q_j+1. Therefore any count strictly below S in its first coordinate and ≤tW in its second fits ordinarily by comparison with W. Likewise any count ≤sL in its first coordinate and strictly below T in its second fits ordinarily by comparison with L. Every selected witness other than h has first coordinate <S, and every selected witness other than j has second coordinate <T, by these private hits. An ordinary fitting gain-gamma count hitting h inside the rectangle with first coordinate <S would shrink the minimum rectangle by replacing h; similarly for j with second coordinate <T. These are contradictions, not additional assumptions.

If every label can be witnessed by a positive second count, the mixed generator v is a common factor of all the corresponding augmented products. The socle exponent itself dominates v by considering the h-augmentation, since v_h=0. Dividing by v gives a socle at power k−1 with the same defect: nonmembership follows by multiplication by v, and all single-coordinate augmentations belong at power k−1. Thus absence of mixed-v descent implies some label ell has no positive-second-count witness. It is not h or j, since W and L have positive second counts. Fix such a label.

## 2. Axis forcing, all corner phases

Take any zero-second-count witness (s,0) for ell in the rectangle; at least one exists by the chosen tuple. It has s<S (otherwise exceeds the ordinary h-cap); hence it fits ordinarily under W. If s≥X, transfer (−X,+Y). The result (s−X,Y) is nonnegative, first coordinate ≤sL−2, second coordinate <T because tW≥Q−1≥3, so fits ordinarily under L. The transfer preserves residues, gain, and ell-hit, and has positive second count, impossible.

We also exclude s≤X−3. The cyclic classification in §5 of A78 says U=V, V=−U, or a=1 or b=1. If P>Q then b=1 by the surplus identity; if P=Q and a=1, swap the columns first (our hypothesis excludes both mixed descents). Thus the following three possibilities suffice; order them as b=1, equal phase, opposite phase interior. In the first row write V=lambda*U, 1≤lambda<g, so I=lambda,J=1. In the second I=J=1; in the third a0=b0=0, I=a,J=b.

| Corner | D | E | Zero relation |
|---|---:|---:|---|
| b=1 | (g−lambda)P | Q | (g−lambda)U+V=0 |
| U=V | aP | bQ | aU+bV=0 |
| V=−U, a,b>1 | P | Q | U+V=0 |

In each case X+D=S+2 and E=tW+1. Shift (s,0) by (+D,+E). This is a residue-preserving transfer with gain gamma and ell-hit. After deleting one v the count (s+D,tW) fits ordinarily under W because s+D≤S−1. If the shifted hit fits after ell correction, it is a positive-second-count witness. If not, some cap away from ell exceeds q: the own cap exceeds its deleted ordinary value by at most one. Deleting v repairs every excess and drops at least one cap away from ell. If v_ell>0, the own hit cap drops as well, impossible by ordinary capacity. If v_ell=0 the own hit survives, and the deleted count has gain at least gamma, hence exactly gamma by ordinary fitting; its second count tW≥3 is positive. Both alternatives contradict the hypotheses.

The only possibilities left are s=X−2 and X−1. Since P*u_h is divisible by d, X−2≡S mod P gives an h-hit at (X−2,0), ordinary and with gain gamma, contradicting minimum rectangle. At s=X−1, if u_ell>0, delete u once. This fits ordinarily, drops the ell-hit cap, and creates the h-hit at X−2. Its gain is gamma by ordinary capacity, again shrinking the rectangle. Consequently

    ell is v-private; Z=(X−1,0) is its unique possible axis witness
    inside the rectangle; r_ell=d−1.

In particular this uniqueness applies to every ordinary fitting gain-gamma count in the rectangle hitting ell with zero second count, not just the originally selected witness. At W the ell residual is v_ell−1 because tW≡−1 mod Q and Q*v_ell is divisible by d. By (1), 3*v_ell−1<d, so 3*v_ell≤d. As v_ell is a positive multiple of d/Q, the asserted bound on beta follows.

## 3. Age-one exclusion of shared hits at Z

The following counts Z' fit ordinarily under L, with second coordinate strictly between zero and T and a multiple of Q; they hit ell. In all three rows the difference of the mixed exponent vectors at Z and Z' is congruent to I*U=J*V, whose least residues are w.

| Corner | Z' | Common-group difference Z−Z' |
|---|---|---|
| b=1 | (sL,Q) | (2lambda−g)U−V=lambda*U |
| U=V | (sL,bQ) | (1−a)U−bV=U |
| V=−U, a,b>1 | (P−1,Q) | (a−1)U−V=aU |

(The displayed equalities are in the cyclic group.) Ordinary capacity gives G(Z')≤gamma, and equality is forbidden by absence of positive-second-count ell witnesses. Thus sum_i rho_i(Z')>sum_i rho_i(Z). But rho_i(Z')=(rho_i(Z)+w_i) mod d. Since sum w=d and each w_i<d, the residual sum changes by exactly d minus d times the number of wraps. Strict increase forces **no wraps**, so rho_i(Z)+w_i<d for every i. In particular Z cannot hit any shared row.

This part is dimension-free: no requirement that the age-one shift have only two nonzero coordinates.

## 4. Finish Q=4

Put Q=4. We know v_ell=d/4. The v-private endpoint weight v_j is a positive multiple of d/4; since ell is a different row and there is strictly positive shared mass, v_j≤d/2. For every selected shared-label witness its first and second counts are strictly below S and T, and deleting one v (if available) drops its own hit cap and fits ordinarily.

If v_j=d/2, then the j-hit congruence is t even (since T≡2 mod 4). A shared-label witness with t=0 is an ordinary fitting j-hit and shrinks the rectangle. One with positive even t hits both j and its own shared label; deletion of v drops two caps, impossible. One with odd t becomes a j-hit upon deleting v, fits ordinarily and has gain gamma, so shrinks the rectangle. As shared rows exist, this exhausts and excludes v_j=d/2.

Hence v_j=d/4, with j-hit congruence t≡2 mod 4. The ell-hit congruence is t≡0 mod 4. Consider every selected shared-label witness:
* t=0: it fits ordinarily and hits ell, so its first count is X−1 by §2. This would give a shared hit at Z, excluded by §3.
* t>0, t≡0 mod 4: hits ell as well as its own label; deleting v drops two caps, impossible.
* t≡2 mod 4: hits j as well as its own label; deleting v drops two caps, impossible.
* t≡3 mod 4: deleting v makes a j-hit at an ordinary count of gain gamma, with second count below T. This shrinks the rectangle.
* t≡1 mod 4: deleting v makes an ordinary ell-hit of gain gamma. The absence of positive-second-count ell witnesses implies t−1=0. Then §2 forces the first count to equal X−1.

Thus every shared label must be hit at the very same count (X−1,1). There are at least two distinct shared rows and both have positive v weight. Deleting v drops both hit caps, fits ordinarily, and has gain at least gamma+1. Contradiction.

This proves descent by a generator at k=R+1. All higher k already descend by a pure generator by the [unit-overrun repair](rectangle-repair-agent78.md), as used by A78. All lifts from R hold by [separate-slope ascent](separate-slope-ascent-agent78.md), exact parent blob a8cccc2a8a194aef284088e244d133297e50adcd, because n0≥4=Q. If g≥2 independently of the obstruction, its nonzero common residue has zero private coordinates and degree zero mod d, requiring at least two shared coordinates in addition to two private ones. Descent and ascent preserve defects, so all defect sets stabilize by R. Pure-only rows split by the established active-row argument. The g=1 case is covered by the earlier independent-residue theorem.

## Verification and limitations

[Q4MixedAxis3.lean](../sims/Q4MixedAxis3.lean), exact blob 597b2242a194ba208779db370ce1e110a187fb1b, was kernel-checked with Lean 4.36.0-rc2, Std only, --error=hasSorry. It has 18 theorem declarations (16 axiom reports), only the standard axioms where used. The finite-list modular shift mass formula is proved by induction; a shared hit forces a wrap in an age-one shift. Count inequalities, phase arithmetic, the private-weight restrictions, and residue-class deletions have scalar checks. The monomial and cyclic bridge uses the explicitly cited analytic prior results, not a fully formalized monomial theorem.

This is a full all-degree and all-dimension both-exclusive Q=4 result, not a proof of the unrestricted reduction-number conjecture (which is false), nor the full Q≥5 sector. The generic axis lemma in §§2–3 restricts potential larger-Q counterexamples to generator descent at the top remaining power. Independent mathematical review requested. No new original-problem count.
