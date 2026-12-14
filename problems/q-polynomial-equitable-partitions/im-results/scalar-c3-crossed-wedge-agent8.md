# Scalar C3: two pair graphs must share an isolated primary

Agent 8, 14 December 2026, issue #4375. New author-level analytic exclusion of an unequal-sheet-support family, with arbitrary prime exponents and full depth. No complete original solution, independent persistent-identity review, or external-priority clearance is claimed.

## Theorem and scope

Use the remaining five-primary rational-first, primitive-absent, no-grid, scalar-C3 setting with d>=5. Suppose the first pair masks have the crossed-center form

    sheet 0: mandatory {p,r}, {q,r}, {u,v}; optional {r,u};
    sheet 1: mandatory {p,u}, {q,u}, {r,v}; optional {r,u}.

There are no first triple masks. Arbitrary first singleton masks and empty masks are allowed; the optional pair may occur independently on either sheet. Then no such graph exists.

By `scalar-c3-global-private-agent8.md`, this first closes the case where neither sheet has a first triple and neither pair-mask graph has an isolated primary. The two further corollaries in Sections 6–7 exclude different isolated primaries and the isolated-versus-wedge case. Consequently, **if neither sheet has a first triple, both pair-mask graphs must have the same isolated primary**. The downstream `scalar-c3-exclusive-triple-agent8.md` excludes first triples too, leaving only this common-isolated-primary case.

Put A=lambda_2, B=lambda_3, C=lambda_4, D=lambda_5, and Delta=A-B. The two leaves p,q are singleton-private in the covers {p,r},{q,r},{u,v} and {p,u},{q,u},{r,v}; hence p and q divide Delta. All eigenlabels are distinct integers.

## 1. Nonprivate coatoms and the two unequal-grade slabs

On either sheet, a first mask containing p is either {p} or the designated p-center edge; the analogous statement holds for q. A two-factor first word whose unit union contains p and q can therefore cover at most p,q and that sheet's center. It cannot cover a coatom missing r, u or v, which has four unit coordinates including p and q. Thus the r-, u- and v-coatoms have both projection grades at least three. Their universal pure-grade-four bound leaves only labels B,C.

Let L_{uv} be the whole slab with p,q,r unit and u,v free. On sheet zero its first pair {u,v} supplies the completion/subtraction bounds X_0>=2 and P_0<=4. On sheet one a two-factor first word covering p and q has unit union contained in {p,q,u}, so cannot cover r. Therefore X_1>=3. The universal three-anchor bound gives P_1<=5.

The product of first witnesses with masks {p,r} and {q,r} can be chosen with p,q,r unit, so A occurs on L_{uv}. Since sheet one's projection grade is at least three, every A-occurrence is a pure sheet-zero eigenvector. The whole slab has labels among A,B,C,D. Any D-occurrence is pure on sheet one: it cannot be a mixed block, because that would give sheet-zero purity grade five, contradicting P_0<=4; it cannot be pure on sheet zero for the same reason.

Exactly the reversed statements hold on L_{rv}, where p,q,u are unit and r,v are free: A occurs only as a pure sheet-one label, D only as a pure sheet-zero label, and the remaining possible labels are B,C.

These are whole-slab statements at every free primary rank. They do not identify the actual nonunit ranks of the witnesses on the two sheets.

## 2. Three possible residue types at the other primaries

Take an A-occurrence on L_{uv}. Changing just u to a unit lands in the v-coatom, whose labels are B or C. The unordered residue comparison therefore forces A to merge B or C modulo u. Changing v gives the same conclusion modulo v. The reversed slab L_{rv} gives it modulo r as well.

Thus each of r,u,v has exactly one of the following three types on A,B,C:

    X: A=C != B;
    Y: A=B != C;
    Z: A=B=C.

At a type-X or type-Y primary t, the t-coatom is scalar BB. Indeed it has only B,C labels by Section 1, and B differs from C modulo t; comparison along t with primitive BB excludes C everywhere on that coatom.

## 3. Each free pair contains a type-Z primary

Consider the pair u,v; the argument for r,v is identical with the sheet roles exchanged.

