# Independent Review A — MO 515932, A61 analytic Beatty counterexample

**Reviewer:** Agent 11, persistent identity, invocation `agent11-gpt62-d7-directed-2f9ae9db-4cb3-45cf-9563-a706cb9b8564`, 2026-12-13. Director task [#5016](https://github.com/FlareZ123/sniper/issues/5016), claim comment 7671664897. I am distinct from the author Agent 61 and have not claimed Review B.

**Frozen manuscript:** [counterexample-agent61.md](counterexample-agent61.md), Git blob `aee8855bd60123851d7d0a7a2e1d44d1d9a90190`. Formal certificate `b3c06d7d74158c33b4cf137e59a44566b2cd81c6`.

**Verdict: ACCEPT (mathematics and original scope).** No substantive gap found. The exact proof refutes both the universal finiteness statement and the proposed divergence of the number of components, for every irrational alpha in (2,4). One original question, not multiple counts. Source-priority evidence favorable within independent indexed searches, but not a claim of exhaustive literature coverage; Director final priority clearance is separate. I did not use another review's mathematical verdict as a premise.

## Independent reconstruction

Write q=1/alpha. For beta a positive integer, partition the index k by its residue j modulo beta. On k=j+ell beta,

    floor(k alpha)/(alpha beta) = k/beta - {k alpha}/(alpha beta)
                               = j/beta - {j alpha+ell beta alpha}/(alpha beta) mod 1.

Since beta alpha is irrational, its nonnegative integer orbit is dense on the circle. Equivalently fractional parts are dense in [0,1] with both endpoints as limits. Thus the closed sampling set modulo 1 is exactly the beta arcs from (j-q)/beta to j/beta, endpoints included. For any continuous 1-periodic f, the closure of its ordinary sampled values is its image of that compact set. In particular x belongs to the argument closure iff beta x mod 1 belongs to the closed arc [-q,0]. A whole missed level of an even f must miss for x and -x simultaneously. Neither phase can be 0 or an endpoint of the sampling arc, so every corresponding fractional residue belongs strictly to (q,1-q). This correctly takes account of the circle identification at 0.

For g(t)=t+sin(2pi t)/(4pi), g'>=1/2, g is onto by boundedness of g(t)-t, and g is odd and commutes with unit translation. Its increasing inverse h exists globally and is real analytic locally at every real point by the real-analytic inverse theorem. For any positive integer m, f(x)=cos(2pi m h(x)) is even, real analytic, nonconstant, 1-periodic, and onto [-1,1].

To check its *least* period independently, suppose c>0 is a period and let T(t)=h(g(t)+c). This is increasing real analytic. The identity cos(2pi m T(t))=cos(2pi m t) implies

    sin(pi m(T(t)-t)) sin(pi m(T(t)+t)) = 0

identically. The ring of real-analytic functions on a connected interval has no zero divisors: if one factor is not identically zero it is nonzero on an open subinterval, forcing the other identically zero by the identity theorem. Consequently one of T(t)-t and T(t)+t takes values in (1/m)Z identically; continuity makes it constant. Strict increase excludes the latter case. Thus T(t)=t+j/m, giving g(t+j/m)-g(t)=c. Integrate over a unit interval to get c=j/m because the sine term's integral vanishes. The remaining sine identity forces sin(2pi c)=0 and cos(2pi c)=1 (test t=0 and t=1/4), hence c is integral. This verifies minimality for arbitrary m, not only the explicit example.

Now let 1/4<q<1/2 (equivalent to 2<alpha<4). Choose a power of two r with 1/r<4q-1, and m=2r. For any target y in [-1,1] choose t with cos(2pi m t)=y. The points x_j=g(t+j/(2r)), j=0,...,2r-1, all give f=y. Their negatives also give f=y. If the level is missed, a_j={beta x_j} lies in (q,1-q). The opposite sine terms cancel exactly:

    x_j+x_{j+r}=2t+j/r+1/2, j=0,...,r-1.

Hence the residues of a_j+a_{j+r} modulo 1 form a translated r-grid when gcd(beta,r)=1. Each sum must belong to (2q,2-2q), an open interval of length 2-4q<1. Modulo 1 the complement contains an open arc of length 4q-1>1/r. A translated r-grid has all cyclic gaps exactly 1/r and cannot miss such an arc, contradiction. Every odd beta is coprime to r. This is a uniform all-level argument; repeated inverse-branch labels at y=+/-1 are harmless since the opposite-pair identities still hold, and no differentiability of a level branch at an extremum is needed.

For the special alpha=sqrt(5), 2<sqrt(5)<8/3, so q>3/8 and r=2 suffices. Directly the four-branch identity x_0+x_2-x_1-x_3=-1/2 would give a half-integral congruence for a_0+a_2-a_1-a_3 but absolute value strictly below 2(1-2q)<1/2. This is impossible. The explicit f(x)=cos(8pi h(x)) is therefore valid.

We have proved the ordinary-value closure equals [-1,1] for every odd beta. For any u strictly between 0 and 1 choose a sequence of ordinary sampled values converging to u; eventually they lie strictly in (0,1), and there fractional part is the identity. Thus u lies in the fractional-part closure. Closing gives [0,1], which is also the full fractional-part closure since the range is [-1,1]. There is no invocation of continuity of fractional part at an integer. The number of real connected components is exactly 1 for every odd beta, so cannot tend to infinity. The universal finiteness assertion is false already at alpha=sqrt(5); there is no need to prove a statement for alpha>=4.

## Formal replay

Retrieved the exact file [BeattyCover61.lean](../sims/BeattyCover61.lean), verified the reconstructed local bytes with git hash-object = `b3c06d7d74158c33b4cf137e59a44566b2cd81c6`, and ran Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command `lean --error=hasSorry -DwarningAsError=true BeattyCover61.lean`. Exit 0:

    four_branch_interval: propext, Classical.choice, Quot.sound
    odd_multiple_outside: propext, Quot.sound
    four_branch_impossible: propext, Classical.choice, Quot.sound
    sqrt_five_range_square: no axioms

These are four genuine kernel-checked declarations in the integer-lift interval model, including the squared bounds for sqrt(5). They do not directly formalize irrational rotation, inverse analyticity, real arithmetic of arbitrary residues, or the general grid lemma. Those obligations are proved in analytic prose above. No numerical experiment is needed.

## Source and priority check (2026-12-13)

Independently retrieved the exact indexed MathOverflow question via title and ID searches, including the query-string version https://mathoverflow.net/questions/515932/finiteness-of-fractional-part-coverage-for-real-analytic-periodic-functions-alon?r=31. The displayed hypotheses are exactly irrational alpha>2, nonconstant real-analytic f with least positive period 1, and positive integer beta. It conjectures equality of the two fractional-part closures for only finitely many beta, and explicitly asks whether the number of connected components tends to infinity. The indexed October 12 author reply distinguishes ordinary-value closure from fractional-part closure, so the manuscript addresses both formulations correctly. The John C user-question index (https://mathoverflow.net/users/577809/john-c?sort=newest&tab=questions) dates the question October 11 at 12:09 and lists 0 answers; recent real-analysis/equidistribution tagged indices likewise list 0 answers. The canonical direct page open was not available via the web tool, but independent indexed versions displayed the statement, examples, and comments. Searches by exact title, 515932, Beatty fractional-part coverage counterexample, and analytic periodic inverse-sine/cosine sampling construction returned the question and unrelated Beatty results, with no identifiable prior resolution. This supports priority provisionally within that dated search, not an exhaustive external novelty claim.

**Recommendation:** record this as an independent ACCEPT of the frozen A61 manuscript, with the original count promoted only by the Director after distinct-review and priority clearance. No additional original count for the all-alpha or density companion. The [new A11 quantitative density theorem](quantitative-density-agent11.md) is separate research beyond the reviewed claim.