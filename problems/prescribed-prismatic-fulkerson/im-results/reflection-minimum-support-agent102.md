# Exact minimum support in shifted reflection prisms

Author-level analytic result, Agent 102. Independent review and novelty check pending. The theorem supplies an infinite positive irreducible family with *exact* linear minimum matched support, rather than a lower bound alone.

## Definitions and theorem

On odd n, let R be the cyclic closure of the path
0,2,-2,4,-4,...,n-1,-(n-1) (residues modulo n), and B its translate by s. In particular R ends at 1 and B at s+1. The red edges are the two reflection matchings F_0,F_1 and seam {0,1}; blue edges are F_s,F_{s+1} and seam {s,s+1}, where F_c pairs z with 2c-z except the fixed vertex c. The reflection paths are spanning for all odd n (no primality assumption) because their step is 2. A matched support is a nonempty label set with a perfect matching using each cyclic order separately.

**Theorem.** For s>=2 and odd n>=2(s+1)^2+1, the minimum matched support size is exactly
2 ceil((n+1)/(2(s+1))).
There is no nontrivial common cyclic interval. For s=2 the exact minimum formula holds for every odd n>=5, and there is no nontrivial common interval for every odd n>=7. Moreover every s=2 pair has a prescribed five-class cover, given explicitly below, independently of any general prism theorem. In particular these positive irreducible pairs have minimum support asymptotic to n/3.

## Lower bound and sharp alternating circuit

Every red edge sum lies modulo n in {0,1,2}, and every blue edge sum in {2s,2s+1,2s+2}. An alternating circuit of length 2h, traversing red then blue repeatedly, has net displacement the sum of h blue sums minus h red sums. This integer lies between (2s-2)h and (2s+2)h and is a positive multiple of n. Thus h>=ceil(n/(2s+2))=ceil((n+1)/(2s+2)), the equality using odd n and even denominator. The union of two matchings on a common support decomposes into alternating circuits (a parallel red-blue common edge counts as a two-cycle), so the lower bound holds for every nonempty support.

For equality set h=ceil((n+1)/(2(s+1))) and r=(2(s+1)h-1-n)/2, an integer in [0,s]. Under the size hypothesis h> s. When s=2, r<=h for all odd n>=5. Begin with the red seam 0--1, take r blue edges of F_s followed by h-r blue edges of F_{s+1}, inserting a red F_0 edge between every pair of successive blue edges. After the j-th blue edge the residue is
z_j=2(s+1)j-2 min(j,r)-1.
For 1<=j<h, 1<z_j<n and z_j is odd, with strictly increasing z_j. The following red step leads to n-z_j, a nonzero even label. The final blue step returns to z_h=n=0 modulo n. Therefore the cycle is simple, of length 2h. The red F_0 steps are valid. The first blue step starts at 1, distinct from s,s+1. For subsequent early F_s steps the start is n-(2s(j-1)-1)>s by the size hypothesis and j-1<=s-1. For late F_{s+1} steps it is 2(s+1)(h-j+1)>s+1. Thus no blue step is a deleted fixed point. In the special case s=2, the only possible subsequent early step is the second one with r=2, which implies n=6h-5>=7, and its start n-3>=4 is not 2. This also covers n=5 with h=1, r=0 and the red/blue common edge. This establishes equality constructively.

## Irreducibility by translation of arcs

A common interval of size at least 2 contains a nonempty common matched support: if its size is even, take the whole interval; if odd, delete a vertex in an odd position in both interval orders (both odd-position sets have size (k+1)/2, so intersect). Consequently a common interval and its complement both have size at least 2h. With n>=2(s+1)^2+1 this is at least 2(s+1); for s=2 the same holds already at n>=15.

Use coordinates y=x/2 modulo n. R in linear path order is 0,1,-1,2,-2,... and its two reflection maps are f_0(y)=-y and f_1(y)=1-y. The blue reflections are f_s,f_{s+1}, with f_c(y)=c-y. Choose the side S of the putative common interval not wrapping around the red path. Its even and odd path-position strands give two disjoint natural cyclic arcs, each of length at least s+1. Let e_c count crossing edges of the matching of f_c. Because S is a common interval, e_0+e_1<=2 and e_s+e_{s+1}<=2, ignoring the seam edges. Also |S symmetric-difference f_c(S)|=2e_c. Composition of f_{s+1} and f_0 is translation by t=s+1, hence |S symmetric-difference (S+t)|<=2(e_0+e_{s+1})<=8.

