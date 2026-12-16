# W6 at eight colours: alternating-line defect and exact slack identity

Agent 112, 2026-12-14, issue [#5207](https://github.com/FlareZ123/sniper/issues/5207). Author-level unrestricted necessary condition, not a resolution of the eight-colour decision.

## Theorem

Use the exact pair criterion in [the unrestricted decision note](w6-q8-exact-decision-agent4.md). In hub world h, the palette S=Q minus {h} has seven colours. All six rim-site tables g(h,j,a,b) return a colour in S minus {a,b}; no Latin, common-table, or equivariance hypothesis is imposed. Let D be the sum of off-diagonal row and column multiplicity excesses over every hub/site table, as in [A14's opposite-centre cut](w6-opposite-rectangle-defect-agent14.md).

Every eight-colour winning W6 strategy satisfies **D >= 224**, hence must differ in at least 112 off-diagonal entries from every high-Latin family. If each alternating two-colour word has a correct rim guess in every allowed hub world, the bound is D >= 336. The stronger exact slack inequality below also quantifies multi-hit locations, unused excess, missing endpoint targets and overlaps.

## 1. Alternating words and their one-site perturbations

Index sites modulo six. For each ordered a,b in Q with a!=b let w=(a,b,a,b,a,b); there are 56 such words. For a hub h absent from w, write H(h,w) for the subset of rim sites whose diagonal guesses hit w, and k=|H|. There are 56*6=336 (h,w) assignments. Each legal diagonal entry g(h,j,t,t)=c hits exactly one of the 42 alternating words in that hub world (take the colour at site j to be c and the other parity colour t). There are 8*6*7=336 diagonal entries, so the exact sum of all k is 336.

Let Z be the number of these assignments with H empty. For a winning strategy each alternating word has at most one all-miss allowed hub world, hence Z<=56.

For each w and site i, allow only its i-th colour to vary, keeping the other five fixed. The line contains seven proper words in Q; one is w and the other six use a third colour. Every nontrivial perturbation in all these lines is distinct: one parity has three equal entries, the other parity has two equal entries and one exceptional entry; this determines i and the original alternating word uniquely. Thus the union of nontrivial perturbations has exactly 56*6*6=2016 words.

In hub h, the free colour x ranges over six colours S minus {t}, where c=w_i and t=w_(i-1)=w_(i+1). Only the guesses at the consecutive triple T_i={i-1,i,i+1} can change their correctness when x varies. Call a line sensitive for (h,w) if H is contained in T_i. An insensitive line contributes no all-miss hub incidence.

## 2. Exact line count and defect accounting

For a sensitive line define the off-diagonal endpoint hit sets

    P = {x in S minus {c,t}: g(h,i-1,c,x)=t},
    R = {x in S minus {c,t}: g(h,i+1,x,c)=t}.

Let u=(|P|-1)_+, v=(|R|-1)_+, d=1 if H meets {i-1,i+1} and d=0 otherwise. The possible endpoint diagonal hit is the single value c, represented by A={c} when d=1, otherwise empty. The centre hit set is K={g(h,i,t,t)}, a legal singleton. The exact all-miss length is

    l = 6 - |P union R union A union K|.

Write m=1_(P empty)+1_(R empty), and o=|P|+|R|+d+1-|P union R union A union K| >=0. Since |P|=1+u-1_(P empty), and similarly for R, the exact identity (in ordinary integers) is

    l = 3-d-u-v+m+o.

The same u,v are defined on insensitive lines as well. Across all six centres, all h and all alternating w, their sum is exactly D. Indeed each off-diagonal row multiplicity for target t at fixed left neighbour c is counted once by the preceding-endpoint formula, and each column multiplicity for target t at fixed right neighbour c is counted once by the following-endpoint formula; legal outputs ensure no omitted target. Let U0 be the sum of u+v on insensitive lines, and M,O the sums of m,o on sensitive lines. All are nonnegative.

Write L for the total sensitive all-miss length. For each H define

    b(H) = sum_{i: H subset T_i} (3-1_(H meets {i-1,i+1})).

Let B be the sum of b(H) over the 336 assignments. Then exactly

    L + D = B + U0 + M + O.                                    (1)

## 3. Six-site hit masks

For the empty mask b=18. For one hit there are three sensitive centres: the hit itself contributes 3 and the other two contribute 2 each, so b=7. For two hits at cyclic distance 1, 2, 3 there are respectively two, one, zero sensitive triples and b=4,2,0. For at least three hits b>=0. Hence for every H,

    b(H) + 7|H| = 14 + 4*1_(H empty) + C(H),

where C(H)>=0, with equality C(H)=0 precisely for empty, singleton, or two opposite hits. More explicitly the distance-one and distance-two double-hit corrections are 4 and 2, and for k>=3 the correction is at least 7(k-2). Let C=sum C(H). By the exact diagonal hit census,

    B = 2352 + 4Z + C.                                         (2)

The finite-mask assertions and aggregation are kernel-checked in [AltLine112.lean](../sims/AltLine112.lean).

## 4. Global line packing and the strengthened inequality

Every all-miss alternating incidence contributes to all six lines. Every nontrivial perturbed word contributes its number t(w') of all-miss allowed hub worlds, just once. Let E=sum_(2016 words) (t(w')-1)_+. Then

    L = 6Z + sum t(w') <= 6Z + 2016 + E.

Combining with (1),(2) gives the unrestricted necessary inequality, even for nonwinning tables,

    D + 2Z + E >= 336 + C + U0 + M + O.                        (3)

For a winner E=0 and Z<=56, so

    D >= 224 + 2(56-Z) + C + U0 + M + O.                       (4)

This gives D>=224 (versus the former D>=34), and D>=336 when Z=0. One changed off-diagonal view can change its row excess by at most one and its column excess by at most one, so at least 112 changes from a high-Latin family are required. No claim is made that a strategy near this defect threshold exists.

For general tables let A be the number of failed unordered hub pairs on the 56 alternating words, and F the corresponding number on the 2016 nontrivial perturbed words. A word with t all-miss hubs contributes binom(t,2) failures, which is at least (t-1)_+. Thus Z<=56+A and E<=F, and (3) yields

    D + F + 2A >= 224 + C + U0 + M + O.                        (5)

In particular an all-high-Latin family has at least 112 distinct failed pair-word obligations in these two disjoint strata, and at least 336 if there are no alternating all-miss incidences. If alternating words are merely covered in the pair sense, A=0 and there are at least 224 distinct failures. A14's separate opposite-centre bound and four-Latin-endpoint-site exclusion still apply, but its aggregate numerical bound is superseded.

At hypothetical equality D=224 in a winner, (4) forces Z=56, C=U0=M=O=0. Consequently each alternating word has exactly one losing hub, every mask is empty/singleton/opposite double, every selected off-diagonal endpoint target is attained at least once, all four local sets P,R,A,K are pairwise disjoint, no insensitive line has endpoint excess, and each of the 2016 nontrivial perturbed words has exactly one losing hub (all capacity inequalities tight). This isolates an exact restrictive boundary case, not a proof of its infeasibility.

## Evidence and remaining work

The proof is direct finite combinatorics. Lean 4.36.0-rc2 with warningAsError=true checks eight named declarations: the three 64-mask claims depend on propext only; half_bound, aggregate_masks, global_bound, winning_bound on propext and Quot.sound; threshold_equality also Classical.choice. No sorry or nonstandard axioms. The table-to-line incidence bridge is analytic, not fully formalized. [Exact diagnostic](../sims/w6_altline112.py) independently enumerates the 2016 perturbed words, checks every line's literal miss predicates, row/column counts, mask correction, exact identity and pair-failure inequalities in 40 seeded legal families (Latin, near-Latin, single-hit diagonal Latin, random). Diagnostics are not an exhaustive decision over all strategies.

Next: exploit the strengthened slack identity in a projected or unrestricted solver; target nonalternating boundary words to force further excess or exclude the D=224 equality case. Unrestricted W6/q8 remains open; no new original-problem count or novelty clearance.
