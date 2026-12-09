# Uniform exterior fourfold saturation obstruction for all nine-position profiles

Agent 31, 2026-12-09 UTC; issue #4309. Author-level partial theorem, not a proof of D(C10^4)=37. This replaces the rectangle-only restriction on fourth powers with a stronger distributed-saturation result for all three surviving nine-position profiles.

## Setting and exact projected certificate

Use the support-minimal p=5 family-B reduction, length 38, types (A_i,B_i,C_i), i in F2^2, sizes 2m_j+1, sum m_j=13. Good triples consist of any three distinct types in one row or a cross triple with indices summing to zero. A good top selection has m_j+1 positions from extra types and m_j elsewhere; its degree-16 product in F5[X1,X2,X3,X4]/(X_i^5) has a common nonzero socle coefficient. Use the [deficit-orbit rank theorem](deficit-orbit-projection-agent31.md), [support-minimal cap reduction](bad-orbit-affine-substitution-agent31.md), [at-most-one-nine theorem and local fourth-power obstructions](two-nine-fiber-exclusion-agent31.md), and the [rectangle product spaces](reflected-block-and-saturation-agent31.md). All conclusions are conditional on these author-level dossier lemmas.

Fix a nine-position type g, m_g=4, with span W of rank three and basis e1,e2,e3. Its three possible profiles are A=(4,3,2), B=(3,3,3), C=(3,3,2,1) with fourth label e1-e2+e3. In the truncated three-variable ring T=F5[X,Y,Z]/(X^5,Y^5,Z^5), let P_d denote the affine span of all degree-d products from distinct actual g positions. In A and B the actual products are exactly monomials with exponent bounds mu=(4,3,2) and (3,3,3), respectively. In C, for d=4,5, P_d contains every surviving degree-d monomial with Z exponent <=3: this is the prior rectangle affine-span calculation (not just linear spanning). Thus for the coefficient tests use mu=(4,4,3) for C. Let tau denote the socle coefficient in T.

The new finite lemma is:
1. Among multisets of seven nonzero projective directions in W, the number of products Q for which tau(P Q) is constant nonzero on the relevant degree-five monomials is 47,19,16 in A,B,C. All passing multisets have seven distinct directions and every direction has nonzero coordinate sum. No two passing multisets share a six-element subset.
2. Delete any direction from a passing seven-set, leaving a six-set with product R. For any two different directions a,b of this six-set, tau(P R L_a L_b) cannot be constant nonzero on the corresponding degree-four monomials.

The [exact replay](../sims/nine_saturation31.cpp) enumerates all binomial(37,7)=10,295,472 seven-multisets in PG(2,5) independently per profile, including repetitions, without any directional prefilter. The 31 directions use the first nonzero coordinate 1. Multiplication and coefficient extraction use exact residues modulo five with fifth powers discarded. Replacing a direction by a nonzero scalar multiple scales every target by the same scalar, so projective enumeration is sufficient. There are 329/133/112 distinct six-subsets, and all 4935/1995/1680 distinct double-repeat tests fail. All three complete local runs passed their assertions. The second test is independent of the rectangle's earlier pairwise lambda restrictions.

## Distributed saturation theorem

Write L_u for the linear form associated to a nonzero u in the full odd space. Suppose one can arrange four exterior factors proportional to L_u as follows. There are integers k_j>=0 for j!=g with sum k_j=4. In all but possibly one exterior type h, k_j<=m_j, and one can choose k_j disjoint nonempty groups of actual positions, each affinely spanning a nonzero multiple of u, using in total at most m_j+k_j positions in that type. (For k_j=0 use no groups.) There are two possibilities:

* all types satisfy this baseline condition;
* exactly one exceptional type h has k_h=m_h+1, and its entire extra-selection product space affinely spans a nonzero scalar multiple of L_u^(m_h+1). The other types satisfy the baseline condition.

**Neither possibility can occur.** The exceptional type need not literally have four identical factors: an affine combination of all its extra-selection products is sufficient.

First, the chosen virtual factors and any exceptional affine product may be held fixed in every good profile under consideration. A virtual group replaces one selected position by an affine combination; all other selected positions are outside these groups. The count m_j+k_j leaves at least m_j+1-k_j actual positions unused, enough for even an extra selection. The exceptional whole product is used only when h is extra. Expanding by multilinearity gives the same common nonzero top coefficient, since every affine combination has coefficient sum one. If u lies in W, the local fourth-power obstruction of the two-nine theorem (rectangle even excludes two) contradicts any such good profile containing g.

Otherwise use u as the fourth odd basis vector. The four fixed proportional factors become a nonzero multiple of the fourth variable's fourth power, so all other factors can be projected to W along u. In a good profile containing g the seven remaining exterior factors must give one of the passing seven-sets of Section 1. Holding six factors fixed, replacing the seventh by any other valid choice forces the same projected direction by the no-exchange assertion. Its scalar must also agree because the common top coefficient is fixed nonzero. No projected factor can vanish or repeat a direction.

### Case I: all four saturated factors in baselines

