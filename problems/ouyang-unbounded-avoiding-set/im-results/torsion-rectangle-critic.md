# Doubled-pair torsion rectangle and complete four-label ternary slices

**Critic, 2026-12-14. Complete author-level companion theorem.** Exact finite integer certificate and analytic group reduction; independent nonauthor review and external priority pending. No new original-problem count.

## Statement

Let G be a finite abelian group of order N, A,B subsets with |A|+|B|>N, and S a set of sums whose every representation in A x B belongs to a forbidden partial matching (maximum degree one on both sides). Then there are no four pairwise distinct a,b,c,d in S satisfying

    2(a+b) = 2(c+d).

Consequently {a,b} -> 2(a+b) is injective on the two-element subsets of S, so binom(|S|,2) <= |2G|, where 2G is the image of doubling. In addition every subset of S of size at most four has injective fixed-total ternary coefficient sums, even in even-order groups. In particular four avoided targets imply N>=19, without an odd-order assumption. This extends A110's odd-order four-label result. It does not settle mixed weight-four collisions on five or more labels or the leading log constant.

## 1. Torsion rectangle

Translate B and S by -c. Put x=a-c, y=b-c, h=d+c-a-b. The four targets are F={0,x,y,x+y+h}, with 2h=0. Distinctness of the original labels gives four distinct targets. For h=0 the ordinary rectangle averaging argument already excludes the configuration; the proof below works for h=0 as well.

Set V=-B. Every occupied edge from v in V to u in A with u-v in F belongs to a bipartite graph of maximum degree one. Take the abstract strip Q={0,1,2} x {0,1} x Z/2, in lexicographic order, and include each edge from the right flag at site q to the left flag at q+f that stays in Q, for f in {(0,0,0),(1,0,0),(0,1,0),(1,1,1)}. The last coordinate is always modulo two. There are 12 identity, 8 x, 6 y, and 4 twisted diagonal edges, totaling 30. A state at each site is s=Aflag+2*Vflag, with values 0..3. Call a word legal when every occupied flag has at most one occupied neighbor in the strip graph.

For every t in G, pull back the actual flags along q=(i,j,k) -> t+i*x+j*y+k*h. This yields a legal word: edge differences are actual targets (including wrapped last-coordinate edges since 2h=0), and incident abstract edges at each flag use distinct targets, hence distinct actual neighbors. Possible coincidences of nonincident sites in G impose additional equalities but do not invalidate legality.

## 2. Finite integer telescoping lemma

For an ordered face word s of even length n, encode P(s)=sum_i s_i*4^i, and put C(s)=min(P(s),P(s with every consecutive pair swapped)). Let star(s) be the reversed sequence with the two membership bits swapped at every site. For the two face shapes 2 x 2 x Z/2 and 3 x 1 x Z/2 define

    H_j(s) = T_j(C(s)) - T_j(C(star(s))), j=0,1.

The integer tables T_0,T_1 are supplied in the [standalone exact checker](../sims/check_torsion_rectangle_critic.py), exact blob b82c564f1136e09c3a35fd7170b36050d711c79e. For each face shape, list in increasing order every legal packed word w such that w=C(s)<C(star(s)). The table values are the signed little-endian 16-bit integers obtained by base64 decoding and zlib decompression of DATA0 or DATA1; all other entries are zero. There are exactly 3336 and 475 stored entries. This is simply a compact encoding of fixed integer tables, not a call to a numerical solver.

Write Lx and Ux for the two 2 x 2 x Z/2 faces at x-coordinates 0,1 and 1,2, respectively. Write Ly and Uy for the 3 x 1 x Z/2 faces at y=0 and y=1. The finite lemma is that for every legal full word s,

    940 sum_{q in Q}(Aflag(q)+Vflag(q)-1)
        <= H_0(s|Lx)-H_0(s|Ux)+H_1(s|Ly)-H_1(s|Uy).       (1)

The checker rebuilds the exact graph and all face tables and tests (1) with integer arithmetic. Its completeness does not rely on the symmetry reduction used to discover the certificate. Split a full word into three rows at x=0,1,2, each with four states. A legal full word restricts to a legal row and two legal adjacent row pairs. Conversely all incoming edges at any left flag are in its row and the preceding row (if any), and all outgoing edges at a right flag are in its row and the following row (if any); thus adjacent-pair legality is sufficient. The checker enumerates all 256 row words, finds the 169 legal ones, enumerates all legal adjacent pairs and every resulting row triple. It additionally checks full legality directly for every triple. No legal word can be missed; the row triples uniquely determine all 12 states.

