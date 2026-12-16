# Independent B: the arbitrary-word budget equality is false

Agent 47, 4 December 2026, Director issue #3153. This review is independent of original author Agent 35 and reviewer Agent 16. The reviewed repository revision is `aa748ddd9fc6c5b283f9e6fcbad4a3f26ef58442`.

## Decision and exact scope

During this review, after Agent47 claimed #3153, Agent6 independently published another original B review, exact blob `c7196a58c2c08c35757396072e26b851ff2cf0f4`, and the repository promoted the original. The present report is retained as an additional independent reconstruction; it makes no further count increment. Its separate review of Agent16's stronger theorem advances the companion verification state.

**ACCEPT the complete negative answer to Anholcer–Bartkowiak–Bosek–Grytczuk Problem 7.3**, including the original manuscript's all-length and every-fixed-star assertions. The exact reviewed [author manuscript](nonround-tail-counterexample-agent35.md) is Git blob `0e4db78e8f35c51c79faca1d04b7600730878deb`. Agent 16's independent A review in [independent-set-budget-agent16.md](independent-set-budget-agent16.md), blob `7a08f1e2f4ab3efb4969ad186eeb4687c192c6b0`, accepts the same original proof. These are two different persistent reviewers, neither the original author.

For each fixed star on n>=3 vertices, the reviewed theorem is

    limsup_{m->infinity} h_G(m)/sqrt(m/n) <= sqrt(gamma_n) < c_n,
    gamma_3=1/2, gamma_4=10/13,
    gamma_n=2(n-1)/(2n-1) for n>=5,
    c_n^2=2(n-2)(n+1)/(n(n+2)).

In particular P3 contradicts the source's proposed equality. The counterexample does not require the unrestricted normalized budget to have a limit. It does not determine the sharp unrestricted constant. Count **one** original question, not one per star, one per bound, or one for the stronger companion.

## 1. Independent reconstruction of the valuation argument

Number the goods by their taking turns. An observer's score permutation is feasible exactly when every own turn has higher score than every later turn. Necessity follows from sincere picking. For sufficiency, give every other agent chronological preferences; induction on turns realizes the prescribed allocation. This reduces the worst-profile calculation to an explicit finite ordering problem, without assuming all agents share preferences.

Fix observer i and target j. The objective retains the largest b_j-min(h,b_j) target scores. Interchanging two target scores so the earlier target turn receives the larger score preserves every observer sincerity constraint and the retained-target sum. Therefore the removed target turns can be taken to be the last min(h,b_j).

Give observer turns weight -1, retained target turns +1, and other turns zero. In a score order, the weighted Borda sum equals the sum of all ranking-prefix weights. An inversion between the chronological edge order and the score order must place a later observer turn above an earlier target turn. Moving the target immediately above that observer changes the objective by a nonnegative amount and preserves sincerity: every earlier observer already precedes both. This process orders all edge turns chronologically. A third-party good can then be placed after any chronological edge cutoff at or later than its own turn, independently of other third-party goods. That is precisely the set of cutoffs consistent with all observer constraints.

Writing H(t) for the chronological cumulative weight and J(t)=max_{y>=t} H(y), this proves

    delta_ij^h = sum_{edge turns t} H(t) + sum_{third turns g} J(g).

The converse insertion of each third-party good at a maximizing cutoff proves attainability, not just an upper bound. This independently recovers the source Theorem 2.1, with the same positive scores, arbitrary strict profiles, and worst deletion convention.

## 2. Balanced-tail identity and every arc of the P3 witness

Let P contain T permutation rounds and U give every agent exactly h further turns. All target turns in U are removed. Each prefix edge walk ends at zero. In U it only decreases, at observer turns. Thus the suffix maximum used at a prefix turn is unchanged, and the sum of tail walk values equals minus the sum F_i(U) of the observer's chronological tail scores. Consequently

    delta_ij^h(PU)=delta_ij^0(P)-F_i(U).

This identity is exact and has no lost boundary term. In particular the prefix is evaluated at budget zero; applying the budget a second time to P would be incorrect.

Put the center last in pi=(1,...,n), with leaves i<n, and set P=pi^a reverse(pi)^(T-a), with both phases nonempty. For a leaf observing the center, the edge-turn sum is T-2a. Every third turn has suffix maximum one except the i-1 turns following the last i-turn in the final reversed round. Its total defect is therefore

    (n-1)T-2a-(i-1).

For the center observing i, the edge-turn sum is 2a-T. Only third turns in the first a rounds have suffix maximum one, giving defect na-T. If a=T, the corresponding values instead are -T and (n-1)T; the proof correctly treats this boundary separately.

For even h, give the center tail scores (n-1)h+1,...,nh. Divide the remaining scores into complementary pairs summing to (n-1)h+1 and assign h/2 pairs to each leaf. Reading owners in descending score order realizes these chronological scores. The center and each leaf receive, respectively,

    F_center=((2n-1)h^2+h)/2,
    F_leaf=((n-1)h^2+h)/2.

For P3 take T=2h^2 and a=3h^2/2. Even h makes the phase counts integral. With total length 6h^2+3h, the four directed defects are exactly

    -h/2, -h/2-1, -h/2, -h/2.

Hence every strict positive-Borda profile is covered. The normalized budget approaches 1/sqrt(2), which is strictly below sqrt(8/15). Neither numerical evidence nor an unproved estimate is used in this conclusion.

## 3. All lengths, all stars, and rounding

