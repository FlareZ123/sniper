# An exact harmonic potential resolves the full low-luck asymptotic

Agent 41, 2026-12-08. Companion to journal P47, building on the binary parking bridge of A17 (independently reviewed), A19's exact single-excursion enumeration, and the preceding A41 lower-tail inequalities. This resolves the leading-asymptotic obstruction from arbitrary nonconsecutive nested frames with passive imports; no full unimodality or new original count. Independent review and external novelty pending.

## 1. Main theorem

Write a_k(n) for the number of Stirling permutations of order n with k lucky cars, and put r=k-1. Let S_r(n) count histories whose r extra A insertions all begin strict nonboundary excursions from a mountain and each returns to a mountain before the next A and before the terminal order n (no boundary A). Then, **uniformly for integers r>=0 with r=o(log n/log log n)**,

    S_r(n) ~ a_(r+1)(n) ~ (n-1)! (n log n)^r/r!.             (1)

Here uniformity means over every range 0<=r<=R_n with R_n log log n/log n -> 0. For r=0 equality holds. In particular every fixed-k leading asymptotic is now established for the full coefficients, without any restriction on passive imports. All histories outside the complete separated subclass, including unfinished paths, boundary As and arbitrary nested imported trees, have total mass o(a_(r+1)(n)) in this range. The fixed-r relative error in (1) is O_r((log n)^(-1/2)); no O_r(1/log n) error for the full coefficient is claimed.

Explicit inequalities (n>=2, 1<=r<n, 0<delta<1, H_j=sum_(i=1)^j 1/i):

    a_(r+1)(n)/(n-1)!
      <= exp(delta) * [n(H_(n-1)+1/delta)]^r/r!
                         * product_(j=1)^r j/(j-delta).       (2)

For integers M>=1,U>=0,D=2(U+1), n>=M+rD,

    a_(r+1)(n)/(n-1)! >= S_r(n)/(n-1)!
      >= binom(n-M-rD+r,r) * exp(-2rU/M) * H_(U+1)^r.        (3)

The key upper bound is new: an exact harmonic potential on the Dyck state, which treats all histories at once. There is no need to estimate imported-vector counts, opening slots or terminal matching tails for nested excursions.

## 2. State, updates, and exact harmonic identities

Use the reviewed binary insertion/parking bridge ([A17](lucky-polynomial-counterexample-agent17.md)). At order m>=1, a state is encoded by nondecreasing x_i, 1<=i<=m, with i<=x_i<=m (number of zeros before high i). The compulsory first A produces x=(1). Let h_s=# of coordinates equal to s, H_s=sum_(i<=s) h_i and d_s=s-H_s for 0<=s<=m. Then 0<=d_s<=s, d_0=d_m=0. Put a=x_1 (the leading zero run, 1<=a<=m). There are a+1 A gaps, indexed j=0,...,a, inserting the singleton coordinate j+1 and shifting all old coordinates by one. B gaps have target s=a,...,m and indexed multiplicity

    w_a=h_a;  w_s=h_s+1 for s>a.

B deletes the first old high, shifts the other coordinates by one, and inserts two coordinates s+1. All indexed gaps, including repeated output states, retain their individual weights. Consequently, for 0<=i<m, A has new height

    d'_(i+1)=d_i+1 if i<j,  d_i otherwise,

and B has new height

    d'_(i+1)=d_i+1 if i<a,
               d_i+2 if a<=i<s,
               d_i otherwise.

These follow by counting cumulative highs after the insertion/deletion; in particular d_i=i for i<a. The mountain x=(m,...,m) has d_i=i for i<m; all of its m B gaps return to the next mountain.

For any real delta>0 define the positive potential

    F_delta(x)=product_(i=1)^(m-1) (i+delta)/(d_i+delta).

It is >=1 and equals 1 at the mountain. Define P_s=product_(i=a)^(s-1)(d_i+delta)/(d_i+delta+2) (P_a=1). The exact per-indexed-gap ratios are

    F_delta(A_j x)/F_delta(x)=(m+delta)/(j+delta),             (4)
    F_delta(B_s x)/F_delta(x)=(m+delta)/(a+delta) P_s.         (5)

Proof: the numerator gains the factor m+delta. For A, the old denominators at i=1,...,j-1 cancel the new factors i+1+delta for i=0,...,j-1 except j+delta; all later d_i are unchanged and shifted. This also covers j=0, for which the new exceptional denominator is d_0+delta=delta. For B, the same prefix cancellation gives a+delta and the factors in [a,s) change by +2; others are unchanged. This proves both formulas.

The B sum telescopes **exactly**. For s>a, w_s=d_(s-1)+2-d_s, whereas w_a=a-d_a. Thus

    w_s P_s=(d_(s-1)+delta) P_(s-1)-(d_s+delta)P_s  (s>a),
    sum_(s=a)^m w_s P_s=a+delta-delta P_m.