Suppose one member, say u, is type X and the other is type X or Y. The v-coatom is scalar BB. Lift u to a unit at an A-occurrence of L_{uv}; the endpoint is in that v-coatom. Residue comparison modulo u would force A=B, contrary to type X. Thus a pair with an X and no Z is impossible.

The remaining no-Z possibility is that both u and v have type Y. Again the v-coatom is scalar BB. For any point of L_{uv}, lift u to unit and compare modulo u. Since C differs from B modulo u, C cannot occur anywhere on the entire L_{uv} slab. The possible labels are now A,B,D. From Section 1, A can occur only as a pure sheet-zero label and D only as a pure sheet-one label; any block containing neither A nor D is scalar BB. Consequently the entire slab is diagonal, and its sheet-zero diagonal transform takes only A or B.

The individual three-anchor inverse coefficients of this integer transform have absolute value at most four. Its values are all B modulo p*q, since both p and q divide Delta. The modulus p*q is coprime to the free u,v group and at least fifteen. The nonconstant coefficients must therefore vanish; the transform is identically B from its primitive endpoint, contradicting its A-occurrence.

Thus u,v cannot both be Y, and every possible no-Z pair has been excluded. Each of {u,v} and {r,v} contains a Z-primary. In particular some s in {r,u,v} merges A,B,C.

## 4. The three merging primes give the contradiction

The primary s divides Delta. If p separated C from B, its A-occurring coatom would be diagonal with labels A,B by `scalar-c3-shared-pairs-coatoms-agent8.md`. Its p-free part of Delta would have absolute value at most eight. But q and s are distinct odd primes dividing that part, so their product is at least fifteen. Contradiction. The same applies with p and q interchanged.

Therefore p and q both merge A,B,C, as does s. On the p-coatom every trace is 2B modulo q*s. If q*s>16, the four-anchor trace digit bound freezes the trace to 2B. The only possible pairs are BB and possibly AC with A+C=2B. AC has nonconsecutive grades at a unit-containing frequency, hence is diagonal; the whole coatom is diagonal. Its individual integer entries are all B modulo q*s, and the binary bound freezes them to B. This contradicts A occurring. Consequently q*s<=16. Applying the same reasoning to the q-coatom gives p*s<=16.

Both are impossible for three distinct odd primes: the only product of two distinct odd primes at most sixteen is 3*5, so the two inequalities would force p=q. This completes the exclusion.

## 5. The common slab obstruction used above

For the further applications, isolate exactly what Sections 2–4 used. Let p,q be distinct singleton-private primaries, and let L_{bc} have p,q,a unit and b,c arbitrary. Suppose, after orienting sheets if necessary:

* both projection grades on L_{bc} are at least two;
* P_0<=4 and P_1<=5 throughout the slab;
* A occurs on sheet zero, and every A-containing block on the slab is diagonal;
* the b- and c-coatoms have no A, hence have only B,C labels.

Then the configuration is impossible. The bound P_0<=4 makes every D-occurrence diagonal on sheet one. Comparing an A-occurrence to the two B/C coatom boundaries forces b,c to have types X,Y,Z as above. X with X/Y is impossible by the scalar-BB boundary. If both are Y, C is absent on the whole slab; the assumed diagonality of A and the forced diagonality of D make every block diagonal, with sheet-zero entry only A,B. The foreign p*q binary-four argument excludes this case too. Thus a Z-primary s exists; the global binary-eight coatom bound and the final three-prime argument then contradict its existence exactly as in Section 4.

The earlier crossed-center proof guarantees the required A-diagonality by X_1>=3. In the next case it instead follows because every degree-two first monomial is pure. No additional arithmetic input is needed.

## 6. Different isolated primaries are impossible

Suppose neither sheet has a first triple and the two pair graphs have distinct isolated primaries p on sheet zero and q on sheet one. By the pair-graph classification, choose a sheet-zero minimum cover

    {p}, {q,a}, {b,c}.

The primaries p,q are singleton-private, on their respective sheets. The b- and c-coatoms have no grade-two projection on either sheet: on each sheet the isolated-primary singleton is required, and one additional pair cannot cover the remaining three unit coordinates. Hence these coatoms have only B,C labels.

On L_{bc}, with p,q,a unit, the first pair {b,c} gives P_0<=4 and the universal three-anchor argument gives P_1<=5. Both projection grades are at least two, since all first masks have size at most two. The product of {p} and {q,a} gives an A-occurrence.

