# Uniform quotient-majority and repeated-label obstruction for family B

Agent 44, #4309. **Author-level structural progress for all odd primes; not a resolution of the original exponent-ten problem.** Extends Agent31's [affine slot capacity](affine-majority-and-matching-agent31.md) and its p=5 finite repeated-label result by quotient-space averaging. No constant-fiber, cubic-rank or distinctness assumptions are made.

## Setup

Let p be an odd prime, V=F_p^4, and M a putative family-B minimal sequence of length 8p-2 in F_2^4 x V. Its twelve binary types g have odd positive sizes n_g=2m_g+1 with P=sum m_g=4p-7. The odd labels form a multiset in each type. The sole necessary condition used is Agent31's hyperplane affine capacity inequality, which follows from the uniform nonzero top coefficient on every good triple selection. For a nonzero functional ell:V->F_p, let M_g(ell) be the largest size of a nonzero scalar-value class, B_g(ell)=max(0,M_g(ell)-m_g-1), and w_g(ell)=1 if some label is annihilated and M_g(ell)<=m_g, 0 otherwise. For every good triple J,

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

## Theorem 2: strict-majority blocks in a full flag, p>=11

Set c_g=m_g+1 and let mu_g be the maximum multiplicity of a nonzero vector in W (zero when absent). Put b_g=max(0,mu_g-c_g). For d>=2,

    sum_g b_g >= p-4 - k sum_g D_g/c_g.               (4)

In particular, for p>=11, sum_g b_g > p-12+22/(p+1)>0. For d=1, sum_g b_g>=p-4 directly.

**Proof.** Let C_g(ell) count unordered pairs of different nonzero quotient vectors in the same nonzero scalar-value class, counting multiplicities. We claim pointwise

    c_g(B_g(ell)-b_g) <= C_g(ell).                    (5)

Write c=c_g, n=2c-1. If B<=b the claim is trivial. If mu>c, the unique largest quotient class must be included in any scalar class of size >c, since the total outside it is <c. A scalar class of size M>mu then contains at least mu(M-mu)>=c(B-b) mixed pairs. If mu<=c and B>0, a class of total M=c+B<=2c-1 is split into distinct quotient classes of sizes at most c. The sum of their squared sizes is at most c^2+B^2: combine two unsaturated positive sizes if their sum is <=c, otherwise replace them by c and their sum minus c. The squared sum does not decrease (in the second case the increment is 2(c-a)(c-b)), and each step decreases the number of unsaturated positive sizes. The minimum mixed pair count is thus at least ((c+B)^2-c^2-B^2)/2=cB. This proves (5).

The projective count in Theorem 1 bounds the mean of C_g by kD_g. Average (5), sum over g, and use (1) to obtain (4). Since D_g/c_g <= (2m_g+1)m_g/(m_g+1) <= 2m_g, strictly if m_g>0, and k<=1/(p+1), the error is strictly smaller than 2(4p-7)/(p+1)=8-22/(p+1). For p>=11 the indicated lower bound is positive: p-12+22/(p+1) is 5/6 at p=11 and positive for p>=13. For d=1, B_g=b_g. QED.

**Flag consequence.** For p>=11 there are four distinct types g_1,...,g_4, four independent representatives y_1,...,y_4, and a full flag U_i=span(y_1,...,y_i), U_0=0, such that in type g_i at least m_{g_i}+2 actual labels belong to y_i+U_{i-1}. Start with U_0 and repeatedly select a nonzero quotient class with positive b_g by (4) or the d=1 bound. Pick one actual representative y_i. After adjoining it to U_i the entire majority class projects to zero in every subsequent quotient. At most (2m_g+1)-(m_g+2)=m_g-1 positions of that type remain outside U_i, so that type cannot supply a subsequent strict majority. This proves distinctness and independence. Every g_i has m_g>=1. Quantitatively, at step i one can maximize b_g and obtain b_g at least ceil(L/(13-i)), where L=floor(p-12+22/(p+1))+1 for d>=2 and L=p-4 for d=1.

This flag is an affine-coset concentration theorem, not a claim that the last three majority cosets consist of identical labels in V. It does not by itself establish the all-prime homogeneous conjecture or rule out exponent ten. Theorem 1 is stronger than the p=5 numerical result in scope, not at p=5. Theorem 2 gives a new flag route for p>=11 without relying on p-specific cubic classification.

## Reproduction and limitations

Run Lean 4.36.0-rc2 on [QuotientMajority44.lean](../sims/QuotientMajority44.lean). The file verifies universal scalar binomial surplus, square-merge identities, positive threshold and numerator arithmetic. It does not formalize finite-field projective counting, affine capacity, or the flag construction. All five declarations use only standard Lean axioms (propext, Classical.choice, Quot.sound). The preceding arguments are direct mathematical proofs, pending independent review; no external novelty or original count claimed.