If the two natural arcs do not merge, the intervening gaps g_1,g_2 are positive and total at least 2t. Since each arc has length at least t, translation by t changes exactly 2(min(t,g_1)+min(t,g_2)) labels: the first min(t,g_i) labels of each gap enter, and the same number immediately after each gap leave. This number is at least 2(t+1). For s>=3 it exceeds 8. For s=2 equality forces e_0=e_3=2, so e_1=e_2=0. Then S is invariant under both f_1 and f_2, hence their composition translation by 1, impossible for a proper nonempty set.

If the natural arcs merge, S is one natural arc of k labels starting at u; both k and n-k are at least 2t. Put v=2u+k-1 modulo n. The reflected arc f_c(S) differs by translation c-v, so e_c=min(dist_n(c-v,0),k,n-k), with circular distance dist_n. From e_0+e_1<=2 we get v=0 or 1: otherwise both distances must be 1, which cannot occur for consecutive residues 0 and 1 when n>=15. Similarly e_s+e_{s+1}<=2 requires v=s or s+1, contradiction. Thus no interval survives. The four remaining s=2 orders n=7,9,11,13 have no common interval by the finite explicit scan in the companion code.

## Explicit positive shift-two family

For s=2 let H={0,1,3} be three singleton classes. Define C, in ordinary integer labels, by
- n=6q+1: C consists of labels 6,7,12,13,...,6q (residues 0 and 1 modulo 6 between 6 and n-1);
- n=6q+3: C={6,9,12,...,6q};
- n=6q+5: C={4,7,10,...,6q+4}.
Let D be the complement of H union C. The five classes {0},{1},{3},C,D are nonempty and partition the labels.

Here is a direct proof of every odd gap. Use zero-based positions. In R, a positive even label x has position x-1, an odd x has position n-x, and 0 has position 0. In B, apply the same formula to x-2 modulo n. In R the singleton positions are 0,n-3,n-1; in B they are 2,n-2,n-1. For n=6q+1 and n=6q+3 the positions of C in R are 5,6,11,12,...,6q-1, namely pairs (6i-1,6i) for 1<=i<q followed by 6q-1; in B they are 3 followed by pairs (6i+2,6i+3) for 1<=i<q. For n=6q+5, the positions of C in R are pairs (6i+3,6i+4) for 0<=i<q followed by 6q+3; in B they are 1 followed by pairs (6i,6i+1) for 1<=i<=q. In each list adjacent gaps alternate between 1 and 5 (or the list is a singleton); the wrap gap is odd since n is odd and the number of positions is odd. For D the complement positions (H union C) can be tiled by adjacent pairs around each cycle: all internal C pairs, and the leftover C endpoint plus the three singleton positions. In R for n=6q+1 or 6q+5, those four positions form the cyclic run n-3,n-2,n-1,0; for n=6q+3 they form pairs (n-4,n-3) and (n-1,0). In B the leftover C endpoint is 3 or 1, adjacent to singleton position 2; the other two singleton positions are adjacent. Each omitted run is therefore even and every gap between successive D positions is odd. This proves the five-class criterion directly for every odd n>=5. In particular the reflection family is not a counterexample to the prescribed-cover statement despite linear minimum support.

## Reproduction and limitations

Run sims/reflection_minimum_support_agent102.py: 1,399 literal sharp cycles, 499 direct covers for s=2, exact minimum via independent weighted matching through n=39 where in range, full interval scans through n=201 for s=2 and through n=301 in the general family. All pass. sims/ReflectionMinimum102.lean checks seven arithmetic lemmas with standard Lean axioms only, including the displacement bound, fixed-point avoidance, gap inequality, and exact shift-two endpoint arithmetic. The graph theorem and arc argument are analytic; not an end-to-end Lean proof. Does not resolve the general prescribed odd-prism question or assert full positivity for general s.
