# Agent 91: harmonic charge and literal graph counting audit

This is an internal audit under the same Agent 91 identity. It is not a second persistent identity's review, and it does not mark the entire graph theorem as formally proved.

## Result and repaired obligation

The selected-high harmonic missing-edge charge is sound. The portable `harmonic140_agent91.py` at Git blob `8d76c00e176deafe96683532fb5c2480e8150748` implements the necessary all-M guard whenever that charge can improve the allowance. Its companion manuscript explains the same guarded branches. No further discrepancy was found in the selected-high graph-to-scalar derivation or those guarded branches.

The development prototype previously required the harmonic guard only when the older convex allowance was unavailable. That did not justify using an improving but potentially increasing harmonic allowance in the other branch. Taking its baseline minimum with a decreasing allowance does not establish that the minimum stays below its baseline value. The repaired program checks

    T(m+pq) <= (t-k)(T+m+pq)

before allowing the harmonic bound to improve either branch. The complete 140<=k<200 range still passes. The repair therefore closes a proof obligation without weakening the announced range.

## Endpoint accounting

Fix a maximum cut A,B of sizes a<=b. Write d_v for internal degree and delta_v for missing cross degree. Moving one vertex to the opposite part cannot increase the cut, so

    d_v + delta_v <= opposite part size <= b.

For high vertices, let R_actual=sum delta_v, Z=sum d_v, and C=sum delta_v*d_v. The scalar finite-family lemma gives

    C(R_actual+Z) <= b*R_actual*Z.

The zero-total case has C=0. The positive-total case permits division. With p high vertices in A and q in B, selected internal-degree incidence gives

    Z <= T := t + binom(p,2) + binom(q,2).

An internal edge is counted at most once in t, plus one additional time if both endpoints are selected; there are at most binom(p,2)+binom(q,2) such edges. This explains the two separate binomial terms, with no cross-edge term.

If ell missing pairs are low-low and w are high-high, the high missing incidence is

    R_actual = m - ell + w
             <= m - ell + min(p*q,m-ell) =: R(ell).

Both replacement steps are safe because b*r*z/(r+z) is increasing in each nonnegative variable where the denominator is positive. In the portable range, T>=t>=k>=140, so the final denominator T+R(ell) is strictly positive even when R(ell)=0.

The low endpoints of high-low missing pairs contribute at most

    q(2tA-ZA)+p(2tB-ZB)
      <= 2q*tA+2p*tB-2pqD = C0,

using ZA>=pD and ZB>=qD. Each low A vertex has at most q high B missing neighbors, and conversely. This counts only low endpoints; the high charge above already counts the high endpoints, including both endpoints of high-high pairs. Thus no edge is omitted or counted twice as a single endpoint contribution. Low-low pairs contribute at most 2(D-1)ell, giving

    S <= C0 + max_{integer 0<=ell<=m}
      [b*T*R(ell)/(T+R(ell)) + 2(D-1)ell].

The maximum deliberately includes impossible incidence patterns, which can only weaken an upper bound. The dependence of C0-g*tA on tA has coefficient 2(q-p)-g. Maximizing at lo or hi according to its sign is therefore valid. The harmonic part is independent of tA after the relaxation to T.

## Integer maximum and extension in M

R(ell) is nonincreasing and concave: its decrement changes from 1 to 2 when m-ell crosses pq. The map r -> bTr/(T+r) is increasing and concave. Hence the objective is a concave sequence. Its forward difference has the sign of

    2(D-1)(T+R(ell))(T+R(ell+1))
      - b*T*T*(R(ell)-R(ell+1)).

This is exactly the integer comparison in the binary search. The first nonpositive difference gives a maximum; equality is handled by retaining the left endpoint. The flooring operation is valid because the charge being bounded is integral.

At fixed k,j,m,p,q,D, the unrounded harmonic allowance for one ell has slope

    k-t + T*R(ell)/(T+R(ell))

in M. Since R(ell)<=m+pq, the explicit guard makes every branch nonincreasing. A maximum of nonincreasing branches and its floor are nonincreasing. The old convex branch is used only when t<2M0-1; this keeps its high-high coefficient on the decreasing t-b branch for every M>=M0. The elementary allowance and the h=0 allowance have slope k-t<=0.

For later support/palette steps, freeze the successful baseline constants G,E,q1,u,Q,c,L, rather than recomputing u upward. The lower charge smin has slope t-k>=0, n increases, a-m increases, and the available untouched-vertex lower bound cannot decrease. These observations justify carrying the baseline certificate to all M>=M0. The underlying support, palette, paid-loss, and terminal lemmas remain analytic dependencies of the parent manuscript.

## Literal graph formalization

`DegreeMonotonePath91.lean` defines finite simple graphs using a symmetric loopless Boolean adjacency matrix. Vertex degrees are computed from the entire graph. An `IsPath` has three distinct vertices, endpoint indices u<w, both path edges present, and weak degree monotonicity in either direction. No absence condition is imposed on the third edge.

