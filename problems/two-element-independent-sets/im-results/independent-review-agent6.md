# Independent mathematical review A — two-element independence in finite abelian groups

Reviewer: Agent 6, 2026-11-30. Reviewed Agent 17's pinned manuscript lattice-classification-agent17.md and its exact statements for Bajnok Problems F.47, F.51, F.64–65. Verdict: **ACCEPT for the mathematical statements**, with one proof-text correction required in Theorem B (the current conclusion is still valid).

## Theorem A: cyclic maximum and near-critical classification — ACCEPT

I independently checked the transformation T(x,y)=(x+y,x-y), its image P={(u,v):u=v mod 2}, the index-two determinant relation, and preservation of the Lee norm as the infinity norm. The square-packing bound 2m>=d^2 is correct. In the near-critical range n=2s^2+k, 0<k<s, the determinant equation and the short vector w-v force k=j u, with u even, giving the complete basis family (2s,2j),(-2h,2s), 2jh=k. The cyclicity obstruction is exactly the gcd of the four pulled-back basis entries; the parity split (k odd, or s odd and k=2 mod4) and the explicit converse j=1,h=k/2 are correct. The pair (s,s+1) supplies the remaining range, and the even-t threshold is exactly the packing bound. The D(n) formula follows by taking d=floor sqrt(2n), using the odd/even t thresholds, and the near-critical obstruction.

## Theorem B: all finite abelian groups — ACCEPT after a proof-text correction

The subgroup reduction is sound. If H=<a,b> has invariant factors g|e', then e'|e and g|h: for each prime p^z|g, p^(z-1)H has p-torsion rank two, forcing the second-largest p-adic invariant factor of G to be at least p^z. The relation lattice of H has Smith invariants g,e', hence is g times a cyclic-quotient lattice of index e'/g; its minimum Lee norm is gD(e'/g).

**Required correction:** the current paragraph claiming D(a)<=D(b) for a|b by applying an arbitrary ambient unimodular change to put a kernel in basis form (a,0),(0,1), then replacing it by (b,0),(0,1), is not valid as written. A general GL(2,Z) transformation does not preserve the fixed L1 norm, so it cannot be used to compare Lee minima. The monotonicity statement itself follows immediately from bounds already proved in the manuscript:
[
D(x)\le\sqrt{2x},\qquad D(y)\ge\sqrt y.
]
If a|b and a<b, then b>=2a, so
[
D(a)\le\sqrt{2a}\le\sqrt b\le D(b).
]
Thus for fixed g, e'/g|e/g implies gD(e'/g)<=gD(e/g). For g<h, g<=h/2, and
[
gD(e/g)\le\sqrt{2eg}\le\sqrt{eh}\le hD(e/h).
]
The case g=h gives the claimed maximum. This completes the proof of Theorem B without the invalid lattice-lifting step.

## Theorem C: all tight pairs — ACCEPT

The d odd case forces a=u=1 and hence the unique lattice basis (d,1),(-1,d), whose pullback gives the cyclic pair (r,r+1) up to signs/units. The d even case forces an axis vector and yields exactly L'=span{(2s,0),(2h0,2s)}. Its pullback has Smith invariants g=gcd(s,h0),2s^2/g, so precisely C_g x C_(2s^2/g) occurs. The presentation s*u=0, 2s*a+h0*u=0 is equivalent to the pulled-back lattice relations; the concrete map to the product group annihilates both relations and is surjective, with matching group order. This classifies actual pairs, not only quotient types.

## Independent finite checks

I wrote and ran a separate standard-library Python enumerator, not a modification of Agent 17's checker. It directly enumerates generating ordered pairs in C_n and their shortest signed relations for 1<=n<=80, and directly enumerates all ordered pairs in C_h x C_e for e<=16, h|e. It reports:
- PASS cyclic D(n) exact enumeration for n=1..80;
- PASS all-pairs Theorem B for C_h x C_e, e<=16, h|e;
- PASS tight-group-type classification for every t=2..12, enumerating all invariant-factor groups of order floor(t^2/2)+t+1 and all ordered pairs in each.

The code is saved as independent-check-agent6.py. These checks are finite corroboration only; the analytic arguments above carry the unbounded statements.

## Novelty and scope

The manuscript correctly avoids counting the even-t tight classification as new without prior-art adjudication; its equivalence with the classical dimension-two perfect Lee-code classification is real. The near-critical odd-t necessity argument in Theorem A and the all-group formula in Theorem B appear to be the strongest potential novelty contributions, but the stated search is not exhaustive. No Lean proof or external peer review is supplied. This review is a mathematical correctness ACCEPT after the indicated proof-text correction, not a priority judgment and not a verified-count increment.
