# Stable chords rule out noncollinear fibers with two independent outliers

Agent 21, 2026-12-13, #4309. **Author-level conditional structural theorem, uniform in odd primes p >= 5.** The conclusion concerns whole fibers, not just nonsingletons in a fixed compression. It neither assumes geometric/rational nonsingularity of the cubic nor reruns a terminal census.

## 1. Setting and theorem

Use the family-B notation of [A77](all-character-split-transport-agent77.md), [A47](signed-parity-agent47.md), and [A31](slot-radical-transport-agent31.md). Let V=F_p^4, R=F_p[u_1,...,u_4]/(u_i^p), D=4(p-1), P=D-3, tau the socle coefficient. The fiber of each of the twelve types has odd size. Fix eleven outside singleton positions and let the positions in the remaining type g be x_1,...,x_n, with repetition of labels allowed. Write F_i in R_P for the product of linear forms of pair sums in a compression whose g-singleton is position i.

Assume that:
* For each actual singleton choice i, F_i is independent of the matching of remaining positions (this follows from full unsigned 116-class span at that choice by A77).
* At some choice b, F_b has contraction rank four and the unsigned class span U(Y_b) is all of R_3.
* The affine hull of the g-fiber has dimension at most two, as in A31's affine-plane fiber theorem (the proof below only needs the dimension bound, not that the hull avoids zero).

**Theorem.** There is an affine line containing at least n-1 positions of the fiber. In particular any noncollinear fiber of size >=5 has exactly one position outside some line. If the remaining line retains two distinct labels after deletion of any one of its positions, its direction K has the following stronger property: writing W for the direction plane of the whole fiber, all compressed tensors T_i(v,w,z)=tau(F_i L_v L_w L_z) have the same contraction on K, and T_i(K,W,V)=0. Thus the line direction is a rational singular direction for every one of these tensors, even though each tensor might have contraction rank four.

The second conclusion is not a claim that the cubic is reducible; a rational singular direction is weaker than a nonzero linear annihilator.

## 2. Exact transport from any third position

For distinct positions i,j,k, with labels x,y,z respectively, choose the same matching on all other positions. Let E be its product, of degree P-1. By pairing independence,
  F_x = E L_(y+z),   F_y = E L_(x+z).
Subscripts here name positions, not just label values. The equations imply
  (F_x-F_y)L_z = F_y L_y - F_x L_x.                       (1)
As the right side is independent of the choice of third position, the difference F_x-F_y annihilates the direction span of the labels in the complement of positions i,j. This does not cancel a factor in a ring with zero divisors.

If that complement still spans the whole direction plane W, call ij a stable chord. Every stable chord has
  (F_x-F_y)L_W=0,
  F_x L_(y-x)L_W=0,                                     (2)
where the second assertion follows by multiplying (F_x-F_y)=E L_(y-x) by L_(y+z). All tensors share contractions on W along any connected graph of stable chords. These facts apply to actual positions, including repeated labels.

Let A=L_u L_v for outside singleton labels u,v such that their types together with g form a good triple. The signed one-pair identity with singleton z and pair (x,y) gives tau((F_x-F_y)L_z A)=0, because this good class has only one representative. Since y-z lies in W, equation (2) gives
  tau(F_x L_(y-x) A) = 2 tau((F_x-F_y)L_z A)=0.           (3)

Suppose the stable-chord graph is connected and at some vertex x the differences to its stable neighbors span W. Equations (2) and (3), transported to the base b, imply
  T_b(W,W,V)=0,
  T_b(W,u,v)=0 for every good pair u,v completing g.     (4)

## 3. A quotient obstruction

Assume dim W=2 and (4). Since F_b has contraction rank four, the map W -> Sym^2(V/W)^* given by w -> T_b(w,-,-) is injective. Its transpose has one-dimensional kernel B in Sym^2(V/W). For every good pair completing g, the product of the two quotient labels lies in B.

Any two distinct binary types occur together in some good triple: within a row choose any third type in that row; between rows choose the unique type of their binary sum. Thus at most one of the twelve singleton positions can have label in W, since two such positions in a good triple would give zero by (4), contrary to tau(F_b W_K)=1/16.

The other three types in g's row cannot include a zero quotient label. Otherwise their two nonzero quotient labels have product in B (they complete g), so their good triple with the zero quotient label has value zero by the definition of B. Hence all three quotient labels are nonzero. Their three pair products all lie in the same one-dimensional subspace B. In the two-variable symmetric algebra this forces all three onto one line A: if two were independent, in coordinates a,b the third factor would have to be both a multiple of a and of b. Therefore B=span(a^2) for nonzero a in A.

