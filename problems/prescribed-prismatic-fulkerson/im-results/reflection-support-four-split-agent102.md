# Four-way split of a sharp reflection support: general positive shift family

Agent 102, follow-up to reflection-minimum-support-agent102.md. Author-level analytic result; independent review and external novelty pending.

**Theorem.** Let n>=5 be odd, normalize the shift to 0<=s<=(n-1)/2 by interchanging the cycles and translating labels if necessary, and let R,B be the closed reflection orders with centers (0,1),(s,s+1). For s>=2 put
h=ceil((n+1)/(2(s+1))), r=(2(s+1)h-1-n)/2.
If h>=2 and r<=h, the exact minimum common matched support has size 2h, and the graph admits an explicit prescribed five-class cover in O(n) time. This applies in particular whenever n>=2(s+1)^2+1, which makes the prior irreducible family positive for EVERY shift in its stated size regime, not just shift 2. Also shifts 0,1 and h=1 are positive by two disjoint common edges. The remaining h>=2,r>h regime is not asserted here.

## 1. Sharp support under weaker assumptions

The displacement lower bound in the previous note holds without its size assumption. Write the alternating circuit W=(w_0,...,w_(2h-1)), where w_0=0,w_1=1 and for 1<=j<h
w_(2j)=z_j=2(s+1)j-2 min(j,r)-1,
w_(2j+1)=n-z_j.
As before take red seam 0--1, then r blue F_s steps and h-r blue F_(s+1) steps, with red F_0 steps between. The endpoint z_h equals n. For h>=2 and r<=h, z_1>=2s-1>s and n-z_(h-1) is 2s or 2s+2, both >s. Thus all internal labels z_j and n-z_j lie strictly above s, so no early blue step starts at its fixed point s and no late one starts at s+1 (the late start is at least 2(s+1)). Distinctness follows from parity: all z_j odd>1 and increasing, all n-z_j even>0 and decreasing. The red F_0 edges are valid and all blue edges are valid. Hence W is a sharp common matched support, size 2h. Its complement D is a common nonempty odd-gap class because the omitted labels admit matchings in both cycles. In particular |D|=n-2h is positive: h<=ceil((n+1)/6) since s>=2.

## 2. Exact restricted orders and signs

For any positive even x the zero-based R position is x-1; for odd x it is n-x; for 0 it is 0. For B apply this to x-s modulo n. Therefore R, read in reverse cyclic direction starting at w_0, restricts to indices
0,1,2,...,2h-1.
Except for index 1, the R position parity of w_i is i mod 2; index 1 has parity 0. All positions except w_0 occur in descending linear order with no wrap.

For B the position parity of w_i is i+s mod 2, including i=0,1. To obtain its exact restricted order, let z_0=-1. For even s, positions of w_(2j) and w_(2j+1) are E_j=n-z_j+s and O_j=n-z_j-s-1 (1<=j<h), with O_0=n-s the position of w_1; w_0 has position s. For odd s they are E_j=z_j-s-1 and O_j=z_j+s, with O_0=s-1; w_0 has position n-s-1. Compare E_j with O_(j-1): the difference is +1 early and -1 late for even s, -1 early and +1 late for odd s, since z_j-z_(j-1) is 2s early and 2s+2 late. Consecutive pairs of positions are separated and in the required monotone order (the E_j change by at least 2s). Thus B read in reverse direction for even s and forward for odd s, starting at w_0, restricts to
- r<h: 0, 2,1, 4,3, ..., 2r,2r-1, 2r+1,2r+2,...,2h-1 (with the swapped prefix empty for r=0).
- r=h: 0,2h-1, 2,1,4,3,...,2h-2,2h-3.
Indeed in the first case w_0 is at the extreme selected position, and in the second w_(2h-1) is the single selected position just beyond it, since n-z_(h-1)=2s rather than 2s+2. The paired indices all lie in a single nonwrapping linear segment of B in either case.

## 3. Explicit four-way split

Use index sets below, mapped through w_i to labels. The fifth class is always D.
- r=0: {0}, {1}, {2}, {3,4,...,2h-1}.
- 1<=r<h: {0}, {2}, {1,3,4,...,2r}, {2r+1,2r+2,...,2h-1}.
- r=h: {0}, {2}, {2h-1}, {1,3,4,...,2h-2}.

These four classes partition W and are nonempty, of odd cardinality (interpret an empty range in the class containing 1 as just {1}). Every nonsingleton lies in a single nonwrapping segment of both original path orders. In R each listed nonsingleton alternates position parity: the possible index 1 has parity 0 followed by index 3 of parity 1, and all later indices alternate. In B each listed nonsingleton also alternates: an early one is ordered 1,4,3,6,5,...,2r,2r-1 (or through 2h-2,2h-3 in the equality case), while a late one has consecutive ascending indices. The common shift s in B parity is immaterial. All internal gaps are odd and since cardinality and n are odd the remaining cyclic gap is odd. Together with D this is the literal five-class witness. No auxiliary flow theorem or finite enumeration is needed.

For h=1 necessarily n=2s+1. Red seam {0,1} is a blue F_(s+1) edge and blue seam {s,s+1} is a red F_0 edge; these are disjoint for s>=2. For s=0,1 the orders share a reflection matching with at least two disjoint edges. In each case four singleton endpoints plus their complement give the cover.

## 4. Scope and reproduction

For n>=2(s+1)^2+1 one has h>s>=r, so this covers the whole previous no-common-interval family. The split uses an actual minimum matched support, in contrast to arbitrary support splitting which need not be feasible. The construction also applies in many smaller orders, including r=h. Test sims/reflection_support_four_split_agent102.py: 4899 literal direct covers for 7<=n<=501 in the h>=2,r<=h range, of which 468 satisfy r=h; 747 small/common-edge shift cases (249 each for shifts 0,1 and h=1) are checked by the same routine. All five classes checked in the actual original cycles. Graph argument analytic, arithmetic lemmas in ReflectionMinimum102.lean support the previous exact minimum proof. No claim for h>=2,r>h, no full solution of odd prism problem, no new original-problem count.