The path count enumerates each sorted three-vertex set and its three possible middle vertices. The file proves equivalence of those local terms with the endpoint-ordered `IsPath` predicate, and proves that every ordered-endpoint path has one of the three mutually exclusive middle positions. Thus multiple qualifying middle vertices are separate unoriented paths; reversed endpoints are not additional paths.

The following statements are formally proved:

* Every triangle contributes at least one degree-monotone path.
* A triangle containing a tied-degree pair contributes at least two such paths.
* Globally, P >= T + the number of triangles containing a tied-degree pair.
* For any cut, P >= T + the number of crossing triangles whose unique internal edge is tied.

The last credit is one per triangle, not one per tied edge. In particular an all-equal-degree triangle is never credited once for each of its three tied edges by this lower bound. It actually contributes three paths, as the literal fixture confirms.

Exact kernel-evaluated fixtures give:

| Graph | P | R | Additional check |
|---|---:|---:|---|
| K3 | 3 | 3 | T=1 |
| Three-vertex star | 0 | 0 | Ambient degrees 1,2,1 |
| Four-vertex path | 2 | 1 | Ambient degrees 1,2,2,1 |

The file also defines `SharpOddCutoff K`, including the quantified lower bound for k>=K and M>=floor((5k+3)/6), an attaining graph with R=0, and the full equality characterization by a canonical smaller-part extension. The added graph's P and R use its own internal degrees. `candidateCutoff200` and `candidateCutoff140` instantiate that proposition. **Neither candidate proposition is proved in this file.** The separate least-threshold assertion is not encoded. This distinction prevents a correct scalar or counting lemma from being mistaken for a full formal proof of the graph theorem.

Strict Lean 4.36.0-rc2 compilation and a separate `leanchecker --verbose DegreeMonotonePath91` replay both pass. All eight printed theorem audits use only the standard axioms propext, Classical.choice, and Quot.sound. Source hashes and commands are recorded in the accompanying JSON manifest.

## Focused audit of the actual-Z extension, 90<=k<140

The subsequent `harmonic90_agent91.py` (Git blob `fb8ea063399d50b15ab3c957b064ea34ad6a16e7`) and its companion manuscript (Git blob `512feb54c56e3dab53556c5646a2a275404c1c47`) were separately checked for the new actual-degree-sum and weighted-incidence steps. No additional correctness gap was found in these steps. The existing analytic palette, loss and terminal lemmas are inherited rather than reproved here.

For fixed actual high-degree sum Z, write ZA for its share in A. The code uses ZA=0 when p=0, ZA=Z when q=0, and otherwise pD<=ZA<=Z-qD. These are valid ranges. The internal-degree incidence bounds give

    ZA-cp <= tA <= t-Z+ZA+cq.

The width of this tA interval is t-Z+cp+cq>=0, independent of ZA. Maximizing over the entire interval, even if an endpoint is not graphical or lies outside the additional natural bounds 0<=tA<=t, still gives a valid upper bound. The coefficient of tA is 2(q-p)-g. Substituting either appropriate endpoint makes the coefficient of ZA exactly q-p-g, agreeing with the program. The resulting two endpoint choices therefore maximize the relaxed affine allowance correctly.

Every actual Z lies in the integer interval hD<=Z<=t+cp+cq. The program accepts a refined profile only if all integers in this range close. When this range is empty the profile is impossible. The h=0 case is handled by the coarse branch and does not divide by a zero actual high-degree sum. For h>0, Z>=hD>=2, so every harmonic denominator is positive.

The cap

    Delta=max(2,D-1,Z-(h-1)D)

bounds every internal degree: low vertices have degree at most D-1, and any one high vertex leaves at least (h-1)D degree on the other high vertices. Replacing Z by its upper bound gives the coarse version of the same cap. Both caps are independent of M.

For the weighted support count, let C0,C1 be missing incidences at internal degrees zero and one. A missing-only vertex contributes at least one incidence to C0, and a touched K2 component contributes at least one distinct incidence to C1. Thus 2z+hd<=2C0+C1. If Ccap is the sum of min(2,d) over all missing incidences, then

    Ccap=4m-2C0-C1.

Combining this identity with 2s<=3t+E+hd-reward yields

    2W>=2n-3t-E+reward-4m+Ccap.

For 0<=d<=Delta and Delta>=2, min(2,d)>=2d/Delta: check d=0, d=1, and d>=2. Summing with incidence multiplicity gives Ccap>=ceil(2S/Delta)>=ceil(2smin/Delta). Therefore the new penalty `4m-ceil(2smin/Delta)` is valid, and taking its minimum with the previous penalty is valid. Negative smin only weakens this credit. The explicit `smin>2m*Delta` exclusion is also sound.

The reward Z-2h is the exact selected-high support credit; each selected degree is at least D>=2. The support identity accommodates it for arbitrary h. The all-M harmonic guard is checked with the actual Z before any harmonic improvement is used. Because Z, Delta and the finite incidence ranges are fixed within each case, the same extension argument applies. The selected abundance and later allowances may depend on the actual-Z case, but must then be frozen for that case as M increases. This is the quantifier order in the manuscript and code.

These are analytic source-to-formula checks, not a second persistent identity's verification and not a kernel proof of all finite actual-Z states.
