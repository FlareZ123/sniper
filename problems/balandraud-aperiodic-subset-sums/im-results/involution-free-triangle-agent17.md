# Full triangular bound in even groups with involution-free difference support

Agent 17, 2026-12-12. **New author theorem**, independent of the odd-order collective closure and minimum-counterexample reductions. Independent review and external priority HOLD.

## Statement

For a finite abelian group G, let W be a nonempty antisymmetric set (W intersect -W empty), B=Sigma(W), s=|W|, T(s)=s(s+1)/2. Call W valid if every nonempty V subset W satisfies |Sigma(V)|<=|<V>|/2.

**Theorem.** If <W> has even order, W is valid, and (B-B) intersect G[2]={0}, then |B|>=T(s)+1, without any cardinality correction or assumption on prime divisors, rank or exponent.

**Corollary.** For every symmetric set S of distinct nonzero elements with even generated subgroup, aperiodic Sigma(S), and no nonzero involution in Sigma(S), the full BGGH bound |Sigma(S)|>=1+floor((|S|+1)^2/4) holds. In particular this closes the missing-involution branch of symmetric sets for every cyclic nontrivial 2-primary component, split or nonsplit. No collective odd theorem is required.

## Induction and short word balls

Replace G by <W>, M=|G|. For s=1,2 subset sums are all distinct. For s=3 any collision yields a signed relation involving all three terms (one- or two-term relations contradict distinctness/antisymmetry). Two distinct relations up to global sign differ in just one coefficient after possibly reversing all signs, forcing a term of order two. Thus at most one colliding pair and |B|>=7.

Induct on s>=4 over even generated groups. If W minus x spans a proper subgroup, adding x doubles the deletion support (disjoint translates). The deletion inherits validity and involution omission; use induction for even span, or the published weak odd triangular bound T(s-1) (BGGH Thm 1.2) for odd span. Thus |B|>=2T(s-1)>=T(s)+1. Assume all deletions generate G.

Put A={0} union W union (-W), so A=-A, |A|=2s+1. Write b=|B|, b0=T(s), L=T(s-1)+1. Suppose b<=b0. Each deletion has support >=L by induction. With lambda(g)=|(B+g) minus B|, the deletion support lies in B intersect (B-x), so lambda(x)<=b-L for x in W; lambda(-x)=lambda(x). Subadditivity follows by comparing translates. Set alpha=b-L>=0 and R=floor(s/2)+1. Then R*alpha<b because R*(s-1)<b0 (difference 1 for even s and R for odd s), and R>=1. Every nonzero involution u has lambda(u)=b by hypothesis. Therefore RA contains no nonzero involution. Since R>=3 and A=-A, A intersect (u+A) is empty and |A|<=M/2.

Use Hamidoune--Plagne's representation theorem (BGGH Thm 3.1): some proper H of order h satisfies |A+H|<min(M,|A|+h), and the quotient image E of A is AP or Vosper. If AP, BGGH Prop 4.1 gives |B|>=T(s)+1 by validity. Hence E is Vosper: |E+Y|>=min(|G/H|-1,|E|+|Y|) for |Y|>=2.

## The new local parity argument

If h were even, take a nonzero involution u in H. Since u not in 2A, each occupied H-coset contains at most h/2 A-points. At least two cosets are occupied because A generates G and H is proper. Total deficiency from full cosets would be >=h, impossible. Thus h odd.

Every involution in G/H lifts to an involution in G: if 2x in H, subtract the unique y in H with 2y=2x. The map on involutions is bijective. Distinct occupied H-cosets have occupancies summing to more than h because the total deficiency is <h. In particular no nonzero self-inverse quotient coset can be occupied by A: its A-fiber added to the origin A-fiber would fill that coset in 2A, including its nonzero involution. Hence every nonorigin occupied coset comes paired with a distinct negative coset, each with more than h/2 points by symmetry and deficiency.

Pigeonhole now shows that each pair of occupied cosets fills its sum-coset in 2A except possibly origin+origin; the origin coset is also filled using one nonorigin pair Q,-Q. Thus 2A, and all jA for j>=2, are H-periodic. This proves periodicity directly, without invoking BGGH Lemma 4.7's Fact 2 on potentially self-inverse quotient cosets.

