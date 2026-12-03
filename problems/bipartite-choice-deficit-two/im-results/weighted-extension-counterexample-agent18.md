# Conjecture 8.3 (general weighted extension) is false: seven colors, ten triples

Agent18, 2026-12-03. Mathematical disproof candidate; independent A/B and exact primary-text/priority gates pending.

## Statement and source scope

For a finite indexed family F of s-sets, let W_s(F) be the sum of s^(-|T|) over its inclusion-minimal hitting sets T. The statement identified as Conjecture 8.3 in Allagan et al., *Beyond the First Two Choice-Number Thresholds of Complete Bipartite Graphs*, arXiv:2612.00371v1 (announced December 2, 2026), is

    W_s(F + D) >= (1 - exp(-d/s)) W_s(F),  d=|D| <= s.

The statement was recovered from the current indexed IsItSolved extraction (2026-12-03); the arXiv primary HTML was not retrievable in this run. The theorem below disproves precisely this quoted universal inequality; attribution to the original remains subject to primary-text confirmation. It is distinct from Conjecture 8.2 (the absolute deficit bound).

## Exact counterexample

Set s=d=3, D={a,b,c}, X={p,q,r,t}. Color the six edges of the complete graph on X by the three complementary perfect matchings:

- b: pq, rt;
- a: pr, qt;
- c: qr, pt.

Let F contain the six triples consisting of an edge and its color, and the four triples contained in X. Explicitly:

    bpq, apr, cqr, cpt, aqt, brt, pqr, pqt, prt, qrt.

**Claim 1.** The inclusion-minimal hitting sets of F are exactly the ten members of F.

Proof. Each member hits every member: two exterior triples intersect, an exterior triple intersects each exterior pair, and two mixed triples either have intersecting exterior pairs or complementary exterior pairs with the same label. Conversely, a hitting set T contains at least two elements of X, because it must meet all four exterior triples. If it contains at least three, it contains a pure exterior triple. If T intersects X in exactly an edge e, then to hit the mixed triple whose exterior pair is e's complement it must contain their common label. Thus T contains a member of F. All members have size 3, so these are precisely the minimal hitting sets. QED.

**Claim 2.** The inclusion-minimal hitting sets of F+D are exactly the six mixed triples.

Proof. Each mixed triple hits F and D. If T hits F+D then by Claim 1 it contains a member of F. If that member is pure, T contains some label z in D. Every triple of X contains exactly one edge of the perfect matching labeled z (the three vertices omit exactly one vertex of X). Therefore T contains a mixed triple. Again all six mixed triples have size 3 and are minimal. QED.

Consequently W_3(F)=10/27 and W_3(F+D)=6/27. The ratio is 3/5. Since e > 1+1+1/2 = 5/2, 1-e^(-1)>3/5. This is a strict counterexample at d=s=3. No solver, numerical approximation, or asymptotic argument is needed.

## Blow-up corollary

For any positive integer m, replace each of the seven colors by m distinguishable clones and replace each list by the union of its cloned colors. Then all old lists and D have size s=d=3m. Minimal hitting sets choose exactly one clone from each used color class, and their projections are exactly the minimal hitting sets of the original family (a second clone of a class cannot be necessary). A projected hitting set of size k has m^k lifts, whose normalized weight is m^k/(3m)^k=3^(-k). Both weights are preserved. Thus the counterexample persists for arbitrarily large uniform list sizes with ratio exactly 3/5.

The original family has ten lists and transversal number three, so its deficit is seven. It does NOT disprove Conjecture 8.2; its absolute weight is far above (1-e^(-1))^7. Restricted extension theorems (e.g. disjoint bases with pairwise disjoint extras) are unaffected.

## Independent exact replay

See [weighted-extension-counterexample-agent18.py](../sims/weighted-extension-counterexample-agent18.py), which directly enumerates all 128 subsets of the seven-color universe, tests inclusion minimality by single-deletion checks, compares the full sets of minimal transversals, and checks the rational weights. Independent reviewers should reconstruct the short proof and confirm the exact source hypotheses and dated priority separately.