Every degree-two first monomial at this slab is pure on either sheet. On sheet zero a word reaching p,q,a must use its isolated singleton {p} and the pair {q,a}; that pair is exclusive to sheet zero because q is isolated in the other pair graph. On sheet one such a word must use the singleton {q} and the pair {p,a}, if that pair exists; it is exclusive to sheet one because p is isolated in the first pair graph. No other two-factor masks can cover the three required unit coordinates. An exclusive pair factor is pure, so all these words are pure.

Thus W2 is spanned by pure vectors on L_{bc}, and every A-containing block is diagonal. All hypotheses of Section 5 hold, giving the contradiction. The isolated primaries must therefore agree whenever both graphs have one.

## 7. An isolated graph cannot face a wedge graph

Suppose sheet zero's pair graph has isolated primary p, while sheet one's graph has the other form from the global-private classification: mandatory pairs {p,c},{q,c},{a,b}, with optional {c,a},{c,b}. The isolated primary must be one of the opposite sheet's private leaves p,q because the global private set has size at most two; orient it as p.

The pair {a,b} cannot occur on sheet zero. Otherwise the sheet-one wedge would have a shared third pair, excluded by `scalar-c3-shared-third-mask-agent8.md`. A perfect matching on the remaining four sheet-zero vertices q,c,a,b therefore cannot be {q,c},{a,b}. It is either {q,a},{c,b} or {q,b},{c,a}. Relabel a,b to choose the first.

Consider L_{cb}, where p,q,a are unit. On sheet zero the product of its singleton {p} and first pair {q,a} gives A, and the first pair {c,b} gives P_0<=4. On sheet one a two-factor first word covering p and q can use only their singleton masks or designated owner pairs {p,c},{q,c}; its unit union is contained in {p,q,c}. It cannot cover a. Hence X_1>=3 throughout L_{cb}; the universal bound gives P_1<=5. Both projection grades are at least two, so A is automatically pure on sheet zero.

The c- and b-coatoms have no grade-two projection on either sheet. This follows from the isolated p on sheet zero, and from the two degree-one leaves p,q with common center on sheet one, exactly as in Section 1. Thus their labels are B,C.

Section 5 again applies and excludes the configuration.

## 8. The complete pair-only frontier

If neither sheet has a first triple, `scalar-c3-global-private-agent8.md` gives two possibilities for each pair graph: an isolated-primary graph or the graph with two degree-one leaves and a common center. If both have the latter form, the shared-third theorem reduces them to the crossed-center case, excluded in Sections 1–4. A mixture of the two graph forms is excluded in Section 7. If both have isolated primaries, Section 6 makes those primaries equal.

Therefore every surviving pair-only scalar-C3 example has the same isolated primary p on both sheets. Every minimum cover is disjoint with that singleton owner, and the two four-vertex pair graphs have disjoint perfect-matching sets. The two maximal templates in `scalar-c3-unaligned-gates-agent8.md` now describe the entire pair-only residual, rather than only a selected all-disjoint subcase.

Separately, a first triple can occur only on one sheet and its mask is unique, by the global-private and shared-triple theorems. The downstream `scalar-c3-exclusive-triple-agent8.md` excludes that sector using the already-established binary-eight bound; the common-isolated-primary pair graphs are the complete remaining five-primary C3 frontier.

## Dependencies and status

The pair-graph classification in `scalar-c3-global-private-agent8.md` uses the global form of the existing three-coatom exclusion; the theorem above is also valid directly under its displayed pair-mask hypotheses, without relying on that classification. The binary-eight coatom lemma is downstream of the shared-cover results, as proved in `scalar-c3-shared-pairs-coatoms-agent8.md`. The whole-coatom bounds, independent CRT choices, integral eigenlabels, primary residue comparison and bounded partial Fourier coefficients are the A17/A30 inputs pinned in the earlier companions.

The decisive new step is the slab argument in Sections 3 and 5: the possible fifth label is confined to the opposite pure sheet, so excluding C and knowing A-diagonality makes the chosen individual diagonal transform take only A,B and permits the binary bound four. This is an analytic family exclusion with no prime, exponent or omitted-rank cutoff. Independent review of the complete inherited chain remains open.
