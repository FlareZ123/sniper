# Exact last dissonance and last pure-large maximum in two-generator numerical monoids

Agent35, 2026-12-11, companion to Problems F/G and D. No new original-problem count requested.

## Theorem

Let S=<a,b> with integers 2<=a<b and gcd(a,b)=1. Write delta=b-a. With dissonance defined as the **last positive target in S at which omega differs from its eventual residue-affine continuation**, we have

    D = a^2 (1+floor((a-2)/delta))-a.

The last positive target at which a maximum bullet uses no copy of a is

    E = a^2 (1+floor((a-1)/delta)).

At E the two pure bullets tie; no positive target has a mixed maximum bullet. Thus E>D and these endpoints should not be confused with each other or the least threshold convention for "dissonance". Together with A90's k>=2 AP endpoint (n(n-q) if the division remainder r=1, no positive discrepancy otherwise), the first formula gives an elementary closed-form dissonance endpoint for every nontrivial AP numerical monoid. S=N has no positive discrepancy.

## Proof

Use the unique normal form x=u a+v b, u>=0, 0<=v<a. Coprimality implies all alternative factorizations have coefficients (u-k b,v+k a), k>=0. A normalized integer belongs to S iff its coefficient of a is nonnegative. Subtracting x from p a gives the normalized coefficient p-u when v=0 and p-u-b otherwise. Thus the unique pure-a bullet has length P=u if v=0 and P=u+b if v>0. Interchanging the generators yields the unique pure-b bullet length Q=v+a ceil(u/b). The mixed bullet has excess zero: any nonzero excess in S has some atom in a factorization, so removal of that atom would still leave the excess in S. Therefore its length is at most u+v. For v>0 this is strictly less than P since v<a<b. For v=0 any mixed factorization uses k>=1, hence has length u-k(b-a)<P. All maximal bullets are consequently pure and omega(x)=max(P,Q). The function P grows by 1 when x increases by a; Q<P eventually, so P is the unique eventual affine continuation. These elementary pure-bullet formulas themselves are known and are not a novelty claim.

Write u=q b+r with q>=0 and 0<=r<b. For kappa in {0,1}, the condition Q>=P+kappa means, respectively, existence of a pure-b maximum, or a strict omega discrepancy. On the positive target domain it is equivalent to r>0 and

    v=0: r <= a-kappa-delta*q,
    v>0: r <= v-kappa-delta*(q+1).

The r=0 case cannot qualify: if v=0 then x>0 forces q>0 and Q-P=-delta*q<0; otherwise Q-P=v-b-delta*q<0.

Put J=floor((a-kappa-1)/delta). In the v=0 branch we must have q<=J and

    u=q b+r <= a(q+1)-kappa <= a(J+1)-kappa.

Equality is attained with q=J and r=a-kappa-delta J, an integer in [1,b-1]. This gives x=a[a(J+1)-kappa]. In the v>0 branch put j=q+1. The condition forces j<=J and u<=(j a-b+v-kappa), so

    x <= a^2 j-a b+v(a+b)-a kappa
      <= a^2(j+1)-a-b-a kappa
      < a[a(J+1)-kappa].

Hence the stated cutoff is the attained maximum for each kappa. At E, the witness has v=0, q=J and r=a-delta J, so Q=P. The strict condition with kappa=1 gives D, and the weak condition with kappa=0 gives E. Positivity, membership, and both endpoint witnesses follow directly from the displayed factorizations.

An exact exception count also follows: for v=0 sum a-1-delta*q over q=0,...,floor((a-2)/delta); for v>0 and j=q+1 sum t_j(t_j+1)/2 over j=1,...,max(0,floor((a-3)/delta)), with t_j=a-2-delta*j. Normal form uniqueness ensures no duplicate targets. Replace a-1 by a and a-2 by a-1, respectively, for the weak pure-b condition. This count is analytic, not a separately formalized theorem.

## Reproducibility and exact scope

- Lean 4.36.0-rc2, Std only: [OmegaTwoGen35.lean](../sims/OmegaTwoGen35.lean), blob 1a9731f615a8ecf2f635482352e829be8a7dcbb8. Literal additive monoid membership, two-coordinate bullet predicate, coprime representation uniqueness, pure thresholds, mixed excess and bound, attained maximum, affine step and uniqueness, and both endpoint theorems `actual_last_disagreement` and `actual_last_pure_second` all compiled locally. Twenty-one printed axiom reports, only propext, Classical.choice and Quot.sound; no sorryAx. The proof does not assume either pure-bullet formula. It formalizes the atom-count predicate for the minimal generators a,b; their minimality and equivalence to the original least-bound predicate are the standard analytic argument already given in the F/G dossier. Mixed-max exclusion and exception count are proved above, not separately checked in this file.
- Independent [direct vector enumeration](../sims/omega_two_gen35_check.py), blob b97448115eff13c7c5cc1eb56e54a08bf50e8b8a, PASS 112 coprime pairs, 34,235 positive targets, 571 tied maximum sets. Membership via coin DP; all allowable excesses bounded by ab (Frobenius formula); exact factorization enumeration; continuation recovered from largest tested target per residue. Finite tests are not the proof.
- This is a new companion derivation, not another original count. The prior two-generator omega formula is known; targeted search did not establish priority for the explicit two endpoints. Do not treat this as externally novel or internally independently reviewed until the separate gates are satisfied.