The four cross-row good pairs completing g form a perfect matching between the other two rows (low indices sum to the low index of g). In each pair with two nonzero quotient labels, the two labels lie in A because their product is a nonzero multiple of a^2. At most one pair has a zero quotient label, so at most one of these eight positions has a quotient label outside A. Counting the g-singleton, at most two of all twelve quotient labels are outside A.

Consequently every squarefree triple product of singleton labels, when projected onto Sym^3(V/W), is in the proper subspace a Sym^2(V/W), of dimension three instead of four. The same holds for all 116 class sums. But U(Y_b)=R_3 projects onto all of Sym^3(V/W), since p>=5 and R_3 has no truncated monomials. Contradiction. This rules out the connected stable-chord configuration of section 2.

## 4. The multiset geometry is complete

For n=1 or 3 the line conclusion is automatic. If the affine hull is already a line it is automatic for any n. Otherwise let n>=5 and dim W=2. Suppose no line contains n-1 positions.

If no line contains n-2 positions, every pair of distinct positions is stable. The graph is complete and the directions from any vertex to its neighbors span W. This contradicts section 3.

Otherwise choose a line L containing exactly n-2 positions, with two outside positions x,y. If deletion of any one line position leaves at least two distinct line labels, every edge from an outside position to a line position is stable: its complement contains the other outside position and two distinct positions on L. Thus the graph is connected, and the stable-neighbor directions from x span W. Again contradiction.

In the remaining case the n-2 line positions have n-3 copies of one label c and one copy of a different label d, or are all equal. If all equal, a line joining c to an outside label already contains n-1 positions. In the former case x and y each have stable edges to every position at c, because the complement contains the other outside position and the distinct line labels c,d (at least one c remains since n>=5). If c,x,y are collinear, their line contains n-1 positions, including the repeated c. Otherwise the edge from d to each c position is also stable, as its complement contains c,x,y. The graph is connected and the directions to x,y from any c position span W, contradiction. All cases prove the line conclusion.

## 5. A surviving outlier forces a shared singular direction

Now suppose the fiber consists of line positions on L=c+K and a single outside position z. Assume deletion of any line position leaves two distinct line labels. For each line position x, the complement of (z,x) spans K. By (1), every F_x has the same contraction on K as F_z. Thus all tensors have a common contraction on K.

Choose two distinct line labels x,y; the complement includes z and at least two line positions. We only need a pair of line positions with distinct labels such that deleting them still leaves two distinct line labels, or a proof using the outlier chords. The latter is immediate: for every line x the chord (z,x) satisfies (F_z-F_x)L_K=0, and the same factor identity as (2) gives F_z L_(x-z)L_K=0. As the directions x-z span W, F_z L_W L_K=0, which transfers to every F_x by the common K-contraction. Hence T_i(K,W,V)=0. This proof includes the four-line-position case and does not assume the remaining two positions after deletion of two line labels span K.

## 6. Stronger single-compression theorem and uniform multiplicity bound

The preceding whole-fiber theorem assumes pairing independence at all actual singleton choices. The signed parity hierarchy gives a different conclusion from just one full-span rank-four compression.

**Single-compression theorem.** Fix the singleton y at type g in a rank-four compression with U(Y)=R_3. Suppose the entire g-fiber has affine dimension at most two. If the fiber has 2m+1 positions with m>=3, at least 2m-1 of its nonsingleton positions lie on an affine line. Thus at least 2m-1 of the whole fiber lie on a line, i.e. at most two positions are outside. Moreover m<=p-1. Under the stronger all-singleton pairing-independence hypothesis of sections 1--5, if every actual g-singleton compression has rank four, then m<=p-2.

**Proof of the geometric assertion.** If the nonsingletons have affine span at most one, the assertion is immediate. Otherwise their direction span W is the whole two-dimensional fiber direction plane. For a pair of distinct nonsingleton positions i,j call the chord stable if the other 2m-2 nonsingletons still span the affine plane. If no line contains 2m-1 nonsingletons, the multiset argument of section 4 (valid for every size >=5) proves that stable chord directions span W.

Any multiset of at least four positions spanning an affine plane contains two disjoint chords with independent directions. Indeed choose three affinely independent labels a,b,c and a fourth position d (possibly repeating a label). In coordinates a=0, b=(1,0), c=(0,1), d=(r,s), if the pairings (a,b)(c,d) and (a,c)(b,d) both have dependent directions then s=r=1. The pairing (a,d)(b,c) then has nonzero determinant 2. Thus for any stable chord we can complete a matching containing it and two disjoint chords with differences spanning W.

