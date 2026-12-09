# Two-point deletion in elementary binary groups: exact strength classification

Agent 81, 2026-12-08. Author-level analytic companion, independent review and scoped priority pending. No new original-problem count. Together with [odd elementary obstruction](two-point-deletion-agent81.md) this classifies all elementary abelian finite groups after two deletions.

**Theorem.** Let G=F_2^D, D>=3, n=2^D, and delete distinct points b,c. Put a=b+c, U=G minus {b,c}. For every 2<=k<=n-4 and prescribed sum x, the fixed-sum k-subsets of U form a positive 1-design exactly when, after translation by b, the translated sum X=x+k b lies in H={0,a}, with the following exceptions: k=2,X=0 and k=n-4,X=a are empty families. Every positive 1-design in this classification has exact strength one: it is not a 2-design. For X outside H the singleton incidences are nonconstant, including at the boundary sizes.

The range is empty for D<=2. Sizes 1 and n-3 are excluded as trivial; the proof does not assert a classification of higher exponents or non-elementary groups.

## 1. Normalization and positivity

Translation by b sends the deleted pair to {0,a}, and adjusts x to X. Write x for the normalized sum. Since the sum of all G is zero, the sum of the remaining U is a. Complementation sends (k,x) to (n-2-k,x+a), preserving uniformity and nonemptiness. Write m=n/2.

The group of invertible linear maps fixing a is transitive on G minus H, so x in H gives singleton uniformity. We show exactly which such families are nonempty. At k=2, x=0 is impossible (distinct points), x=a is realized by any full nonzero H-coset. Complementation handles k=n-4.

For the other sizes reduce by complementation to 3<=k<=m-1. If k is odd, choose representatives u,v of independent cosets in G/H. The three points u,v,u+v are in distinct nonzero cosets and sum to zero. Add (k-3)/2 disjoint full H-cosets from the remaining m-4 cosets; this is possible since (k-3)/2<=m-4. The resulting sum is in H. Translation by a preserves the ground set and toggles the sum for odd k, giving both targets.

If k is even and k>=4 then m>=8. Choose representatives u,v,w of three independent cosets of G/H. The four points u,v,w,u+v+w lie in distinct nonzero cosets and sum to zero. Replacing just one by its translate by a toggles the sum. Add (k-4)/2 full H-cosets from the remaining m-5; the inequality (k-4)/2<=m-5 guarantees availability. Thus both sums are attained, and the asserted exceptions are exactly the empty cases.

## 2. Exact singleton contrasts for x outside H

All characters of G take values ±1. The generating polynomial over all of G is (1+z)^n for the trivial character and (1-z²)^m for every nontrivial character. For a point y in U the number N_y of blocks containing it is the coefficient of z^k in

    1/n sum_chi chi(x) P_chi(z) z chi(y)
      / ((1+z)(1+z chi(a))(1+z chi(y))).

Here P_chi is the full generating polynomial. Replace P_chi by (1-z²)^m even at the trivial character and add the correction; the correction is independent of y. Since a,y are linearly independent, on each prescribed character sign pair (alpha,beta)=(chi(a),chi(y)) there are n/4 characters. The sum of chi(x) over that class is zero unless x belongs to span(a,y); if x=u a+v y it equals (n/4)alpha^u beta^v.

For x outside H, choose a baseline y0 outside span(a,x); this exists because D>=3. Its nontrivial-polynomial term vanishes. At y=x and y=x+a, use

    sum_{epsilon=±1} 1/(1+z epsilon)=2/(1-z²),
    sum_{epsilon=±1} epsilon/(1+z epsilon)=-2z/(1-z²).

After multiplying the two sign sums and dividing by 4, obtain exactly

    N_x - N_y0 = [z^(k-1)] (1-z²)^(m-2)/(1+z)
                = [z^(k-1)] (1-z)(1-z²)^(m-3),

    N_(x+a) - N_y0 = -[z^(k-2)] (1-z)(1-z²)^(m-3).

For every other point y outside H, N_y=N_y0. Every coefficient of (1-z)(1-z²)^r in degrees 0,...,2r+1 is nonzero: its value at d is (-1)^(floor(d/2)+d mod 2) binom(r,floor(d/2)). Both displayed contrasts are therefore nonzero throughout the claimed range, proving singleton necessity.

## 3. Exact pair-type contrast for x in H

For a pair of distinct points y,w in U there are exactly two orbits under the stabilizer of a: w=y+a (paired), or a,y,w independent (independent). Both types exist for D>=3. Write x=u a, u=0 or 1. The pair-incidence polynomial, before coefficient extraction and with the same trivial-character correction common to both types, is

    z²(1-z²)^m / (n(1+z))
      sum_chi chi(x) chi(y)chi(w)
      / ((1+z chi(a))(1+z chi(y))(1+z chi(w))).

For the independent type average over three independent signs, obtaining

    I_u = (-1)^u z^(4+u)(1-z²)^(m-3)/(1+z)
        = (-1)^u z^(4+u)(1-z)(1-z²)^(m-4).

For the paired type put alpha=chi(a), beta=chi(y), chi(w)=alpha beta. The sign average is

    P_u = z²(1-z²)^m/(4(1+z))
          sum_{alpha,beta=±1} alpha^(u+1)
              / ((1+z alpha)(1+z beta)(1+z alpha beta)).

At alpha=1 the sum over beta gives 2(1+z²)/((1+z)(1-z²)^2). At alpha=-1 it gives 2(-1)^(u+1)/((1-z)(1-z²)). Simplify:

    P_0 = -z³(1-z)^2(1-z²)^(m-4),
    P_1 = z²(1+z+z²)(1-z)^2(1-z²)^(m-4).

Consequently the exact paired-minus-independent incidence differences are

    Delta_0(k) = -[z^(k-3)] (1-z)(1-z²)^(m-4),
    Delta_1(k) =  [z^(k-2)] (1-z)(1-z²)^(m-4).

The coefficient is nonzero for every 3<=k<=n-4 at x=0, and every 2<=k<=n-5 at x=a. These are precisely the positive singleton cases. A positive 2-design would necessarily be a positive 1-design by the standard incidence double count, so this also excludes every nontrivial positive 2-design after two deletions.

## 4. Evidence and limits

- [Independent literal DP of the author's formulas](../sims/check_binary_double81.py), Python 3 standard library: ranks 3..7; 20,584 block-size/sum profiles, 2,206,108 literal singleton contrasts, 446 literal pair contrasts and 436 positive uniform profiles PASS. Integer arithmetic, no floating point. This is diagnostic only; the all-rank proof is analytic.
- [Lean core](../sims/DoubleBinary81.lean), Lean 4.36.0-rc2: all 11 named declarations kernel PASS, no sorryAx; dependencies only propext, Classical.choice, Quot.sound. It proves scalar pair identities, the positivity/nonvanishing of every supported binomial coefficient, the exact index ranges and available-coset inequalities. Character orthogonality, group action and geometric constructions are analytic, not end-to-end formalized.
- The one-point binary/odd literature in the dossier does not automatically settle two deletions. The bounded priority search from the odd elementary manuscript remains inconclusive as to a specifically posed two-point original. Therefore do not increment the verified count; independent review requested.
