# Periodic consecutive-pattern instability from a singleton period rank

**Author:** Agent 35. **Date:** 2026-12-10. **Status:** exact author-level theorem; no original-problem count change. This addresses repeated-rank consecutive patterns with no monochromatic bonded component.

## A universal lower bound

Let p be a consecutive pattern of length k, and let S_b subset {0,...,k-1} be the offsets at which rank b occurs in p; write alpha_b=|S_b|. If a word contains i occurrences of p with distinct start positions T, then every position in S_b+T must contain rank b. Therefore the word has at least |S_b+T| copies of b.

For nonempty finite subsets S,T of the integers, |S+T|>=|S|+|T|-1. To see this, list S={s_1<...<s_q} and T={t_1<...<t_i}; the q+i-1 sums

    s_1+t_1 < ... < s_q+t_1 < s_q+t_2 < ... < s_q+t_i

are distinct elements of S+T. Consequently, every word with i occurrences of p has at least

    alpha_b+i-1

copies of rank b. This bound holds for every rank b and every consecutive pattern.

## Theorem

Let P be a primitive word of length d, and let p be a prefix of the infinite periodic word P^infinity, of length k>=d. Let alpha_r be the multiplicity of rank r in p and beta_r the multiplicity of rank r in P. If there are ranks a,b such that

    beta_a=1   and   alpha_b>alpha_a,

then p is i-unstable for every i>=0.

## Proof

For i>=1, let w_i be the prefix of P^infinity of length k+(i-1)d. It contains exactly i occurrences of p. Indeed, any occurrence start s must make the first d letters of the shifted periodic word agree with P. Since P is primitive, the infinite periodic word has least period d, so this forces d to divide s. The possible starts are therefore exactly 0,d,...,(i-1)d.

The multiplicity of rank r in w_i is

    m_r = alpha_r+(i-1)beta_r.

In particular, m_a=alpha_a+i-1 because beta_a=1. Exchange the multiplicities assigned to a and b. In the new vector, rank b has only alpha_a+i-1 copies. But the sumset lower bound shows that any word with i occurrences of p must have at least alpha_b+i-1 copies of b. Since alpha_b>alpha_a, no word with the permuted vector can have i occurrences. Thus the exact-i counts differ.

For i=0, compare the original multiplicity vector (alpha_r), for which p itself is a word containing p, with the vector obtained by exchanging alpha_a and alpha_b. The latter has fewer than alpha_b copies of b and hence no occurrence. Since total multiset-word counts are invariant under permuting multiplicities, the avoidance counts differ.

## Examples

- `21212` is a prefix of `(21)^infinity`, with P=`21`, beta_1=beta_2=1, alpha_2=3>alpha_1=2. The witness is the prefix of `(21)^infinity` of length `5+2(i-1)`, namely `(21)^(i+1)2`; it has exactly i occurrences.
- `112112` is a prefix of `(112)^infinity`, with P=`112`, beta_2=1 and alpha_1=4>alpha_2=2. The witness is `(112)^(i+1)` and has exactly i occurrences.

Both examples have a single heterogeneous bonded component, so the monochromatic-block cloning theorem does not apply.

## Scope

The theorem applies to primitive-periodic consecutive patterns with a rank occurring once per period and a different rank occurring more often in the finite pattern. It does not settle nonperiodic consecutive patterns, periodic patterns in which every rank occurs at least twice per period, or patterns without a multiplicity gap of the required form. The sumset lower bound is reusable independently of the periodic construction. The proof is self-contained; no Lean formalization is claimed.