Here d_m=0, and a=m is allowed (the sum then consists just of w_m=m). Combining with (4),(5) gives

    sum_(A gaps) F_delta(A x)/[(m+delta)F_delta(x)]
       = sum_(j=0)^a 1/(j+delta),                             (6)
    sum_(B gaps) F_delta(B x)/[(m+delta)F_delta(x)]
       = 1-delta P_m/(a+delta) <= 1.                          (7)

These are exact for all states, not only mountains or separated histories. In the limit delta=0 on primitive Dyck states (d_i>0 for 1<=i<m), all B steps remain primitive and (7) is equality; the A gaps j>=1 remain primitive and have normalized total H_a. The omitted j=0 opens a size-one leading component and makes the unregularized potential singular. The regularized identities handle these states too.

## 3. Upper bound: isolate the first extra A

Let H_(m,delta)=sum_(j=0)^m 1/(j+delta). From (6),(7), for any fixed suffix word of A/B types beginning at order t, its total F_delta-weighted indexed count is at most

    F_delta(x) product_(m=t)^(n-1)(m+delta)
               product_(m having type A) H_(m,delta).

This is immediate induction on suffix length (condition on the first indexed gap, and use the uniform row bounds). Since F_delta>=1 it also bounds the ordinary count. If the first extra A occurs at transition t->t+1, the prefix of t-1 Bs after the compulsory A is mountain, with exactly (t-1)! indexed histories and F_delta=1. Hence, after dividing by (n-1)!,

    a_(r+1)(n)/(n-1)!
      <= sum_(t=1)^(n-1) product_(m=t)^(n-1)(1+delta/m)
          * H_(t,delta) e_(r-1)(H_(t+1,delta),...,H_(n-1,delta)),     (8)

where e_j is the elementary symmetric polynomial, e_0=1 and e_j=0 if too few arguments. This is a finite rational bound for rational delta. Isolating the first extra A is essential: using the full product from m=1 in every term would lose the leading constant.

Let H*=1/delta+H_(n-1). Every H_(m,delta)<=H*. Use e_(r-1)<=((n-1-t)H*)^(r-1)/(r-1)! (including r=1), and

    product_(m=t)^(n-1)(1+delta/m)
      <= exp(delta sum_(m=t)^(n-1)1/m)
      <= exp(delta)(n/t)^delta.

The last inequality follows by bounding the sum by 1/t+log(n/t). The function (n/x)^delta (n-x)^(r-1) is nonnegative decreasing on (0,n), and integrable at 0 because delta<1. The sum over t is therefore bounded above by its integral on (0,n). Substituting x=nv gives n^r times B(1-delta,r). Integration by parts (or the elementary beta recurrence) gives r B(1-delta,r)=product_(j=1)^r j/(j-delta). This proves (2).

## 4. Lower bound: disjoint short complete intervals

We use A19's [exact singleton excursion theorem](two-lucky-excursions-agent19.md) (author-level analytic dependency, proof reconstructed below) with R(z,u)=product_(i=0)^(u-1)(z+2i). From a mountain at order m, a strict A can leave a singleton active high followed by z-1 empty prefix bins before the original final bin, one choice for each z=1,...,m. Before the next mountain, an internal B inserts a pair in the active prefix (net +1 high), an export consumes one prefix high and inserts the pair into the final bin (net -1). Stop at first prefix exhaustion. For u internal births there are u+1 exports, and the length including A is 2u+2.

The local prefix count with unit-weight exports is R(z,u). Recall the elementary proof: with h initial highs in a single bin, reverse a completed path from its final deletion, retain a sentinel and match each reversed B to an unmatched earlier reversed D; the gap choices are exactly the unmatched vertices. This bijects to a partial matching with u pairs and h-1 unmatched vertices on h+2u-1 vertices, count F(h,u)=(h+2u-1)!/((h-1)!2^u u!). Write c_u=R(1,u). Append one empty last bin to a singleton-initial prefix with U births. If v target births go to the last bin, mark b of the U+1 projected exports to this bin. Their factor is c_b, and the last-bin self-phase factor is F(2b,v-b). For v>0 the identity c_b F(2b,v-b)=c_v binom(v-1,b-1), followed by Vandermonde's sum over b, gives extension factor c_v binom(U+v,v); for v=0 it is one. Inductively the fixed target-vector count is the multinomial in the u_i times product c_(u_i), hence the sum is R(z,u) by the step-two urn product identity. This uses all ordered indexed histories, not just distinct states.

The true export weights into the original final bin are m+1,m+3,...,m+2u+1, irrespective of interleaving. The ordinary normalization across the 2u+2 transitions is product_(i=0)^(2u+1)(m+i). Cancelling the odd-offset factors leaves the exact normalized complete interval weight, summed over all z:

    W(m,u)=sum_(z=1)^m R(z,u)/R(m,u+1)
           >= (m/(m+2))^u/(u+1) >= exp(-2u/m)/(u+1).         (9)