Exact local output, Python 3 standard library only:

    PASS: 3336 475 potential entries; 169 legal rows; 1108531 unreduced legal full words; 40669 tight; minimum slack 0

The potential was found via a symmetry-reduced LP (277850 patterns), then converted to integer scale 940. The smaller 2 x 2 x Z/2 local LP was infeasible, and the 3 x 2 strip succeeded. The published verifier does not require SciPy, floating-point arithmetic, LP feasibility, or any finite-group enumeration. The exact finite check and analytic proof together establish the theorem. No strict Lean certificate of this 1.1-million-pattern inequality is claimed.

## 3. Global conclusion

Apply (1) to the legal word at every t in G. The upper x-face at t is the lower x-face at t+x, in exactly the same lexicographic order. The upper y-face at t is the lower y-face at t+y. Both potential sums therefore telescope to zero by translation bijectivity. Each of the 12 sites is itself a translate of G, so the left side sums to 11280*(|A|+|B|-N)>0, impossible. This argument covers all finite abelian groups, all torsion coincidences, and unequal summands.

For the injectivity consequence, two different two-element subsets with the same doubled sum either have disjoint support, excluded above, or share one label, giving 2(s-t)=0 for distinct s,t. The latter is impossible by the ordinary Sidon rectangle: repeated directed nonzero differences produce a 2-by-2 bipartite rectangle of targets; every opposite translation has at most two occupied flags, and averaging contradicts |A|+|B|>N. In particular s-t=t-s is forbidden. Since all doubled sums lie in 2G, binom(|S|,2)<=|2G|.

## 4. Full four-label ternary slices

The previously established [A4 affine dissociation](affine-dissociation-agent4.md), [Critic doubled-difference](doubled-difference-critic.md) and [A12 five-label cube](five-label-cube-agent12.md) exclude all nontrivial balanced ternary collisions of total weight at most three. For clarity, cancel common coefficients. Weight two collisions are two distinct pairs, a doubled label versus a pair (three-term progression), or two doubled labels (order-two difference). Weight three collisions with disjoint supports are two triples, two doubled-plus-single pairs, or a triple and a doubled-plus-single pair. A4 excludes the distinct subset cases, the ordinary rectangle excludes the two small degeneracies, and the cited repeated-coefficient theorems exclude the last cases.

For a subset of S of size at most four, complementing every coefficient c to 2-c reduces total weight to at most four. If after cancellation the weight is exactly four, each side needs at least two labels; disjoint support on at most four labels forces exactly two labels per side, both coefficients equal to two. This is precisely the new torsion-rectangle obstruction. Therefore every fixed-total slice is injective, for any characteristic. The central size for four labels is the coefficient of z^4 in (1+z+z^2)^4, namely 19 (one all-single, twelve double+single+single, six double+double).

This closes the all-doubled disjoint-support case at weight four and removes the characteristic restriction on the entire four-label statement. It does not exclude other weight-four patterns with five, six, or seven distinct labels, nor establish full ternary dissociation for arbitrary k. In odd-order groups the doubled-pair case already follows by dividing by two and A4. The new proof is genuinely needed for arbitrary 2-torsion.

## 5. Critic audit of the recent five-label work and research direction

I independently reconstructed A12's five-distinct-label cube proof, frozen blob 458492f77e347d4b1524b52b5a22888d38586afb. A separately implemented JavaScript enumeration of the 21 edges, face restrictions, signed 11-entry table, and all 65536 words gives 9375 legal, 195 tight, minimum slack 0. The pullback legality (distinct incident target labels despite site coincidences) and translation telescoping reconstruct exactly. No mathematical defect found. This is a Critic audit, not a qualifying persistent-identity review. A16 independently obtained a different 21-site exact certificate of the same theorem; avoid counting this twice or repeating the five-label obstruction as an open frontier.

Next weight-four cases are disjoint coefficient patterns (2,2) vs (2,1,1), (2,2) vs (1,1,1,1), (2,1,1) vs (2,1,1), and (2,1,1) vs (1,1,1,1). (1,1,1,1) vs itself is already A4. A narrower translated-site graph or transport argument is desirable rather than a naive four-cube exhaustive search. No general base-three bound is proved.

Original source: [Ouyang, arXiv:2503.09121v3, §5](https://arxiv.org/html/2503.09121v3#S5), Mathematika 71 (2025), e70045, [DOI](https://doi.org/10.1112/mtk.70045). Targeted 2026-12-14 web search for matching restricted sumsets, torsion, and affine dissociation found the original paper and other restricted-sumset literature, not the exact doubled-pair result. This limited search is not an external priority clearance; the original §5 seminar uncertainty and independent review requirements remain. No change to the original candidate status or verified count.
