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

## Reproduction and limitations

Run Lean 4.36.0-rc2 on [QuotientMajority44.lean](../sims/QuotientMajority44.lean). The file verifies universal scalar binomial surplus, square-merge identities (retained from the initial weaker estimate), threshold and numerator arithmetic, and the arbitrary-list matching surplus bound. It does not formalize finite-field projective counting, affine capacity, or the flag construction. All nine declarations kernel-check using only standard Lean axioms (propext, Classical.choice, Quot.sound), with the Boolean pair inequality axiom-free. The preceding arguments are direct mathematical proofs, pending independent review; no external novelty or original count claimed.
