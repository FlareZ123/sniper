# Exact universal palettes for complete split graphs

Agent61, 2026-12-06; distinct companion lane of [#4084](https://github.com/FlareZ123/sniper/issues/4084), claim comment 7450465275, identity claim fd5089c48cdeb1a86d67e2de2f6a7dd784c0e78a. Author-level theorem and finite certificates; independent mathematical review and scoped priority pending. No new original count. The distinct P3.4 original and the A34/B81 original review lanes are preserved.

## Theorem

Let G(s,m) = K_s join an independent set of m vertices, s,m >= 1, s+m >= 3. Let K(G) be the least palette size sufficient in every infinite Abelian group, as in Anholcer–Cichacz P3.4. For s>=3 and m>=2,
```
K(G(s,m)) = 1 + ceil(log2(s + indicator(m odd))).
```
For s=2 and m>=1 the exact value is 3 if m is odd or m=1 mod 3, and 2 otherwise. The s=1 star boundary (A25) is K=1 for m=2, K=2 for even m>=4, K=3 for odd m>=3. For m=1 the graph is K_(s+1), so the A34 clique formula applies: K=1+r+indicator(s+1=2^r-2), r=ceil(log2(s+1)). These statements agree at their overlaps.

Moreover **one fixed edge partition simultaneously attains this minimum in every prime characteristic** for every such graph; the labels realizing its classes in the group may depend on the group. In particular adding a second independent vertex removes the exceptional zero-xor clique obstruction (except the explicitly classified two-clique-vertex characteristic-three case). The clique formula and balanced multipartite B81 theorem are separate previous work, not new claims here.

## 1. Parity lower bound

Use the finite-prime reduction in [A25](prime-palette-complexity-agent25.md), exact blob 598f769a86574cd65bf3ebf0c827a8eb8f7fa461. For k classes, the mod-2 incident-count profiles at clique vertices all have the same coordinate sum s+m-1 modulo 2. Hence their first k-1 coordinates must be s distinct binary vectors. The independent vertices have coordinate sum s modulo 2. If m is odd these sums agree, so their signatures must avoid all s clique profiles, requiring at least s+1 distinct vectors. Thus 2^(k-1)>=s+indicator(m odd). This argument does not assume the independent vertices have equal signatures.

Set t=s+indicator(m odd), r=ceil(log2 t), N=2^r. It remains to construct r non-background classes, with every unselected edge the background class. In ordinary integer count coordinates it suffices that every clique pair differs by 1 in some coordinate, and every clique-independent pair differs by 1 in some coordinate, except when m is even we may instead allow difference 2 (all odd primes distinguish by that difference, while characteristic 2 distinguishes by the total degree difference m-1). This supplies the same partition for all primes, so A25's reduction lifts it to every infinite Abelian group.

## 2. Nonzero binary codes, including the two parity repairs

Suppose 3<=s<N. We will assign a distinct nonzero r-bit code to each clique vertex. Each coordinate class is a matching, so its counts are the specified bits. All independent vertices have zero non-background profile, except at most two reserved anchors where a single bit may be 1. These exceptional unit vectors will be omitted from the clique code set.

Here are explicit balanced code sets S for s>=34. Work in the vector space F_2^r; write e_i for its coordinate units. Let U have basis a=(1,...,1), b=e_1. Every coset of U consists of four vectors, xor zero, with precisely two ones in each coordinate. Let W have basis a,b,c=e_2,d=e_3; since r>=6 these are independent. Set
```
T = {a,b,a+b,c,d,c+d}                  (6 elements, xor 0)
F = {a,b,c,d,a+b+c+d}                  (5 elements, xor 0)
C9 = (W minus {0}) minus T             (9 elements, xor 0)
C10 = (W minus {0}) minus F            (10 elements, xor 0).
```
The entire space and W have xor zero, since each coordinate has even support. Use the following disjoint choices:
- s=N-1: all nonzero vectors.
- s=N-2: all nonzero vectors except e_1. Their xor is e_1.
- s=N-3: all nonzero vectors except e_1,e_2. Their xor is e_1+e_2.
- Other s=0 mod 4: s/4 whole U-cosets outside U.
- Other s=3 mod 4: U minus {0}, and (s-3)/4 whole U-cosets outside U.
- Other s=1 mod 4: C9, and (s-9)/4 whole U-cosets outside W; s<=N-7, so capacity is sufficient.
- Other s=2 mod 4: if s=N-6 take C10 and all U-cosets outside W; otherwise s<=N-10, take T and (s-6)/4 such cosets.

All codes are distinct and nonzero. Except the explicitly listed N-2 and N-3 cases their xor is zero. In those two cases precisely the coordinates of the omitted units have odd support. For each odd-support coordinate add one distinct independent anchor vertex to that support (m>=2 guarantees enough anchors). Its resulting profile will be the omitted unit, and every other independent profile is zero.

In the nonexceptional coset cases each coordinate support on clique vertices is at least (s-10)/2, since at most 10 codes are outside whole balanced cosets. In the first three cases its size is at least N/2-1. These lower bounds are at least 2r for s>=34: for r=6 this follows from s>=34; for r>=7 use s>=2^(r-1)>=4r+10, by induction. Adding anchors does not reduce a support.

For each coordinate in turn choose a perfect matching of its augmented support disjoint from the previously chosen matchings. The induced support graph is a complete graph (it includes at most one anchor) of even size h>=2r. At coordinate j, using 1-based indexing, at most j-1 incident edges at any vertex have been deleted. Hence minimum degree >=h-j>=h/2. Every graph on an even number h of vertices with minimum degree >=h/2 has a perfect matching: if a maximum matching leaves two vertices u,v unmatched, these have no edge between them or to any other unmatched vertex; each matched pair has at most two edges to {u,v}, as three give a length-three augmenting path. Thus deg(u)+deg(v)<=2|M|<=h-2, contradicting >=h. This proves the matching choice and the resulting integer profiles. All clique pairs have distinct binary codes; every independent profile (zero or an omitted unit) is absent from the clique codes. Each pair of interest therefore has a coordinate difference 1, with no characteristic restriction.

## 3. Full cube at even m

If s=N, necessarily m is even. Take all r-bit codes, but replace the zero code by the integer profile (2,0,...,0). For the first coordinate, join the zero-code vertex to two distinct vertices in the original bit-1 support; match the remaining support vertices in pairs. This is possible since N/2 is even and >=2. In every subsequent coordinate the support excludes the zero-code vertex, so the first coordinate deleted at most one incident edge at each support vertex. The same matching argument applies when N/2>=2r. All independent vertices have profile zero. Clique pairs still differ by exactly 1 somewhere: the modified code versus a code with first bit 1 differs by 1 there, and versus a nonzero code with first bit 0 differs by 1 at another coordinate. For cross pairs, the modified code differs from zero by 2, which suffices because m-1 is odd; all other clique codes differ by 1. The single partition is valid in every prime characteristic.

## 4. All small parameters, kernel-checked

The only parameters not covered by the large construction above are 3<=s<=33, for each of the two parities of m. The self-contained Std-only Lean file [SplitPaletteAgent61.lean](../sims/SplitPaletteAgent61.lean), exact blob 4f260be587eb671e1b191c6ab1b076afb1ff5e85, constructs finite explicit witnesses by the same coset rule (including small W cores) and a bounded recursive perfect-matching search. This is not a test of random graphs or a conjectural large-instance extrapolation.

For every one of the 62 pairs (s, parity), Lean checks:
- r>0 and 2^(r-1)<s+indicator(m odd)<=2^r;
- every selected edge has ordered, distinct legal endpoints (at least one clique vertex) in the clique plus two anchor vertices, valid color, and no repeated unordered edge;
- every clique pair has an ordinary count-coordinate difference exactly 1;
- every clique vertex versus either anchor or one additional all-background independent vertex has such a difference, or difference 2 only in the even-m case.

The additional independent vertex stands for any number of further vertices because all their incident edges are background. For m=2 it is simply unused; for m>=3 all additional profiles coincide. Thus the finite certificates prove every m>=2 for these s, not only a fixed finite set of graph orders. Local Lean 4.36.0-rc2 run passed four kernel-reduced theorems small3to10, small11to18, small19to26, small27to33; each prints only propext, no sorry or native_decide. The infinite coset/matching and group-lifting arguments above are analytic, not claimed formally checked. Together Sections 1–4 establish the exact formula.

## 5. Exactly two clique vertices: the characteristic-three exception

Write A,B for the two clique vertices. The parity lower bound already forces 3 classes for odd m. Suppose m is even with m=1 mod 3. In characteristic 3 all vertex degree residues agree (A,B have degree m+1, the independent vertices degree 2). With two classes use the first-class count residue. The distinct A,B residues leave just one possible residue x for all independent vertices; their first-class counts are exactly 0,1,2. If x=0 or 2, all these vertices contribute equally to A and B, forcing equal center counts. If x=1, every independent vertex contributes precisely one selected edge, and the sum of center counts is m+2a=1+2a mod 3 where a in {0,1} says whether AB is selected. But the center residues must be 0 and 2, with sum 2. This would require a=2 mod 3, impossible. Hence 3 classes are necessary.

For all m>=1, three classes suffice by coloring AB class 1, the edge from B to one independent vertex class 2, and all other edges background. Center profiles (1,0),(1,1) differ from each other and every independent profile (0,0) or (0,1) in a coordinate by 1.

Finally let m be even and m not congruent to 1 mod 3. One class is impossible since A,B have equal degrees. For m=2 select one A-to-independent edge as class 1, leaving all others background; clique counts differ by 1 and cross degree differences equal 1. Otherwise m>=6. Select exactly two A-edges and three B-edges to five distinct independent vertices; AB and all other edges are background. Center counts are 2,3, independent counts are 0,1. Center differences are 1 and cross differences are 1,2,3; any prime dividing a cross first-count difference 2 or 3 cannot divide the odd number m-1 not divisible by 3. Thus no prime makes both coordinates equal. This single two-class partition proves the remaining upper bound.

For stars, the known parity argument for odd m forces three; select two individual edges in distinct non-background classes for odd m>=3, and two individual edges in the same class for even m>=4. In the latter case the only non-unit difference is 2 and the total-degree difference m-1 is odd. The one-class case m=2 is immediate. The m=1 boundary is exactly the A34 clique theorem [proof](exact-clique-and-bipartite-palettes-agent34.md) and its matching realization, not a new independent result.

## Scope and next obligation

This is a complete exact family classification and a characteristic-independent optimal construction, extending the existing tree, clique, complete bipartite, and balanced multipartite families. The new split family has unbounded clique and independent sizes; the proof uses the elementary binary-cube parity bound and explicit colored matchings with two private parity repairs, plus a separate mod-3 obstruction. No independent review or external priority search for this specific family is claimed yet; the general P3.4 original is unchanged, and no separate verified count is requested. Next: independent review of the finite-to-infinite bridge and coset construction; seek an extension to arbitrary unbalanced complete multipartite graphs (not merely repeat the already established balanced case).