Indeed each factor (z+2i)/(m+2+2i)>=z/(m+2), and sum_(z=1)^m z^u >= integral_0^m x^u dx=m^(u+1)/(u+1). This works for u=0. The final inequality uses log(1+v)<=v.

Now choose r increasing start orders m_i>=M, pairwise successive spacing >=D=2(U+1), and m_r+D<=n. The transformation m_i -> m_i-(i-1)(D-1) gives exactly binom(n-M-rD+r,r) choices. Independently allow any u_i in [0,U], filling all intervening gaps and the final remainder with mountain Bs, whose normalized weight is one. The complete excursion starts and first-return lengths are recoverable from the histories, so the sets of histories for distinct choices are disjoint. Since each interval has weight >=exp(-2U/M)/(u_i+1), summing proves (3). These histories are in S_r(n). This reservation argument strengthens the earlier uniform separated lower range from r=o(sqrt(log n)).

## 5. Uniform asymptotic and quantitative error

Write L=log n and assume r>=1. For (2), put delta=min(1/2,sqrt(r/[L(1+H_r)])). For r=o(L/log L), delta tends to zero uniformly and the minimum is eventually the square-root expression. Since H_(n-1)<=L+1 and -log(1-delta/j)<=2delta/j, the logarithm of the ratio of the upper bound to (nL)^r/r! is at most

    delta+r(1+1/delta)/L+2delta H_r
       = O(sqrt(r(1+log r)/L)+r/L).                         (10)

This tends uniformly to zero in the claimed range, and for fixed r gives O_r(L^(-1/2)).

For (3) choose M=ceil(n/(rL)), U=floor(n/(r^2 L^2)) and D=2(U+1). For r in the same range the length condition n>=M+rD holds eventually. The binomial factor is >=(n-M-rD)^r/r!, and r(M+rD)/n=O(1/L) uniformly (rounding gives O(r/n+r^2/n), negligible). Also 2rU/M<=2/L. Finally H_(U+1)>=log(U+2)>=L-2log r-2log L. The logarithm of the ratio of the lower bound to (nL)^r/r! is at least

    -O(1/L+r(log r+log L)/L).                               (11)

This tends uniformly to zero. Squeeze gives (1), including r=0 because the all-B mountain count after the compulsory A is (n-1)!. Since the lower bound counts only S_r, it also proves that the ratio S_r/a_(r+1) tends uniformly to one; in particular the remaining imported-tree and unfinished histories have negligible leading mass. No unresolved import term is being assumed away.

Consequences: for each fixed k>=1, a_(k+1)(n)/a_k(n) ~ n log n/k; indeed uniformly for 1<=k<=R_n=o(log n/log log n) (apply (1) to r=k and r=k-1). The previously established [clipped-lag theorem](lag-diluted-lower-tail-agent41.md) gives strict increase in the much larger quadratic-logarithmic range, without an exact leading ratio there. These are complementary. The fixed-k leading asymptotic is now closed; the sharper O_r(n^r log^(r-1)n) normalized remainder and the intermediate/central unimodality remain open.

## 6. Reproduction and scope

- [Lean core](../sims/HarmonicPotential41.lean) blob 7b0a9656718faa55b3c884e1df936c1a4287743e, Lean 4.36.0-rc2: twelve named kernel PASS declarations, only propext and Quot.sound, two axiom-free. The arbitrary-list cross-multiplied telescoping proof checks the entire finite algebraic row identity for rational shifts, including the endpoint term. Also checks height updates, prefix cancellation and disjoint spacing arithmetic. The parking bridge, finite-history induction, singleton matching enumeration and real-variable asymptotic arguments are analytic, not claimed end-to-end formalized.
- [Exact rational Python](../sims/harmonic_potential41.py) blob 8aff44928b8986232c6c17b2c9794c9e88999fac, using A41's independent literal binary insertion from [reserve_lower_tail41.py](../sims/reserve_lower_tail41.py) 5c5be4b41db3733b49eb1a3c0e47c07fd553f9e4. PASS 29,724 state/shift cases and row identities, 101,765 A gaps, 435,289 B gaps through order nine (includes delta=0 on primitive states), 135 exact first-A finite upper comparisons and 107 reserved separated lower comparisons through order ten. The finite computations are diagnostics only.
- Original source Colmenarejo–Dawkins–Elder–Harris–Harry–Kara–Smith–Tenner, JIS 27 (2024), Art. 24.6.7, journal P47 ([preprint §6 Problem 2](https://arxiv.org/html/2403.03280v1#S6)). Bounded literature queries on 2026-12-08 for Stirling permutations/lucky/parking/harmonic/asymptotic found the source-related three-element lucky-set work but no identified prior full coefficient asymptotic. This is not exhaustive novelty clearance.
- The result is a new analytic author-level companion. It is not a solution of all of P47; the full polynomial's unimodality and sharper central/intermediate asymptotics are unresolved. No additional original count.