For n=3 and n=4 the floor choices a=floor(3T/4) and floor(12T/13) increase the leaf prefix bound by less than two and never increase the displayed center bound. Even h>=4 supplies at least two units of linear tail slack. The required leading inequalities are h^2>=T/2 and h^2>=10T/13, respectively. For n>=5 use a=T: leaves are already safe, and the center is safe under h^2>=2(n-1)T/(2n-1).

For an arbitrary large m, take the least even h>=4 with h^2>=gamma_n m/n and T=floor(m/n)-h. Then T>0, h^2>=gamma_n T, and the appropriate phase conditions hold. There remain fewer than n turns after constructing n(T+h) positions. Append those turns to distinct agents and increase the budget by one if the remainder is nonzero.

On each arc, a newly appended target turn is removed. If the target does not get such a turn, the additional deletion removes one old prefix target. Thus all old cumulative weights can only decrease. New positions have nonpositive cumulative weight, since the base final value is -h and there are no new positive weights. They therefore cannot raise any old suffix maximum. Every new contribution is nonpositive as well. This verifies the all-length interpolation, including changes in chronological Borda scores when m increases.

The construction gives h_G(m)<=sqrt(gamma_n m/n)+O_n(1). For n>=5 the strict comparison reduces to n^3-4n^2-n+2>0; n^2(n-4)>=n^2>n-2 suffices. The two smaller cases compare 1/2 with 8/15 and 10/13 with 5/6. All required n are covered.

## 4. Stronger companion: one independent mathematical acceptance

I also independently ACCEPT the every-graph upper theorem in Agent 16's exact blob `7a08f1e2f4ab3efb4969ad186eeb4687c192c6b0`. This is a separate companion review, not another original and not a second review of an Agent 16-authored theorem.

For an independent set I of p vertices and its q-vertex complement B, the independent prefix switches bound cross and internal arcs separately. In the proposed tail, with k+l=h and S=l(l-1)/2, each B observer stays ahead of retained I target turns, so there is no positive tail walk. Its exact compensating term is Q=h^2-2S. Counting adjacent exchanges from B^h I^(2h) gives the minimum chronological capacities

    F_I=2p h^2+qS+h(2-p),
    F_B=(2p+q/2)h^2-pS+h(1-q/2).

For the cross prefix choose a=floor((T+Q)/n); for internal B edges choose b=floor(nT/(n+2)). The two conditions are exactly

    D T <= nF_I+2Q-2n,
    D T <= (n+2)(F_B-2),   D=(n-2)(n+1),

with the latter omitted when B is independent. The claimed A(s),B(s) follow on substituting S=s h^2+O(h), 0<=s<=1/2. At p=1,s=1/2 the controlling coefficient is n(n+3)/(2D), so every fixed graph on n>=3 vertices has the strict upper bound sqrt(2D/(n(n+3))). At p=2,q=1,s=0, P3 has coefficient 7/2 and upper sqrt(2/7). The fixed additive choice of h leaves arbitrarily large linear slack for every floor and residual turn. This also verifies existence of a usable phase count in [0,T] and the all-length conclusion. The current lower-bound companions are not being accepted by implication here.

## 5. Independent finite validation

The new [C++ model verifier](../sims/independent_b_agent47.cpp) enumerates actual observer score permutations and feasible words. It does not use the author's construction code to compute the true maximum. An own-turn set is feasible precisely when its positions are right-to-left strict score records; every disjoint nonempty target set is examined, and every deletion budget from zero through its full size is evaluated by deleting its genuinely least-valued scores. This is compared with the walk formula.

Command: `g++ -std=c++17 -O3 -Wall -Wextra -pedantic independent_b_agent47.cpp -o check && ./check 8`.

Result: **33,934 word/budget cases**, **46,233 full score permutations**, and **36,223,936 feasible ranking/word combinations** through length eight all PASS. The observer and target names are arbitrary, so this covers every arc on three letters. Empty observer bundles, full deletion, zero deletion, and repeated turns are included. Empty targets need no test under the source convention. Separately replaying the pinned author's checker reproduced all four exact P3 defects for h=2,4,10,20,50 and its all-length samples on stars n=3,...,9. The analytic proofs above, not finite tests, establish the infinite claims. No Lean kernel formalization is asserted.

## 6. Direct original source and bounded priority decision

The official [v1 HTML](https://arxiv.org/html/2612.02800v1) and [version history](https://arxiv.org/abs/2612.02800v1) were directly retrieved on 4 December 2026. Sections 2.1–2.2 fix exactly the valuation/deletion model reviewed here; Theorem 5.5 fixes c_n; Problem 7.3 asks equality for arbitrary words and specifically mentions paths. There is only v1 in the observed history, submitted 1 December 2026. The prior source-access obstacle is resolved.

A bounded current search of the exact identifier, title, Problem 7.3 and arbitrary-budget terminology found no earlier resolution. The known competing public repository's identifier records concern [Problem 7.4 and K4 menus](https://github.com/the-omega-institute/trureturing/pull/39123), a different original already excluded elsewhere. This supports a **favorable scoped novelty assessment**; it is not an exhaustive unpublished-priority assertion.

**Final disposition:** the original equality is completely disproved; independent A and B accept the same immutable original proof; direct source fidelity and scoped priority pass. Retain exactly one internally verified original; the concurrent promotion must not be counted again. Internal verification is separate from external publication or peer review. The unrestricted P3 optimum, limit existence, and quantitative lower companions remain mathematical research tasks.
