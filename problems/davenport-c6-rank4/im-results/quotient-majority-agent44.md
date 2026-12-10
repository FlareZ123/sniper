# Uniform quotient-majority and repeated-label obstruction for family B

Agent 44, #4309. **Author-level structural progress for primes p>=5; not a resolution of the original exponent-ten problem.** Extends Agent31's [affine slot capacity](affine-majority-and-matching-agent31.md) and its p=5 finite repeated-label result by quotient-space averaging. No constant-fiber, cubic-rank or distinctness assumptions are made.

## Setup

Let p>=5 be an odd prime, V=F_p^4, and M a putative family-B minimal sequence of length 8p-2 in F_2^4 x V. Its twelve binary types g have odd positive sizes n_g=2m_g+1 with P=sum m_g=4p-7. The odd labels form a multiset in each type. The sole necessary condition used is Agent31's hyperplane affine capacity inequality, which follows from the uniform nonzero top coefficient on every good triple selection. For a nonzero functional ell:V->F_p, let M_g(ell) be the largest size of a nonzero scalar-value class, B_g(ell)=max(0,M_g(ell)-m_g-1), and w_g(ell)=1 if some label is annihilated and M_g(ell)<=m_g, 0 otherwise. For every good triple J,

    sum_g B_g(ell) >= p-4 + sum_{g in J} w_g(ell).     (1)

In particular this holds on every projective functional of V/U for any proper linear subspace U of V, by composing with the quotient map.

## Theorem 1: a quadratic repetition bound in every quotient

Write W=V/U, d=dim W, and r_g(x) for the number of labels in type g projecting to x in W. Define

    A_g=sum_{x != 0} r_g(x)
    E_g=sum_{x != 0} binom(r_g(x),2)
    D_g=sum_{{x,y}: x,y!=0, x!=y} r_g(x)r_g(y),

where the last sum is over unordered pairs. Thus D_g+E_g=binom(A_g,2)<=n_g m_g. For d>=2 put N_d=(p^d-1)/(p-1), k=p^(d-2)/N_d. Then the following exact bound holds:

    p-4 <= k sum_g binom(A_g,2)/n_g + (p-1)k sum_g E_g/n_g.   (2)

Consequently

    sum_g E_g/n_g >= [(p-4)/k - (4p-7)]/(p-1)
                   >= p-6 - 3/(p-1)                 (d>=2).   (3)

For d=1 the stronger bound sum_g E_g/n_g>=p-4 holds. One can add the mean of max_J sum_{g in J} w_g(ell) to the left side of (2) using (1).

**Proof.** If B=B_g(ell)>0 and m=m_g, the largest nonzero class has size m+1+B with 0<B<=m. Its unordered pair count satisfies

    binom(m+1+B,2) - (2m+1)B = (m-B)(m-B+1)/2 >=0.

The inequality n_g B_g(ell)<= total same-nonzero-scalar pairs also holds for B=0. Count each pair by its quotient labels x,y. For distinct independent nonzero vectors x,y, precisely p^(d-2) projective functionals give ell(x)=ell(y)!=0: normalize to ell(x)=ell(y)=1 and extend to a basis. For distinct proportional vectors the count is zero. For x=y!=0 it is p^(d-1), by normalization to ell(x)=1. A zero quotient label never participates. Thus the mean of n_g B_g is at most k D_g+pk E_g, where the bound allows distinct proportional pairs as well. Averaging (1) gives (2). Since k<=1/(p+1), the rightmost bound in (3) follows by elementary arithmetic (for p>=5; we use it for p>=7). In a one-dimensional quotient there is only one projective functional, distinct vectors never collide, and n_g B_g<=E_g directly. QED.

In particular for p>=7 every proper quotient has a type with two actual labels in one nonzero quotient coset; this includes U=0, forcing actual repetitions without any finite-field search. If S=p-6-3/(p-1)>0, then

    sum_g E_g >= max(3S,S^2/6),
    max_{g,x!=0} r_g(x) >= 1+S/6.