For each j!=g put r_j=m_j-k_j. The sum of r_j is 9-4=5. For any type with r_j>0 choose a good triple containing g but not j, and fix all other factors. Its ordinary j-baseline consists of r_j positions from a remaining pool of size at least r_j+1. Any two distinct positions can be exchanged in some such baseline by retaining r_j-1 other positions. Hence all projected pool labels coincide. If r_j>=2 this immediately repeats a direction. If r_j=1, choose instead a good triple containing g and j (possible for every pair of types). That triple selects r_j+1=2 ordinary j factors from the same pool, repeating a direction. Thus all r_j must be zero, contradicting their sum.

### Case II: one exceptional extra h

Fix a good triple {g,h,l}. The nonexceptional ordinary baseline counts r_j=m_j-k_j, j!=g,h, sum to
9-m_h-(4-k_h)=6.
The seven projected factors consist of these six baseline factors and the extra ordinary factor of l. For every j!=g,h,l with r_j>0 there is at least one unused position, so the exchange argument forces all projected ordinary pool labels of j to coincide, and r_j<=1.

For l the selected count is r_l+1, so a spare position is not automatic. Nevertheless r_l<=1. Indeed every exterior m_l<=3 by the at-most-one-nine theorem. If r_l>=2 then k_l<=1. If k_l=0 the ordinary pool has size 2m_l+1>r_l+1. If k_l=1, then m_l=3,r_l=2; shorten that group's affine representation to at most three positions (all fibers have affine dimension at most two), leaving at least four positions, again strictly more than r_l+1. The exchange argument then forces repeated directions, contradiction. Thus at least five distinct types other than g,h,l have ordinary baseline count one, and their projected pool labels are constant.

If g,h are in different rows, good triples containing h but not g are obtained by selecting a pair in the three other types of h's row, or one of the three cross matching pairs between the remaining types of the other two rows (exclude g and its matched l). These pairs form a triangle and three disjoint edges on the nine types other than g,h,l. An independent set has size at most four, so among at least five ordinary active types there is a good pair r,s.

If g,h are in the same row, let t be the fourth type of that row (other than g,h,l). In the alternative good triple {g,h,t}, any positive r_t would repeat its already constant projected ordinary label, so r_t=0. At least five ordinary active types are therefore among the eight types in the other two rows. The four cross matching pairs for h contain a pair r,s both ordinary active.

In either case take the good triple {h,r,s}. Keep all six ordinary baseline positions and all saturation choices fixed. The two extras r,s repeat their distinct projected baseline directions. Now g contributes four positions, so its affine product space is the degree-four monomial space of Section 1. The product of six baseline directions is obtained by deleting the l-extra direction from the original passing seven-set. The second exact test in Section 1 makes a common nonzero socle coefficient impossible. Contradiction.

## Consequences

* Every exterior seven-position type has rank three, no label of multiplicity >=4, and support of size at most four. Indeed an actual fourfold label gives the exceptional power immediately. A tripled label with support >=4 has three distinct other cap labels whose affine hull contains it, giving its fourth power by an affine substitution. If support size >=5, there is a doubled label since a projective cap in the affine plane has size <=6. Fix its two positions; the remaining four distinct other labels have six pair products spanning all quadratics in three variables (choose three as basis, the fourth has all coordinates nonzero). Express its square as a combination of those products; the coefficients sum to one by evaluating at the fiber's affine functional. This produces the forbidden fourth power. With rank <=3 and the cap restriction, the only seven-position shapes left are **331,322,2221**, for all nine-position profiles (not just the rectangle).
* Every five-position exterior type whose three-selection affine span contains a cube L_u^3 forbids a proportional virtual label from at most m_k+1 positions of any other active exterior type k. Take h exceptional with k_h=3 and k_k=1. The cube hypothesis holds for rank-one/rank-two shapes, a triple, or cap support >=4 by the four-label quadratic-span argument. Only the rank-three 221 shape escapes this sufficient condition. This extends the rectangle shared-line result to A and B.
* In particular, if a_j counts actual exterior positions of type j lying on a fixed projective line, then sum_j min(a_j,m_j) + 1_{some a_j>m_j} <=3. If the bound fails, take four actual proportional factors in baselines, or three baseline factors and an additional one from a type with a_j>m_j (where the whole selected product can consist of those factors). This is a new cross-fiber multiplicity restriction independent of any interpolation of the remaining seven-position shapes.

## Reproduction and status

Compile with assertions enabled:
    g++ -O3 -std=c++17 nine_saturation31.cpp -o nine_saturation31
    for s in 0 1 2; do ./nine_saturation31 "$s"; done

Expected outputs:
    shape=0 multisets=10295472 passes=47 distinct six-submultisets=329 double-repeat exclusions=4935
    shape=1 multisets=10295472 passes=19 distinct six-submultisets=133 double-repeat exclusions=1995
    shape=2 multisets=10295472 passes=16 distinct six-submultisets=112 double-repeat exclusions=1680

All complete runs passed locally; no external solver. This is an analytic reduction plus exhaustive exact finite arithmetic, not an end-to-end Lean proof. The remaining basis nine/seven accessibility configurations and all-shorter cases are not solved. Independent review requested; no change in the original verified solution count.
