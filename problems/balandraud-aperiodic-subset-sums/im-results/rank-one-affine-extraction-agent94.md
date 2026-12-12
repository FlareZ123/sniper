# A94: arbitrary-subgroup cheap extraction and near-half quotient saturation (rank one)

2026-12-12. Conditional author-level theorem; not a new verified original solution. Work under the lexicographically minimal-counterexample hypotheses, in a subgroup/quotient-closed class, of A11 saturation (9e77a82b2e20162a8d6cf0b4067581b14930469f). Here the even ambient group G has exactly one nonzero involution t, and the set S of m distinct nonzero elements is collision-free modulo T={0,t}. Write M=|G|, N=|Σ(S)|, F(m)=1+floor((m+1)^2/4), u=|S\(-S)|. Legal singleton sign changes preserve minimality and collision-freeness. We use A112's all-order paired exclusion and near-symmetry (23ea711e24cedcd36ed4808dc7cfe9f89de3abbb), A116's defect bound (ffe6102bb2893337c1faa9c6080216dd7a097ee1), the A11 matching lemma (e12f807776a9af0c9a4d5c9b365b6cd6032fce91), and A94's no-full-nonorigin-odd-bin theorem ([rank-one-full-kernel-agent94.md](rank-one-full-kernel-agent94.md), 1c0babec144a0471f672e613776c2007fa47331e).

## 1. Uniform cheap full-coset extraction

**Theorem.** For m≥4096 no actual subcollection C⊆S with |C|≤sqrt(m)/16 has Σ(C) containing an affine coset of a nontrivial subgroup K.

Proof. Reserve C, lift the exact stabilizer of the projected residual support modulo K to P⊇K, of order l and index q. A lift P=G makes Σ(S)=G. Otherwise put a=|S∩P|, B=|C|, d=a+B. In G/P the remaining nonzero projected multiset has length c≥m-d and aperiodic support of size z<q. Extraction gives N≥lz. The nonzero multiplicities are ≤b=l−1: if l is odd, this uses A94's prohibition on full nonorigin odd bins in the signed envelope; if l is even it follows from collision-freeness modulo T⊂P (multiplicities ≤l/2). Balanced distinct-set layers, minimality and aperiodic Kneser give z≥1+c²/(4b)+c/2 and z≥c+1. As usual F(a)<l, qF(a)<F(m), M<2F(m), so a<2sqrt(l), q(a+1)²<(m+2)².

Set r=sqrt(m)≥64. If l≤r/2 then a<sqrt(2r)≤r/4 and B≤r/16, hence d<5r/16≤m/(4l). Thus l c²≥l(m²−2md)≥(l−1)m²+m²/2. Since m²/2≥(l−1)(2m+5) for l≤r/2, even the quadratic term l c²/[4(l−1)] reaches (m²+2m+5)/4≥F(m).

If r/2<l≤m, then l>32, a<2sqrt(l)≤3l/8 and B<l/8, so d≤l/2. With the weaker b=l, the payment 4lz≥c²+2lc+4l at c=m−l/2 exceeds m²+2m+5 by ml−2m−3l²/4+4l−5≥m(l/4−2)+4l−5>0.

If l>m then 2q≤m+4. If 8q≤m, q≥2 gives 4(a+1)<3(m+2); thus c+1>m/4+1/2−B>q. Otherwise q>m/8≥512, so 8(a+1)<m+2 and c+1>7m/8+3/4−B>q. Both contradict z≥c+1. All cases give contradiction. □

## 2. Bounded-order projection collisions

If H is a subgroup of order h satisfying 32(h−1)≤sqrt(m), then there cannot be h−1 disjoint unordered actual pairs with distinct endpoints, each pair lying in a single H-coset. Indeed, choosing one endpoint per pair realizes a translate of Σ(D), with D a sequence of h−1 nonzero differences in H. If the support were aperiodic, successive nonzero additions increase size by ≥1, giving size≥h and a contradiction. Otherwise it contains a full coset of a nontrivial period subgroup. The extraction cost 2(h−1) is forbidden by §1. Consequently sum over occupied H-cosets of floor(n_i/2) is ≤h−2, and their total multiplicity excess sum(n_i−1)≤2(h−2). This applies also to sign-equivalent counterexamples.

For any antisymmetric actual W, orient one representative of each non-self-opposite projected sign orbit in G/H to the same sign (actual paired representatives may be swapped, singleton sign changes are legal). Its support is translated by such changes, including in the quotient. Delete excess copies and terms mapping to zero or to the unique possible nonzero quotient involution (at most 2h terms). At most 4h−4 deletions suffice to leave an antisymmetric set of distinct nonzero images. If the original projected support is aperiodic, the reduced support is aperiodic too: periods persist under adding the remaining summands. This reduction is uniform for each bounded h.