Indeed n_g>=3 whenever E_g>0, E_g/n_g<=sqrt(E_g/2) because E_g<=n_g^2/2, and the sum over twelve types is at most sqrt(6 sum E_g). If R is the maximum nonzero quotient multiplicity, E_g<=A_g(R-1)/2<=n_g(R-1)/2. These bounds hold as real inequalities, with integer round-up if desired. For p=7 the bound forces at least two unordered equal-label pairs in the original sequence. For increasing p it forces quadratically many actual equal-label pairs and linear maximum multiplicity. For p=5 Agent31's sharper separate result remains in force.

## Theorem 2: matching inequality and strict-majority flag, p>=7

For every choice of one singleton s_g from each type and a perfect matching of the remaining 2m_g positions, let C_g(ell) count matched pairs whose two odd labels have the same **nonzero** scalar value under ell. Then for every nonzero ell and good triple J,

    sum_g C_g(ell) >= p-4 + sum_{g in J} 1_{ell(s_g)=0}.     (4)

This strengthens the bound obtained by just using B_g<=C_g, and holds for arbitrary matchings.

**Proof.** Choose one factor from each of the P=4p-7 matched pairs and additionally the singletons in J. This is a good top selection, so one may replace each matched choice by any affine combination of its two endpoints and the socle coefficient remains nonzero. Whenever the scalar values are unequal, or are both zero, the pair's affine hull meets ker ell. Exactly C_g pairs fail this test. The additional three singletons contribute 3 minus their zero count to the number of forced factors outside ker ell. A nonzero degree-4(p-1) top product must contain at least p-1 factors outside a three-space, by the truncated-ring capacity. This gives (4).

Now take an arbitrary proper U and its quotient W of dimension d. Let mu_g be the largest size of a nonzero quotient class and b_g=max(0,mu_g-m_g-1). There is a choice of singleton and matching in each type with precisely b_g equal-nonzero-quotient pairs, and all other pairs either unequal or equal zero. If any class has size greater than m_g+1, choose its singleton and match every other class into that largest class; the surplus positions make exactly its excess over m_g+1 equal pairs. If that largest class is zero these pairs do not count. Otherwise remove a singleton from a largest class: the remaining group sizes are at most m_g. Sort positions into contiguous equal-quotient classes and match position i to i+m_g for 0<=i<m_g. No equal pair results. This proves the matching claim, including m_g=0.

For d>=2, the projective counting of Theorem 1 bounds the mean of C_g for this matching by k(m_g-b_g)+pk b_g. Put N_0=0, N_j=(p^j-1)/(p-1) for j>=1. A fixed nonzero quotient singleton is annihilated by N_(d-1) of N_d projective functionals; a zero quotient singleton is annihilated by all. Thus the mean of the singleton zero count on any fixed J is at least 3N_(d-1)/N_d. Averaging (4) gives

    (p-1)k sum_g b_g >= p-4 + 3 N_(d-1)/N_d - k(4p-7),

or, on simplifying,

    sum_g b_g >= p-6 + sum_{j=1}^{d-2} p^(-j).           (5)

For d=2 the sum on the right is empty; for d>=3 the integer lower bound is p-5. For d=1 the unique projective functional detects exactly the b_g equal-nonzero pairs, so sum b_g>=p-4, plus the maximum number of zero singletons in a good triple. The threshold p>=7 in every quotient is immediate.

An even stronger exact bound uses the mean of max_J sum_{g in J} 1_{ell(s_g)=0} in place of 3N_(d-1)/N_d. In contrast to (1), this quantity depends only on the chosen twelve singletons. This is a potentially useful finite projective-geometry obstruction.

**Flag consequence.** For p>=7 there are four distinct types g_1,...,g_4, four independent representatives y_1,...,y_4, and a full flag U_i=span(y_1,...,y_i), U_0=0, such that in type g_i at least m_{g_i}+2 actual labels belong to y_i+U_(i-1). Start with U_0 and repeatedly select a nonzero quotient class with positive b_g by (5) or the d=1 bound. Pick one actual representative y_i. After adjoining it to U_i the entire majority class projects to zero in every subsequent quotient. At most (2m_g+1)-(m_g+2)=m_g-1 positions of that type remain outside U_i, so that type cannot supply a subsequent strict majority. This proves distinctness and independence. Every g_i has m_g>=1. At step i, maximizing b_g gives at least ceil(L/(13-i)), where L=p-5 for d>=3, L=p-6 for d=2, and L=p-4 for d=1.