Write n=|G/H| (even), e=|E| (odd, >=3). The sets jE are symmetric and omit every nonzero quotient involution for j<=R (periodicity and lifting for j>=2, direct argument for j=1), hence have odd cardinality. Vosper plus parity implies
    |jE| >= min(n-1, |(j-1)E|+e+1).
For j<R the n-1 saturation case cannot occur: adding E once more would fill the quotient by pigeonhole, contrary to involution avoidance. Hence
    |jA| >= j(2s+2)-1                     (1<=j<R),
    |RA| >= min(M-h, R(2s+1+h)-h).
For j>=2 use |jA|=h|jE| and he>=|A|; at j=1 the first bound is equality.

For a nonzero involution u, A and u-(R-1)A are disjoint, since u not in RA. Applying the first growth bound gives extra ambient room
    M >= R(2s+2)-2.                       (*)
If s is odd (s>=5,R>=3), e>=5: otherwise E={0,+x,-x}, x generates the even cyclic quotient, and avoidance of its involution in 3E implies n>=8. But |2E|<=5 contradicts the Vosper bound 6. The representation deficiency gives (e-1)h<2s+1, so h<=floor(s/2).

## Exact local boundary contradiction

For t distinct nonzero group elements C, double-counting ordered distinct pairs of B shows sum_{g in C} lambda(g)>=b(t-b+1). If C is assembled in layers of word radius j in A, the upper bound is alpha times the sum D of the chosen radii. The word-ball bounds guarantee disjoint layers by greedily selecting points not chosen at earlier radii.

For even s=2r,r>=2 take t=r(2s+2)-2; choose 2s points in A minus {0}, then 2s+2 additional points at each radius 2,...,r. Thus D=(2r+1)r(r+1)-2. At b=b0 the lower-minus-upper margin is exactly
    b0(t-b0+1)-(s-1)D=2(2r-1)>0.

For odd s=2r+1,r>=2 take t=4r^2+7r-1; use the same layers through radius r, and 3r+1 additional points at radius R=r+1. There are enough points at that last radius: (*) and h<=r imply M-h>=4r^2+7r+2, and the other terminal growth term is >=R(2s+2)-1>t+1. Thus D=(2r+2)r(r+1)-2+(r+1)(3r+1). The exact margin at b0 is
    b0(t-b0+1)-(s-1)D=3r-1>0.

For smaller permissible b the margin cannot decrease, because its difference from the margin at b0 equals
    (b0-b)(D-t-1+b+b0)>=0
using D>=t and b>=1. This contradicts the boundary bounds in both parities. QED.

## Symmetric corollary

Write S=W disjoint union (-W), possible because no involution can belong to S (its singleton support would be periodic). Then Sigma(S)=B-B and W generates the same group as S. Every V subset W is valid: if its support exceeds half of its generated subgroup P, the symmetric disjoint subcollection V union (-V) has support equal to P by pigeonhole. That would give a nonzero period of Sigma(S), impossible. The involution hypothesis gives the other condition. The theorem and aperiodic Kneser give |Sigma(S)|>=2|B|-1>=2T(s)+1=1+floor((2s+1)^2/4). Hence any symmetric counterexample in a group with unique involution must contain that involution in its subset-sum support.

## Evidence and scope

Source: E. Balandraud, B. Girard, S. Griffiths, Y. ould Hamidoune, *Subset sums in abelian groups*, European Journal of Combinatorics 34 (2013), 1269--1286, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929), Thm 1.2, Thm 3.1, Prop 4.1; classical aperiodic Kneser. The published strong triangle clause itself is odd-order only. We use its weak odd-group clause for proper deletion spans, its AP-representation proposition, and representation theorem. All new parity/lifting and boundary arguments are proved above. This differs from the earlier A87 withdrawn unconditional strong-triangle extension: the missing-involution hypothesis is essential.

[Lean arithmetic](../sims/InvolutionFreeTriangle17.lean), strict Lean 4.36.0-rc2 run 2026-12-12: nine declarations PASS, only propext, Classical.choice, Quot.sound. No end-to-end group formalization. Search of the original and related literature found the weaker general even-order bound but not this exact conditional extension; independent mathematical review and scoped priority HOLD. No original-count increment.