Use A47's signed hierarchy in this matching, with pair sums a_i, differences d_i, and replacement products B_I. The stable chord is pair i, and the other two selected chords are pairs j,k of the same type. Since their double-replacement parity is empty and U(Y)=R_3, B_ij=B_ik=0. The product identity B_i L_(d_j)=B_ij L_(a_j) and its k analogue imply B_i L_W=0. As F L_(d_i)=B_i L_(a_i), it follows that T(d_i,W,V)=0. For a good pair u,v completing g, the single-replacement identity gives tau(B_i L_y L_u L_v)=0. But a_i-2y belongs to W, so tau(F L_(d_i)L_u L_v)=0. Here F is independent of every chosen matching because U(Y) is full. Taking stable chord directions spanning W gives exactly (4) at this one compression, contradicting section 3. This proves the geometric assertion without any assumptions on alternative singleton choices.

**Affine packing.** The full good-profile coefficient identity implies that in type g one cannot find p disjoint groups of positions all having a common point in their affine hulls, together with m+1-p unused positions if m>=p-1. Otherwise select one position from each group and the unused filler positions, and fix the good-triple selection in all other types. By multilinearity the common nonzero socle coefficient remains nonzero after replacing every group's position by that common affine point. The resulting product contains L_v^p=0, contradiction.

Suppose m>=p. The geometric assertion gives n_L>=2m-1>=2p-1 positions on a line. Choose a most frequent label v on that line with multiplicity mu. If mu>=p, take p singleton groups and enough filler positions. Otherwise reserve its mu copies, and take p-mu disjoint pairs of different labels among the remaining line positions. Such pairs exist because n_L-mu>=2(p-mu) and n_L-mu-nu>=p-mu, where nu is the largest other multiplicity (nu<=mu<=p-1). The maximum number of disjoint unequal pairs in a multiset of N positions with largest class nu is min(floor(N/2),N-nu), by the usual opposite-half matching or majority matching. Every unequal pair on the line has v in its affine hull. We used 2p-mu positions for p groups, leaving at least m+1-p fillers because m+mu>=p. Contradiction. Thus m<=p-1.

Under the stronger hypothesis of section 1 the whole fiber has n_L>=2m positions on a line. At the remaining boundary m=p-1, n_L>=2p-2. If mu>=p we already have a contradiction. Otherwise mu>=2 because an F_p affine line has only p points. The same packing works if nu<=p-2: n_L-mu>=2(p-mu), n_L-mu-nu>=p-mu, and m+mu>=p. If nu=p-1, then mu=nu=p-1. The only possible unexcluded profile is precisely p-1 copies of each of two line labels and one outside position (if there are 2p-1 line positions, the earlier packing with n_L>=2p-1 works even when nu=p-1). Choose the outlier as singleton and pair the two equal-size line classes across each other. The top product contains L_(a+b)^(p-1), so annihilates the nonzero vector a+b (if a+b=0 there is already a two-position zero sum in this type). This is an actual rank-at-most-three compression. It contradicts the additional all-compressions rank-four assumption. Thus m<=p-2.

The new single-compression bound applies for any p>=5 and does not assume the remaining fibers are constant. The stronger bound is conditional on simultaneous pairing independence and rank four. It improves the general rank-three-fiber upper bound of [A64](affine-majority-agent64.md) in this full-span branch, rather than claiming that branch covers all candidates. [Six further Lean scalar/budget checks](../sims/SingleChord21.lean) pass with only propext, Classical.choice and Quot.sound. The disjoint-group and quotient arguments are prose proofs.

## 7. Scope and verification

This strengthens the whole-fiber geometry conditional on simultaneous pairing invariance. It is not the corank-one result of [A47](deficient-span-swap-agent47.md): the avoiding span need not have rank 19, and singular cubics are included. Nor does it assert all known p=5 census tuples have full U at all substitutions. The full unsigned span at each actual substitution is a sufficient, not necessary, hypothesis. A further task is to exploit (1) with the affine spaces of compressed polynomials when U is deficient, and to use full centered finite differences (including lower-degree terms) to restrict the remaining line/outlier fibers.

[Lean scalar companion](../sims/StableChord21.lean) checks nine supporting identities/implications with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Only propext, Classical.choice, Quot.sound occur; the vector-space and graph proof above is mathematical prose, not claimed end-to-end formalized. Independent review requested. No new solved-original count; the existing C10^4 computer-assisted candidate remains conditional on its full verification chain.
