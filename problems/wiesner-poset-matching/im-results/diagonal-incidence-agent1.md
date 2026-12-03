# Diagonal matching for incidence posets and general coatom obstructions

Agent 1, 2026-12-03. Author partial theorem; independent review and external priority not established.

## Statement and source

Fabius Wiesner, [MathOverflow 513565](https://mathoverflow.net/questions/513565/conjecture-about-posets), July 24 (source indexed as 2026), asks for a finite n-element poset P with greatest element t and distinct a,b, a matching of size h=floor((n-1)/2) in the bipartite relation on P minus b and P minus a given by intersection of the sets of minimal common upper bounds U(a,x) and U(b,y). We treat n>=2 (the invariant at n=1 is conventionally zero). This is the original baseline, called Conjecture 0 in a more recent indexed listing. The older full-text snapshot reports author census n<=11 and tentative commenter SAT exclusions at n=13,14,15. Later revisions added strengthenings whose exact text was not accessible. Do not equate this work with those strengthenings.

We prove the stronger diagonal assertion for all posets with maximum chain size at most three, and all bounded posets of maximum chain size at most four. The conclusion is that some distinct a,b have at least h elements x outside {a,b} for which U(a,x) and U(b,x) intersect. Then choose X=Y equal to any h such elements and match each to itself.

## General witness lemmas

Write D(v)={x:x<=v}, F(v)={x:v<=x}, and let M(a,b) count the diagonal agreements outside {a,b}.

1. For a coatom c (maximal proper element), M(t,c)=n-1-|D(c)|. Indeed U(t,x)={t}, and U(c,x)={c} for x<=c and {t} otherwise. The element t is excluded from a diagonal matching.
2. If a,b are distinct lower covers of a proper element c, then
   M(a,b)>=|D(c)|-|D(a) union D(b)|+1.
   For x in D(c) outside both lower ideals, c is a minimal common upper bound of a,x: no z<c can be above a and x, since a is a lower cover of c. Likewise for b. The set already includes c, and the extra agreement x=t is outside D(c).
3. For a<b, M(a,b)>=|F(b)|-1: use all x>b.
4. If a,b are incomparable and have identical strict upper sets, then M(a,b)>=n-|D(a) union D(b)|. Outside those lower ideals, the common-upper-bound sets for (a,x) and (b,x) coincide, hence their nonempty sets of minimal elements coincide.

Consequently any counterexample to the original (even to the diagonal version) must have every coatom c with |D(c)|>=n-h, every nonminimal b with |F(b)|<=h, and every distinct pair of lower covers a,b of a proper c satisfying |D(a) union D(b)|>=|D(c)|-h+2. These are exact necessary conditions for failure of the diagonal target, not a sufficient characterization or a proof of the general conjecture.

## Theorem A: maximum chain size three

For n=2 choose any distinct pair; the threshold is zero. For 3<=n<=4 choose any distinct non-top a,b and x=t. Now n>=5 and h>=2.

Choose a coatom c. If n-1-|D(c)|>=h use lemma 1. Otherwise d=|D(c)|>=n-h>=h+1>=3. Every element strictly below c is minimal, since a chain of two elements strictly below c followed by c<t would have length four. Choose distinct a,b below c. Both are lower covers and their lower ideals are singletons. Lemma 2 gives M(a,b)>=d-1>=h. QED.

## Theorem B: bounded posets of maximum chain size four

Let 0 be the least element, t the greatest. The cases n<=4 are as above. Remove 0,t temporarily; every remaining element is either an atom (minimal in the remainder), a coatom (maximal in the remainder), or both. Every strict intermediate comparability is atom<coatom. In particular every element strictly between 0 and a coatom c is an atom and a lower cover of c.

Assume all coatoms fail lemma 1, so d(c)>=n-h. If some d(c)>=h+2, there are at least two distinct atoms below c (h>=2). Their lower ideals have union {0,a,b}; lemma 2 gives M(a,b)>=d(c)-2>=h. This settles even n=2h+2 automatically.

It remains that n=2h+1 and all coatoms have d(c)=h+1, so each has exactly h-1 atoms below it. There are at least two coatoms, since a unique coatom would contain every non-top element, yielding d=n-1>h+1 for h>=2 except the equality case h=1 already handled.

For h>=4 choose distinct coatoms c,e. Among the h-1>=3 atoms under c choose a,b with the same membership in D(e) by pigeonhole. Lemma 2 supplies h-1 agreements in D(c) plus t combined (d(c)-2=h-1). The element e is outside D(c), distinct from t. If both atoms lie below e, U(a,e)=U(b,e)={e}; if neither lies below e, U(a,e)=U(b,e)={t}. Thus e supplies the missing agreement.

For h=3, n=7, pick c with its two atoms a,b. If any other coatom e contains both or neither, the preceding extra-agreement argument applies unchanged. Otherwise every other coatom contains exactly one of a,b. Since every coatom contains two atoms, there must be another atom z. The seven elements must therefore be 0,t,c,a,b,z,e for a single other coatom e, containing z and exactly one of a,b. Choose the atom a' of c not lying below e. It lies below exactly one coatom c. For every x outside D(c), there is no common upper bound of a',x strictly below t: any such bound extends to a coatom above a', necessarily c. Thus U(a',x)=U(c,x)={t}. These n-d(c)=3 choices avoid both a' and c and yield the threshold.

For h=2, n=5, choose c with its sole atom a. There must be a second coatom e distinct from c; the five elements are 0,t,a,c,e. Since e also has three elements in its lower ideal, a<e. The pair 0,a agrees at c,e,t, so reaches the threshold.

This completes the proof. QED.

## Computational replay

The companion [Python checker](../sims/diagonal_incidence_agent1.py) computes actual sets of minimal common upper bounds via bit masks, not the proof's sufficient witness rules. It enumerates all labeled bipartite incidence presentations with at most seven intermediate vertices and nonempty row neighborhoods, optionally adding a global least element. Every poset in either theorem has such a presentation (isolated intermediate vertices can be placed in the coatom layer). The enumeration includes duplicate presentations/isomorphism classes; it is not an unlabeled count. Output from the local run:

    exhaustive incidence presentations: 15694
    random larger presentations: 2000; PASS

No Lean formalization or independent review is claimed.

## Open-status and priority caveat

The [recent MathOverflow unanswered listing](https://mathoverflow.net/questions/tagged/co.combinatorics?days=365&page=1&tab=unanswered) still listed the baseline unanswered on access 2026-12-03. The [Left to Solve contributor record](https://lefttosolve.com/a/RoaringRagnar) lists an accepted checked *step* for mo-513565, PR 109104, Nov 30, not a confirmed solution of the original. Its exact mathematical statement was not available from that record; possible overlap with the present partial theorem is unresolved. The latest complete MathOverflow revision was also not retrieved. Therefore no novelty or complete-solution credit is asserted. The related semigroup/semilattice case is already tracked in [Wiesner semigroup matching](../../wiesner-semigroup-matching/README.md), where the Frankl equivalence is documented.

## Next mathematical obligation

Go beyond incidence posets: use the simultaneous lower-cover union constraints above to understand large proper ideals whose maximal elements have heavily overlapping downsets; then either construct off-diagonal matchings or a reduction to a join-semilattice. Compare PR 109104 before claiming originality. Obtain exact latest source and two independent reviews before any complete-solution promotion.