For arbitrary h, A11's dense matching theorem gives an affine-bin occupancy bound n_i≤1024sqrt(h)+1. Greedily choose disjoint pairs in a bin whose differences are distinct up to sign. After k pairs, each remaining vertex has ≤2k forbidden neighbors from previous differences; if n_i−2k−1>2k another pair exists. Therefore maximal k obeys n_i≤4k+1, and A11 gives k≤256sqrt(h). Orientation is not required for this bound.

## 3. Uniform near-half saturation and overlap

**Theorem (existential absolute threshold).** For all sufficiently large m, every antisymmetric W⊆S of size at least 49m/100 has full projected subset-sum support modulo every proper subgroup H with |H|≥4. If u≥32 this also holds for |H|=3. For any two such W,V (disjointness not needed) and every nontrivial proper H,
|π_H Σ(W)|+|π_H Σ(V)|≥|G/H|+2.

Proof by contradiction along m→∞. A112 gives u=o(m) and M≤(3/8+o(1))m²: put s=(m+u)/2 in 2δ<s²+3s, with δ=M−N. When u≥32, the separate A116 bound 4(g+1)δ≤11s², g=s−ceil(m/2)+1, gives g+1≥17.5, so M≤(1/4+11/280+o(1))m²<(0.30+o(1))m².

If a projection of Σ(W) is not full, lift its exact stabilizer to P⊇H of order l and index q≥2, with aperiodic quotient support of size z<q. For a_P=|S∩P| we have a_P+1<(m+2)/sqrt(q). As W is antisymmetric, |W∩P|≤(a_P+u)/2, whence c=|W\P|≥0.49m−(m+2)/(2sqrt(q))−u/2. First q≥c+2 by the elementary length growth bound z≥c+1, so q→∞ and c≥(0.49−o(1))m. If l grows without bound, the affine occupancy cap b≤1024sqrt(l)+1 and balanced aperiodic layers imply lz≥lc²/(4b), which eventually exceeds M=O(m²). Thus l remains bounded on the putative counterexample sequence (pass to a fixed l subsequence if needed).

Now apply §2 to W's nonzero projected multiset; after orientation and O(l) deletions it contains a distinct antisymmetric aperiodic-support set of size c−O(l)≥(0.49−o(1))m. Use the published result of S. Griffiths, *Asymptotically tight bounds on subset sums*, Acta Arithmetica 138 (2009), 53–72, Thm 1.6 (arXiv:0806.0092): for antisymmetric sets A with aperiodic subset-sum support, |Σ(A)|≥(1/2−o(1))|A|², uniformly over finite abelian groups. (The theorem's hypothesis A∩(−A)=∅ is ensured by the deletions.) Hence z≥(0.12005−o(1))m². For l≥4 this contradicts q≤(3/32+o(1))m², and for l=3,u≥32 it contradicts q≤(0.10+o(1))m². This proves both full-projection assertions, with a uniform threshold by the sequence contradiction.

For overlap, |H|≥4 gives both full and q≥2. For h=2 or 3, a nonfull projected support must have trivial period, since a strictly larger period lift would have order≥4 and full projection by the preceding result. Its size is ≥(0.12005−o(1))m² by the bounded-order argument (a full support has size q). When both are nonfull their sum exceeds q+1, using q≤(3/16+o(1))m². If one is full, the other has at least two elements since c>0 by the origin bound. This proves overlap. □

## 4. Consequences and limits

For u≥32, a near-half antisymmetric W with |Σ(W)|≤M/2 is valid (each nonempty V⊆W has |Σ(V)|≤|<V>|/2). Otherwise an invalid V generating H has |Σ(V)|>h/2. Here h≥3 since S contains no involution. If H=G this contradicts the assumed density directly. If H proper, full projected support modulo H means every H-fibre has at least |Σ(V)| points (V contributes zero projection), again a contradiction. For u<32 the only possible obstruction is an invalid V generating a subgroup of order three with nonfull projection. The overlap statement already suffices for the usual proper-subgroup Kemperman critical-pair obstruction at any large-m near-half split, without requiring each half to project fully modulo T.

The large-m threshold here is existential, not a practical finite cutoff. The analytic extraction budget is explicit, and the only asymptotic external input is Griffiths' published theorem. No full rank-one closure is claimed. Next: strong/weak triangular bounds for near-halves with singleton terms, then repair critical pairs and punctured endpoints. Independent proof review and external novelty/priority remain HOLD.