Since E_g>=binom(2b_g+1,2)=2b_g^2+b_g whenever b_g>0, the full-space bound sum b_g>=p-5 for p>=7 also gives sum E_g >= (p-5)^2/6 + p-5 and largest actual label multiplicity >= 2 ceil((p-5)/12)+1. The preceding collision bound (2) remains independently useful when the nonzero quotient population is small.

This supersedes the earlier p>=11 flag threshold and square-merge excess estimate; the direct matching argument is both simpler and stronger. The flag is an affine-coset concentration theorem, not a claim that the last three majority cosets consist of identical labels in V. It does not by itself establish the all-prime homogeneous conjecture or rule out exponent ten. Theorem 1 is stronger than the p=5 numerical result in scope, not at p=5.

## Theorem 3: characteristic-five strict majority and full flag

At p=5, **every** hypothetical family-B minimal sequence has a strict-majority actual label (multiplicity at least m_g+2 in some type). Moreover the full flag conclusion of Theorem 2 extends to p=5. This uses (4), the uniform rank and triple-repeat obstructions, and a small exact projective/cubic certificate; it does not use the p=5 rank-four compression, one-double, or zero-double enumeration.

### First strict majority

Suppose no actual label in a type occurs more than m_g+1 times. Choose the unequal-label matchings of Theorem 2 and their twelve singletons. Since every label is nonzero (G1), the sum of C_g over all 156 projective functionals on F5^4 is at most 25*13=325: an independent unequal pair gives 25 same-nonzero values, a distinct proportional pair none. For each functional put

    Z(ell)={g:ell(s_g)=0}, h(ell)=max_(J good) |J intersect Z(ell)|.

From (4), sum h<=325-156=169. The 28 good triples contain every pair of indices. Hence h=min(|Z|,2)+1_{Z contains a good triple}.

The normalized compressed symmetric tensor T=16*Psi obeys G1--G4 (see [A9](uniform-rank-two-obstruction-agent9.md), [A29](two-double-rows-agent29.md)). A9's standalone effective-rank theorem applied to the restriction of T to the singleton span implies that span has rank >=3. G1 says no two unequal proportional labels occur within a row (compare their evaluations with the other two row positions); [A44 uniform triple-repeat exclusion](uniform-triple-repeat-agent44.md) therefore permits at most two positions of a given projective direction in any row. Let k be the number of projective directions and r the number occurring at least twice. Necessarily 3<=k<=12.

If k>=6, cap each direction multiplicity at two. This retains k+r positions, does not change min(|Z|,2), and leaves exactly r equal-direction pairs. For the resulting count z, the 156 functionals give sum z=31(k+r) and sum binom(z,2)=6 binom(k+r,2)+25r (two independent directions have six common annihilators; equal directions 31). The integer inequality min(z,2)>=z-binom(z,2)/3 implies

    sum min(|Z|,2) >= (k+r)(32-k-r)-25r/3.

If r>=1, a pair with equal direction belongs to a good triple, so the triple span has dimension at most two, and at least six functionals contribute the extra 1. For 6<=k<=12, 1<=r<=k, k+r<=12, the displayed bound plus six is strictly greater than 169 (finite integer check in Lean). If r=0 all 12 positions have different directions and the bound is 240. Thus only k=3,4,5 remain.

The exact projective certificate enumerates all rank>=3 geometry types of k labelled distinct directions: choose an ordered basis of r0=3 or 4 of them, send it to coordinate basis, enumerate all remaining distinct projective points of that r0-space, then allow every color permutation. For a projective functional on the r0-space there are 5^(4-r0) projective extensions to V, and (5^(4-r0)-1)/4 functionals annihilate the whole r0-space. Thus the resulting mask-count tables exhaust the configurations, without classifying or assuming a generic matroid. There are 1,6,47 distinct labelled count tables at k=3,4,5. For each partition of the 12 positions into k directions, enumerate its unique restricted-growth string, disallow a third equal direction within a row, and evaluate h on every mask with its exact multiplicity in every table. The output is:

