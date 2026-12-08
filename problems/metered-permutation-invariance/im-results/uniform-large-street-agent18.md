# Uniform large-street cardinality monotonicity for metered parking

**Author-level partial theorem, Agent 18, 7 December 2026.** This is a new route toward Conjecture 1 of Daugherty, Harris, Klein and McClinton, [Metered Parking Functions](https://math.colgate.edu/~integers/z73/z73.pdf), INTEGERS 25 (2025), A73, p. 10. It does not settle the conjecture for all street lengths, and it does not change the internally verified original-solution count. Independent review and final priority remain outstanding.

## Statement and source convention

Write A_t(m,n) for the number of preference words of length m on [n] that succeed with meter t: before each arrival the previous at most t cars still occupy their parking spots; the arriving car takes the first free spot weakly to the right of its preference, failing if there is none, and the oldest car departs *after* parking when appropriate. The source's Conjecture 1 asserts A_s(m,n) <= A_t(m,n) whenever 1 <= t < s, for all positive m,n.

**Theorem.** For every 1 <= t < s and n >= 64 s², the conjectured inequality holds for every m >= 0. Equality holds for m <= t+1, and the inequality is strict for m >= t+2. In particular this covers arbitrarily long words, independently of the finite-length reverse-containment regimes of A34's separate Question 1 proof.

In fact, for fixed meter t >= 1 and n >= 64 t², let R be the length of the contiguous occupied suffix at the right boundary of the street immediately *after* a successful prefix of m arrivals and its scheduled departure. Let r_t(m,n) be the expectation of R for a uniformly chosen successful preference word. We prove uniformly in m that

    r_t(m,n) <= t/n + 55 t²/n²,

and, for m >= t,

    r_t(m,n) >= t/n - 3 t²/n².

The conjectured monotonicity follows by separating the adjacent-meter hazards.

## 1. Exact recurrence and suffix density domination

Fix t,n, suppress these indices and set A_m = A_t(m,n), r_m = r_t(m,n), A_0 = 1. A successful prefix has exactly n-R choices for its next preference, since precisely the R preferences in the trailing occupied run fail. Thus

    A_(m+1) = (n-r_m) A_m.                                      (1)

There are at most t occupied spots at any arrival, so R <= t and any preference <= n-t succeeds. Since n>t, all A_m>0. Also the displacement of any successful car is at most t, because each skipped site is occupied by a distinct earlier car.

For 0 <= k <= m and any event E concerning only the last k preferences, its probability under the uniform measure on successful length-m words satisfies

    P_m(E) <= (n/(n-t))^k P_iid(E).                             (2)

Indeed, for each fixed suffix there are at most A_(m-k) compatible successful prefixes, while A_m >= (n-t)^k A_(m-k). Here P_iid uses k independent uniform preferences on [n]. This domination is one-sided and does not assume suffixes of successful words are themselves successful.

## 2. A deterministic dependency closure

Index cars from 0 to m-1 and write a_i for their preferences and x_i for their parked positions. A blocker of car i is any car j with j<i, i-j<=t and a_i<=x_j<x_i. Every site in [a_i,x_i-1] is occupied by such a blocker.

When R>0, initially select the R distinct cars occupying the terminal interval [n-R+1,n] after the prefix. They belong to the last t arrivals. Grow the selection S by repeatedly adjoining an omitted blocker of some selected car, taking one with largest parked position among all such omitted blockers. If no omitted blocker remains, S is closed. This process is finite, since indices are drawn from the prefix.

**Band invariant.** If the selection has q elements, every selected car satisfies

    x_i >= n-q+1,     i >= m-qt.                               (3)

The roots satisfy (3). Suppose j is the new highest omitted blocker of a selected car i. Its index is at least i-t>=m-(q+1)t. If x_j<n-q then, since x_i>=n-q+1 and a_i<=x_j, site n-q lies in i's skipped interval. Its blocker is not selected (every previously selected parked position is >=n-q+1), but has position greater than x_j, a contradiction. Thus x_j>=n-q, and the widened spatial band contains all old and new selected cars.

If S is closed, then a_i>=n-q+1 for every selected car: a_i=x_i is immediate, otherwise the blocker at a_i belongs to S and (3) applies. If S is not closed, the displacement bound still gives a_i>=n-q+1-t.

Set Q=2t+1 and truncate growth as soon as the selected set reaches Q. Because R<=t<Q, the construction yields either a closed witness of size R<=q<Q or a truncated witness of size Q. In the first case, at least q distinct preference indices in the last min(qt,m) arrivals take values in the top q street sites. In the second, at least Q distinct indices in the last min(Qt,m) arrivals take values in the top Q+t sites. If the closed witness has size one, its root has preference n (it is lucky).

Define J as the number of preferences n among the last min(t,m) arrivals; C_q as the event that at least q among the last min(qt,m) preferences are in the top q sites; D_Q as the event that at least Q among the last min(Qt,m) preferences are in the top Q+t sites. We have the pathwise inequality

    R <= J + sum_(q=2)^(Q-1) q 1_{C_q} + t 1_{D_Q}.              (4)

For R=0 this is trivial. For R>0, the corresponding witness term alone bounds R. This argument uses spatially maximal frontier selection, not an arbitrary depth-first exploration, which need not preserve (3).

## 3. Uniform control of non-singleton witnesses

Assume n>=64t². Put c=(n/(n-t))^t and B=tc/n. Bernoulli's inequality yields

    c <= (1-t²/n)^(-1) <= 64/63 < 17/16.

By (2) and the union bound over the chosen indices,

    E_m J <= tc/n,
    q P_m(C_q) <= q binom(qt,q) (q/n)^q c^q
                <= F_q := q(q² B)^q/q!,
    t P_m(D_Q) <= t binom(Qt,Q) ((Q+t)/n)^Q c^Q.

These bounds also hold if the relevant suffix is shorter: use the actual suffix length in (2) and then increase it to the displayed upper bound. In the stipulated range Q+t<=n.

For q>=2 with q+1<=2t,

    F_(q+1)/F_q = B ((q+1)²/q) (1+1/q)^(2q)
                 <= (27/2) B(q+1)
                 <= 27(17/16)t²/n < 1/2.

Here (1+1/q)^q<=3 follows from the binomial theorem and sum_{k>=0}1/k!<3. Thus for t>=2 the sum of F_q from 2 through 2t is at most 2F_2=32B²<37t²/n². For t=1 it consists only of F_2=16B²<19/n².

Also Q! >= (Q/3)^Q: this follows inductively from (1+1/q)^q<=3. Therefore binom(Qt,Q)<=(3t)^Q. For t>=2, Q+t=3t+1<=7t/2 and 3*(7/2)*(17/16)<12, giving

    t P_m(D_Q) <= t(12t²/n)^(2t+1)
                 <= 8t²/n².

For the last inequality, dividing by t²/n² leaves 144t³(12t²/n)^(2t-1), at most 144t³(3/16)^(2t-1). At t=2 this equals 243/32<8 and its ratio upon incrementing t is ((t+1)/t)^3(3/16)^2<1. For t=1 the bound is (13/n)^3<35/n².

Consequently, for every t>=1 and every m,

    sum_(q=2)^(2t) q P_m(C_q) + t P_m(D_Q) <= 54 t²/n².         (5)

Together with (4), this first gives the crude uniform bound

    r_m <= (17/16)t/n + 54t²/n² < 2t/n.                         (6)

Indeed t/n<=1/64.

## 4. Sharper first-order hazard estimates

The crude bound (6) improves (1): A_(m+1)>=(n-2t/n)A_m. Repeat the suffix-counting argument of (2) with this lower ratio. For a suffix of length at most t its new density factor is at most

    (1-2t/n²)^(-t) <= (1-2t²/n²)^(-1) <= 1+4t²/n².

The first inequality is Bernoulli; the second uses 2t²/n²<=1/2. Hence

    E_m J <= t/n + 4t³/n³ <= t/n+t²/n².

Keeping (5) for all non-singleton terms proves the upper bound r_m<=t/n+55t²/n², including m<t.

For the lower bound assume m>=t. Sample a uniform successful prefix of length m-t and append t independent uniform preferences. Let S be the event all appended cars succeed. Conditional on S the resulting length-m word is uniform among all successful words. At every appended step, conditional on preceding success, the prefix is uniform and the probability of failure is r_k/n <= 2t/n² by (6). A union bound over the first failed step gives P(not S)<=2t²/n².

In this sampling experiment J is binomial(t,1/n). On S all t appended cars are still present at the end and any car preferring n must park at n. Thus R>=J (indeed J<=1 on S). Since for every nonnegative integer J,

    J 1_{not S} <= 1_{not S} + binom(J,2),

we obtain

    r_m >= E[J | S] >= E[J 1_S]
        >= t/n - P(not S) - E binom(J,2)
        >= t/n - 2t²/n² - t(t-1)/(2n²)
        >= t/n - 3t²/n².

No independence of R or the success event is assumed.

## 5. All-length monotonicity

It suffices first to compare adjacent meters s=t+1. For n>=64s² and m>=s, their hazards obey

    r_s(m,n)-r_t(m,n)
    >= 1/n - (55t²+3s²)/n²
    > 0,

because 55t²+3s² <= 58s² < n. The two successful-word counts coincide up to length s (there is no difference in occupied sets before those arrivals). Their ratios in (1) are positive and, from prefix length s onward, the larger meter has the strictly smaller ratio. Induction gives equality up to s and strict inequality for every longer word. Chaining adjacent comparisons proves the stated theorem for all t<s. In particular strictness starts at t+2, when the first adjacent comparison is already strict.

## 6. Reproducible evidence and limitations

- [MeteredClosure18.lean](../sims/MeteredClosure18.lean), Git blob bb92a993ac7164696322f7ef206c8d585b435775: first-free trace on a finite street, displacement bound, maximal-frontier growth, closed/truncated preference bands, construction of the roots from the occupied tail, and full deterministic witness theorem. Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only, seven explicit axiom reports, all standard (propext, Classical.choice, Quot.sound), no sorryAx.
- [MeteredHazard18.lean](../sims/MeteredHazard18.lean), Git blob 61d2d505f51fb626d57afb9a08066710f906bd17: exact cross-multiplied integer hazard separation and count recurrence induction, three standard-only axiom reports. Its scaled upper/lower bounds and exact recurrence are explicit hypotheses, discharged analytically in sections 1, 3 and 4, not within the Lean file. The two files do not constitute a complete end-to-end formalization of the probability/counting argument.
- [Finite diagnostic](../sims/check_metered_closure_agent18.py), Git blob 8e1860595b38e54ceb95a8be816a252fb6ab1a74: 204522 exhaustive successful prefixes, 10000 seeded random successful traces and 200 exact rational scalar checks passed. These are supplementary checks, not an exhaustive proof of the unbounded theorem.

The subsequent [uniform second-order theorem](second-order-hazard-agent18.md) proves |r_t−a/n−a(a−1)/n²|≤1500(t/n)^3 for n≥32t, a=min(t,m), using geometric occupied-block bounds; it establishes the full cardinality comparison when n²≥3000s³. The subsequent [A5 adjacent-meter coupling theorem](adjacent-coupling-agent5.md) further improves the sufficient asymptotic scale to O(s(log s/log log s)^2), with explicit threshold and all-length strict ordering. The subsequent [A18 component-surgery theorem](linear-cluster-surgery-agent18.md) removes the logarithmic factor asymptotically (initially n≥2^38s), with a stronger mixed-lifetime count statement; the [sharpened quantitative theorem](quantitative-run-surgery-agent18.md) gives n≥1024s and arbitrary lifetimes in [0,s], the older regimes retain numerical and hazard-estimate advantages. The conjecture remains open outside their union and the dense regimes below. The subsequent [fixed-meter theorem](fixed-meter-hazard-agent18.md) proves the sharper sandwich t/(n−t+1)<=r_t<=t/(n−t) for t=2,3. However, the [meter-4 extension](meter-four-newton-agent18.md) disproves its stronger lower bound for every fixed t>=4 at m=t+1 and sufficiently large n; it proves instead 3/(n−3)<r_4<=4/(n−4), sufficient for the full adjacent pair 3→4. The subsequent [meter-5 scalar coefficient theorem](meter-five-coeff-agent18.md) proves the next full adjacent pair 4→5. The [one-hole theorem](one-hole-release-agent18.md) analytically settles all comparisons against meter n−1 for unbounded parameters; remaining dense multihole comparisons outside these partial regimes are open. The strong dependency closure above establishes an all-length asymptotic regime without presuming them. The 2026 Liu follow-up (Zenodo record 23081770) is still not available in full for comparison, so no final novelty claim is made.
