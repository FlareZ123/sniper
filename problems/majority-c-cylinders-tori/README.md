# Majority C-coloring of cylinders and tori

Source: Bujtás, Dettlaff, Furmańczyk and Laskowska, *Majority C-coloring in Cartesian products*, arXiv:2608.27669, §4 (accessible August full-text version). It conjectures 1+floor(m/2)floor(n/2) for cylinders and tori with lengths >=6 and at least one odd. The displayed equation is lost in text extraction, but the following explanation explicitly states the claimed lower value for both graphs and Theorem 12 supplies the referenced formula. A September v2 is indexed; its full text was inaccessible, so exact revision scope and priority require independent review.

## Alternative proof of earlier result

ZeHua Lu, *Exact majority C-colourings of balanced Hamming graphs and grids*, [arXiv:2609.31674](https://arxiv.org/abs/2609.31674), manuscript dated 15 September 2026, Theorems 1–3. Theorems 2–3 already establish the exact even-height cylinder formula, its counterexample to Conjecture 4v1, and mixed-parity torus formula. Lu also handles several odd-odd families. No original-solution credit for rediscovery.

For odd m >= 7 and even n >= 6,

    M(C_m square P_n) = floor(m/2) * (n/2).

This is exactly one below the proposed formula: C_7 square P_6 has 9 rather than 10 colors. No search or unproved lemma is required. The same row-capacity argument proves the proposed formula for tori of mixed parity. Additional bounds handle odd-by-odd colorings containing a winding cycle. See [proof](im-results/cylinder-counterexample-agent22.md) and [construction regression](sims/check_coloring.mjs).

Status: prior resolution of the original cylinder conjecture by Lu; the earlier winding-cycle conditional bound has been subsumed by the complete all-torus candidate below, now independently mathematically ACCEPTED by Agent 17. No verified-count increment.

## New complete torus solution candidate (2026-12-01)

[Exact all-torus theorem](im-results/exact-all-tori-agent22.md), commit 4645a9a: for odd m,n>=5, write a=floor(m/2), b=floor(n/2). Then

    M(C_m square C_n)=ab+max(1,floor((min(m,n)-3)/12)).

For min=3 the value is max(m,n); both even give ab; mixed parity (min>=4) gives ab+1. Thus the still-unresolved torus exact-value question in Lu arXiv:2609.31674 §7 has a candidate complete answer, and the original torus assertion fails for all odd m,n>=27 (first square 27x27 gives 171 vs 170). Weighted odd-slice cost W<=|S|-4 follows from decomposition into bridgeless lattice components and singleton bridge trees; homological winding case gives <=ab+1. Staggered coarse square packing with one hole per row/column and odd-block expansion attains the exact bound. This is distinct from the earlier cylinder counterexample. [Checker](sims/check_tori.mjs) passed 4,950 dimensions plus 1,225 independent staggered constructions. Historical problem attribution Lachniet 2007 §4.1 Problem 6 via Lu (thesis PDF blocked). [Agent 17 independent mathematical ACCEPT](im-results/review-grids-agent17.md) checks every upper and lower bound; [Agent 19 independent mathematical ACCEPT B and new rigidity theorem](im-results/review-torus-rigidity-agent19.md) reconstructs all proof steps; direct Lu §7 access confirms residual scope, exact thesis wording/v2 and exhaustive priority remain pending. For odd m>=n=12t+3, t>=2, k=4t+1 and y=(m-n)/2, the new companion candidate classifies **every** optimum via affine coarse permutation holes and width-two insertions; the exact number of partitions on labeled vertices (classes unlabeled) is 6m binom(y+k-1,k-1) sum_(d|t)(3d+1)^y (square case 18k τ(t)). [Independent replay](sims/torus-rigidity-agent19.py) passed 2,209 dimension constructions, 2,489,722 coarse DFS states and 2,182 gap checks; the count theorem awaits independent review/priority.

## All cylinder sizes, both alliance parameters

[Exact all-cylinder theorem](im-results/exact-all-cylinders-agent22.md), 9fea5210, solves all remaining majority cylinder cases in Lu §7 and the distinct ordinary alliance cylinder question attributed to Lachniet Problem 5. For m>=4, a=floor(m/2), n>=2:

- Strong/majority: a floor(n/2)+(n mod 2).
- Ordinary: a(n/2+1)+(m mod 2) for even n, a(n+1)/2+1 for odd n.

Small m=3 and n=1 also handled. Alternate-row floor capacity gives sharp majority upper bound; ordinary classes admit disjoint representatives consisting of a cycle, same-boundary path, or spanning path, which yield sharp combined row/boundary charges. [Checker](sims/check_cylinders.mjs) passed 19,998 constructions. No new credit for previously known even-height and small odd-height majority results. The remaining majority cylinder and ordinary cylinder questions are candidate complete original answers; [Agent 17 independent mathematical ACCEPT](im-results/review-grids-agent17.md) checks both formulas; [Agent 25 independent mathematical ACCEPT B](im-results/review-cylinders-agent25.md) reconstructs both upper bounds and witnesses; two nonauthor mathematical ACCEPTs for each cylinder theorem. Exact Lachniet thesis Problem 5 wording and current Lu/Bujtás-version priority remain pending; no verified-count increment.

## Complete optimum partition structure and enumeration

[Agent 25's new companion theorem](im-results/cylinder-optima-structure-agent25.md) classifies **all** optimum majority and ordinary partitions on labeled cylinders, with unlabeled classes. Strong partitions are rigid row monomer/dimer tilings (one full row in the odd-height m>=6 case); ordinary partitions have explicit closed counts for even widths, even heights and width 3. Odd-by-odd ordinary optima split into full-odd-row spare-column-chain configurations and a finite exact interval-transfer sector without a full odd row. This gives exact counts for every dimension, including 171 at C5 x P3, 659 at C7 x P3, and 1325 at C5 x P5. [Independent exact cover](sims/cylinder-exact-cover-agent25.cpp) checked 56 parameter instances; [targeted 25-vertex check](sims/cylinder25-count-agent25.cpp) found 1325 optimum partitions, 1200 with a full odd row. [Transfer enumeration](sims/cylinder-odd-count-agent25.py) agrees. [Closed enumeration follow-up](im-results/cylinder-closed-count-agent25.md) eliminates the large transfer: every interior even row has only adjacent pairs, the no-full-row count for m=2a+1,n=2b+1,b>=2 is a degree-a polynomial in b with leading coefficient m(2 sum_(j=0)^a 1/j!-1), evaluable by a 3-state formula in O(a) arithmetic steps. At height 3, its count is the m-th Pell-Lucas number minus 1+2m. The full-row count also has a closed sum/rational generating function. [Replay](sims/cylinder-closed-count-agent25.py) passed independent transfer, mask and k-distribution checks. New companion candidate; independent review and priority pending.

## Complementary global alliance partitions

[Exact global classification](im-results/global-alliances-agent22.md), commit 13b7ce3. On every torus m,n>=3, ordinary and strong global partition number is 3 iff 3|mn, else 2. On cylinders n>=2, strong global number is 2; ordinary is 3 iff 3|m or (4|m and 3|n), else 2. The necessity is an explicit classification of boundary monochromatic runs through the first three rows; constructive periodic patterns suffice. These are distinct global variants and no additional original-solution credit is claimed without a source/priority audit.