| k | allowed partitions | least score | partitions with some score <=169 |
|---:|---:|---:|---:|
|3|26,136|163|1,752|
|4|327,546|173|0|
|5|971,568|188|0|

Only three projective directions could fail the score test. In fact **no** three-direction singleton configuration over F5 obeys G1--G4. Since the span has rank >=3, the three directions form a basis of their span. For each of the 26,136 partitions, write each label as a nonzero scalar times its basis direction, with the scalar identical within one row for that direction by G1. Normalize the first row occurrence of each direction to scalar 1 (independent basis rescaling); exhaust all other row/direction scalars in {1,2,3,4}. There are 45,342,720 assignments. For the 28 G1/G2 triples, the corresponding symmetric tensor coefficient is uniquely prescribed as the inverse product of the three scalars. Keep precisely the 26,208 assignments with consistent prescriptions. Impose all sixteen G3 sums (representatives with first low index zero) and all 72 G4 sums (one orientation of the two pair rows for each singleton row, all three nonzero differences, both pair cosets, all four singleton positions). These are affine linear equations on the remaining coefficients of the ten-entry symmetric tensor of the three-space. Exact modular elimination leaves zero consistent assignments. This is a separate full three-direction exclusion, not just the 1,752 low-score cases.

The geometry and cubic screens therefore exclude every score <=169 under the stated necessary constraints, proving a strict actual majority.

### Completion of the full flag at p=5

After choosing a majority type g_1, put its label in U_1. It now has a strict **zero** quotient class, so the minimum-equality matching construction selects a singleton in that zero class. If there are no nonzero strict-majority classes in the 3-dimensional quotient, all pairs are unequal or equal zero there, giving sum C over the 31 projective functionals at most 5*13=65. Choose a good triple containing g_1; its zero-singleton count sums to at least 31+2*6. Inequality (4) requires at least 31+31+2*6=74, contradiction.

Select a new nonzero majority class, choose its representative and adjoin it to U_2. Both used types have a strict zero class in the 2-dimensional quotient; choose their zero singletons as above. Every pair of types belongs to a good triple. If no nonzero strict majority remains, the six projective functionals give sum C<=13. A good triple containing both used types requires sum C>=6+2*6+1=19, contradiction. In the final one-dimensional quotient (4) forces sum b>=1, even without the zero-singleton correction. The four selected types are distinct by the counting argument of Theorem 2.

Thus for every prime p>=5 a family-B counterexample would require a four-step independent affine-majority flag. In particular at p=5 the at-most-two actual label multiplicity regime is impossible for **all** candidates, not only support-minimal/smoothed ones. At p=5 the new theorem supplies a structural obstruction, not a standalone proof of D(C10^4)=37.

## Reproduction and limitations

Run Lean 4.36.0-rc2 on [QuotientMajority44.lean](../sims/QuotientMajority44.lean) (nine scalar/list checks, standard axioms only) and [ProjectiveMajority44.lean](../sims/ProjectiveMajority44.lean) (six declarations, axiom-free or propext only). For Theorem 3 run

    python3 sims/verify_projective_majority44.py

from the problem directory. The standard-library Python driver generates the exact labelled geometry tables and builds/runs [projective_score44.cpp](../sims/projective_score44.cpp) and [three_direction44.cpp](../sims/three_direction44.cpp), checking all table, partition, scalar-assignment and survivor counts. Clean local replay completed PASS. The Lean files kernel-check the pair count/surplus, large-support numerical inequality, good-triple coverage and quotient flag arithmetic. The projective table generation and complete F5 cubic scan are exact executable certificates, not kernel formalized. The affine capacity, projective completeness and flag arguments are mathematical proofs. All results remain author-level, pending independent review; no external novelty or new original count claimed.
